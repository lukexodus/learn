## Pre Acquisition and Acquisition Costs


### Overview

**Pre-acquisition and acquisition costs** are the front-end costs of a Total Cost of Ownership (TCO) model. They cover everything an organization spends from the moment a need is recognized until the asset, system, product, or service is contractually secured and delivered to the point of transfer of ownership or of service commencement. In the lifecycle-oriented Cost Breakdown Structure (CBS), they typically occupy the first branch (for example, codes `1.0` to `1.x`) and precede implementation, operation, maintenance, and exit costs.

These costs matter for three reasons:

1. **They are the most visible costs but not the largest.** The purchase price is often the only figure in a budget request, yet it commonly represents a minority of lifecycle cost for long-lived assets and services. The "iceberg" pattern is well documented in TCO practice, although the actual ratio varies widely by asset class and industry.
2. **They are the most controllable costs.** Decisions taken during requirements definition, supplier selection, and negotiation lock in the majority of downstream costs. [Inference] Practitioner literature frequently states that most of a system's lifecycle cost is committed by the end of early design and sourcing phases, though the specific percentage differs by source and domain and should not be treated as a fixed rule.
3. **They contain the most frequently omitted hidden costs.** Internal labor for sourcing, legal review, due diligence, and evaluation is rarely captured in project budgets, which biases comparisons between alternatives (for example, make versus buy, or one supplier versus another).

**Key Points**

- Pre-acquisition costs are incurred **before** a commitment is made; acquisition costs are incurred **to make** the commitment and take possession.
- Both must be modeled for **every alternative**, including "make" (development and tooling) and "buy" (sourcing and contracting).
- Costs incurred before the decision and already spent are **sunk costs** and are excluded from the forward-looking comparison, while still being recorded for completeness and lessons learned.
- The purchase price should be broken out into **landed cost** components rather than treated as one number.

---

### Scope and Boundary Definition

#### Where Pre-Acquisition Ends and Acquisition Begins

| Aspect | Pre-Acquisition | Acquisition |
| --- | --- | --- |
| Purpose | Decide **whether**, **what**, and **from whom** | Execute the decision and take delivery |
| Trigger | Need identified, business case initiated | Sourcing decision approved |
| End point | Award decision or go/no-go | Delivery accepted, title transferred, or service commencement |
| Commitment level | Low (exploratory) | High (contractual) |
| Typical owner | Business sponsor, strategy, procurement | Procurement, legal, supply chain, project team |
| Cost nature | Mostly internal labor and advisory fees | Purchase price, transport, duties, contracts, fees |

The boundary is a **modeling convention**. Some organizations define acquisition as ending at contract signature; others extend it through delivery and acceptance. The chosen boundary must be documented in the CBS dictionary and applied consistently to every alternative.

#### Boundary with Adjacent Phases

- **Acquisition versus Implementation/Transition:** installation, configuration, integration, data migration, and training belong to implementation, not acquisition, even when the vendor quotes them in the same contract. Split bundled vendor quotes into their CBS components.
- **Acquisition versus Operation:** recurring subscription or usage fees begin at service commencement and belong to operation, whereas one-time setup fees belong to acquisition.
- **Make alternative:** development cost until production-ready is the "acquisition" analogue for internally built items.

```mermaid
flowchart LR
    A[Need Identified] --> B[Pre-Acquisition Phase]
    B --> B1[Requirements & Specification]
    B --> B2[Market Analysis & Supplier Search]
    B --> B3[Business Case & Approval]
    B --> B4[RFI / RFP / Evaluation]
    B4 --> C{Sourcing Decision}
    C -->|Award| D[Acquisition Phase]
    C -->|No-go / Redesign| B1
    D --> D1[Negotiation & Contracting]
    D --> D2[Purchase Price / Development Cost]
    D --> D3[Logistics, Duties, Insurance]
    D --> D4[Delivery & Acceptance]
    D4 --> E[Implementation / Transition]
```

---

### Pre-Acquisition Costs

#### Definition

Pre-acquisition costs are all costs incurred to define the need, explore options, evaluate alternatives, and reach a sourcing decision. They are largely **internal effort** and **third-party advisory or research spend**.

#### Cost Element Taxonomy

| CBS Code | Element | Description | Typical Cost Nature | Common Driver |
| --- | --- | --- | --- | --- |
| 1.1 | Needs analysis and requirements definition | Stakeholder interviews, functional and non-functional requirements, specifications | Internal labor | Person-days |
| 1.2 | Feasibility and business case | Technical, financial, and operational feasibility; ROI modeling | Internal labor, consultants | Person-days, consultant rates |
| 1.3 | Market analysis and supplier identification | Market scans, analyst reports, RFI preparation, site visits | Labor, subscriptions, travel | Number of suppliers screened |
| 1.4 | Solicitation preparation | RFP/RFQ documents, evaluation criteria, scoring models | Labor | Number of documents, complexity |
| 1.5 | Supplier evaluation | Demos, proofs of concept, pilots, reference checks, technical scoring | Labor, PoC resources, travel | Number of shortlisted suppliers |
| 1.6 | Due diligence | Financial viability, security, compliance, ESG, legal, and IP due diligence | Labor, third-party audit fees | Depth of diligence, supplier count |
| 1.7 | Internal approvals and governance | Steering committee, architecture board, budget approval cycles | Internal labor | Number of approval gates |
| 1.8 | Advisory and external support | Legal counsel, procurement consultants, technical advisors, brokers | External fees | Hours, fixed fees |

#### Pre-Acquisition Cost Behavior

Pre-acquisition costs are usually **one-time**, **semi-fixed** with respect to the scale of the acquisition, and scale with **complexity and risk** rather than with quantity purchased. A high-value, strategic sourcing decision requires proportionally more diligence than a commodity purchase.

$$C_{pre} = \sum_{k} \left( H_k \times R_k \right) + C_{ext}$$

where $H_k$ is the hours of role $k$, $R_k$ is the fully loaded hourly rate of role $k$, and $C_{ext}$ is external spend (advisory, reports, audits, travel).

#### Fully Loaded Labor Rate

Internal labor should be costed at a **fully loaded rate**, not at salary alone.

$$R = \frac{S + B + O}{H_{prod}}$$

where $S$ is annual salary, $B$ is benefits and payroll taxes, $O$ is allocated overhead (space, equipment, management), and $H_{prod}$ is annual productive hours. Whether to include overhead is a policy choice: in a **relevant-cost** analysis, only avoidable overhead is included.

#### Sunk-Cost Treatment

| Situation | Treatment in Forward-Looking TCO |
| --- | --- |
| Requirements already completed before the decision | Exclude from comparison (sunk); record separately |
| Requirements shared by all alternatives | Include in all or exclude from all; do not include for only one |
| Alternative-specific evaluation effort (for example, a PoC for one vendor) | Include for that alternative |
| Future effort still required to reach a decision | Include (incremental) |

#### Make Alternative Pre-Acquisition Analogue

For an in-house build, the equivalent costs include architecture and design studies, prototyping, capacity planning, skills assessment, and build-versus-buy analysis itself. These are frequently forgotten because no purchase order is raised, which is precisely why the CBS should enforce symmetric elements for all alternatives.

---

### Acquisition Costs

#### Definition

Acquisition costs are the costs to **obtain** the asset, product, or service: contracting, the price paid (or development cost for in-house), and all costs required to bring the item to its point of use or point of service commencement.

#### Cost Element Taxonomy

| CBS Code | Element | Description | Cost Behavior |
| --- | --- | --- | --- |
| 2.1 | Purchase price / license fee | Base price of goods, software licenses, or one-time service fees | Variable with quantity, or fixed lump sum |
| 2.2 | Development cost (make) | Design, engineering, tooling, prototyping, build labor | Semi-fixed to variable |
| 2.3 | Negotiation and contracting | Negotiation effort, legal drafting and review, contract management setup | One-time, fixed |
| 2.4 | Transportation and freight | Inbound freight, handling, packaging | Variable with volume, distance |
| 2.5 | Duties, tariffs, and taxes | Import duties, customs brokerage, non-recoverable sales tax | Variable, jurisdiction-dependent |
| 2.6 | Insurance during transit and installation | Cargo, transit, and construction-period insurance | Variable with value |
| 2.7 | Financing costs | Interest during acquisition, lease origination, financing fees | Time-dependent |
| 2.8 | Site and facility preparation | Power, cooling, space modification needed to receive the asset | Often one-time, asset-specific |
| 2.9 | Inspection, testing, and acceptance | Factory acceptance tests, receiving inspection, quality checks | Fixed to variable |
| 2.10 | Initial spares and consumables | Starter inventory, tooling, first-fill supplies | One-time |
| 2.11 | Licensing, permits, and registration | Regulatory permits, certifications, registrations | One-time, sometimes recurring |
| 2.12 | Bundled implementation (if separated) | Vendor installation or configuration quoted with the purchase | Reclassify to implementation branch |

#### Landed Cost

For physical goods, the relevant acquisition figure is the **landed cost** (or total acquisition cost per unit), not the invoice price.

$$C_{landed} = P + F + D + T_{nr} + I + H + O_{acq}$$

where $P$ is purchase price, $F$ is freight, $D$ is customs duties and tariffs, $T_{nr}$ is non-recoverable taxes, $I$ is insurance, $H$ is handling and inspection, and $O_{acq}$ is other acquisition-related costs. Per-unit landed cost:

$$c_{landed} = \frac{C_{landed}}{Q}$$

**Note on incoterms:** the split of freight, insurance, and risk transfer between buyer and seller depends on the agreed Incoterms (for example, EXW versus DDP). The same supplier quote can imply very different buyer-side acquisition costs depending on the term selected. Verify the current Incoterms edition and contractual wording for each case.

#### Purchase Price Structures

| Pricing Structure | Description | TCO Implication |
| --- | --- | --- |
| Fixed price | Single agreed price | Predictable; risk of scope-change premiums |
| Unit price with volume tiers | Price decreases with quantity thresholds | Model tier thresholds and forecast volumes |
| Time and materials | Billed on effort | Requires effort estimate and cap assumptions |
| Cost-plus | Actual cost plus margin | Uncertain total; requires estimate range |
| Subscription with setup fee | One-time setup plus recurring fees | Split setup (acquisition) from recurring (operation) |
| Lease or financed purchase | Payments over time | Compare on present-value basis; separate financing from asset cost |
| Total-cost-based pricing or gain-share | Price linked to outcomes | Model performance scenarios |

#### Quantity Discounts and Price Breaks

For tiered pricing, the effective cost depends on where the ordered quantity falls relative to breakpoints. A simple all-units discount model:

$$C(Q) = Q \times p_j \quad \text{for } q_{j-1} \le Q < q_j$$

where $p_j$ is the unit price in tier $j$. Note that a higher order quantity can yield a lower total cost than a lower one near a breakpoint, so the model should test quantities around thresholds. Also weigh discount savings against inventory carrying cost and obsolescence risk.

---

### Negotiation, Contracting, and Legal Costs

Often underestimated, these costs scale with contract complexity, supplier count, and regulatory environment.

| Element | Description |
| --- | --- |
| Negotiation effort | Preparation, sessions, and iterations across procurement, legal, business, and technical staff |
| Legal drafting and review | Master agreements, statements of work, SLAs, data processing agreements, IP clauses |
| Risk and compliance review | Security assessments, data-protection impact assessments, export-control checks |
| Contract administration setup | Onboarding the supplier in ERP and procurement systems, vendor master creation, contract repository entry |
| Performance bonds and guarantees | Bank guarantees, parent-company guarantees, escrow arrangements |
| Change control provisions | Cost to define governance for future changes |

**Design consideration:** contract terms negotiated during acquisition shape later costs (price escalation clauses, exit fees, service credits, audit rights). Record the contractual assumptions so that operation and exit costs remain traceable to the acquisition decision.

---

### Financing and Ownership Structure Effects

The acquisition route changes the timing and classification of costs, not just their magnitude.

| Route | Up-Front Cash | Cost Classification | Key TCO Considerations |
| --- | --- | --- | --- |
| Outright purchase | High | CapEx | Depreciation, cost of capital, residual value, tax treatment |
| Financed purchase or loan | Low to medium | CapEx with financing cost | Interest, fees, covenants |
| Operating lease | Low | OpEx | Lease payments, return conditions, end-of-term options |
| Finance lease | Low | Treated as asset and liability under many accounting standards | Effective interest rate, buyout price |
| Subscription / as-a-service | Very low | OpEx | Recurring fees, lock-in, escalation |
| Build in-house | Medium to high, spread over development | CapEx or OpEx depending on capitalization policy | Capitalization rules, opportunity cost of staff |

Accounting and tax treatment differs by jurisdiction and accounting framework (for example, IFRS versus US GAAP) and changes over time, so treat classification as something to verify with finance and tax specialists rather than assume.

To compare financing routes on a common basis, convert to present value:

$$PV = \sum_{t=0}^{T} \frac{CF_t}{(1+r)^t}$$

where $CF_t$ is the cash flow in period $t$ (including up-front payments, lease payments, and residual value) and $r$ is the discount rate appropriate to the organization's cost of capital and risk profile.

---

### Currency, Escalation, and Timing

- **Foreign currency:** for imported goods and offshore services, model the exchange-rate assumption explicitly, and consider hedging costs if applicable.
- **Price validity:** supplier quotes have expiry dates; a decision delayed beyond validity may reset the price.
- **Escalation between quote and order:** for long lead-time items, apply an escalation factor: $C_{t} = C_0 \times (1 + e)^t$ where $e$ is the expected annual escalation rate.
- **Lead time cost:** long lead times can create holding, expediting, or interim-solution costs (for example, extended support on a legacy system).

---

### Hidden and Frequently Omitted Acquisition Costs

| Hidden Cost | Why It Is Missed | Where to Record |
| --- | --- | --- |
| Internal staff time for sourcing | Not charged to the project | 1.x (Pre-acquisition) labor |
| Non-recoverable taxes and duties | Not in supplier's quote | 2.5 |
| Customs brokerage and port handling | Invoiced separately by third parties | 2.4 or 2.5 |
| Site preparation and utilities | Owned by facilities, not the buyer | 2.8 |
| Mandatory accessories and licenses | "Optional" in quote but required in practice | 2.1 or 2.10 |
| Bid/proposal preparation for suppliers who decline | Effort is spent regardless | 1.4 to 1.5 |
| Pilot and PoC environments | Borrowed from operational budgets | 1.5 |
| Currency conversion spreads and bank fees | Treated as treasury items | 2.5 or 2.7 |
| Early payment discount forgone or working capital impact | Treated as financial, not procurement | 2.7 |
| Rejected deliveries, returns, and re-inspection | Treated as exceptions | 2.9 |
| Vendor onboarding and security clearance | Handled by separate teams | 2.3 |

---

### Estimating Methods

| Method | Description | When to Use | Limitations |
| --- | --- | --- | --- |
| Bottom-up | Estimate each element from quantities and rates | Detailed data available | Time-consuming |
| Analogous | Scale from similar past acquisitions | Early stages, limited data | Depends on comparability |
| Parametric | Use ratios or regressions (for example, acquisition overhead as a percentage of purchase price) | Repeated acquisition types | Requires historical data |
| Vendor quotation | Obtain formal quotes | Late stage, price-critical items | Quotes may omit buyer-side costs |
| Expert judgment | Structured elicitation (for example, three-point estimates) | Novel or uncertain items | Subject to bias |

**Parametric example:** if historical data shows that sourcing and contracting effort averages a certain percentage of contract value for a given category, that ratio can be applied to new estimates. [Inference] Ratios of this kind vary considerably by organization, category, and contract complexity, so they should be calibrated from internal history rather than adopted from generic rules of thumb.

**Three-point estimate for uncertain elements:**

$$E = \frac{O + 4M + P}{6}, \qquad \sigma \approx \frac{P - O}{6}$$

where $O$, $M$, and $P$ are optimistic, most likely, and pessimistic values.

---

### Worked Example: Acquiring an Industrial Machine (Buy) vs. Building a Custom Line (Make)

**Scenario:** A manufacturer compares purchasing an imported automated packaging machine against building a custom in-house line. All figures are **illustrative assumptions** in currency units (CU) for demonstration only and are not benchmarks.

#### Buy Alternative: Pre-Acquisition and Acquisition Costs

| CBS Code | Element | Basis | Cost (CU) |
| --- | --- | --- | --- |
| 1.1 | Requirements definition | 40 person-days at 480 CU/day loaded | 19,200 |
| 1.3 | Market scan and RFI | 15 person-days at 480 CU/day | 7,200 |
| 1.4 | RFP preparation | 20 person-days at 480 CU/day | 9,600 |
| 1.5 | Supplier evaluation (3 shortlisted, demos, reference visits) | Labor plus travel | 26,000 |
| 1.6 | Due diligence (financial, compliance) | Third-party reports plus labor | 14,000 |
| 1.8 | Legal and advisory | External counsel | 18,000 |
|  | **Subtotal pre-acquisition** |  | **94,000** |
| 2.1 | Machine purchase price | Quote | 850,000 |
| 2.3 | Negotiation and contracting | Internal labor plus legal | 22,000 |
| 2.4 | Freight and handling | Sea and inland freight | 38,000 |
| 2.5 | Import duties and non-recoverable taxes | Assumed effective 6 percent of price (illustrative) | 51,000 |
| 2.6 | Transit insurance | Assumed 0.4 percent of price | 3,400 |
| 2.8 | Site preparation (power, foundation) | Facilities estimate | 45,000 |
| 2.9 | Factory acceptance test and inspection | Travel plus labor | 16,000 |
| 2.10 | Initial spares kit | Vendor list | 30,000 |
|  | **Subtotal acquisition** |  | **1,055,400** |
|  | **Total pre-acquisition plus acquisition (Buy)** |  | **1,149,400** |

Note how the purchase price of 850,000 CU is roughly 74 percent of the front-end total for this illustration. The remaining 26 percent consists of costs that would be missing from a price-only comparison.

#### Make Alternative: Analogous Costs

| CBS Code | Element | Basis | Cost (CU) |
| --- | --- | --- | --- |
| 1.1 | Requirements definition | 40 person-days at 480 CU/day | 19,200 |
| 1.2 | Feasibility and design study | 60 person-days at 480 CU/day | 28,800 |
| 1.5 | Prototyping and proof of concept | Materials plus labor | 60,000 |
| 1.6 | Skills and capacity assessment | Labor | 9,600 |
|  | **Subtotal pre-acquisition** |  | **117,600** |
| 2.2 | Engineering and detailed design | 250 person-days at 520 CU/day | 130,000 |
| 2.2 | Components and materials | Bill of materials | 420,000 |
| 2.2 | Fabrication and assembly labor | 300 person-days at 400 CU/day | 120,000 |
| 2.2 | Tooling and fixtures | Estimate | 70,000 |
| 2.5 | Duties on imported components | Assumed 5 percent of component value | 21,000 |
| 2.4 | Inbound freight | Estimate | 14,000 |
| 2.8 | Site preparation | Facilities estimate | 45,000 |
| 2.9 | Internal testing and commissioning | 60 person-days at 480 CU/day | 28,800 |
| 2.10 | Initial spares | Estimate | 25,000 |
|  | **Subtotal acquisition** |  | **873,800** |
|  | **Total pre-acquisition plus acquisition (Make)** |  | **991,400** |

#### Interpretation

On front-end costs alone, Make appears about 158,000 CU lower (991,400 versus 1,149,400). This partial view must **not** be used as a sourcing decision, because it excludes implementation, operation, maintenance, quality and failure costs, technical risk (for example, the make option's higher schedule and performance uncertainty), and exit costs. The purpose of the example is to demonstrate symmetric, structured front-end costing, not to conclude the decision.

**Applying uncertainty:** the Make alternative's engineering estimate (130,000 CU) carries higher uncertainty than the vendor quote. If a three-point estimate gives $O = 100{,}000$, $M = 130{,}000$, $P = 220{,}000$:

$$E = \frac{100{,}000 + 4(130{,}000) + 220{,}000}{6} = 140{,}000$$

which raises the expected engineering cost by 10,000 CU relative to the most likely value. This asymmetry (skew toward overruns) is common in development estimates.

---

### Implementation Example: Acquisition Cost Model in Python

The following sketch computes landed cost and front-end totals per alternative from a structured dataset keyed by CBS code. Values are illustrative.

```python
import pandas as pd

rows = [
    # alt,   code,   element,                       amount
    ("Buy",  "1.1", "Requirements definition",       19200),
    ("Buy",  "1.5", "Supplier evaluation",           26000),
    ("Buy",  "1.6", "Due diligence",                 14000),
    ("Buy",  "2.1", "Machine purchase price",       850000),
    ("Buy",  "2.4", "Freight and handling",          38000),
    ("Buy",  "2.5", "Duties and taxes",              51000),
    ("Buy",  "2.6", "Transit insurance",              3400),
    ("Make", "1.1", "Requirements definition",       19200),
    ("Make", "1.5", "Prototyping and PoC",           60000),
    ("Make", "2.2", "Engineering and build",        740000),
    ("Make", "2.5", "Duties on components",          21000),
]
df = pd.DataFrame(rows, columns=["alt", "code", "element", "amount"])

# Phase derived from the CBS code prefix
df["phase"] = df["code"].str.split(".").str[0].map({"1": "Pre-acquisition", "2": "Acquisition"})

summary = df.pivot_table(index="alt", columns="phase", values="amount",
                         aggfunc="sum", fill_value=0)
summary["Total"] = summary.sum(axis=1)
print(summary)

# Landed cost per unit for the purchased item
qty = 1
landed = df[(df.alt == "Buy") & (df.code.isin(["2.1", "2.4", "2.5", "2.6"]))]["amount"].sum()
print("Landed cost per unit:", landed / qty)
```

**Output**



```
phase  Acquisition  Pre-acquisition    Total
alt
Buy        942400            59200  1001600
Make       761000            79200   840200
Landed cost per unit: 942400.0
```

The output reflects only the subset of rows in the code sample, not the full worked example above. Actual results depend on the dataset supplied.

---

### Risk and Uncertainty in Front-End Costs

| Risk | Effect on Cost | Mitigation |
| --- | --- | --- |
| Scope creep in requirements | Rising pre-acquisition effort and later change orders | Requirements baseline and change control |
| Supplier bid variability | Wide price dispersion | Standardized bid templates, clarification rounds |
| Currency movement | Changes in landed cost | Hedging, price-in-local-currency clauses |
| Tariff and regulatory change | Duty and compliance cost shifts | Scenario analysis, contractual pass-through clauses |
| Long lead times | Interim costs and price escalation | Early ordering, framework agreements |
| Incomplete supplier quote | Buyer absorbs omitted items | Detailed scope-of-supply checklist |
| Failed sourcing event | Repeated sourcing cost | Better market analysis and pre-qualification |
| Sunk cost bias | Continuing an unfavorable path due to money already spent | Formal stage-gate decisions on forward-looking cost only |

For high-value acquisitions, run **sensitivity analysis** on price, exchange rate, duty rate, and lead time, and consider **Monte Carlo simulation** across three-point estimates for major elements to obtain a cost distribution instead of a single point.

---

### Governance, Data, and Best Practices

#### Data Sources

- Procurement systems (purchase orders, contracts, vendor master)
- ERP general ledger (mapping CBS codes to accounts)
- Timesheets and resource management data for internal labor
- Supplier quotes and RFP responses
- Logistics and customs documentation
- Legal and finance records for advisory and financing costs

#### Best Practices

1. **Use a standard scope-of-supply checklist** so that all suppliers quote to the same scope, and so buyer-side additions are visible.
2. **Track internal effort deliberately.** Without timesheets or estimates, sourcing labor is invisible.
3. **Cost every alternative symmetrically**, including the make option and the status-quo option.
4. **Separate one-time from recurring elements** in bundled offers, and reclassify implementation items into the correct CBS branch.
5. **Document boundary assumptions** (where acquisition ends, Incoterms, price validity, currency, escalation).
6. **Convert to present value** when routes differ in payment timing.
7. **Reconcile to actuals** after acquisition and compare estimate to actual by CBS element to improve future estimating.
8. **Record contractual commitments** that drive later costs (escalation, minimum volumes, exit fees).

#### Anti-Patterns

| Anti-Pattern | Consequence |
| --- | --- |
| Comparing only invoice prices | Understates true acquisition cost and biases against high-quality or complete offers |
| Ignoring internal sourcing labor | Undervalues the cost of complex sourcing processes |
| Counting sunk pre-acquisition costs in the forward comparison | Distorts the decision |
| Leaving bundled implementation in acquisition | Blurs phase comparisons and obscures cost drivers |
| Treating duties and non-recoverable taxes as "someone else's cost" | Underestimates landed cost |
| Using different boundaries per alternative | Structurally biased comparison |
| Skipping the make alternative's front-end costs | Makes in-house options look artificially cheap |

---

### Relationship to Make-or-Buy Analysis

Pre-acquisition and acquisition costs are where the **structural asymmetry** between make and buy alternatives is most visible:

| Aspect | Make | Buy |
| --- | --- | --- |
| Nature of front-end effort | Design, prototyping, capability building | Market search, evaluation, contracting |
| Price certainty | Lower (estimate-based) | Higher (quote-based) |
| Timing | Costs spread over development | Costs concentrated at contract and delivery |
| Hidden costs | Opportunity cost of internal staff and capacity | Buyer-side logistics, taxes, and legal costs |
| Flexibility retained | High (control over design) | Lower (dependent on supplier terms) |
| Key risk | Technical and schedule overrun | Supplier failure, lock-in, price escalation |

In a **relevant-cost** make-or-buy analysis, only costs that differ between alternatives influence the decision. Front-end costs shared by both alternatives (for example, a common requirements study) can be excluded from the differential, but should remain in the CBS so the total TCO is complete.

$$\Delta C_{acq} = C_{acq,make} - C_{acq,buy}$$

This differential is one input to the broader lifecycle comparison and is not decision-sufficient alone.

---

### Conclusion

Pre-acquisition and acquisition costs form the front end of the TCO model and contain both the most visible figure (the purchase price) and many of the most commonly omitted costs (internal sourcing labor, legal and due diligence, landed-cost components, site preparation, and financing). Rigorous treatment requires clear phase boundaries, symmetric costing of all alternatives including the make option, conversion of quotes into landed cost, correct handling of sunk costs, explicit treatment of currency, escalation, and financing structure, and traceable mapping to the CBS and the general ledger. Because this phase also locks in contractual terms that shape later operation and exit costs, its documentation quality directly affects the reliability of the entire TCO analysis. Actual cost behavior, accounting treatment, tax and duty rates, and Incoterms implications vary by jurisdiction, industry, and contract, and should be verified for each case.

**Next Steps**

- Build a standard front-end CBS template with dictionary definitions for the pre-acquisition and acquisition branches.
- Create a scope-of-supply and landed-cost checklist for supplier quote normalization.
- Calibrate parametric ratios (sourcing effort, freight, duties) from your own procurement history.
- Extend the model with sensitivity and Monte Carlo analysis on price, exchange rate, and lead time.

**Related Topics**

- Implementation and Transition Costs
- Operation, Maintenance, and Support Costs
- Retirement, Exit, and Switching Costs
- Landed cost and Incoterms analysis
- Sunk cost versus relevant cost analysis
- Supplier evaluation and scoring models
- Lease-versus-buy and financing analysis
- Net present value and discount rate selection
- Cost estimating methods (bottom-up, analogous, parametric)
- Sensitivity analysis and Monte Carlo simulation in TCO