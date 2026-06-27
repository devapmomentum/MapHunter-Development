-- ============================================================================
-- MODO "COMPETENCIA LOCAL / PRIVADA"
-- Migración C: enforcement en BD del set de minijuegos permitidos.
-- ----------------------------------------------------------------------------
-- Garantiza que una competencia PRIVADA nunca contenga una pista cuyo
-- minijuego (puzzle_type) NO esté en events.allowed_minigames. Como los
-- jugadores solo inician minijuegos que existen como pista, esto bloquea los
-- minijuegos no permitidos "bajo ninguna circunstancia" a nivel de base de
-- datos (defensa en profundidad junto a la validación de la UI).
-- ============================================================================

CREATE OR REPLACE FUNCTION public.enforce_private_event_allowed_minigames()
 RETURNS trigger
 LANGUAGE plpgsql
AS $function$
DECLARE
  v_is_private boolean;
  v_allowed text[];
BEGIN
  -- Solo evaluamos pistas de tipo minijuego con puzzle_type definido.
  IF NEW.puzzle_type IS NULL THEN
    RETURN NEW;
  END IF;

  SELECT is_private, allowed_minigames
    INTO v_is_private, v_allowed
  FROM public.events
  WHERE id = NEW.event_id;

  IF COALESCE(v_is_private, false)
     AND v_allowed IS NOT NULL
     AND array_length(v_allowed, 1) IS NOT NULL
     AND NOT (NEW.puzzle_type = ANY (v_allowed)) THEN
    RAISE EXCEPTION
      'El minijuego "%" no está permitido en esta competencia privada. Permitidos: %',
      NEW.puzzle_type, array_to_string(v_allowed, ', ')
      USING ERRCODE = 'check_violation';
  END IF;

  RETURN NEW;
END;
$function$;

DROP TRIGGER IF EXISTS trg_enforce_private_minigames ON public.clues;
CREATE TRIGGER trg_enforce_private_minigames
  BEFORE INSERT OR UPDATE OF puzzle_type, event_id ON public.clues
  FOR EACH ROW
  EXECUTE FUNCTION public.enforce_private_event_allowed_minigames();
