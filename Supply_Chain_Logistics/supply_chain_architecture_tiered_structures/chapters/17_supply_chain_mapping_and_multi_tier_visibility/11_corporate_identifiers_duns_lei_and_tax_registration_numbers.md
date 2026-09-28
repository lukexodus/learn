## Corporate Identifiers: DUNS, LEI, and Tax Registration Numbers

### Definition and Scope

Corporate identifiers are standardized numeric or alphanumeric codes uniquely designating a legal business entity, issued and maintained by specific registration authorities. In multi-tier supply chain mapping, these identifiers serve as the foundational solution to the entity resolution problem raised repeatedly throughout this chapter — the challenge of confirming that "Acme Manufacturing Inc.," "ACME MFG," and "Acme Manufacturing, Incorporated" appearing across different data sources (PO records, trade data, supplier surveys) all refer to the same actual legal entity.

**Key Points**

- Corporate identifiers provide a stable, unambiguous key for entity matching across disparate data sources, directly addressing the entity resolution challenge identified in the transactional-data, trade-data, and knowledge-graph topics
- No single identifier system has universal global coverage or universal adoption across all data sources, meaning practical entity resolution typically requires cross-referencing multiple identifier types rather than relying on one system alone
- Identifier-based matching is generally more reliable than name-based text matching, but is not infallible — identifier data itself can be missing, outdated, or associated with the wrong entity in a given data source

### Core Identifier Systems

#### 1. D-U-N-S Number (Data Universal Numbering System)

A nine-digit identifier issued by Dun & Bradstreet, widely used in commercial and government contracting contexts as a business entity identifier.

**Key characteristics:**

- Assigned at the individual physical location/establishment level in many cases, meaning a single corporate parent with multiple facilities may hold multiple D-U-N-S numbers — relevant to the facility-level (versus legal-entity-level) distinction discussed in the onboarding-portal topic
- Widely referenced in U.S. federal contracting and many commercial credit and business information contexts
- Maintained within Dun & Bradstreet's proprietary business database, which also provides associated business information (financial indicators, corporate family/hierarchy linkages) relevant to the risk and ownership disclosure topics discussed earlier

#### 2. Legal Entity Identifier (LEI)

A 20-character alphanumeric code conforming to the ISO 17442 standard, issued by accredited Local Operating Units (LOUs) under the oversight of the Global LEI Foundation (GLEIF), originally developed for financial transaction and regulatory reporting purposes.

**Key characteristics:**

- Assigned strictly at the legal entity level (not facility level), distinguishing it structurally from D-U-N-S in scope
- Encodes reference data including entity legal name, registered address, and — significantly for ownership disclosure purposes discussed earlier in this curriculum — relationship data identifying direct and ultimate parent entities where disclosed
- Publicly and freely accessible through the GLEIF's global LEI database, distinguishing it from the largely proprietary D-U-N-S system
- Originally mandated primarily for financial market participants (e.g., entities engaging in reportable derivatives transactions under various financial regulations), with adoption gradually expanding into broader supply chain and corporate transparency use cases

[Inference] The LEI's open, publicly queryable database structure likely makes it a particularly attractive identifier for supply chain mapping and knowledge graph applications relative to more proprietary identifier systems, given the accessibility advantages this provides for cross-organizational data matching — though actual current adoption rates specifically within supply chain (as opposed to financial market) contexts should be verified rather than assumed, since LEI adoption originated in and remains most mature within financial regulatory contexts.

#### 3. National Tax Registration Numbers

Jurisdiction-specific identifiers issued by national or sub-national tax authorities, used for tax administration purposes but frequently available and referenced in business registration, customs, and trade documentation.

**Examples of jurisdiction-specific systems (illustrative, not exhaustive):**

- Employer Identification Number (EIN) — United States
- VAT registration numbers — widely used across the European Union and many other jurisdictions
- Business registration/company numbers issued by national corporate registries

**Key characteristics:**

- No global standardization — format, issuing authority, and public accessibility vary entirely by jurisdiction
- Often already present in existing transactional records (invoices frequently display VAT or tax ID numbers for regulatory compliance purposes), making this identifier type frequently available in the PO/invoice data discussed in the transactional-data topic without requiring separate collection effort
- Public accessibility for verification purposes varies substantially by jurisdiction — some national registries offer public lookup tools, while others restrict access

[Unverified] Specific national tax registration systems, their public accessibility, and verification mechanisms are subject to jurisdiction-specific rules that change over time; current verification procedures for any specific jurisdiction should be confirmed against that jurisdiction's current tax authority or corporate registry resources rather than assumed from general characterization.

### Comparative Overview

| Identifier | Issuing Body | Scope Level | Public Accessibility | Primary Original Use Case |
| --- | --- | --- | --- | --- |
| D-U-N-S | Dun & Bradstreet | Often facility/location level | Largely proprietary/commercial | Business credit and commercial reporting |
| LEI | GLEIF-accredited LOUs | Legal entity level | Publicly, freely queryable | Financial regulatory reporting |
| Tax Registration Numbers | National tax authorities | Legal entity level (jurisdiction-specific) | Varies by jurisdiction | Tax administration |

### Application to Entity Resolution

```mermaid
flowchart TD
    A[Supplier Record in PO Data] --> B{Identifier Present?}
    B -->|D-U-N-S| C[Match via D-U-N-S Cross-Reference]
    B -->|LEI| D[Match via GLEIF Database Lookup]
    B -->|Tax ID| E[Match via National Registry Cross-Reference]
    B -->|None| F[Fall back to Name/Address Text Matching]
    C --> G[Resolved Unique Entity]
    D --> G
    E --> G
    F --> H{Confidence Sufficient?}
    H -->|Yes| G
    H -->|No| I[Flag for Manual Verification]
```

#### Multi-Identifier Cross-Referencing

Given that no single identifier system offers universal coverage, robust entity resolution typically involves cross-referencing multiple identifier types where available, using whichever identifier(s) a given data source happens to provide, and falling back to name/address-based fuzzy matching (with appropriately lower confidence weighting, per the confidence-attribute discipline discussed in the knowledge-graph topic) where no identifier is present.

**Example**

A supplier's D-U-N-S number appears in the OEM's own supplier master data (collected during onboarding, per the onboarding-portal topic), while trade/customs data for that same physical shipment references only the entity's national tax registration number. Cross-referencing these two identifier types — potentially via a commercial business information database that maintains cross-mappings between identifier systems — allows the OEM to confirm the trade shipment and the onboarded supplier record refer to the same legal entity with higher confidence than name-matching alone would provide.

### Relevance to Corporate Ownership and Structure Disclosure

Corporate identifiers, particularly the LEI's parent-entity relationship data, connect directly to the ownership and beneficial interest disclosure obligations discussed earlier in this curriculum:

- **Corporate family mapping** — identifier systems that maintain parent-subsidiary relationship data can help reveal that nominally distinct suppliers (appearing as separate entities in transactional or trade data) are actually related through common ownership, relevant to the true-diversification analysis discussed in the common-suppliers and knowledge-graph topics
- **Sanctions and restricted-party screening** — accurate legal entity identification via standardized identifiers supports more reliable screening against sanctions and denied-party lists than name-based matching alone, given the risk of false positives/negatives inherent in text-based name matching across different transliterations or naming conventions

### Role in Knowledge Graph and Platform Architecture

**Key Points**

- Corporate identifiers function as ideal candidate "primary keys" for supplier/entity nodes in the knowledge graph architecture discussed in the prior topic, providing the stable matching key that entity resolution requires before graph population
- Third-party supply network intelligence platforms (discussed two topics prior) frequently incorporate one or more of these identifier systems as part of their underlying entity resolution infrastructure, since building reliable multi-source entity matching without standardized identifiers is a substantial undertaking
- Onboarding portal design (discussed earlier in this curriculum) benefits from capturing corporate identifiers at registration, providing durable matching keys usable across the supplier's entire data lifecycle within the organization's systems

### Limitations and Practical Considerations

- **Incomplete adoption** — not all suppliers, particularly smaller or less formally registered entities (connecting to the SME constraints discussed earlier), will have an LEI or D-U-N-S number, and even tax registration availability varies by jurisdiction and business formality
- **Facility vs. entity level mismatch** — D-U-N-S's facility-level assignment versus LEI's strict legal-entity-level assignment means these systems are not directly interchangeable without careful mapping logic, particularly relevant where an OEM needs facility-level granularity (e.g., for a specific audit or site verification) rather than legal-entity-level identification alone
- **Identifier data currency** — like any disclosed data, identifier records can become outdated following corporate restructuring, mergers, or dissolution, requiring the same currency management discipline discussed throughout this chapter for other disclosed data types
- **Cost/access barriers for proprietary systems** — commercial identifier and cross-reference databases (e.g., full D-U-N-S database access with associated business intelligence) typically require paid subscription, an implementation cost consideration relative to the LEI's free public accessibility

### Program Design Considerations

**Key Points**

- Capture available corporate identifiers (D-U-N-S, LEI, tax registration number) as standard fields during supplier onboarding, providing durable matching keys for all downstream mapping and entity resolution work
- Prefer publicly accessible identifier systems (such as LEI) where feasible for cross-organizational or industry-utility data sharing contexts, given the accessibility advantages discussed above relative to proprietary systems
- Build fallback name/address matching logic with appropriately reduced confidence weighting for the meaningful population of suppliers, particularly smaller entities, that will lack one or more standardized identifiers
- Periodically refresh identifier data as part of the broader disclosure and onboarding currency management processes discussed earlier in this curriculum, rather than treating identifier capture as a one-time registration event

### Common Pitfalls

- **Assuming universal identifier coverage** — designing entity resolution processes that depend entirely on standardized identifiers being present, without adequate fallback matching logic for the substantial population of suppliers lacking one or more identifier types
- **Conflating facility and entity-level identifiers** — mismatching D-U-N-S (often facility-level) against LEI or tax ID (entity-level) data without accounting for this structural difference, producing incorrect entity resolution conclusions
- **Treating identifier match as complete verification** — assuming a successful identifier cross-reference confirms all aspects of a supplier relationship, when identifier matching confirms entity identity specifically, not other claims (compliance status, capability, practices) requiring separate verification
- **Neglecting identifier currency** — failing to account for identifier records becoming outdated following corporate changes, leading to entity resolution errors following mergers, acquisitions, or dissolutions
- **Underutilizing free/public identifier resources** — defaulting to costly proprietary identifier systems without considering whether publicly accessible options (such as LEI/GLEIF data) would adequately serve the specific entity resolution need

### Related Topics

- Supply Chain Knowledge Graphs
- Purchase Order, Invoice, and Bill of Materials Data Sources
- Trade, Customs, and Bill of Lading Data
- Sub Tier Disclosure Obligations
- Sub Tier Onboarding Portals and Data Collection
- Common Suppliers Shared Across Multiple Buyers
- Third Party Supply Network Intelligence Platforms