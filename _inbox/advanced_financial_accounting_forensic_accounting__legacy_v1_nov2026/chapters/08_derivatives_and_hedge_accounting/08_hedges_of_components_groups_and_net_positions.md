## Hedges of Components, Groups, and Net Positions


### Scope and Foundations

Hedge accounting normally matches one hedging instrument to one whole hedged item. Real treasury and risk management practice rarely works that way. Entities hedge **parts** of items (a benchmark interest rate, a crude-oil price embedded in a jet-fuel contract, the bottom CU 400 million of a loan book), **collections** of items managed as one exposure, and **net exposures** left after offsetting sales and purchases. The standards allow this, but only if the designation is eligible, documented, measurable, and consistent with the entity's risk management strategy.

**Key concepts refresher**

- **Hedged item:** the exposure being hedged (a recognised asset or liability, firm commitment, highly probable forecast transaction, or net investment in a foreign operation).
- **Hedging instrument:** the derivative, or in limited cases a non-derivative, designated to offset changes in the hedged item.
- **Fair value hedge:** hedges exposure to changes in the fair value of a recognised item or firm commitment. Both legs go through profit or loss, and the hedged item's carrying amount receives a basis adjustment.
- **Cash flow hedge:** hedges variability in future cash flows. The effective portion is deferred in other comprehensive income (OCI) and later reclassified to profit or loss when the hedged cash flows affect earnings.
- **Hedge ratio:** the relationship between the quantity of hedging instrument and the quantity of hedged item.
- **Effectiveness / economic relationship:** the extent to which the instrument and the hedged item move in offsetting directions because of the hedged risk.

**Authoritative sources mapped to this topic**

| Source | Relevance |
| --- | --- |
| IFRS 9, 6.3.4 | Aggregated exposures (exposure plus derivative) as hedged item |
| IFRS 9, 6.3.6 | Only external-party items are eligible, with an intragroup foreign currency (FX) exception |
| IFRS 9, 6.3.7 and B6.3.7–B6.3.25 | Components of an item: risk components, selected cash flows, nominal components (proportion or layer) |
| IFRS 9, 6.6.1–6.6.6 and B6.6.1–B6.6.16 | Groups of items, net positions, presentation, nil net positions |
| IFRS 9, 6.1.3 and IAS 39 AG114–AG132 | Optional continued use of IAS 39 portfolio fair value hedge of interest rate risk |
| IFRS 7, 21A–24F | Hedge accounting disclosures |
| ASC 815-20-25 (including 25-12 and 25-15) | Eligibility of hedged items, portfolios, similar assets, and shared risk exposure |
| ASU 2017-12 | Contractually specified components for nonfinancial items, partial-term hedges, simplified effectiveness |
| ASU 2022-01 | Portfolio layer method for fair value hedges of closed portfolios |
| ASC 815-25, 815-30 | Fair value and cash flow hedge mechanics and presentation |

[Unverified] Specific paragraph numbers are given from the structure of the standards and codification, and should be confirmed against the current text before being cited in work papers. Behavior can vary by jurisdiction, adopted standard version, and entity facts.

### Why Designation Granularity Matters

- **Alignment with risk management:** IFRS 9 deliberately ties hedge accounting to the entity's actual risk management objective. If treasury hedges only the benchmark rate component or only the net USD exposure, accounting should be able to mirror that.
- **Ineffectiveness control:** hedging a component the instrument actually tracks (for example Brent for a Brent swap) reduces noise from unrelated price drivers such as the refining premium.
- **Operational feasibility:** large entities cannot designate thousands of micro-exposures one by one. Group and portfolio designation makes hedge accounting practical.
- **Earnings volatility and abuse potential:** every flexibility (components, layers, nets) creates judgement and opportunity for earnings management, which is why this topic matters for forensic review.

### Hedges of Components

#### Types of Components

| Component type | Description | Typical example |
| --- | --- | --- |
| Risk component | Changes in fair value or cash flows attributable to one specific risk | Benchmark rate in a floating-rate loan; Brent in a jet fuel price |
| Contractually specified component | Component explicitly identified in the contract's pricing formula | Price = Brent + fixed premium |
| Non-contractually specified component | Component implied by market structure but not written in the contract | Crude oil embedded in a refined product price |
| Proportion of nominal amount | A fixed percentage of an item | 60% of a bond |
| Layer component | Specified part of an amount, defined from the top or bottom | Bottom CU 400m of a CU 1,000m loan portfolio |
| Selected contractual cash flows | Specified cash flows from an instrument | Interest cash flows only, not principal |
| Partial-term | Hedge covers only part of an item's life | 3 years of a 7-year bond |

#### IFRS 9 Eligibility Criteria

1. **Risk components** (6.3.7(a)) qualify only if, based on an assessment within the context of the particular market structure, the component is **separately identifiable** and **reliably measurable**.
2. **Contractually specified risk components** are usually easiest to support because the contract itself isolates the component.
3. **Non-contractually specified components** are allowed (a major change from IAS 39 for nonfinancial items) but require evidence from market structure. For example, crude oil may be a separately identifiable and measurable driver of jet fuel prices, supported by pricing history and supply-chain structure.
4. **A component can be any combination of risk components** and does not need to be the largest or most correlated driver.
5. **Layer components** are permitted for both fair value and cash flow hedges, with a restriction: a layer that includes a prepayment option cannot be designated in a fair value hedge if the prepayment option's fair value is affected by changes in the hedged risk, unless the designated layer includes the effect of the related prepayment option when measuring the hedged item's fair value change.
6. **Inflation** may be a hedgeable component only if contractually specified, or if it is separately identifiable and reliably measurable in the market structure.
7. **Credit risk and benchmark rate** components of financial items are eligible when the same two tests are met.

**IBOR reform relief (background):** the IASB's reform amendments introduced a rebuttable presumption that a non-contractually specified benchmark rate component is separately identifiable when designated. A relief allowed an alternative benchmark rate to be designated as a non-contractually specified risk component for a limited period. In US GAAP, ASC 848 provided parallel optional expedients.

#### US GAAP Eligibility Criteria

| Item type | Permitted hedged risk (current rules) |
| --- | --- |
| Financial items | Specific risks: benchmark interest rate, FX, credit risk, or overall changes |
| Nonfinancial items | FX risk, or overall changes in price, **or** a contractually specified component (post-ASU 2017-12) |
| Benchmark interest rates | Treasury rate, SOFR-based overnight index swap (OIS) rate, Fed Funds effective swap rate, Securities Industry and Financial Markets Association (SIFMA) Municipal Swap Rate, and others as updated by the FASB |

The key difference is that **US GAAP does not permit non-contractually specified components for nonfinancial items**. A US reporting entity buying jet fuel on a jet index cannot designate crude as the hedged risk component, whereas an IFRS reporter can, if separately identifiable and reliably measurable. Partial-term hedges are also available in US GAAP after ASU 2017-12 [Unverified paragraph reference: ASC 815-25-35 and 815-20-25-12].

**Example A: Contractually specified component (cash flow hedge, jet fuel)**

An airline forecasts the purchase of 100,000 barrels of jet fuel in month 3. The supply contract prices fuel at **Brent + 12.00 per barrel** (the 12.00 premium is fixed). Treasury enters a Brent swap, paying a fixed price of 80.00 and receiving floating Brent, on 100,000 barrels. The hedged item is the Brent component (contractually specified). Discounting and time value are ignored for simplicity.

| Month-end | Cumulative swap fair value |
| --- | --- |
| 1 | 300,000 |
| 2 | 700,000 |
| 3 (Brent = 90.00) | 1,000,000 |

```text
Month 1:  Dr Derivative asset            300,000
             Cr OCI - cash flow hedge reserve        300,000
Month 2:  Dr Derivative asset            400,000
             Cr OCI - cash flow hedge reserve        400,000
Month 3:  Dr Derivative asset            300,000
             Cr OCI - cash flow hedge reserve        300,000
          Dr Cash                      1,000,000
             Cr Derivative asset                   1,000,000
          Dr Inventory (fuel)         10,200,000    (100,000 x (90 + 12))
             Cr Cash                              10,200,000
IFRS 9 basis adjustment (cash flow hedge of a non-financial item):
          Dr Cash flow hedge reserve   1,000,000
             Cr Inventory                          1,000,000
```

**Output**

- IFRS 9: inventory carried at 9,200,000, equal to 100,000 x (80 + 12), the hedged cost.
- US GAAP: no basis adjustment. The 1,000,000 stays in accumulated OCI and is reclassified into cost of goods sold (COGS) when the fuel cost affects earnings, so the net P&L cost is also 9,200,000.

**Example B: Non-contractually specified component and the lower-of test (IFRS 9)**

Assume the same purchase, but the contract price is indexed to a jet kerosene benchmark rather than Brent. The entity designates the **crude (Brent) component** as hedged risk and supports it with market-structure evidence. The hedged item is measured with a hypothetical derivative.

The cash flow hedge reserve (CFHR) at each date is the lower, in absolute amount, of (i) the cumulative gain or loss on the hedging instrument and (ii) the cumulative change in fair value of the hedged item (present value basis), when both move in the same direction:

$$CFHR_t = \min\left(\left|\sum_{k \le t}\Delta FV^{instr}_k\right|,\ \left|\sum_{k \le t}\Delta PV^{hyp}_k\right|\right)$$

| Period | Cumulative swap | Cumulative hypothetical | CFHR (lower) | OCI movement | P&L ineffectiveness |
| --- | --- | --- | --- | --- | --- |
| 1 | 600,000 | 580,000 | 580,000 | 580,000 | +20,000 |
| 2 | 900,000 | 950,000 | 900,000 | 320,000 | −20,000 |

**Output:** period 1 shows overhedge ineffectiveness of 20,000 in P&L. By period 2 the swap is the lower amount, so the cumulative P&L ineffectiveness reverses to nil (cumulative swap 900,000 minus CFHR 900,000).

[Inference] In US GAAP, post-ASU 2017-12, the entire change in fair value of the hedging instrument included in the effectiveness assessment is recorded in OCI and no separate ineffectiveness is measured and recognised, so no P&L ineffectiveness line appears.

#### Layers and Proportions

- A **proportion** (for example, 60% of every payment) preserves the profile of the whole item.
- A **layer** (for example, the first CU 400m of expected interest receipts) isolates a stable base of volume. Layers are common for prepayable loans, deposits, and recurring forecast sales because the bottom layer is unlikely to run off.
- For cash flow hedges, designating a bottom layer of forecast volume lets the hedge relationship survive even if total volume falls moderately short.
- For fair value hedges, the prepayment-option restriction in IFRS 9 and the closed-portfolio tests in US GAAP (see the portfolio section below) are the key constraints.

### Hedges of Groups of Items

#### IFRS 9 Conditions (6.6.1)

A group of items, including a group that forms a net position, is an eligible hedged item only if:

1. **Each item (or component) in the group is individually eligible** as a hedged item.
2. **The items are managed together on a group basis** for risk management purposes. Evidence includes management reporting, limits, and hedging policy set at group level rather than item by item.
3. **For a cash flow hedge of a group whose variabilities are not expected to be approximately proportional** to the group's overall variability (so offsetting risk positions arise): the hedge must be of **FX risk only**, and the designation must specify the **reporting period** in which the forecast transactions are expected to affect profit or loss, plus their **nature and volume**.

**Proportionality principle:** where the hedged items respond to the hedged risk in a similar proportion, the group can be treated as one exposure. IFRS 9 sets **no numeric threshold**. Entities usually adopt an internal tolerance and document it.

#### Aggregated Exposures (6.3.4)

An exposure combined with a derivative can itself be designated as the hedged item. For example, a forecast commodity purchase in USD (functional currency EUR) is first hedged for commodity price with a swap. The combined position (forecast purchase plus swap) is then hedged for FX risk, and the **aggregated exposure** is the hedged item. Hedge documentation must clearly identify both layers and avoid double-counting.

#### Intragroup Rules (6.3.6)

Only items with parties external to the reporting entity qualify. Exceptions exist for the FX risk of intragroup monetary items where gains and losses are not fully eliminated on consolidation, and for FX risk of highly probable forecast intragroup transactions in consolidated statements. Group treasury centres frequently rely on these exceptions, so documentation must show that the exposure is genuinely not eliminated.

#### US GAAP Group Rules

- **Fair value hedges of portfolios:** the hedged items must be **similar** (ASC 815-20-25-12 and related guidance). Similarity is met if the fair value change attributable to the hedged risk for each item is expected to be approximately proportional to the group's overall change. After ASU 2017-12, an entity may treat a portfolio as similar when each item's fair value change is expected to be **within 10%** of the portfolio's change [Unverified exact paragraph reference].
- **Cash flow hedges of groups:** the forecast transactions must **share the same risk exposure** designated as hedged (ASC 815-20-25-15).

**Example C: Proportionality test for a fair value hedge group**

A portfolio of three fixed-rate bonds is exposed to benchmark rate risk. A +100 bp parallel shift is approximated using duration (convexity ignored).

| Item | Par (CU m) | Duration | ΔFV (CU m) | ΔFV / Par |
| --- | --- | --- | --- | --- |
| A | 40 | 4.0 | 1.60 | 4.00% |
| B | 30 | 4.2 | 1.26 | 4.20% |
| C | 30 | 7.5 | 2.25 | 7.50% |
| Group | 100 | n/a | 5.11 | 5.11% |

For item $i$, the proportionality ratio is:

$$\rho_i = \frac{\Delta FV_i / P_i}{\Delta FV_G / P_G}$$

- A: 4.00 / 5.11 = 78.3%; B: 4.20 / 5.11 = 82.2%; C: 7.50 / 5.11 = 146.8%.
- Under a 10% tolerance, none passes. The portfolio is not a single similar group.

Re-segment by duration bucket: A + B form one group (par 70, ΔFV 2.86, 4.086%).

- A: 4.00 / 4.086 = 97.9%; B: 4.20 / 4.086 = 102.8%. Both pass.
- C is hedged separately.

**Output:** two hedge relationships (A+B, and C) rather than one blended relationship.

#### Group Changes Over Time

- If an item leaves the group (sale, prepayment, default), the hedge relationship must be partially discontinued or rebalanced for the portion no longer hedged.
- In a fair value hedge of a group, hedged item gains and losses are allocated to individual items for measurement, and the basis adjustment is tracked accordingly under IFRS 9.
- Entities should document how membership changes are handled before they occur.

### Hedges of Net Positions

A **net position** arises when assets and liabilities, or forecast inflows and outflows, in the same currency or risk offset one another. Hedging only the residual avoids paying for hedges on exposures that already offset economically.

$$N_t = \sum_{i} R_{i,t} - \sum_{j} C_{j,t}, \qquad H_t \le |N_t|$$

Here $R_{i,t}$ are forecast inflows, $C_{j,t}$ are forecast outflows, and $H_t$ is the hedged amount. The hedged amount should not exceed the expected net exposure.

#### IFRS 9 Treatment

- **Eligibility:** a net position is an eligible hedged item if the group conditions above are met. For cash flow hedges where positions offset, only **FX risk** qualifies and the designation must specify period, nature, and volume.
- **Presentation (6.6.2):** for a hedge of a net position whose hedged risk affects different line items, hedging gains and losses are presented in a **separate line** in profit or loss. Revenue and cost of sales remain unaffected by the hedge.
- **Nil net positions (6.6.6):** an entity may designate a nil net position (items that fully offset the managed risk) in a hedging relationship **without a hedging instrument**, but only when all of the following hold: the hedge is part of a **rolling net risk hedging strategy** in which new positions of the same type are routinely hedged; the net position changes in size and is hedged with eligible instruments when it is not nil; hedge accounting is normally applied to such net positions when not nil; and not applying hedge accounting to the nil position would produce inconsistent accounting outcomes.
- **Forecast no longer expected:** amounts in the CFHR that relate to forecast transactions no longer expected to occur are reclassified to profit or loss immediately (IFRS 9, 6.5.12).

**Example D: Net FX cash flow hedge (IFRS 9)**

Functional currency: EUR. Forecast USD sales in Q2 are USD 10,000,000 and forecast USD purchases in Q2 are USD 6,000,000, giving a net long position of **USD 4,000,000**. Treasury sells USD 4,000,000 forward at **1.10 USD per EUR** and designates the net position as the hedged item, specifying period (Q2), nature (net USD sales over purchases), and volume. At settlement the spot rate is **1.20 USD per EUR**.

$$G = \frac{4{,}000{,}000}{1.10} - \frac{4{,}000{,}000}{1.20} \approx 3{,}636{,}364 - 3{,}333{,}333 = 303{,}031$$

| Line | EUR |
| --- | --- |
| Revenue (USD 10,000,000 / 1.20) | 8,333,333 |
| Purchases (USD 6,000,000 / 1.20) | (5,000,000) |
| Net operating position | 3,333,333 |
| Hedging gain (separate line, reclassified from CFHR) | ≈ 303,030 |
| Effective net result | ≈ 3,636,363 (= USD 4,000,000 at 1.10) |

```text
Settlement:  Dr Cash                      ≈303,030
                Cr Derivative asset                      ≈303,030
Reclass:     Dr Cash flow hedge reserve   ≈303,030
                Cr P&L - hedging gain on net FX position ≈303,030 (separate line)
```

**Output:** the USD 4m net exposure is locked at 1.10, and revenue and COGS remain at spot-based amounts. Simplification: real settlements require timing allocation between sales and purchase dates and handling of forward points, which depend on how the forward element or cost of hedging is designated.

#### US GAAP Treatment

[Inference] ASC 815 does not provide an equivalent of IFRS 9's net-position designation for cash flow hedges of offsetting forecast transactions. Practice generally designates **gross** forecast transactions (for example USD 4m of the USD 10m forecast sales, as a specified portion or the first tranche) and leaves the offsetting purchases unhedged.

Under the gross-designation approach in Example D, revenue would be 6,000,000 / 1.20 + 4,000,000 / 1.10 = 5,000,000 + 3,636,364 = 8,636,364, with the hedge gain presented in the **same income statement line as the hedged item** (revenue). This is the opposite of IFRS 9's separate-line presentation for net hedges.

#### Net Investment Hedges

A net investment in a foreign operation (net assets) is itself a net position, and hedging it with a derivative or non-derivative financial liability is permitted under both frameworks (IFRS 9, 6.5.13; ASC 815-35). Effective gains and losses accumulate in OCI (the foreign currency translation reserve or cumulative translation adjustment) until disposal or partial disposal.

### Portfolio and Layer Hedging of Interest Rate Risk

#### IFRS: Portfolio Fair Value Hedge of Interest Rate Risk (IAS 39 Option)

IFRS 9 (6.1.3) lets an entity continue to apply the IAS 39 portfolio fair value hedge of interest rate risk (IAS 39, 81A, 89A, AG114–AG132) in place of IFRS 9 for that type of hedge. Key mechanics:

1. Assets or liabilities are grouped into **repricing time buckets** based on expected, not contractual, repricing dates.
2. The hedged item is a **currency amount** (for example CU 400m) designated from the portfolio and not individual items.
3. Fair value changes of the hedged amount are recognised in a **separate line item** on the balance sheet and subsequently derecognised when the relevant bucket items are derecognised or repriced.

[Unverified] The IASB's Dynamic Risk Management (DRM) project aims to replace this carve-out with a model aligned with how banks manage interest rate risk. Its current status and effective dates should be confirmed before relying on it.

#### US GAAP: Portfolio Layer Method (ASU 2022-01)

For a **closed portfolio** of prepayable financial assets (or beneficial interests), an entity may designate a **layer** (the portion expected to remain outstanding) as the hedged item in a fair value hedge. ASU 2022-01 extended the earlier "last-of-layer" method to allow multiple layers and a broader set of financial assets. The basis adjustment is tracked at the **portfolio layer level** and is not allocated to individual assets [Unverified paragraph references: ASC 815-20-25-12A and 815-25-35]. A key constraint is that the layer must be expected to remain outstanding for the hedged term:

$$L \le \min_{t \in [0,T]} \hat{B}_t$$

where $\hat{B}_t$ is the expected portfolio balance at time $t$ under a conservative prepayment assumption, and $L$ is the designated layer.

**Example E: Portfolio layer hedge and breach**

A closed portfolio of CU 1,000m of fixed-rate prepayable loans is hedged with a pay-fixed swap (notional CU 400m) against benchmark rate risk. The conservative expected balance at hedge end is CU 520m, which exceeds the CU 400m layer, so the designation is supported. Rates then rise 100 bp.

| Item | ΔFV attributable to benchmark rate (CU m) |
| --- | --- |
| Hedged layer (loans) | −9.0 |
| Swap | +9.4 |

```text
Dr Derivative asset                     9.4m
   Cr P&L - gain on derivative                   9.4m
Dr P&L - loss on hedged loans           9.0m
   Cr Basis adjustment (portfolio layer)         9.0m
Net P&L effect (ineffectiveness):  +0.4m
```

Later, the portfolio balance falls to CU 380m, below the CU 400m layer, so a **breach of 20m (5% of the layer)** occurs. [Unverified exact paragraph] The related share of the basis adjustment (5% x 9.0 = 0.45m) is recognised in earnings, and the hedge is partially dedesignated for the breached portion.

**Output:** ineffectiveness of +0.4m recognised in P&L, plus 0.45m of basis adjustment released at breach.

(svg_diagram) The following figure shows the layer concept and the breach condition.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" role="img" aria-labelledby="t d">
<title id="t">Last-of-Layer Hedge of a Closed Portfolio (svg_diagram)</title>
<desc id="d">Expected run-off of a closed loan portfolio with a hedged bottom layer and a stress path that breaches the layer.</desc>
<rect x="0" y="0" width="700" height="380" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Last-of-Layer Hedge of a Closed Portfolio (svg_diagram)</text>
<line x1="60" y1="320" x2="600" y2="320" stroke="#333333" stroke-width="2" />
<line x1="60" y1="40" x2="60" y2="320" stroke="#333333" stroke-width="2" />
<text x="330" y="352" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Time (hedge term, 0 to T)</text>
<text x="18" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333" transform="rotate(-90 18 180)">Portfolio balance (CU m)</text>
<polygon points="60,40 580,174 580,320 60,320" fill="#dbeafe" stroke="#2563eb" stroke-width="2" />
<rect x="60" y="208" width="520" height="112" fill="#fde68a" stroke="#b45309" stroke-width="2" />
<line x1="60" y1="40" x2="580" y2="214" stroke="#dc2626" stroke-width="2" stroke-dasharray="8 5" />
<text x="320" y="268" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#78350f">Hedged layer: CU 400m</text>
<text x="250" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1e3a8a">Unhedged top layer (prepayment run-off)</text>
<text x="598" y="180" font-family="sans-serif" font-size="11" fill="#1e3a8a">Base case: 520</text>
<text x="598" y="224" font-family="sans-serif" font-size="11" fill="#dc2626">Stress: 380</text>
<text x="598" y="214" font-family="sans-serif" font-size="11" fill="#b45309">Layer: 400</text>
<text x="66" y="56" font-family="sans-serif" font-size="11" fill="#111111">1,000</text>
<text x="340" y="302" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">Breach occurs when the stress path falls below the top of the hedged layer</text>
</svg>

### Decision Logic for Designation

```mermaid
flowchart TD
    A["Exposure identified in risk management strategy"] --> B{"Whole item or part of item?"}
    B -->|"Whole item"| C["Check item eligibility: external party, highly probable if forecast, measurable"]
    B -->|"Part of item"| D{"Type of part"}
    D -->|"Risk component"| E{"Separately identifiable and reliably measurable (IFRS) or contractually specified or financial item (US GAAP)?"}
    E -->|"Yes"| F["Eligible component"]
    E -->|"No"| G["Designate the whole item instead"]
    D -->|"Layer or proportion"| H{"Fair value hedge with prepayment option affected by hedged risk?"}
    H -->|"Yes"| I["Include option effect in measurement or use portfolio layer approach"]
    H -->|"No"| F
    D -->|"Selected cash flows or partial term"| F
    B -->|"Group of items"| J{"Items individually eligible and managed together?"}
    J -->|"No"| K["Hedge items individually"]
    J -->|"Yes"| L{"Offsetting positions to be netted?"}
    L -->|"No"| M["Test proportional sensitivity: IFRS approximately proportional, US GAAP 10 percent tolerance"]
    L -->|"Yes"| N{"Framework"}
    N -->|"IFRS 9"| O["Net allowed: FX only for non-proportional cash flow hedge; specify period, nature, volume; separate P and L line"]
    N -->|"US GAAP"| P["Net designation generally unavailable: designate gross portion or layer"]
```

### IFRS 9 and US GAAP Comparison

| Topic | IFRS 9 | US GAAP (ASC 815) |
| --- | --- | --- |
| Risk component, financial items | Allowed if separately identifiable and reliably measurable | Allowed for specified risks (benchmark rate, FX, credit) |
| Risk component, nonfinancial items | Contractual or non-contractual, if identifiable and measurable | FX, overall price, or contractually specified component only |
| Layer or proportion | Allowed; prepayment option restriction in fair value hedges | Allowed; portfolio layer method for closed portfolios |
| Group designation | Managed together on a group basis; proportionality | Similar assets (10% tolerance option); same risk exposure for cash flow hedges |
| Net position | Allowed (FX only when cash flow variabilities not proportional) | Generally not available for offsetting forecast transactions |
| Nil net position | Allowed under strict conditions (6.6.6) | No direct equivalent |
| Presentation of net hedge gains and losses | Separate line (6.6.2) | Same line as hedged item |
| Basis adjustment, non-financial cash flow hedge | Required (6.5.11) | Not applied; amounts reclassify from AOCI when earnings are affected |
| Ineffectiveness measurement | Measured via lower-of test for cash flow hedges | Not separately measured after ASU 2017-12 |
| Hedge ratio | Must reflect actual quantities used; no deliberate imbalance to obtain accounting outcome (6.4.1(c)) | Documented effectiveness assessment; quantitative or qualitative methods permitted |
| Disclosures | IFRS 7 (strategy, amounts, timing, effects, and reserve reconciliation) | ASC 815-10-50 (objectives, fair values, income statement and AOCI effects) |

### Effectiveness, Hedge Ratio, and Rebalancing

IFRS 9 replaced the 80–125% quantitative bright line with three requirements: an **economic relationship**, credit risk that **does not dominate** value changes, and a **hedge ratio** consistent with actual quantities used. For components, groups, and nets:

- **Economic relationship:** for components, evaluate the relationship between the component's value changes and the instrument. For groups, evaluate at the level of the designated group exposure.
- **Hedge ratio:**

$$HR = \frac{Q_{instrument}}{Q_{hedged\ item}}$$

- **Rebalancing (6.5.5):** if the relationship remains valid but the ratio drifts, adjust the quantity of hedged item or instrument without discontinuing. Voluntary discontinuation is not allowed while the risk management objective is unchanged.
- **Typical sources of ineffectiveness:** basis differences between a non-contractual component and the instrument, timing mismatch in nets, credit spread effects, prepayment variance in layers, and counterparty credit risk.

### Forensic Accounting Perspective

Components, groups, and nets add judgement, and judgement creates opportunity for manipulation or error. Typical red flags and tests:

| Red flag | Possible scheme or error | Forensic test |
| --- | --- | --- |
| Hedge documentation dated after the trade or reporting date | Retroactive designation to capture favourable movements | Compare treasury management system timestamps, file metadata, and approval emails to documentation dates |
| Component designated without market evidence | Choosing a component that produces favourable deferral | Obtain pricing history and contracts; test correlation and market-structure support |
| Sum of designated hedges exceeds net forecast exposure | Over-hedge or double-hedging (net and gross designations on the same exposure) | Reconcile the exposure ledger by period to the sum of designations across all relationships |
| Forecast volumes consistently missed but OCI balances remain | Deferral of losses on transactions no longer expected | Back-test forecast versus actual; test for immediate reclassification under 6.5.12 |
| Clusters of dedesignation and redesignation near period ends | Cherry-picking: realise gains, defer losses | Count and timing analysis of dedesignations; compare with realised P&L effects |
| Deliberately unbalanced hedge ratio | Creating ineffectiveness or deferral for an accounting outcome | Compare ratio with risk management policy; test against 6.4.1(c) |
| Stale prepayment assumptions in layer hedges | Ignored breach, overstated basis adjustment | Compare modelled run-off with actual run-off; roll forward the basis adjustment |
| Nil net position designations without a rolling strategy | Misuse of 6.6.6 | Verify all four conditions with evidence of routine hedging of the same position type |
| Hedge gains in revenue or COGS for an IFRS net hedge | Margin presentation distortion | Map general ledger accounts to financial statement lines; check for separate-line presentation |
| CFHR roll-forward does not reconcile | Errors or concealed items | Opening + OCI additions − reclassifications ± basis adjustments = closing |

**Forensic procedures (summary)**

1. Obtain the risk management policy and treasury mandate. Confirm that each designation reflects an actual, documented strategy.
2. Extract all hedge relationships, notionals, designation dates, and dedesignation events from the treasury system.
3. Rebuild the net exposure by currency and period from the sales and purchase forecast and compare to designated amounts.
4. Re-perform effectiveness and ineffectiveness calculations, including the lower-of test, on a sample.
5. Back-test forecast accuracy and test the "highly probable" assertion with actual outcomes.
6. Reconcile OCI reserves and basis adjustments, and trace reclassifications to profit or loss and to the correct line items.
7. Review disclosures against IFRS 7 or ASC 815-10-50 for completeness and consistency with the accounting.

**Illustrative hypothetical:** a manufacturer designates a USD net position of 4m for Q2, but sales forecasts are routinely overstated and purchase forecasts understated. Actual net exposure is 2m. The excess 2m of hedges is effectively speculative, yet the hedging gains are deferred in OCI and later released into earnings at convenient times. Back-testing and exposure reconciliation reveal the pattern.

[Unverified] Historical enforcement and restatement waves involving derivative accounting (for example, shortcut-method and documentation failures in the mid-2000s, and large financial institution restatements around 2003–2004) are widely reported. Magnitudes and details should be confirmed from primary sources before being cited.

### Common Pitfalls

- Designating a non-contractual component without evidence of market structure.
- Ignoring the prepayment-option restriction on layers in fair value hedges.
- Netting items across different currencies or risks in a single designation.
- Failing to specify period, nature, and volume for an IFRS net cash flow hedge.
- Presenting IFRS net hedge gains and losses within revenue or COGS.
- Applying a US GAAP portfolio layer designation without a documented breach test and stale-assumption review.
- Continuing to defer CFHR amounts when the forecast is no longer expected.
- Double-counting an exposure in both an aggregated exposure designation and a separate hedge.

**Key Points**

- A component is eligible only if it can be isolated and measured reliably. IFRS 9 is broader than US GAAP, especially for nonfinancial items.
- Layers and proportions allow practical hedging of stable volume but carry prepayment and breach risk.
- Groups need individually eligible items, management on a group basis, and approximately proportional sensitivity.
- Net positions are available under IFRS 9 with conditions (FX only for non-proportional cash flow hedges, plus period, nature, and volume). They are generally unavailable under US GAAP, where gross designation is used.
- Presentation differs: IFRS uses a separate line for net hedge results, while US GAAP presents the result in the same line as the hedged item.
- Forensic risk concentrates on timing of designation, exposure reconciliation, forecast reliability, and OCI roll-forwards.

**Conclusion**

Hedging components, groups, and net positions lets accounting follow the way risk is actually managed, but the flexibility depends on strict eligibility tests, contemporaneous documentation, and reliable measurement. For preparers, the central task is aligning designation with the risk management strategy and proving the supporting evidence. For forensic accountants, the same flexibility is where designation timing, exposure double-counting, and deferred OCI balances should be tested first.

**Next Steps**

- IFRS 9 hedge accounting basics: qualifying criteria, discontinuation, and rebalancing
- Cost of hedging: forward elements, foreign currency basis spreads, and time value of options
- Net investment hedges and foreign currency translation reserve recycling
- ASC 815 effectiveness assessment methods (qualitative and quantitative) after ASU 2017-12
- Dynamic Risk Management (DRM) and macro hedging for banks
- Interest rate benchmark reform: IFRS 9 and ASC 848 relief mechanics
- Forensic analytics on derivative portfolios and OCI reserves
- Disclosure review under IFRS 7 and ASC 815-10-50

**Related Topics**

- Hedge accounting for firm commitments and highly probable forecast transactions
- Embedded derivatives and bifurcation
- Fair value measurement of derivatives and credit valuation adjustments
- Earnings management through derivative designation and dedesignation