// @ts-nocheck
import { serve } from "https://deno.land/std@0.168.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
};

serve(async (req) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  try {
    const supabaseClient = createClient(
      Deno.env.get("SUPABASE_URL") ?? "",
      Deno.env.get("SUPABASE_ANON_KEY") ?? "",
      {
        global: {
          headers: { Authorization: req.headers.get("Authorization")! },
        },
      },
    );

    const {
      data: { user },
      error: userError,
    } = await supabaseClient.auth.getUser();
    if (userError || !user) {
      return new Response(JSON.stringify({ error: "Unauthorized" }), {
        status: 401,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      });
    }

    const url = new URL(req.url);
    const path = url.pathname.split("/").pop();

    // --- GET CLUES (WITH PROGRESS) ---
    if (path === "get-clues") {
      const { eventId } = await req.json();

      // 1. Traer todas las pistas del evento usando service_role
      //    (las políticas SELECT públicas de clues fueron eliminadas por seguridad)
      const supabaseAdmin = createClient(
        Deno.env.get("SUPABASE_URL") ?? "",
        Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "",
      );
      const { data: clues, error: cluesError } = await supabaseAdmin
        .from("clues")
        .select("*")
        .eq("event_id", eventId)
        .order("sequence_index", { ascending: true });

      if (cluesError) throw cluesError;
      if (!clues || clues.length === 0)
        return new Response(JSON.stringify([]), {
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        });

      // 2. Traer el progreso real del usuario para este evento
      const clueIds = clues.map((c) => c.id);
      const { data: progressData } = await supabaseClient
        .from("user_clue_progress")
        .select("clue_id, is_completed, is_locked")
        .eq("user_id", user.id)
        .in("clue_id", clueIds);

      // Process clues sequentially to enforce game logic (Mario Kart Style)
      const processedClues = [];
      let previousClueCompleted = true; // First clue is always unlocked

      for (const clue of clues) {
        // Fix: Ensure strict string comparison for BigInt IDs
        const progress = progressData?.find(
          (p) => String(p.clue_id) === String(clue.id),
        );

        let isCompleted = progress?.is_completed ?? false;
        let isLocked = !previousClueCompleted;

        // Integrity Check: A clue cannot be completed if it is locked (i.e., if previous wasn't completed)
        // This fixes cases where DB might have inconsistent state
        if (isLocked) {
          isCompleted = false;
        }

        const { riddle_answer, ...safeClue } = clue;

        processedClues.push({
          ...safeClue,
          is_completed: isCompleted,
          isCompleted: isCompleted, // Frontend expects camelCase
          is_locked: isLocked,
        });

        // Update for next iteration
        previousClueCompleted = isCompleted;
      }

      return new Response(JSON.stringify(processedClues), {
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      });
    }

    // --- GET LEADERBOARD ---
    if (path === "get-leaderboard") {
      const { eventId } = await req.json();

      if (!eventId) {
        return new Response(JSON.stringify({ error: "Event ID is required" }), {
          status: 400,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        });
      }

      const { data: leaderboard, error } = await supabaseClient.rpc(
        "get_event_leaderboard",
        { target_event_id: eventId },
      );

      if (error) {
        console.error("Error fetching leaderboard:", error);
        throw error;
      }

      // Map to match Flutter Player model
      const mappedLeaderboard = leaderboard.map((entry: any) => ({
        id: entry.user_id,
        name: entry.name,
        avatarUrl: entry.avatar_url,
        level: entry.level,
        totalXP: entry.total_xp,
        score: entry.score,
        // [FIX] Ensure we pass event-specific progress
        completed_clues_count:
          entry.completed_clues_count ?? entry.completed_clues ?? 0,
        completed_clues:
          entry.completed_clues_count ?? entry.completed_clues ?? 0,
      }));

      return new Response(JSON.stringify(mappedLeaderboard), {
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      });
    }

    // --- START GAME ---
    if (path === "start-game") {
      const { eventId } = await req.json();
      if (!eventId) throw new Error("eventId is required");

      const { error } = await supabaseClient.rpc("initialize_game_for_user", {
        target_user_id: user.id,
        target_event_id: eventId,
      });
      if (error) throw error;

      return new Response(JSON.stringify({ message: "Game started" }), {
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      });
    }

    // --- CHECK RACE STATUS ---
    if (path === "check-race-status") {
      const { eventId } = await req.json();

      if (!eventId) {
        return new Response(JSON.stringify({ error: "Event ID required" }), {
          status: 400,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        });
      }

      const supabaseAdmin = createClient(
        Deno.env.get("SUPABASE_URL") ?? "",
        Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "",
      );

      // Get event status
      const { data: event, error: eventError } = await supabaseAdmin
        .from("events")
        .select("status, completed_at, winner_id")
        .eq("id", eventId)
        .single();

      if (eventError || !event) {
        return new Response(JSON.stringify({ error: "Event not found" }), {
          status: 404,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        });
      }

      // Get player's position in leaderboard
      const { data: leaderboard } = await supabaseAdmin.rpc(
        "get_event_leaderboard",
        { target_event_id: eventId },
      );

      let playerPosition = 0;
      if (leaderboard) {
        const playerIndex = leaderboard.findIndex(
          (p: any) => p.user_id === user.id,
        );
        playerPosition = playerIndex >= 0 ? playerIndex + 1 : 0;
      }

      return new Response(
        JSON.stringify({
          isCompleted: event.status === "completed",
          completedAt: event.completed_at,
          winnerId: event.winner_id,
          playerPosition: playerPosition,
        }),
        { headers: { ...corsHeaders, "Content-Type": "application/json" } },
      );
    }

    return new Response(JSON.stringify({ error: "Not Found" }), {
      status: 404,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  } catch (error) {
    return new Response(JSON.stringify({ error: error.message }), {
      status: 400,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  }
});
