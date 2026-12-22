## Degrees of Vertical Integration


### Overview

**Vertical integration** is a firm's performance of successive stages of a value chain under its own ownership and administrative control, instead of buying them from independent firms. The **degree** of vertical integration describes how far a firm goes, along several dimensions:

- how many stages it owns,
- what share of each stage's requirement or output stays internal,
- in which direction it integrates, and
- through what form (full ownership, partial equity, or contract).

Integration is a continuum, not a binary choice. Between a one-off purchase on the spot market and a wholly owned internal division there are long-term contracts, quasi-integration, tapered sourcing, joint ventures, and majority stakes.

The topic matters for supply chain architecture because the degree of integration sets the **tier structure**. A *tier* is a supplier's position relative to a focal firm. Tier-1 suppliers sell directly to the focal firm, Tier-2 suppliers sell to Tier-1 suppliers, and so on upstream. Each additional stage the focal firm absorbs removes an external interface, and the tiers beyond it move one position closer to the focal firm. For example, integrating into a Tier-1 module stage promotes the Tier-2 suppliers of that module to Tier-1.

**Key Points**

- Degree is multidimensional. Ownership share, stage coverage, internal sourcing share, and contractual control can each move independently.
- Control and ownership are separable. Contracts, standards, and equity stakes can deliver partial control without full ownership.
- Each step up the spectrum buys more control and hold-up protection, and costs flexibility, market discipline, and capital.
- The efficient degree depends on the transaction (asset specificity, frequency, uncertainty), the firm's capabilities, scale economics, and market conditions. No degree is universally best.
- Degree should be measured explicitly, with indices that fit the question being asked.

### Core Vocabulary

| Term | Meaning |
| --- | --- |
| Backward integration | Integration toward upstream suppliers (making inputs the firm used to buy) |
| Forward integration | Integration toward downstream channels and customers (owning distribution, retail, or service) |
| Breadth (extent) | The number of distinct value chain stages the firm owns |
| Depth (degree) | At a given stage, the share of requirement or output handled internally |
| Form | The ownership or contractual arrangement used (full ownership, joint venture, minority equity, long-term contract) |
| Balance | The match between an upstream unit's output and the internal demand for it |
| Quasi-integration | Partial integration through investment, equity, loans, or asset ownership without full ownership (Blois, 1972; Monteverde and Teece, 1982) |
| Tapered integration | Making part of a requirement internally while buying the remainder externally (Harrigan, 1984) |
| Asset specificity | The degree to which an investment loses value if redeployed outside a particular relationship |
| Hold-up | Opportunistic renegotiation by one party after the other has made a relationship-specific investment (Klein, Crawford, and Alchian, 1978) |
| Double marginalization | The efficiency loss that arises when successive independent firms each add a markup (Spengler, 1950) |
| Governance structure | The institutional arrangement (market, hybrid, or hierarchy) that organizes a transaction (Williamson, 1991) |

### Dimensions of Degree

Harrigan (1984, 1985) decomposes integration strategy into dimensions such as breadth, stages, degree, and form. These dimensions can be combined to describe a firm's actual position.

| Dimension | Question it answers | Typical measure |
| --- | --- | --- |
| Breadth (extent) | How many stages of the chain does the firm own? | Stage coverage ratio |
| Depth (degree) | At each owned stage, how much of the requirement is met internally? | Internal sourcing share |
| Direction | Upstream (backward), downstream (forward), or both? | Stages owned on each side of the focal activity |
| Form | Full ownership, partial equity, or contract? | Equity share, contract duration, control rights |
| Balance | Does internal demand absorb the upstream unit's output? | Share of upstream output transferred internally |
| Selectivity | Is integration applied uniformly or only to chosen components? | Distribution of internal share across inputs |

#### Formal Definitions

Let $N$ be the number of distinguishable stages in the chain and $n_{owned}$ the number the firm owns. For a given input or activity $j$, let $Q_j^{req}$ be the firm's total requirement and $Q_j^{int}$ the part supplied internally. For an upstream unit $u$, let $Q_u$ be its total output and $Q_u^{int}$ the part it delivers to the firm's own downstream units.

$$B=\frac{n_{owned}}{N}\qquad d_j=\frac{Q_j^{int}}{Q_j^{req}}\qquad \beta_u=\frac{Q_u^{int}}{Q_u}$$

Here $B$ is stage coverage, $d_j$ is the degree of integration for input $j$, and $\beta_u$ is the upstream balance ratio.

| Pattern | Degree $d_j$ | Balance $\beta_u$ | Interpretation |
| --- | --- | --- | --- |
| No integration | $0$ | n/a | Pure buying |
| Tapered integration | $0<d_j<1$ | Typically $1$ | Make some, buy the rest |
| Full, balanced integration | $1$ | $1$ | The upstream unit serves only the firm, and the firm buys nothing externally |
| Full, unbalanced integration (excess upstream capacity) | $1$ | $<1$ | The upstream unit also sells to outsiders, possibly competitors |

### The Spectrum of Integration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img">
<title>Spectrum of Governance and Vertical Integration (svg_diagram)</title>
<rect x="0" y="0" width="760" height="300" rx="10" fill="#f8f9fb" stroke="#d0d5dd" />
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1f2937">Spectrum of Governance and Vertical Integration (svg_diagram)</text>
<rect x="21" y="50" width="108" height="70" rx="8" fill="#e0e7ff" stroke="#4f46e5" stroke-width="2" />
<text x="75" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">Spot market</text>
<text x="75" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">(buy)</text>
<rect x="143" y="50" width="108" height="70" rx="8" fill="#dbeafe" stroke="#2563eb" stroke-width="2" />
<text x="197" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">Long-term</text>
<text x="197" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">contract</text>
<rect x="265" y="50" width="108" height="70" rx="8" fill="#dcfce7" stroke="#16a34a" stroke-width="2" />
<text x="319" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">Quasi-</text>
<text x="319" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">integration</text>
<rect x="387" y="50" width="108" height="70" rx="8" fill="#fef9c3" stroke="#ca8a04" stroke-width="2" />
<text x="441" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">Tapered</text>
<text x="441" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">integration</text>
<rect x="509" y="50" width="108" height="70" rx="8" fill="#fed7aa" stroke="#ea580c" stroke-width="2" />
<text x="563" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">Joint venture /</text>
<text x="563" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">majority stake</text>
<rect x="631" y="50" width="108" height="70" rx="8" fill="#fecaca" stroke="#dc2626" stroke-width="2" />
<text x="685" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">Full</text>
<text x="685" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">ownership</text>
<text x="75" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">Price signals</text>
<text x="75" y="155" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">no commitment</text>
<text x="197" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">Fixed terms</text>
<text x="197" y="155" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">no ownership</text>
<text x="319" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">Tooling, equity,</text>
<text x="319" y="155" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">loans, exclusivity</text>
<text x="441" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">Part made,</text>
<text x="441" y="155" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">part bought</text>
<text x="563" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">Shared or</text>
<text x="563" y="155" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">majority control</text>
<text x="685" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">Internal</text>
<text x="685" y="155" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">hierarchy</text>
<text x="380" y="188" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Ownership, administrative control, and committed capital increase</text>
<line x1="21" y1="196" x2="739" y2="196" stroke="#475467" stroke-width="2" marker-end="url(#spA)" />
<text x="380" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Flexibility, price discipline, and incentive intensity increase</text>
<line x1="739" y1="246" x2="21" y2="246" stroke="#475467" stroke-width="2" marker-end="url(#spA)" />
<text x="380" y="282" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#475467">Simplified ordering: real arrangements combine features and do not sit on a single line.</text>
</svg>

#### Characteristics by Governance Mode

Williamson (1991) characterizes market, hybrid, and hierarchy governance by their attributes. The hybrid column covers the quasi-integrated and contractual middle of the spectrum (Menard, 2004).

| Attribute | Market | Hybrid | Hierarchy |
| --- | --- | --- | --- |
| Incentive intensity | High | Medium | Low |
| Administrative control | Low | Medium | High |
| Autonomous adaptation (to price signals) | Strong | Medium | Weak |
| Coordinated adaptation (to joint planning) | Weak | Medium | Strong |
| Typical dispute resolution | Courts, legal contract | Contract with bilateral safeguards and arbitration | Internal hierarchy and fiat |

#### Comparison across the Spectrum

| Mode | Ownership of the supplier | Control over the activity | Capital committed | Hold-up protection | Exit cost |
| --- | --- | --- | --- | --- | --- |
| Spot market | None | Price only | None | None | Very low |
| Short-term contract | None | Contract terms | Low | Low | Low |
| Long-term contract | None | Specified terms, volume, price formulas | Low to moderate | Moderate | Moderate |
| Quasi-integration | None to minority | Moderate through asset ownership and exclusivity | Moderate | Moderate to high | Moderate |
| Tapered integration | Owns the internal part | High for the internal share, market for the rest | Moderate to high | Moderate (credible alternative) | Moderate |
| Joint venture or majority stake | Shared or majority | High | High | High | High |
| Full ownership | 100% | Highest | Highest | Highest (internal) | Highest |

#### Ownership Thresholds

Equity stakes translate into different accounting and control positions. The thresholds below are commonly used reference points, and the actual treatment depends on voting structure, shareholder agreements, and the jurisdiction's accounting and corporate law.

| Equity stake | Typical status | Typical consequence |
| --- | --- | --- |
| Below about 20% | Financial investment, usually no presumption of significant influence | Information or supply rights come from contract, not from ownership |
| About 20% to 50% | Significant influence commonly presumed under IAS 28 and US GAAP (ASC 323) | Equity-method accounting, possible board seat and veto rights |
| Above 50%, or control by other means | Control assessed under IFRS 10 and US GAAP (ASC 810) | Consolidation into the parent's financial statements |
| 100% | Wholly owned subsidiary | Full control and full residual claims |

### Quasi-Integration Mechanisms

Quasi-integration creates some of the benefits of ownership without full integration. Blois (1972) introduced the concept, and Monteverde and Teece (1982) analyzed it in the automotive industry, finding that buyer-owned specific tooling and similar investments were associated with supplier relationships involving greater specific engineering effort.

| Mechanism | What it provides | Typical protection | Main risk |
| --- | --- | --- | --- |
| Long-term contract with price formula and volume commitment | Predictability of price and volume | Reduces renegotiation opportunities | Rigidity if conditions change, enforcement relies on contract completeness |
| Buyer-owned tooling placed at the supplier | Control over a specific asset and an exit option | The buyer can move the tooling to another source | Cost of relocation and requalification |
| Minority equity stake | Information rights, board influence, aligned incentives | Partial alignment and visibility | Possible lock-in and limited control |
| Loans, advances, or guarantees to a supplier | Capital access for the supplier and a financial claim for the buyer | Leverage over the supplier | Credit exposure |
| Exclusivity or dedicated capacity agreements | Assured supply and demand | Prevents diversion of capacity to rivals | Supplier dependence and antitrust sensitivity in some jurisdictions |
| Joint development agreements | Shared technology and IP rules | Governs knowledge sharing | Leakage and disputes over foreground IP |
| Cross-shareholding networks (keiretsu-style) | Stable ties and shared knowledge routines (Dyer, 1996) | Mutual hostage-like exposure | Rigidity, difficulty of rationalizing the supplier base |
| Co-location or supplier parks | Site specificity and short logistics loops | Mutual dependence | Concentration of regional risk |

**Key Points**

- Quasi-integration substitutes for ownership when specific assets are present but full integration would be too costly or too inflexible.
- The buyer may own the specific asset (tooling, test equipment) even when the supplier operates it.
- Each mechanism should be matched to the hazard it addresses, such as hold-up, capacity diversion, or knowledge leakage.

### Tapered Integration

**Tapered integration** (Harrigan, 1984; Parmigiani, 2007) means making part of a requirement internally and buying the rest. It can run backward (making some inputs and buying others) or forward (selling some output through owned channels and the rest through independent ones).

Common reasons include:

- Internal production provides cost and quality transparency that strengthens negotiation with external suppliers.
- External suppliers absorb demand peaks and provide access to specialized technology.
- Each source is a credible alternative to the other, which reduces hold-up exposure.
- The internal unit keeps know-how current and can be scaled if the market tightens.
- Marginal internal cost rises with volume (capacity limits), so the cheapest mix uses both sources.

The costs include lost scale on both the internal and external side and the added management of two sourcing channels.

#### The Cost Logic of an Optimal Taper

Suppose the firm requires $D$ units. Internal production has fixed cost $F$ and a rising marginal cost, so total internal cost is $C(q)=F+vq+kq^2$ for $q>0$, with marginal cost $v+2kq$. The firm buys the remaining $D-q$ units at price $p$. Total cost is

$$TC(q)=F+vq+kq^2+p\,(D-q),\qquad 0<q\le D$$

Setting marginal internal cost equal to the external price gives the cost-minimizing internal quantity:

$$v+2kq^*=p\;\Rightarrow\;q^*=\frac{p-v}{2k}$$

If $q^*<D$, the cost-minimizing solution is a taper. If $q^*\ge D$, the firm makes everything. A fixed cost $F$ large enough can still favor buying everything, so the comparison against $TC(0)=pD$ is needed.

**Example**

A firm needs 300,000 units. The supplier price is 10.50. Internal production has fixed cost 400,000, variable cost 6.00, and a quadratic term $k=0.00001$, so marginal internal cost is $6+0.00002q$.

```python
D, price = 300_000, 10.5
F, v, k = 400_000, 6.0, 0.00001

def total_cost(q):
    make = (F + v * q + k * q * q) if q > 0 else 0.0
    return make + price * (D - q)

best_q = min(range(0, D + 1, 5_000), key=total_cost)
print(f"All buy:   {total_cost(0):,.0f}")
print(f"All make:  {total_cost(D):,.0f}")
print(f"Best taper: q={best_q:,} ({best_q / D:.0%} make), cost {total_cost(best_q):,.0f}")
```

**Output**

```text
All buy:   3,150,000
All make:  3,100,000
Best taper: q=225,000 (75% make), cost 3,043,750
```

The analytic optimum matches: $q^*=(10.5-6)/0.00002=225{,}000$. The taper saves 106,250 against buying everything and 56,250 against making everything. The calculation covers production cost only. The hold-up, benchmarking, and learning benefits of keeping a second source come on top, and the loss of supplier volume discounts would offset part of the saving. Results hold for the stated cost structure.

### Balance, Scale, and Unbalanced Integration

An integrated upstream unit has a **minimum efficient scale** (MES), the smallest output at which unit cost is near its minimum. If the firm's own demand is below the MES, the integrated unit either runs at an inefficient scale or sells the excess to outsiders. That creates an **unbalanced** configuration ($\beta_u<1$) and often means supplying competitors of the downstream business.

**Example**

An upstream component stage has fixed cost 1,500,000 and variable cost 6.00 per unit, with an MES of 500,000 units. The firm needs 200,000 units. The market price is 10.50.

```python
F, v, price = 1_500_000, 6.0, 10.5
need, mes = 200_000, 500_000

buy = price * need
make_small = F + v * need
make_mes_net = (F + v * mes) - price * (mes - need)   # sell surplus at 10.50
breakeven_ext_price = (F + v * mes - buy) / (mes - need)

print(f"Buy 200,000:                       {buy:,.0f}")
print(f"Make 200,000 only:                 {make_small:,.0f}")
print(f"Make 500,000, sell 300,000 at 10.50: {make_mes_net:,.0f}")
print(f"Break-even external price:         {breakeven_ext_price:.2f}")
print(f"Balance ratio (internal/total):    {need / mes:.2f}")
```

**Output**

```text
Buy 200,000:                       2,100,000
Make 200,000 only:                 2,700,000
Make 500,000, sell 300,000 at 10.50: 1,350,000
Break-even external price:         8.00
Balance ratio (internal/total):    0.40
```

Making only the firm's own 200,000 units costs more than buying (2,700,000 against 2,100,000). The unbalanced option beats buying as long as the external price exceeds 8.00, but it depends on selling 300,000 units into a market that may include the firm's rivals, and on demand holding up. The strategic cost of supplying competitors (information flows, capacity commitments to rivals) is not in the numbers.

**Key Points**

- Integrated stages with large scale economies usually cannot be sized to internal demand alone.
- The balance ratio $\beta_u$ makes the dependence on external sales explicit.
- Alternatives to unbalanced integration include tapering, co-investment with other buyers through a joint venture, or buying.

### Measuring the Degree of Integration

No single index captures every dimension, so the measure should match the question.

| Measure | Formula | Captures | Limitations |
| --- | --- | --- | --- |
| Value-added ratio (Adelman, 1955) | $VI=\dfrac{\text{Sales}-\text{Purchased inputs}}{\text{Sales}}$ | Share of final sales value created inside the firm | Moves with margins and prices as well as integration, and is biased by the number of stages in the industry |
| Stage coverage | $B=n_{owned}/N$ | Breadth | Depends on how stages are defined and weights all stages equally |
| Internal sourcing share | $d_j=Q_j^{int}/Q_j^{req}$ | Depth per input | Needs item-level data |
| Spend-weighted index | $VI_w=\sum_j\omega_j d_j$, with $\sum_j\omega_j=1$ | Overall depth across inputs | Weights by spend, not by strategic importance |
| Upstream balance | $\beta_u=Q_u^{int}/Q_u$ | Internal absorption of upstream output | Needs unit-level data |
| Input-output based indices | Computed from industry transaction tables | Industry-level comparison | Aggregated and not firm-specific, see Davies and Morris (1995) |

Weights in the spend-weighted index can also reflect criticality or technology importance, which is often more useful than spend alone.

**Example: Value-Added Ratio**

A firm has sales of 1,000 and purchases 600 of inputs and services, so $VI=0.40$. It then integrates backward into a component it previously bought for 150. Making it costs 90 of purchased inputs, with the remaining 60 representing internal labor, depreciation, and margin.

```python
def va_ratio(sales, purchased):
    return (sales - purchased) / sales

before = va_ratio(1000, 600)
purchased_after = 600 - 150 + 90
after = va_ratio(1000, purchased_after)
print(f"Before: purchased=600, VA ratio={before:.2f}")
print(f"After:  purchased={purchased_after}, VA ratio={after:.2f}")
print(f"Price rise 10% with no integration: {va_ratio(1100, 600):.4f}")
```

**Output**

```text
Before: purchased=600, VA ratio=0.40
After:  purchased=540, VA ratio=0.46
Price rise 10% with no integration: 0.4545
```

The ratio rises from 0.40 to 0.46 after integration. A 10% price increase with no change in structure also lifts it, to 0.4545. The value-added ratio therefore needs a separate check that integration, and not pricing, drove the change.

**Example: Spend-Weighted Index**

```python
inputs = {                       # name: (spend share, internal share)
    "Housing casting":  (0.30, 1.00),
    "Controller board": (0.25, 0.60),
    "Battery cells":    (0.20, 0.00),
    "Fasteners":        (0.15, 0.00),
    "Packaging":        (0.10, 0.00),
}
total = 0.0
for name, (w, d) in inputs.items():
    total += w * d
    print(f"{name:<24} share {w:.2f}  internal {d:>4.0%}  contribution {w * d:.3f}")
print(f"Weighted internal-sourcing index = {total:.2f}")
```

**Output**

```text
Housing casting          share 0.30  internal 100%  contribution 0.300
Controller board         share 0.25  internal  60%  contribution 0.150
Battery cells            share 0.20  internal   0%  contribution 0.000
Fasteners                share 0.15  internal   0%  contribution 0.000
Packaging                share 0.10  internal   0%  contribution 0.000
Weighted internal-sourcing index = 0.45
```

The index of 0.45 summarizes a pattern that is fully integrated for one input, tapered for another, and outsourced for the rest. Reporting the per-input distribution alongside the index prevents the average from hiding a selective strategy.

### Determinants of the Degree

#### Factors and Their Typical Effects

| Factor | Typical effect on degree | Mechanism |
| --- | --- | --- |
| Asset specificity | Raises | Hold-up risk makes market exchange costly (Williamson, 1985) |
| Frequency of exchange | Raises | Dedicated governance is easier to justify |
| Measurement difficulty or hidden quality | Raises | Monitoring through contracts is costly |
| Technological interdependence (integral architecture) | Raises | Coordination across firm boundaries is costly |
| Weak appropriability of know-how | Raises | Ownership protects against leakage |
| Strategic importance and internal capability | Raises | Protects differentiating capability |
| Thick market with many capable suppliers | Lowers | Competition disciplines price and quality |
| Supplier scale or technology advantage | Lowers | Specialists cost less |
| Upstream MES large relative to internal demand | Lowers | The firm cannot absorb the output, so imbalance appears |
| Capital intensity and financing constraints | Lowers | Capital is scarce and flexible alternatives exist |
| Demand volatility | Ambiguous | Flexibility favors buying, while adaptation problems with specific assets favor integration (Carlton, 1979) |
| Regulatory requirements (local content, security, licensing) | Can raise or lower | Depends on the rule |

Perry (1989) and Lafontaine and Slade (2007) survey the evidence. In general, empirical studies support asset specificity as a driver of integration. Examples include Monteverde and Teece (1982) in automotive components, and Joskow (1985, 1987) on coal supply to power plants, where site specificity was associated with long-term contracts or integration. Results for other factors such as uncertainty are more mixed.

#### Governance Cost Model

Williamson (1991) represents the choice as a comparison of governance cost functions for market $M(k)$, hybrid $X(k)$, and hierarchy $H(k)$, where $k$ is asset specificity. The market is cheapest when specificity is low, and hierarchy is cheapest when specificity is high. These conditions hold:

$$M(0)<X(0)<H(0)\qquad \frac{dM}{dk}>\frac{dX}{dk}>\frac{dH}{dk}$$

**Example**

Use the illustrative linear functions $M(k)=10+60k$, $X(k)=20+35k$, and $H(k)=40+10k$.

| $k$ | $M(k)$ | $X(k)$ | $H(k)$ | Lowest cost |
| --- | --- | --- | --- | --- |
| 0.0 | 10 | 20 | 40 | Market |
| 0.2 | 22 | 27 | 42 | Market |
| 0.4 | 34 | 34 | 44 | Market and hybrid tie |
| 0.6 | 46 | 41 | 46 | Hybrid |
| 0.8 | 58 | 48 | 48 | Hybrid and hierarchy tie |
| 1.0 | 70 | 55 | 50 | Hierarchy |

```python
M0, Mk = 10, 60
X0, Xk = 20, 35
H0, Hk = 40, 10
print(f"M/X crossover at k = {(X0 - M0) / (Mk - Xk):.2f}")
print(f"X/H crossover at k = {(H0 - X0) / (Xk - Hk):.2f}")
```

**Output**

```text
M/X crossover at k = 0.40
X/H crossover at k = 0.80
```

The efficient structure moves from market to hybrid at $k=0.4$ and from hybrid to hierarchy at $k=0.8$. The function values are illustrative and show the shape of the argument, not empirical estimates. In practice, the whole set of curves shifts with the firm's capabilities, the legal environment, and the supplier market.

### Degrees of Integration across Tiers

#### Tier Relabeling

Consider a four-stage chain: raw material (R), component (C), module (M), and final assembly (A), with the assembler as focal firm.

| Configuration | Owned by focal firm | Independent upstream firms | Tier labels after integration |
| --- | --- | --- | --- |
| No integration | A | M (Tier-1), C (Tier-2), R (Tier-3) | Three external tiers |
| Backward into module | A+M | C (Tier-1), R (Tier-2) | The component stage is promoted to Tier-1 |
| Backward through component | A+M+C | R (Tier-1) | One external tier remains |
| Backward through raw material | A+M+C+R | None | No external tiers, with full exposure to internal capacity risk |

A tier is defined relative to the focal firm, so integration changes both the count of tiers and the labels of the remaining suppliers.

#### Effect on Margin Stacking

The **double marginalization** model with linear demand $p=a-q$, constant marginal cost, and sequential price setting by each independent stage gives system efficiency relative to a fully integrated owner of

$$\text{Efficiency}_n=\frac{2^n-1}{4^{\,n-1}}$$

where $n$ is the number of independent price-setting firms. An integrated firm spanning several stages counts as one decision-maker.

| Configuration of the four-stage chain | Independent firms $n$ | Efficiency |
| --- | --- | --- |
| No integration (R, C, M, A) | 4 | 0.2344 |
| Integrate two adjacent stages | 3 | 0.4375 |
| Integrate three stages | 2 | 0.7500 |
| Integrate all four | 1 | 1.0000 |

This result belongs to the stated model (linear demand, full pricing power at each stage). It illustrates the direction and rough size of the effect and does not forecast real chains. Contracts such as two-part tariffs or revenue sharing can recover part of the loss without ownership changes.

#### Visibility and Control

- Integrating into a stage gives direct visibility into that stage's sub-tier suppliers, which reduces hidden concentration of dependence.
- A **directed buy** lets the focal firm specify or nominate a Tier-2 source that its Tier-1 supplier must use. It provides control across tiers without ownership but creates a triad (focal firm, Tier-1, Tier-2) in which responsibility for quality, price, and liability must be explicit.
- Integration at a **chokepoint** (a stage with few substitutes and a large share of flow) often reduces risk more than integration at stages with many alternative sources.

### Benefits and Costs by Degree

Porter (1980) analyzes the strategic economics of integration. The table below combines his points with the quasi-integration and tapering literature.

| Consideration | Lower degrees (market, contract) | Higher degrees (ownership) |
| --- | --- | --- |
| Production cost | Supplier scale and specialization | Possible internal efficiencies, risk of lost scale |
| Transaction cost and hold-up | Higher with specific assets | Lower, because contracts are replaced by internal authority |
| Incentives | High-powered, driven by profit | Lower-powered, risk of weak cost discipline |
| Coordination and adaptation | Slower across firm boundaries | Faster for coordinated change |
| Capital and operating leverage | Low | Higher fixed costs raise operating leverage and exit barriers |
| Flexibility to change supplier or technology | High | Lower, because assets are sunk |
| Access to specialist technology | Through suppliers | Must be built or acquired |
| Knowledge and capability retention | Risk of erosion | Preserved |
| Supply assurance | Depends on contract and market | Greater control, but internal outages remain possible |
| Management attention | Moderate | High, because different businesses need different skills |
| Market foreclosure of rivals | Not applicable | Possible if the integrated firm restricts access, which can attract regulatory scrutiny |

Evidence on performance is context dependent. Buzzell (1983) found that the profitability effects of integration depend on business conditions and are not uniformly positive. Rothaermel, Hitt, and Jobe (2006) examine the balance between integration and strategic outsourcing and its association with performance. Both suggest that more integration is not automatically better and that the effect depends on the setting.

### Governing Integrated Stages

Ownership does not eliminate coordination problems. It replaces market incentives with administrative ones, and the internal governance system has to be designed.

#### Internal Problems

- **Low-powered incentives.** Internal units capture less of the benefit of cost reductions than independent firms do (Williamson, 1985).
- **Influence costs.** Managers spend effort lobbying over internal resource allocation (Milgrom and Roberts, 1990).
- **Captive demand.** Upstream units that are guaranteed internal sales may lose cost discipline unless benchmarked against the market.
- **Property rights.** Ownership allocates residual control rights, which changes who has an incentive to invest in specific assets (Grossman and Hart, 1986).

#### Transfer Pricing

| Method | Basis | Strength | Weakness |
| --- | --- | --- | --- |
| Market price | External price for the same item | Preserves market discipline and supports efficient decisions when a competitive market exists | Unavailable for unique items, and ignores internal cost advantages |
| Marginal cost | Variable cost of production | Efficient output decisions when no external market exists (Hirshleifer, 1956) | The upstream division does not cover fixed cost and may show a loss |
| Full cost or cost-plus | Allocated total cost plus margin | Simple and recovers fixed cost | Can distort downstream decisions and passes inefficiency along |
| Negotiated | Bargaining between divisions | Reflects local information | Time-consuming and depends on bargaining power |
| Dual pricing | Different prices for seller and buyer divisions | Separates incentive and decision problems | Complex and can obscure true profitability |

**Example**

Return to the upstream stage with fixed cost 1,500,000 and variable cost 6.00, serving 200,000 units. Its full cost per unit is $6+1{,}500{,}000/200{,}000=13.50$. The downstream division's net marginal revenue (selling price minus its own costs) on an extra 100,000 units is 9.00 per unit.

- With a **full-cost transfer price** of 13.50, the downstream division rejects the extra units because $9.00<13.50$.
- The firm as a whole would gain $9.00-6.00=3.00$ per unit, because the upstream fixed cost is already incurred. The rejected volume forgoes $100{,}000\times3.00=300{,}000$ of profit.

Setting the transfer price at marginal cost for these decisions avoids the distortion, while a separate mechanism (a fixed fee or budget allocation) recovers the upstream fixed cost.

### Choosing the Degree

```mermaid
flowchart TD
    A["Activity to source"] --> B{"Asset specificity high?"}
    B -->|"No"| C{"Thick market of capable suppliers?"}
    C -->|"Yes"| D["Spot market or short-term contract"]
    C -->|"No"| E["Long-term contract or supplier development"]
    B -->|"Yes"| F{"Strategic core and firm capable?"}
    F -->|"Yes"| G["Full ownership"]
    F -->|"No"| H{"Internal demand near efficient scale?"}
    H -->|"Yes"| I["Tapered integration or majority joint venture"]
    H -->|"No"| J["Quasi-integration: buyer-owned tooling, minority equity, exclusive long-term contract"]
```

This flow is a heuristic for a starting position and does not replace cost, risk, and capability analysis.

#### Process

| Step | Task | Output |
| --- | --- | --- |
| 1 | Map the chain into stages and identify which stages the firm already owns | Stage map and current $B$ |
| 2 | Measure current depth per input using internal sourcing share | $d_j$ values and $VI_w$ |
| 3 | Assess asset specificity, frequency, and uncertainty for each transaction | Hazard profile |
| 4 | Assess capabilities (internal and external) and strategic importance | Strategic classification |
| 5 | Evaluate scale and balance, including upstream MES versus internal demand | Balance ratio $\beta_u$ |
| 6 | Cost the options across the spectrum on relevant, risk-adjusted cost | Cost comparison |
| 7 | Select the form and design contracts, transfer pricing, and protections | Governance design |
| 8 | Set triggers for review (volume, price, technology, supplier change) | Review calendar |

### Dynamics: Integration and Disintegration over Time

- **Industry life cycle.** Stigler (1951) argues that young industries tend to be integrated because specialist suppliers do not yet exist, and that firms disintegrate as the market grows enough to support specialists.
- **Clockspeed.** Fine (1998) describes industries cycling between vertically integral and horizontally modular structures at different speeds. [Inference] Fast-changing industries may therefore revisit integration decisions more often.
- **Performance and architecture.** Christensen, Verlinden, and Westerman (2002) and Christensen and Raynor (2003) propose that when product performance is not yet good enough, interdependent architectures and integration confer advantage, and that when performance exceeds what customers need, modular architectures and specialization become viable. This is a proposition from the innovation literature and its fit varies by industry.
- **Reintegration triggers.** New specific assets, supplier failure, loss of visibility, regulatory pressure, or a shift in technology can push a firm back toward higher degrees.

**Preserving reversibility.** Firms that outsource keep design authority and a small internal capability to retain the option of reintegration. Firms that integrate keep external benchmarks and a qualified second source so that the internal unit is measured against the market.

### Industry Illustrations

These examples draw on publicly reported strategies that change over time. They illustrate patterns and are not assessments of specific decisions.

| Case | Degree pattern | What it illustrates |
| --- | --- | --- |
| Ford River Rouge complex (1920s) | Very high backward integration from raw materials such as iron ore and glass to final assembly, plus ventures such as a rubber plantation that is widely cited as overextension | Breadth without regard to capability or scale can be costly |
| Integrated oil majors | Ownership across exploration, refining, and retail, with portfolios adjusted over time | Balance between upstream and downstream capacity, and shifting boundaries |
| Apple | Designs its own chips, software, and retail presence while using external foundries and contract assemblers | Selective integration around differentiating capabilities |
| Inditex (Zara) | Reported to keep design, pattern making, and cutting close to the firm while using external workshops for sewing | Selective integration, with depth varying by stage |
| Toyota and supplier networks | Long-term relationships, shared engineering, and in some cases cross-shareholding | Quasi-integration and relational governance |
| Tesla | Reported high integration in software, battery packs, and charging network while also buying cells from external suppliers | Tapered integration and mixed forms by component |
| Amazon | Built substantial in-house logistics and delivery capacity while still using third-party carriers | Forward integration with tapered use of external capacity |

### Common Pitfalls

- Treating integration as binary and ignoring the hybrid forms that can deliver most of the control at lower cost.
- Using the value-added ratio as a pure measure of integration when prices and margins also move it.
- Sizing an upstream unit to internal demand alone, and ignoring the MES, which produces a high-cost unit or an unplanned position as a supplier to competitors.
- Integrating for supply assurance while ignoring that internal outages, labor disputes, and equipment failures are also supply risks.
- Failing to benchmark internal units against the market, so cost discipline erodes.
- Setting transfer prices on full cost, which can lead downstream divisions to reject profitable volume.
- Integrating a stage whose capabilities differ from the firm's core skills, so management attention and quality suffer.
- Ignoring exit costs and operating leverage, which makes a high-degree structure hard to unwind.
- Overlooking sub-tier visibility. Buying a module hides its suppliers, and integrating a Tier-1 stage does not automatically expose Tier-2 and Tier-3 concentration.
- Overlooking competition-law review, since vertical combinations and exclusive arrangements can draw scrutiny in some jurisdictions.

### Limitations

- **Measurement.** No single index captures all dimensions, and stage definitions are partly arbitrary.
- **Static models.** Cost comparisons and efficiency formulas describe one configuration and omit adjustment paths and learning.
- **Model dependence.** The double-marginalization efficiency figures depend on linear demand and sequential pricing. Other demand and cost structures give different numbers.
- **Behavior varies.** Supplier responses, internal incentives, and regulatory treatment differ by industry and jurisdiction, so the results describe tendencies and not guarantees.
- **Judgment.** Strategic factors such as capability and learning are hard to quantify and should be treated as explicit assumptions.

### References

- Adelman, M. A. (1955). Concept and statistical measurement of vertical integration. In *Business Concentration and Price Policy*. Princeton University Press (NBER).
- Blois, K. J. (1972). Vertical quasi-integration. *Journal of Industrial Economics*.
- Buzzell, R. D. (1983). Is vertical integration profitable? *Harvard Business Review*.
- Carlton, D. W. (1979). Vertical integration in competitive markets under uncertainty. *Journal of Industrial Economics*.
- Christensen, C. M., and Raynor, M. E. (2003). *The Innovator's Solution*. Harvard Business School Press.
- Christensen, C. M., Verlinden, M., and Westerman, G. (2002). Disruption, disintegration and the dissipation of differentiability. *Industrial and Corporate Change*.
- Davies, S. W., and Morris, C. (1995). A new index of vertical integration: some estimates for UK manufacturing. *International Journal of Industrial Organization*.
- Dyer, J. H. (1996). Specialized supplier networks as a source of competitive advantage: evidence from the auto industry. *Strategic Management Journal*.
- Fine, C. H. (1998). *Clockspeed: Winning Industry Control in the Age of Temporary Advantage*. Perseus Books.
- Grossman, S. J., and Hart, O. D. (1986). The costs and benefits of ownership: a theory of vertical and lateral integration. *Journal of Political Economy*.
- Harrigan, K. R. (1984). Formulating vertical integration strategies. *Academy of Management Review*.
- Harrigan, K. R. (1985). Vertical integration and corporate strategy. *Academy of Management Journal*.
- Hirshleifer, J. (1956). On the economics of transfer pricing. *Journal of Business*.
- Joskow, P. L. (1985). Vertical integration and long-term contracts: the case of coal-burning electric generating plants. *Journal of Law, Economics, and Organization*.
- Joskow, P. L. (1987). Contract duration and relationship-specific investments: empirical evidence from coal markets. *American Economic Review*.
- Klein, B., Crawford, R. G., and Alchian, A. A. (1978). Vertical integration, appropriable rents, and the competitive contracting process. *Journal of Law and Economics*.
- Lafontaine, F., and Slade, M. (2007). Vertical integration and firm boundaries: the evidence. *Journal of Economic Literature*.
- Menard, C. (2004). The economics of hybrid organizations. *Journal of Institutional and Theoretical Economics*.
- Milgrom, P., and Roberts, J. (1990). Bargaining costs, influence costs, and the organization of economic activity. In Alt, J. E., and Shepsle, K. A. (Eds.), *Perspectives on Positive Political Economy*. Cambridge University Press.
- Monteverde, K., and Teece, D. J. (1982). Appropriable rents and quasi-vertical integration. *Journal of Law and Economics*.
- Parmigiani, A. (2007). Why do firms both make and buy? An investigation of concurrent sourcing. *Strategic Management Journal*.
- Perry, M. K. (1989). Vertical integration: determinants and effects. In Schmalensee, R., and Willig, R. D. (Eds.), *Handbook of Industrial Organization*. North-Holland.
- Porter, M. E. (1980). *Competitive Strategy*. Free Press.
- Rothaermel, F. T., Hitt, M. A., and Jobe, L. A. (2006). Balancing vertical integration and strategic outsourcing: effects on product portfolio, product success, and firm performance. *Strategic Management Journal*.
- Spengler, J. J. (1950). Vertical integration and antitrust policy. *Journal of Political Economy*.
- Stigler, G. J. (1951). The division of labor is limited by the extent of the market. *Journal of Political Economy*.
- Williamson, O. E. (1975). *Markets and Hierarchies*. Free Press.
- Williamson, O. E. (1985). *The Economic Institutions of Capitalism*. Free Press.
- Williamson, O. E. (1991). Comparative economic organization: the analysis of discrete structural alternatives. *Administrative Science Quarterly*.

### Related Topics

**Related Topics**

- Backward and forward integration strategies and their triggers
- Tapered integration and concurrent sourcing economics
- Quasi-integration, hybrid governance, and relational contracting
- Joint ventures, minority equity stakes, and alliance structures
- Transaction cost economics and asset specificity measurement
- Transfer pricing design and internal market mechanisms
- Product architecture, modularity, and the boundary of the firm
- Vertical disintegration, outsourcing waves, and reshoring
- Competition law and vertical restraints (foreclosure, exclusivity)
- Sub-tier visibility and mapping across integrated and outsourced stages
- Capacity balancing and scale economics in integrated production networks