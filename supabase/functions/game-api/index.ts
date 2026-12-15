// @ts-nocheck
import { serve } from "https://deno.land/std@0.168.0/http/server.ts"
import { createClient } from "https://esm.sh/@supabase/supabase-js@2"

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
};

serve(async (req) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  try {
    const supabaseClient = createClient(
      Deno.env.get('SUPABASE_URL') ?? '',
      Deno.env.get('SUPABASE_ANON_KEY') ?? '',
      { global: { headers: { Authorization: req.headers.get('Authorization')! } } }
    )

    const { data: { user }, error: userError } = await supabaseClient.auth.getUser()
    if (userError || !user) {
      return new Response(
        JSON.stringify({ error: 'Unauthorized' }),
        { status: 401, headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
      )
    }

    const url = new URL(req.url)
    const path = url.pathname.split('/').pop() // Get the last part of the path

    // --- GET CLUES ---
    if (req.method === 'GET' && path === 'clues') {
      // Fetch clues and join with user progress
      const { data: clues, error: cluesError } = await supabaseClient
        .from('clues')
        .select('*')
        .order('sequence_index', { ascending: true })

      if (cluesError) throw cluesError

      const { data: progress, error: progressError } = await supabaseClient
        .from('user_clue_progress')
        .select('*')
        .eq('user_id', user.id)

      if (progressError) throw progressError

      // Merge progress into clues
      const cluesWithProgress = clues.map((clue: any) => {
        const p = progress.find((p: any) => p.clue_id === clue.id)
        // Strip riddle_answer before sending to client
        const { riddle_answer, ...safeClue } = clue;
        return {
          ...safeClue,
          isLocked: p ? p.is_locked : true, // Default locked if no progress
          isCompleted: p ? p.is_completed : false,
        }
      })

      return new Response(
        JSON.stringify(cluesWithProgress),
        { headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
      )
    }

    // --- START GAME ---
    if (req.method === 'POST' && path === 'start-game') {
      // We need eventId to start game now
      const { eventId } = await req.json()

      if (!eventId) {
        return new Response(
          JSON.stringify({ error: 'eventId is required' }),
          { status: 400, headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
        )
      }

      const { error } = await supabaseClient.rpc('initialize_game_for_user', {
        target_user_id: user.id,
        target_event_id: eventId
      })
      if (error) throw error

      return new Response(
        JSON.stringify({ message: 'Game started' }),
        { headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
      )
    }

    return new Response(
      JSON.stringify({ error: 'Not Found' }),
      { status: 404, headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
    )

  } catch (error) {
    return new Response(
      JSON.stringify({ error: error.message }),
      { status: 400, headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
    )
  }
})
