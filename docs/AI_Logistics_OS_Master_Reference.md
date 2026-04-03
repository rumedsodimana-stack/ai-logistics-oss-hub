# AI Logistics Operating System — Master Reference

**Single combined source** for strategy, market research, feature benchmarks, investor/client narrative, architecture, roadmap, and GitHub/OSS mapping.

| Attribute | Detail |
|-----------|--------|
| **Assembled** | April 2026 |
| **Combines** | `shipping_logistics_platform_research.md`, `client_investor_pitch_document.md`, `platform_feature_matrix.csv`, `logistics_open_source_shortlist.md`, `github_reusable_repos_deep_research.md`, `platform_features_github_mapping.md` |
| **Use** | Strategy, product scope, pitch prep, engineering reuse planning |
| **Note** | Replace `[Company Name]` and bracketed placeholders before external distribution. Verify OSS licenses and maintenance before production. |

---

## Table of contents

1. [Executive summary](#1-executive-summary)
2. [Positioning, problem, and solution (pitch core)](#2-positioning-problem-and-solution-pitch-core)
3. [Market map (leading platform types)](#3-market-map-leading-platform-types)
4. [Competitive capability matrix](#4-competitive-capability-matrix)
5. [What leading platforms provide (feature catalog)](#5-what-leading-platforms-provide-feature-catalog)
6. [Architecture pattern (five layers, data model, integration, roles, workflows)](#6-architecture-pattern-five-layers-data-model-integration-roles-workflows)
7. [AI in logistics (reality, hype, backbone, agents, UX)](#7-ai-in-logistics-reality-hype-backbone-agents-ux)
8. [Market gaps, blueprint, roadmap, reference architecture](#8-market-gaps-blueprint-roadmap-reference-architecture)
9. [Investor, client, and GTM narrative](#9-investor-client-and-gtm-narrative)
10. [Open source and GitHub (unified)](#10-open-source-and-github-unified)

---

## 1. Executive summary

- The market clusters into **carrier self-service portals**, **freight-forwarder operating systems**, **enterprise TMS / procurement suites**, **visibility / control towers**, **last-mile orchestration**, and **AI-enhanced logistics networks**.
- Winners combine **clean logistics data**, **dense integrations**, **durable workflows**, and **narrow AI inside policies** — not generic chat alone.
- The repeatable winning shape: **system of record + integration network + control tower + workflow/rules + AI action layer**.
- Incumbents are **fragmented**: strong in one slice, weak across **cross-mode execution**, **document automation**, **finance automation**, and **closed action loops**.
- Build an **event-driven logistics OS** with **LLMs**, **OCR/VLM**, **predictive models**, **optimization**, and **policy engines** — not one monolithic model.
- **Open source** accelerates plumbing (EDI, routing, telematics, workflows); **moat** is your **event graph**, **customer workflows**, **integrations**, and **governed agents**.

---

## 2. Positioning, problem, and solution (pitch core)

### One-line positioning

**[Company Name]** is building an AI-powered **logistics operating system** for freight forwarders, 3PLs, importers, and exporters: **booking, documents, visibility, exceptions, and execution** in one platform instead of **fragmented portals, spreadsheets, email, and disconnected tools**.

### The problem

Teams live across **carrier portals**, **Excel**, **email/chat**, **separate TMS / visibility / finance tools**, and **manual** exceptions and invoice checks. That drives **slow quote-to-book**, **weak multimodal visibility**, **document and compliance risk**, **missed exceptions**, **D&D and service failure cost**, and **ops that do not scale** without linear headcount.

### The solution

One platform: **execution**, **control-tower visibility**, **document and compliance intelligence**, **workflow and approvals**, **customer and carrier portals**, **finance and exceptions**, **AI copilots and domain agents**.

**Three operating modes** (same as blueprint below): **Manual** (single source of truth), **Semi-automated** (rules, templates, integrations, confidence-based automation), **AI-powered** (agents that monitor, recommend, and execute **approved** actions with **audit**).

### Why we win (five design layers)

1. One shared **logistics data model**  
2. One **workflow and approval** engine  
3. One **control tower** for events and exceptions  
4. One **AI layer** that reasons and acts across the stack  
5. One **integration fabric** for carriers, customers, and partners  

> We do not only **show** the problem — we help **solve** it.

---

## 3. Market map (leading platform types)

### Carrier and customer self-service portals

**Pattern:** schedules, booking, amendments, shipping instructions, VGM, templates, dashboards, tracking, basic documents.  
**Example slice:** GreenX-style portals — strong at **carrier self-service**, weak as a **full OS**.

### Freight forwarder and customs operating systems

**Examples:** [CargoWise](https://www.wisetechglobal.com/media/bgdmvntm/wtc-fy24-investor-presentation.pdf), [Flexport Platform](https://www.flexport.com/products/flexport-platform/), [Magaya](https://www.magaya.com/platform/), [Freightos WebCargo](https://www.freightos.com/press-release/as-freight-moves-online-webcargo-introduces-sales-booking-and-management-portal-for-forwarders/).  
**Coverage:** forwarding jobs, consolidation, customs/trade, warehouse touchpoints, customer portals, rates/booking, docs and invoicing.

### Enterprise TMS and procurement

**Examples:** [SAP TM](https://www.sap.com/westbalkans/products/scm/transportation-logistics/features.html), [Oracle OTM](https://www.oracle.com/applications/supply-chain-management/logistics/), [Transporeon](https://www.transporeon.com/en/platform), [Descartes TMS](https://www.descartes.com/sv/node/667).  
**Coverage:** contracts/rates, tendering/procurement, planning/replanning, execution/settlement, analytics/control tower.

### Visibility and control tower

**Examples:** [project44](https://www.project44.com/platform/visibility/), [FourKites](https://www.fourkites.com/platform/), [Shippeo](https://www.shippeo.com/platform-overview), [Maersk Visibility Studio](https://www.maersk.com/digital-services/maersk-visibility-studio), [GoComet](https://www.gocomet.com/).  
**Coverage:** multimodal milestones, predictive ETA, risk/alerts, exceptions, order/inventory linkage, customer visibility, D&D monitoring.

### Last-mile and dispatch

**Examples:** [Bringg](https://www.bringg.com/platform/), [FarEye](https://fareye.com/platform), [Onfleet](https://onfleet.com/).  
**Coverage:** delivery promises, routing, dispatch, driver apps, POD, customer comms, returns.

### AI-enhanced networks

**Examples:** [Uber Freight AI](https://www.uberfreight.com/en-US/newsroom/uber-freight-launches-industry-first-ai-logistics-network-at-scale-ushering), [Loadsmart](https://loadsmart.com/), [project44 MO](https://www.project44.com/supply-chain-ai/mo/), [FourKites Tracy](https://www.fourkites.com/fourkites-ai/agentic-ai/tracy/), [Shippeo AI](https://www.shippeo.com/platform/shippeo-ai).  
**Coverage:** exception triage, procurement hints, document assist, copilots, bounded autonomous actions.

---

## 4. Competitive capability matrix

Abbreviations: **Q/P** quote/procure, **B/E** book/execute, **D/C** docs/compliance, **V/C** visibility/control tower, **Y/L** yard/last mile, **F/A** finance/audit, **API** api/network, **AI** ai/automation. **core** / **some** / **limited** from `platform_feature_matrix.csv`.

| Platform | Segment | Q/P | B/E | D/C | V/C | Y/L | F/A | API | AI |
|----------|-----------|-----|-----|-----|-----|-----|-----|-----|-----|
| GreenX-style portal | Carrier portal | some | core | some | some | limited | limited | limited | limited |
| CargoWise | Forwarder OS | some | core | core | some | some | core | some | limited |
| Flexport | Digital forwarding | some | core | core | core | some | some | some | some |
| Magaya | Forwarder / 3PL | some | core | core | some | some | core | some | limited |
| Freightos WebCargo | Marketplace / booking | core | core | some | some | limited | some | some | some |
| SAP TM | Enterprise TMS | core | core | some | some | some | core | some | some |
| Oracle OTM | Enterprise TMS | core | core | some | some | some | core | some | some |
| Transporeon | Network / execution | core | core | some | core | some | some | core | some |
| Descartes TMS | TMS / audit | core | core | some | some | some | core | some | limited |
| project44 | Visibility / network | some | some | limited | core | limited | limited | core | core |
| FourKites | Control tower | some | some | limited | core | some | limited | some | core |
| Shippeo | Visibility / ETA | some | some | limited | core | limited | limited | some | core |
| Maersk Visibility Studio | Carrier visibility | limited | some | limited | core | limited | some | some | some |
| GoComet | Visibility / ops | some | some | limited | core | some | some | some | some |
| Bringg | Last mile | limited | some | limited | some | core | limited | some | some |
| FarEye | Last mile | limited | some | limited | some | core | limited | some | some |
| Onfleet | Dispatch | limited | some | limited | some | core | limited | some | some |
| Uber Freight | AI network | core | core | limited | core | some | some | core | core |
| Loadsmart | Digital freight | core | core | limited | some | some | some | some | core |
| Shippo | Parcel API | core | core | some | some | limited | some | core | some |
| ShipStation | Parcel software | core | core | some | some | limited | some | some | some |

---

## 5. What leading platforms provide (feature catalog)

*Benchmark packs from public positioning; not exhaustive of every SKU.*

### 5.1 Commercial, pricing, and procurement

**Features:** account hierarchies; customer rate cards; lane rates; surcharges; accessorials; fuel; dimensional pricing; contract vs spot; benchmarking; quote templates; approvals; RFQ/mini-tenders; waterfalls; auto-rebid; scorecards; procurement history; margin controls; next-best carrier / autonomous procurement trends.

**References:** [SAP TM](https://www.sap.com/westbalkans/products/scm/transportation-logistics/features.html), [Transporeon Autonomous Procurement](https://www.transporeon.com/en/platform/freight-marketplace/shipper/autonomous-procurement), [Freightos Rate, Book and Manage](https://www.freightos.com/enterprise/rate-book-manage/), [project44 Freight Procurement Agent](https://www.project44.com/press-releases/project44-launches-ai-freight-procurement-agent-to-cut-freight-spend-and-accelerate-sourcing/).

### 5.2 Booking and shipment execution

**Features:** quote-to-book; sailing/schedule lookup; amend/cancel; allocation/capacity; consolidation/deconsolidation; equipment types; multimodal legs (drayage, port, linehaul, last mile); shipping instructions and VGM; HBL/MBL/AWB/labels/manifests; milestone templates; chain of custody.

**References:** carrier-portal patterns; [Flexport](https://www.flexport.com/products/flexport-platform/); [CargoWise](https://www.wisetechglobal.com/media/bgdmvntm/wtc-fy24-investor-presentation.pdf).

### 5.3 Visibility and control tower

**Features:** milestone ingest (API, EDI, telematics, portals, email); views by carrier/container/shipment/order/SKU; predictive ETA; delay classification; exception queues and ownership; SLA breach; geofence/dwell; D&D; port/congestion/risk overlays; shared partner visibility.

**References:** [project44](https://www.project44.com/platform/visibility/), [FourKites](https://www.fourkites.com/platform/), [Shippeo](https://www.shippeo.com/platform-overview), [Maersk Visibility Studio](https://www.maersk.com/digital-services/maersk-visibility-studio).

### 5.4 Documents, trade, and compliance

**Features:** OCR/classification; extraction from invoices, B/L, POD, customs, arrival notices; template + AI validation; versioning/approvals; customs filing support; compliance and sanctions; HS support; e-sign; packs; audit trails; email-to-workflow.

**References:** [e2open trade compliance](https://www.e2open.com/news/press-releases/e2open-introduces-innovations-in-global-trade-compliance-technology/), [Descartes + Sedna](https://www.descartes.com/resources/knowledge-center/sedna-integrates-descartes-e-customs-automate-customs-declarations), [Ship press on AI + docs](https://www.shippeo.com/resources/explore/press-releases/shippeo-launches-shippeo-ai-turning-trusted-visibility-into-instant-intelligent-action).

### 5.5 Yard, warehouse, last-mile, field

**Features:** dock appointments; yard slotting; gate in/out; dispatch; route optimization; driver apps; POD; returns; WMS receive/pick/pack/ship; labor/equipment visibility.

**References:** [Bringg](https://www.bringg.com/platform/), [FarEye](https://fareye.com/platform), [Onfleet](https://onfleet.com/).

### 5.6 Finance, audit, settlement

**Features:** freight audit; invoice ingest/matching; settlement; accruals; claims; chargebacks; D&D billing; margin analytics; customer billing packs.

**References:** [Descartes TMS](https://www.descartes.com/sv/node/667), [Loadsmart](https://loadsmart.com/).

### 5.7 Platform and administration

**Features:** tenant hierarchy; RBAC; customer/carrier portals; workflow builder; rules; SLA/alerts; API keys and developer portal; audit trail; white-label; mobile.

**References:** [project44 Developer Portal](https://developers.project44.com/), [Transporeon Integrated App Program](https://www.transporeon.com/en/platform/carrier/transporeon-integrated-app-program), [CargoWise Partners](https://partners.wisetechglobal.com/).

---

## 6. Architecture pattern (five layers, data model, integration, roles, workflows)

### 6.1 Five-layer shape

1. Transaction and execution  
2. Integration and network  
3. Control tower and analytics  
4. Workflow, rules, and approvals  
5. AI and optimization  

### 6.2 Canonical objects (normalize cleanly or automation fails)

Customer, shipper, consignee, carrier, lane, contract, quote, booking, order, order line, SKU, shipment, shipment leg, load, stop, task, package, container, vehicle, driver, facility, appointment, document, invoice, event, exception, action, SLA.

### 6.3 Integration fabric

REST/GraphQL, webhooks, EDI (EDIFACT/X12), SFTP, telematics, email ingest, portal-assisted ingest. Productize: sandboxes, mapping templates, partner profiles, monitoring, retries, DLQ.

### 6.4 Roles (workspace per persona)

Customer service, planner, procurement, carrier ops, forwarder ops, customs/trade, warehouse manager, dispatch, driver/courier, finance/audit, admin/integrations.

### 6.5 Workflow model (long-running, not CRUD-only)

Booking, customs docs, exception escalation, delay remediation, POD, invoice dispute, carrier onboarding, etc.

---

## 7. AI in logistics (reality, hype, backbone, agents, UX)

### 7.1 Credible today

ETA prediction; delay/risk scoring; exception prioritization; rebooking/remediation suggestions; OCR/extraction; invoice matching support; procurement recommendations; benchmarking; copilots with **live shipment context**.

*Illustrative refs:* [Shippeo data/AI](https://www.shippeo.com/en/data/data-ai-ml-engine), [project44 MO](https://www.project44.com/supply-chain-ai/mo/), [FourKites Tracy](https://www.fourkites.com/fourkites-ai/agentic-ai/tracy/), [p44 ocean exceptions agent](https://www.project44.com/press-releases/project44-launches-ai-ocean-exceptions-agent-to-autonomously-resolve-rolled-container-disruptions/), [Freightos](https://www.freightos.com/enterprise/rate-book-manage/), [DAT freight matching](https://www.dat.com/solutions/freight-matching).

### 7.2 Mostly hype

Full E2E autonomy without approvals; generic chat without tools; “one model runs the company”; agentic money/docs moves **without** policy, audit, rollback.

### 7.3 Build instead

Shared **logistics event graph**; **tool-using** domain agents; **workflow** for approvals/retries; **policy** guardrails; **model router**; **human takeover** and audit on risk.

### 7.4 AI backbone (multi-model)

- **LLM:** NL UI, summarization, reasoning over context, tool selection  
- **Documents:** OCR, VLM, classification, confidence  
- **Predictive:** ETA, disruption, no-show, D&D risk, procurement scores  
- **Optimization:** route, consolidation, dock slotting, task assignment, carrier pick  
- **Policy:** thresholds, customer rules, regulatory controls, rollback  

### 7.5 Priority agents

Quote, Booking, Document, Visibility, Exception, Procurement, Finance, Support — each bounded by **policy, approvals, confidence, audit**.

### 7.6 UX to win

One **timeline** per shipment/order/load; NL over **real tools**; visible reasoning summaries; simple **approval** for risky moves; **exception-first** cockpit; fast multi-tenant portals; **mobile-first** field.

---

## 8. Market gaps, blueprint, roadmap, reference architecture

### 8.1 Opportunity gaps

Visibility without **action**; heavy TMS config pain; dated forwarder UX/AI; last-mile weak on upstream freight/trade; expensive partner onboarding; bolt-on AI; **sales/ops/compliance/finance/visibility** still siloed.

### 8.2 Blueprint summary

**Target:** event-driven OS; shared model; one control tower; role workspaces; manual -> semi-auto -> AI modes.  
**Wedge:** mid-market forwarders, 3PLs, importers/exporters on email/spreadsheets/disjoint tools.  
**Modules:** portals; quote/procure; booking workspace; control tower; doc/compliance hub; yard/warehouse/delivery; finance/settlement; admin/integration studio; AI command + copilots.

### 8.3 Phased roadmap

| Phase | Deliver | Why |
|-------|---------|-----|
| **1 Manual core** | Tenancy; shipment/order/doc core; portals; manual booking/status; timeline; doc storage; notifications | System of record |
| **2 Semi-automation** | Email/API/EDI ingest; rules; exception queues; templates/validation; basic procurement; self-service | Repeatable ops |
| **3 AI-native action** | Doc, visibility, exception, procurement agents; approvals; predictive ETA/risk | Outperform legacy |
| **4 Network** | Carrier onboarding studio; public APIs/webhooks; marketplace; partner flows; benchmarking | Moat via network |

### 8.4 Reference architecture (surfaces and services)

**Front:** customer portal, carrier portal, ops cockpit, control tower, workflow/admin studio, driver app, AI command.

**Domain:** identity/tenancy, master data, quotes/contracts, bookings/shipments, visibility/events, documents/compliance, yard/warehouse, dispatch/last-mile, finance/settlement, notifications.

**Platform:** API gateway, event bus, workflow, rules, search, files, vector/knowledge, analytics lakehouse, feature store.

**Intelligence:** LLM gateway/agent runtime, OCR extraction, ETA/disruption, optimization, anomaly/fraud.

---

## 9. Investor, client, and GTM narrative

### 9.1 Thesis (investors)

Large fragmented logistics software market; teams need **one execution + AI action** system. **[Company Name]** is that platform layer.

### 9.2 Why now

Digitized but not unified supply chains; vendor fatigue; AI viable for **narrow** workflows; streaming/workflow/OCR/LLM stack mature; demand to move **from visibility to action**.

### 9.3 Wedge and expansion

Start: high manual load (booking, docs, visibility, exceptions). Land: one **high-friction** workflow. Expand: visibility, docs, finance, automation, integrations, AI usage.

### 9.4 Business model (options)

SaaS by tenant/branch/seat; usage by shipment/document/automation; premium AI tier; implementation/services; enterprise/white-label; future network/embedded finance where appropriate.

### 9.5 Moat

Event graph; customer workflow/policy config; integration network; domain agents; switching cost once execution+docs+visibility run here.

### 9.6 Client value (elevator)

**Not another dashboard** — fewer touches, faster execution, better visibility, work **removed** from the team: one platform, one timeline, one workflow engine, one governed AI layer.

**Use cases:** forwarder end-to-end; 3PL multimodal + exceptions; importer/exporter visibility and audit; enterprise needing manual + semi-auto + AI in one place.

**Pilot metrics (fill when validated):** manual status reduction; quote-to-book time; doc processing time; exception response; D&D leakage.

### 9.7 GTM

**ICP / geography / size / volume:** *[fill]*.  
**Buyers:** ops director, logistics mgr, forwarding owner, SC director, procurement lead, CX/ops teams.  
**Entry:** quote/booking, visibility portal, doc/compliance, exception cockpit.  
**Expand:** branches, geos, modes, integrations, agents, finance.

### 9.8 Snippets for meetings

- **30s:** Replace fragmented tools with one AI OS for booking, docs, visibility, exceptions, execution; start manual, automate safely, grow AI-assisted.  
- **60s:** Disconnected tools cause delay, leakage, poor CX; we unify execution, control tower, doc intelligence, automation, bounded agents — scale ops without linear headcount.

### 9.9 Deck outline

Title; problem; why incumbents fall short; solution; product modules; AI modes + safety; customers/use cases; model + GTM; moat; ask/milestones.

### 9.10 FAQ (short)

**Why not TMS + visibility alone?** Stitching remains; advantage is **unified operating model** across execution, docs, visibility, workflow, AI.  
**Fully autonomous?** Highly automatable with **policies, approvals, thresholds, audit**.  
**Defensibility?** Data + workflows + integrations + agents + switching cost.

### 9.11 Before sending

Fill: name, logo, founder story, geography, ICP, pricing, stage, pilots, traction, roadmap, fundraise ask.

---

## 10. Open source and GitHub (unified)

### 10.1 Recommended spine (summary)

1. **Shipping API:** Karrio (+ purplship / commercial SDKs as needed)  
2. **Routing:** OR-Tools + VROOM + OSRM/Valhalla/GraphHopper/openrouteservice  
3. **Warehouse/ops:** Fleetbase, OpenWMS, OpenBoxes (+ openTCS where relevant)  
4. **Tracking:** Traccar, OpenRemote; **geofencing:** Tile38  
5. **Documents:** Tesseract / PaddleOCR / docTR; Haystack / LlamaIndex; invoice2data  
6. **EDI:** StAEDI, Gozer, moov-io/x12, pydifact, apimeister/x12-types/edi-cli, Smooks  
7. **Integration:** Apache Camel + Karavan; optional Airbyte  
8. **Events:** Kafka or Pulsar + Debezium; FastStream/Goka as needed  
9. **Workflow:** Temporal (+ temporal-ai-agent), Camunda, n8n (glue only); Airflow/Dagster/Prefect for batch  
10. **AI/tools:** LangGraph; MCP TypeScript SDK + reference servers; cargofy/ATLAS (pattern)  
11. **Compliance:** moov-io/watchman; opensanctions/yente  
12. **E-sign pattern:** OpenSignLabs/OpenSign (jurisdiction review)  

**Always:** selective reuse; license review; OSS accelerates — **not** the moat.

### 10.2 Master repo index (by technical layer)

| Layer | Repositories |
|--------|----------------|
| Multi-carrier shipping | [karrioapi/karrio](https://github.com/karrioapi/karrio), [EzeeSpace/purplship](https://github.com/EzeeSpace/purplship), [ShipEngine/shipengine-js](https://github.com/ShipEngine/shipengine-js) (vendor SDK) |
| Tracking normalization | [eagle1-sys/whereis-api-v0](https://github.com/eagle1-sys/whereis-api-v0) |
| Truck adapter pattern | [next-tms/freight_kit](https://github.com/next-tms/freight_kit) |
| TMS / OS reference | [fleetbase/fleetbase](https://github.com/fleetbase/fleetbase), [loadpartner/tms](https://github.com/loadpartner/tms) |
| Routing matrix | [Project-OSRM/osrm-backend](https://github.com/Project-OSRM/osrm-backend), [valhalla/valhalla](https://github.com/valhalla/valhalla), [graphhopper/graphhopper](https://github.com/graphhopper/graphhopper), [GIScience/openrouteservice](https://github.com/GIScience/openrouteservice), [opentripplanner/OpenTripPlanner](https://github.com/opentripplanner/OpenTripPlanner) |
| VRP / OR | [google/or-tools](https://github.com/google/or-tools), [VROOM-Project/vroom](https://github.com/VROOM-Project/vroom), [PyVRP/PyVRP](https://github.com/PyVRP/PyVRP) |
| Maritime/domain POC | [hajk1/shipping-line-api](https://github.com/hajk1/shipping-line-api), [datasets/un-locode](https://github.com/datasets/un-locode), [geoapify/un-locode](https://github.com/geoapify/un-locode), [arthurdejong/python-stdnum](https://github.com/arthurdejong/python-stdnum) |
| Trip interchange | [opentripmodel](https://github.com/opentripmodel) org, [developer.opentripmodel.org](https://developer.opentripmodel.org/) |
| Event reference | [ibm-cloud-architecture/refarch-kc](https://github.com/ibm-cloud-architecture/refarch-kc) |
| Scheduling standards | [freightapis/ssc](https://github.com/freightapis/ssc) |
| WMS / yard robots | [openwms/org.openwms](https://github.com/openwms/org.openwms), [openboxes/openboxes](https://github.com/openboxes/openboxes), [openTCS/opentcs](https://github.com/openTCS/opentcs) |
| Telematics | [traccar/traccar](https://github.com/traccar/traccar), [openremote/fleet-management](https://github.com/openremote/fleet-management) |
| Geofence server | [tidwall/tile38](https://github.com/tidwall/tile38) |
| AIS (verify ToS) | [FormerLab/shadow-fleet-tracker-light](https://github.com/FormerLab/shadow-fleet-tracker-light), [reyemb/oss-aisexplorer](https://github.com/reyemb/oss-aisexplorer), [vessel-api](https://github.com/vessel-api) |
| OCR / docs / RAG | [tesseract-ocr/tesseract](https://github.com/tesseract-ocr/tesseract), [PaddlePaddle/PaddleOCR](https://github.com/PaddlePaddle/PaddleOCR), [mindee/doctr](https://github.com/mindee/doctr), [invoice-x/invoice2data](https://github.com/invoice-x/invoice2data), [deepset-ai/haystack](https://github.com/deepset-ai/haystack), [run-llama/llama_index](https://github.com/run-llama/llama_index) |
| Cloud doc patterns | [Azure/ai-document-processing-pipeline](https://github.com/Azure/ai-document-processing-pipeline), AWS IDP samples |
| EDI | [xlate/staedi](https://github.com/xlate/staedi), [walmartlabs/gozer](https://github.com/walmartlabs/gozer), [moov-io/x12](https://github.com/moov-io/x12), [nerdocs/pydifact](https://github.com/nerdocs/pydifact), [apimeister/x12-types](https://github.com/apimeister/x12-types), [apimeister/edi-cli](https://github.com/apimeister/edi-cli), [smooks/smooks](https://github.com/smooks/smooks), [parcelLab-archive/edi-iftmin](https://github.com/parcelLab-archive/edi-iftmin) (archived) |
| Integration | [apache/camel](https://github.com/apache/camel), [apache/camel-karavan](https://github.com/apache/camel-karavan), [airbytehq/airbyte](https://github.com/airbytehq/airbyte) |
| Finance/compliance | [moov-io/watchman](https://github.com/moov-io/watchman), [opensanctions/yente](https://github.com/opensanctions/yente), [AbgarSim/sieve-aml](https://github.com/AbgarSim/sieve-aml), [uktrade/matchbox](https://github.com/uktrade/matchbox), [moov-io](https://github.com/moov-io) org |
| E-sign | [OpenSignLabs/OpenSign](https://github.com/OpenSignLabs/OpenSign) |
| Streaming | [apache/kafka](https://github.com/apache/kafka), [apache/pulsar](https://github.com/apache/pulsar), [debezium/debezium](https://github.com/debezium/debezium), [lovoo/goka](https://github.com/lovoo/goka), [ag2ai/faststream](https://github.com/ag2ai/faststream) |
| Workflow / AI | [temporalio/temporal](https://github.com/temporalio/temporal), [temporalio/sdk-python](https://github.com/temporalio/sdk-python), [temporal-community/temporal-ai-agent](https://github.com/temporal-community/temporal-ai-agent), [camunda/camunda](https://github.com/camunda/camunda), [n8n-io/n8n](https://github.com/n8n-io/n8n), [apache/airflow](https://github.com/apache/airflow), [dagster-io/dagster](https://github.com/dagster-io/dagster), [PrefectHQ/prefect](https://github.com/PrefectHQ/prefect) |
| Agents / MCP | [langchain-ai/langgraph](https://github.com/langchain-ai/langgraph), [modelcontextprotocol/typescript-sdk](https://github.com/modelcontextprotocol/typescript-sdk), [modelcontextprotocol/servers](https://github.com/modelcontextprotocol/servers), [cargofy/ATLAS](https://github.com/cargofy/ATLAS), [fairvisor/edge](https://github.com/fairvisor/edge) |
| Procurement patterns | [openprocurement](https://github.com/openprocurement) org |
| Rules / SaaS billing | [philiprehberger/rb-rule-engine](https://github.com/philiprehberger/rb-rule-engine), [meteroid-oss/meteroid](https://github.com/meteroid-oss/meteroid), [flexprice/flexprice](https://github.com/flexprice/flexprice) |
| Doc gen (check GPL) | [minhajme/freightforward](https://github.com/minhajme/freightforward) and similar |
| ML delay baselines (research) | [MrinaliKarthik/logistics-delay-prediction](https://github.com/MrinaliKarthik/logistics-delay-prediction), [ColbyRobinson/Supply-Chain-Shipment-Delay-Prediction](https://github.com/ColbyRobinson/Supply-Chain-Shipment-Delay-Prediction) |
| Observability | [open-telemetry/opentelemetry](https://github.com/open-telemetry/opentelemetry) |
| Mobile geofence | [koksalmehmet/locus](https://github.com/koksalmehmet/locus) |

### 10.3 Feature pillars -> GitHub (business-oriented map)

Use these tables when scoping **product features** against **reuse vs build**.

#### Pillar A — Commercial, pricing, procurement

| Need | Repos / tools | Notes |
|------|----------------|-------|
| Tender/auction patterns | [openprocurement](https://github.com/openprocurement) | Not freight-native; state machine ideas |
| Rules / approvals | [philiprehberger/rb-rule-engine](https://github.com/philiprehberger/rb-rule-engine) | Rate logic = your domain |
| SaaS metering | [meteroid-oss/meteroid](https://github.com/meteroid-oss/meteroid), [flexprice/flexprice](https://github.com/flexprice/flexprice) | Product billing |
| Unstructured RFQ | Haystack/LlamaIndex (pillar D) | Your schema |
| Full freight marketplace | — | Mostly commercial APIs |

**Gap:** Deep freight procurement **marketplace** is rarely OSS.

#### Pillar B — Booking and execution

| Need | Repos / tools | Notes |
|------|----------------|-------|
| Ocean POC model | [hajk1/shipping-line-api](https://github.com/hajk1/shipping-line-api) | UN/LOCODE, IMO, ISO 6346 |
| Master data | [datasets/un-locode](https://github.com/datasets/un-locode), [geoapify/un-locode](https://github.com/geoapify/un-locode) | |
| Container validation | [python-stdnum](https://github.com/arthurdejong/python-stdnum), [topics/iso6346](https://github.com/topics/iso6346) | |
| Carrier abstraction | Karrio, purplship | Parcel/LTL bias; extend |
| Truck adapters | [next-tms/freight_kit](https://github.com/next-tms/freight_kit) | Pattern |
| TMS refs | Fleetbase, loadpartner/tms | |
| EDIFACT | pydifact | Your maps |
| X12 transport | moov-io/x12, apimeister/x12-types, edi-cli | 204/214/210 class |
| Appointments | [freightapis/ssc](https://github.com/freightapis/ssc) | SSC |
| Partner trip model | opentripmodel | EU road exchange |
| Event-driven ref | refarch-kc | Dated; patterns |

**Gap:** **Live booking** = contracts + carrier systems.

#### Pillar C — Visibility, control tower, exceptions

| Need | Repos / tools | Notes |
|------|----------------|-------|
| GPS core | Traccar | |
| Geofence | Tile38 | |
| Mobile | locus | |
| AIS | shadow-fleet-tracker-light, oss-aisexplorer, vessel-api | Legal/data review |
| Events | Kafka, Debezium | |
| Workflows | Temporal | |
| ML baselines | delay-prediction repos | Not production ETA |
| Road ETAs | OSRM, Valhalla | |

**Gap:** **Normalized milestones** = integrations + DS.

#### Pillar D — Documents, compliance

| Need | Repos / tools | Notes |
|------|----------------|-------|
| OCR | Tesseract, PaddleOCR, docTR | |
| Templates | invoice2data | + AI classification |
| RAG | Haystack, LlamaIndex | |
| E-sign | OpenSign | Legal review |
| Screening | watchman, yente, sieve-aml | |
| Fuzzy match | matchbox | |

**Gap:** Certified **customs filing** mostly regulated.

#### Pillar E — Yard, warehouse, last mile

| Need | Repos / tools | Notes |
|------|----------------|-------|
| WMS | OpenBoxes, OpenWMS | |
| VRP | OR-Tools, VROOM, PyVRP | |
| OS reference | Fleetbase | |
| POD stacks | audit community apps | Security review |
| Drivers | Traccar / mobile | |

**Gap:** Turnkey **dock SaaS** mostly commercial.

#### Pillar F — Finance, audit

| Need | Repos / tools | Notes |
|------|----------------|-------|
| EDI invoices | x12-types, moov-io/x12 | |
| Rails | moov-io | Compliance heavy |
| Match | matchbox + screening | |
| Audit brain | **Your rules** | No dominant OSS |

#### Pillar G — Platform, integrations

| Need | Repos / tools | Notes |
|------|----------------|-------|
| ESB | Camel, Karavan | |
| ETL | Airbyte | |
| Glue | n8n | Not core ledger |
| AI API | MCP SDK, ATLAS | |
| Observability | OpenTelemetry | |

#### Pillar H — AI automation

| Need | Repos / tools | Notes |
|------|----------------|-------|
| Durable agents | temporal-ai-agent, LangGraph | |
| Budgets | fairvisor/edge | |
| MCP patterns | modelcontextprotocol/servers | |

**Gap:** **Your** tools and policies.

### 10.4 Maritime / carrier-portal adjacent (quick list)

Schedule/booking-class features rely on **UN/LOCODE** ([datasets/un-locode](https://github.com/datasets/un-locode)); domain POC **[hajk1/shipping-line-api](https://github.com/hajk1/shipping-line-api)**; **ISO 6346** validation; **pydifact** / archived **[edi-iftmin](https://github.com/parcelLab-archive/edi-iftmin)**; **[freightapis/ssc](https://github.com/freightapis/ssc)**; AIS libs (see index); **production schedules/VGM/booking** = **carrier contracts + APIs**. D&D rule engines mostly **commercial**; you can still win on **workflow + data + alerts + AI on contracts**.

### 10.5 OSS risk checklist

1. **License** (GPL vs Apache/MIT)  
2. **Maintenance and security**  
3. **Boundary** — accelerators vs **your** model/workflows/policies  
4. **Tenant isolation and secrets**  
5. **Operational cost** at scale  

---

## Legacy split files (optional)

The following files remain as **extracts** for easier diffs or sharing slices; **this master document is the canonical combined view:**

- `shipping_logistics_platform_research.md`
- `client_investor_pitch_document.md`
- `platform_feature_matrix.csv`
- `logistics_open_source_shortlist.md`
- `github_reusable_repos_deep_research.md`
- `platform_features_github_mapping.md`

---

*Benchmark links and OSS pointers are informational; validate before relying on them in contracts or compliance.*
