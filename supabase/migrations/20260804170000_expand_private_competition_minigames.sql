-- ============================================================================
-- COMPETENCIA PRIVADA — ampliar el pool de minijuegos permitidos
-- ----------------------------------------------------------------------------
-- Motivo: el pool inicial (private_competition_schema) solo incluía
-- slidingPuzzle, ticTacToe y emojiMovie (este último igualmente filtrado en el
-- cliente por _blockedInPrivate, ya que depende de contenido no adaptado a
-- privadas). El resto de minijuegos de "habilidad" son 100% autocontenidos:
-- generan su contenido con Random()/lógica local y no leen ninguna tabla
-- minigame_* ni requieren texto autorado por pista (a diferencia de Hangman).
-- Se agregan aquí para que el creador de una competencia privada pueda
-- elegirlos. No se toca código de cliente: create_private_competition_screen
-- lee este array en vivo desde app_config.
-- ============================================================================

UPDATE public.app_config
SET value = jsonb_set(
  value,
  '{default_allowed_minigames}',
  '["slidingPuzzle", "ticTacToe", "emojiMovie", "tetris", "snake", "minesweeper", "blockFill", "memorySequence", "drinkMixer", "fastNumber", "bagShuffle", "virusTap", "droneDodge", "holographicPanels", "missingOperator", "primeNetwork", "percentageCalculation", "findDifference"]'::jsonb
)
WHERE key = 'private_competition_config';
