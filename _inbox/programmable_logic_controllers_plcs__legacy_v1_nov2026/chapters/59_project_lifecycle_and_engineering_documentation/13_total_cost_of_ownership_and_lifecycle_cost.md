## Total Cost of Ownership and Lifecycle Cost


### Overview

**Total Cost of Ownership (TCO)** is the sum of all costs an owner incurs to acquire, operate, maintain, and eventually retire an asset over a defined period. **Lifecycle Cost (LCC)**, also called life cycle costing, is the same concept expressed with a formal structure. Costs are broken down by lifecycle phase, timed, and usually converted to a common time basis through discounting.

For a Programmable Logic Controller (PLC) system, the purchase price of the controller and I/O modules is only one part of the cost. Engineering and programming, installation, commissioning, training, software licensing, maintenance, spare parts, cybersecurity, unplanned downtime, system changes, and migration to a supported platform often add up to a much larger total. The initial price is therefore a poor guide to the best technical and economic choice.

**Key Points**

- TCO and LCC support decisions between alternatives (platform selection, architecture, maintenance strategy, repair versus replace versus migrate) by comparing all relevant costs over the same period and service level.
- Acquisition cost is frequently a minority of the whole-life cost of an automation system, although the proportion varies widely by industry, asset, and operating context [Inference].
- Early design decisions (platform, architecture, standardization, documentation quality) lock in much of the future cost, which makes lifecycle analysis most valuable at the concept and design stages.
- Costs occur at different times, so future costs are converted to **present value** using a discount rate. Comparisons must use consistent real or nominal values.
- Unplanned downtime is often one of the largest and most uncertain cost elements, and it is where reliability, maintainability, spares, and documentation quality show up financially.
- Analysis results depend on assumptions. Sensitivity analysis, documented assumptions, and tracking of actual costs make the results credible and improvable.
- This content is general engineering-economics guidance, not financial advice. Organizations apply their own finance policies for discount rates, capitalization, and approval thresholds.

### Terminology

| Term | Meaning |
| --- | --- |
| Total Cost of Ownership (TCO) | Total owner cost of acquiring and running an asset over a defined period; often used in procurement and purchasing contexts |
| Life Cycle Cost (LCC) | Cost of an asset across its life from concept to disposal, structured by phase and cost element |
| CAPEX (capital expenditure) | Spending to acquire or significantly improve assets, typically capitalized |
| OPEX (operating expenditure) | Recurring spending to operate and maintain assets |
| Analysis period ($N$) | Number of years over which costs are compared |
| Discount rate ($r$) | Rate used to convert future costs to present value, reflecting the time value of money and organizational policy |
| Net Present Value (NPV) of cost | Sum of discounted costs; a lower value is better when comparing equal-service alternatives |
| Equivalent Annual Cost (EAC) | LCC expressed as a uniform annual amount, useful when comparing options with different lives |
| Residual (salvage) value | Value remaining at the end of the analysis period, treated as a negative cost |
| Sunk cost | Cost already incurred that cannot be recovered; excluded from forward-looking decisions |
| Opportunity cost | Value of the best alternative use of resources |
| MTBF | Mean Time Between Failures |
| MTTR | Mean Time To Repair (in cost models, total downtime per event should include waiting for spares and access, not just repair labor) |
| Availability | Fraction of time a system is able to perform its function |
| CMMS | Computerized Maintenance Management System, the main source of maintenance history |
| Obsolescence | Loss of availability of parts, software, support, or skills for a product |
| Fully burdened labor rate | Labor rate including overhead, benefits, and indirect costs |

#### TCO Versus LCC

In practice the two terms are often used interchangeably. The important discipline is to state the **cost boundary** explicitly: which costs are included (for example, internal labor, lost production, training time), which are excluded, and from whose perspective the analysis is performed (owner, integrator, or end customer).

### Standards and Reference Frameworks

| Framework | Relevance |
| --- | --- |
| IEC 60300-3-3 | Application guide for life cycle costing within dependability management |
| ISO 55000 series | Asset management systems, including lifecycle value and cost-risk-performance balance |
| IEC 61508 / IEC 61511 | Functional safety lifecycles; proof testing, maintenance, and modification activities carry recurring cost |
| IEC 62443 | Industrial control system security lifecycle; patching, monitoring, and incident response carry recurring cost |
| Organizational finance policy | Discount rate, capitalization rules, hurdle rates, and approval thresholds |

Standards are revised periodically. Verify the current edition and the owner's internal procedures before use.

### Why Lifecycle Cost Matters for PLC Systems

A PLC system is a long-lived asset. Control platforms often remain in service for a decade or more, while the production process, IT environment, safety requirements, and cyber threats continue to change around them. Decisions made during design influence the following:

- How many engineering hours are needed for the initial project and for each later change
- How easily technicians can diagnose and repair faults
- How many different spare parts must be stocked
- How long the vendor will support the platform
- How exposed the system is to cybersecurity risk
- How much downtime a single failure causes

The principle that decisions made early commit a large share of lifecycle cost is widely used in lifecycle engineering. The exact fraction depends on the asset, so it should be treated as a qualitative guide [Inference].

### Lifecycle Phases and Cost Categories

| Phase | Cost Categories | Type |
| --- | --- | --- |
| Concept and feasibility | Requirements work, studies, platform evaluation, vendor assessment | CAPEX (project) |
| Design and engineering | Functional design, electrical design, network design, safety design, program and HMI development, documentation | CAPEX |
| Procurement and fabrication | Controllers, I/O, networks, HMI, drives, panels, enclosures, freight | CAPEX |
| Software licensing | Engineering software seats, runtime and SCADA licenses, drivers, historian, remote access tools | CAPEX or OPEX, depending on the model |
| Installation | Cabling, mounting, labor, site services | CAPEX |
| Commissioning and testing | Factory and site acceptance tests, loop checks, start-up support | CAPEX |
| Training and handover | Training delivery, trainee time, materials, documentation | CAPEX |
| Operation | Support contracts, subscriptions, personnel time, power and cooling, backups, monitoring | OPEX |
| Maintenance | Preventive maintenance, corrective repair, spare parts and holding costs, calibration, proof tests | OPEX |
| Downtime and quality loss | Lost production, scrap, recovery effort, penalties | OPEX (often not budgeted) |
| Modification and improvement | Process changes, added I/O, new reports, upgrades | CAPEX or OPEX |
| Security and compliance | Patching, vulnerability management, audits, inspections, certifications | OPEX |
| Obsolescence and migration | Last-time buys, platform refresh, program conversion, revalidation, downtime for cutover | CAPEX |
| Decommissioning and disposal | Removal, data sanitization, disposal or recycling, site restoration; residual value as a credit | CAPEX or OPEX |

#### Example Cost Breakdown Structure

```text
1.0 Initial (acquisition) costs
    1.1 Hardware (controllers, I/O, networks, HMI, panels)
    1.2 Software licenses
    1.3 Engineering (design, programming, documentation)
    1.4 Installation and commissioning
    1.5 Training and handover
2.0 Operating and maintenance costs
    2.1 Support contracts and subscriptions
    2.2 Preventive maintenance labor
    2.3 Corrective maintenance and repair parts
    2.4 Spare parts holding costs
    2.5 Cybersecurity management (patching, monitoring, backup)
    2.6 Compliance activities (proof tests, audits)
3.0 Downtime costs
    3.1 Lost production
    3.2 Recovery and restart effort
    3.3 Quality loss and scrap
4.0 Change and renewal costs
    4.1 Modifications and expansion
    4.2 Platform refresh or migration
5.0 End-of-life costs
    5.1 Decommissioning and disposal
    5.2 Residual value (credit)
```

### PLC-Specific Cost Drivers

#### Platform and Hardware

| Driver | Effect on Lifecycle Cost |
| --- | --- |
| Purchase price per I/O point | Visible but often a minor portion of the total |
| Modularity and spare capacity | Affects cost of later expansion and the number of spare part types |
| Environmental suitability | Under-rated hardware raises failure rate and replacement cost |
| Redundancy | Raises initial cost but reduces expected downtime |
| Vendor product lifecycle | Determines when forced migration is likely |
| Compatibility with existing systems | Reduces integration effort and training |

#### Software Licensing

Licensing models differ and can change the cost profile significantly:

| Model | Characteristics | Cost Pattern |
| --- | --- | --- |
| Perpetual license plus maintenance | Large up-front payment, annual maintenance or update fee | High initial cost, moderate recurring cost |
| Subscription | Recurring fee, often including updates and support | Low initial cost, higher recurring cost, ongoing dependency |
| Tag-based or I/O-based runtime licensing | Cost scales with system size | Growth in points increases license cost |
| Per-seat engineering licenses | Cost scales with number of engineers | Affects team size and contractor access |

Hidden costs include version upgrade fees, license server maintenance, license migration when hardware changes, and rights to use software for modification by third parties.

**Example**

A perpetual license costs $9,000 with annual maintenance of 18\% ($1,620 per year). A subscription costs $3,000 per year. The undiscounted break-even point, after which the subscription becomes more expensive, is:

$$n^{*} = \frac{P}{s - m}$$

where $P$ is the perpetual price, $s$ is the annual subscription fee, and $m$ is the annual maintenance fee.

$$n^{*} = \frac{9000}{3000 - 1620} \approx 6.5 \text{ years}$$

A discounted analysis would push the break-even later. License terms vary by vendor and contract, so confirm the actual conditions.

#### Engineering Effort

Engineering cost depends on I/O count, process complexity, reuse of tested function blocks and templates, documentation requirements, and testing depth. Standard libraries, coding conventions, and automated tools lower the cost of initial development and of each later change. Familiarity of the team with the platform also affects effort and error rates.

#### Standardization

Standardizing on a limited number of platforms and designs can reduce lifecycle cost through:

- Smaller spare parts inventory
- Shared training and reusable documentation
- Reusable code libraries
- Faster fault diagnosis due to familiarity
- Better supplier leverage

The trade-off is reduced flexibility and potential vendor dependence, which should be weighed in the analysis.

#### Maintenance and Spares

| Element | Cost Consideration |
| --- | --- |
| Preventive maintenance | Scheduled inspections, battery and fan replacement, backup verification, firmware review |
| Corrective maintenance | Labor, parts, external service callouts |
| Spare parts | Purchase cost plus holding cost (capital tied up, storage, obsolescence, shelf life) |
| Test equipment and tools | Calibration, licenses, programming cables |

The annual holding cost of spares is:

$$C_{hold} = i_h \cdot V_{inv}$$

where $i_h$ is the annual holding rate and $V_{inv}$ is the value of inventory. Holding rates in the range of roughly 10% to 25% of inventory value per year are commonly cited, but the appropriate value depends on the organization [Inference]. The expected cost of not holding a critical spare is the probability of failure multiplied by the downtime cost, including the delivery wait.

#### Reliability and Downtime

Expected annual downtime cost is:

$$C_{down} = n_f \cdot MTTR \cdot c_h$$

where $n_f$ is the expected number of production-affecting failures per year, $MTTR$ is the mean downtime per event in hours, and $c_h$ is the cost of lost production per hour. Availability is:

$$A = \frac{MTBF}{MTBF + MTTR}$$

For a series arrangement of components with constant failure rates $\lambda_i$, the system failure rate and MTBF are:

$$\lambda_{sys} = \sum_{i} \lambda_i, \qquad MTBF_{sys} = \frac{1}{\lambda_{sys}}$$

Component failure data should come from vendor reliability data and from the owner's own maintenance history. Predicted values depend on operating conditions and assumptions, so actual behavior may vary.

**Value of redundancy**

$$\Delta C = H_{op} \, (A_{red} - A_{single}) \, c_h$$

**Example**

A line operates $H_{op} = 8000$ hours per year. A single-CPU configuration has an assumed availability of 0.999, and a redundant configuration has an assumed availability of 0.9999. Expected downtime is 8.0 hours versus 0.8 hours. At $2,000 per hour of lost production, the annual saving is $7.2 \times 2000 = \$14{,}400$. This saving is compared with the added cost of redundant hardware, additional engineering, and extra maintenance to decide whether redundancy is justified.

#### Cybersecurity

Cybersecurity creates recurring costs for patch assessment and deployment, firmware management, backup and recovery testing, monitoring, account management, network segmentation maintenance, and incident response. Neglecting these costs lowers apparent OPEX but increases the exposure to costly incidents.

#### Training and Knowledge

Training cost includes course fees, travel, trainee time away from work, training materials, and refresher sessions. Choosing a platform that the team does not know adds training and a learning period with higher error risk. Staff turnover creates repeated training costs, and weak documentation raises the cost of onboarding.

#### Obsolescence and Migration

Vendors typically move products through lifecycle stages. Names and durations vary by vendor, but a generic pattern is:

| Stage | Typical Meaning |
| --- | --- |
| Active | Fully available, supported, receives updates |
| Mature | Still sold; limited new development |
| Limited or phase-out | End of sale announced; support winding down |
| Discontinued | No longer sold; support ends or is on a best-effort basis |

Migration cost includes new hardware, program conversion and re-testing, revalidation of safety functions, wiring changes, training, project management, and production downtime for cutover. A migration deferred too long may force emergency replacement at a higher cost.

#### Documentation Quality

Accurate as-built drawings, commented and structured programs, current backups, and clear maintenance procedures reduce mean time to repair and the engineering hours required for modification. Poor documentation increases the cost of every future activity, although the effect is rarely visible in the project budget.

#### Energy, Environment, and Disposal

Power consumption and panel cooling are usually a small portion of a PLC system's LCC, though they may matter in large installations. End-of-life costs include removal, secure data erasure, and compliant disposal or recycling of electronic waste and batteries. Regulations vary by region, so verify local requirements.

#### Risk and Compliance

Costs of safety incidents, regulatory penalties, and reputational harm can be included as expected values. The risk-adjusted LCC is:

$$LCC_{risk} = LCC + \sum_{k} P_k \, I_k$$

where $P_k$ is the probability and $I_k$ is the cost impact of risk $k$.

### Calculation Methods

#### Discounted Lifecycle Cost

$$LCC = \sum_{t=0}^{N} \frac{C_t}{(1+r)^t} - \frac{V_N}{(1+r)^N}$$

where $C_t$ is the total cost in year $t$, $r$ is the discount rate, $N$ is the analysis period, and $V_N$ is the residual value at the end.

#### Present Value of a Constant Annual Cost

$$PV = A \cdot AF, \qquad AF = \frac{1 - (1+r)^{-N}}{r}$$

where $A$ is the annual cost and $AF$ is the annuity factor for payments at the end of each year.

#### Equivalent Annual Cost

$$EAC = \frac{LCC}{AF}$$

#### Real Versus Nominal Values

Use either real values (constant prices) with a real discount rate or nominal values (including inflation) with a nominal rate, never a mix. The relationship is:

$$r_{real} = \frac{1 + r_{nom}}{1 + i} - 1$$

where $i$ is the inflation rate.

#### Payback

$$T_{payback} = \frac{\Delta C_{initial}}{\Delta S_{annual}}$$

where $\Delta C_{initial}$ is the extra initial cost of the more expensive option and $\Delta S_{annual}$ is its annual saving. A discounted payback accumulates discounted savings until they cover the extra initial cost.

### Worked Example: Comparing Two PLC Platform Options

A packaging line needs a new control system. Two platform options are compared over $N = 12$ years using a real discount rate of $r = 7\%$. All cost values are illustrative assumptions, not benchmarks.

- **Option A:** lower hardware price; platform new to the site team.
- **Option B:** higher hardware price; platform already used elsewhere on site, with shared spares, mature library, and a longer vendor support horizon.

| Cost Element | Option A | Option B |
| --- | --- | --- |
| Hardware | $38,000 | $52,000 |
| Software licenses | $4,000 | $9,000 |
| Engineering (programming, design, documentation) | $52,000 | $45,000 |
| Installation and commissioning | $20,000 | $20,000 |
| Training | $6,000 | $3,000 |
| **Initial total (year 0)** | **$120,000** | **$129,000** |
| Support and subscriptions (per year) | $3,500 | $5,000 |
| Preventive maintenance (per year) | $2,500 | $2,500 |
| Cybersecurity management (per year) | $1,200 | $1,000 |
| Spares holding (per year) | $1,200 | $800 |
| Unplanned downtime events (per year) | 1.2 | 0.8 |
| Downtime per event | 3 h | 2 h |
| Platform refresh | $40,000 in year 9 | $30,000 in year 11 |
| Cost of lost production | $2,000 per hour | $2,000 per hour |
| Residual value | None | None |

**Python lifecycle cost model**

```python
N = 12          # analysis period (years)
R = 0.07        # real discount rate
CPH = 2000.0    # cost of unplanned downtime per hour (USD)

def af(r, n):
    return (1 - (1 + r) ** -n) / r

def pv(c, t, r):
    return c / (1 + r) ** t

options = {
    "A": {
        "initial": {"Hardware": 38000, "Software licenses": 4000, "Engineering": 52000,
                    "Installation and commissioning": 20000, "Training": 6000},
        "annual":  {"Support and subscriptions": 3500, "Preventive maintenance": 2500,
                    "Cybersecurity management": 1200, "Spares holding": 1200},
        "events": 1.2, "mttr": 3.0,
        "refresh": (9, 40000),
    },
    "B": {
        "initial": {"Hardware": 52000, "Software licenses": 9000, "Engineering": 45000,
                    "Installation and commissioning": 20000, "Training": 3000},
        "annual":  {"Support and subscriptions": 5000, "Preventive maintenance": 2500,
                    "Cybersecurity management": 1000, "Spares holding": 800},
        "events": 0.8, "mttr": 2.0,
        "refresh": (11, 30000),
    },
}

def tco(o, r=R, n=N, cph=CPH):
    a = af(r, n)
    initial = sum(o["initial"].values())
    om = sum(o["annual"].values()) * a
    down_hours = o["events"] * o["mttr"]
    down = down_hours * cph * a
    t, c = o["refresh"]
    refresh = pv(c, t, r)
    return {"Initial": initial, "Recurring O&M": om, "Downtime": down,
            "Refresh": refresh, "Total": initial + om + down + refresh,
            "down_hours": down_hours}

res = {k: tco(v) for k, v in options.items()}
a = af(R, N)
print(f"Annuity factor (r={R:.0%}, N={N}): {a:.4f}\n")
print(f"{'Component':<16}{'Option A':>12}{'Option B':>12}")
for k in ["Initial", "Recurring O&M", "Downtime", "Refresh", "Total"]:
    print(f"{k:<16}{res['A'][k]:>12,.0f}{res['B'][k]:>12,.0f}")
print(f"{'EAC':<16}{res['A']['Total']/a:>12,.0f}{res['B']['Total']/a:>12,.0f}")
print(f"{'Initial share':<16}{res['A']['Initial']/res['A']['Total']*100:>11.1f}%{res['B']['Initial']/res['B']['Total']*100:>11.1f}%")
print(f"{'Downtime share':<16}{res['A']['Downtime']/res['A']['Total']*100:>11.1f}%{res['B']['Downtime']/res['B']['Total']*100:>11.1f}%")
print(f"Difference (A - B): {res['A']['Total']-res['B']['Total']:,.0f}")

print("\nSensitivity to discount rate")
for r in (0.03, 0.07, 0.10):
    ta = tco(options["A"], r=r)["Total"]; tb = tco(options["B"], r=r)["Total"]
    print(f"  r={r:.0%}: A={ta:>9,.0f}  B={tb:>9,.0f}  A-B={ta-tb:>8,.0f}")

print("\nSensitivity to downtime cost per hour")
for c in (250, 500, 1000, 2000, 5000):
    ta = tco(options["A"], cph=c)["Total"]; tb = tco(options["B"], cph=c)["Total"]
    print(f"  {c:>5}/h: A={ta:>9,.0f}  B={tb:>9,.0f}  A-B={ta-tb:>8,.0f}")

# break-even downtime cost per hour
ta0 = tco(options["A"], cph=0)["Total"]; tb0 = tco(options["B"], cph=0)["Total"]
dh = res["A"]["down_hours"] - res["B"]["down_hours"]
be = (tb0 - ta0) / (dh * a)
print(f"\nBreak-even downtime cost: {be:,.0f} per hour (downtime hours/yr: A={res['A']['down_hours']:.1f}, B={res['B']['down_hours']:.1f})")

# payback
extra = res["B"]["Initial"] - res["A"]["Initial"]
def annual_total(o):
    return sum(o["annual"].values()) + o["events"] * o["mttr"] * CPH
sav = annual_total(options["A"]) - annual_total(options["B"])
print(f"Extra initial cost of B: {extra:,.0f}; annual saving: {sav:,.0f}; simple payback: {extra/sav:.2f} years")
cum = extra
for t in range(1, N + 1):
    cum -= pv(sav, t, R)
    if t == options["A"]["refresh"][0]:
        cum -= pv(options["A"]["refresh"][1], t, R)
    if t == options["B"]["refresh"][0]:
        cum += pv(options["B"]["refresh"][1], t, R)
    if cum <= 0:
        print(f"Discounted payback reached in year {t} (cumulative PV difference {cum:,.0f})")
        break

# redundancy example
H = 8000; c = 2000
single, redundant = 0.999, 0.9999
dh_s = H * (1 - single); dh_r = H * (1 - redundant)
print(f"\nRedundancy: expected downtime single={dh_s:.1f} h, redundant={dh_r:.1f} h, annual saving={(dh_s-dh_r)*c:,.0f}")
```

**Output**

```text
Annuity factor (r=7%, N=12): 7.9427

Component           Option A    Option B
Initial              120,000     129,000
Recurring O&M         66,719      73,867
Downtime              57,187      25,417
Refresh               21,757      14,253
Total                265,663     242,536
EAC                   33,448      30,536
Initial share          45.2%       53.2%
Downtime share         21.5%       10.5%
Difference (A - B): 23,127

Sensitivity to discount rate
  r=3%: A=  305,939  B=  275,098  A-B=  30,841
  r=7%: A=  265,663  B=  242,536  A-B=  23,127
  r=10%: A=  243,257  B=  224,686  A-B=  18,572

Sensitivity to downtime cost per hour
    250/h: A=  215,624  B=  220,297  A-B=  -4,673
    500/h: A=  222,773  B=  223,474  A-B=    -701
   1000/h: A=  237,070  B=  229,828  A-B=   7,242
   2000/h: A=  265,663  B=  242,536  A-B=  23,127
   5000/h: A=  351,444  B=  280,661  A-B=  70,783

Break-even downtime cost: 544 per hour (downtime hours/yr: A=3.6, B=1.6)
Extra initial cost of B: 9,000; annual saving: 3,100; simple payback: 2.90 years
Discounted payback reached in year 4 (cumulative PV difference -1,500)

Redundancy: expected downtime single=8.0 h, redundant=0.8 h, annual saving=14,400
```

Values are in USD present value, rounded, so components may differ from totals by a small amount.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 390" width="640" height="390" role="img" font-family="sans-serif">
<title>Present-Value Cost Breakdown by Option (svg_diagram)</title>
<text x="320" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Present-Value Cost Breakdown by Option (svg_diagram)</text>
<line x1="90" y1="60" x2="90" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="90" y1="300" x2="460" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="84" y1="214" x2="90" y2="214" stroke="currentColor" />
<line x1="84" y1="129" x2="90" y2="129" stroke="currentColor" />
<text x="80" y="304" text-anchor="end" font-size="11" fill="currentColor">0</text>
<text x="80" y="218" text-anchor="end" font-size="11" fill="currentColor">100k</text>
<text x="80" y="133" text-anchor="end" font-size="11" fill="currentColor">200k</text>
<rect x="140" y="197" width="100" height="103" fill="#5b9bd5" stroke="#555" />
<rect x="140" y="140" width="100" height="57" fill="#70ad47" stroke="#555" />
<rect x="140" y="91" width="100" height="49" fill="#e57373" stroke="#555" />
<rect x="140" y="72" width="100" height="19" fill="#ffb74d" stroke="#555" />
<text x="190" y="253" text-anchor="middle" font-size="12" fill="#111">120k</text>
<text x="190" y="173" text-anchor="middle" font-size="12" fill="#111">67k</text>
<text x="190" y="120" text-anchor="middle" font-size="12" fill="#111">57k</text>
<text x="190" y="86" text-anchor="middle" font-size="10" fill="#111">22k</text>
<text x="190" y="64" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Total 265.7k</text>
<rect x="330" y="189" width="100" height="111" fill="#5b9bd5" stroke="#555" />
<rect x="330" y="126" width="100" height="63" fill="#70ad47" stroke="#555" />
<rect x="330" y="104" width="100" height="22" fill="#e57373" stroke="#555" />
<rect x="330" y="92" width="100" height="12" fill="#ffb74d" stroke="#555" />
<text x="380" y="249" text-anchor="middle" font-size="12" fill="#111">129k</text>
<text x="380" y="162" text-anchor="middle" font-size="12" fill="#111">74k</text>
<text x="380" y="119" text-anchor="middle" font-size="12" fill="#111">25k</text>
<text x="436" y="102" text-anchor="start" font-size="10" fill="currentColor">14k</text>
<text x="380" y="84" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Total 242.5k</text>
<text x="190" y="322" text-anchor="middle" font-size="13" fill="currentColor">Option A</text>
<text x="380" y="322" text-anchor="middle" font-size="13" fill="currentColor">Option B</text>
<rect x="480" y="100" width="14" height="14" fill="#5b9bd5" stroke="#555" />
<text x="500" y="112" font-size="12" fill="currentColor">Initial (CAPEX)</text>
<rect x="480" y="125" width="14" height="14" fill="#70ad47" stroke="#555" />
<text x="500" y="137" font-size="12" fill="currentColor">Recurring O and M</text>
<rect x="480" y="150" width="14" height="14" fill="#e57373" stroke="#555" />
<text x="500" y="162" font-size="12" fill="currentColor">Downtime</text>
<rect x="480" y="175" width="14" height="14" fill="#ffb74d" stroke="#555" />
<text x="500" y="187" font-size="12" fill="currentColor">Platform refresh</text>
<text x="320" y="360" text-anchor="middle" font-size="11" fill="currentColor">Illustrative values in USD: 12-year period, 7 percent real discount rate, downtime at 2,000 USD per hour</text>
</svg>

#### Interpretation

- Option B costs 9,000 more initially, yet its lifecycle cost is about 23,100 lower in present-value terms. The extra initial investment is recovered in about 2.9 years undiscounted, and in year 4 on a discounted basis.
- Option A's lower hardware price is partly offset by higher engineering and training cost, and its higher failure frequency and longer repair time add a large downtime cost.
- The ranking depends strongly on the cost of lost production. The break-even point is roughly 544 per hour. Below it Option A is cheaper, and above it Option B is cheaper. For a line where downtime is costly, Option B is preferred. For a non-critical function with cheap downtime, Option A may be a sensible choice.
- The ranking is stable across the tested discount rates (3% to 10%). A lower discount rate increases the advantage of Option B because future costs weigh more.
- Reliability inputs (events per year and downtime per event) are assumptions. In real studies they should be based on vendor reliability data, field history, and credible estimates of repair logistics, and they should be tested in sensitivity analysis.

### Performing a TCO Analysis

```mermaid
flowchart TD
    A["Define objective, scope, and alternatives"] --> B["Set analysis period, discount rate, and cost boundary"]
    B --> C["Build Cost Breakdown Structure"]
    C --> D["Collect data: quotes, CMMS history, vendor lifecycle notices"]
    D --> E["Estimate cost per element and timing"]
    E --> F["Calculate present value, EAC, and totals"]
    F --> G["Sensitivity, scenario, and risk analysis"]
    G --> H{"Ranking stable under key assumptions?"}
    H -->|"No"| I["Refine data for dominant cost drivers"]
    I --> E
    H -->|"Yes"| J["Document assumptions and recommend option"]
    J --> K["Track actual costs and update model at stage gates"]
```

#### Step Details

1. **Define the objective and alternatives.** State the decision (for example, select a platform, justify redundancy, choose a maintenance strategy). Alternatives must deliver the same service level, or differences in capability must be valued.
2. **Set the boundary and basis.** Decide the analysis period, discount rate, real or nominal basis, and which costs (internal labor, lost production, training time) are included.
3. **Build a Cost Breakdown Structure.** Use a consistent structure for all alternatives to avoid omissions and double counting.
4. **Collect data.** Use quotes, price lists, support contracts, maintenance records, production loss data, vendor lifecycle notices, and internal rate cards.
5. **Estimate costs and timing.** Record when each cost occurs, including periodic costs such as refresh and battery replacement.
6. **Calculate.** Compute present value, total LCC, and EAC for each alternative.
7. **Test the results.** Use sensitivity analysis on the main drivers (downtime cost, discount rate, failure rate, analysis period), scenario analysis, and break-even analysis. Monte Carlo simulation can model uncertainty when inputs are expressed as distributions.
8. **Decide and document.** Record the recommendation, assumptions, data sources, and open uncertainties.
9. **Track and update.** Compare actual costs to estimates, update the model at stage gates, and feed findings into future analyses.

### Data Sources and Estimating Guidance

| Cost Element | Typical Data Sources |
| --- | --- |
| Hardware and licenses | Vendor quotations, price lists, framework agreements |
| Engineering | Estimates from similar projects, I/O-based productivity data, rate cards |
| Installation and commissioning | Contractor quotes, historical project actuals |
| Training | Course fees, trainee time, trainer cost |
| Maintenance | CMMS work orders, maintenance plans, support contracts |
| Failure and downtime | Maintenance history, alarm and event logs, production records, vendor reliability data |
| Lost production | Finance and production data (contribution margin per hour, penalties, scrap) |
| Spares | Spare parts list, lead times, holding rate policy |
| Cybersecurity | Security program budget, patch cycle effort, tool subscriptions |
| Obsolescence | Vendor lifecycle notices, obsolescence register |
| Disposal | Waste handling quotes, regulatory requirements |

A defensible downtime cost per hour should be agreed with finance and operations. It should reflect lost margin (not only lost revenue), possible penalties, recovery overtime, and quality losses, and it should distinguish between lost production that can be recovered later and production that is permanently lost.

### Repair, Replace, or Migrate Decisions

```mermaid
flowchart TD
    A["Existing PLC system under review"] --> B{"Vendor support and spares available for remaining planned life?"}
    B -->|"Yes"| C{"Failure rate and maintenance cost acceptable?"}
    C -->|"Yes"| D["Continue operation with maintenance and spares plan"]
    C -->|"No"| E["Evaluate targeted repair or partial replacement"]
    B -->|"No"| F{"Spares or last-time buy feasible at acceptable cost and risk?"}
    F -->|"Yes"| G["Secure spares and set a dated migration trigger"]
    F -->|"No"| H["Plan migration to a supported platform"]
    D --> I["Re-evaluate at each review cycle"]
    E --> J["Compare options by lifecycle cost and risk"]
    G --> J
    H --> J
```

| Option | Advantages | Cost and Risk Considerations |
| --- | --- | --- |
| Continue as-is | No immediate capital spending | Rising failure risk, scarce spares, skills loss, security exposure |
| Last-time buy of spares | Postpones migration | Holding cost, shelf life, risk that stock is insufficient |
| Partial replacement | Targets weak components | May create mixed-platform complexity |
| Like-for-like replacement | Minimal change | May simply restart the obsolescence clock |
| Full migration | Supported platform, modern features | Highest project cost, conversion and revalidation effort, cutover downtime |
| Phased migration | Spreads cost and risk | Longer period of mixed systems, interface complexity |

#### Obsolescence Register Fields

| Field | Purpose |
| --- | --- |
| Item and part number | Identification |
| Quantity installed and spares on hand | Exposure assessment |
| Vendor lifecycle status and announced dates | Timing of end of sale and end of support |
| Replacement candidate | Migration path |
| Migration complexity | Effort and risk estimate |
| Consequence of failure | Criticality |
| Planned action and date | Last-time buy, migration, or monitor |
| Owner and review date | Accountability |

### Documentation and Governance

Lifecycle cost information should be part of the engineering documentation set so that it is reviewable and updatable.

| Document | Role |
| --- | --- |
| LCC or TCO model and report | Calculation, results, sensitivity analysis |
| Assumptions register | Records each assumption, source, owner, and date |
| Spare parts list and spares strategy | Basis for holding cost and downtime risk |
| Maintenance plan | Basis for recurring maintenance cost |
| Obsolescence register | Basis for refresh timing and cost |
| Handover documents | Drive mean time to repair and modification cost |
| Cost tracking record | Actual versus estimated cost for continuous improvement |

Good practice is to review the model at every project stage gate (concept, design freeze, handover) and at periodic operational reviews. Actual maintenance and downtime data collected after handover should replace early assumptions. Comparing estimates with actuals improves future estimates and builds confidence in lifecycle analysis.

### Common Pitfalls

- Comparing only purchase prices and ignoring engineering, training, licensing, and support
- Omitting downtime cost, or using an unrealistic or unagreed cost per hour
- Using alternatives with different service levels without adjusting for the difference
- Mixing real and nominal values, or applying an inconsistent discount rate
- Ignoring the timing of costs, such as treating a year-11 refresh like a year-1 expense
- Ignoring internal labor and trainee time because it does not appear in the project budget
- Underestimating obsolescence and migration costs
- Ignoring cybersecurity operating costs
- Optimistic reliability estimates with no sensitivity analysis
- Double counting costs across categories
- Including sunk costs in forward-looking decisions
- Using analysis periods that are too short for long-lived assets or not aligned with vendor support horizons
- Treating the analysis as a one-time exercise and never comparing it with actual costs

### Best Practice Checklist

1. State the decision, alternatives, service level, and cost boundary clearly.
2. Choose the analysis period and discount rate according to organizational policy and asset life.
3. Use a common Cost Breakdown Structure for all options.
4. Include engineering, training, licensing, maintenance, spares, cybersecurity, downtime, refresh, and disposal costs.
5. Agree the cost of downtime with finance and operations.
6. Base reliability assumptions on data and test them with sensitivity analysis.
7. Check vendor product lifecycle status and plan for obsolescence.
8. Use consistent real or nominal values throughout.
9. Include risk-adjusted costs where significant risks exist.
10. Document assumptions, sources, and results in the engineering records.
11. Review and update the model at each stage gate and compare with actual costs.
12. Capture lessons learned to calibrate future estimates.

**Conclusion**

Total cost of ownership and lifecycle cost analysis provide the economic basis for choosing and managing PLC-based control systems over their whole life. By looking beyond purchase price to engineering effort, training, licensing, maintenance, spares, cybersecurity, downtime, and migration, and by converting costs to a common present-value basis, owners can compare alternatives fairly. The worked example shows that the option with the lowest hardware price can have the highest lifecycle cost once reliability and support are included, and that the ranking depends strongly on assumptions such as the cost of downtime. Sensitivity analysis, documented assumptions, and tracking of actual costs make the analysis credible and keep it useful throughout the life of the system.

**Related Topics**

- Reliability, availability, and maintainability (RAM) analysis for control systems
- Spare parts strategy and inventory optimization
- Obsolescence management and platform migration planning
- Software licensing models and vendor selection
- Preventive, predictive, and condition-based maintenance strategies
- Cost estimating methods and estimate classes for automation projects
- Net present value, internal rate of return, and discounted payback
- Redundancy architectures and their cost-benefit evaluation
- Cybersecurity lifecycle management for industrial control systems
- Asset management frameworks (ISO 55000 series)
- Project handover documentation and maintenance planning