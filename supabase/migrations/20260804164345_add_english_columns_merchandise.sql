-- Add English language columns to merchandise_items
-- Fallback to Spanish when the English column is NULL or empty.

ALTER TABLE merchandise_items
  ADD COLUMN IF NOT EXISTS name_en        TEXT,
  ADD COLUMN IF NOT EXISTS subtitle_en    TEXT,
  ADD COLUMN IF NOT EXISTS category_en    TEXT,
  ADD COLUMN IF NOT EXISTS description_en TEXT;
