# Integration notes — gluing the stack

## Layers (conceptual)

1. **Execution & APIs** — Karrio / purplship patterns; your carrier-specific adapters for ocean/air.
2. **Routing** — OSRM or Valhalla (matrices); OR-Tools + VROOM (VRP).
3. **Events** — Kafka (or Pulsar); Debezium if you need CDC to search/analytics.
4. **Workflow** — Temporal for shipment lifecycles, approvals, retries; Camunda if BPMN-first buyers matter.
5. **Documents** — OCR stack + Haystack/LlamaIndex for extraction/RAG; human review in **your** domain service.
6. **Compliance edges** — watchman / yente for screening; customs filing remains product + regulated.
7. **Agents** — LangGraph or Temporal AI samples; expose **your** domain as tools (REST/MCP).

## What this hub does *not* do

- Replace **carrier contracts**, **live booking APIs**, or **commercial visibility networks**.
- Provide a single `docker-compose up` production stack for all 50+ projects (too heavy, conflicting ports, conflicting runtimes). Add **compose overlays** per slice as you need them.

## Suggested first integration slice (MVP glue)

| Concern | Upstream | Your work |
|---------|-----------|-----------|
| Parcel/LTL abstraction | Karrio | Tenant model, billing, ocean adapters |
| Long-running shipment | Temporal | Activity code calling carriers + DB |
| Milestones | Kafka + your service | Normalized event schema |
| Docs | PaddleOCR or Tesseract + LLM | Queue + confidence + audit |
| Screening | moov-io/watchman or yente | Policy + audit log |

Pin **specific SHAs** in production; track upgrades in `manifest/repos.yaml` (`pinned_sha` field optional).
