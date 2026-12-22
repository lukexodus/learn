## Transfer Pricing, Principal Structures and Tax Efficient Design


### Overview and Scope

Modern supply chains have two layers: a physical layer of materials, factories, warehouses and carriers, and a legal-financial layer of contracting entities, title holders, payers, risk bearers and IP owners. Transfer pricing, principal structures and tax-efficient design govern how these layers are aligned so that group profit is allocated among jurisdictions in line with where value is created, and so that the resulting tax cost, cash flow, customs duty and compliance burden are predictable and defensible.

The material below covers:

- **Transfer pricing (TP):** the pricing of controlled (intra-group) transactions such as goods, services, intangibles and financing, under the arm's length principle.
- **Principal structures:** operating models in which one entity (the principal or entrepreneur) holds title, controls risk and earns the residual profit, while routine entities (contract manufacturers, limited-risk distributors, service centres) earn benchmarked routine returns.
- **Tax-efficient design:** deliberately choosing entity roles, locations, contractual terms and flows so that the group's tax position follows commercial substance and stays resilient to audit, anti-avoidance rules and the global minimum tax.

**Key Points**

- Profit follows functions, assets and risks that are controlled, not paper contracts or invoice routing.
- A principal earns a residual return only if it has people who actually control the economically significant risks, plus the financial capacity to bear them.
- Routine entities are priced with one-sided methods (TNMM, cost plus, resale price) and should earn stable returns.
- Customs, VAT, permanent establishment (PE), withholding tax and the global minimum tax all interact with the TP outcome and must be modelled together.
- Since 2024–2026, the rate arbitrage that once justified low-tax principal hubs has narrowed considerably, so design now has to be driven by operating logic and substance.

### Foundations of Transfer Pricing

#### The Arm's Length Principle

Article 9 of the OECD Model Tax Convention allows a tax authority to adjust profits where conditions between associated enterprises differ from those that independent enterprises would have agreed. The OECD Transfer Pricing Guidelines for Multinational Enterprises and Tax Administrations (the "OECD TPG") and national rules such as U.S. IRC §482 and Treas. Reg. §1.482 implement this principle. It is the **separate entity approach**: each legal entity is tested as though it were independent.

#### Accurate Delineation of the Controlled Transaction

Before any price is tested, the transaction must be accurately delineated. The OECD TPG identify five economically relevant characteristics:

1. Contractual terms of the transaction.
2. Functions performed, taking into account assets used and risks assumed.
3. Characteristics of the property transferred or services provided.
4. Economic circumstances of the parties and the market.
5. Business strategies pursued.

Where written contracts and actual conduct diverge, tax authorities generally let conduct prevail. A principal contract that allocates risk to an entity with no capability to control it will usually not be respected.

#### The Six-Step Risk Analysis Framework

The OECD TPG prescribe a structured analysis for allocating risk:

1. Identify economically significant risks with specificity.
2. Determine how those risks are contractually assumed.
3. Analyse functions related to risk: who performs **control functions** (decisions to take on, lay off or decline a risk, and decisions on how to respond to it) and **risk mitigation functions**, and who has **financial capacity** (access to funding to bear the consequences).
4. Check whether the contractual assumption is consistent with conduct.
5. Allocate risk to the party that both controls it and has financial capacity.
6. Price the transaction, including compensation for risk mitigation functions performed by others.

#### Supply Chain Risk Allocation Matrix

| Risk | Principal | Contract Manufacturer (CM) | Limited-Risk Distributor (LRD) |
| --- | --- | --- | --- |
| Demand and market risk | Bears | None (cost-plus return) | Limited, within target margin range |
| Inventory obsolescence | Bears (holds title) | Only for own negligence | None, or limited under consignment |
| Credit and bad debt | Bears, or LRD bears a limited amount with credit insurance | None | Limited, with year-end adjustment |
| Foreign exchange | Bears (routine entities invoice in functional currency) | None | None |
| Capacity under-utilisation | Compensates idle capacity | Bears own capacity decisions (varies by contract) | Not applicable |
| Product quality and warranty | Bears at group level | Bears workmanship defects per contract | Local warranty handling, reimbursed |
| Tariff and duty cost | Allocated by contract, importer of record and control | Usually none | Usually protected through margin adjustment |

### Transfer Pricing Methods and Benchmarking

#### Method Summary

| Method | Core logic | Typical supply chain use |
| --- | --- | --- |
| Comparable Uncontrolled Price (CUP) | Compare price with independent transactions | Commodities, standard components, royalty rates with strong comparables |
| Resale Price Method (RPM) | Resale price less an arm's length gross margin | Distributors that add little value |
| Cost Plus Method | Cost base plus arm's length markup | Contract manufacturing, services, procurement support |
| Transactional Net Margin Method (TNMM) | Compare net profit indicator of the tested party with comparables | Most common for LRDs, CMs and service centres |
| Transactional Profit Split | Split combined profit based on relative contributions | Highly integrated operations with unique, valuable contributions by both sides |
| Valuation techniques (DCF) | Present value of expected cash flows | Intangibles, business restructurings, hard-to-value assets |

The OECD TPG apply a "most appropriate method" standard. The U.S. regulations apply a "best method rule," and the U.S. Comparable Profits Method is the functional analogue of TNMM.

#### Core Formulas

$$TP_{\text{resale}} = P_{\text{resale}} \times (1 - GM_{\text{arm's length}})$$



$$TP_{\text{cost plus}} = C \times (1 + m)$$



$$\text{Operating margin} = \frac{EBIT}{\text{Sales}} \qquad \text{Net cost plus} = \frac{EBIT}{\text{Total costs}} \qquad \text{Berry ratio} = \frac{\text{Gross profit}}{\text{Operating expenses}}$$

#### Profit Level Indicator (PLI) Selection

- **LRD / buy-sell distributor:** operating margin on sales.
- **Contract or toll manufacturer:** net cost plus, usually on conversion cost excluding pass-through materials the principal supplies.
- **Procurement or service entity:** markup on total costs, or a commission on managed spend.
- **Distributor with high value-added services:** Berry ratio, where the value of the distributor's own resale price is not the driver of its profit.

#### Interquartile Range and Adjustments

Benchmarking yields a set of comparable results. Many regimes use the **interquartile range (IQR)**, the 25th to 75th percentile. If the tested result is outside the range, the adjustment typically moves it to the **median**. Comparability adjustments for differences in working capital are common:

$$OM^{\text{adj}}_{c} = OM_{c} + r \times \left(\frac{WC_{t}}{S_{t}} - \frac{WC_{c}}{S_{c}}\right)$$

where $WC$ is net working capital, $S$ is sales, subscript $t$ is the tested party, $c$ is a comparable, and $r$ is an appropriate interest rate.

#### Commodities and Pricing Dates

For commodity transactions, the OECD TPG support using quoted prices as a CUP, with the pricing date set by contract or, if absent or inconsistent with conduct, by the deemed date of shipment or another date reflecting actual conduct. Intercompany agreements should therefore fix pricing dates explicitly.

### Principal Structures

#### Concept

In a principal structure, a **principal company** (also called the entrepreneur or "strategic hub"):

- Holds legal title to goods during the relevant part of the chain.
- Performs, through its own personnel, the strategic functions: demand and supply planning, sourcing strategy, network design, inventory policy, pricing policy and risk management.
- Has the financial capacity to bear supply chain risks.
- Earns the **residual profit**: group profit left after routine entities have received their benchmarked returns.

$$\pi_{P} = \pi_{\text{group}} - \sum_{i \in R} \pi_i$$

where $\pi_P$ is the principal's profit and $R$ is the set of routine entities. The principal's profit is volatile and can be negative in downturns. This is what makes the structure arm's length: the entity earning the upside also bears the downside.

#### Entity Archetypes

| Entity | Title to goods | Typical functions | Return type (illustrative; always benchmark) |
| --- | --- | --- | --- |
| Principal | Yes | Strategic sourcing, planning, risk control, pricing policy | Residual profit |
| Contract manufacturer | No (principal owns materials and output) | Production to principal's specification | Cost plus on conversion costs |
| Toll manufacturer | No | Processing principal-owned materials | Cost plus on processing costs |
| Limited-risk distributor (buy-sell) | Yes, momentarily | Local sales execution, customer service | Target operating margin on sales |
| Commissionaire | No | Sells in own name, on behalf of principal | Commission, with PE risk |
| Sales agent | No | Negotiates in principal's name | Commission or cost plus |
| Procurement service entity | No | Sourcing support, supplier management | Cost plus on service costs |
| Procurement buy-sell hub | Yes | Negotiates and buys from Tier-1 and Tier-2 suppliers | Margin that reflects functions and risks |
| Shared service centre | No | Finance, IT, logistics administration | Cost plus |
| IP holding company | N/A | Legal ownership and DEMPE control of IP | Royalty, if functions justify it |
| Treasury centre | N/A | Cash pooling, funding, hedging | Interest margin, fee |

#### The Four Flows

A principal structure separates four flows that were previously identical:

1. **Physical flow:** goods move directly from supplier to manufacturer to distribution to customer.
2. **Legal flow:** title and contractual relationships pass through the principal.
3. **Financial flow:** invoices and payments follow the legal flow, not the physical flow.
4. **Control flow:** strategic decisions are made by the principal's personnel.

The design is credible only if the control flow is real. A principal that merely re-invoices is exposed to recharacterisation.

```mermaid
flowchart LR
    T2["Tier-2 Suppliers"] -->|"components"| T1["Tier-1 Suppliers"]
    T1 -->|"materials; invoice to Principal"| PRN["Principal Company"]
    PRN -->|"consigned materials; CM fee"| CM["Contract Manufacturer"]
    CM -->|"finished goods"| DC["Regional DC"]
    DC -->|"goods"| LRD["Limited-Risk Distributor"]
    PRN -->|"sale invoice"| LRD
    LRD -->|"goods and local invoice"| CUST["Third-Party Customers"]
    IP["IP Holding Company"] -.->|"licence and royalty"| PRN
    TRS["Treasury Centre"] -.->|"funding, hedging"| PRN
    SSC["Shared Service Centre"] -.->|"cost-plus services"| PRN
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="100%" role="img" aria-label="Principal structure flows (svg_diagram)">
<title>Principal Structure: Physical, Legal and Financial Flows (svg_diagram)</title>
<rect x="0" y="0" width="760" height="450" fill="#ffffff" stroke="#cbd5e1" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Principal Structure: Physical, Legal and Financial Flows (svg_diagram)</text>
<rect x="200" y="60" width="360" height="90" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="380" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Principal Company</text>
<text x="380" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Title to goods · Strategic sourcing and planning</text>
<text x="380" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Control of risk · Residual profit</text>
<rect x="10" y="70" width="150" height="70" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="1.5" />
<text x="85" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">Group Treasury</text>
<text x="85" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Funding, FX, cash pool</text>
<rect x="600" y="70" width="150" height="70" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="1.5" />
<text x="675" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">IP Holding Company</text>
<text x="675" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Licenses IP to Principal</text>
<line x1="160" y1="105" x2="200" y2="105" stroke="#1d4ed8" stroke-width="2" stroke-dasharray="6 4" marker-start="url(#arrb)" marker-end="url(#arrb)" />
<line x1="600" y1="105" x2="560" y2="105" stroke="#1d4ed8" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrb)" />
<rect x="10" y="290" width="100" height="80" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="60" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Tier-2</text>
<text x="60" y="341" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Suppliers</text>
<rect x="134" y="290" width="100" height="80" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="184" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Tier-1</text>
<text x="184" y="341" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Suppliers</text>
<rect x="258" y="290" width="100" height="80" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="308" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Contract</text>
<text x="308" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Manufacturer</text>
<text x="308" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">(cost plus)</text>
<rect x="382" y="290" width="100" height="80" rx="8" fill="#f1f5f9" stroke="#475569" stroke-width="1.5" />
<text x="432" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">3PL and</text>
<text x="432" y="341" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Regional DC</text>
<rect x="506" y="290" width="100" height="80" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="556" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Limited-Risk</text>
<text x="556" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Distributor</text>
<text x="556" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">(target margin)</text>
<rect x="630" y="290" width="100" height="80" rx="8" fill="#fce7f3" stroke="#be185d" stroke-width="1.5" />
<text x="680" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Third-Party</text>
<text x="680" y="341" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Customers</text>
<line x1="110" y1="330" x2="134" y2="330" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="234" y1="330" x2="258" y2="330" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="358" y1="330" x2="382" y2="330" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="482" y1="330" x2="506" y2="330" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="606" y1="330" x2="630" y2="330" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="184" y1="290" x2="250" y2="150" stroke="#1d4ed8" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrb)" />
<line x1="308" y1="290" x2="320" y2="150" stroke="#1d4ed8" stroke-width="2" stroke-dasharray="6 4" marker-start="url(#arrb)" marker-end="url(#arrb)" />
<line x1="470" y1="150" x2="556" y2="290" stroke="#1d4ed8" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrb)" />
<circle cx="217" cy="220" r="10" fill="#ffffff" stroke="#1d4ed8" />
<text x="217" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#0f172a">1</text>
<circle cx="314" cy="220" r="10" fill="#ffffff" stroke="#1d4ed8" />
<text x="314" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#0f172a">2</text>
<circle cx="513" cy="220" r="10" fill="#ffffff" stroke="#1d4ed8" />
<text x="513" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#0f172a">3</text>
<circle cx="580" cy="105" r="10" fill="#ffffff" stroke="#1d4ed8" />
<text x="580" y="109" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#0f172a">4</text>
<circle cx="180" cy="105" r="10" fill="#ffffff" stroke="#1d4ed8" />
<text x="180" y="109" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#0f172a">5</text>
<text x="20" y="392" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="#0f172a">Solid line = physical goods flow. Dashed line = title, invoice, payment and licensing flows.</text>
<text x="20" y="412" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">1 Purchase invoices and payments for materials</text>
<text x="20" y="428" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">2 CM fee (cost plus) and consigned materials</text>
<text x="20" y="444" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">3 Sale invoice to LRD at arm's length price</text>
<text x="390" y="412" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">4 Royalty or licence from IP Holding Company</text>
<text x="390" y="428" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">5 Intra-group funding, cash pooling and hedging</text>
</svg>

#### Common Operating Model Variants

- **Direct-ship (drop-ship) model:** goods ship from the CM in country A straight to the LRD or customer in country B, while title passes CM → Principal → LRD in transit. Customs value, importer of record, VAT chain-transaction treatment and the point of title transfer must be mapped carefully.
- **Directed-buy arrangements:** the principal negotiates prices with Tier-2 suppliers, while the Tier-1 supplier or CM actually purchases. Where a principal supplies materials or negotiates on behalf of a producer, customs "assists" and the characterisation of the principal's sourcing role require attention.
- **Procurement hub, service model:** the hub supports sourcing and earns a cost-plus fee, while operating entities keep title and risk.
- **Procurement hub, buy-sell model:** the hub negotiates, takes title and resells to group entities, earning a margin that must reflect real functions, risks and capital.
- **Regional trading hub:** consolidates regional distribution, inventory and credit risk in one entity with local sales entities as LRDs.
- **Toll manufacturing:** the principal retains ownership of raw materials and work in process; the toll manufacturer earns a fee on processing costs only.

### Worked Example of a Principal-Led Operating Model

#### Scenario

A group sells finished goods to third parties for $1,000M. A principal (jurisdiction nominal tax rate 12.5%) buys materials from Tier-1 suppliers and consigns them to a contract manufacturer (20% rate). Local limited-risk distributors (blended 25% rate) sell to customers. All figures are in millions of USD and are illustrative.

| Parameter | Value |
| --- | --- |
| Third-party sales | $1,000M |
| Materials purchased by principal and consigned to CM | $420M |
| CM conversion costs | $180M |
| CM arm's length markup on conversion costs | 8% |
| LRD operating expenses | $120M |
| LRD target operating margin | 3% of sales |
| Principal operating expenses | $90M |

The pricing logic is:

$$TP_{\text{CM}} = C_{\text{conv}} \times (1 + m) \qquad P_{\text{LRD purchase}} = S \times (1 - m_{\text{target}}) - OPEX_{\text{LRD}}$$



$$ETR = \frac{\sum_i \tau_i \pi_i}{\sum_i \pi_i}$$

**Example**

```python
from dataclasses import dataclass

@dataclass
class Entity:
    name: str
    tax_rate: float
    profit: float

sales = 1000.0
materials = 420.0
cm_conv_cost = 180.0
cm_markup = 0.08
lrd_opex = 120.0
lrd_margin = 0.03
principal_opex = 90.0

cm_fee = cm_conv_cost * (1 + cm_markup)
cm_profit = cm_fee - cm_conv_cost
lrd_profit = sales * lrd_margin
lrd_purchase_price = sales - lrd_opex - lrd_profit
principal_profit = lrd_purchase_price - materials - cm_fee - principal_opex

entities = [
    Entity("CM", 0.20, cm_profit),
    Entity("LRD", 0.25, lrd_profit),
    Entity("Principal", 0.125, principal_profit),
]

group_ebit = sum(e.profit for e in entities)
taxes = {e.name: e.tax_rate * e.profit for e in entities}
total_tax = sum(taxes.values())

# Illustrative Pillar Two top-up on the principal (ignores substance-based income exclusion)
topup = max(0.0, 0.15 - 0.125) * principal_profit

print(f"CM fee (CM revenue)       : {cm_fee:8.2f}")
print(f"CM profit                 : {cm_profit:8.2f}")
print(f"LRD profit                : {lrd_profit:8.2f}")
print(f"LRD purchase price        : {lrd_purchase_price:8.2f}")
print(f"Principal profit          : {principal_profit:8.2f}")
print(f"Group EBIT                : {group_ebit:8.2f}")
for name, t in taxes.items():
    print(f"Tax {name:<20}: {t:8.2f}")
print(f"Total tax                 : {total_tax:8.2f}  ETR {total_tax / group_ebit:.2%}")
print(f"Illustrative top-up       : {topup:8.2f}")
print(f"Total with top-up         : {total_tax + topup:8.2f}  ETR {(total_tax + topup) / group_ebit:.2%}")
```

**Output**

```text
CM fee (CM revenue)       :   194.40
CM profit                 :    14.40
LRD profit                :    30.00
LRD purchase price        :   850.00
Principal profit          :   145.60
Group EBIT                :   190.00
Tax CM                    :     2.88
Tax LRD                   :     7.50
Tax Principal             :    18.20
Total tax                 :    28.58  ETR 15.04%
Illustrative top-up       :     3.64
Total with top-up         :    32.22  ETR 16.96%
```

The principal earns 76.6% of group EBIT ($145.6M of $190M), which is exactly what its control of risk and strategic functions must support. If the principal's nominal rate is below 15%, a global minimum tax top-up can raise the cost, which removes most of the nominal-rate advantage in this example. Whether the top-up is collected by the principal's jurisdiction, the parent's jurisdiction or another jurisdiction depends on which charging rules apply.

#### Downside Sensitivity

Assume sales fall 20% to $800M, materials fall proportionally to $336M, and the CM conversion costs ($180M), LRD operating expenses ($120M) and principal operating expenses ($90M) stay fixed in the short term.

| Entity | Base profit | Downturn profit | Change |
| --- | --- | --- | --- |
| CM | $14.4M | $14.4M | 0% |
| LRD | $30.0M | $24.0M | -20% |
| Principal | $145.6M | $35.6M | -75.5% |
| Group | $190.0M | $74.0M | -61.1% |

The principal absorbs the operating leverage. This is the substance test: if the principal could not credibly bear this volatility, for example because it is thinly capitalised or has no decision-makers, its entitlement to residual profit is fragile.

#### Year-End True-Up Example

Suppose benchmarking gives an LRD operating margin IQR of 2.0%–4.0% with a median of 3.0%. The LRD actually earns $18M on $1,000M sales (1.8%), which is below the lower quartile.

| Item | Amount |
| --- | --- |
| Actual LRD operating profit | $18M |
| Target at median (3.0% of $1,000M) | $30M |
| Adjustment payable by principal to LRD | $12M |

Year-end adjustments must be documented in the intercompany agreement, booked consistently with local statutory rules, and assessed for VAT and customs consequences, because price changes after importation can require customs value declarations or refunds.

### Intangibles, DEMPE and Cost Sharing

#### DEMPE Functions

Legal ownership of an intangible alone does not entitle an entity to the residual return from it. The OECD TPG look at who performs and controls the **D**evelopment, **E**nhancement, **M**aintenance, **P**rotection and **E**xploitation (DEMPE) functions, who contributes the assets, and who bears the risks. An entity that only funds and legally owns IP, without control over DEMPE and risk, is generally entitled to a risk-adjusted financing return, not the full residual profit.

In supply chains, relevant intangibles include proprietary process know-how, planning algorithms and software, supplier-qualification data, brand and trade names, and unique logistics designs.

#### Cost Contribution Arrangements

A cost contribution arrangement (CCA) shares the cost and risk of developing intangibles or services based on expected benefits. Participants' contributions must be valued at arm's length, including **buy-in payments** when existing assets are contributed. The OECD TPG cover CCAs, and the U.S. cost sharing regulations (Treas. Reg. §1.482-7) set out detailed platform contribution transaction rules.

#### Hard-to-Value Intangibles

For intangibles where reliable projections are unavailable at the time of the transaction, tax authorities may use ex post outcomes as presumptive evidence of the appropriateness of ex ante pricing, unless the taxpayer demonstrates reliable projections and a reasonable basis for any divergence.

#### Location Savings and Local Market Features

Cost savings from locating production in a lower-cost country and local market characteristics are analysed under the OECD TPG. The allocation between the manufacturer and the rest of the group depends on comparability evidence, on whether independent parties would have shared the benefit, and on the parties' relative bargaining positions. A contract manufacturer is not automatically limited to cost plus where it contributes unique assets or capabilities.

### Intra-Group Financing, Treasury and Working Capital

#### Intercompany Trade Balances as Financing

When intercompany payment terms deviate from those independent parties would agree, the balance may be characterised partly as a loan. Long payment terms from an LRD to a principal, or the reverse, can shift financing burdens. Arm's length interest, or a working capital adjustment to the margin, may be required. The OECD TPG include guidance on the delineation of financial transactions, including cash pooling, guarantees, hedging and captive insurance.

#### Treasury Structures

- **In-house bank and cash pool:** centralises liquidity; interest on pooled balances should reflect each participant's credit standing and synergy benefits.
- **Netting centre and payment factory:** settles many intercompany trade balances on a net basis; requires transfer pricing for the service and attention to FX and withholding taxes.
- **Reinvoicing centre:** invoices customers or group entities in local currency; its substance is often weak unless it manages FX and credit risk.
- **Hedging:** the entity that controls and bears FX risk should be the one that enters hedges and receives the gains and losses. Routine entities typically invoice in their functional currency.

#### Interest Deductibility Constraints

- **OECD BEPS Action 4:** a fixed ratio rule limiting net interest deductions to a corridor of 10%–30% of tax-EBITDA, plus optional group ratio rules.
- **EU Anti-Tax Avoidance Directive:** a 30% of EBITDA limitation.
- **United States §163(j):** an adjusted taxable income limitation whose computation basis changed under 2025 legislation; confirm the current basis before modelling.
- **Hybrid mismatch rules (BEPS Action 2, EU ATAD 2):** deny deductions or require inclusion where instruments or entities are treated inconsistently across jurisdictions.

#### Supply Chain Finance Interplay

Third-party programmes such as reverse factoring and dynamic discounting offered to Tier-1 and Tier-2 suppliers sit alongside intra-group arrangements. Group entities that provide financing, for example by buying receivables from group suppliers, should earn a financing return consistent with the risk they carry and the control they exercise over credit decisions.

### Indirect Tax, Customs and Permanent Establishment

#### Customs Valuation Interaction

For import duty purposes, related-party transactions are accepted at transaction value only if the relationship did not influence the price, which is tested through the "circumstances of sale" analysis or by comparison with test values, under the WTO Customs Valuation Agreement (GATT Article VII). Important consequences:

- A high transfer price for imported goods reduces income tax in the importing country but raises duty. A low price does the opposite. Tax and customs authorities can reach opposing conclusions about the same price.
- Post-importation price adjustments, such as year-end true-ups, may require customs declarations or entitle importers to refunds, depending on national rules.
- Materials or tooling supplied by the principal free or at reduced cost to a producer can be **assists** that must be added to customs value.
- A **first sale for export** approach is accepted in some jurisdictions (the United States is the best-known example) but not generally in the EU, which looks to the last sale before entry into the Union.
- Tariff regimes have been volatile, so any design that relies on customs-value levers should be stress-tested against rate and rules changes [Speculation].

#### VAT and Chain Transactions

Where one movement of goods supports multiple sales (CM → Principal → LRD → customer), the movement can be allocated to only one supply for cross-border VAT zero-rating purposes (for example, the EU chain transaction rules). Contractual Incoterms and who arranges transport influence this allocation. Mistakes lead to unrecoverable VAT, penalties or the need for registrations in additional countries.

#### Incoterms and Risk

Incoterms 2020 allocate costs and risk of loss between buyer and seller but do not transfer title. The TP-relevant point is that the party bearing transit risk should be consistent with the party that controls logistics and is compensated for the risk.

#### Permanent Establishment

A principal can create a PE in a market country through dependent agents, commissionaires, warehouses it controls or its own personnel. The OECD Multilateral Instrument (MLI) changed treaty PE rules for those jurisdictions that adopted the relevant articles:

- **Article 12:** artificial avoidance of PE status through commissionaire arrangements and similar strategies.
- **Article 13:** narrowing of the specific activity exemptions, for example for warehousing and delivery.
- **Article 7:** the principal purpose test (PPT) for treaty benefits.

The commissionaire models often used for rate planning have lost much of their effectiveness where these provisions apply. Treaty coverage varies by country pair, so each pair must be checked.

### Global Minimum Tax and the Current Regulatory Landscape

#### Pillar Two Mechanics

The global minimum tax (GloBE rules, "Pillar Two") applies to groups with consolidated revenue of at least €750M in at least two of the four preceding fiscal years. It ensures a 15% minimum effective tax rate per jurisdiction, through:

- **Qualified Domestic Minimum Top-up Tax (QDMTT):** the source jurisdiction collects the top-up first.
- **Income Inclusion Rule (IIR):** the parent jurisdiction collects top-up for low-taxed constituent entities.
- **Undertaxed Profits Rule (UTPR):** a backstop that allocates unpaid top-up among other jurisdictions.
- **Substance-based income exclusion (SBIE):** a carve-out based on payroll and tangible assets, with transitional percentages declining over ten years to 5%.

For a jurisdiction $j$:

$$\text{Top-up}_j = \max(0,\ 15\% - ETR_j) \times (\text{Net GloBE Income}_j - SBIE_j)$$

Qualified refundable tax credits are treated as income rather than as a reduction of covered taxes. Incentive design therefore needs to be modelled under Pillar Two, not only under local law.

#### The January 2026 Side-by-Side Package

On 5 January 2026, the OECD/G20 Inclusive Framework announced political and technical agreement on a package for a "side-by-side arrangement" with the Pillar Two global minimum tax. The package introduces two elective safe harbours, the SbS Safe Harbour and the UPE Safe Harbour, both relying on a centralised eligibility assessment by the Inclusive Framework. The SbS Safe Harbour, effective 1 January 2026, largely removes Pillar Two top-up taxes for eligible U.S.-parented groups. As of 1 January 2026 the United States is the only jurisdiction with a qualified side-by-side regime, though other countries can ask for their systems to be assessed. [16 January 2026 +3](https://taxnews.ey.com/news/2026-0226)

Other elements of the package that matter for operating models:

- A new Simplified ETR Safe Harbour, an extension of the Transitional CbCR Safe Harbour by one year, and a work programme on further simplification. [ey](https://taxnews.ey.com/news/2026-0123-oecd-releases-side-by-side-package-on-pillar-two-global-minimum-tax-first-impressions)
- A safe harbour allowing groups to continue benefiting from qualifying tax incentives that are sufficiently connected to economic substance in the jurisdiction. From 1 January 2026, ETR calculations will be made before qualified tax incentives, reducing failures driven solely by incentives. [ey](https://taxnews.ey.com/news/2026-0123-oecd-releases-side-by-side-package-on-pillar-two-global-minimum-tax-first-impressions)[mooreks](https://mooreks.co.uk/insights/pillar-two-side-by-side-and-other-oecd-updates/)
- The side-by-side safe harbours do not change reporting obligations for fiscal years starting before 1 January 2026. [moore-australia](https://www.moore-australia.com.au/news/oecd-pillar-two-the-side-by-side-solution/)
- The Inclusive Framework plans to develop an anti-arbitrage rule that would apply under the main rules and under any safe harbour. [ey](https://taxnews.ey.com/news/2026-0226-oecd-releases-side-by-side-package-on-pillar-two-global-minimum-tax-detailed-review)

**Implications for principal structures**

| Group profile | Likely Pillar Two position of a low-tax principal |
| --- | --- |
| Non-U.S. parent, principal in a low-rate jurisdiction | Top-up to 15% on excess profit through QDMTT, IIR or UTPR; the nominal rate advantage is largely neutralised |
| U.S.-parented group meeting side-by-side eligibility | IIR and UTPR largely disapplied; U.S. NCTI regime applies to foreign income; source-country QDMTTs are generally expected to remain relevant [Inference] |
| Any group relying on tax incentives | Incentive value depends on safe harbour qualification and the treatment of refundable credits; model before committing |

#### U.S. International Tax Changes for Tax Years Beginning After 2025

For tax years beginning after 31 December 2025, the foreign-derived deduction eligible income (FDDEI, formerly FDII) deduction is set at 33.34%, producing a 14% effective rate, and the net CFC tested income (NCTI, formerly GILTI) deduction is set at 40%, producing a 12.6% effective rate. The deemed-paid foreign tax credit against NCTI rises from 80% to 90%. The 10% deemed return on qualified business asset investment (QBAI) is eliminated. The BEAT rate is a permanent 10.5% from 2026, and a new inventory sourcing rule under §904(b)(6) treats up to 50% of income from U.S.-produced inventory sold through a foreign branch as foreign source. [Global taxation reform: What changes to GILTI and FDII mean for multinationals +3](https://rsmus.com/insights/services/business-tax/global-taxation-reform-gilti-fdii-mean-for-multinationals.html)

With a 21% federal corporate rate:

$$21\% \times (1 - 0.40) = 12.6\% \qquad 21\% \times (1 - 0.3334) \approx 14.0\%$$

Because 90% of foreign taxes on NCTI are creditable, the foreign tax rate at which residual U.S. tax on NCTI is fully offset is approximately:

$$t^{*} = \frac{12.6\%}{0.9} = 14\%$$

This is a simplification that ignores expense allocation, basket limitations and other rules. For a U.S. parent, removing the QBAI exclusion eliminates the incentive to hold tangible assets offshore, and the narrow gap between the FDDEI rate and the NCTI rate reduces the pure rate benefit of moving exports or IP offshore.

#### Pillar One Amount B

Amount B was introduced in the OECD Transfer Pricing Guidelines in February 2024 as a simplified and streamlined approach to the arm's length principle for baseline marketing and distribution activities. Adoption is optional, and jurisdictions may apply the approach to eligible transactions for fiscal years starting on or after 1 January 2025. [oecd](https://www.oecd.org/en/topics/sub-issues/transfer-pricing/pillar-one-amount-b.html)[forvismazars](https://www.forvismazars.com/uk/en/insights/corporate-tax-insights/update-note-on-amount-b)

- The pricing matrix contains 15 target returns ranging from 1.5% to 5.5%, cross-checked by operating expense cap-and-collar ranges. [ibfd](https://ibfd.org/news/oecd-presents-streamlined-transfer-pricing-approach-baseline-distribution-activities)
- Outcomes under Amount B in an adopting jurisdiction do not bind counterparties in non-adopting jurisdictions. Belgium's 2026 circular states that where the counterparty jurisdiction does not apply Amount B, the simplified approach cannot be relied upon and the analysis reverts to traditional OECD pricing. [ibfd](https://ibfd.org/news/oecd-presents-streamlined-transfer-pricing-approach-baseline-distribution-activities)[forvismazars](https://www.forvismazars.com/be/en/content/download/1290537/file/TP%20Newsletter%20-%20Belgian%20Authorities%27%20position%20on%20OECD%20Pillar%20One%20amount%20B.pdf)
- India has expressed reservations about the Amount B approach. The IRS issued Notice 2025-04 on applying the simplified and streamlined approach under §482. [deloitte](https://taxscape.deloitte.com/article/oecd-alert---amount-b-documents-published.aspx)[pwc](https://www.pwc.at/de/insights/austrian-tax-news/2025/pillar-one-amount-b-latest-developments.html)
- Singapore implemented the approach on a pilot basis from 1 January 2026 to 31 December 2028. Luxembourg issued a circular on 13 April 2026 implementing it for fiscal years beginning on or after 1 January 2025. [ey](https://globaltaxnews.ey.com/news/2026-0210)[regfollower](https://regfollower.com/luxembourg-implements-pillar-one-amount-b-simplified-transfer-pricing-rules/)

In a principal structure Amount B is relevant to the LRD leg only. The in-country distributor's return is simplified, which leaves the principal's residual as the balancing item, so any increase in the distributor's return reduces the principal's residual by the same amount. Scoping criteria apply, and distributors that own significant intangibles, or that fall outside the quantitative thresholds, remain under traditional methods. Check the current scoping tests in each relevant jurisdiction.

#### Amount A

Amount A, the reallocation of a share of residual profit of the largest and most profitable groups to market jurisdictions, depends on a multilateral convention. [Unverified] As of the most recent information available for this reference, it has not entered into force; confirm current status before relying on or ignoring it in planning.

#### Disclosure and Transparency

- **BEPS Action 13 documentation:** Master File, Local File and Country-by-Country Report (CbCR) for groups with consolidated revenue of at least €750M.
- **EU public CbCR:** public reporting obligations for large groups for financial years starting on or after 22 June 2024, subject to national transposition.
- **EU DAC6 mandatory disclosure:** hallmark E covers transfer pricing arrangements, including intragroup cross-border transfers of functions, risks or assets where projected annual EBIT over the following three years is less than 50% of the projected EBIT without the transfer. Many principalisation projects meet this hallmark.

### Tax-Efficient Design Framework

#### What "Tax Efficient" Means

Tax-efficient design means choosing among commercially viable alternatives the one with the best after-tax, after-duty, after-compliance outcome, subject to substance, anti-avoidance rules, and reputational and operational resilience. It does not mean creating entities with no commercial purpose. Under general anti-avoidance rules, the MLI principal purpose test, and the OECD TPG's non-recognition provisions, arrangements whose main purpose is a tax benefit with little commercial rationale are exposed.

#### Design Principles

1. **Commercial model first:** define the physical network, customers, suppliers and risks before choosing entities.
2. **Map value drivers:** identify where strategic decisions, supplier relationships, planning capability and key IP are located.
3. **Align legal roles with real control:** assign risk and residual profit to entities with people and capital to carry them.
4. **Build substance in the hub:** hire and locate decision-makers; document board and committee decisions; avoid dual-hatting that undermines control claims.
5. **Price routine entities with robust benchmarks:** use tested-party selection, current comparables, and defined year-end adjustment rules.
6. **Model all taxes together:** income tax, Pillar Two, withholding tax, customs, VAT, PE, local levies and incentives.
7. **Stress-test:** downside scenarios (volume decline, tariff changes, freight spikes), law changes and audit challenge.
8. **Document and seek certainty:** intercompany agreements, TP documentation, APAs, rulings and customs rulings where available.
9. **Operationalise:** configure ERP, pricing engines, billing, payment flows, and close processes to match the legal design.
10. **Monitor:** KPIs, law changes, audit trends and periodic re-benchmarking.

```mermaid
flowchart TD
    A["Define the local entity role"] --> B{"Local team controls demand and inventory risk?"}
    B -->|"Yes"| C["Full-risk distributor or fully fledged manufacturer"]
    B -->|"No"| D{"Local entity takes title to goods?"}
    D -->|"Yes"| E["Limited-risk buy-sell distributor"]
    D -->|"No"| F{"Concludes contracts in own name?"}
    F -->|"Yes"| G["Commissionaire: assess PE risk"]
    F -->|"No"| H["Sales support or agent: assess PE risk"]
    C --> I["Residual profit stays local; use CUP or Profit Split"]
    E --> J["Price with TNMM; check Amount B scope"]
    G --> K["Commission pricing; review treaty and MLI rules"]
    H --> K
```

#### Design Levers and Constraints

| Lever | Potential benefit | Principal constraints |
| --- | --- | --- |
| Principal location | Alignment of profit with strategic functions; access to talent, treaty network, infrastructure | Substance requirement, Pillar Two top-up, PE exposure, exit charges |
| Routine entity pricing | Stable, predictable local profits; reduced audit risk | Benchmark quality; local authority acceptance; Amount B divergence between jurisdictions |
| Treaty-based withholding reduction | Lower withholding on royalties, interest and service fees | Principal purpose test, beneficial ownership, limitation-on-benefits clauses |
| Incentives (R&D credits, patent boxes, zones) | Lower cash tax and operating cost | Nexus requirements; Pillar Two treatment; clawback risk |
| Customs structuring (free trade agreements, bonded warehouses, duty drawback, first sale) | Lower duty and deferred import VAT | Rules of origin; changing tariff regimes; customs and TP price consistency |
| Timing of title transfer and Incoterms | Place of supply, importer-of-record and PE outcomes | VAT chain transaction rules; consistency with risk allocation |
| Loss and risk absorption in the principal | Consolidated-level smoothing, centralised hedging | Losses must be real and controlled; local loss restrictions |

#### Anti-Patterns

- **Shell principal:** an entity with no or few decision-makers that is allocated the residual profit. Exposed to reallocation of profit to the jurisdictions where control is exercised.
- **Re-invoicing only:** inserting an entity into the invoice flow without adding functions. Exposed to non-recognition or reduction to a minimal service fee.
- **One-way risk protection:** routine entities whose losses are always compensated while the principal's profits are never shared with them. Acceptable only if the principal genuinely controls the risk.
- **Contract-only risk allocation:** risk assigned by agreement to an entity with no capability or capital to bear it.
- **TP–customs mismatch:** setting transfer prices for income tax purposes without regard to customs valuation.
- **Ignoring Pillar Two in rate modelling:** using nominal rates when the effective, top-up-adjusted rate is what the group pays.

### Business Restructuring and Exit Charges

Converting a fully fledged manufacturer or distributor into a CM or LRD, or moving functions, assets or risks to a principal (often called "principalisation"), is a business restructuring under the OECD TPG. Typical consequences:

- **Compensation for transferred assets and rights:** goodwill, customer relationships, know-how and supply contracts.
- **Compensation for termination or substantial renegotiation** of existing arrangements, assessed on arm's length terms, including the indemnification an independent party would have required.
- **Exit taxation** under local law.

A common valuation approach is the present value of the profit potential transferred:

$$V_{\text{exit}} = \sum_{t=1}^{N} \frac{(\pi_t^{\text{before}} - \pi_t^{\text{after}})(1 - \tau)}{(1 + r)^t}$$

where $\pi_t^{\text{before}}$ and $\pi_t^{\text{after}}$ are the local entity's expected profits before and after restructuring, $\tau$ is the tax rate, $r$ is a risk-adjusted discount rate, and $N$ is the relevant time horizon. Authorities differ on the valuation basis, horizon and treatment of goodwill, so outcomes vary by jurisdiction. Restructuring also needs employment-law, contract-law and customs analysis.

### Documentation, Compliance and Dispute Prevention

#### Documentation

- **Master File:** group-wide organisation, value drivers, intangibles, financing, tax positions.
- **Local File:** entity-level controlled transactions, functional analysis, method selection, benchmark results.
- **CbCR:** revenue, profit, tax and substance indicators by jurisdiction.
- **Contemporaneous support:** intercompany agreements, pricing policy memos, true-up calculations, evidence of control (minutes, approvals, organisation charts).

#### Certainty Tools

- **Advance Pricing Agreements (APAs):** unilateral, bilateral or multilateral agreements with tax authorities on method and results for a fixed period.
- **Mutual Agreement Procedure (MAP):** treaty-based resolution of double taxation, including under the MLI arbitration provisions where adopted.
- **OECD International Compliance Assurance Programme (ICAP):** multilateral risk assessment for qualifying groups.
- **Customs rulings and valuation agreements:** advance rulings where available.
- **Safe harbours:** simplified pricing for defined low-risk transactions, available in some jurisdictions.

#### Adjustments and Penalties

A primary adjustment in one jurisdiction may require a corresponding adjustment in the counterparty jurisdiction to avoid double taxation, and some jurisdictions apply secondary adjustments (deemed dividends or loans). Documentation penalties and transfer pricing surcharges vary widely by country; confirm local rules.

### Implementation Roadmap and Systems

```mermaid
flowchart LR
    P1["1. Diagnose: map flows, entities, value drivers"] --> P2["2. Design: choose operating model and principal location"]
    P2 --> P3["3. Model: TP, Pillar Two, customs, VAT, cash tax"]
    P3 --> P4["4. Validate: substance, rulings, APA, DAC6 review"]
    P4 --> P5["5. Implement: entities, contracts, ERP, people"]
    P5 --> P6["6. Operate: monthly true-ups, close, compliance"]
    P6 --> P7["7. Monitor: KPIs, audits, law changes"]
    P7 -.-> P2
```

#### Systems and Operational Controls

- **ERP configuration:** intercompany sales and purchase orders, price conditions by entity pair, profit-centre accounting, and separate ledgers for statutory, tax and management views.
- **Transfer price engine:** calculates and posts intercompany prices and true-ups based on actual results, with audit trails and approvals.
- **Master data governance:** entity roles, title-transfer points, Incoterms, importer-of-record and tax registration data aligned with the legal design.
- **Cash and payment flows:** payments through the correct entities and bank accounts; intercompany netting rules consistent with contracts.
- **Close process:** monthly or quarterly forecasting of routine entities' margins so that year-end adjustments are small and predictable.

#### Consolidation and Deferred Tax

On consolidation, unrealised profit in inventory held by one group entity but purchased from another is eliminated. Under IFRS (IAS 12), deferred tax is generally recognised on the temporary difference arising from that elimination at the buyer's tax rate. Under U.S. GAAP, the exception in ASC 740 for intra-entity transfers of inventory continues to defer recognition of the income tax consequences until the inventory is sold outside the group. Confirm the accounting treatment with the group's accounting advisers, because it affects the effective tax rate reported.

#### Governance KPIs

- Routine entity margins versus the target range, by quarter.
- Value and number of year-end adjustments.
- Principal's decision-maker headcount, location and decision logs.
- Customs value versus transfer price reconciliation.
- Pillar Two ETR by jurisdiction and top-up exposure.
- Open audits, APAs, MAP cases and their status.

### Supply Chain Stress Scenarios

#### Freight and Logistics Cost Spikes

Extraordinary costs arise when freight rates or disruptions change sharply. The analysis follows the risk framework: who controls the logistics decisions and bears the risk? If the principal controls carrier selection and contracts, cost increases typically belong to the principal, and an LRD whose margin is guaranteed should not absorb them. If an LRD independently chose a costly route without authority, a different outcome may be justified. Authorities' views vary by country [Inference].

#### Tariff Changes

Tariffs create three decisions: who is importer of record, how the duty cost is allocated between principal and LRD, and whether the customs value is consistent with the transfer price. A margin-protected LRD that is importer of record normally needs a contractual mechanism to recover duties, because otherwise its benchmarked return is distorted. Changing duty rates also change the optimal balance between customs value and income tax, which should be re-modelled whenever rates or rules change.

#### Supplier Failure and Dual Sourcing

A principal that holds sourcing risk bears the cost of qualifying alternative suppliers and of safety stock. Costs of tooling and qualification borne by a CM at the principal's request should be reimbursed or reflected in the CM's markup base.

#### Capacity Under-Utilisation

If the principal's demand drops, a CM with committed capacity should be compensated for idle capacity or through minimum-volume provisions, in line with what independent manufacturers would negotiate. Persistent CM losses are an audit red flag.

### Common Pitfalls

- Treating the principal as a tax device rather than an operating hub, so substance is thin.
- Failing to align legal contracts, ERP flows and actual conduct.
- Benchmarking with stale or poorly screened comparables, or using inappropriate tested parties.
- Ignoring year-end adjustment consequences for VAT, customs, withholding tax and local statutory accounts.
- Overlooking PE exposure from principal personnel travelling or working in market countries, or from commissionaire and warehouse arrangements.
- Modelling only nominal tax rates and omitting Pillar Two, withholding taxes and customs.
- Assuming Amount B or any simplification binds counterparties that have not adopted it.
- Underestimating exit charges and employment consequences of restructuring.
- Treating a one-time design exercise as complete, rather than running periodic reviews against law changes and operating changes.

**Conclusion**

Transfer pricing, principal structures and tax-efficient design are one discipline: aligning legal entities, risk, funding, intangibles and cash flows with the real operating model of the supply chain. The principal earns the residual because it controls and bears the risks, and routine entities earn stable benchmarked returns. Since the global minimum tax, the 2026 side-by-side package, the U.S. NCTI and FDDEI changes, Amount B and stronger PE and anti-avoidance rules, nominal-rate arbitrage matters much less than substance, resilience, and the combined tax, customs and cash-flow outcome. The behaviour and numbers described here vary by jurisdiction, facts and time; this is educational reference material and not legal or tax advice, and designs should be validated with qualified advisers.

**Related Topics**

- OECD Transfer Pricing Guidelines Chapters I, II, VI, VIII, IX and X in depth
- Comparability analysis, database screening and benchmarking methodology
- Customs valuation, rules of origin and free trade agreement optimisation
- VAT chain transactions, call-off stock and import VAT deferral
- Permanent establishment risk management and treaty analysis
- Pillar Two GloBE computation, safe harbours and QDMTT design
- U.S. international tax: NCTI, FDDEI, BEAT and foreign tax credit modelling
- Cost sharing arrangements and intangible valuation
- Treasury centres, cash pooling and in-house banking
- Supply chain finance, reverse factoring and working capital design
- Advance pricing agreements, MAP and ICAP
- Business restructuring valuation and exit taxation
- ERP configuration for intercompany pricing and true-ups
- Deferred tax accounting for intragroup inventory transfers