## Incoterms and Responsibility Transfer


### Overview and Scope

**Incoterms** (International Commercial Terms) are standardized three-letter trade terms published by the International Chamber of Commerce (ICC). They allocate, between buyer and seller in a sales contract, three things: **who performs and pays for specific tasks** (carriage, loading, export and import clearance, insurance), **where the risk of loss or damage transfers**, and **which documents and information each party must provide**. The current edition is **Incoterms 2020**, effective 1 January 2020. The ICC reviews the rules roughly every decade, and a newer edition may exist or be in development [Unverified]. Parties should confirm the current edition before contracting.

In supply chain architecture, Incoterms define the **handover points** between tiers of a network. They determine where the legal boundaries of control fall along a multi-node flow (supplier, consolidation hub, port, line-haul, import hub, distribution center), and therefore who plans transport, who holds inventory risk in transit, and who must insure the goods.

**Key Points**

- Incoterms are **not law** and **not a contract**. They apply only when the parties expressly incorporate them into the sales contract (for example, "FCA Shenzhen, Incoterms 2020").
- They govern **delivery, risk, costs, and documents**. They do **not** govern **transfer of title/ownership**, the **price and payment terms**, **remedies for breach**, **force majeure**, or the **law applicable to the contract**. These must be covered elsewhere in the contract.
- **Risk transfer point** and **cost transfer point** are often different places. This is the most common source of error.
- Rules are divided into **two groups**: any mode of transport (EXW, FCA, CPT, CIP, DAP, DPU, DDP) and sea and inland waterway only (FAS, FOB, CFR, CIF).
- Every rule should be paired with a **named place or port**. A term without a precise location is weak. A more precise location (for example, a terminal or a specific address) reduces disputes.
- Choosing a term is a **network design decision**, not just a legal one, because it assigns control of transport planning, visibility, and insurance.

### Foundational Concepts

| Concept | Concise Definition |
| --- | --- |
| Delivery | The point at which the seller fulfills its obligation to hand goods to the buyer (or the buyer's carrier). Under Incoterms it coincides with risk transfer. |
| Risk transfer | The point from which the buyer bears the risk of loss or damage to the goods. |
| Cost transfer | The point from which the buyer bears specified costs. Under some rules (for example, CPT, CIP, CFR, CIF) this is later than risk transfer. |
| Named place / port | The location that completes the rule, such as "FCA Frankfurt Airport warehouse." |
| Carrier | Any party that undertakes to perform or procure transport by road, rail, air, sea, inland waterway, or a combination. |
| Export clearance | Customs formalities, licenses, and duties required to leave the exporting country. |
| Import clearance | Customs formalities, licenses, duties, and taxes (for example, VAT or GST) required to enter the importing country. |
| Title | Legal ownership of goods. It is governed by the sales contract and applicable law, not by Incoterms. |
| Bill of lading (B/L) | A transport document issued by a carrier that serves as a receipt, evidence of the contract of carriage, and (for negotiable forms) a document of title to the goods in transit. |
| Free on board (conceptual) | Describes the traditional idea of responsibility at the ship's rail. Incoterms 2020 FOB sets the transfer at "on board the vessel," which is the standard to use. |

### The Eleven Incoterms 2020 Rules

#### Group 1: Rules for Any Mode or Modes of Transport

| Rule | Full Name | Risk Transfers | Main Carriage Paid By | Export Clearance | Import Clearance | Insurance Obligation |
| --- | --- | --- | --- | --- | --- | --- |
| EXW | Ex Works | When goods are placed at the buyer's disposal at the seller's premises or other named place, not loaded | Buyer | Buyer | Buyer | None |
| FCA | Free Carrier | When goods are handed to the buyer's carrier (loaded on buyer's vehicle if delivered at seller's premises; unloaded-ready if elsewhere) | Buyer | Seller | Buyer | None |
| CPT | Carriage Paid To | When goods are handed to the first carrier | Seller (to named destination) | Seller | Buyer | None |
| CIP | Carriage and Insurance Paid To | When goods are handed to the first carrier | Seller (to named destination) | Seller | Buyer | Seller, **Institute Cargo Clauses (A)** minimum |
| DAP | Delivered at Place | When goods are placed at buyer's disposal on the arriving means of transport, ready for unloading, at named destination | Seller | Seller | Buyer | None |
| DPU | Delivered at Place Unloaded | When goods are unloaded and placed at buyer's disposal at named destination | Seller | Seller | Buyer | None |
| DDP | Delivered Duty Paid | When goods are placed at buyer's disposal on arriving means of transport, ready for unloading, cleared for import | Seller | Seller | Seller | None |

#### Group 2: Rules for Sea and Inland Waterway Transport Only

| Rule | Full Name | Risk Transfers | Main Carriage Paid By | Export Clearance | Import Clearance | Insurance Obligation |
| --- | --- | --- | --- | --- | --- | --- |
| FAS | Free Alongside Ship | When goods are placed alongside the vessel (for example, on a quay or barge) at named port of shipment | Buyer | Seller | Buyer | None |
| FOB | Free on Board | When goods are on board the vessel at named port of shipment | Buyer | Seller | Buyer | None |
| CFR | Cost and Freight | When goods are on board the vessel at port of shipment | Seller (to named port of destination) | Seller | Buyer | None |
| CIF | Cost, Insurance and Freight | When goods are on board the vessel at port of shipment | Seller (to named port of destination) | Seller | Buyer | Seller, **Institute Cargo Clauses (C)** minimum |

**Notes on the table:**

- DPU replaced DAT (Delivered at Terminal) in 2020. The named place can be any place, not only a terminal, but the seller must be able to unload there. DPU is the **only** rule that requires the seller to unload at destination.
- Under **CIP**, the 2020 revision raised minimum cover to Institute Cargo Clauses (A) (all risks, subject to exclusions). Under **CIF**, the minimum remains ICC (C) (the most limited named-perils cover). The parties may agree otherwise.
- Even where no party must insure, either party may buy insurance for its own interest. Insurance obligations under Incoterms are about the seller's duty to buyer, not about protecting each party's own exposure.

#### Group Overview by Prefix Letter

| Letter | Meaning | Rules | Logic |
| --- | --- | --- | --- |
| E | Departure | EXW | Seller makes goods available at its premises |
| F | Main carriage unpaid | FCA, FAS, FOB | Seller delivers to a carrier nominated by buyer |
| C | Main carriage paid | CPT, CIP, CFR, CIF | Seller contracts and pays for main carriage, but risk passes early |
| D | Arrival | DAP, DPU, DDP | Seller bears all costs and risks to destination |

### Responsibility Transfer Architecture

#### Risk Versus Cost Transfer

For the **C-rules**, risk and cost transfer at different points. The seller pays freight to the named destination, but risk passes to the buyer at loading or first handover to a carrier. This means the buyer bears transit risk while the seller bears transit cost.

**Example**

A buyer in Rotterdam purchases machinery from a seller in Shanghai under **CIF Rotterdam, Incoterms 2020**.

- The seller books ocean freight to Rotterdam and arranges minimum insurance for the buyer's benefit.
- Risk passes to the buyer when the container is **on board the vessel at Shanghai**.
- If the vessel is damaged mid-ocean, the **buyer** bears the loss risk (with a claim under the seller-arranged policy, which names the buyer as beneficiary), even though the **seller** booked and paid for the voyage.
- The seller's price includes freight and insurance, so the buyer's landed cost depends on the seller's carrier choice.

#### Responsibility Transfer Along a Flow

The SVG below shows the point of risk transfer along an end-to-end flow for each rule family.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 520" width="960" height="520" role="img" aria-labelledby="incoterm_title">
<title id="incoterm_title">Incoterms 2020 Risk Transfer Points (svg_diagram)</title>
<rect width="960" height="520" fill="#ffffff" />
<text x="480" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#222222">Incoterms 2020 Risk Transfer Points (svg_diagram)</text>
<rect x="30" y="50" width="130" height="50" rx="6" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="95" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Seller</text>
<text x="95" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Premises</text>
<rect x="200" y="50" width="130" height="50" rx="6" fill="#fff4e0" stroke="#c98a1b" />
<text x="265" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Export Terminal</text>
<text x="265" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Origin port or hub</text>
<rect x="370" y="50" width="130" height="50" rx="6" fill="#f3e8fd" stroke="#7b4fa3" />
<text x="435" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Main Carriage</text>
<text x="435" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Ocean, air, rail</text>
<rect x="540" y="50" width="130" height="50" rx="6" fill="#fff4e0" stroke="#c98a1b" />
<text x="605" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Import Terminal</text>
<text x="605" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Destination port or hub</text>
<rect x="710" y="50" width="130" height="50" rx="6" fill="#e6f4ea" stroke="#3c8d5a" />
<text x="775" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Buyer</text>
<text x="775" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Final destination</text>
<line x1="160" y1="75" x2="200" y2="75" stroke="#555555" stroke-width="1.5" marker-end="url(#inc_arrow)" />
<line x1="330" y1="75" x2="370" y2="75" stroke="#555555" stroke-width="1.5" marker-end="url(#inc_arrow)" />
<line x1="500" y1="75" x2="540" y2="75" stroke="#555555" stroke-width="1.5" marker-end="url(#inc_arrow)" />
<line x1="670" y1="75" x2="710" y2="75" stroke="#555555" stroke-width="1.5" marker-end="url(#inc_arrow)" />
<text x="20" y="145" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#555555">Seller bears risk (solid)</text>
<text x="20" y="165" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#555555">Buyer bears risk (hatched)</text>
<text x="20" y="210" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">EXW</text>
<rect x="180" y="198" width="30" height="16" fill="#9ec5fe" />
<rect x="210" y="198" width="630" height="16" fill="#f5b7b1" />
<text x="20" y="250" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">FCA</text>
<rect x="180" y="238" width="85" height="16" fill="#9ec5fe" />
<rect x="265" y="238" width="575" height="16" fill="#f5b7b1" />
<text x="20" y="290" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">FOB / CFR / CIF / CPT / CIP</text>
<rect x="180" y="278" width="255" height="16" fill="#9ec5fe" />
<rect x="435" y="278" width="405" height="16" fill="#f5b7b1" />
<text x="20" y="330" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">DAP</text>
<rect x="180" y="318" width="530" height="16" fill="#9ec5fe" />
<rect x="710" y="318" width="130" height="16" fill="#f5b7b1" />
<text x="20" y="370" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">DPU</text>
<rect x="180" y="358" width="560" height="16" fill="#9ec5fe" />
<rect x="740" y="358" width="100" height="16" fill="#f5b7b1" />
<text x="20" y="410" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">DDP</text>
<rect x="180" y="398" width="560" height="16" fill="#9ec5fe" />
<rect x="740" y="398" width="100" height="16" fill="#f5b7b1" />
<rect x="180" y="450" width="18" height="12" fill="#9ec5fe" />
<text x="206" y="460" font-family="Arial, sans-serif" font-size="11" fill="#333333">Seller bears risk</text>
<rect x="340" y="450" width="18" height="12" fill="#f5b7b1" />
<text x="366" y="460" font-family="Arial, sans-serif" font-size="11" fill="#333333">Buyer bears risk</text>
<text x="480" y="495" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#666666">Bars are schematic. Exact transfer points depend on the named place and the mode of transport.</text>
</svg>

The same relationship expressed as a decision flow for selecting a rule:

```mermaid
flowchart TD
    A["Start: choose a rule for a shipment"] --> B{"Is transport sea or inland waterway only?"}
    B -- Yes --> C{"Containerized cargo?"}
    B -- No --> D{"Who should control main carriage?"}
    C -- Yes --> D
    C -- No --> E{"Seller or buyer controls main carriage?"}
    E -- Buyer --> F["FOB or FAS"]
    E -- Seller --> G["CFR or CIF"]
    D -- Buyer --> H{"Can buyer handle export clearance?"}
    D -- Seller to port or place --> I["CPT or CIP"]
    D -- Seller to buyer premises --> J{"Who handles import clearance?"}
    H -- Yes --> K["EXW"]
    H -- No --> L["FCA"]
    J -- Buyer --> M{"Seller unloads?"}
    J -- Seller --> N["DDP"]
    M -- Yes --> O["DPU"]
    M -- No --> P["DAP"]
```

### Detailed Rule Behavior

#### EXW (Ex Works)

The seller's only obligation is to place goods at the buyer's disposal at the named place (usually the seller's factory or warehouse). The seller is **not** required to load the goods onto the buyer's vehicle, **and not** required to clear the goods for export. The buyer bears all costs and risks from that point, including loading.

- **Best fit:** Buyers with strong logistics capability in the origin country who want full control.
- **Risks:** The buyer, as exporter-of-record in practice, may be unable to obtain export clearance in the seller's country because export declarations typically require a local party. If the buyer cannot clear exports, FCA is usually preferable.

#### FCA (Free Carrier)

The seller delivers goods, **cleared for export**, to the buyer's nominated carrier at a named place. If the named place is the **seller's premises**, delivery is complete when goods are **loaded onto the buyer's collecting vehicle**. If the named place is elsewhere, delivery is complete when goods arrive **on the seller's vehicle, ready for unloading**, at that place.

- **Special 2020 provision:** The buyer may instruct its carrier to issue an **on-board bill of lading** to the seller after loading, which lets the seller use a documentary letter of credit that requires an on-board B/L. This is useful because FCA delivery occurs before the goods are physically loaded onto the vessel.
- **Best fit:** The most flexible rule for containerized and multimodal shipments, particularly where the buyer wants to control the main carriage.

#### CPT and CIP

The seller contracts for carriage to the named destination and pays for it. **Risk passes on handover to the first carrier**, not at destination. Under CIP the seller also insures for the buyer's benefit.

- **Multiple carriers:** If successive carriers are used, risk passes at the handover to the **first** carrier. The parties may specify a different point in the contract.
- **Cost notes:** Under CPT and CIP, the seller bears carriage costs to the named destination, and the buyer bears unloading and import costs unless the contract of carriage allocates the unloading cost to the seller.

#### DAP, DPU, and DDP

The seller bears all costs and risks to the named destination. The distinction lies in unloading and import clearance.

| Rule | Unloading at Destination | Import Duties, Taxes, Clearance |
| --- | --- | --- |
| DAP | Buyer unloads | Buyer |
| DPU | **Seller unloads** | Buyer |
| DDP | Buyer unloads | **Seller** |

- **DDP caution:** The seller must clear goods for import and pay duties and taxes. In many jurisdictions, this requires the seller to be registered locally or to appoint a local import broker. Recoverability of import VAT or GST by a foreign seller varies by country, and the seller may incur unrecoverable tax cost. Parties often choose **DAP** to avoid this, with the buyer clearing imports.
- **DPU caution:** The seller must be able to arrange unloading and bears risk until unloading is complete. If the seller lacks unloading capability at the destination, DAP is generally preferred.

#### FAS, FOB, CFR, CIF

These four sea-and-inland-waterway rules assume goods are loaded as **bulk or break-bulk** cargo, where the "ship's side" or "on board" moment is meaningful.

- **Containerized cargo:** The ICC guidance is that for containers, delivery occurs at a terminal before goods are physically on board. The seller hands goods to the carrier at the container terminal (or in a container freight station) long before loading. Using FOB, CFR, or CIF for containers means the seller bears risk after the goods leave its custody until they are on board, even though the seller has no control, since the carrier or terminal operates the container. **FCA, CPT, or CIP are generally recommended for containerized cargo.**
- **FOB vs FAS:** Under FAS, risk passes when goods are placed alongside the vessel. Under FOB, risk passes when goods are on board. Loading cost sits with the seller under FOB and with the buyer under FAS.

### Costs, Documents, and Obligations

#### Cost Allocation Matrix

| Cost Item | EXW | FCA | CPT | CIP | DAP | DPU | DDP | FAS | FOB | CFR | CIF |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Packaging for transport | S | S | S | S | S | S | S | S | S | S | S |
| Loading at origin | B | S* | S | S | S | S | S | S | S | S | S |
| Origin terminal charges | B | B | S | S | S | S | S | B/S** | S | S | S |
| Export clearance | B | S | S | S | S | S | S | S | S | S | S |
| Main carriage | B | B | S | S | S | S | S | B | B | S | S |
| Insurance (obligation) | None | None | None | S | None | None | None | None | None | None | S |
| Destination terminal charges | B | B | B*** | B*** | S | S | S | B | B | B*** | B*** |
| Unloading at destination | B | B | B*** | B*** | B | S | B | B | B | B*** | B*** |
| Import clearance and duties | B | B | B | B | B | B | S | B | B | B | B |

S = Seller, B = Buyer. *Only if delivered at seller's premises. **Under FAS, the allocation of origin terminal charges depends on contract wording and local practice. ***Unless the contract of carriage entitles the seller to recover these from the buyer, in which case the seller pays at origin and recovers from the buyer. Confirm cost allocation in the contract of carriage and the sales contract, since carrier terms and local practice vary.

#### Documents and Information

| Document | Typical Responsible Party | Notes |
| --- | --- | --- |
| Commercial invoice | Seller | Basis for customs valuation and payment |
| Packing list | Seller | Supports carrier and customs |
| Transport document (B/L, air waybill, CMR, rail consignment note) | Carrier, issued to the contracting party | Seller under C and D rules, buyer under E and F rules |
| Export declaration | Seller (all rules except EXW) | Under EXW, buyer must arrange if allowed |
| Import declaration | Buyer (all rules except DDP) | Under DDP, seller |
| Certificate of origin | Seller, when required | Supports preferential duty treatment |
| Insurance policy or certificate | Seller under CIP and CIF | Buyer may need it to claim |
| Proof of delivery | Seller under D rules | Triggers payment and risk transfer in practice |

Under all rules, the **seller** must provide the goods and commercial invoice in conformity with the contract, and the **buyer** must pay the price. Each party must give the other the **notices** required for the other to perform (for example, notification that goods have been delivered, or that a vessel has been nominated).

### Insurance Under Incoterms

| Rule | Who Must Insure | Minimum Cover | Beneficiary |
| --- | --- | --- | --- |
| CIP | Seller | Institute Cargo Clauses (A) | Buyer, with at least the contract price plus 10% |
| CIF | Seller | Institute Cargo Clauses (C) | Buyer, with at least the contract price plus 10% |
| All others | No obligation | N/A | Each party insures its own interest |

- The insured amount is at least **110% of the contract price**, in the currency of the contract.
- ICC (A) is the broadest standard cover (all risks, subject to exclusions). ICC (C) covers only major named perils such as fire, sinking, and collision.
- Insurance coverage typically runs from the point of delivery to the named destination. Duration and extent should be confirmed in the policy.
- A seller's obligation under CIP or CIF is to provide a policy to the buyer, not to guarantee a claim outcome.

### Selection Guidance and Network Design Impact

#### Selection Considerations

| Factor | Implication |
| --- | --- |
| Transport mode | Use sea-only rules (FOB, CFR, CIF, FAS) only for non-containerized sea or inland waterway cargo. Use any-mode rules for containers, air, road, rail, and multimodal. |
| Control of main carriage | Buyer controlling freight (F-rules) gains cost leverage, visibility, and carrier choice. Seller controlling freight (C- and D-rules) simplifies the buyer's job but reduces buyer's visibility. |
| Clearance capability | If a party cannot legally clear the goods, choose terms that put clearance with a capable party. Avoid EXW where the buyer cannot clear exports, and avoid DDP where the seller cannot clear imports. |
| Insurance capability | C-rules with insurance (CIP, CIF) are common when the buyer wants the seller to arrange coverage. Under other rules, the party bearing risk should insure. |
| Payment instrument | Documentary letters of credit often require specific transport documents. FCA with on-board B/L option, CIP, and CIF fit these workflows. |
| Value and criticality | High-value or sensitive goods favor tight control of transit by the party with the best capability and accountability. |
| Tax and duty regime | DDP exposes the seller to import tax issues. DAP shifts them to the buyer. |
| Relationship and power | Large buyers often mandate F-rules to control freight. Small sellers may lack capability for D-rules. |

#### Impact on Network Architecture

- **Control of lanes:** F-rules give the buyer ownership of main carriage lanes, enabling network-level consolidation, multi-supplier cargo pooling, and carrier contract leverage.
- **Visibility:** Control over the contract of carriage is correlated with access to tracking data and event milestones.
- **Inventory ownership and in-transit risk:** Risk transfer point determines whose books carry in-transit inventory risk. Title transfer is a separate contractual issue and may differ from risk transfer.
- **Consolidation hubs and cross-docks:** Origin consolidation under FCA or EXW lets buyers merge multi-supplier shipments. Under C- and D-rules, each supplier ships separately, limiting consolidation.
- **Landed cost modeling:** Rule selection changes what the quoted price includes. Comparing quotes across rules requires normalizing to a common landed cost.
- **Lead-time planning:** Under C-rules, the seller's obligation is to ship by a date, not to arrive by a date. Stated delivery dates should be framed accordingly.

**Example**

A manufacturer sources a component from Vietnam and ships to a distribution center in Germany. Three quotes:

| Quote | Rule | Price per Unit | Included |
| --- | --- | --- | --- |
| Supplier A | FCA Ho Chi Minh City | $10.00 | Goods, export clearance, delivered to buyer's carrier |
| Supplier B | CIP Hamburg | $10.80 | Goods, export clearance, main carriage, ICC (A) insurance to Hamburg |
| Supplier C | DAP Frankfurt DC | $11.40 | Goods, export clearance, main carriage, delivery to DC (unloading and import clearance by buyer) |

To compare, the buyer adds the elements not included in each quote, so that all three are valued at the same delivery point and responsibility scope.

```python
quotes = {
    "A_FCA": {"price": 10.00, "main_carriage": 0.55, "insurance": 0.06,
              "import_clearance": 0.20, "inland_to_dc": 0.25},
    "B_CIP": {"price": 10.80, "main_carriage": 0.00, "insurance": 0.00,
              "import_clearance": 0.20, "inland_to_dc": 0.25},
    "C_DAP": {"price": 11.40, "main_carriage": 0.00, "insurance": 0.00,
              "import_clearance": 0.20, "inland_to_dc": 0.00},
}

for name, q in quotes.items():
    landed = sum(q.values())
    print(f"{name}: landed cost per unit = ${landed:.2f}")
```

**Output**

```plaintext
A_FCA: landed cost per unit = $11.06
B_CIP: landed cost per unit = $11.25
C_DAP: landed cost per unit = $11.60
```

The cost figures are illustrative. In practice, buyer-controlled freight (FCA) may be cheaper when the buyer holds volume-discounted carrier contracts, but the buyer also accepts more coordination burden and risk during main carriage. Results vary by lane, volume, and market conditions.

### Incoterms in Contracts and Operations

#### Drafting Best Practice

1. **Use the correct format:** Rule, named place, and edition. Example: `FCA Singapore Changi Airport Cargo Terminal, Incoterms 2020`.
2. **Be precise about the place:** For example, specify a terminal, quay, container yard, or exact address. Where several points exist at a named place, specify the one intended, otherwise the seller may choose the point that best suits it.
3. **Define the ports:** For CFR, CIF, CPT, and CIP, name the destination. Also name the port of shipment where it matters for risk.
4. **Match rule to mode:** Do not use FOB, CFR, CIF, or FAS for containers or non-sea transport.
5. **Handle title separately:** State when title passes (for example, on payment, on delivery, or on delivery of the transport document).
6. **Allocate omitted items:** Add clauses for matters Incoterms do not cover, such as demurrage and detention, packaging specs, inspection rights, and liability caps.
7. **Do not modify rules casually:** Variants such as "FOB Stowed and Trimmed" or "FOB Free Out" create ambiguity unless carefully defined. The ICC advises that parties wishing to depart from a rule should state the intended change explicitly.
8. **State the edition:** Incoterms 2010 and earlier rules may still be used. Without an edition, ambiguity can arise.

#### Operational Handover Controls

- **Pre-shipment notice and nomination:** Under F-rules, the buyer must nominate its carrier and notify the seller. Late nomination can delay delivery and shift risk or cost to the buyer.
- **Evidence of delivery:** Retain signed handover documents, gate-in records, tally sheets, and photos to prove the moment risk transferred.
- **Inspection and loading condition:** Document the condition of goods at handover, since the buyer bears risk from that point.
- **Demurrage and detention:** These charges arise from container or vessel delay. They are not allocated by Incoterms and should be allocated in the sales contract or contract of carriage.
- **Customs data alignment:** Declared Incoterm on customs filings should match the commercial agreement. Some customs authorities use it to determine the valuation basis (for example, whether freight and insurance are added to the customs value).

#### Customs Valuation Interaction

| Valuation Basis | Typical Use | Effect of Incoterm |
| --- | --- | --- |
| FOB value | Used by some countries as the customs value base | Under C-rules, freight and insurance must be removed from the price to arrive at this base |
| CIF value | Used by many importing countries, including those following the WTO transaction value method with freight and insurance added | Under F-rules and E-rules, freight and insurance must be added to the price |

Which basis applies depends on the importing country's law. Always confirm with a licensed customs broker.

### Special Situations

#### Multimodal and Intermodal Transport

For containers moving by truck, rail, and vessel, use **FCA, CPT, CIP, DAP, DPU, or DDP**. Risk passes at the first carrier handover (C-rules and FCA), or at destination (D-rules), regardless of how many legs follow. Specify who bears risk at transshipment points in the contract of carriage if they matter.

#### Air Freight

Sea-only rules do not fit air freight. **FCA** at an airport cargo terminal and **CPT** or **CIP** to an airport are common. Specify the airport or cargo handling agent. The air waybill is not a document of title and is non-negotiable.

#### Domestic Trade

Incoterms 2020 explicitly contemplate use in domestic as well as international sales. In domestic use, export and import clearance obligations typically do not apply, but delivery, risk, and cost allocation do.

#### Sanctions, Export Controls, and Security

The seller or buyer, depending on the rule, must handle export or import licenses. Under any rule, sanctions screening, export-control classification, and customs security filings (for example, advance cargo information) are the responsibility of the party handling the relevant clearance. Incoterms 2020 added explicit security-related obligations: each party must comply with transport-related security requirements and provide information needed for them.

#### Incoterms 2020 Changes Relative to 2010

| Change | Detail |
| --- | --- |
| DAT replaced by DPU | Delivery can occur at any named place, with the seller unloading |
| CIP minimum insurance raised | From ICC (C) to ICC (A) |
| CIF minimum insurance unchanged | Remains ICC (C) |
| FCA on-board B/L mechanism | Buyer can instruct carrier to issue an on-board B/L to the seller |
| Buyer's or seller's own transport | FCA, DAP, DPU, and DDP allow delivery using the party's own means of transport rather than a third-party carrier |
| Cost allocation reorganized | Each rule's cost clauses collected in clause A9/B9 for clearer reading |
| Security obligations | Explicit allocation of security-related requirements |
| Guidance notes | Replaced "introductory notes" and expanded |

### Common Pitfalls

- Using **FOB, CFR, or CIF** for containerized cargo, leaving the seller bearing risk during a period it cannot control.
- Choosing **EXW** when the buyer cannot clear export in the seller's country.
- Assuming **DDP** is "simple" without verifying that the seller can legally clear import and recover or absorb the tax.
- Confusing **risk transfer with title transfer**. Incoterms address risk, and title is a separate matter under the contract and applicable law.
- Assuming **C-rules** put transit risk on the seller because the seller pays freight. Risk passes at shipment or first carrier handover.
- Naming a country or a vague region instead of a **specific place or port**.
- Omitting the **edition**, creating ambiguity between 2010 and 2020 meanings.
- Ignoring **insurance gaps**. CIF's ICC (C) cover is minimal. High-value cargo may need broader cover regardless of the rule.
- Forgetting that **demurrage, detention, and storage** are not allocated by Incoterms.
- Using Incoterms as shorthand for **payment terms** or **dispute resolution**, which they do not govern.
- Mismatching the **declared customs Incoterm** with the commercial agreement.
- Treating the rules as **mandatory law**, when local mandatory law, trade usage, or contract wording may take priority over them [behavior varies by jurisdiction].

**Conclusion**

Incoterms 2020 provide a compact vocabulary for allocating delivery, risk, cost, and documentation duties between a buyer and a seller across eleven rules in four letter-groups (E, F, C, D). The critical design insight is that **risk transfer and cost transfer can occur at different points**, and that **the chosen rule decides who controls main carriage, who holds visibility, and who bears exposure at each node of the network**. Effective use requires matching the rule to the mode of transport, naming a precise place, stating the edition, aligning insurance and customs data, and covering topics (title, payment, demurrage, remedies) that Incoterms leave to the sales contract. The rules are not a substitute for a well-drafted contract and do not override mandatory law.

**Related Topics**

- Contract of carriage and transport documents (bill of lading, air waybill, CMR, multimodal transport documents)
- Cargo insurance and Institute Cargo Clauses
- Letters of credit and documentary collections (UCP 600)
- Customs valuation and tariff classification
- Free trade zones, bonded warehouses, and duty deferral
- Freight forwarder and NVOCC roles
- Landed cost modeling and total cost of ownership
- Demurrage, detention, and container equipment management
- Export controls, sanctions compliance, and trade security programs
- Supply chain visibility and control towers
- Carrier selection, rate contracting, and freight procurement
- Transfer of title and retention-of-title clauses