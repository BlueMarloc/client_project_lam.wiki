# BM Help AI (module)

Location: `web/modules/custom/bm_knowledge_modules/bm_help_ai`

## What it does
- Aggregates Drupal help topics and legacy `hook_help()` entries.
- Attaches taxonomy metadata (hierarchy + metadata vocabularies) and exposes edit/display actions via off-canvas dialogs.
- Provides the `/help/ai` UI with sortable/filterable tables (DataTables via bm_main) and a taxonomy sidebar.

## Key routes and menus
- Help UI: `/help/ai` (also under Blue Marloc Enhancements → Knowledge → Drupal Help System).
- Settings/import: `/admin/config/system/bm-help-ai` (same menu parent) with a button to import help metadata into taxonomy terms.
- Taxonomy landing: `/admin/structure/taxonomy/help-ai` plus vocabulary links.

## Dependencies
- Depends on `bm_knowledge_ai` for shared KnowledgeItem/adapter/classification/context/relevance services.
- Uses existing vocabularies `bm_help_ai_help_topics` and `help_topics_metadata`.

## Notes
- Actions (Edit/Display) open taxonomy terms in off-canvas dialogs to keep users on the help page.
- Metadata import ensures file path, status, and timestamps are stored on `help_topics_metadata` terms.

## Related docs
- Module help topics: `bm_help_ai.help_topics`.
- bm_knowledge_ai overview for the headless layer.
