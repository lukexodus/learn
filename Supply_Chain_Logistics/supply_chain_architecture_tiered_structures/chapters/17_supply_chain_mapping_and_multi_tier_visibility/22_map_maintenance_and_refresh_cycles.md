## Map Maintenance and Refresh Cycles


A supply chain map is a snapshot of a network that never stops changing. Suppliers change ownership, relocate plants, switch sub-tier sources, go insolvent, or are sanctioned. Without a deliberate maintenance discipline, a map that was accurate at launch degrades into a liability: it produces false confidence, misses risk exposure, and fails audits. This reference covers why maps decay, how to design refresh cycles, the data pipelines and governance that sustain them, and how to measure map health.

### 1. Why Maps Decay

**Key Points**

- Supply networks exhibit continuous churn at every tier. Lower tiers (Tier 2 and beyond) typically change faster and are observed less reliably than Tier 1.
- Decay is not uniform. A small subset of nodes (critical, single-sourced, high-spend) drives most of the risk, so freshness requirements should be differentiated.
- Map data has several distinct decay mechanisms, each needing a different detection method.

| Decay Mechanism | Example | Typical Detection Signal |
| --- | --- | --- |
| Entity change | Supplier acquired, renamed, merged, or dissolved | Corporate registry feeds, M&A news, legal entity identifier (LEI) updates |
| Location change | Plant relocated, new site added, site closed | Supplier attestation, shipment origin data, satellite or news signals |
| Relationship change | Tier 1 switches its Tier 2 source for a component | Bill of materials (BOM) revisions, ASN and customs data, supplier re-survey |
| Attribute drift | Certifications expire, capacity changes, risk score shifts | Certificate expiry dates, audit results, financial signals |
| Coverage gap growth | New parts or programs added without sub-tier mapping | Part-to-supplier coverage reports |
| Data quality erosion | Duplicate entities, stale contacts, unresolved identifiers | Entity resolution match rates, validation rules |

### 2. Refresh Cycle Design Principles

A refresh cycle is the scheduled or event-driven process that re-validates and updates map content. Robust designs combine three trigger types.

**Trigger Types**

- **Scheduled (time-based):** Calendar-driven re-validation, for example quarterly for critical nodes and annually for long-tail nodes.
- **Event-driven:** Immediate updates when an external or internal event occurs (sanction listing, plant fire, insolvency filing, acquisition announcement, engineering change order).
- **Threshold-driven:** Triggered when a measured quality metric crosses a limit, such as coverage falling below a target or average record age exceeding a maximum.

### 3. Tiered Refresh Cadence by Criticality

Uniform refresh wastes effort on low-risk nodes and starves critical ones. A common approach is to segment nodes by criticality and assign cadences accordingly.

| Segment | Definition (illustrative) | Full Re-validation | Passive Monitoring | Event Response SLA |
| --- | --- | --- | --- | --- |
| Critical | Single or sole source, high revenue impact, long lead time, regulated content | Quarterly | Continuous (daily feeds) | Within 24 hours |
| Important | Dual-sourced, moderate impact | Semi-annually | Weekly | Within 3 business days |
| Standard | Multi-sourced, commodity, low impact | Annually | Monthly | Within 10 business days |
| Long-tail | Low spend, easily substituted | Every 18 to 24 months or on trigger only | Opportunistic | Best effort |

**Note:** The cadences above are illustrative starting points. [Inference] Appropriate intervals depend on industry volatility, regulatory obligations, and organizational risk appetite, and should be calibrated against observed change rates.

### 4. Data Freshness and Staleness Metrics

Maintenance must be measurable. Track freshness at the record and map level.

**Record-level attributes**

- `last_verified_date`: when a human or authoritative source last confirmed the record.
- `last_updated_date`: when any field last changed.
- `verification_source`: supplier attestation, registry, audit, inferred, or third-party feed.
- `confidence_score`: a numeric or categorical confidence value.

**Staleness (age) of a record**

$$A_i = t_{now} - t_{verified,i}$$

**Staleness ratio** for a segment with $N$ records and a maximum allowed age $A_{max}$:

$$S = \frac{\left|\{ i : A_i > A_{max} \}\right|}{N}$$

**Freshness-weighted map health index**, weighting each node by criticality weight $w_i$ and using an exponential decay with half-life $h$:

$$H = \frac{\sum_{i=1}^{N} w_i \cdot 2^{-A_i / h}}{\sum_{i=1}^{N} w_i}$$

A value of $H$ near 1 indicates a fresh, well-maintained map; a falling $H$ signals decay. The exponential form is a modeling choice, and the half-life $h$ should be tuned per segment.

**Other key health indicators**

- **Tier coverage:** percentage of spend or parts mapped to Tier 2, Tier 3, and deeper.
- **Verification rate:** share of records verified within their cadence window.
- **Change detection latency:** mean time between a real-world change and its reflection in the map.
- **Entity resolution quality:** duplicate rate, unresolved identifier rate.
- **Supplier response rate:** share of survey requests answered on time.

### 5. Refresh Workflow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="100%" role="img">
<title>Map Refresh Cycle (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Map Refresh Cycle (svg_diagram)</text>
<rect x="20" y="60" width="130" height="60" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="85" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#0d3c73">1. Detect</text>
<text x="85" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0d3c73">signals and triggers</text>
<rect x="180" y="60" width="130" height="60" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="245" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1b4d1f">2. Collect</text>
<text x="245" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b4d1f">feeds and surveys</text>
<rect x="340" y="60" width="130" height="60" rx="8" fill="#fff8e1" stroke="#f9a825" />
<text x="405" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#6b4a00">3. Resolve</text>
<text x="405" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#6b4a00">match and dedupe</text>
<rect x="500" y="60" width="130" height="60" rx="8" fill="#fce4ec" stroke="#c2185b" />
<text x="565" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#7a0d3a">4. Validate</text>
<text x="565" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#7a0d3a">rules and review</text>
<rect x="500" y="200" width="130" height="60" rx="8" fill="#ede7f6" stroke="#5e35b1" />
<text x="565" y="226" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#2f1a66">5. Publish</text>
<text x="565" y="244" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#2f1a66">version and notify</text>
<rect x="340" y="200" width="130" height="60" rx="8" fill="#e0f2f1" stroke="#00796b" />
<text x="405" y="226" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#004d40">6. Measure</text>
<text x="405" y="244" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#004d40">health metrics</text>
<rect x="180" y="200" width="130" height="60" rx="8" fill="#f3e5f5" stroke="#8e24aa" />
<text x="245" y="226" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#4a1259">7. Improve</text>
<text x="245" y="244" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#4a1259">tune cadence</text>
<line x1="150" y1="90" x2="178" y2="90" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="310" y1="90" x2="338" y2="90" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="470" y1="90" x2="498" y2="90" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="565" y1="120" x2="565" y2="198" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="500" y1="230" x2="472" y2="230" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="340" y1="230" x2="312" y2="230" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<path d="M245 200 L245 160 L85 160 L85 122" fill="none" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<text x="165" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">feedback loop</text>
</svg>

**Workflow stages**

1. **Detect:** Scheduled jobs, threshold alerts, and external event monitors raise refresh tasks.
2. **Collect:** Pull from structured feeds (corporate registries, customs and trade data, financial and news signals), supplier self-service portals, targeted surveys, and internal systems (ERP, PLM, procurement).
3. **Resolve:** Match incoming records to existing entities using identifiers (DUNS, LEI, tax ID) and fuzzy matching on name and address; merge duplicates and preserve lineage.
4. **Validate:** Apply rule checks and route low-confidence or high-impact changes to human review.
5. **Publish:** Commit a new map version, notify affected stakeholders, and update downstream risk models.
6. **Measure:** Recompute health metrics and compare against targets.
7. **Improve:** Adjust cadences, sources, and thresholds based on observed change rates and misses.

### 6. Data Sources and Their Refresh Characteristics

| Source | What It Refreshes | Typical Latency | Reliability Notes |
| --- | --- | --- | --- |
| Supplier self-attestation portals | Tier 1 to Tier 2 relationships, sites, certifications | Cycle-dependent (weeks) | Depends on supplier cooperation and honesty; needs verification |
| ERP / procurement systems | Tier 1 identities, spend, parts | Near real-time | Rarely contains sub-tier data |
| BOM and PLM systems | Part-to-component structure | Event-driven (engineering changes) | Accuracy depends on BOM governance |
| Trade and customs data | Shipment-level supplier and origin links | Days to weeks | Coverage varies by country and mode; often masks true suppliers |
| Corporate registries and LEI data | Ownership, legal status, addresses | Days to weeks | Strong for legal entities, weaker for operational sites |
| News, sanctions, and adverse-media feeds | Events, sanctions, litigation | Minutes to hours | Requires entity matching and noise filtering |
| Geospatial and satellite signals | Site activity, disruptions | Hours to days | [Unverified] Interpretation accuracy varies by provider and use case |
| Audits and inspections | Site conditions, compliance | Audit-cycle dependent | High trust but sparse and expensive |

### 7. Event-Driven Refresh

Event-driven updates keep the map current between scheduled cycles. A typical event pipeline follows the pattern: ingest, match to map entities, score impact, and dispatch a task.

**Example**

```python
from dataclasses import dataclass
from datetime import datetime, timedelta

@dataclass
class Node:
    node_id: str
    criticality: str          # "critical" | "important" | "standard" | "long_tail"
    last_verified: datetime

MAX_AGE = {
    "critical": timedelta(days=90),
    "important": timedelta(days=180),
    "standard": timedelta(days=365),
    "long_tail": timedelta(days=730),
}

EVENT_SLA = {
    "critical": timedelta(hours=24),
    "important": timedelta(days=3),
    "standard": timedelta(days=10),
    "long_tail": timedelta(days=30),
}

def is_stale(node: Node, now: datetime) -> bool:
    return (now - node.last_verified) > MAX_AGE[node.criticality]

def handle_event(event: dict, node_index: dict[str, Node], now: datetime) -> list[dict]:
    """Create refresh tasks for nodes matched by an external event."""
    tasks = []
    for node_id in event.get("matched_node_ids", []):
        node = node_index.get(node_id)
        if node is None:
            continue
        tasks.append({
            "node_id": node_id,
            "reason": event["type"],          # e.g. "sanction_listing", "plant_fire"
            "due": now + EVENT_SLA[node.criticality],
            "priority": "high" if node.criticality == "critical" else "normal",
        })
    return tasks

def scheduled_refresh_queue(nodes: list[Node], now: datetime) -> list[Node]:
    """Return nodes whose verification age exceeds their segment limit."""
    return sorted(
        (n for n in nodes if is_stale(n, now)),
        key=lambda n: n.last_verified,       # oldest first
    )
```

**Output**

`handle_event` returns a list of task dictionaries with a due timestamp derived from the node's criticality SLA. `scheduled_refresh_queue` returns stale nodes ordered from oldest verification to newest, so the most decayed records are re-validated first.

### 8. Versioning and Change Management

Maps should be treated like controlled data assets, not overwritten in place.

- **Versioned snapshots:** Store immutable snapshots (or temporal validity ranges) so the map "as of" any past date can be reconstructed for audits and incident forensics.
- **Bitemporal modeling:** Track both *valid time* (when the fact was true in the real world) and *transaction time* (when the map learned of it). This distinguishes late discovery from late change.
- **Change logs:** Record who or what changed a record, the source, the prior value, and the justification.
- **Diff and impact review:** Before publishing, compute diffs between versions and flag changes affecting critical nodes.

**Example: temporal record**

```sql
CREATE TABLE supplier_relationship (
    relationship_id   BIGINT PRIMARY KEY,
    buyer_node_id     BIGINT NOT NULL,
    supplier_node_id  BIGINT NOT NULL,
    part_id           BIGINT,
    tier              SMALLINT NOT NULL,
    valid_from        DATE NOT NULL,        -- real-world validity start
    valid_to          DATE,                 -- NULL = currently valid
    recorded_at       TIMESTAMP NOT NULL,   -- when the map learned of it
    superseded_at     TIMESTAMP,            -- when this row was replaced
    source            VARCHAR(50) NOT NULL,
    confidence        NUMERIC(3,2) CHECK (confidence BETWEEN 0 AND 1)
);

-- Relationships valid on a given real-world date, as known today
SELECT *
FROM supplier_relationship
WHERE valid_from <= DATE '2025-06-30'
  AND (valid_to IS NULL OR valid_to > DATE '2025-06-30')
  AND superseded_at IS NULL;
```

### 9. Governance and Ownership

Clear accountability prevents maps from being "everyone's job and no one's."

| Role | Responsibility |
| --- | --- |
| Map owner (data product owner) | Sets standards, cadences, and health targets; accountable for overall quality |
| Supply chain data steward | Reviews changes, resolves entity conflicts, manages source integrations |
| Category / commodity manager | Validates supplier relationships and sub-tier disclosures for their categories |
| Supplier relationship owner | Drives supplier response and escalation |
| Risk and compliance | Defines event triggers, sanctions and regulatory requirements |
| IT / data engineering | Operates pipelines, monitoring, and access controls |

**Governance controls**

- A documented refresh policy with cadences per segment and named owners.
- Service-level agreements for event response and verification.
- Escalation paths for unresponsive suppliers.
- Periodic audits of a sample of map records against ground truth.
- Access controls, since maps often contain commercially sensitive and personal data.

### 10. Supplier Engagement in Refresh Cycles

Sub-tier visibility usually depends on supplier cooperation, so refresh design must minimize supplier burden while maximizing data quality.

- **Pre-populate, then confirm:** Send suppliers their current record for confirmation or correction rather than a blank form.
- **Contractual obligation:** Include notification clauses requiring suppliers to report ownership changes, site changes, and sub-tier changes within a defined window.
- **Single request, many consumers:** Consolidate survey requests across internal teams to reduce fatigue.
- **Incentives and feedback:** Share benefits of participation and report back on how data is used.
- **Escalation ladder:** Reminder, manager escalation, and formal notice for non-response, with a fallback to inferred data flagged with lower confidence.

### 11. Handling Uncertainty and Inferred Data

Not every node can be verified directly. Maintain integrity by labeling how each fact was obtained.

| Provenance Class | Description | Suggested Treatment |
| --- | --- | --- |
| Verified | Confirmed by supplier attestation or audit within cadence | Full weight |
| Corroborated | Supported by two or more independent sources | High weight |
| Inferred | Derived from trade data, models, or analogous relationships | Reduced weight; schedule verification |
| Stale | Past its maximum age without re-verification | Flag; exclude or discount in risk scoring |
| Unknown | Known gap in the map | Track as a coverage gap; prioritize by criticality |

Confidence can be decayed over time to reflect aging evidence:

$$c_i(t) = c_{i,0} \cdot e^{-\lambda \, (t - t_{verified,i})}$$

where $c_{i,0}$ is the confidence at verification and $\lambda$ is a decay rate tuned per source type. [Speculation] Selecting $\lambda$ values empirically from historical change rates is likely more defensible than choosing them by convention.

### 12. Automation and Tooling Patterns

- **Orchestration:** Workflow schedulers run scheduled refresh jobs and manage task queues.
- **Streaming ingestion:** Event buses handle news, sanctions, and shipment feeds for low-latency triggers.
- **Entity resolution services:** Matching engines combine deterministic identifier matching with probabilistic name and address matching.
- **Graph databases:** Property graphs represent multi-tier relationships and support traversal queries such as "all Tier 3 sources of component X" and blast-radius analysis after an event.
- **Data quality monitors:** Rule engines and anomaly detection flag sudden drops in coverage, spikes in duplicates, or unexpected relationship removals.
- **Human-in-the-loop review:** Queue-based interfaces for low-confidence matches and high-impact changes.

**Example: graph traversal for post-event impact**

```cypher
// Find all products exposed to a Tier 3 supplier affected by an event
MATCH path = (p:Product)<-[:SUPPLIES*1..3]-(s:Supplier {id: $affected_supplier_id})
WHERE ALL(r IN relationships(path) WHERE r.valid_to IS NULL)
RETURN p.id AS product_id,
       length(path) AS tier_depth,
       [n IN nodes(path) | n.name] AS supply_path
ORDER BY tier_depth;
```

**Output**

Each row lists an exposed product, the tier depth at which the affected supplier sits, and the named supply path. Only currently valid relationships (`valid_to IS NULL`) are traversed, so results reflect the present map.

### 13. Refresh Cycle Calendar Example

A practical annual rhythm coordinates recurring activities.

| Period | Activity |
| --- | --- |
| Continuous | Event monitoring, automated feed ingestion, data quality checks |
| Weekly | Review high-priority alerts and unresolved entity matches |
| Monthly | Health metric report; refresh passive-monitoring segments |
| Quarterly | Full re-validation of critical nodes; governance review; supplier notification audit |
| Semi-annual | Re-validation of important nodes; source performance review |
| Annual | Re-validation of standard nodes; cadence and policy recalibration; ground-truth sample audit |
| Ad hoc | Post-incident deep refresh of affected sub-networks |

### 14. Common Failure Modes

- **One-time mapping projects:** The map is built once, never funded for upkeep, and decays within months.
- **Uniform cadence:** Effort spread evenly leaves critical nodes under-monitored.
- **No provenance:** Inferred and verified data are indistinguishable, giving false confidence.
- **Overwrite without history:** Past states cannot be reconstructed for audits or root-cause analysis.
- **Survey fatigue:** Repeated, duplicative supplier requests lower response rates and data quality.
- **Weak entity resolution:** Duplicates and mismatches cause missed events and double-counted exposure.
- **No ownership:** Nobody is accountable for freshness targets.
- **Ignoring lower tiers:** Refresh effort concentrates on Tier 1 because it is easiest, leaving deeper tiers stale.

### 15. Best Practices Checklist

- Segment nodes by criticality and set differentiated cadences.
- Combine scheduled, event-driven, and threshold-driven triggers.
- Store `last_verified_date`, source, and confidence on every record.
- Version the map and model both valid time and transaction time.
- Measure and publish freshness, coverage, and latency metrics on a recurring basis.
- Pre-populate supplier requests and consolidate engagement.
- Automate ingestion and entity resolution, and reserve human review for low-confidence or high-impact changes.
- Assign named owners and document a refresh policy with SLAs.
- Periodically audit against ground truth and recalibrate cadences using observed change rates.

**Conclusion**

Map maintenance converts a static mapping deliverable into a living capability. Effective programs pair risk-tiered refresh cadences with event-driven updates, quantify freshness and confidence so decay is visible, preserve history through versioning, and assign clear ownership. The result is a supply chain map that stays decision-grade as the underlying network evolves.

**Related Topics**

- Entity Resolution and Master Data for Supplier Networks
- Sub-Tier Discovery Techniques (BOM Tracing, Trade Data Analytics)
- Supplier Self-Service Portals and Attestation Design
- Event Monitoring and Early-Warning Systems
- Graph Data Models for Multi-Tier Networks
- Data Quality Frameworks and Provenance Tracking
- Supply Chain Risk Scoring and Confidence Weighting
- Regulatory Drivers for Traceability and Due Diligence Refresh Obligations