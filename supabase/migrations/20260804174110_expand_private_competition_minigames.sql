UPDATE public.app_config
SET value = jsonb_set(
  value,
  '{default_allowed_minigames}',
  '["slidingPuzzle", "ticTacToe", "emojiMovie", "tetris", "snake", "minesweeper", "blockFill", "memorySequence", "drinkMixer", "fastNumber", "bagShuffle", "virusTap", "droneDodge", "holographicPanels", "missingOperator", "primeNetwork", "percentageCalculation", "findDifference"]'::jsonb
)
WHERE key = 'private_competition_config';
