## Third Party Data and Trade Data Analytics


### Introduction and Scope

**Multitier visibility** is the ability of a focal company (typically a brand owner or OEM) to identify and monitor suppliers beyond its direct (Tier-1) suppliers, including Tier-2, Tier-3, and raw-material origins. **Supply chain mapping** is the process of representing those organizations, facilities, products, and flows as a structured network.

A focal company's internal systems (ERP, procurement, ASN/EDI feeds) record transactions only with its direct counterparties. Deeper tiers have no contractual data-sharing obligation to the buyer, so visibility must be assembled from external evidence. **Third-party data** is any data produced or aggregated by an organization other than the focal company and its direct suppliers. **Trade data analytics** is the discipline of turning customs, shipping, and trade-statistics records into supplier relationships, flow volumes, concentration metrics, and risk signals.

This reference covers:

- The taxonomy of third-party data sources
- Identifier and classification systems
- Anatomy of customs and bill of lading (BoL) records
- A reference pipeline architecture
- Entity resolution
- Multitier relationship inference
- Analytical techniques
- Confidence scoring
- Knowledge graph integration
- Data quality limits, compliance, and operational practices

### Why Third-Party Data Is Required for Multitier Visibility

Internal data covers the focal company and its Tier-1 suppliers. Each additional tier requires a different evidence source. Customs records reveal cross-border links, corporate data reveals ownership and hierarchies, and risk overlays attach hazards to locations and entities.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" role="img" aria-labelledby="t d">
<title id="t">Multitier Visibility Coverage by Data Source (svg_diagram)</title>
<desc id="d">Four supply chain tiers from Tier-3 to the focal buyer, with horizontal bars showing which data sources cover which tiers.</desc>
<rect width="780" height="380" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Multitier Visibility Coverage by Data Source (svg_diagram)</text>
<rect x="20" y="60" width="155" height="64" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="97" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#222222">Tier-3 Supplier</text>
<rect x="215" y="60" width="155" height="64" rx="8" fill="#e8eaf6" stroke="#283593" />
<text x="292" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#222222">Tier-2 Supplier</text>
<rect x="410" y="60" width="155" height="64" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="487" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#222222">Tier-1 Supplier</text>
<rect x="605" y="60" width="155" height="64" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="682" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#222222">Focal Buyer</text>
<line x1="175" y1="92" x2="213" y2="92" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="370" y1="92" x2="408" y2="92" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="565" y1="92" x2="603" y2="92" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<rect x="410" y="160" width="350" height="26" rx="4" fill="#1565c0" />
<text x="420" y="178" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Internal ERP, PO, ASN (Tier-1 and focal buyer)</text>
<rect x="20" y="196" width="740" height="26" rx="4" fill="#ef6c00" />
<text x="30" y="214" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Customs and bill of lading records (cross-border links only)</text>
<rect x="215" y="232" width="545" height="26" rx="4" fill="#00897b" />
<text x="225" y="250" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Vendor relationship graphs (extracted and modeled links)</text>
<rect x="20" y="268" width="740" height="26" rx="4" fill="#6d4c41" />
<text x="30" y="286" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Corporate hierarchy and beneficial ownership data</text>
<rect x="20" y="304" width="740" height="26" rx="4" fill="#757575" />
<text x="30" y="322" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Risk, sanctions, ESG, and geospatial overlays (entity and location level)</text>
<text x="390" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Bar width indicates the tiers a source can typically inform; actual coverage varies by geography and vendor.</text>
</svg>

### Taxonomy of Third-Party Data Sources

| Category | Representative Sources | Typical Key Fields | Primary Use in Mapping | Main Limitation |
| --- | --- | --- | --- | --- |
| Customs and BoL records | US CBP vessel manifest data (commercial aggregators), customs feeds from other countries | Shipper, consignee, notify party, ports, vessel, product description, weight, containers | Discover supplier-buyer links and flows | Names unstructured; value often absent; coverage varies by country |
| Official trade statistics | UN Comtrade, USITC DataWeb, US Census, Eurostat Comext, national statistics offices | Reporter, partner, HS code, value, quantity, period | Country-level dependency, mirror analysis | Aggregated; no company names; reporting lags |
| Firmographic and ownership | Dun & Bradstreet, Moody's Orbis, S&P Capital IQ, LSEG, GLEIF, OpenCorporates | Legal name, address, parent, ultimate owner, industry codes, identifiers | Hierarchy resolution, ownership roll-up, sanctions exposure | Opaque ownership in some jurisdictions; update latency |
| Relationship datasets | Bloomberg SPLC, FactSet Revere, S&P supply chain data, Interos, Resilinc, Sayari | Customer-supplier pairs, product categories, evidence source, confidence | Bootstrap tier graph quickly | Methodology opacity; coverage skewed to listed companies |
| Logistics and movement | AIS vessel tracking, port calls, container tracking platforms, air cargo and rail feeds | Position, ETA, port events, dwell time, carrier schedule reliability | Transit-time models, disruption detection | Cargo contents usually not visible |
| Risk, sanctions, ESG | OFAC SDN, EU and UK sanctions lists, DHS UFLPA Entity List, adverse media, hazard and geospatial data | Listed entities, aliases, events, hazard footprints | Screening, exposure scoring | Name-based matching generates false positives |
| Alternative data | Satellite imagery, job postings, patents, web scraping, power and night-light data | Facility activity, hiring, technology signals | Validate facility existence and activity | Indirect; requires calibration |

### Key Identifiers and Classification Systems

Linking records across sources requires stable identifiers and shared classification codes.

| System | Description | Format Notes |
| --- | --- | --- |
| Harmonized System (HS) | WCO product nomenclature, revised on a multi-year cycle; the 2027 edition is scheduled to take effect 1 January 2027 | 6 digits are internationally common; countries extend to 8 to 10 digits (for example, the US HTS has 10) |
| D-U-N-S Number | Dun & Bradstreet business identifier | 9 digits |
| LEI (ISO 17442) | Legal Entity Identifier maintained through the GLEIF system | 20 alphanumeric characters |
| GLN | GS1 Global Location Number for parties and physical locations | 13 digits |
| EORI | EU Economic Operators Registration and Identification number | Country prefix plus national number |
| IEC | Importer-Exporter Code (India) | 10 characters |
| USCC | Unified Social Credit Code (China) | 18 characters |
| SCAC | Standard Carrier Alpha Code for carriers | 2 to 4 letters |
| ISO 6346 | Container identification | 4 letters, 6 digits, 1 check digit |
| IMO number | Ship identification | 7 digits |
| UN/LOCODE | Location codes for ports and trade places | 5 characters |
| NAICS, NACE, ISIC | Industry classification systems | Used for sector-level mapping and input-output linkage |

### Anatomy of Customs and Bill of Lading Data

A **bill of lading** is a contract and receipt issued by a carrier for cargo. Two layers exist:

- **Master BoL:** issued by the ocean carrier to a consolidator or forwarder.
- **House BoL:** issued by the NVOCC or forwarder to the actual shipper.

Counting both layers double-counts volume, and in master records the "shipper" and "consignee" are frequently forwarders, not the commercial parties.

**Example** (synthetic record, not real company data):

```json
{
  "bol_number": "SYNTH-H-000123",
  "bol_type": "house",
  "master_bol_number": "SYNTH-M-009876",
  "carrier_scac": "ABCD",
  "vessel_name": "EXAMPLE TRADER",
  "voyage": "045E",
  "port_of_lading": "CNSZX",
  "port_of_unlading": "USLAX",
  "departure_date": "2026-09-02",
  "arrival_date": "2026-09-19",
  "shipper_name": "SHENZHEN ABC ELECTRONICS CO., LTD.",
  "shipper_address": "BAO AN DISTRICT, SHENZHEN, CHINA",
  "consignee_name": "NORTHWIND MOBILITY INC",
  "notify_party": "EXAMPLE LOGISTICS LLC",
  "product_description": "LITHIUM ION BATTERY PACKS",
  "hs_code_reported": "850760",
  "weight_kg": 18250.0,
  "container_count": 2,
  "container_numbers": ["ABCU1234567", "ABCU7654321"]
}
```

Practical interpretation rules:

- **Shipper** is the closest the record comes to the supplier, but it may be a trading company or sourcing agent rather than the factory.
- **Notify party** often reveals the true importer when the consignee field contains "TO ORDER" or a freight forwarder.
- **Product description** is free text written by the shipper or forwarder. It can be precise ("LITHIUM HYDROXIDE MONOHYDRATE") or useless ("FREIGHT ALL KINDS").
- **HS codes** may be absent, vendor-inferred, or declarant-supplied. Treat them as evidence with variable reliability.
- **Value** is typically absent from manifest data; weight, TEU, and container count are the usual volume proxies.

### Reference Pipeline Architecture

```mermaid
flowchart LR
    A[Customs and BoL Feeds] --> D[Ingestion and Raw Landing Zone]
    B[Official Trade Statistics] --> D
    C[Firmographic and Ownership Data] --> D
    E[Logistics and AIS Feeds] --> D
    D --> F[Normalization and Standardization]
    F --> G[Entity Resolution]
    G --> H[Relationship Inference]
    J[Internal ERP and Vendor Master] --> H
    H --> I[Supply Network Knowledge Graph]
    I --> K[Analytics and Risk Scoring]
    K --> L[Dashboards and Alerts]
    K --> M[Compliance and Sourcing Decisions]
```

**Stage responsibilities:**

1. **Ingestion:** Land raw files and API payloads immutably with source, license, and load-time metadata. Support incremental loads and replay.
2. **Normalization:** Standardize names, addresses, country codes, units, dates, and product codes.
3. **Entity resolution:** Cluster name variants and records into canonical organizations and facilities, then attach identifiers and parent hierarchies.
4. **Relationship inference:** Convert resolved shipment records and external relationship data into weighted supplier-to-buyer edges with confidence scores.
5. **Graph and analytics:** Store the network, compute concentration, exposure, lead-time, and anomaly metrics, and publish to consumers.

### Ingestion and Normalization

**Example** (Python skeleton for loading and cleaning a BoL extract; library behavior may vary by version):

```python
import pandas as pd

REQUIRED_COLUMNS = {
    "bol_number", "bol_type", "master_bol_number", "shipper_name",
    "consignee_name", "arrival_date", "weight_kg", "hs_code_reported",
    "port_of_lading", "port_of_unlading",
}

def load_bol(path: str) -> pd.DataFrame:
    df = pd.read_csv(path, dtype=str, keep_default_na=False)

    missing = REQUIRED_COLUMNS - set(df.columns)
    if missing:
        raise ValueError(f"Missing required columns: {sorted(missing)}")

    df["arrival_date"] = pd.to_datetime(df["arrival_date"], errors="coerce", utc=True)
    df["weight_kg"] = pd.to_numeric(df["weight_kg"], errors="coerce")
    df["hs6"] = df["hs_code_reported"].str.replace(r"\D", "", regex=True).str[:6]

    # Remove exact duplicate records
    df = df.drop_duplicates(subset=["bol_number"])

    # Avoid double counting: drop master BoLs that have house BoLs beneath them
    house_masters = set(df.loc[df["bol_type"] == "house", "master_bol_number"])
    is_covered_master = (df["bol_type"] == "master") & df["bol_number"].isin(house_masters)
    return df[~is_covered_master].reset_index(drop=True)
```

**Normalization rules checklist:**

- **Names:** Unicode normalization (NFKC), uppercase, punctuation removal, legal-suffix stripping (CO, LTD, GMBH, INC, and similar), abbreviation expansion, and transliteration of non-Latin scripts. Preserve the raw name alongside the normalized name.
- **Addresses:** Parse into components with a parser such as libpostal, then geocode to coordinates and a facility key.
- **Countries and ports:** Convert to ISO 3166-1 alpha-2 and UN/LOCODE.
- **Units:** Convert all weights to kilograms and all containers to TEU where possible.
- **Product codes:** Map to a single HS edition using official concordance tables. Edition changes can split or merge codes, so keep both original and mapped codes.
- **Free-text product descriptions:** Apply keyword rules or a text classifier to propose HS codes when none is declared. Store the classifier's confidence and never overwrite a declared code silently.

### Entity Resolution

**Entity resolution** is the process of deciding which records refer to the same real-world organization or facility. It is the most error-prone and most valuable step in trade-data mapping, because a wrong merge creates a false supplier link and a missed merge fragments a supplier's apparent volume.

#### Probabilistic Matching

The **Fellegi-Sunter model** scores a candidate record pair by comparing fields. For binary agreement indicators $\gamma_k$ over $K$ fields, let $m_k$ be the probability a field agrees given the records truly match, and $u_k$ the probability it agrees given they do not. The match weight is:

$$W(\gamma) = \sum_{k=1}^{K} \log_2 \frac{m_k^{\gamma_k}\,(1-m_k)^{1-\gamma_k}}{u_k^{\gamma_k}\,(1-u_k)^{1-\gamma_k}}$$

Pairs above an upper threshold are auto-matched, pairs below a lower threshold are rejected, and the middle band goes to manual review. Rare agreeing values (an unusual surname-like token, a specific street address) carry high weight because $u_k$ is small.

#### Pipeline Steps

1. **Blocking:** Generate candidate pairs cheaply to avoid comparing all $N^2$ pairs. Use multiple blocking keys (country plus name prefix, sorted-token key, phonetic key, postal code).
2. **Pairwise scoring:** Combine string similarity (Jaro-Winkler, token sort ratio, character n-gram TF-IDF cosine) with address, identifier, and phone/domain agreement.
3. **Clustering:** Merge matched pairs into entity clusters with connected components or correlation clustering. Beware transitive chains that join unrelated entities.
4. **Survivorship:** Choose canonical names and attributes per cluster using source trust ranking and recency.

**Example** (Python name normalization with blocking and union-find; scores depend on library version):

```python
import re
from rapidfuzz import fuzz

LEGAL_SUFFIXES = re.compile(
    r"\b(CO|COMPANY|LTD|LIMITED|INC|INCORPORATED|CORP|CORPORATION|LLC|GMBH|PLC|PTE|PVT)\b"
)

def normalize_name(name: str) -> str:
    name = name.upper()
    name = re.sub(r"[^\w\s]", " ", name)
    name = LEGAL_SUFFIXES.sub(" ", name)
    return re.sub(r"\s+", " ", name).strip()

class UnionFind:
    def __init__(self):
        self.parent = {}
    def find(self, x):
        self.parent.setdefault(x, x)
        while self.parent[x] != x:
            self.parent[x] = self.parent[self.parent[x]]
            x = self.parent[x]
        return x
    def union(self, a, b):
        ra, rb = self.find(a), self.find(b)
        if ra != rb:
            self.parent[rb] = ra

def resolve(records, threshold=90):
    uf, blocks = UnionFind(), {}
    for rec in records:
        rec["norm"] = normalize_name(rec["name"])
        blocks.setdefault((rec["country"], rec["norm"][:4]), []).append(rec)

    for members in blocks.values():
        for i, a in enumerate(members):
            uf.find(a["id"])
            for b in members[i + 1:]:
                if fuzz.token_sort_ratio(a["norm"], b["norm"]) >= threshold:
                    uf.union(a["id"], b["id"])
    return {r["id"]: uf.find(r["id"]) for r in records}

records = [
    {"id": 1, "name": "SHENZHEN ABC ELECTRONICS CO., LTD.", "country": "CN"},
    {"id": 2, "name": "Shenzhen ABC Electronic Co Ltd", "country": "CN"},
    {"id": 3, "name": "ABC Electronics (Shenzhen) Co., Ltd.", "country": "CN"},
    {"id": 4, "name": "Shenzhen Xyz Plastics Co Ltd", "country": "CN"},
]
print(resolve(records))
```

**Output** (illustrative):

```text
{1: 1, 2: 1, 3: 3, 4: 4}
```

Records 1 and 2 merge. Record 3 is the same company written with a different word order, but it falls into a different block ("ABC " versus "SHEN"), so it is never compared. This is a standard blocking failure, and the remedy is multiple blocking keys, such as a sorted-token key or a phonetic key, so that each true pair shares at least one block. Also note that `token_set_ratio` returns a perfect score whenever one name's tokens are a subset of another's (for example, "SHENZHEN" versus "SHENZHEN ABC"), which is why `token_sort_ratio` is used above, ideally combined with address or identifier agreement.

### Inferring Multitier Relationships

#### Direct Shipment Inference (Tier Walking)

Resolved shipment records form directed edges $\text{shipper} \rightarrow \text{consignee}$. Starting from the focal company:

1. Find shipments where the focal company (or its affiliates and importers of record) is consignee or notify party. Shippers are candidate Tier-1 suppliers.
2. For each Tier-1 supplier, find records where that supplier is the consignee, typically in the supplier's own country customs data. Shippers there are candidate Tier-2 suppliers.
3. Repeat to the desired depth, stopping when data coverage ends (domestic trade, countries without shipper names).

The key limitation is that step 2 requires import data for the supplier's country. Where that data is unavailable, fall back to relationship datasets and input-output inference.

#### Input-Output Inference

Where company-level evidence is absent, **input-output (IO) tables** (for example, OECD ICIO or EXIOBASE) describe how much each sector purchases from every other sector. Let $A$ be the technical coefficient matrix and $f$ the final demand vector. Total output required is:

$$x = (I - A)^{-1} f = \sum_{k=0}^{\infty} A^k f$$

The term $A^k f$ can be read as the demand that propagates $k$ tiers upstream, so $A f$ approximates Tier-1 sector purchases, $A^2 f$ Tier-2, and so on. This yields sector-and-country dependency estimates, not named suppliers. Use it to prioritize where to seek company-level evidence.

#### Lead-Time and Flow Matching

If supplier $S$ receives inputs $I_t$ and ships outputs $O_t$, the processing lag can be estimated by cross-correlation:

$$\hat{\tau} = \arg\max_{\tau}\ \rho\big(I_t,\ O_{t+\tau}\big)$$

A stable $\hat{\tau}$ supports a causal input-to-output link between an upstream shipment stream and a downstream one, and it is a useful feature in relationship confidence scoring.

**Example** (Python tier assignment on an inferred edge table):

```python
import networkx as nx

def build_graph(edges_df):
    G = nx.MultiDiGraph()
    for r in edges_df.itertuples(index=False):
        G.add_edge(r.shipper_id, r.consignee_id,
                   hs6=r.hs6, kg=r.kg, n=r.n_shipments, confidence=r.confidence)
    return G

def assign_tiers(G, focal_id, max_tier=4):
    # Edges point supplier -> buyer, so reverse them to walk upstream from the focal company
    dist = nx.single_source_shortest_path_length(G.reverse(copy=False), focal_id, cutoff=max_tier)
    return {node: d for node, d in dist.items() if d > 0}   # distance 1 = Tier-1
```

Shortest-path distance gives a node's minimum tier. A supplier that appears at several depths (for example, both Tier-1 and Tier-3 through different products) should keep a list of all tier positions, since a single minimum hides indirect dependencies.

### Trade Data Analytics Techniques

#### Supplier Concentration

For a given buyer and product, let $s_i$ be supplier $i$'s share of inbound volume in percent. The **Herfindahl-Hirschman Index** is:

$$HHI = \sum_{i=1}^{N} s_i^2$$

It ranges from near 0 (fragmented) to 10,000 (single source). The **effective number of suppliers** is $N_{eff} = 10000 / HHI$.

**Example** (SQL; syntax varies by dialect):

```sql
WITH inbound AS (
  SELECT consignee_id, hs6, shipper_id, SUM(weight_kg) AS kg
  FROM trade.shipments
  WHERE arrival_date >= DATE '2026-01-01'
  GROUP BY consignee_id, hs6, shipper_id
), shares AS (
  SELECT consignee_id, hs6, shipper_id, kg,
         100.0 * kg / SUM(kg) OVER (PARTITION BY consignee_id, hs6) AS share_pct
  FROM inbound
)
SELECT consignee_id, hs6,
       SUM(share_pct * share_pct) AS hhi,
       10000.0 / SUM(share_pct * share_pct) AS effective_suppliers
FROM shares
GROUP BY consignee_id, hs6
ORDER BY hhi DESC;
```

Compute concentration at every tier, because a diversified Tier-1 base that all depends on one Tier-3 source is a hidden single point of failure.

#### Anomaly Detection on Supplier Flows

A sudden drop in a supplier's outbound shipments, or a shift in port or route, is an early warning of disruption. A rolling z-score compares the current month with a trailing window:

$$z_t = \frac{x_t - \mu_{t-w:t-1}}{\sigma_{t-w:t-1}}$$

**Example** (Python):

```python
import pandas as pd

def rolling_zscore(series: pd.Series, window: int = 12) -> pd.Series:
    history = series.shift(1)
    mu = history.rolling(window, min_periods=window).mean()
    sd = history.rolling(window, min_periods=window).std(ddof=1)
    return (series - mu) / sd   # sd == 0 yields inf or NaN; handle before alerting

monthly = (
    df.groupby(["shipper_id", pd.Grouper(key="arrival_date", freq="MS")])["weight_kg"]
      .sum().reset_index()
)
# Reindex each shipper to a full monthly calendar and fill gaps with 0 before scoring,
# otherwise months with no shipments are invisible to the window.
monthly["z"] = monthly.groupby("shipper_id")["weight_kg"].transform(rolling_zscore)
alerts = monthly[monthly["z"] < -2.5]
```

Seasonal supply chains (Lunar New Year, harvest cycles) need seasonal decomposition (for example STL) or a same-month-last-year baseline before applying thresholds. Thresholds such as $-2.5$ are starting points to tune against false-alert tolerance.

#### Mirror Statistics

**Mirror analysis** compares exports reported by country $i$ to country $j$ with imports reported by $j$ from $i$. The relative discrepancy is:

$$\Delta_{ij} = \frac{M_{ji} - X_{ij}}{X_{ij}}$$

Persistent gaps beyond the expected cost-insurance-freight (CIF) versus free-on-board (FOB) valuation difference can indicate transshipment, misclassification, timing differences, or misinvoicing. Treat large gaps as a prompt for investigation, not as proof.

#### Route and Chokepoint Exposure

Join port-of-lading and port-of-unlading pairs to typical sea lanes, then compute the share of each node's flow passing through chokepoints (for example the Suez Canal, Panama Canal, Strait of Malacca, Strait of Hormuz). A weighted exposure score for entity $e$ is:

$$E_e = \sum_{r} w_{e,r}\, p_r$$

where $w_{e,r}$ is the share of $e$'s volume on route $r$ and $p_r$ is that route's disruption risk score.

#### Origin and Transshipment Analytics

Useful patterns to detect:

- A new shipper in a third country with the same product, address, or phone as a previously used supplier, which may indicate relocation of final assembly or origin masking.
- Shifts in declared origin without corresponding shifts in upstream input flows.
- Sudden growth of a supplier's shipments that exceeds its plausible capacity.

These patterns inform compliance review. Rules and tariff regimes vary by jurisdiction, and findings should be validated with the supplier and qualified compliance counsel.

### Confidence Scoring for Inferred Relationships

Each inferred edge should carry a probability that the relationship is real. A naive Bayes combination of independent evidence items $e_k$ for a link $L$ is:

$$\text{logit}(p) = \text{logit}(p_0) + \sum_{k} \log \frac{P(e_k \mid L)}{P(e_k \mid \neg L)}$$

where $p_0$ is the prior probability of a link between two entities in a given sector pair. The independence assumption rarely holds fully (for example, a relationship dataset may itself be derived from filings), so calibrate against a validated sample.

| Evidence Type | Illustrative Strength [Inference] | Notes |
| --- | --- | --- |
| Repeated direct shipments over several months | High | Strongest single signal |
| Single shipment | Low to medium | Could be a one-off trade or an agent |
| Vendor-extracted relationship with a cited filing | Medium to high | Verify date and scope |
| Same corporate group as a confirmed supplier | Medium | Group membership does not imply a product link |
| Matching input and output flow lag | Medium | Needs a sufficient time series |
| IO-table sector linkage only | Low | Directional prior, not a named link |
| Supplier self-declaration | High | Subject to completeness and accuracy |

The strength labels above are illustrative, not benchmarked values. Calibrate them against a validated sample before using them for decisions.

### Integration with Internal Data and the Supply Network Knowledge Graph

Reconcile the external graph with internal records:

- Match the ERP **vendor master** to resolved entities, using D-U-N-S, LEI, tax ID, or address keys.
- Compare purchase-order and ASN data with BoL shipments to confirm Tier-1 matches and surface unlisted intermediaries.
- Track a **mapping coverage ratio**: the share of inbound spend or volume that has been traced to a named tier-N entity.

**Suggested graph model:**

| Element | Type | Key Properties |
| --- | --- | --- |
| Organization | Node | canonical_id, name, country, identifiers, parent_id |
| Facility | Node | facility_id, coordinates, capability, owner |
| Product | Node | hs6, description |
| Port | Node | un_locode, country |
| SUPPLIES | Edge | hs6, volume, first_seen, last_seen, confidence, evidence_ids |
| OWNS | Edge | ownership_pct, source, as_of_date |
| LOCATED_AT | Edge | between Organization and Facility |
| ROUTES_VIA | Edge | share of flow through a port or chokepoint |

**Example** (Cypher query finding upstream chains of up to three tiers that touch high-risk countries):

```cypher
MATCH path = (s:Organization)-[:SUPPLIES*1..3]->(b:Organization {id: $focal_id})
WHERE ANY(n IN nodes(path) WHERE n.country IN $high_risk_countries)
RETURN s.name AS origin_supplier,
       length(path) AS tier,
       [n IN nodes(path) | n.name] AS chain
ORDER BY tier;
```

Store evidence references on every edge so that analysts can audit why a link exists and so that stale or disputed links can be retired.

### Worked Example

**Example** (entirely fictional entities and illustrative numbers):

Northwind Mobility (focal OEM) buys battery packs. The mapping team resolves records and infers the following chain.

| Tier | Supplier | Ships To | Product (HS) | Evidence | Confidence |
| --- | --- | --- | --- | --- | --- |
| 1 | Helios Cells Co. | Northwind Mobility | Lithium-ion accumulators (8507.60) | 60+ shipments over 12 months | 0.95 |
| 2 | Meridian Lithium Chemicals | Helios Cells Co. | Lithium hydroxide (2825.20) | Importer-country customs records, matching flow lag | 0.80 |
| 3 | Altiplano Brine Works | Meridian Lithium Chemicals | Lithium carbonate (2836.91) | Vendor relationship dataset plus partial shipment evidence | 0.60 |

**Tier-2 concentration.** Helios's inbound lithium hydroxide shares are Meridian 70%, Zephyr 20%, Orion 10%:

$$HHI = 70^2 + 20^2 + 10^2 = 4900 + 400 + 100 = 5400$$



$$N_{eff} = \frac{10000}{5400} \approx 1.85$$

**Tier-3 concentration.** Meridian's inbound lithium carbonate is Altiplano 85% and others 15%:

$$HHI = 85^2 + 15^2 = 7225 + 225 = 7450, \qquad N_{eff} \approx 1.34$$

**Findings and actions:**

1. Northwind's Tier-1 base looks like a single source but is conceptually simple. The larger exposure is that nearly all upstream lithium routes through one Tier-3 source.
2. If route analysis shows that most of Altiplano's outbound flow exits through a single port, that port becomes a fourth-tier chokepoint risk worth monitoring.
3. The 0.60 Tier-3 confidence signals that this link should be validated through a Tier-1 supplier disclosure request before it drives a sourcing decision.

### Data Quality, Bias, and Limitations

| Issue | Description | Mitigation |
| --- | --- | --- |
| Coverage bias | Shipper and consignee names are available for some countries and modes and absent for others; air, truck, and rail coverage is often thinner than ocean | Document coverage per country and mode; flag unmapped regions explicitly |
| Confidentiality | Some importers can request confidentiality of their names in US-origin manifest data, creating blind spots | Treat missing consignees as unknowns, not zeros |
| Intermediaries | Forwarders, traders, and agents appear in place of real parties | Use notify party, address, and flow-pattern analysis; seek confirmation from Tier-1 |
| Master and house duplication | Same cargo recorded at two layers | Deduplicate before computing volumes |
| Vague descriptions | Generic or empty product text | Retain "unknown product" status and avoid forced classification |
| HS reliability | Codes may be inferred or incorrect | Store source of each code and a confidence value |
| Timeliness | Manifest data typically arrives within days to weeks of shipment, official statistics often arrive with longer lags and later revisions | Label data freshness on every metric |
| Missing value | Weight is a weak proxy for economic value | Use HS-level unit-value estimates with stated uncertainty |
| Entity errors | False merges and missed merges | Measure precision and recall on a labeled sample; review mid-score pairs |
| Survivorship | Large, listed firms are over-represented in relationship datasets | Supplement with trade evidence for private and small suppliers |

### Legal, Compliance, and Governance Considerations

- **Licensing:** Vendor contracts often restrict redistribution, derived-data resale, and use for specific purposes. Review terms before building shared datasets.
- **Personal data:** Addresses of sole traders and individual contact fields can be personal data under regimes such as GDPR. Apply minimization and retention rules.
- **Sanctions and forced-labor screening:** Ownership data is essential because sanctions regimes can extend to entities owned by listed persons (for example, the OFAC 50 Percent Rule), and forced-labor import enforcement such as the UFLPA turns on supply chain tracing. Screening with name matching alone produces false positives and false negatives.
- **Antitrust sensitivity:** Do not share supplier-level price or volume data among competitors through shared platforms without legal review.
- **Evidence handling:** Retain source records and match decisions so that an inferred link can be reconstructed during audits.

This section is general information and is not legal advice. Requirements vary by jurisdiction and change over time.

### Source and Vendor Landscape

Vendor ownership, product names, and coverage change frequently, so verify current offerings and licensing before selection.

| Need | Open or Public Options | Commercial Options (Examples) |
| --- | --- | --- |
| Country-level trade | UN Comtrade, USITC DataWeb, US Census, Eurostat Comext | Trade analytics platforms |
| Shipment-level records | Limited free BoL search tools | S&P Global (Panjiva), Descartes Datamyne, ImportGenius |
| Corporate identity and ownership | GLEIF, OpenCorporates, OpenSanctions | Dun & Bradstreet, Moody's Orbis, S&P Capital IQ, LSEG |
| Supplier relationships | Company filings and sustainability reports | Bloomberg SPLC, FactSet Revere, Interos, Resilinc, Sayari |
| Vessel and cargo movement | Public port data | Kpler (including MarineTraffic), Windward, Spire, project44 |
| Sector linkage | OECD ICIO tables, EXIOBASE | Commercial IO and risk models |
| Risk events and hazards | NASA FIRMS, USGS, Copernicus, Global Forest Watch | Everstream, RepRisk, Dow Jones Risk and Compliance |

### Operational KPIs and Monitoring

| KPI | Definition | Why It Matters |
| --- | --- | --- |
| Mapping coverage ratio | Traced spend or volume divided by total inbound | Shows how much of the network is visible |
| Depth reached | Maximum tier with evidence-backed links | Shows how far visibility extends |
| Entity resolution precision and recall | Measured on a labeled sample | Controls false and missed links |
| Data freshness | Age of the newest record per source | Prevents stale alerts |
| Edge confidence distribution | Share of edges above a confidence threshold | Guides validation effort |
| Validation rate | Inferred links confirmed by suppliers | Calibrates scoring |
| Alert precision | Share of alerts judged actionable | Controls alert fatigue |

### Best Practices

1. Keep raw source data immutable and version every transformation so results can be reproduced.
2. Resolve entities before computing any volume or concentration metric.
3. Store evidence and confidence on every edge, and never present an inferred link as a confirmed one.
4. Combine independent source types (customs, ownership, relationships, logistics) so that no single source's blind spot defines the map.
5. Prioritize validation by risk: confirm low-confidence links that sit on high-concentration or high-exposure paths first.
6. Pair analytics with supplier engagement, since third-party data estimates the network but suppliers hold the ground truth.
7. Re-run mapping on a regular cadence because supplier relationships and trade routes change.

**Key Points**

- Third-party data is the principal way to see beyond Tier-1, because internal systems record only direct transactions.
- Customs and bill of lading records expose supplier-buyer links, but they require careful handling of master versus house BoLs, intermediaries, vague descriptions, and missing values.
- Entity resolution quality determines the quality of every downstream metric, and blocking design is a frequent source of silent errors.
- Tier relationships are inferred by walking shipment edges upstream, supplemented by relationship datasets and input-output models where company-level data is unavailable.
- Concentration (HHI), anomaly detection, mirror statistics, and route exposure turn the mapped network into risk signals.
- Every inferred link needs an evidence trail and a calibrated confidence score, and high-risk, low-confidence links should be validated first.

**Conclusion**

Third-party and trade data let a focal company extend visibility from the few suppliers it transacts with to the wider network that actually sustains its products. The method is layered: ingest and normalize heterogeneous sources, resolve entities, infer weighted relationships, store them with evidence in a graph, and apply analytics for concentration, anomaly, route, and compliance exposure. Because every source has coverage gaps and bias, the reliable approach is to treat the resulting map as a probabilistic model, to measure its quality, and to refine it with supplier-provided confirmation.

**Related Topics**

- Supplier Self-Disclosure Programs and Tier-N Questionnaires
- Knowledge Graph Modeling for Supply Networks
- Entity Resolution at Scale and Master Data Management
- Bill of Materials Explosion and Sub-Tier Component Mapping
- Sanctions, UFLPA, and Forced-Labor Traceability Analytics
- Input-Output Modeling for Upstream Dependency Estimation
- Geospatial Risk Overlays and Facility-Level Hazard Exposure
- Logistics Visibility: AIS, Container Tracking, and ETA Prediction
- Supply Chain Digital Twins and Disruption Simulation
- Data Sharing Standards and Interoperability (GS1, EDI, Traceability Frameworks)