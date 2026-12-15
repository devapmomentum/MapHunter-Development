---
name: Minigame i18n - English columns in Supabase
description: Minigame content stored in Supabase in Spanish; English columns added via migration
type: project
---

Minigame Supabase tables needed English translation columns (Option A: add _en columns).

Migration: supabase/migrations/20260804162432_add_english_columns_minigames.sql
Adds: statement_en/correction_en to minigame_true_false, event_name_en/description_en to minigame_chronological_order, valid_answers_en to minigame_emoji_movies.

**Why:** Game UI was translated via l10n (.arb files) but minigame question/answer data was stored only in Spanish in Supabase. The `minigame_capitals` table likely uses flag emojis as keys so it may not need separate columns.

**How to apply:** The English data is loaded by supabase/migrations/20260804164323_populate_english_minigame_data.sql. Both migrations are applied with the rest of `supabase/migrations` (see `supabase/README.md`). Flutter code is done — it already reads the right column based on locale.

Flutter changes made:
- game_service.dart: fetchMinigameTrueFalse/ChronologicalOrder/EmojiMovies now accept String locale, select both language columns, return the right one
- game_provider.dart: loadMinigameData({String locale = 'es'}), tracks _minigameDataLocale, reloads on locale change
- true_false/chronological_order/emoji_movie/capital_cities minigame widgets: read Localizations.localeOf(context).languageCode and pass to loadMinigameData
- chronological_order fallback events: _getFallbackEvents(locale) method returns ES or EN list
- capital_cities fallback: locale-conditional map with English country names
