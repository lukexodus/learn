## Incoming Inspection and Sampling Plans


### Purpose and Scope

**Incoming inspection** (also called receiving inspection) is the verification of purchased material, components, or sub-assemblies at the point where custody transfers from a supplier to a buyer. **Acceptance sampling** is the statistical method that decides whether to accept or reject a lot by examining only a sample of it, rather than 100% of the units.

In a multi-tier supply chain, each buyer-supplier interface is a separate acceptance point. A Tier-1 assembler receives from Tier-2 suppliers, who in turn receive from Tier-3 raw-material or commodity suppliers. Each interface needs a defined inspection policy because:

- Defects that escape one tier become more expensive to find at every later stage (line stoppage, rework, recall, warranty).
- The buyer cannot economically inspect everything, and 100% inspection is not perfectly effective either.
- Contractual responsibility, such as rejection rights, chargebacks, and corrective action, usually hinges on a documented acceptance criterion.

**Key Points**

- Incoming inspection is a risk-transfer control, not a substitute for process control at the supplier.
- A sampling plan is a statistical contract: it fixes the sample size $n$, the acceptance number $c$, and the risks both parties accept.
- The inspection effort should scale with supplier performance, part criticality, and process evidence, not with a fixed habit.

### Where Incoming Inspection Sits in a Tiered Structure

| Interface | Typical buyer concern | Typical inspection posture |
| --- | --- | --- |
| OEM ← Tier-1 | Assembly/system conformance, safety, regulatory | Audit-based, certification, first-article, periodic requalification |
| Tier-1 ← Tier-2 | Component fit, function, and cost of line stoppage | Lot-by-lot attribute sampling, variables sampling on key characteristics, skip-lot for qualified suppliers |
| Tier-2 ← Tier-3 | Material composition, lot homogeneity, certificates | Certificate of analysis (COA) verification plus periodic independent lab confirmation |

Requirements typically flow down through a **supplier quality agreement (SQA)**, which states the characteristics to inspect, the defect classification, the AQL or acceptance criteria, the measurement methods, and the response to rejections. Without flow-down, a Tier-1 may reject a lot for a characteristic that the Tier-3 never knew was controlled.

```mermaid
flowchart TD
    A["Goods receipt"] --> B["Document check: PO, packing list, COA, traceability"]
    B --> C{"Documents valid?"}
    C -- No --> Q["Quarantine and notify supplier"]
    C -- Yes --> D{"Supplier status"}
    D -- "Certified or dock-to-stock" --> E["Skip-lot or audit-only check"]
    D -- "Normal" --> F["Draw random sample per plan"]
    D -- "Probation" --> G["Tightened plan or 100 percent screening"]
    F --> H["Inspect and test sample"]
    G --> H
    E --> L
    H --> I{"Defects found less than or equal to Ac?"}
    I -- Yes --> L["Accept lot and release to stock"]
    I -- No --> Q
    Q --> M["MRB disposition: return, sort, rework, use as is, scrap"]
    M --> N["Issue SCAR"]
    L --> O["Update scorecard and switching state"]
    N --> O
```

### Inspection Strategy Spectrum

| Strategy | When it fits | Limitation |
| --- | --- | --- |
| 100% inspection (screening) | Critical characteristics, new or probationary suppliers, containment after a rejection | Costly, and inspector fatigue means it is not perfectly effective |
| Lot-by-lot sampling | Continuing supply with measurable defect rates | Detects only lot-level problems that the sample reveals |
| Skip-lot sampling | Suppliers with a documented record of consistent acceptance | Needs a reliable qualification and requalification process |
| Certification / dock-to-stock | Suppliers with proven process capability, audited systems, and trustworthy COAs | Relies on supplier data integrity, so it needs periodic verification |
| No inspection | Defect cost is trivial relative to inspection cost | Only justified by the economic rule below |

#### Economic Rule for Choosing Between Strategies

Let $k_1$ be the cost to inspect one unit and $k_2$ the cost incurred when one defective unit passes undetected into the next stage. With $p$ as the lot's fraction defective:

- If $p > k_1/k_2$, inspect every unit (100% screening).
- If $p < k_1/k_2$, inspect nothing and rely on the supplier's process.

This is the classic "kp rule" often attributed to W. Edwards Deming. It assumes inspection is perfectly effective and that the incoming $p$ is stable and known, so treat the result as a guide rather than a precise cutoff.

**Example**

Inspecting a part costs $0.40 per unit, and a defective unit that reaches final assembly costs $25 to diagnose and repair. The break-even fraction defective is $0.40/25 = 0.016$, or 1.6%. Below 1.6% defective, blanket inspection costs more than the defects it would catch. Above it, screening is cheaper. In practice a sampling plan sits between these extremes, because $p$ is unknown and varies lot to lot.

### Defect Classification and Characteristic Types

| Class | Meaning | Typical AQL practice |
| --- | --- | --- |
| Critical | Could cause injury, safety hazard, or regulatory violation | Zero tolerance, often 100% inspection or an AQL of 0 |
| Major | Likely to cause failure or materially reduce usability | Tighter AQL, commonly in the 0.65–2.5% range |
| Minor | Departs from specification but does not affect function | Looser AQL, commonly around 4.0% |

The numeric AQL ranges above are common industry conventions, not requirements of any standard. The SQA defines what applies in a given relationship.

Characteristics also fall into two data types:

- **Attributes** are pass/fail or count data (scratch present or absent, number of defects per unit). They are quick to inspect but need larger samples.
- **Variables** are measured values (diameter, viscosity, torque). They carry more information per unit and allow smaller samples, but they require a valid measurement system and, for the standard plans, a roughly normal distribution.

### Acceptance Sampling Fundamentals

#### Terminology

| Term | Symbol | Meaning |
| --- | --- | --- |
| Lot size | $N$ | Units in the submitted lot |
| Sample size | $n$ | Units inspected |
| Acceptance number | $c$ or Ac | Maximum nonconforming units (or defects) allowed in the sample for acceptance |
| Rejection number | Re | Minimum count that triggers rejection (equals Ac + 1 in single sampling) |
| Acceptable quality limit | AQL | The quality level that is the worst tolerable process average for a continuing series of lots |
| Limiting quality (LQ), also LTPD/RQL | $p_2$ | A poor quality level that the plan should rarely accept |
| Producer's risk | $\alpha$ | Probability a good lot (quality $p_1$) is rejected |
| Consumer's risk | $\beta$ | Probability a bad lot (quality $p_2$) is accepted |
| Probability of acceptance | $P_a$ | Probability a lot of quality $p$ is accepted |
| Average outgoing quality | AOQ | Average fraction defective in lots after sampling and rectification |
| Average outgoing quality limit | AOQL | Maximum of the AOQ curve |
| Average total inspected | ATI | Average units inspected per lot, including screening of rejected lots |
| Average sample number | ASN | Expected number inspected per lot (relevant for double, multiple, and sequential plans) |

AQL is a quality level, not a promise of acceptance probability. For published plans, $P_a$ at the AQL is typically high but varies by plan, as the tables below show.

#### Probability Models

The probability of acceptance depends on how the sample count of nonconforming units is modeled.

**Hypergeometric** (exact, for sampling without replacement from a finite lot containing $D$ nonconforming units):

$$P_a = \sum_{d=0}^{c} \frac{\binom{D}{d}\binom{N-D}{n-d}}{\binom{N}{n}}$$

**Binomial** (standard approximation when the sample is a small share of the lot, roughly $n/N < 0.10$):

$$P_a = \sum_{d=0}^{c} \binom{n}{d} p^{d} (1-p)^{n-d}$$

**Poisson** (approximation for large $n$ and small $p$, with $\lambda = np$):

$$P_a \approx \sum_{d=0}^{c} \frac{e^{-\lambda}\lambda^{d}}{d!}$$

**Example**

A lot of $N=200$ contains $D=4$ nonconforming units (2%). The plan is $n=32$, $c=1$.

- Hypergeometric $P_a = 0.8790$
- Binomial $P_a = 0.8660$

The difference arises because the sample here is 16% of the lot, so sampling without replacement matters. For a plan of $n=125$, $c=3$ at $p=1\%$, the Poisson approximation gives $0.9618$ against a binomial value of $0.9626$.

### Operating Characteristic (OC) Curves

An **OC curve** plots $P_a$ against the lot's true fraction defective $p$. It describes exactly what a plan does: it accepts good lots most of the time and rejects bad lots most of the time, with a transition region in between.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 430" width="640" height="430" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="640" height="430" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">OC Curves for Three Single Sampling Plans (svg_diagram)</text>

<g stroke="#dddddd" stroke-width="1">
<line x1="70" y1="50" x2="590" y2="50" />
<line x1="70" y1="127.5" x2="590" y2="127.5" />
<line x1="70" y1="205" x2="590" y2="205" />
<line x1="70" y1="282.5" x2="590" y2="282.5" />
<line x1="139.33" y1="50" x2="139.33" y2="360" />
<line x1="208.67" y1="50" x2="208.67" y2="360" />
<line x1="278" y1="50" x2="278" y2="360" />
<line x1="347.33" y1="50" x2="347.33" y2="360" />
<line x1="416.67" y1="50" x2="416.67" y2="360" />
<line x1="486" y1="50" x2="486" y2="360" />
<line x1="555.33" y1="50" x2="555.33" y2="360" />
</g>

<g stroke="#111111" stroke-width="1.5">
<line x1="70" y1="50" x2="70" y2="360" />
<line x1="70" y1="360" x2="590" y2="360" />
</g>

<g font-size="11" fill="#333333" text-anchor="end">
<text x="64" y="364">0.00</text>
<text x="64" y="286.5">0.25</text>
<text x="64" y="209">0.50</text>
<text x="64" y="131.5">0.75</text>
<text x="64" y="54">1.00</text>
</g>

<g font-size="11" fill="#333333" text-anchor="middle">
<text x="70" y="377">0</text>
<text x="139.33" y="377">2</text>
<text x="208.67" y="377">4</text>
<text x="278" y="377">6</text>
<text x="347.33" y="377">8</text>
<text x="416.67" y="377">10</text>
<text x="486" y="377">12</text>
<text x="555.33" y="377">14</text>
</g>
<text x="330" y="396" text-anchor="middle" font-size="12" fill="#111111">Lot fraction defective p (%)</text>
<text x="18" y="205" text-anchor="middle" font-size="12" fill="#111111" transform="rotate(-90 18 205)">Probability of acceptance Pa</text>

<polyline fill="none" stroke="#1f77b4" stroke-width="2.5" points="70,50 87.33,52.39 104.67,64.45 139.33,116.84 174,183.89 208.67,243.81 243.33,288.51 347.33,347.48 416.67,356.68 590,359.91" />
<polyline fill="none" stroke="#d62728" stroke-width="2.5" points="70,50 87.33,51.15 104.67,61.59 139.33,124.8 174,210.77 208.67,279.62 243.33,321.62 347.33,357.43 416.67,359.69 590,360" />
<polyline fill="none" stroke="#2ca02c" stroke-width="2.5" stroke-dasharray="6,4" points="70,50 87.33,95.94 104.67,135.25 139.33,197.59 174,243.04 208.67,276.05 243.33,299.95 347.33,338.49 416.67,349.37 590,358.29" />

<g font-size="12" fill="#111111">
<line x1="400" y1="70" x2="430" y2="70" stroke="#1f77b4" stroke-width="2.5" />
<text x="436" y="74">n = 80, c = 2</text>
<line x1="400" y1="90" x2="430" y2="90" stroke="#d62728" stroke-width="2.5" />
<text x="436" y="94">n = 125, c = 3</text>
<line x1="400" y1="110" x2="430" y2="110" stroke="#2ca02c" stroke-width="2.5" stroke-dasharray="6,4" />
<text x="436" y="114">n = 32, c = 0</text>
</g>
</svg>

**Output**

Probability of acceptance, computed with the binomial model (independent units, lot much larger than the sample):

| True $p$ | $n=80, c=2$ | $n=125, c=3$ | $n=200, c=5$ | $n=32, c=0$ |
| --- | --- | --- | --- | --- |
| 0.5% | 0.9923 | 0.9963 | 0.9994 | 0.8518 |
| 1% | 0.9534 | 0.9626 | 0.9840 | 0.7250 |
| 2% | 0.7844 | 0.7587 | 0.7867 | 0.5239 |
| 3% | 0.5681 | 0.4814 | 0.4432 | 0.3773 |
| 4% | 0.3748 | 0.2593 | 0.1856 | 0.2708 |
| 5% | 0.2306 | 0.1238 | 0.0623 | 0.1937 |
| 8% | 0.0404 | 0.0083 | 0.0010 | 0.0694 |
| 10% | 0.0107 | 0.0010 | 0.0000 | 0.0343 |
| 15% | 0.0003 | 0.0000 | 0.0000 | 0.0055 |

**Key Points**

- Larger $n$ with a proportionally scaled $c$ makes the curve steeper, so the plan discriminates better between good and bad lots.
- Sample size is driven mainly by the discrimination needed, not by lot size. Doubling the lot does not double the sample.
- The $c=0$ plan ($n=32$) accepts only 72.5% of lots at 1% defective, while the $n=80, c=2$ plan accepts 95.3%. Zero-acceptance plans are harsher on good suppliers at low defect levels.
- Two plans with similar $P_a$ at the AQL can behave very differently at higher defect rates, which is why the whole curve matters.

### Types of Sampling Plans

| Plan type | Procedure | Strength | Weakness |
| --- | --- | --- | --- |
| Single | Draw $n$, accept if defects $\le c$, else reject | Simple to run and audit | Largest average sample |
| Double | Draw $n_1$; accept, reject, or draw a second $n_2$ based on the count | Lower ASN when lots are clearly good or bad | More administration |
| Multiple | Up to several small stages | Even lower ASN | Complex to administer |
| Sequential | Inspect unit by unit against accept/reject boundaries | Smallest ASN on average | Practical only when units are inspected one at a time |
| Variables | Measure a characteristic, compute mean and standard deviation | Smaller $n$ for the same protection | Needs normality and a valid measurement system |
| Skip-lot | Inspect only a fraction of lots from qualified suppliers | Lower inspection cost | Needs a strict qualification and reversion rule |

For double sampling with the first-stage decision probability $P_{decide,1}$, the expected inspection load is:

$$ASN = n_1 + n_2\,(1 - P_{decide,1})$$

### Standards-Based Plans: ANSI/ASQ Z1.4 (ISO 2859-1)

ANSI/ASQ Z1.4 (technically equivalent in structure to ISO 2859-1) is an AQL-indexed system for lot-by-lot attribute sampling of continuing series of lots. The companion variables standard is ANSI/ASQ Z1.9 (ISO 3951). Skip-lot procedures are covered in ISO 2859-3, and isolated lots use limiting-quality-indexed plans (ISO 2859-2).

#### Procedure

1. Determine lot size $N$.
2. Choose an inspection level: general levels I, II (default), or III, or special levels S-1 to S-4 for destructive or costly tests.
3. Read the sample size code letter from the table of lot size versus level.
4. Choose the AQL, possibly separately for critical, major, and minor defects.
5. Read $n$, Ac, and Re from the single, double, or multiple sampling table for the current severity (normal, tightened, or reduced).
6. Apply the switching rules after each lot.

**Example**

A Tier-1 plant receives lots of 2,000 connectors. The SQA specifies general level II and an AQL of 1.0% for major defects. Under the standard's level II table, a lot of 1,201–3,200 units maps to code letter K, which gives $n=125$.

| Code letter | Lot size (level II) | $n$ | Ac / Re at AQL 1.0% (normal) |
| --- | --- | --- | --- |
| J | 501–1,200 | 80 | 2 / 3 |
| K | 1,201–3,200 | 125 | 3 / 4 |
| L | 3,201–10,000 | 200 | 5 / 6 |

These values match the plans in the OC table above. Verify them against the current licensed edition of the standard before contractual use, since tables and editions can differ.

For the 2,000-unit lot, inspect 125 connectors:

- 3 or fewer defective: accept the lot.
- 4 or more defective: reject.
- If the true lot quality is 1% defective, $P_a = 0.9626$. If it is 3%, $P_a = 0.4814$.

#### Switching Rules

| Transition | Condition (summary) |
| --- | --- |
| Normal → Tightened | 2 of 5 consecutive lots rejected on original inspection |
| Tightened → Normal | 5 consecutive lots accepted |
| Normal → Reduced | 10 consecutive lots accepted, defect count in those samples within the table limit, steady production, and approval by the responsible authority |
| Reduced → Normal | A lot is rejected, production becomes irregular, or other conditions warrant return |
| Tightened → Discontinue | 10 consecutive lots remain under tightened inspection, so suspend inspection until the supplier improves |

The rules above are a summary of the standard's logic. The exact wording and limit-number tables are in the standard itself.

### Zero-Acceptance (c = 0) Plans

Zero-acceptance plans, such as the Squeglia-style tables, set $c=0$ and vary only $n$. They are popular where any defect is unwelcome, and they simplify the decision rule: one defect rejects the lot.

For a confidence-style design, choose $n$ so that a lot at the limiting quality $p_2$ is accepted with probability at most $\beta$:

$$n = \left\lceil \frac{\ln \beta}{\ln(1-p_2)} \right\rceil$$

**Example**

With $\beta = 0.10$:

- $p_2 = 10\%$ gives $n = 22$.
- $p_2 = 5\%$ gives $n = 45$.

If 22 randomly drawn units are all conforming, one can state with about 90% confidence that the lot is not worse than 10% defective (assuming independence and a lot much larger than the sample).

Pros and cons:

- Simple and strict, with low sample sizes for coarse protection.
- A steep initial drop in $P_a$ means a supplier running at a low true defect rate still sees frequent rejections (72.5% acceptance at 1% defective for $n=32$).
- Because of that, a $c=0$ plan can drive rejection-handling cost up without improving real protection, so compare the full OC curve before adopting one.

### Designing a Custom Plan from Two Points

When the standard tables do not fit, specify two points on the OC curve:

- A good quality level $p_1$ that should be accepted with probability at least $1-\alpha$.
- A poor quality level $p_2$ that should be accepted with probability at most $\beta$.

Then find the smallest $n$ and a $c$ that satisfy both conditions.

**Example**

Requirements: $p_1 = 1\%$ with $\alpha = 0.05$, and $p_2 = 6\%$ with $\beta = 0.10$.

The smallest plan found by exhaustive search is $n = 110$, $c = 3$:

- $P_a(1\%) = 0.9750$, which meets the requirement of at least 0.95.
- $P_a(6\%) = 0.0980$, which meets the requirement of at most 0.10.

```python
from scipy.stats import binom, hypergeom

def pa_binomial(n, c, p):
    return binom.cdf(c, n, p)

def pa_hypergeom(N, n, c, D):
    return hypergeom.cdf(c, N, D, n)

def design_plan(p1, alpha, p2, beta, max_n=2000, max_c=30):
    for n in range(1, max_n + 1):
        for c in range(0, max_c):
            if pa_binomial(n, c, p1) >= 1 - alpha and pa_binomial(n, c, p2) <= beta:
                return n, c
    return None

print(design_plan(0.01, 0.05, 0.06, 0.10))   # (110, 3)
print(pa_hypergeom(200, 32, 1, 4))           # about 0.8790
print(pa_binomial(125, 3, 0.01))             # about 0.9626
```

### Variables Sampling Plans

Variables plans measure the characteristic on each sampled unit and judge the lot from the sample mean $\bar{x}$ and standard deviation $s$. For a single upper specification limit $U$ (the k-method):

$$Q_U = \frac{U - \bar{x}}{s}$$

Accept the lot if $Q_U \ge k$, where $k$ comes from the plan table for the chosen AQL and sample size. For a lower limit $L$, use $Q_L = (\bar{x} - L)/s$. Two-sided specifications need either a combined estimate of the percent nonconforming or the standard's form-2 procedure.

**Example**

A diameter has an upper limit of 10.30 mm. Seven sampled units measure 10.12, 10.15, 10.09, 10.18, 10.11, 10.14, and 10.13 mm.

- $\bar{x} = 70.92/7 \approx 10.131$ mm
- $s \approx 0.0291$ mm
- $Q_U = (10.30 - 10.131)/0.0291 \approx 5.79$

Compare $Q_U$ with the plan's $k$ value from the standard's table. A margin this large would clear any practical acceptability constant. The point is the mechanism: the plan uses the full measured spread, not just a pass/fail count.

Requirements and cautions:

- The characteristic should be approximately normally distributed. Test or justify this, because heavy tails or mixed populations break the plan's assumed protection.
- The measurement system must be capable. A poor gauge repeatability and reproducibility (R&R) result inflates $s$ and distorts decisions.
- Variables plans give the same OC protection with smaller samples than attribute plans, but each unit costs more to inspect.

### Average Outgoing Quality and Rectifying Inspection

Under **rectifying inspection**, rejected lots are 100% screened and defective units are replaced with good ones before release. For lot size $N$, sample size $n$, and true fraction defective $p$:

$$AOQ = \frac{P_a \, p \, (N - n)}{N}$$



$$ATI = n + (1 - P_a)(N - n)$$

**Example**

Hypothetical single plan $n = 80$, $c = 2$, applied to lots of $N = 2000$ under rectifying inspection (binomial model):

| Incoming $p$ | $P_a$ | AOQ | ATI (units/lot) |
| --- | --- | --- | --- |
| 1% | 0.9534 | 0.92% | 169.4 |
| 3% | 0.5681 | 1.64% | 909.2 |
| 5% | 0.2306 | 1.11% | 1557.2 |

The AOQ rises, peaks, then falls as incoming quality worsens, because bad lots get screened. The peak, the AOQL, is about 1.64% near $p \approx 2.8\%$ for this plan.

**Key Points**

- The AOQL gives a worst-case bound on average outgoing quality, but only if rejected lots are truly rectified.
- If rejected lots are merely returned to the supplier and the same material comes back unsorted, the AOQ guarantee does not hold.
- ATI shows the hidden cost of poor supplier quality: at 5% incoming defects, average inspection climbs to roughly 78% of the lot.

### Sampling Practice and Pitfalls

- **Randomness.** Every unit in the lot must have an equal chance of selection. Sampling only from the top layer of a pallet or the first cartons opened biases the result in favor of the supplier's packing order.
- **Lot formation.** A lot should be homogeneous: one production run, one date code, one cavity or machine where feasible. Mixing lots dilutes defects and makes the plan's assumptions invalid. Where homogeneity is doubtful, stratify the sample across date codes, cartons, or pallets.
- **Lot splitting and blending.** Suppliers can game an AQL system by padding a lot with good units or splitting a bad batch across several lots. SQAs should define lot identity and traceability.
- **Destructive and costly tests.** Use special inspection levels or small-sample plans with a clearly accepted consumer risk, and document that risk.
- **Measurement system.** Calibrated gauges, defined methods, and trained inspectors are prerequisites. A sampling plan cannot compensate for an unreliable measurement.
- **Inspection error.** Human visual inspection misses some defects, so a plan's stated $P_a$ describes sampling risk only, not inspection error on top of it.
- **Assumption limits.** Binomial and Poisson figures assume independent units and stable process quality within the lot. Behavior may vary when defects cluster.

### Integrating Inspection with Tiered Supplier Management

#### Supplier-Rating-Driven Inspection

| Supplier status | Evidence | Inspection response |
| --- | --- | --- |
| Qualified / certified | Sustained acceptance, capable processes (for example a high process capability index), valid audits, trustworthy COAs | Reduced or skip-lot sampling, periodic verification |
| Standard | Acceptable history | Normal sampling plan |
| Probationary | Recent rejections, process changes, or new source | Tightened sampling or 100% screening of critical characteristics |
| Disqualified | Repeated failures without effective corrective action | Suspend or resource |

#### Supporting Controls

- **First article inspection and production part approval.** Verify the first production lot against the full specification before regular sampling begins (for example AS9102 in aerospace or PPAP in automotive).
- **COA verification.** A COA is supplier-generated data. Verify it periodically by independent testing, and check that lot numbers on the certificate match the delivered material.
- **Sub-tier visibility.** A Tier-1 should require Tier-2 suppliers to apply equivalent controls to their own sources, so a failure at Tier-3 is caught before it reaches the Tier-1 dock.
- **Nonconformance handling.** Rejected lots go to quarantine, a Material Review Board (MRB) decides disposition (return, sort, rework, use-as-is under deviation, or scrap), and a Supplier Corrective Action Request (SCAR) drives root-cause correction.
- **Scorecard metrics.** Track lot acceptance rate, parts per million defective:

$$PPM = \frac{\text{defective units found}}{\text{units inspected}} \times 10^{6}$$

Also track SCAR closure time and delivery performance. These feed the switching rules and supplier status.

**Conclusion**

Incoming inspection works best as a risk-calibrated control rather than a fixed ritual. A sampling plan should be chosen by looking at its full OC curve, the inspection effort should respond to supplier evidence through switching and skip-lot rules, and each tier's requirements should be written into the quality agreement so the plan means the same thing to both parties. Sampling controls the buyer's risk at the dock, but lasting quality improvement still comes from process control and corrective action at the source.

**Related Topics**

- Supplier quality agreements and requirement flow-down across tiers
- Statistical process control and process capability indices as inspection-reduction evidence
- Measurement system analysis (gauge R&R) for inspection reliability
- Skip-lot and continuous sampling procedures
- First article inspection and production part approval processes
- Material Review Board dispositions and supplier corrective action
- Supplier scorecards, PPM tracking, and supplier development programs
- Sampling for destructive testing and reliability acceptance tests