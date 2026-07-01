---
name: Minigame i18n - English columns in Supabase
description: Minigame content stored in Supabase in Spanish; English columns added via migration
type: project
---

Minigame Supabase tables needed English translation columns (Option A: add _en columns).

Migration file created: supabase/migrations/20260524120000_add_english_columns_minigames.sql
Adds: statement_en/correction_en to minigame_true_false, event_name_en/description_en to minigame_chronological_order, valid_answers_en to minigame_emoji_movies.

**Why:** Game UI was translated via l10n (.arb files) but minigame question/answer data was stored only in Spanish in Supabase. The `minigame_capitals` table likely uses flag emojis as keys so it may not need separate columns.

**How to apply:** The migration SQL must still be run in the Supabase dashboard. After running it, populate the _en columns with English translations for all ~175 records (100 TF statements, 75 chronological events, plus emoji movie answers). Flutter code is done — it already reads the right column based on locale.

Flutter changes made:
- game_service.dart: fetchMinigameTrueFalse/ChronologicalOrder/EmojiMovies now accept String locale, select both language columns, return the right one
- game_provider.dart: loadMinigameData({String locale = 'es'}), tracks _minigameDataLocale, reloads on locale change
- true_false/chronological_order/emoji_movie/capital_cities minigame widgets: read Localizations.localeOf(context).languageCode and pass to loadMinigameData
- chronological_order fallback events: _getFallbackEvents(locale) method returns ES or EN list
- capital_cities fallback: locale-conditional map with English country names
