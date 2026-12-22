## Current State Assessment


### Purpose and Position in the Transformation Lifecycle

A **Current State Assessment (CSA)** is a structured, evidence-based diagnosis of how a supply chain is actually designed and operating today. It covers its network structure, processes, technology, data, organization, performance, and risk exposure. It produces the **as-is baseline**, the reference point against which a target-state architecture is designed, a transformation business case is justified, and progress is later measured.

In a tiered supply chain, a **Tier-N supplier** is a supplier that sells to a Tier-(N-1) supplier. Tier 1 suppliers sell directly to the focal company, Tier 2 suppliers sell to Tier 1, and so on. A CSA must treat this tiered structure as a first-class object. Most transformation failures trace back to an as-is picture that is accurate for Tier 1 and speculative beyond it.

The CSA sits at the start of the architecture transformation sequence:

| Lifecycle stage | Question answered | CSA relationship |
| --- | --- | --- |
| Current State Assessment | What do we have, and how well does it work? | This topic |
| Gap analysis | How far is the as-is from where we need to be? | Consumes CSA baseline and maturity scores |
| Target-state design | What should the architecture become? | Constrained by CSA findings |
| Roadmap and change plan | In what order and with what organizational support? | Sequenced by CSA pain points and dependencies |
| Benefits tracking | Did the change deliver value? | Compares against CSA KPI baseline |

**Key Points**

- The CSA describes and measures. It does not design the solution, and mixing the two causes anchoring on pre-selected answers.
- The baseline must be defensible. Every number and claim should trace back to a data source, an interview, or an observation.
- The assessment is time-boxed. Perfect information about every sub-tier supplier is not the goal. Decision-grade information is.

### Scope Definition

Poor scoping is the most common reason assessments stall or produce unusable output. Decide four boundaries explicitly, in writing, before discovery starts.

#### Boundary Decisions

| Boundary | Decision to make | Typical options |
| --- | --- | --- |
| Network depth | How many supplier tiers are mapped? | Tier 1 only; Tier 1-2 for critical items; Tier 1-3 or deeper for high-risk commodities |
| Product scope | Which product families or SKUs? | All; top N by revenue; strategically critical or high-risk BOMs |
| Geographic and legal scope | Which regions, sites, and legal entities? | Global; selected regions; specific plants and DCs |
| Time horizon | Which period forms the baseline? | Trailing 12-24 months, normalized for one-off events |
| Downstream scope | Are customer-side tiers included? | Distributors and channel partners, or upstream only |

#### Architecture Domains

Assess each domain with a consistent set of questions so that findings are comparable.

| Domain | Representative assessment questions |
| --- | --- |
| Network structure | How many nodes and tiers exist? Where are sites located? What are the lead times and modes of transport? |
| Sourcing and supplier base | How concentrated is spend? Which items are single-sourced? How is the base segmented? |
| Process | Which end-to-end processes exist (plan, source, make, deliver, return)? Where are handoffs, rework loops, and manual steps? |
| Application and technology | Which systems support which processes? What is their age, support status, and customization level? |
| Integration | Which interfaces connect internal systems and external partners (EDI, API, flat file, email, portal)? |
| Data | What are the master data owners, quality levels, and definitions? Is there a single source of truth for supplier and item data? |
| Organization and governance | Who owns decisions? What are the roles, skills, and incentives? How are exceptions escalated? |
| Performance | What are the baseline service, cost, cash, and flexibility levels? |
| Risk and compliance | Which disruption, financial, geopolitical, regulatory, and sustainability exposures exist, and how visible are they? |

### Assessment Approach

The assessment runs as a seven-phase flow with a feedback loop. Validation frequently exposes evidence gaps that send the team back to discovery.

```mermaid
flowchart TD
    A[1. Mobilize and Scope] --> B[2. Discover and Collect Evidence]
    B --> C[3. Model the As-Is Architecture]
    C --> D[4. Measure and Baseline Performance]
    D --> E[5. Diagnose Pain Points and Risks]
    E --> F[6. Validate with Stakeholders]
    F -. evidence gaps found .-> B
    F --> G[7. Publish Baseline and Hand Off]
    G --> H[Gap Analysis and Target State Design]
```

| Phase | Core activities | Primary outputs |
| --- | --- | --- |
| 1. Mobilize and scope | Confirm sponsor, scope boundaries, governance, and data access | Assessment charter, data request list |
| 2. Discover and collect | Data extraction, document review, interviews, workshops, site walks | Evidence repository, interview notes |
| 3. Model as-is | Build network map, process catalog, application landscape, data flow diagrams | Architecture blueprint |
| 4. Measure and baseline | Compute KPIs, concentration, lead-time, cost, and maturity metrics | KPI baseline, maturity scorecard |
| 5. Diagnose | Root-cause analysis, risk scoring, pain-point consolidation | Pain-point register, risk register |
| 6. Validate | Fact-check with process owners and suppliers, resolve conflicts | Signed-off findings, assumptions log |
| 7. Publish and hand off | Package deliverables, brief decision-makers | Baseline report, gap-analysis inputs |

### Stakeholders and Governance

A CSA crosses functional boundaries, so ownership must be explicit. A **RACI matrix** (Responsible, Accountable, Consulted, Informed) clarifies who does what.

| Activity | Executive sponsor | Assessment lead | Procurement | Logistics and operations | IT and data | Finance | Suppliers |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Approve scope | A | R | C | C | C | C | I |
| Extract spend and PO data | I | A | R | C | R | C | I |
| Map sub-tier network | I | A | R | C | C | I | C |
| Inventory applications and interfaces | I | A | C | C | R | I | I |
| Validate KPI baseline | I | A | R | R | C | R | I |
| Approve final baseline | A | R | C | C | C | C | I |

**Governance practices**

- Appoint a named **data steward** per source system who certifies that extracts are complete and correctly filtered.
- Keep an **assumptions and exclusions log** from day one. It prevents silent scope drift.
- Hold a weekly evidence review where conflicting statements, such as procurement saying a part is dual-sourced while the BOM shows one approved vendor, are resolved or logged.
- Anchor findings to facts. Distinguish interview opinion from system-of-record evidence.

### Evidence Collection

No single technique is sufficient. Triangulate across at least three sources for every material finding.

| Technique | Best for | Limitations |
| --- | --- | --- |
| Data extraction and analytics | Spend, lead time, OTIF, inventory, cost baselines | Inherits data-quality problems from source systems |
| Process mining on event logs | Actual process paths, rework, cycle times | Requires reliable timestamps and case identifiers |
| Structured interviews | Tacit knowledge, workarounds, pain points | Subjective; affected by recall and politics |
| Workshops | Cross-functional alignment, end-to-end flow validation | Dominant voices can bias results |
| Gemba or site walks | Physical flows, buffers, handling, packaging | Time-consuming; snapshot in time |
| Document review | Contracts, SLAs, policies, supplier scorecards | Documents may not reflect practice |
| Supplier surveys and declarations | Sub-tier identity, capacity, certifications | Response rates and accuracy vary |
| Interface and traffic analysis | Actual EDI/API volumes, error rates | Needs technical access and monitoring tools |

#### Standard Data Request List

1. Supplier master with legal entity, site, and category attributes
2. 12-24 months of purchase order and receipt lines
3. Item master and multi-level bills of material (BOMs)
4. Contracts, price agreements, and service-level terms
5. Inventory snapshots by node and period
6. Transportation and logistics cost and transit-time data
7. Application inventory, interface catalog, and architecture diagrams
8. Existing KPI reports and supplier scorecards
9. Risk registers, audit reports, and compliance attestations
10. Organization charts and role descriptions for supply chain functions

#### Example: On-Time-In-Full Baseline Query

The query below calculates supplier-level delivery performance from purchase order lines. Column names and tolerance rules vary by ERP and should be adapted. The on-time and in-full definitions must be agreed with stakeholders before the baseline is published.

```sql
SELECT supplier_id,
       COUNT(*) AS po_lines,
       AVG(CASE WHEN receipt_date <= promised_date THEN 1.0 ELSE 0 END) AS on_time_rate,
       AVG(CASE WHEN received_qty >= ordered_qty THEN 1.0 ELSE 0 END) AS in_full_rate,
       AVG(CASE WHEN receipt_date <= promised_date
                 AND received_qty >= ordered_qty THEN 1.0 ELSE 0 END) AS otif_rate
FROM purchase_order_lines
WHERE receipt_date BETWEEN '2025-11-01' AND '2026-10-31'
GROUP BY supplier_id;
```

### Multi-Tier Network Mapping

Mapping is the core structural activity of a CSA for tiered supply chains. The aim is a graph in which **nodes** are legal entities and sites, and **edges** are material, information, or financial flows with attributes.

#### Mapping Sequence

1. **Start from the BOM.** Explode multi-level BOMs for in-scope products to list required components and materials.
2. **Attach known suppliers.** Join BOM items to approved vendor lists and PO history to identify Tier 1.
3. **Request sub-tier declarations.** Ask Tier 1 suppliers to name their suppliers for critical components, with site-level locations.
4. **Enrich with external data.** Use commercial supply-network datasets, customs and trade records, and certification registries where licensed.
5. **Reconcile entities.** Resolve duplicates and corporate hierarchies so one legal entity is not counted as several.
6. **Rate confidence.** Tag every node and edge as confirmed, declared, or inferred.

Illustration of how visibility typically fades with depth. The counts shown are the same illustrative values used in the worked example later.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="100%" role="img" aria-labelledby="t1">
<title id="t1">Multi-Tier Visibility Fades with Depth (svg_diagram)</title>
<rect x="0" y="0" width="800" height="420" fill="#ffffff" />
<text x="400" y="16" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f2937">Multi-Tier Visibility Fades with Depth (svg_diagram)</text>
<g stroke="#6b7280" stroke-width="1.5">
<line x1="470" y1="60" x2="300" y2="140" />
<line x1="470" y1="60" x2="470" y2="140" />
<line x1="470" y1="60" x2="640" y2="140" />
<line x1="300" y1="140" x2="230" y2="235" />
<line x1="300" y1="140" x2="370" y2="235" />
<line x1="470" y1="140" x2="510" y2="235" />
<line x1="640" y1="140" x2="650" y2="235" />
<line x1="230" y1="235" x2="300" y2="330" />
<line x1="370" y1="235" x2="300" y2="330" />
<line x1="510" y1="235" x2="580" y2="330" />
<line x1="650" y1="235" x2="580" y2="330" />
<line x1="650" y1="235" x2="740" y2="330" />
</g>
<rect x="420" y="43" width="100" height="34" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="470" y="65" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">OEM</text>
<g font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">
<circle cx="300" cy="140" r="20" fill="#dbeafe" stroke="#2563eb" stroke-width="2" /><text x="300" y="145">A</text>
<circle cx="470" cy="140" r="20" fill="#dbeafe" stroke="#2563eb" stroke-width="2" /><text x="470" y="145">B</text>
<circle cx="640" cy="140" r="20" fill="#dbeafe" stroke="#2563eb" stroke-width="2" /><text x="640" y="145">C</text>
<circle cx="230" cy="235" r="20" fill="#fef3c7" stroke="#d97706" stroke-width="2" /><text x="230" y="240">D</text>
<circle cx="370" cy="235" r="20" fill="#fef3c7" stroke="#d97706" stroke-width="2" /><text x="370" y="240">G</text>
<circle cx="510" cy="235" r="20" fill="#fef3c7" stroke="#d97706" stroke-width="2" /><text x="510" y="240">E</text>
<circle cx="650" cy="235" r="20" fill="#fef3c7" stroke="#d97706" stroke-width="2" /><text x="650" y="240">F</text>
<circle cx="300" cy="330" r="20" fill="#fee2e2" stroke="#dc2626" stroke-width="2" /><text x="300" y="335">H</text>
<circle cx="580" cy="330" r="20" fill="#fee2e2" stroke="#dc2626" stroke-width="2" /><text x="580" y="335">J</text>
<circle cx="740" cy="330" r="20" fill="#fee2e2" stroke="#dc2626" stroke-width="2" /><text x="740" y="335">I</text>
</g>
<g font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#6b7280">
<circle cx="730" cy="235" r="18" fill="#f3f4f6" stroke="#6b7280" stroke-width="2" stroke-dasharray="4 3" /><text x="730" y="241">?</text>
<circle cx="430" cy="330" r="18" fill="#f3f4f6" stroke="#6b7280" stroke-width="2" stroke-dasharray="4 3" /><text x="430" y="336">?</text>
<circle cx="190" cy="330" r="18" fill="#f3f4f6" stroke="#6b7280" stroke-width="2" stroke-dasharray="4 3" /><text x="190" y="336">?</text>
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#1f2937">
<text x="15" y="135" font-weight="bold">Tier 1</text><text x="15" y="152">3/3 mapped (100%)</text>
<text x="15" y="230" font-weight="bold">Tier 2</text><text x="15" y="247">4/8 mapped (50%)</text>
<text x="15" y="325" font-weight="bold">Tier 3</text><text x="15" y="342">3/30 mapped (10%)</text>
</g>
<text x="400" y="385" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Solid circles: mapped suppliers. Dashed "?" circles: suppliers known to exist but not yet mapped. Material flows upward to the OEM.</text>
<text x="400" y="405" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Supplier H feeds both D and G, so A's apparent dual sourcing converges on one Tier 3 node.</text>
</svg>

#### Minimum Node and Edge Attributes

| Object | Attributes |
| --- | --- |
| Node (supplier site) | Legal entity ID, parent company, site ID, country and coordinates, category, capacity, certifications, financial-health indicator, data confidence |
| Edge (flow) | From node, to node, item or material, annual volume or spend, lead time, transport mode, contract status, sole-source flag, data confidence |
| Item | Item ID, description, BOM level, criticality, substitutability, regulatory classification |

**Key Points**

- Tier depth should follow risk and criticality, not uniform effort. Map deeper for single-source, long-lead, regulated, or high-value items.
- Record **confidence** on every mapped element, so decision-makers know which parts of the map are facts and which are estimates.
- Legal entity resolution is essential. The same parent company often appears at multiple tiers, which creates concentration that a name-based list hides.

### Structural and Concentration Metrics

#### Tier Visibility Coverage

Visibility coverage for tier $k$ is the share of suppliers at that tier that have been identified and mapped:

$$V_k = \frac{|S_k^{known}|}{|S_k^{est}|}$$

Here $S_k^{known}$ is the set of mapped Tier-$k$ suppliers and $S_k^{est}$ is the estimated total population at that tier, which must itself be estimated from BOM breadth, supplier declarations, or sampling. Spend-weighted coverage, where each supplier counts by its share of spend, is often more decision-relevant than the head count.

#### Spend Concentration

The **Herfindahl-Hirschman Index (HHI)** is the sum of squared percentage shares across suppliers in a category:

$$HHI = \sum_{i=1}^{n} s_i^2$$

where $s_i$ is supplier $i$'s share in percent, giving a range from near 0 to 10,000. HHI originates in antitrust analysis of market concentration. Applying its threshold bands to supplier bases is an analogy, and published thresholds differ across guideline versions, so treat them as heuristics rather than standards.

#### Dependency and Resilience Indicators

| Metric | Definition | Use |
| --- | --- | --- |
| Sole-source ratio | Share of items or spend with exactly one qualified supplier | Identifies fragility |
| Downstream reach | Number of Tier 1 suppliers (or products) that depend on a sub-tier node | Flags sub-tier choke points |
| Hidden convergence | Shared upstream ancestors among apparently separate suppliers | Reveals false redundancy |
| Time-to-Recover (TTR) | Time for a node to return to full function after a disruption | Input to exposure analysis |
| Time-to-Survive (TTS) | How long the supply chain can match supply to demand after a node fails, given inventory and alternates | Compared against TTR to find exposure |
| Geographic concentration | Share of spend or capacity in one country, region, or hazard zone | Identifies correlated risk |

The TTR and TTS pair, associated with the MIT supply-chain risk-exposure approach, compares recovery time against survival time. A node is a priority exposure when $TTR > TTS$.

### Process and Performance Baseline

#### Process Reference Models

The **SCOR** (Supply Chain Operations Reference) model from ASCM organizes supply chain processes into Plan, Source, Make, Deliver, Return, and Enable in its classic form, and into Orchestrate, Plan, Order, Source, Transform, Fulfill, and Return in the later SCOR Digital Standard. Using a reference model gives the process catalog a common vocabulary and supports benchmarking. Which version an organization uses varies, so confirm which one applies.

For each process, capture:

- Process owner and participating roles
- Inputs, outputs, and triggering events
- Systems used and degree of manual intervention
- Cycle time, touch time, and rework rate
- Known exception paths and workarounds

#### Core KPI Baseline

| KPI | Definition | Notes |
| --- | --- | --- |
| On-time-in-full (OTIF) | Share of order lines delivered on time and in full | Definition of "on time" window must be fixed |
| Perfect order fulfillment | Share of orders meeting all criteria with no errors | Measured at order level |
| Order fulfillment cycle time | Time from order placement to customer receipt | Report median and 90th percentile |
| Supplier lead time and variability | Mean and standard deviation by item and supplier | Variability drives safety stock |
| Inventory days of supply | Inventory value or units over average daily consumption | By node and by tier of stocking location |
| Cash-to-cash cycle time | Days inventory plus days sales outstanding minus days payables | Formula below |
| Total landed cost | Purchase price plus freight, duty, handling, and carrying cost | Needed for fair cost baselines |
| Forecast accuracy and bias | Error between forecast and actual demand | Show by horizon |

Cash-to-cash cycle time:

$$C2C = DIO + DSO - DPO$$

where $DIO$ is days inventory outstanding, $DSO$ is days sales outstanding, and $DPO$ is days payables outstanding.

Perfect order fulfillment is formally measured as the share of orders that meet every criterion. If the component rates $r_i$ (on-time, in-full, damage-free, documentation-accurate) were independent, it could be approximated as:

$$POF \approx \prod_{i} r_i$$

Because failures are often correlated, the order-level measurement is authoritative and the product is only a rough cross-check.

#### Baselining Rules

- Use 12-24 months of data so seasonality is visible, and exclude or flag one-off disruptions such as a plant fire or port closure.
- Report **distributions**, not only averages. Use median, interquartile range, and 90th percentile.
- Freeze the baseline with a version number and date. Later improvements are measured against this frozen reference, and silent redefinition destroys benefit credibility.
- Reconcile any KPI that differs between functions. For example, procurement and logistics often compute lead time from different start events.

### Technology, Integration, and Data Assessment

#### Application Landscape

Catalog every system supporting supply chain processes, including shadow IT such as spreadsheets and email-based workflows. Typical categories include ERP, demand and supply planning, warehouse and transportation management, supplier relationship management, source-to-pay, manufacturing execution, B2B gateways, and visibility or control-tower tools.

Example application inventory record:

```yaml
application_id: APP-0142
name: SupplierPortal
process_domain: Source
functions: [po-collaboration, asn-submission, scorecard-publishing]
build_type: custom
version: 4.2
hosting: on-premises
tiers_supported: [1]
business_owner: Procurement
technical_owner: IT-Integration
users_active: 380
customization_level: high
vendor_support_end: 2027-06
interfaces: [INT-0381, INT-0382]
known_issues:
  - manual re-keying of ASN data into ERP for 30 percent of suppliers
  - no sub-tier visibility fields
```

#### Integration Assessment

For each interface, record the counterpart, pattern (EDI, API, file transfer, portal, email, manual), frequency, volume, error rate, and monitoring approach. Integration findings that are common in tiered supply chains include:

- Tier 1 suppliers integrated by EDI or API, while Tier 2 and below communicate by email and spreadsheet.
- Multiple conflicting identifiers for the same supplier across systems.
- Batch latency that makes shipment and inventory signals stale when decisions are made.

#### Data Quality Assessment

Score key data domains (supplier master, item master, BOM, lead-time parameters) on the following dimensions:

| Dimension | Example test |
| --- | --- |
| Completeness | Percentage of supplier records with site, country, and category populated |
| Accuracy | Sampled records verified against source documents |
| Consistency | Same supplier carrying the same ID and name across systems |
| Timeliness | Age of lead-time and capacity parameters since last review |
| Uniqueness | Duplicate supplier or item records |
| Ownership | A named, accountable data owner exists |

### Risk and Compliance Posture

The CSA records current exposure and current controls. Mitigation design belongs to the target state.

#### Risk Scoring

The **FMEA** (Failure Mode and Effects Analysis) Risk Priority Number is a widely used scoring method:

$$RPN = S \times O \times D$$

where $S$ is severity, $O$ is occurrence likelihood, and $D$ is detectability (a higher score means the failure is harder to detect), each commonly rated 1-10. Sub-tier opacity raises $D$, which is why unmapped tiers inflate risk scores.

| Risk category | Example as-is evidence |
| --- | --- |
| Supply continuity | Sole-source items; TTR greater than TTS at critical nodes |
| Financial | Supplier credit-health deterioration; payment-term stress |
| Geopolitical and trade | Regional concentration; tariff and export-control exposure |
| Regulatory and sustainability | Forced-labor, deforestation, conflict-minerals, and due-diligence obligations |
| Cyber and information | Weak access controls on supplier portals; unmanaged third-party connections |
| Natural hazard | Sites in flood, seismic, or heat-stress zones |

Regulatory obligations, such as supply chain due diligence and import-ban laws, are version- and jurisdiction-dependent, and timelines change. Verify current applicability with legal counsel rather than relying on a static list in the assessment.

### Maturity Scoring

A maturity model converts qualitative findings into comparable scores. The scale below is a common five-level pattern. Organizations often adapt it.

| Level | Name | Typical characteristics |
| --- | --- | --- |
| 1 | Ad hoc | Reactive, person-dependent, undocumented |
| 2 | Repeatable | Basic processes exist but are siloed and inconsistently followed |
| 3 | Defined | Standardized, documented, and measured processes |
| 4 | Managed | Quantitatively controlled, integrated across functions and key suppliers |
| 5 | Optimized | Continuous improvement, predictive and end-to-end orchestrated |

With domain weights $w_d$ that sum to 1, the overall maturity score is:

$$M = \sum_{d=1}^{n} w_d \, m_d \quad \text{where} \quad \sum_{d=1}^{n} w_d = 1$$

and the gap for each domain, used later in gap analysis, is:

$$\Delta_d = m_d^{target} - m_d^{current}$$

Domain weights are a judgment call. Agree on them with the sponsor before scoring so weights are not tuned to a preferred outcome.

### Worked Example

**Example**

A fictional electronics OEM wants a structural view of its upstream network for one product line. Discovery produced the following data: nine supplier relationships below Tier 1, three Tier 1 suppliers, visibility estimates by tier, and Tier 1 spend shares of 55, 25, and 20 percent. The script derives tiers, visibility coverage, spend concentration, sole-source relationships, sub-tier downstream reach, and hidden convergence. Behavior can vary slightly by NetworkX version, though these functions are stable core APIs.

```python
import networkx as nx

# supplier -> customer flows (OEM is the focal company)
edges = [
    ("D", "A"), ("G", "A"), ("E", "B"), ("F", "C"),
    ("H", "D"), ("H", "G"), ("I", "F"), ("J", "E"), ("J", "F"),
    ("A", "OEM"), ("B", "OEM"), ("C", "OEM"),
]
G = nx.DiGraph(edges)

# Tier = shortest-path hops from the supplier to the focal company
dist = nx.single_source_shortest_path_length(G.reverse(), "OEM")
tier = {n: d for n, d in dist.items() if n != "OEM"}
tier1 = {n for n, t in tier.items() if t == 1}

# Visibility coverage: (known, estimated) suppliers per tier (illustrative)
coverage = {1: (3, 3), 2: (4, 8), 3: (3, 30)}
print("Tier visibility coverage")
for k, (known, est) in sorted(coverage.items()):
    print(f"  Tier {k}: {known}/{est} = {known / est:.0%}")

# Spend concentration across Tier 1 (HHI on a 0-10,000 scale)
spend = {"A": 55, "B": 25, "C": 20}
total = sum(spend.values())
hhi = sum((v / total * 100) ** 2 for v in spend.values())
print(f"Tier-1 spend HHI: {hhi:.0f}")

# Sole-source relationships: the customer has exactly one supplier
sole = [(u, v) for v in G.nodes for u in G.predecessors(v)
        if G.in_degree(v) == 1]
print("Sole-source relationships:", sorted(sole))

# Downstream reach of sub-tier nodes onto Tier 1 suppliers
rows = []
for n, t in tier.items():
    if t >= 2:
        rows.append((n, t, sorted(nx.descendants(G, n) & tier1)))
rows.sort(key=lambda r: (-len(r[2]), r[0]))
print("Sub-tier downstream reach")
for n, t, dep in rows:
    print(f"  {n} (Tier {t}) -> Tier-1 dependents: {dep}")

# Hidden convergence: suppliers with 2+ sources that share upstream ancestors
print("Hidden convergence")
for n in sorted(tier):
    preds = list(G.predecessors(n))
    if len(preds) >= 2:
        common = set.intersection(*(nx.ancestors(G, p) for p in preds))
        if common:
            print(f"  {n}: multiple sources converge on {sorted(common)}")
```

**Output**

```text
Tier visibility coverage
  Tier 1: 3/3 = 100%
  Tier 2: 4/8 = 50%
  Tier 3: 3/30 = 10%
Tier-1 spend HHI: 4050
Sole-source relationships: [('E', 'B'), ('F', 'C'), ('H', 'D'), ('H', 'G'), ('J', 'E')]
Sub-tier downstream reach
  J (Tier 3) -> Tier-1 dependents: ['B', 'C']
  D (Tier 2) -> Tier-1 dependents: ['A']
  E (Tier 2) -> Tier-1 dependents: ['B']
  F (Tier 2) -> Tier-1 dependents: ['C']
  G (Tier 2) -> Tier-1 dependents: ['A']
  H (Tier 3) -> Tier-1 dependents: ['A']
  I (Tier 3) -> Tier-1 dependents: ['C']
Hidden convergence
  A: multiple sources converge on ['H']
```

**Interpretation**

- Visibility drops sharply with depth. Decisions about Tier 3 are being made on 10 percent coverage, so any Tier 3 conclusion carries low confidence. Prioritize mapping effort for the critical-item paths.
- A Tier 1 spend HHI of 4,050 indicates that spend is heavily concentrated in supplier A.
- Supplier A appears dual-sourced at Tier 2 (D and G), but both depend on Tier 3 supplier H. The redundancy is false at the Tier 3 level.
- Supplier J is the only Tier 3 node that affects two Tier 1 suppliers (B and C), so it has the widest downstream reach in this graph.
- Four of the five sole-source relationships are at Tier 2 or below, where visibility is weakest. This is the pattern the CSA is meant to expose.

### Findings Synthesis and Hand-Off

#### Pain-Point Register

Consolidate all findings into a single register so they can be prioritized and traced to evidence.

| ID | Domain | Finding | Evidence | Impact | Root cause (preliminary) |
| --- | --- | --- | --- | --- | --- |
| PP-01 | Network | A's Tier 2 sources converge on one Tier 3 node | BOM explosion and supplier declaration | High continuity risk | No sub-tier mapping process |
| PP-02 | Data | Supplier IDs inconsistent across ERP and portal | Data quality test | Delays, duplicate payments | No master data ownership |
| PP-03 | Integration | ASN data re-keyed manually for 30 percent of suppliers | Interface analysis | Receipt delays, errors | Portal lacks ERP integration |

#### Root-Cause Techniques

- **5 Whys** to trace a symptom to a systemic cause
- **Ishikawa (fishbone) diagrams** to separate people, process, technology, data, and policy causes
- **Pareto analysis** to find the small number of causes behind most of the impact

#### Prioritization Heuristic

A simple scoring heuristic ranks pain points for hand-off to gap analysis:

$$P = \frac{V \times U}{E}$$

where $V$ is value at stake, $U$ is urgency or risk exposure, and $E$ is estimated effort to address, each scored on a consistent scale. It is a ranking aid, not a decision rule, and should be reviewed with sponsors.

#### Deliverables Checklist

| Deliverable | Contents |
| --- | --- |
| As-is architecture blueprint | Business, process, application, data, and integration views |
| Multi-tier network map | Nodes, edges, confidence ratings, tier coverage |
| Process catalog | Owners, steps, systems, exceptions |
| Application and interface inventory | Systems, versions, support status, interfaces |
| KPI baseline | Frozen, versioned metric set with definitions |
| Risk register | Scored exposures with evidence |
| Maturity scorecard | Domain scores and weights |
| Pain-point register | Prioritized findings with root causes |
| Assumptions and exclusions log | Everything estimated, excluded, or unverified |

### Common Pitfalls

| Pitfall | Consequence | Countermeasure |
| --- | --- | --- |
| Mapping only Tier 1 | False sense of resilience | Extend depth for critical items and report coverage explicitly |
| Solution bias | Findings bent to justify a pre-selected tool | Separate assessment from design; require evidence for every finding |
| Relying on interviews alone | Opinion mistaken for fact | Triangulate with system data and observation |
| Unstable KPI definitions | Baseline cannot be defended | Freeze definitions and version the baseline |
| Treating data as clean | Wrong conclusions from duplicates and stale fields | Run data quality tests before analysis |
| Scope creep | Assessment never finishes | Time-box and log deferred items |
| Ignoring workarounds | Missed hidden processes | Observe actual practice and review spreadsheets and email flows |
| Skipping validation | Stakeholder rejection of the baseline | Fact-check findings with process owners before publishing |

**Conclusion**

A Current State Assessment gives a transformation program an honest, measurable starting point. In tiered supply chains its value depends on three disciplines: mapping the network beyond Tier 1 with explicit confidence ratings, measuring performance and risk against a frozen and defensible baseline, and keeping description separate from solution design. When these hold, the later gap analysis, target-state design, and benefits tracking all rest on evidence rather than assumption.

**Related Topics**

- Gap Analysis and Target State Definition
- Multi-Tier Supply Network Mapping and Sub-Tier Visibility
- Supplier Segmentation and Criticality Classification
- Supply Chain Maturity Models and Benchmarking
- Process Mining for Supply Chain Operations
- Supply Chain Risk Exposure Analysis (Time-to-Recover and Time-to-Survive)
- Master Data Governance for Supplier and Item Data
- Transformation Roadmap Sequencing
- Stakeholder Change Impact Analysis
- Business Case and Benefits Baseline Development