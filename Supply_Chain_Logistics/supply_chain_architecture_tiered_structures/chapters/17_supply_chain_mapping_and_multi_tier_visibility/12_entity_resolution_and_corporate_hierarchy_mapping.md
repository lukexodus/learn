## Entity Resolution and Corporate Hierarchy Mapping

### Definition and Scope

Entity resolution is the analytical process of determining whether records referring to a business entity across different data sources — differently formatted names, addresses, or identifiers — actually refer to the same real-world legal entity, and, where they do not, correctly distinguishing genuinely separate entities from one another. Corporate hierarchy mapping extends this further, establishing the ownership and organizational relationships *between* resolved entities (parent-subsidiary structures, joint ventures, corporate family groupings). This topic consolidates and formalizes the entity resolution challenge referenced throughout this chapter's data-source topics into an explicit methodology, and extends it into the hierarchy-mapping dimension that underpins ownership disclosure and true risk-concentration analysis.

**Key Points**

- Entity resolution is a prerequisite capability for nearly every other mapping activity discussed in this chapter — trade data analysis, transactional cross-referencing, knowledge graph construction, and platform-based aggregation all depend on accurate entity resolution to produce reliable output
- Corporate hierarchy mapping is distinct from, but builds upon, entity resolution: resolution determines "is this the same entity," while hierarchy mapping determines "how are these different, correctly-resolved entities related to one another"
- Both capabilities are essential for detecting the true-diversification and common-supplier risks discussed earlier in this curriculum, since apparent supplier diversity can mask both duplicate-entity errors and hidden corporate affiliation

### The Entity Resolution Problem

#### Sources of Entity Ambiguity

- **Name variants** — abbreviations, punctuation differences, transliteration variations (particularly significant for non-Latin-script entity names), "Inc." versus "Incorporated" versus no suffix at all
- **Address formatting inconsistencies** — the same physical location represented differently across systems (suite/floor variations, postal code formatting, translated versus native-language addresses)
- **Facility versus legal entity conflation** — as discussed in the corporate identifiers topic, some data sources (e.g., D-U-N-S) operate at facility level while others (e.g., LEI, most trade data) operate at legal entity level, creating structural mismatches
- **Trading name versus legal name divergence** — an entity may transact under a brand or trading name different from its formal legal registration name, particularly relevant in trade/customs data where shipper/consignee fields may reflect either
- **Intermediary obscuring** — as discussed in the trade-data topic, freight forwarders, trading companies, or holding entities may appear as the named party in certain data sources while the actual manufacturing entity remains hidden behind that intermediary

### Entity Resolution Methodology

```mermaid
flowchart TD
    A[Raw Entity Records from Multiple Sources] --> B[Standardization/Normalization]
    B --> C{Identifier Match Available?}
    C -->|Yes| D[Deterministic Match via D-U-N-S/LEI/Tax ID]
    C -->|No| E[Probabilistic/Fuzzy Matching]
    D --> F[High-Confidence Resolution]
    E --> G[Name/Address Similarity Scoring]
    G --> H{Confidence Threshold Met?}
    H -->|Yes| I[Moderate-Confidence Resolution]
    H -->|No| J[Flag for Manual Review]
    F --> K[Resolved Entity Record]
    I --> K
    J --> L[Analyst Investigation]
    L --> K
```

#### 1. Standardization and Normalization

Preprocessing raw entity records into a consistent format before comparison — standardizing capitalization, removing or normalizing legal suffixes, converting addresses to a consistent structure, and applying transliteration standards where relevant.

#### 2. Deterministic Matching via Identifiers

Where standardized corporate identifiers (D-U-N-S, LEI, tax registration numbers, as discussed in the prior topic) are available in the source records, matching on these identifiers provides the highest-confidence resolution, since these are specifically designed to uniquely and unambiguously designate an entity.

#### 3. Probabilistic/Fuzzy Matching

Where identifiers are unavailable — a common scenario, per the identifier-coverage limitations discussed in the prior topic — resolution relies on similarity scoring across available attributes (name similarity algorithms, address proximity, industry/commodity code overlap, phone/contact information matching).

$$\text{Match Confidence} = w_1(\text{Name Similarity}) + w_2(\text{Address Similarity}) + w_3(\text{Auxiliary Attribute Match})$$

where weights $w_1, w_2, w_3$ reflect the relative reliability of each signal type, and a defined confidence threshold determines whether records are treated as resolved, flagged for manual review, or treated as distinct entities.

[Inference] The specific algorithms and weighting schemes used for fuzzy entity matching (e.g., particular string similarity metrics, machine learning-based matching models) are a specialized technical domain with multiple established approaches; no single method is universally optimal, and appropriate methodology selection typically depends on the specific data characteristics and available computational resources of the implementing organization.

#### 4. Manual Review and Escalation

Records falling below a confidence threshold for automated resolution, or presenting conflicting signals, typically require analyst review — connecting to the manual mapping methods discussed earlier in this chapter, applied here specifically to entity disambiguation rather than relationship discovery.

### Corporate Hierarchy Mapping

#### Types of Corporate Relationships to Map

- **Parent-subsidiary relationships** — direct or indirect ownership control, relevant to the ownership disclosure obligations discussed earlier in this curriculum
- **Joint ventures and partial ownership** — more complex structures where ownership is shared, requiring nuanced representation rather than simple binary parent-child modeling
- **Ultimate beneficial ownership** — tracing ownership chains to the ultimate controlling individual(s) or entity, relevant particularly to sanctions screening and certain regulatory disclosure requirements
- **Franchise and licensing relationships** — operational relationships that may not involve ownership but create brand or operational affiliation relevant to risk assessment
- **Sister company/common-parent relationships** — entities that are not directly related to each other but share a common corporate parent, relevant to detecting hidden supplier concentration

```mermaid
flowchart TD
    Parent[Ultimate Parent Corporation] --> SubA[Subsidiary A - Named Supplier 1]
    Parent --> SubB[Subsidiary B - Named Supplier 2]
    Parent --> SubC[Subsidiary C - Named Supplier 3]
    SubA -.->|Appears independent in PO data| Buyer[OEM Sourcing Records]
    SubB -.->|Appears independent in PO data| Buyer
    SubC -.->|Appears independent in PO data| Buyer
    Parent -.->|Hidden common ownership| Risk[Concentration Risk Not Visible Without Hierarchy Mapping]
```

**Example**

An OEM's transactional records show three apparently distinct Tier 1 suppliers for a critical electronic component, seemingly providing sourcing diversification. Corporate hierarchy mapping — potentially using LEI parent-entity relationship data or commercial corporate ownership databases — reveals all three are wholly owned subsidiaries of the same ultimate parent corporation. This directly parallels the "three suppliers, one smelter" true-diversification concern discussed in the common-suppliers topic, but at the corporate ownership layer rather than the physical material-sourcing layer — both represent hidden convergence that surface-level entity counting fails to detect.

### Data Sources for Hierarchy Mapping

- **LEI relationship data** — as discussed in the prior topic, the GLEIF LEI system captures direct and ultimate parent relationship data where disclosed by the reporting entity, providing a publicly accessible starting point
- **Commercial corporate ownership databases** — proprietary business information services (often the same providers offering D-U-N-S or similar identifiers) frequently maintain corporate family/hierarchy data as part of their broader business intelligence offerings
- **National corporate registry filings** — many jurisdictions require disclosure of beneficial ownership or parent company information in corporate registration filings, though accessibility and completeness vary substantially by jurisdiction
- **Direct supplier disclosure** — ownership structure disclosure obligations, discussed earlier in this curriculum, where suppliers directly report their own ownership relationships as part of onboarding or compliance questionnaires
- **Public financial disclosures** — for publicly traded parent entities, financial filings (e.g., annual reports listing subsidiaries) can provide corroborating hierarchy information

### Confidence and Uncertainty Management

**Key Points**

- Entity resolution and hierarchy mapping conclusions should carry explicit confidence levels rather than being presented as uniformly certain, consistent with the confidence-attribute discipline discussed in the knowledge-graph topic
- High-confidence resolutions (identifier-matched) should be analytically distinguished from moderate-confidence (fuzzy-matched) or low-confidence (unconfirmed inference) resolutions, since downstream decisions (e.g., contractual enforcement, compliance conclusions) may warrant different confidence thresholds depending on stakes involved
- Corporate hierarchy data, particularly from commercial databases, can itself become outdated following corporate transactions (mergers, divestitures, restructurings), requiring the same currency management discipline applied to other disclosed data throughout this chapter

[Speculation] The appropriate confidence threshold for treating an entity resolution or hierarchy conclusion as "actionable" for a specific purpose (e.g., contractual enforcement versus general risk-awareness flagging) likely should scale with the materiality and reversibility of the decision being informed, though this is a reasonable risk-management principle rather than a standardized threshold framework specific to entity resolution.

### Integration with Broader Multi-Tier Governance

| Governance Function | Entity Resolution/Hierarchy Mapping Contribution |
| --- | --- |
| True diversification assessment | Reveals hidden common ownership masking apparent sourcing diversity |
| Sanctions/restricted-party screening | Accurate entity identification reduces false negative/positive screening errors |
| AVL/nomination decisions | Confirms whether a "new" proposed sub-tier is genuinely distinct from an already-assessed entity |
| Risk concentration analysis | Identifies aggregate exposure to a single corporate family across nominally separate direct relationships |
| Knowledge graph accuracy | Provides the resolved entity nodes and hierarchy edges underlying reliable graph analysis (per prior topic) |

### Technical Implementation Approaches

#### 1. In-House Entity Resolution Capability

Building internal matching algorithms and hierarchy databases, typically requiring dedicated data engineering/analytics resourcing and ongoing maintenance investment.

#### 2. Commercial Entity Resolution Services

Leveraging third-party business information providers (often the same organizations providing D-U-N-S, corporate hierarchy, and related business intelligence services) that maintain pre-built entity resolution and hierarchy databases as a commercial offering, trading subscription cost for reduced internal build burden — paralleling the build-versus-buy considerations discussed in the third-party-platforms topic.

#### 3. Hybrid Approaches

Using commercial identifier and hierarchy data as a foundational layer while applying organization-specific fuzzy matching and manual review for records not resolved through the commercial data alone, particularly relevant for smaller or less formally registered entities that commercial databases may not comprehensively cover.

### Common Pitfalls

- **Over-reliance on name matching alone** — attempting entity resolution based purely on text similarity without leveraging available standardized identifiers, producing higher error rates than identifier-based matching would achieve
- **Treating all resolutions as equally confident** — failing to distinguish high-confidence identifier-matched resolutions from lower-confidence fuzzy-matched inferences, leading to inappropriate reliance on uncertain conclusions for high-stakes decisions
- **Ignoring hierarchy in diversification assessment** — counting nominally distinct suppliers as genuinely diversified sourcing without checking for hidden common ownership, missing concentration risk that surface-level entity counting cannot reveal
- **Static hierarchy data** — relying on outdated corporate ownership information without periodic refresh, particularly problematic given that mergers, acquisitions, and corporate restructuring can occur without proactive notification to the mapping organization
- **Underinvesting in manual review capacity** — over-automating entity resolution without adequate analyst review capability for ambiguous or low-confidence cases, allowing resolution errors to propagate into downstream mapping and risk analysis

### Related Topics

- Corporate Identifiers: DUNS, LEI, and Tax Registration Numbers
- Supply Chain Knowledge Graphs
- Common Suppliers Shared Across Multiple Buyers
- Sub Tier Disclosure Obligations
- Trade, Customs, and Bill of Lading Data
- Third Party Supply Network Intelligence Platforms
- Purchase Order, Invoice, and Bill of Materials Data Sources