## Incoterms and Transfer of Risk


### Overview

Incoterms (International Commercial Terms) are a standardized set of trade terms, published and periodically revised by the International Chamber of Commerce (ICC), that define precisely where responsibility for cost, risk, and logistical obligation transfers from seller to buyer during an international (or increasingly, domestic) shipment. Incoterms exist because "who pays for what, and who bears the risk of loss at each stage" is otherwise a recurring source of ambiguity and dispute in cross-border trade — by referencing a defined three-letter Incoterm in a contract, both parties invoke a precisely defined, internationally recognized allocation of cost and risk without needing to negotiate and write out that allocation from scratch in every purchase agreement.

### Why Cost and Risk Transfer Are Distinct

A critical, frequently misunderstood feature of Incoterms is that the point at which the **buyer becomes responsible for cost** and the point at which the **buyer bears risk of loss or damage** are not always the same point in the shipment's journey, depending on the specific term used. Under most terms they coincide, but the terms are structured this way deliberately: risk transfer is about who bears financial loss if the goods are damaged or lost in transit, which is a separate legal question from who is contractually obligated to pay each stage of transportation cost.

### The Incoterms 2020 Framework

**Structure: Two Groups**

Incoterms 2020 (the current edition referenced by most active contracts) organizes eleven terms into two groups based on transport mode:

**Rules for Any Mode of Transport**

- **EXW (Ex Works)**: seller's obligation is minimal — goods are made available at the seller's premises; buyer bears all cost and risk from that point, including loading, export clearance, and the entire transport journey.
- **FCA (Free Carrier)**: seller delivers goods, cleared for export, to a carrier nominated by the buyer at a named place; risk transfers at that handover.
- **CPT (Carriage Paid To)**: seller pays for carriage to the named destination, but risk transfers to the buyer once goods are handed to the first carrier — an example of cost and risk transfer points diverging.
- **CIP (Carriage and Insurance Paid To)**: as CPT, but the seller also arranges insurance covering the buyer's risk during transit.
- **DAP (Delivered at Place)**: seller bears cost and risk until goods arrive at the named destination, ready for unloading.
- **DPU (Delivered at Place Unloaded)**: as DAP, but the seller is also responsible for unloading at the destination.
- **DDP (Delivered Duty Paid)**: seller bears maximum obligation — cost and risk through final delivery, including import duties and taxes at destination.

**Rules for Sea and Inland Waterway Transport**

- **FAS (Free Alongside Ship)**: seller delivers goods alongside the vessel at the port of shipment; risk transfers there.
- **FOB (Free on Board)**: seller delivers goods loaded onto the vessel; risk transfers once goods are on board.
- **CFR (Cost and Freight)**: seller pays freight to the destination port, but risk transfers once goods are loaded onto the vessel at origin — again, cost and risk transfer points diverge.
- **CIF (Cost, Insurance, and Freight)**: as CFR, but the seller also arranges insurance for the buyer's transit risk.

```mermaid
flowchart LR
    subgraph Seller Obligation Increases →
    EXW["EXW
(minimum seller obligation)"] --> FCA
    FCA --> FAS
    FAS --> FOB
    FOB --> CFR
    CFR --> CIF
    CIF --> CPT
    CPT --> CIP
    CIP --> DAP
    DAP --> DPU
    DPU --> DDP["DDP
(maximum seller obligation)"]
    end
```

### Cost vs. Risk Transfer Point Comparison

| Incoterm | Risk Transfers At | Cost Responsibility Ends (Seller) |
| --- | --- | --- |
| EXW | Seller's premises | Seller's premises |
| FOB | Goods loaded on vessel | Goods loaded on vessel |
| CFR | Goods loaded on vessel (origin) | Destination port (freight paid) |
| CIF | Goods loaded on vessel (origin) | Destination port (freight + insurance paid) |
| DAP | Arrival at named destination | Arrival at named destination |
| DDP | Arrival at named destination, duty paid | Arrival at named destination, duty paid |

The CFR and CIF rows illustrate the divergence directly: the seller pays for freight all the way to the destination port, yet the buyer already bears the risk of loss or damage from the moment goods were loaded at origin — if the shipment is damaged in transit under CFR/CIF terms, the buyer (or its cargo insurer, under CIF, since the seller only arranges the insurance policy, with the buyer typically as beneficiary) bears that loss, not the seller, even though the seller is still paying the freight bill.

### Application to Landed Cost and TCO Calculation

**Key Points**

- The Incoterm governing a purchase directly determines which cost components are embedded in the quoted unit price versus incurred separately by the buyer — comparing an EXW quote against a DDP quote for the same part without adjusting for the Incoterm difference produces a materially misleading price comparison, since the DDP price already includes freight, insurance, and duties that the EXW price excludes entirely (see Total Cost of Ownership and Landed Cost).
- Risk transfer point matters independently of cost allocation for insurance planning: a buyer purchasing under FOB terms bears transit risk from the origin port onward and must arrange its own cargo insurance for that risk, whereas a buyer purchasing under CIF or DDP terms may rely on insurance the seller has already arranged (though verifying the adequacy of seller-arranged coverage remains the buyer's own responsibility).
- Named place/destination precision matters materially: an Incoterm alone is incomplete without specifying the actual named location (e.g., "FOB Shanghai" or "DAP Batac City warehouse") — the same three-letter term applied to different named locations produces different cost and risk allocations.

### Interaction Across Tiers

**Key Values**

- Incoterms are negotiated independently at each tier boundary, and a mismatch across adjacent boundaries can create a coverage gap: if a Tier 2 supplier sells to a Tier 1 under FOB terms (Tier 1 bears risk from origin port onward) but the Tier 1 has not itself arranged adequate transit insurance for that leg, the Tier 1 is exposed to uninsured risk for the ocean transit portion of the journey.
- A tier that consistently purchases under seller-favorable terms (EXW, where the buyer bears essentially the entire logistics burden and risk) versus buyer-favorable terms (DDP, where the seller bears nearly everything) shifts substantial operational and risk-management workload accordingly — organizations without in-house customs and logistics expertise generally prefer DDP-type terms specifically to outsource that complexity to the supplier, at a correspondingly higher embedded price.
- Export/import compliance obligations (customs declarations, licensing, denied-party screening) attach to whichever party is designated as the "exporter of record" or "importer of record" under the chosen Incoterm and applicable customs regulation — this designation carries legal compliance responsibility distinct from, though related to, the commercial cost/risk allocation the Incoterm itself defines.

### Common Failure Modes

- **Incoterm referenced without the required named place**: contractual ambiguity over precisely where cost/risk transfer occurs, since the term alone is legally incomplete without it.
- **Using an outdated Incoterms edition inconsistently**: referencing "Incoterms 2010" terms (which included now-retired terms like DAT, replaced by DPU in the 2020 edition) in a contract without clarifying which edition governs, creating potential ambiguity if the specific term's definition changed between editions.
- **Assuming seller-arranged insurance under CIF/CIP is adequate without verification**: the seller is only obligated to arrange a defined minimum level of insurance coverage under Incoterms rules, which may be materially less than the buyer's actual risk exposure requires.
- **Comparing supplier quotes across different Incoterms without cost-normalizing**: the sourcing decision failure mode directly connecting back to Total Cost of Ownership analysis — treating a lower EXW quote as cheaper than a higher DDP quote without adding back the freight, insurance, and duty costs the EXW price excludes.

### Related Topics

- Total Cost of Ownership and Landed Cost
- Customs classification (Harmonized System codes) and duty/tariff determination
- Cargo insurance and transit risk management
- Export/import compliance and denied-party screening
- Pricing Mechanisms and Index Linked Pricing (currency and freight cost components)
- Multi-tier logistics visibility and supply chain risk mapping