// @ts-nocheck
import { serve } from "https://deno.land/std@0.168.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const corsHeaders = {
    'Access-Control-Allow-Origin': '*',
    'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
};

const allowedPreviousStatusesByNewStatus: Record<string, string[]> = {
    success: ['pending', 'error', 'expired'],
    error: ['pending'],
    cancelled: ['pending'],
    expired: ['pending'],
};

function canTransitionCloverOrder(currentStatus: string, newStatus: string): boolean {
    return (allowedPreviousStatusesByNewStatus[newStatus] ?? []).includes(currentStatus)
}

serve(async (req) => {
    if (req.method === 'OPTIONS') {
        return new Response('ok', { headers: corsHeaders })
    }

    try {
        const webhookSource = req.headers.get('x-webhook-source')
        const userAgent = req.headers.get('user-agent')

        const isValidSource = (webhookSource === 'pagoapago-payment-processor')
        const isValidAgent = (userAgent && userAgent.includes('PagoAPago-Webhook-Dispatcher'))

        if (!isValidSource && !isValidAgent) {
            console.error('[pago-a-pago-webhook] Rejected request with unrecognized source')
            return new Response(JSON.stringify({ error: "Unauthorized source/agent" }), {
                status: 401,
                headers: { ...corsHeaders, 'Content-Type': 'application/json' }
            })
        }

        const supabaseClient = createClient(
            Deno.env.get('SUPABASE_URL') ?? '',
            Deno.env.get('SUPABASE_SERVICE_ROLE_KEY') ?? ''
        )

        const body = await req.json()
        const { event, data } = body
        const orderId = data?.order_id

        if (!orderId) {
            console.warn("[pago-a-pago-webhook] Payload missing order_id, cannot process.")
            return new Response(JSON.stringify({ error: "Missing order_id" }), {
                status: 200,
                headers: { ...corsHeaders, 'Content-Type': 'application/json' }
            })
        }

        let newStatus = 'pending'
        let failureReason = null

        switch (event) {
            case 'payment.completed':
            case 'payment.paid':
                newStatus = 'success'
                break
            case 'payment.failed':
            case 'payment.error':
                newStatus = 'error'
                if (data.error_message) {
                    failureReason = data.error_message
                } else if (data.message) {
                    failureReason = data.message
                }
                break
            case 'payment.cancelled':
                newStatus = 'cancelled'
                break
            case 'payment.expired':
                newStatus = 'expired'
                break
            default:
                console.warn(`[pago-a-pago-webhook] Unknown event type: ${event}`)
                newStatus = 'unknown'
        }

        if (newStatus !== 'unknown') {
            const { data: existingOrder, error: fetchError } = await supabaseClient
                .from('clover_orders')
                .select('id, status, extra_data')
                .eq('pago_pago_order_id', orderId)
                .maybeSingle()

            if (fetchError) {
                console.error(`[pago-a-pago-webhook] Error fetching order ${orderId}:`, fetchError.message)
            } else if (!existingOrder) {
                console.warn(`[pago-a-pago-webhook] Order ${orderId} not found. Skipping update.`)
            } else if (!canTransitionCloverOrder(existingOrder.status, newStatus)) {
                console.warn(`[pago-a-pago-webhook] Order ${orderId} already ${existingOrder.status}. Ignoring ${event}.`)
            } else {
                const finalExtraData = { ...(existingOrder.extra_data || {}) }

                if (failureReason) {
                    finalExtraData.failure_reason = String(failureReason).slice(0, 500)
                }

                finalExtraData.last_webhook_event = {
                    event: event,
                    received_at: new Date().toISOString(),
                }

                const updateData: any = {
                    status: newStatus,
                    updated_at: new Date().toISOString(),
                    extra_data: finalExtraData,
                }

                if (data.transaction_id) {
                    updateData.transaction_id = data.transaction_id
                }
                if (data.reference) {
                    updateData.bank_reference = data.reference
                }

                const { data: updatedRows, error: updateError } = await supabaseClient
                    .from('clover_orders')
                    .update(updateData)
                    .eq('id', existingOrder.id)
                    .eq('status', existingOrder.status)
                    .select('id')

                if (updateError) {
                    console.error(`[pago-a-pago-webhook] Failed to update order ${orderId}:`, updateError.message)
                } else if (!updatedRows || updatedRows.length === 0) {
                    console.warn(`[pago-a-pago-webhook] Order ${orderId} changed state concurrently. Ignoring ${event}.`)
                } else {
                    console.log(`[pago-a-pago-webhook] Order ${orderId} updated to ${newStatus}.`)
                }
            }
        }

        return new Response(JSON.stringify({ success: true }), {
            headers: { ...corsHeaders, 'Content-Type': 'application/json' },
            status: 200,
        })

    } catch (error) {
        console.error("[pago-a-pago-webhook] Critical error:", error?.message ?? String(error))
        return new Response(JSON.stringify({ error: "Internal Server Error handled" }), {
            headers: { ...corsHeaders, 'Content-Type': 'application/json' },
            status: 200,
        })
    }
})
