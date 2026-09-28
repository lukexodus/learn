## Transfer Pricing and Tax Structuring


### Overview

Transfer Pricing and Tax Structuring govern how prices are set for transactions between related entities within the same corporate group operating across a multi-tier, often multinational supply chain, and how the resulting tax consequences are managed across the jurisdictions the group operates in. This differs fundamentally from every other commercial topic in this chapter's coverage so far, which addressed pricing and terms between *independent, arm's-length* parties: transfer pricing specifically addresses the pricing of goods, services, and intellectual property moving between entities under common ownership or control — for example, a manufacturing subsidiary in one country supplying a distribution subsidiary in another, both owned by the same parent — where the price is not disciplined by independent negotiation in the same way an external supplier relationship would be, and is instead governed by tax law requirements designed to prevent artificial profit shifting between jurisdictions.

### Why Transfer Pricing Rules Exist

**The Arm's Length Principle**

Because related entities do not negotiate against each other with the same adversarial incentive independent parties would, a multinational group could, absent regulation, set intercompany prices to shift profit toward whichever jurisdiction has the lowest tax rate — for example, a low-tax manufacturing subsidiary charging its high-tax-jurisdiction sister distribution company an artificially high price, concentrating profit (and therefore tax liability reduction) in the low-tax location. Virtually all major tax jurisdictions require related-party transactions to be priced according to the **arm's length principle**: the price that would have been charged between independent, unrelated parties in a comparable transaction under comparable circumstances.

**OECD Framework**

The **OECD Transfer Pricing Guidelines** provide the internationally referenced framework most jurisdictions' domestic transfer pricing rules are built around (though implementation and enforcement rigor vary significantly by country), establishing the accepted methodologies for determining and documenting an arm's-length price.

### Transfer Pricing Methods

**Comparable Uncontrolled Price (CUP) Method**

Compares the related-party transaction price directly against the price charged in a comparable transaction between independent parties — the most direct method where a genuinely comparable independent transaction exists, but frequently difficult to apply where the intercompany transaction involves a unique product, proprietary technology, or a market with no observable independent comparable.

**Cost Plus Method**

Applies a market-benchmarked markup percentage to the supplying entity's costs, commonly used for intercompany transactions involving contract manufacturing or routine service provision, where the supplying entity performs a defined function without bearing significant entrepreneurial risk — conceptually related to, but formally distinct from, the cost-plus contract type and cost-plus pricing mechanism discussed elsewhere in this chapter, since here the "plus" markup must itself be benchmarked against independent comparable transactions rather than simply negotiated.

**Resale Price Method**

Works backward from the price at which a distribution entity resells the product to independent third parties, subtracting an appropriate gross margin (benchmarked against independent distributors performing comparable functions) to derive the arm's-length intercompany transfer price.

**Transactional Net Margin Method (TNMM)**

Compares the net profit margin (rather than gross margin or price) realized by the tested entity in the intercompany transaction against the net margins realized by independent companies performing comparable functions — the most commonly applied method in practice for many manufacturing and distribution structures, largely because it is less sensitive to product-level comparability differences than the CUP method.

**Profit Split Method**

Divides the combined profit from the intercompany transaction between the related entities based on the relative value of each entity's contribution — used where both related entities make unique, valuable contributions (such as significant intellectual property developed by both) such that no single-entity-tested method adequately captures the economics of the arrangement.

```mermaid
flowchart TD
    A["Intercompany transaction
requiring arm's-length pricing"] --> B{"Nature of transaction
and available comparables"}
    B -->|"Direct comparable
transaction exists"| C["Comparable Uncontrolled
Price (CUP) Method"]
    B -->|"Routine manufacturing/
service function"| D["Cost Plus Method"]
    B -->|"Distribution function"| E["Resale Price Method"]
    B -->|"No close product-level
comparable available"| F["Transactional Net
Margin Method (TNMM)"]
    B -->|"Both parties contribute
unique, valuable IP/function"| G["Profit Split Method"]
```

### Functional and Risk Analysis

**Key Points**

- Before any pricing method is applied, transfer pricing analysis requires a **functional analysis** — identifying which entity performs which functions (manufacturing, R&D, marketing, distribution), which entity owns which assets (particularly valuable intangibles like patents, trademarks, and proprietary process know-how — see Intellectual Property and Tooling Ownership Clauses for the parallel arm's-length IP ownership concept), and which entity bears which risks (market risk, inventory risk, credit risk, product liability risk).
- The arm's-length return each entity is entitled to is meant to correspond to its actual functions, assets, and risks — an entity performing only routine contract manufacturing with no market risk and no valuable IP ownership is generally entitled to a modest, relatively stable return (commonly priced via the Cost Plus or TNMM method), while an entity bearing entrepreneurial risk and owning valuable intangibles is generally entitled to residual profit (or loss) after other entities receive their routine functional returns.
- This functional/risk allocation has direct relevance to the multi-tier supply chain structure: a captive manufacturing subsidiary that is contractually and functionally a routine contract manufacturer (bearing minimal inventory or market risk, per the intercompany agreement's actual terms) should be priced and taxed differently than one that behaves, in substance, as a full-risk-bearing manufacturer — and tax authorities frequently scrutinize whether the actual functional reality matches what the intercompany agreements formally describe.

### Documentation Requirements

**Master File and Local File Structure**

Most jurisdictions following the OECD's Base Erosion and Profit Shifting (BEPS) framework require multinational groups to maintain:

- **Master File**: a group-level document describing the overall business, its intangibles, its intercompany financial arrangements, and its global transfer pricing policies.
- **Local File**: jurisdiction-specific documentation detailing the local entity's specific intercompany transactions, the transfer pricing method applied, and the comparable data supporting that application.
- **Country-by-Country Reporting (CbCR)**: for sufficiently large multinational groups, an aggregate report showing revenue, profit, tax paid, and headcount by jurisdiction, giving tax authorities visibility into whether profit allocation across jurisdictions appears consistent with actual economic activity in each location.

**Advance Pricing Agreements (APAs)**

A proactive mechanism where a taxpayer negotiates and agrees the transfer pricing methodology for a specific transaction with one or more tax authorities in advance, providing certainty and reducing audit risk for the covered transactions and period — particularly valuable for high-value, recurring intercompany transactions where the cost of periodic transfer pricing disputes would otherwise be substantial.

### Customs Valuation Interaction

**Key Points**

- Transfer pricing for income tax purposes and customs valuation for import duty purposes are governed by related but distinct rules, and a price adjusted for one purpose does not automatically satisfy the other — customs authorities generally want the transaction value used for duty assessment to reflect genuine transaction value, creating a structural tension with income-tax transfer pricing adjustments, which sometimes move the price *after* the goods have already cleared customs at the original invoiced value.
- This interaction connects directly to Incoterms and Landed Cost calculations discussed earlier: the transfer price used for an intercompany cross-border shipment is the base figure to which duties, freight, and other landed cost components apply, meaning transfer pricing policy has downstream consequences for the group's aggregate customs duty exposure, not merely its income tax position.
- Some jurisdictions and customs authorities have begun developing more formal mechanisms to reconcile transfer pricing adjustments with customs valuation, but [Inference] the alignment between the two regimes remains incomplete and jurisdiction-dependent rather than fully harmonized, making this an area where specialized customs and tax advice is generally warranted for significant intercompany cross-border flows rather than assuming income-tax transfer pricing compliance automatically satisfies customs requirements.

### Application Across Tiers

**Key Points**

- Transfer pricing considerations arise specifically at tier boundaries where the buying and selling entities are commonly owned or controlled — a fully independent Tier 1-to-Tier 2 arm's-length relationship between unrelated companies is not subject to transfer pricing rules at all, but a multinational OEM sourcing from its own wholly-owned Tier 1 manufacturing subsidiary in a different country is squarely within transfer pricing's scope.
- Vertically integrated multi-tier structures (where a single corporate group owns entities across what would otherwise be independent tiers) face compounding transfer pricing complexity, since each intercompany boundary within the group requires its own arm's-length analysis, documentation, and consistency with the group's overall transfer pricing policy.
- Restructuring a multi-tier supply chain (relocating a manufacturing function to a different jurisdiction, converting an independent supplier relationship to a wholly-owned subsidiary through acquisition) frequently triggers a formal transfer pricing analysis of the restructuring itself, since tax authorities scrutinize whether valuable functions, assets, or risks were transferred between jurisdictions as part of the restructuring and whether appropriate compensation for that transfer was recognized.

### Common Failure Modes

- **Transfer pricing policy set for tax efficiency without regard to actual functional reality**: an intercompany agreement describing an entity as a low-risk contract manufacturer while its actual operational behavior involves substantial market or inventory risk-bearing, creating exposure if a tax authority audit finds the documented functional analysis does not match actual conduct.
- **Master File / Local File documentation prepared reactively rather than contemporaneously**: documentation assembled only in response to an audit request rather than maintained on an ongoing basis, undermining its credibility as genuine contemporaneous support for the pricing applied.
- **Customs valuation and transfer pricing treated as fully aligned when they are not**: assuming a transfer pricing adjustment automatically and correctly updates the customs value used for duty purposes, without separately confirming compliance with the customs authority's own valuation rules.
- **Transfer pricing policy not revisited after a supply chain restructuring**: functions, assets, or risks shift between entities as the physical or operational supply chain evolves, without a corresponding update to the transfer pricing policy and documentation reflecting the new reality.

### Related Topics

- Incoterms and Transfer of Risk (customs valuation base and Incoterm interaction)
- Total Cost of Ownership and Landed Cost
- Should Cost and Cost Breakdown Modeling (arm's-length benchmarking parallels)
- Intellectual Property and Tooling Ownership Clauses (intangible ownership and functional analysis)
- Force Majeure and Change of Law Clauses (regulatory/tax law change risk)
- OECD Base Erosion and Profit Shifting (BEPS) framework and Country-by-Country Reporting