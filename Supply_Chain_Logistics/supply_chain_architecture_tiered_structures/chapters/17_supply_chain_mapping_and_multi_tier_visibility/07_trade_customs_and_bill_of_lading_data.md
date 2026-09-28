## Trade, Customs, and Bill of Lading Data

### Definition and Scope

Trade, customs, and bill of lading data refers to the government-collected and shipping-industry-generated records documenting the physical movement of goods across international borders — import/export declarations, customs filings, and maritime/air shipping documentation. Unlike the internally-held transactional data covered in the prior topic (PO, invoice, BOM), this data source category is largely externally generated and, in many jurisdictions, partially or wholly publicly accessible, making it a distinctive mapping data source capable of revealing supply chain relationships independent of what any single organization's own records or supplier disclosures capture.

**Key Points**

- This data source can reveal actual physical shipment relationships, including sub-tier movements the OEM's own direct records would never capture, since customs records exist for every party in a shipment chain
- Public or commercially aggregated customs data availability varies substantially by jurisdiction, with some countries maintaining detailed public import/export records and others treating this data as confidential
- Trade data reflects what was actually physically shipped, providing an independent verification data point distinct from and complementary to supplier self-disclosure

### Core Data Source Types

#### 1. Customs Import/Export Declarations

Government-collected records filed when goods cross international borders, typically including consignee (importer), shipper (exporter), commodity description/classification, origin and destination countries, and shipment value.

**Mapping-relevant fields typically include:**

- Harmonized System (HS) codes classifying the commodity type
- Country of origin and country of export
- Named shipper and consignee entities
- Shipment volume, weight, and declared value
- Port of loading and port of discharge

#### 2. Bill of Lading (BOL) Data

Shipping documents issued by carriers (ocean, air, or ground freight) serving as a contract of carriage and receipt for goods, containing detailed shipment-level information.

**Mapping-relevant fields typically include:**

- Named shipper and consignee (sometimes more granular than aggregated customs summary data)
- Vessel/carrier identification and voyage details
- Detailed commodity description
- Container and packaging information
- Actual shipment dates and routing

#### 3. Trade Data Aggregation Platforms

Commercial third-party services that collect, clean, and aggregate customs and bill of lading data across multiple jurisdictions and carriers into searchable, analyzable databases, since raw government customs data is often fragmented across many national systems with varying formats and access rules.

[Unverified] The specific commercial trade data aggregation platforms available, their jurisdictional coverage, and their data currency and accuracy vary and change over time; current platform capabilities should be verified against each provider's published documentation rather than assumed, since this is an actively evolving commercial data services market.

### Public Availability and Jurisdictional Variation

```mermaid
flowchart TD
    A[Trade/Customs Data] --> B{Jurisdiction}
    B -->|Some jurisdictions| C[Detailed public import/export records]
    B -->|Other jurisdictions| D[Aggregated/summary public statistics only]
    B -->|Other jurisdictions| E[Confidential - not publicly available]
    C --> F[Direct mapping value from public search]
    D --> G[Limited granularity for supplier-level mapping]
    E --> H[Requires alternative data sources or commercial aggregators with special access]
```

[Inference] Jurisdictional variation in customs data public availability is a well-established general characteristic of international trade data, though the specific current disclosure rules for any given country should be verified against that jurisdiction's current customs authority policies rather than assumed static, as these policies are subject to periodic change and vary considerably; some countries have historically made bill-of-lading-level shipment data publicly searchable while others restrict access to aggregated statistics or government use only.

### Mapping Use Cases Specific to Trade Data

#### 1. Sub-Tier Relationship Discovery

Because customs and bill of lading records exist for shipments between any two parties engaged in cross-border trade — not only shipments the OEM itself commissions — this data can reveal shipment relationships between a known Tier 1 supplier and its own upstream sources, surfacing sub-tier identity information the OEM's own transactional records would never contain.

**Example**

An OEM's own PO data confirms a Tier 1 electronics assembler as a direct supplier. Trade data analysis reveals that same Tier 1 assembler regularly imports a specific semiconductor component from a named overseas manufacturer, surfacing a likely Tier 2 relationship without requiring the Tier 1 to have disclosed this information directly — though the OEM would typically still seek to confirm this inference through direct engagement or disclosure request, since trade data alone indicates a shipment relationship exists, not necessarily the full context of that relationship's role in the OEM's specific product.

#### 2. Independent Verification of Disclosed Relationships

Where a supplier has disclosed a specific sub-tier sourcing relationship (via survey or cascaded request), trade data can serve as an independent cross-check, comparing declared shipment patterns against disclosed sourcing claims to identify discrepancies warranting further inquiry.

#### 3. Geographic Origin Verification

Customs declarations include country-of-origin information that can support verification of supplier-disclosed origin claims, relevant to regulatory compliance contexts (e.g., verifying claimed country of origin for trade preference or forced-labor-risk-region screening purposes).

#### 4. Detecting Undisclosed Intermediaries

Trade data can reveal shipment routing through intermediary countries or entities not disclosed in supplier self-reporting, potentially surfacing transshipment patterns relevant to origin verification or sanctions/trade-compliance screening.

#### 5. Monitoring Shared Supplier Activity

Trade data covering a specific named sub-tier facility (once identified through other mapping methods) can reveal that facility's shipment activity to multiple other buyers, providing insight relevant to the common-suppliers-across-multiple-buyers dynamics discussed earlier in this curriculum, without requiring those other buyer relationships to be independently disclosed.

### Analytical Approach

#### 1. Entity Name Matching and Resolution

A foundational analytical challenge: matching named shippers/consignees in trade data against known supplier entities in the organization's own supplier master data, complicated by name variants, transliteration differences (particularly relevant for non-Latin-script jurisdictions), and the use of freight forwarders or trading companies as named parties rather than the actual manufacturing entity.

#### 2. HS Code to Product/Material Mapping

Cross-referencing Harmonized System commodity classification codes in trade data against the organization's own product and material taxonomy to identify shipments relevant to specific mapping scope (connecting to the scope/depth/prioritization framework discussed earlier in this chapter).

#### 3. Pattern and Volume Analysis

Analyzing shipment frequency, volume, and routing patterns over time to distinguish established, recurring supply relationships from one-off or incidental shipments, and to identify volume trends that might signal capacity changes or emerging concentration.

$$\text{Relationship Confidence} \propto \text{Shipment Frequency} \times \text{Volume Consistency} \times \text{Commodity Specificity Match}$$

[Speculation] This is a conceptual framing for how analysts might reason about the strength of an inferred relationship from trade data patterns, not a validated or standardized scoring methodology; actual confidence assessment in practice typically involves analyst judgment alongside whatever quantitative pattern indicators are available.

### Advantages of Trade/Customs Data Sources

**Key Points**

- **Independence from supplier cooperation** — since this data originates from regulatory filing requirements and carrier documentation rather than voluntary supplier disclosure, it is available regardless of a sub-tier supplier's willingness to cooperate, directly relevant to the non-cooperative/opaque sub-tier challenges discussed earlier in this curriculum
- **Sub-tier discovery capability** — uniquely capable (among the data sources discussed in this chapter) of surfacing previously unknown sub-tier relationships without requiring any party in the chain to have disclosed them
- **Verification value** — provides an independent cross-check against supplier self-disclosure, strengthening overall mapping data confidence where trade data corroborates disclosed relationships
- **Historical depth** — many trade data sources maintain historical records extending back multiple years, supporting trend analysis not available from point-in-time survey data

### Limitations of Trade/Customs Data Sources

- **Jurisdictional coverage gaps** — data availability and granularity varies substantially by country, creating uneven mapping capability depending on where in the world specific supply chain segments are located
- **Entity resolution difficulty** — matching trade data entities to known suppliers requires significant analytical effort and carries risk of false matches or missed matches, particularly where freight forwarders or trading intermediaries obscure the actual manufacturing party
- **Commodity classification ambiguity** — HS codes provide commodity-category-level detail, not always granular enough to confirm a shipment relates to the specific material or component of mapping interest
- **No context on commercial relationship nature** — trade data confirms that goods moved between two named parties, but does not by itself indicate whether that shipment relationship is a primary, backup, or incidental sourcing arrangement
- **Cost and access barriers** — comprehensive multi-jurisdiction trade data aggregation typically requires commercial platform subscription, representing a resource investment beyond what publicly available free sources can provide

### Program Design Considerations

**Key Points**

- Deploy trade data analysis particularly for higher-priority mapping segments where sub-tier discovery value justifies the entity-resolution and platform-cost investment involved, consistent with the risk-tiered resource allocation approach discussed in the scope/depth/prioritization topic
- Treat trade-data-derived relationship inferences as leads requiring confirmation (through direct engagement or disclosure request) rather than as fully confirmed relationships, given the contextual limitations noted above
- Combine trade data with other mapping methods rather than relying on it exclusively, since jurisdictional coverage gaps mean no single supply chain segment can be assumed fully mapped from trade data alone
- Invest in entity resolution capability (whether through commercial platform matching tools or internal analytical processes) as a prerequisite for extracting reliable value from this data source

### Common Pitfalls

- **Treating trade-data inference as confirmed fact** — acting on trade-data-suggested sub-tier relationships without seeking confirmation, when shipment data alone does not establish the full context or current status of a relationship
- **Ignoring jurisdictional coverage limitations** — assuming trade data provides uniform mapping capability globally, when actual availability and granularity varies substantially by country
- **Underinvesting in entity resolution** — proceeding with trade data analysis without adequate name-matching and deduplication effort, producing unreliable or misleading mapping conclusions
- **Overlooking freight forwarder/intermediary obscuring** — mistaking a named freight forwarder or trading company in trade data for the actual manufacturing entity, missing the true underlying sub-tier relationship
- **Standalone reliance without corroboration** — using trade data as a sole information source for compliance-critical determinations rather than treating it as one input among several complementary mapping methods

### Related Topics

- Purchase Order, Invoice, and Bill of Materials Data Sources
- Managing Non Cooperative or Opaque Sub Tiers
- Mapping Scope, Depth, and Product Prioritization
- Common Suppliers Shared Across Multiple Buyers
- Conflict Minerals Reporting Template (CMRT) and Industry Standards
- Legal Limits: Privity of Contract and Liability Exposure
- Purposes and Use Cases of Supply Chain Mapping