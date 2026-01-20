# BM Knowledge AI (module)

Location: `web/modules/custom/bm_knowledge_modules/bm_knowledge_ai`

## Purpose
Headless knowledge layer that normalizes content into KnowledgeItems, aggregates pluggable adapters (help, nodes, future sources), attaches taxonomy/context metadata, and exposes services for AI-safe consumption.

## Key features
- KnowledgeItem model and KnowledgeAdapterInterface.
- Adapter manager aggregates tagged adapters (`bm_knowledge_ai.adapter`).
- Classification/context/relevance services shared by consumers like bm_help_ai.
- NodeKnowledgeAdapter (config-driven, disabled by default) and Help adapter via bm_help_ai.

## Admin routes and menus
- Settings: `/admin/config/system/bm-knowledge-ai` (configure Node adapter and future adapters).
- Demo: `/admin/config/system/bm-knowledge-ai/demo` (counts + sample KnowledgeItems).
- Menu: Blue Marloc Enhancements → Knowledge (bm_main) links to settings and demo.

## Configuration
- Node adapter config key: `bm_knowledge_ai.node_adapter` (bundles, field mapping, language behavior, authority).
- Menu links defined in `bm_knowledge_ai.links.menu.yml`.

## Notes
- Taxonomy reuse: still uses existing Help vocabularies; future generic naming possible without behavioral change.
- Consumers can filter items by `source_type` (e.g., help, node) via the adapter manager.

## Related docs
- Module README/help topics.
- bm_help_ai wiki/help for the Help UI built on this layer.
