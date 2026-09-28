## Sourcing Agents and Intermediary Entities

### Definition and Functional Distinction

A **sourcing agent** is a third-party entity that facilitates a transaction between a buyer and a supplier without taking title to the goods, typically earning compensation via commission, retainer, or fee-for-service. An **intermediary entity** is a broader category that includes sourcing agents but also encompasses entities that *do* take title — such as trading companies, distributors, and import/export merchants — meaning the intermediary bears inventory and sometimes credit risk that a pure agent does not.

The defining legal and economic distinction is **title transfer and principal-agent status**:

- **Agent model**: the agent acts on behalf of the buyer (or occasionally the supplier), never owns the goods, and is legally distinguishable from the manufacturer in contract and liability terms. The buyer contracts directly (or via the agent as a disclosed representative) with the manufacturer.
- **Merchant/trading intermediary model**: the intermediary buys from the manufacturer and resells to the buyer, taking title, inventory risk, and often currency/credit risk, and earning margin (not just commission) on the transaction.

**Key Points**

- Agents represent a *service relationship*; merchant intermediaries represent a *resale relationship*.
- The choice between agent and merchant intermediary models has direct implications for liability, IP exposure, and financial risk allocation.
- Intermediaries can sit between any two tiers in the supply chain — not only between the OEM and Tier 1, but also between Tier 2 and Tier 3, particularly in cross-border sourcing.

### Why Intermediaries Exist in Tiered Supply Chains

1. **Market access and local knowledge** — buyers entering unfamiliar geographies (e.g., a Western OEM sourcing from Southeast Asian manufacturers) rely on agents with language capability, regulatory knowledge, and established supplier networks.
2. **Transaction cost reduction for fragmented supply bases** — when the addressable supplier base is highly fragmented (thousands of small manufacturers), an intermediary aggregates volume and reduces the buyer's search and qualification costs.
3. **Risk transfer via merchant intermediaries** — trading companies absorb currency risk, minimum-order-quantity mismatches, and payment-term arbitrage (paying suppliers faster than they are paid by buyers, for a fee).
4. **Confidentiality and arm's-length structuring** — in some cases, buyers use intermediaries to obscure ultimate end-customer identity from suppliers (or vice versa), for competitive or compliance reasons.
5. **Consolidation of small-lot purchasing** — an intermediary can aggregate orders from multiple small buyers to meet a manufacturer's minimum order quantity (MOQ), a role especially common in textile, electronics component, and specialty chemical sourcing.

### Structural Position in the Tier Hierarchy

```mermaid
flowchart LR
    Buyer[Buyer / OEM] -->|Commission/fee| Agent[Sourcing Agent]
    Agent -->|Facilitates, no title transfer| Mfr[Manufacturer / Supplier]
    Buyer -.contract of sale.-> Mfr
    Buyer2[Buyer / OEM] -->|Purchase order, pays margin| Trader[Trading Company / Merchant Intermediary]
    Trader -->|Takes title, resells| Mfr2[Manufacturer / Supplier]
```

Note the difference in contractual privity: in the agent model, the underlying sale contract typically still runs between buyer and manufacturer (the agent facilitates but is not a party to the sale), whereas in the merchant model, there are two distinct sale contracts — manufacturer-to-trader and trader-to-buyer — with the trader as counterparty to both.

### Common Intermediary Archetypes

| Archetype | Title Transfer | Compensation | Typical Use Case |
| --- | --- | --- | --- |
| Buying agent | No | Commission (% of PO value) | Market entry, supplier identification, local negotiation support |
| Import/export merchant | Yes | Margin on resale | Cross-border trade, regulatory/customs complexity |
| Trading company (sogo shosha model) | Yes | Margin, financing spread | Large-scale commodity and industrial goods trade |
| Consolidator/freight forwarder-agent hybrid | No (goods) / Yes (freight contract) | Fee + logistics margin | Small-lot aggregation, LCL (less-than-container-load) consolidation |
| Manufacturer's representative | No | Commission | Represents supplier's interests to multiple buyers (reverse agency) |
| Licensed customs broker/agent | No | Fee-for-service | Regulatory compliance, tariff classification, customs clearance |

### Agency Relationship Mechanics

In the classic buying-agent structure, the legal relationship is governed by agency law principles:

- **Disclosed agency**: the manufacturer knows it is dealing with a buyer's agent, and the buyer is bound as principal. This is the most common and legally cleanest structure, minimizing dispute risk.
- **Undisclosed agency**: the agent contracts in its own name without revealing the principal, used occasionally for competitive confidentiality, but creates legal complexity if the manufacturer later seeks to enforce against the true principal.
- **Fiduciary duty**: a properly structured agent owes the buyer duties of loyalty and care, meaning the agent cannot secretly earn additional margin from the manufacturer (a "double-dipping" or undisclosed kickback risk) without breaching fiduciary obligations — a common point of commercial dispute in sourcing agent relationships.

### Risk and Governance Considerations

**Advantages of Using Intermediaries**

- Reduced supplier search and qualification burden in unfamiliar or fragmented markets.
- Faster market entry without building an internal sourcing organization from scratch.
- Risk transfer (in the merchant model) for currency, payment timing, and minimum-order mismatches.
- Aggregation leverage — intermediaries pooling volume across multiple buyers can negotiate better terms than any single small buyer could alone.

**Disadvantages and Risks**

- **Margin stacking / cost opacity** — buyers often cannot see the manufacturer's true ex-factory price, making cost transparency and negotiation leverage difficult, particularly with merchant intermediaries who are not obligated to disclose their markup.
- **Quality and compliance visibility gap** — similar to the sub-tier visibility problem with lead suppliers, an intermediary can obscure the buyer's line of sight into actual manufacturing conditions, raising risk for ethical sourcing, conflict minerals, and forced-labor compliance (e.g., UFLPA, EU Corporate Sustainability Due Diligence Directive).
- **Single point of failure for market access** — over-reliance on one agent for an entire geography or supplier category creates concentration risk; loss of the agent relationship can sever the buyer's practical access to that supply base.
- **Conflict of interest risk** — an agent may simultaneously represent competing buyers or receive undisclosed compensation from the manufacturer, creating incentive misalignment.
- **Reduced direct relationship equity** — over time, the manufacturer's commercial relationship and trust may reside with the intermediary rather than the end buyer, weakening the buyer's negotiating position if the intermediary relationship ends.

### Due Diligence and Contractual Controls

Buyers commonly mitigate intermediary risk through:

- **Cost transparency clauses** — requiring the agent to disclose commission structure and, in some cases, the underlying ex-factory price (a practice known as "open-book costing" or "cost-plus agency").
- **Anti-corruption and sanctions screening** — particularly relevant under the U.S. Foreign Corrupt Practices Act (FCPA) and UK Bribery Act, since intermediaries are a well-documented vector for corrupt payment facilitation; buyers typically require agent due diligence, watchlist screening, and contractual anti-bribery representations.
- **Right-to-audit clauses reaching the underlying manufacturer** — even when using an intermediary, buyers increasingly require direct or delegated audit rights over the actual factory, not just the intermediary's documentation.
- **Exclusivity vs. non-exclusivity terms** — defining whether the agent has exclusive rights to source a category/region for the buyer, balancing relationship depth against lock-in risk.
- **Direct manufacturer identification requirements** — mandating disclosure of the actual manufacturing entity's name and location, increasingly required for regulatory traceability (conflict minerals, forced labor, country-of-origin/tariff compliance) regardless of intermediary structure.

### Compliance-Driven Disintermediation Pressure

[Inference] Regulatory trends toward supply chain traceability (conflict minerals reporting, forced labor due diligence regimes such as UFLPA, and Scope 3 emissions disclosure) have generally increased pressure on buyers to obtain visibility through intermediaries to the actual manufacturing tier, though the extent to which this has structurally reduced reliance on intermediaries varies significantly by industry and is not uniformly documented across sectors.

**Example**

A mid-sized electronics OEM sourcing passive components from a fragmented base of small Chinese manufacturers may engage a Hong Kong-based trading company that takes title to goods, consolidates shipments from multiple factories into single containers, and extends 60-day payment terms to the OEM while paying manufacturers on 30-day terms — effectively providing supply chain financing as part of its intermediary margin. The OEM gains simplified logistics and reduced supplier-management overhead but sacrifices direct visibility into individual factory conditions and pays an embedded margin it cannot independently verify against the manufacturers' actual ex-factory pricing.

### Distinguishing Intermediaries from Lead Suppliers

Sourcing agents and merchant intermediaries differ functionally from the lead supplier coordination role: a lead supplier integrates sub-tier components into a value-added subsystem and bears design/engineering responsibility, whereas an intermediary primarily facilitates a transaction or provides logistics/financing services without engineering integration responsibility. An intermediary typically does not perform specification flow-down, quality engineering, or systems integration — its value proposition is transactional facilitation, market access, or risk transfer, not technical integration.

**Related Topics**

- Trading Company (Sogo Shosha) Models in Global Commodity Sourcing
- Anti-Corruption Due Diligence for Third-Party Sourcing Intermediaries
- Cost Transparency and Open-Book Costing in Agency Relationships
- Forced Labor and Conflict Minerals Traceability Through Intermediated Supply Chains
- Supply Chain Financing via Merchant Intermediary Payment Term Arbitrage
- Minimum Order Quantity Aggregation and Small-Lot Consolidation
- Principal-Agent Fiduciary Duty in Commercial Sourcing Law