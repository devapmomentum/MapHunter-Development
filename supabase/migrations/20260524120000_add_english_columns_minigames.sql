-- Add English language columns to minigame tables
-- These columns hold the English translation of the Spanish content.
-- Fallback to Spanish when the English column is NULL or empty.

ALTER TABLE minigame_true_false
  ADD COLUMN IF NOT EXISTS statement_en  text,
  ADD COLUMN IF NOT EXISTS correction_en text;

ALTER TABLE minigame_chronological_order
  ADD COLUMN IF NOT EXISTS event_name_en  text,
  ADD COLUMN IF NOT EXISTS description_en text;

ALTER TABLE minigame_emoji_movies
  ADD COLUMN IF NOT EXISTS valid_answers_en text[];
