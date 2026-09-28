## Exclusivity, Most Favored Customer, and Non Compete Terms


### Overview

Exclusivity, Most Favored Customer, and Non-Compete Terms are contractual mechanisms that restrict the commercial freedom one or both parties would otherwise have to trade with third parties, deployed in exchange for some form of reciprocal commitment — typically volume assurance, favorable pricing, or protection of a strategic investment. Each mechanism restricts a different dimension of commercial freedom, and each carries distinct antitrust/competition-law sensitivity that becomes more pronounced as the restricting party's market position grows stronger, making these among the more heavily scrutinized clauses in supply agreement negotiation.

### Exclusivity Clauses

**Buyer Exclusivity (Sole-Source Commitment)**

The buyer agrees to purchase a defined product category exclusively from one supplier, foregoing the right to source the same or a substitutable item elsewhere during the agreement term. This is functionally the buyer's side of what a Framework Agreement or Blanket Order often assumes but does not always explicitly state — a blanket order can exist without true exclusivity if the buyer retains the right to also source from alternate suppliers for the same need.

**Supplier Exclusivity (Restricted Customer Base)**

The supplier agrees not to sell a defined product, technology, or design to the buyer's competitors, or not to sell at all outside the buyer's specific application, protecting the buyer's competitive differentiation when the supplier's offering itself constitutes part of what makes the buyer's end product distinctive.

**Mutual Exclusivity**

Both restrictions apply simultaneously — common in deeply integrated strategic partnerships where both parties have made investments specifically premised on the other's exclusive commitment (dedicated tooling, co-developed technology under Intellectual Property and Tooling Ownership Clauses).

```mermaid
flowchart LR
    subgraph "Buyer Exclusivity"
    A1["Buyer"] -->|"purchases only from"| A2["Supplier"]
    A1 -.->|"forgoes purchasing
from alternates"| A3["Alternate Suppliers"]
    end
```

```mermaid
flowchart LR
    subgraph "Supplier Exclusivity"
    B1["Supplier"] -->|"sells only to"| B2["Buyer"]
    B1 -.->|"forgoes selling to"| B3["Buyer's Competitors"]
    end
```

**Scope Limitations Within Exclusivity**

Exclusivity clauses are rarely absolute; they are typically bounded by:

- **Field of use**: exclusivity limited to a specific application, product line, or industry, allowing the supplier to sell the same underlying technology into unrelated markets.
- **Geography**: exclusivity limited to a specific region, common where a supplier has separate distribution or manufacturing relationships across different global markets.
- **Duration**: exclusivity tied to a defined term or program lifecycle rather than being open-ended, often coinciding with the amortization period of an associated dedicated investment (see Tooling Ownership in the prior topic).
- **Volume/performance carve-outs**: exclusivity conditioned on the exclusive party continuing to meet defined performance or volume thresholds, with the restriction lapsing if those conditions are not maintained.

### Most Favored Customer (MFC) / Most Favored Nation (MFN) Clauses

**Definition**

A Most Favored Customer clause obligates the supplier to offer the buyer pricing and/or terms no less favorable than those the supplier extends to any other customer for a comparable product and volume — essentially a contractual guarantee that the buyer will not discover it is paying more than a similarly situated competitor for functionally the same input.

**Structural Variants**

- **Retrospective MFC**: the supplier must proactively notify the buyer and retroactively adjust pricing if a more favorable term is granted to another customer during the contract period.
- **Prospective-only MFC**: the obligation applies only to terms offered going forward from the point of notification, without retroactive adjustment for the period before discovery.
- **Comparable-terms qualifier**: MFC clauses typically require the comparison to be genuinely comparable — similar volume, similar specification, similar risk profile — since an unqualified MFC clause invites disputes over whether a cited "more favorable" deal with another customer was actually equivalent in every relevant respect.

**Verification Challenge**

MFC clauses are notoriously difficult to enforce in practice because the buyer generally has no independent visibility into what the supplier charges other customers — the clause depends heavily on either the supplier's good-faith self-certification, a limited audit right permitting the buyer (or an independent third party under confidentiality) to review the supplier's other customer pricing, or the buyer's own market intelligence surfacing a discrepancy.

### Non-Compete Clauses

**Definition and Scope**

A non-compete clause restricts a party from engaging in specified competitive activity, most commonly appearing in supply chain contexts as a restriction on a supplier developing, manufacturing, or supplying a competing product to the buyer's direct competitors, or occasionally restricting a departing key employee or the supplier organization itself from entering the buyer's own market.

**Distinguishing Non-Compete from Supplier Exclusivity**

The two overlap substantially but are conceptually distinct: supplier exclusivity restricts *who the supplier can sell to*, while a non-compete more broadly restricts *what the supplier can do*, potentially extending beyond the specific product supplied to the buyer into adjacent technology areas or entirely different product lines the supplier might otherwise have pursued independently.

**Reasonableness and Enforceability**

Non-compete clauses face the most significant legal enforceability scrutiny among the three mechanisms in this topic, particularly in jurisdictions that generally disfavor restraints on trade: courts frequently require the restriction be reasonable in scope, geography, and duration relative to the legitimate business interest it protects, and an overly broad non-compete risks being narrowed or voided entirely by a court rather than enforced as written.

### Competition Law / Antitrust Considerations

**Key Points**

- Exclusivity and non-compete clauses attract antitrust scrutiny most acutely when the restricting party holds significant market power, since a dominant buyer's exclusivity demand can foreclose competitors from accessing a critical supplier, and a dominant supplier's exclusivity demand can similarly foreclose competing buyers from accessing a critical input — the same clause that is commercially unremarkable between parties of modest market share can become a competition-law violation when imposed by or upon a dominant player.
- MFC clauses have drawn increasing antitrust attention in several jurisdictions specifically because, in some market structures, they can have the practical effect of discouraging suppliers from offering discounts to any customer (since any discount must be extended to the MFC beneficiary as well), potentially dampening price competition across the entire market rather than merely protecting one buyer.
- [Inference] The specific antitrust risk threshold varies substantially by jurisdiction and by the specific market's competitive structure; this is a specialized area where supply agreement drafting should generally involve legal counsel with competition-law expertise rather than relying on general commercial contract templates, since what is a routine, low-risk clause in one market context can be a significant compliance exposure in another.

### Interaction with Other Commercial Terms

**Key Points**

- Exclusivity commitments are frequently the reciprocal consideration justifying favorable pricing, volume commitments, or take-or-pay structures (see Volume Commitments, Flexibility Bands, and Take or Pay) — a supplier accepting a lower unit price in exchange for guaranteed exclusive volume is a common, mutually rational trade rather than exclusivity existing as an isolated demand.
- Exclusivity and dedicated tooling investment (see Intellectual Property and Tooling Ownership Clauses) are commonly linked: a supplier investing in buyer-specific dedicated capacity reasonably expects exclusivity or an equivalent volume commitment justifying that investment, and a mismatch (dedicated investment without corresponding exclusivity or volume protection) leaves the supplier exposed to the buyer diverting volume elsewhere after the investment is sunk.
- Non-compete restrictions can conflict with a supplier's own upstream sourcing freedom: if a Tier 1 supplier is restricted from selling a specific technology to the OEM's competitors, the Tier 1 must ensure its own Tier 2 sourcing arrangements do not inadvertently create a parallel restriction that limits its ability to serve the OEM relationship it is trying to protect.

### Common Failure Modes

- **Exclusivity granted without a defined performance or volume floor**: a buyer locked into exclusive sourcing from a supplier that subsequently underperforms, without a contractual mechanism to exit exclusivity short of terminating the entire relationship.
- **MFC clause lacking a practical verification mechanism**: a clause that sounds protective on paper but is never actually enforceable in practice because no audit right or comparable-terms definition was negotiated alongside it.
- **Non-compete drafted overly broadly relative to jurisdiction-specific enforceability norms**: a clause that a court later narrows or voids entirely, leaving the drafting party with less protection than intended and having spent negotiation leverage securing an unenforceable term.
- **Exclusivity/dedicated investment mismatch**: a supplier makes a dedicated capital investment without securing a term of exclusivity or volume commitment adequate to amortize it, or conversely a buyer grants exclusivity without confirming the supplier's dedicated investment actually justifies foreclosing its own sourcing alternatives.
- **Antitrust risk unaddressed due to treating these as routine boilerplate**: exclusivity, MFC, or non-compete language copied from a standard template without assessing the specific market power context, missing a genuine competition-law exposure.

### Related Topics

- Volume Commitments, Flexibility Bands, and Take or Pay
- Intellectual Property and Tooling Ownership Clauses
- Framework Agreements and Blanket Orders
- Contract Types: Fixed Price, Cost Plus, Target Cost, and Gain Share
- Competition law / antitrust compliance in vertical supply agreements
- Supplier relationship segmentation and strategic partnership structuring