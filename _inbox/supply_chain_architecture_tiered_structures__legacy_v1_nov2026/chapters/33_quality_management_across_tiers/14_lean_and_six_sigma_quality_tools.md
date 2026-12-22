## Lean and Six Sigma Quality Tools


### Overview and Scope

**Lean** is a management approach, derived largely from the Toyota Production System, that maximizes customer value by removing waste and improving flow. **Six Sigma** is a data-driven approach that reduces process variation and defects through a structured problem-solving method, most often DMAIC (Define, Measure, Analyze, Improve, Control). **Lean Six Sigma** combines the two: Lean addresses speed, flow, and waste, and Six Sigma addresses variation and defect causes.

In a **tiered supply chain**, an OEM or brand owner buys from Tier 1 suppliers (modules and systems), who buy from Tier 2 suppliers (components and subassemblies), who buy from Tier 3 suppliers (materials and basic parts). Variation, defects, and inventory propagate through every tier. A 2% defect rate at Tier 3 becomes sorting, rework, line stoppage, and buffer stock at each downstream tier. Lean and Six Sigma tools give each tier a common language and method for reducing that propagation, and give the OEM a basis for flow-down requirements and joint improvement projects.

This topic covers:

- Terminology and standards
- Defect metrics and sigma level
- Lean waste, flow, and pull tools
- The DMAIC method and statistical tools (control charts, capability, measurement systems, hypothesis tests, DOE, FMEA)
- Application across tiers, including yield, tolerance, and inventory effects
- Project selection, a worked cross-tier example, metrics, governance, and failure modes

**Key Points**

- Lean reduces the time and inventory that conceal problems. Six Sigma finds and eliminates the causes of those problems. The two are complementary.
- Tools do not create results by themselves. Results come from stable processes, trustworthy data, disciplined standard work, and sustained control.
- Quality losses compound across tiers. Rolled throughput yield across a chain is lower than any single tier's yield.
- Improvement at a supplier is still a process change. In regulated and automotive-type environments it may require customer notification, revalidation, or re-approval.
- Standards, clause numbers, and customer thresholds vary by industry and edition. Confirm current requirements before applying any summary here.

### Core Terminology

| Term | Definition |
| --- | --- |
| Value-added (VA) activity | An activity the customer would pay for: it transforms the product, is done right the first time, and meets a customer need. |
| Muda / mura / muri | Waste, unevenness, and overburden. The three forms of loss in the Toyota Production System. |
| Takt time | The pace of production needed to meet customer demand: available time divided by demand. |
| Cycle time (CT) | Time to complete one unit at a process step. |
| Lead time (LT) | Total elapsed time for a unit to move through a process or chain, including all waiting. |
| Process cycle efficiency (PCE) | Value-added time divided by total lead time. |
| WIP | Work in process: units started but not finished. |
| Little's Law | Average WIP equals average throughput multiplied by average lead time, for a stable system. |
| Kanban | A pull signal (card, bin, or electronic message) authorizing replenishment of consumed material. |
| Jidoka / Andon | Building in quality by stopping at an abnormality (jidoka), and the signal that calls for help (andon). |
| Poka-yoke | Error-proofing: a design feature that prevents an error or makes it immediately detectable. |
| 5S | Sort, set in order, shine, standardize, sustain. A workplace organization method. |
| SMED | Single-minute exchange of die: reducing changeover time by converting internal setup to external setup. |
| TPM | Total productive maintenance: operator-involved equipment care that targets availability, performance, and quality. |
| OEE | Overall equipment effectiveness: availability × performance × quality. |
| Gemba | The place where work is done. Observation there is central to Lean. |
| Heijunka | Production leveling by volume and mix. |
| VSM | Value stream mapping: a diagram of material and information flow with time and inventory data. |
| Kaizen | Continuous incremental improvement, including short focused improvement events. |
| VOC / CTQ | Voice of the customer, and critical-to-quality requirements derived from it. |
| SIPOC | Suppliers, inputs, process, outputs, customers: a high-level process map. |
| DMAIC / DMADV | Improvement method for existing processes (DMAIC) and design method for new processes or products (DMADV, part of Design for Six Sigma). |
| DPU / DPMO | Defects per unit, and defects per million opportunities. |
| Sigma level | A process capability expressed as the number of standard deviations between the mean and the nearest limit, usually with a 1.5 sigma long-term shift convention. |
| FPY / RTY | First pass yield for one step, and rolled throughput yield (the product of step yields across a sequence). |
| $C_p$, $C_{pk}$ | Process capability indices that compare process spread, and spread and centering, to specification limits. |
| $P_p$, $P_{pk}$ | Process performance indices computed from overall (long-term) variation. |
| SPC | Statistical process control: monitoring a process with control charts to distinguish common-cause from special-cause variation. |
| MSA / Gage R&R | Measurement system analysis, and the gauge repeatability and reproducibility study that quantifies measurement variation. |
| DOE | Design of experiments: planned, simultaneous variation of factors to estimate their effects. |
| FMEA | Failure mode and effects analysis: structured risk analysis of how a design or process can fail. |
| PPAP | Production Part Approval Process: automotive evidence package showing a supplier's process can produce conforming parts. |
| COPQ | Cost of poor quality: internal and external failure costs. |
| Black Belt / Green Belt | Trained improvement practitioners. Black Belts typically lead complex projects full-time or part-time, and Green Belts lead smaller projects alongside their regular role. |

### Why These Tools Matter Across Tiers

- **Variation propagates.** A dimensional shift in a Tier 3 material or a Tier 2 component changes fit, function, or assembly behavior at every downstream tier.
- **Yield compounds.** Each tier's first-pass yield multiplies into a chain yield, so small losses at several tiers become a large hidden factory of rework and sorting.
- **Inventory hides defects.** Large buffers between tiers let a defect remain undiscovered until many units are affected. Lean lowers buffers, which exposes problems sooner but also demands better quality and reliability.
- **Demand variability amplifies upstream.** Order batching and forecast distortion create larger swings at higher tiers (the bullwhip effect), driving overtime, expediting, and quality shortcuts.
- **Unequal maturity.** Tiers differ in digital capture, statistical skills, and improvement culture. Common methods and data standards make cross-tier projects feasible.
- **Contract and compliance link.** Capability requirements, control-plan expectations, and corrective-action methods are routinely flowed down in supplier quality agreements.

### Standards and Reference Frameworks

This table is orientation only. Editions, clause numbers, and effective dates change over time.

| Framework | Relevance |
| --- | --- |
| ISO 13053-1 and -2 | Quantitative methods in process improvement: Six Sigma DMAIC methodology and tools. |
| ISO 18404 | Competencies for key Six Sigma and Lean Six Sigma personnel. |
| ISO 9001:2015, clause 10.3 | Continual improvement of the suitability, adequacy, and effectiveness of the quality management system. |
| IATF 16949:2016 | Automotive. Includes monitoring and measurement of manufacturing processes (9.1.1.1), measurement systems analysis (7.1.5.1.1), control plans (8.5.1.1), total productive maintenance (8.5.1.5), error-proofing (10.2.4), and continual improvement (10.3) [clause numbering per the 2016 edition]. |
| AIAG core tools: APQP, PPAP, FMEA, MSA, SPC | Automotive reference manuals for quality planning, process approval, risk analysis, measurement, and control charts. |
| AIAG-VDA FMEA Handbook | Harmonized FMEA method that replaces RPN-based ranking with Action Priority [Unverified: confirm the current edition and customer adoption]. |
| ISO 7870 series | Control charts. |
| ISO 22514 series | Statistical methods in process management: capability and performance. |
| ISO 5725 | Accuracy (trueness and precision) of measurement methods. |
| AS9103 | Aerospace variation management of key characteristics [Unverified: confirm the current edition]. |
| ISO 13485 and regulatory process validation | Medical devices. Process validation (installation, operational, and performance qualification) governs changes to validated processes. |

### Lean Six Sigma Compared

| Dimension | Lean | Six Sigma | Lean Six Sigma |
| --- | --- | --- | --- |
| Primary focus | Flow, speed, waste | Variation, defects | Both |
| Typical problem | Long lead time, excess inventory, waiting | Scrap, rework, out-of-spec output | Slow and defective processes |
| Core method | Value stream mapping, kaizen, pull systems | DMAIC, DMADV | DMAIC with Lean tools in Analyze and Improve |
| Core tools | 5S, kanban, SMED, standard work, TPM | SPC, MSA, DOE, hypothesis tests, FMEA | Combined toolkit |
| Primary metric | Lead time, PCE, inventory days, OEE | DPMO, sigma level, $C_{pk}$, yield | Both, linked to cost and delivery |
| Cultural emphasis | Everyone improves daily | Specialist-led, data-driven projects | Both |

A practical rule is to use Lean where the problem is waiting, batching, or flow, and Six Sigma where the problem is unexplained variation or defects. Most real problems need both.

### Foundations: Variation, Defect Metrics, and Sigma Level

#### Common-Cause and Special-Cause Variation

All processes vary. **Common-cause** variation is inherent in the system (material variability, normal machine wear, measurement noise). **Special-cause** variation arises from identifiable events (a tool break, a new material lot, a changed setting). Managing common-cause variation requires changing the system. Managing special-cause variation requires finding and removing the event. Control charts are the standard tool for telling them apart.

#### Defect Metrics

For $U$ units inspected, $O$ defect opportunities per unit, and $D$ total defects:

$$\text{DPU}=\frac{D}{U},\qquad \text{DPMO}=\frac{D}{U\times O}\times10^{6}$$

If defects follow a Poisson distribution, first pass yield is related to defects per unit by:

$$\text{FPY}=e^{-\text{DPU}}$$

Sigma level converts DPMO to a standard-normal score, with the conventional 1.5 sigma long-term shift:

$$\sigma_{level}=\Phi^{-1}\!\left(1-\frac{\text{DPMO}}{10^{6}}\right)+1.5$$

where $\Phi^{-1}$ is the inverse standard-normal cumulative distribution function. The 1.5 shift is a convention, not a physical law, and some organizations report sigma levels without it.

| Sigma level (with 1.5 shift) | DPMO | Yield |
| --- | --- | --- |
| 1 | 691,462 | 30.85% |
| 2 | 308,538 | 69.15% |
| 3 | 66,807 | 93.32% |
| 4 | 6,210 | 99.38% |
| 5 | 233 | 99.977% |
| 6 | 3.4 | 99.99966% |

DPMO is only comparable across processes when "opportunity" is defined consistently. Inflating opportunities (counting every solder joint and every label as separate opportunities) lowers DPMO without improving quality, so opportunity definitions should be fixed in an operational definition and reviewed.

#### Rolled Throughput Yield

For a sequence of $k$ steps with first pass yields $y_i$:

$$\text{RTY}=\prod_{i=1}^{k}y_i$$

RTY is the probability a unit passes every step without rework or scrap. It exposes the **hidden factory**: product that is eventually shipped but only after rework, sorting, or retest.

**Example**

```python
from statistics import NormalDist

def dpmo(defects, units, opportunities):
    return defects / (units * opportunities) * 1_000_000

def sigma_level(dpmo_value, shift=1.5):
    return NormalDist().inv_cdf(1 - dpmo_value / 1_000_000) + shift

d = dpmo(38, 1000, 5)
print(f"DPMO = {d:,.0f}")
print(f"Yield = {100 * (1 - d / 1_000_000):.2f}%")
print(f"Sigma level (1.5 shift) = {sigma_level(d):.2f}")

fpy = {"Tier 3": 0.99, "Tier 2": 0.97, "Tier 1": 0.98, "OEM": 0.995}
rty = 1.0
for node, y in fpy.items():
    rty *= y
    print(f"{node}: FPY {y:.3f}, cumulative RTY {rty * 100:.2f}%")
```

**Output**



```
DPMO = 7,600
Yield = 99.24%
Sigma level (1.5 shift) = 3.93
Tier 3: FPY 0.990, cumulative RTY 99.00%
Tier 2: FPY 0.970, cumulative RTY 96.03%
Tier 1: FPY 0.980, cumulative RTY 94.11%
OEM: FPY 0.995, cumulative RTY 93.64%
```

Every tier looks good in isolation (97% to 99.5%), yet about 6.4% of starts need rework, sorting, scrap, or retest somewhere in the chain.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 330" width="100%" role="img" aria-label="Rolled throughput yield across supply chain tiers">
<title>Rolled Throughput Yield Across Tiers (svg_diagram)</title>
<rect x="0" y="0" width="880" height="330" fill="#ffffff" />
<text x="440" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Rolled Throughput Yield Across Tiers (svg_diagram)</text>
<rect x="30" y="60" width="180" height="130" rx="8" fill="#e8f0fe" stroke="#1a3d7c" stroke-width="1.5" />
<text x="120" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Tier 3</text>
<text x="120" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Materials</text>
<text x="120" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">FPY = 0.990</text>
<text x="120" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">RTY = 99.00%</text>
<rect x="240" y="60" width="180" height="130" rx="8" fill="#e6f4ea" stroke="#1e6b34" stroke-width="1.5" />
<text x="330" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Tier 2</text>
<text x="330" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Components</text>
<text x="330" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">FPY = 0.970</text>
<text x="330" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">RTY = 96.03%</text>
<rect x="450" y="60" width="180" height="130" rx="8" fill="#fff4e0" stroke="#9a5b00" stroke-width="1.5" />
<text x="540" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Tier 1</text>
<text x="540" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Modules</text>
<text x="540" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">FPY = 0.980</text>
<text x="540" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">RTY = 94.11%</text>
<rect x="660" y="60" width="180" height="130" rx="8" fill="#fde8e8" stroke="#8a1f1f" stroke-width="1.5" />
<text x="750" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">OEM</text>
<text x="750" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Final assembly</text>
<text x="750" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">FPY = 0.995</text>
<text x="750" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">RTY = 93.64%</text>
<line x1="212" y1="125" x2="238" y2="125" stroke="#333333" stroke-width="1.5" marker-end="url(#rty-arr)" />
<line x1="422" y1="125" x2="448" y2="125" stroke="#333333" stroke-width="1.5" marker-end="url(#rty-arr)" />
<line x1="632" y1="125" x2="658" y2="125" stroke="#333333" stroke-width="1.5" marker-end="url(#rty-arr)" />
<text x="440" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">RTY = 0.990 × 0.970 × 0.980 × 0.995 = 0.9364</text>
<text x="440" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">About 6.4% of starts need rework, sorting, scrap, or retest somewhere in the chain (the hidden factory).</text>
<text x="440" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Material flows left to right. Defects found at later tiers cost more to contain and may reach the customer.</text>
</svg>

### Lean Foundations

#### Five Lean Principles

1. **Specify value** from the customer's perspective.
2. **Map the value stream** and identify every step that does not add value.
3. **Create flow** so that work moves without interruption, batching, or waiting.
4. **Establish pull** so that upstream steps produce only what downstream steps consume.
5. **Pursue perfection** through continuous improvement.

#### The Eight Wastes

| Waste | Meaning | Tiered supply chain example |
| --- | --- | --- |
| Defects | Product requiring rework, scrap, sorting, or replacement | Tier 2 parts rejected at Tier 1 incoming inspection |
| Overproduction | Making more or earlier than needed | Large batches built to match a supplier's minimum lot size |
| Waiting | Idle time for people, material, or equipment | Line stopped waiting for a late Tier 3 shipment |
| Non-utilized talent | Unused skills and ideas of employees | Operators who see defects but have no escalation route |
| Transportation | Unnecessary movement of material | Parts shipped between sites for a single operation |
| Inventory | Excess raw material, WIP, or finished goods | Safety stock held at every tier against each other's variability |
| Motion | Unnecessary movement of people | Operators searching for tools or documents |
| Extra processing | Work beyond what the customer values | Duplicate inspections by successive tiers, or tolerances tighter than function needs |

A useful mnemonic is DOWNTIME, taken from the first letters of the eight wastes.

### Lean Tools

#### 5S

| Step | Action | Evidence of success |
| --- | --- | --- |
| Sort | Remove unneeded items from the work area | Red-tag area, items removed |
| Set in order | A place for everything, labeled and visual | Shadow boards, floor markings |
| Shine | Clean and inspect as one activity | Leaks and wear detected early |
| Standardize | Document the standard and visual controls | Checklists, standard layout |
| Sustain | Audit and maintain the discipline | Scheduled 5S audits with trend |

5S supports quality directly: mix-ups, damage, and contamination fall when material is identified and stored in defined locations.

#### Value Stream Mapping

A value stream map records each process step's cycle time, changeover time, uptime, yield, and inventory, along with information flows (orders, schedules, signals). **Extended or multi-tier VSM** spans several companies, so inventory, transit, and information delays between tiers become visible.

Key quantities:

$$\text{Lead time}=\sum(\text{waiting and inventory time})+\sum(\text{process time})$$



$$\text{PCE}=\frac{\text{value-added time}}{\text{lead time}}\times100\%$$



$$\text{Takt time}=\frac{\text{available production time}}{\text{customer demand}}$$



$$\text{WIP}=\text{TH}\times\text{LT}\quad(\text{Little's Law})$$

**Example**

An illustrative multi-tier stream:

| Stage | Inventory or wait (days) | Process time (days) |
| --- | --- | --- |
| Tier 3 material stock | 12 | 0.5 |
| Transit, Tier 3 to Tier 2 | 3 | 0 |
| Tier 2 raw, WIP, and finished stock | 9 | 0.2 |
| Transit, Tier 2 to Tier 1 | 2 | 0 |
| Tier 1 incoming, WIP, and finished stock | 7 | 0.3 |
| Transit, Tier 1 to OEM | 2 | 0 |
| OEM line-side, WIP, and finished stock | 5 | 0.1 |
| **Total** | **40** | **1.1** |

Lead time is $40+1.1=41.1$ days. Using process time as an upper-bound proxy for value-added time, PCE is $1.1/41.1=2.7\%$. About 97% of elapsed time is waiting, so the largest gains come from reducing inventory and transit delays, not speeding up machines.

If a plant works two shifts of 450 minutes (900 minutes) and demand is 1,800 units per day, takt time is $900\times60/1800=30$ seconds per unit. If that plant ships 1,800 units per day and holds 9 days of stock, Little's Law gives average inventory of $1800\times9=16{,}200$ units. Cutting lead time to 3 days lowers it to 5,400 units.

#### Pull Systems and Kanban

A pull system replenishes only what was consumed. For a kanban loop with demand rate $D$, replenishment lead time $L$ (including wait and transit), safety factor $\alpha$, and container size $C$, the number of cards is:

$$k=\left\lceil\frac{D\,L\,(1+\alpha)}{C}\right\rceil$$

**Example**

Demand is 240 units per day, replenishment lead time is 0.5 day, the safety factor is 0.10, and each container holds 20 units:

$$k=\left\lceil\frac{240\times0.5\times1.10}{20}\right\rceil=\lceil6.6\rceil=7\text{ cards}$$

Reducing lead time or demand variability reduces the number of cards and the inventory they represent.

```mermaid
sequenceDiagram
    participant OEM as OEM Line
    participant T1 as Tier 1 Supermarket
    participant T1P as Tier 1 Process
    participant T2 as Tier 2 Supplier
    participant T3 as Tier 3 Supplier
    OEM->>T1: Consume container and release kanban card
    T1->>T1P: Withdrawal signal triggers production
    T1P->>T1: Replenish container
    T1->>T2: Consumption signal via card or electronic kanban
    T2->>T1: Replenish within agreed lead time
    T2->>T3: Consumption signal for raw material
    T3->>T2: Replenish within agreed lead time
```

Cross-tier pull works best with stable schedules, agreed maximum and minimum inventory levels, defined container quality rules, and signals that are visible to the supplier. Without these, pull can simply move inventory upstream onto the supplier's balance sheet, a failure mode described later.

#### SMED and Lot Size

Changeover time is a main reason for large batches. SMED separates **internal** setup (done while the machine is stopped) from **external** setup (done while it runs), converts internal tasks to external where possible, and then streamlines what remains.

| Step | Changeover time (min, line stopped) |
| --- | --- |
| Baseline, all tasks done with the line stopped | 90 |
| Move preparation (fetch die and tools, preheat) to external time | 60 |
| Replace adjustments with fixed stops and locators | 40 |
| Quick-release clamps | 30 |

The economic lot size balances setup cost against holding cost:

$$Q^{*}=\sqrt{\frac{2DS}{H}}$$

where $D$ is annual demand, $S$ is cost per setup, and $H$ is holding cost per unit per year.

**Example**

With $D=36{,}000$ units per year, holding cost $2.40 per unit-year, and a stopped-line cost of $600 per hour, a 90-minute setup costs $900 and a 30-minute setup costs $300:

$$Q^{*}_{90}=\sqrt{\frac{2\times36000\times900}{2.40}}\approx5196,\qquad Q^{*}_{30}=\sqrt{\frac{2\times36000\times300}{2.40}}=3000$$

Cutting changeover time by two thirds reduces the economic lot size by about 42%, which reduces WIP and the quantity exposed to any single defect event.

#### Total Productive Maintenance and OEE

$$\text{OEE}=A\times P\times Q$$



$$A=\frac{\text{run time}}{\text{planned production time}},\quad P=\frac{\text{ideal cycle time}\times\text{total count}}{\text{run time}},\quad Q=\frac{\text{good count}}{\text{total count}}$$

**Example**

```python
planned = 480          # minutes
downtime = 48
ideal_ct = 1.0         # minutes per unit
total = 380
good = 361

run = planned - downtime
A = run / planned
P = ideal_ct * total / run
Q = good / total
print(f"Availability = {A*100:.2f}%")
print(f"Performance  = {P*100:.2f}%")
print(f"Quality      = {Q*100:.2f}%")
print(f"OEE          = {A*P*Q*100:.2f}%")
```

**Output**



```
Availability = 90.00%
Performance  = 87.96%
Quality      = 95.00%
OEE          = 75.21%
```

OEE equals good units times ideal cycle time divided by planned time ($361/480$). Its value is in the loss breakdown: here the largest single loss is 10% availability, followed by 12% speed loss and 5% quality loss. Planned and unplanned stops, and the definition of "ideal" cycle time, must be defined consistently before OEE is compared across plants.

#### Jidoka, Andon, and Poka-Yoke

**Jidoka** stops the line when an abnormality is detected, preventing defects from passing downstream. **Poka-yoke** devices apply the same idea at the step level.

| Poka-yoke type | Principle | Example |
| --- | --- | --- |
| Contact method | Detects shape, size, or physical feature | Asymmetric fixture that blocks incorrect part orientation |
| Fixed-value method | Verifies a count or quantity | Kit tray with a counted number of fasteners and a sensor |
| Motion-step method | Verifies that required steps occurred in sequence | Tightening cycle that must complete before the next operation unlocks |

| Control strategy | Effect |
| --- | --- |
| Prevention (eliminate the possibility of error) | Strongest, since a defect cannot be made |
| Detection at the source (stop on error) | Strong, since a defect is made but not passed on |
| Detection downstream (inspection later) | Weaker, since the defect has consumed resources and may escape |

#### Standard Work, Heijunka, and A3

- **Standard work** documents the current best method, sequence, cycle time, and inventory, so that deviations are visible and improvements have a baseline.
- **Heijunka** levels volume and mix over time. In a tiered chain, a level schedule reduces the swing that Tier 1 passes to Tier 2 and Tier 3.
- **A3 reports** summarize a problem, root cause, countermeasures, and follow-up on one sheet, and support structured, visual problem solving.

### Six Sigma: The DMAIC Method

```mermaid
flowchart LR
    D["Define: charter, VOC, CTQ, SIPOC"] --> M["Measure: data plan, MSA, baseline"]
    M --> A["Analyze: Pareto, cause-and-effect, tests, FMEA"]
    A --> I["Improve: DOE, poka-yoke, pilot"]
    I --> C["Control: SPC, control plan, standard work"]
    C --> G{"Targets sustained and verified?"}
    G -- "Yes" --> H["Close project and replicate"]
    G -- "No" --> A
```

| Phase | Purpose | Typical tools | Deliverable |
| --- | --- | --- | --- |
| Define | State the problem, scope, customer requirements, and goal | Project charter, SIPOC, VOC, CTQ tree, Kano analysis, COPQ estimate | Approved charter |
| Measure | Establish a reliable baseline | Data collection plan, operational definitions, MSA, process map, baseline capability | Validated measurement system and baseline |
| Analyze | Find and verify root causes | Pareto, fishbone, 5 Whys, stratification, scatter plots, regression, hypothesis tests, ANOVA, multi-vari, FMEA | Verified root causes |
| Improve | Select, test, and implement solutions | DOE, poka-yoke, solution selection matrix, pilot, SMED, pull design | Piloted, validated solution |
| Control | Hold the gains | SPC, control plan, response plan, standard work, training, audits | Control plan and handover |

**DMADV** (Define, Measure, Analyze, Design, Verify) applies when a process or product does not exist yet or is so deficient that redesign is needed. It uses QFD, tolerance design, simulation, and design verification in place of DOE-based tuning.

#### Roles

| Role | Typical responsibility |
| --- | --- |
| Executive sponsor / champion | Selects strategic projects, removes barriers, owns results |
| Master Black Belt | Coaches Black Belts, owns method standards |
| Black Belt | Leads complex or cross-functional projects, uses advanced statistics |
| Green Belt | Leads local projects while holding a regular role |
| Yellow Belt / process participants | Supports data collection and implementation |
| Finance partner | Validates savings |
| Process owner | Owns sustained results after closure |

### Quality Tools in Detail

#### The Seven Basic Quality Tools

| Tool | Use | Note |
| --- | --- | --- |
| Check sheet | Structured data capture | Foundation for all later analysis |
| Histogram | Show distribution shape and spread | Reveals bimodality, truncation, and centering |
| Pareto chart | Rank causes by frequency or cost | Focus on the vital few |
| Cause-and-effect (fishbone) diagram | Organize potential causes by category (method, machine, material, measurement, people, environment) | Generates hypotheses that need data to verify |
| Scatter diagram | Show relationship between two variables | Correlation does not prove causation |
| Control chart | Separate common-cause from special-cause variation | See the SPC section below |
| Stratification | Split data by source (line, shift, supplier, lot) | Often reveals the real pattern hidden in pooled data |

#### 5 Whys and Root Cause Discipline

The 5 Whys repeatedly asks why until a systemic cause is reached. A sound analysis ends with a cause that explains both **why the defect occurred** and **why it was not detected**, and is supported by evidence. Stopping at "operator error" is rarely a root cause, because it does not explain why the system allowed the error.

#### Statistical Process Control

Control charts plot a statistic over time with a center line and limits at $\pm3$ standard errors. Limits are computed from the process data, not from specifications.

| Data type | Chart | Typical use |
| --- | --- | --- |
| Variable, subgroups of 2 to 10 | $\bar{X}$-R | Dimensional characteristics sampled in small subgroups |
| Variable, larger subgroups | $\bar{X}$-s | Subgroups larger than about 10 |
| Variable, individual readings | I-MR | Batch processes, slow processes, destructive tests |
| Attribute, proportion defective | p chart (np for constant size) | Percent defective by lot |
| Attribute, count of defects | c chart (constant area), u chart (varying area) | Defects per unit or per area |

For $\bar{X}$-R charts:

$$\text{UCL}_{\bar{X}}=\bar{\bar{X}}+A_2\bar{R},\quad \text{LCL}_{\bar{X}}=\bar{\bar{X}}-A_2\bar{R},\quad \text{UCL}_{R}=D_4\bar{R},\quad \text{LCL}_{R}=D_3\bar{R}$$

and the within-subgroup standard deviation estimate is $\hat{\sigma}=\bar{R}/d_2$.

| Subgroup size $n$ | $A_2$ | $D_3$ | $D_4$ | $d_2$ |
| --- | --- | --- | --- | --- |
| 2 | 1.880 | 0 | 3.267 | 1.128 |
| 3 | 1.023 | 0 | 2.574 | 1.693 |
| 4 | 0.729 | 0 | 2.282 | 2.059 |
| 5 | 0.577 | 0 | 2.114 | 2.326 |
| 6 | 0.483 | 0 | 2.004 | 2.534 |

For the p chart with average proportion $\bar{p}$ and subgroup size $n_i$:

$$\bar{p}\pm3\sqrt{\frac{\bar{p}(1-\bar{p})}{n_i}}$$

Common signals of special causes (rule sets differ among Western Electric, Nelson, and AIAG):

- One point beyond a control limit
- A run of 8 or 9 consecutive points on one side of the center line
- A trend of 6 consecutive increasing or decreasing points
- Two of three consecutive points beyond 2 sigma on the same side
- Non-random patterns such as cycles or stratification

A process in statistical control is predictable, but predictable does not mean capable. Capability compares the process to the specification.

#### Process Capability

For lower and upper specification limits LSL and USL, process mean $\mu$, and standard deviation $\sigma$:

$$C_p=\frac{USL-LSL}{6\sigma},\qquad C_{pk}=\min\left(\frac{USL-\mu}{3\sigma},\;\frac{\mu-LSL}{3\sigma}\right)$$

$C_p$ and $C_{pk}$ use within-subgroup (short-term) sigma. $P_p$ and $P_{pk}$ use the same formulas with overall (long-term) sigma, which includes between-subgroup shifts. The minimum Z-score is $Z_{min}=3C_{pk}$.

For a centered, normal, stable process with two-sided limits:

| $C_{pk}$ | Z (sigma to nearest limit) | Approximate nonconforming (ppm) |
| --- | --- | --- |
| 1.00 | 3 | 2,700 |
| 1.33 | 4 | 63 |
| 1.67 | 5 | 0.57 |
| 2.00 | 6 | 0.002 |

Capability indices are only meaningful when the process is stable, data are representative and sufficient (commonly at least 100 to 125 readings from 25 or more subgroups [customer-specific]), the measurement system is adequate, and the distribution model is appropriate. Many automotive customers expect an initial performance index of 1.67 or higher and an ongoing capability of 1.33 or higher for special characteristics [customer-specific; confirm the requirement that applies].

**Example**

A subgroup size of 5 is used. Specification limits are 9.70 to 10.30, the grand mean is 10.02, and the average range is 0.24.

```python
from statistics import NormalDist

A2, D3, D4, d2 = 0.577, 0.0, 2.114, 2.326   # constants for n = 5
xbarbar, rbar = 10.02, 0.24
LSL, USL = 9.70, 10.30

ucl_x, lcl_x = xbarbar + A2 * rbar, xbarbar - A2 * rbar
ucl_r, lcl_r = D4 * rbar, D3 * rbar
sigma = rbar / d2
cp = (USL - LSL) / (6 * sigma)
cpu = (USL - xbarbar) / (3 * sigma)
cpl = (xbarbar - LSL) / (3 * sigma)
cpk = min(cpu, cpl)
nd = NormalDist()
ppm = (nd.cdf(-3 * cpu) + nd.cdf(-3 * cpl)) * 1_000_000

print(f"X-bar chart: LCL {lcl_x:.3f}, UCL {ucl_x:.3f}")
print(f"R chart: LCL {lcl_r:.3f}, UCL {ucl_r:.3f}")
print(f"sigma (within) = {sigma:.4f}")
print(f"Cp = {cp:.2f}, Cpu = {cpu:.2f}, Cpl = {cpl:.2f}, Cpk = {cpk:.2f}")
print(f"Estimated nonconforming (normal model): about {round(ppm, -2):.0f} ppm")
```

**Output**



```
X-bar chart: LCL 9.882, UCL 10.158
R chart: LCL 0.000, UCL 0.507
sigma (within) = 0.1032
Cp = 0.97, Cpu = 0.90, Cpl = 1.03, Cpk = 0.90
Estimated nonconforming (normal model): about 4300 ppm
```

The process is not capable. Even if it were perfectly centered, $C_p=0.97$ shows the spread alone fills the tolerance. Improvement therefore needs variation reduction (a Six Sigma task) and not only re-centering. The ppm figure assumes a stable, normally distributed process.

#### Measurement System Analysis

Observed variation combines process variation and measurement variation:

$$\sigma^2_{obs}=\sigma^2_{process}+\sigma^2_{measurement}$$

A gauge R&R study partitions measurement variation:

$$\sigma^2_{GRR}=\sigma^2_{repeatability}+\sigma^2_{reproducibility}$$



$$\%GRR=100\times\frac{\sigma_{GRR}}{\sigma_{total}},\qquad ndc=\left\lfloor1.41\,\frac{\sigma_{part}}{\sigma_{GRR}}\right\rfloor$$

where repeatability is variation from the same operator and gauge, reproducibility is variation between operators, and $ndc$ is the number of distinct categories the gauge can resolve.

| %GRR | Typical interpretation (AIAG MSA guideline) |
| --- | --- |
| Below 10% | Generally acceptable |
| 10% to 30% | May be acceptable depending on application, cost, and risk |
| Above 30% | Generally unacceptable, improve the system |

An $ndc$ of at least 5 is commonly required [confirm the applicable edition and customer rule].

**Example**

With $\sigma_{part}=0.100$ and $\sigma_{GRR}=0.012$:

$$\sigma_{total}=\sqrt{0.100^2+0.012^2}=0.1007,\quad \%GRR=\frac{0.012}{0.1007}\times100=11.9\%,\quad ndc=\lfloor1.41\times0.100/0.012\rfloor=11$$

The system is conditionally acceptable, and discrimination is adequate. A measurement system with high %GRR can make a good process look poor, or a poor process look good, so MSA belongs before any capability or hypothesis-test conclusion. For attribute data (go/no-go decisions), attribute agreement analysis is used instead.

#### Hypothesis Testing and Comparing Suppliers

Hypothesis tests ask whether an observed difference is larger than random variation would plausibly produce.

| Question | Typical test |
| --- | --- |
| Is the mean different from a target? | One-sample t-test |
| Do two suppliers' lots have different means? | Two-sample (Welch) t-test |
| Do three or more suppliers differ? | One-way ANOVA |
| Do two processes have different variation? | F-test or Levene's test |
| Do defect proportions differ? | Two-proportion test or chi-square |
| Is there a relationship between a factor and a response? | Regression |
| Data not normal or sample small? | Nonparametric tests (Mann-Whitney, Kruskal-Wallis) |

**Example**

Two Tier 2 suppliers provide the same part. Supplier A has mean 10.02, standard deviation 0.10, and $n=30$. Supplier B has mean 10.08, standard deviation 0.12, and $n=30$. The Welch statistic is:

$$t=\frac{10.08-10.02}{\sqrt{0.10^2/30+0.12^2/30}}=\frac{0.06}{0.0285}\approx2.10$$

With about 56 degrees of freedom, the two-sided p-value is roughly 0.04. At a 5% significance level the difference is statistically significant. Practical significance is a separate question: a 0.06 shift matters only if it consumes meaningful tolerance, and the study assumes independent, representative samples from a validated measurement system.

#### Regression

Simple linear regression models a response $y$ as $y=\beta_0+\beta_1x+\varepsilon$. Multiple regression extends this to several inputs. Practitioners should check residuals for normality and constant variance, avoid extrapolating beyond the data range, and check for multicollinearity among inputs. Regression on observational data suggests relationships. Only a designed experiment can establish cause.

#### Design of Experiments

A full factorial design with $k$ two-level factors uses $2^k$ runs. It estimates main effects and interactions and uses data far more efficiently than changing one factor at a time.

For a two-level factor with coded levels of $-1$ and $+1$, in a design with $N$ runs, the effect is:

$$\text{Effect}=\frac{2}{N}\sum_i c_i\,y_i$$

where $c_i$ is the coded contrast (the product of coded levels for interactions).

**Example**

A sealing process is studied with two factors: temperature (A) and pressure (B). The response is mean seal strength in newtons.

```python
runs = [(-1, -1, 60), (1, -1, 72), (-1, 1, 64), (1, 1, 80)]  # (A, B, strength)

def effect(contrast_and_y):
    return sum(c * y for c, y in contrast_and_y) / 2

A = effect([(a, y) for a, b, y in runs])
B = effect([(b, y) for a, b, y in runs])
AB = effect([(a * b, y) for a, b, y in runs])
print(f"Effect of A (temperature) = {A:.1f}")
print(f"Effect of B (pressure)    = {B:.1f}")
print(f"Interaction AB            = {AB:.1f}")
```

**Output**



```
Effect of A (temperature) = 14.0
Effect of B (pressure)    = 6.0
Interaction AB            = 2.0
```

Raising temperature has the larger effect, and the interaction is small. With only one run per cell there is no estimate of random error, so real studies use replicates and randomized run order, then test effects for significance. Center points and confirmation runs verify the model before it is used to set process parameters.

#### FMEA and Risk Ranking

FMEA lists failure modes, effects, causes, and current controls, and rates **severity** (S), **occurrence** (O), and **detection** (D). The classic ranking is the risk priority number:

$$\text{RPN}=S\times O\times D$$

| Failure mode | S | O | D | RPN before | Action | O after | D after | RPN after |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Burr on mounting face | 7 | 6 | 5 | 210 | Tool-life counter and burr-height SPC | 3 | 3 | 63 |

RPN has known weaknesses: different combinations can give the same number, and severity is not weighted. The AIAG-VDA FMEA method uses an **Action Priority** table (high, medium, low) driven primarily by severity and occurrence [Unverified: confirm which method the customer requires]. Regardless of ranking method, high-severity and safety-related items need action even when occurrence is low.

#### Quality Function Deployment and Kano

QFD (the House of Quality) translates customer needs into engineering characteristics and prioritizes them by importance and relationship strength. The Kano model classifies requirements as basic (expected), performance (more is better), and delight (unexpected), which helps decide which CTQs justify improvement effort.

#### Cost of Quality

$$\text{COQ}=C_{prevention}+C_{appraisal}+C_{internal\ failure}+C_{external\ failure}$$

COPQ is the failure portion. Shifting spending from failure and appraisal toward prevention generally lowers total COQ, and failure cost tends to rise the later a defect is found [Inference: widely observed pattern, but the multipliers vary by industry and are not universal]. In a tiered chain, external failure at one tier is internal failure at the customer tier, so COPQ should be counted at the system level.

### Selecting Tools by Problem Type

| Problem | First tools | Follow-on tools |
| --- | --- | --- |
| Long lead time, high inventory | Value stream map, takt time, Little's Law | Kanban, SMED, heijunka, supplier milk runs |
| Frequent equipment stops | OEE loss analysis, Pareto of downtime | TPM, SMED, root-cause analysis |
| High defect rate, cause unknown | Check sheet, Pareto, stratification | Fishbone, hypothesis tests, multi-vari, DOE |
| Process off-target or too variable | Control chart, capability study | DOE, centering adjustment, variation source analysis |
| Disagreement about measurements | Gage R&R, attribute agreement | Calibration, fixture redesign, operational definitions |
| Defects caused by operator slips | FMEA, process walk | Poka-yoke, standard work, jidoka |
| Defects returning after fixes | Control plan review, layered audits | SPC with response plan, standard work audits |
| New design or process | QFD, DFMEA, tolerance analysis | DMADV, simulation, design verification |
| Slow or error-prone transactions | Process map, DPMO for orders or invoices | Standardization, automation, error-proofing |

### Applying the Tools Across Tiers

#### Flow-Down of Characteristics and Capability

An OEM identifies key or special characteristics and flows them down through drawings, control plans, and quality agreements. Each tier should translate these into controlled process parameters and monitor them with SPC. A supplier submitting only inspection results gives the customer little predictive information, while a supplier submitting control charts and capability studies shows the process behind the part.

#### Tolerance Stack-Up and Statistical Combination

When several components combine in an assembly, worst-case tolerance sums the individual tolerances. Statistical (root-sum-square) combination assumes independent, centered, normal variation:

$$T_{worst}=\sum_i T_i,\qquad \sigma_{total}=\sqrt{\sum_i\sigma_i^2}$$

**Example**

Three components each have $\sigma=0.02$ mm and a tolerance of $\pm0.06$ mm (3 sigma):

- Worst-case stack: $\pm(0.06\times3)=\pm0.18$ mm
- Statistical stack: $\sigma_{total}=\sqrt{3}\times0.02=0.0346$ mm, so $\pm3\sigma_{total}=\pm0.104$ mm

Statistical stacking permits looser tolerances or a better fit, but only if every contributing tier holds its processes centered and in control. A single off-center supplier invalidates the assumption, which is why capability flow-down and tolerance design belong together.

#### Variation, Inventory, and Safety Stock

Safety stock for demand variability over lead time $L$ (in days) with daily demand standard deviation $\sigma_d$ and service factor $z$ is:

$$SS=z\,\sigma_d\sqrt{L}$$

**Example**

With $z=1.65$ (about 95% cycle service), $\sigma_d=40$ units per day, and $L=9$ days:

$$SS=1.65\times40\times\sqrt{9}=198\text{ units}$$

If variation reduction and demand leveling cut $\sigma_d$ to 30 units per day, safety stock falls to $1.65\times30\times3=148.5$ units. Reducing lead time to 4 days with $\sigma_d=30$ gives $1.65\times30\times2=99$ units. Variation and lead time both drive buffer size, which is why Six Sigma and Lean reinforce each other.

#### The Bullwhip Effect

For one stage with order-up-to replenishment and moving-average forecasting over $p$ periods, a widely cited analytical result gives a lower bound on the ratio of order variance to demand variance:

$$\frac{\text{Var}(q)}{\text{Var}(D)}\ge1+\frac{2L}{p}+\frac{2L^2}{p^2}$$

where $L$ is replenishment lead time in periods. For $L=2$ and $p=5$ the bound is $1+0.8+0.32=2.12$. Across multiple stages, the bounds multiply, so two such stages amplify variance by at least about 4.5 times. The result is specific to its model assumptions (independent, identically distributed demand and a particular policy), so treat it as an illustration of why shorter lead times, shared demand information, and leveled schedules damp amplification [Inference: real chains deviate from the model].

#### Extended and Joint Improvement Projects

- **Supplier kaizen events:** short on-site events at a supplier, run jointly with customer staff, targeting flow, setup, or quality problems.
- **Joint DMAIC projects:** a customer tier and supplier tier agree on a charter, data access, and shared savings, usually for problems that straddle an interface (for example, a fit issue between a Tier 2 part and a Tier 1 assembly).
- **Milk runs and consolidated pickups:** scheduled multi-supplier collection routes reduce transport waste and inventory, and create regular, predictable delivery windows.
- **Vendor-managed or consignment inventory:** the supplier monitors and replenishes customer stock against agreed minimum and maximum levels. It demands accurate consumption data and clear ownership and quality-hold rules.
- **Capability development:** the customer trains the supplier in SPC, MSA, FMEA, and problem solving, often as part of a supplier development program.
- **Administrative processes:** Lean Six Sigma applies to order accuracy, ASN accuracy, invoicing, and engineering change handling. DPMO for transactions can be calculated using defined opportunities (for example, wrong quantity, wrong date, wrong part number).

#### Change Control Implications

An improvement project changes the process. In many programs, a change to a process, material, tooling, location, or sub-tier source at a supplier requires prior customer notification and possibly re-approval (for example PPAP resubmission) or revalidation (in regulated products). Project plans should include the change classification, notification, and validation timeline before the improvement is implemented.

### Project Selection and Governance

#### Selecting Projects

Good Lean Six Sigma projects have:

- A measurable problem tied to customer requirements or business metrics
- A defined baseline and a quantifiable goal
- An owner with authority to change the process
- Unknown or unproven root causes (otherwise a "just do it" action suffices)
- Scope achievable in about 3 to 6 months [Inference: common practice, not a standard]

An **impact-effort matrix** screens candidates: prioritize high impact and low effort, schedule high impact and high effort, and avoid low impact items.

#### Project Charter Contents

| Element | Content |
| --- | --- |
| Problem statement | Measurable, specific, no embedded solution |
| Business case | Cost, delivery, safety, or customer impact |
| Goal | Metric, baseline, target, and date |
| Scope | In-scope and out-of-scope processes and tiers |
| Team and sponsor | Roles, including supplier representatives where relevant |
| Timeline | Milestones by DMAIC phase |
| Constraints and risks | Data access, regulatory and customer approvals |

#### Benefits Validation

$$\text{Net benefit}=\sum\text{validated savings}-\text{project and implementation cost}$$

Finance should validate savings and separate **hard** savings (reduced scrap, freight, and purchased cost) from **soft** savings (avoided effort, capacity release) and cost avoidance. Savings that depend on later actions, such as selling released capacity, should be reported separately.

### Worked Example: Cross-Tier DMAIC on Housing Defects

**Scenario**

A Tier 1 module assembler receives stamped metal housings from a Tier 2 supplier. Tier 1 incoming inspection finds 2.4% nonconforming. Volume is 600,000 housings per month. The cost of poor quality per nonconforming housing (sorting, scrap, handling, and line disruption) is estimated at $1.80. The Tier 1 and Tier 2 teams form a joint project.

**Define**

- Problem: housings nonconforming at 24,000 ppm at Tier 1 receipt, causing sorting cost and assembly stoppages.
- Goal: reduce nonconforming housings to 3,000 ppm or lower within 6 months.
- CTQ: burr height on mounting face, hole position, and surface scratches.

**Measure**

- Gage R&R on the burr-height gauge gives %GRR of 12%, so the measurement system is conditionally acceptable. A new fixture reduces it to 7%.
- Baseline sigma level at 24,000 ppm: yield is 97.6%, $z=\Phi^{-1}(0.976)=1.98$, so $\sigma_{level}\approx1.98+1.5=3.48$.

**Analyze**

A Pareto analysis of 12 weeks of rejects:

| Defect | Share | Cumulative |
| --- | --- | --- |
| Burrs on mounting face | 55% | 55% |
| Dimensional (hole position) | 25% | 80% |
| Scratches | 12% | 92% |
| Other | 8% | 100% |

Stratification of burr rejects by die shows that burrs rise steadily with strokes since last die sharpening. Tool life is not tracked, and the die is sharpened by calendar schedule, not by strokes. A hypothesis test comparing burr height at stroke counts below and above 150,000 confirms a significant difference. A fishbone and 5 Whys confirm the system cause: no tool-life control and no in-process burr check.

**Improve**

- Add a stroke counter with an automatic stop at a defined tool life (jidoka and poka-yoke).
- Add an operator burr-height check with a control chart every hour.
- Standardize die sharpening, with a documented method and verification.
- Run a pilot for four weeks and confirm results before full roll-out.
- Notify the customer of the process change under the supply agreement, because it alters the Tier 2 process and control plan.

**Control**

- Update the control plan and FMEA (occurrence for burr rating reduced, detection improved).
- Keep the SPC chart with a documented reaction plan.
- Audit the stroke-counter and chart review weekly for three months, then monthly.
- Share monthly ppm and $C_{pk}$ data between tiers.

**Results**

After implementation the nonconforming rate falls to 0.3% (3,000 ppm), so the sigma level is $\Phi^{-1}(0.997)+1.5\approx2.75+1.5=4.25$.

$$\text{Defects avoided}=600{,}000\times(0.024-0.003)=12{,}600\text{ per month}$$



$$\text{Annual savings}=12{,}600\times1.80\times12=\$272{,}160$$

These savings are split by the agreed mechanism. A shared model might credit Tier 1 with avoided sorting and disruption cost, and Tier 2 with avoided scrap. The result is stable only if the die and counter discipline continue, so the project is verified again after 6 and 12 months.

**Conclusion of the example**: the improvement came from combining Lean ideas (standard work, jidoka) with Six Sigma methods (MSA, Pareto, stratification, hypothesis testing, SPC), and from a cross-tier team that shared data. Neither tier could have solved it alone, because Tier 1 saw the symptom and only Tier 2 controlled the cause.

### Data Model and Queries

An illustrative relational model for tracking characteristic measurements and project outcomes across suppliers:

```sql
CREATE TABLE characteristic (
  characteristic_id TEXT PRIMARY KEY,
  part_no           TEXT NOT NULL,
  name              TEXT NOT NULL,
  lsl               NUMERIC,
  usl               NUMERIC,
  is_special        BOOLEAN DEFAULT FALSE
);

CREATE TABLE measurement (
  measurement_id    BIGSERIAL PRIMARY KEY,
  characteristic_id TEXT REFERENCES characteristic(characteristic_id),
  supplier_id       TEXT NOT NULL,
  lot_id            TEXT,
  subgroup_id       TEXT,
  measured_at       TIMESTAMPTZ NOT NULL,
  value             NUMERIC NOT NULL
);

CREATE TABLE improvement_project (
  project_id        TEXT PRIMARY KEY,
  supplier_id       TEXT,
  method            TEXT CHECK (method IN ('DMAIC','DMADV','KAIZEN_EVENT','A3')),
  baseline_ppm      NUMERIC,
  target_ppm        NUMERIC,
  validated_savings NUMERIC,
  closed_date       DATE
);
```

Performance index by supplier and characteristic (PostgreSQL syntax; dialects vary):

```sql
SELECT m.supplier_id,
       c.characteristic_id,
       COUNT(*)                         AS n,
       AVG(m.value)                     AS mean,
       STDDEV_SAMP(m.value)             AS sd,
       LEAST(c.usl - AVG(m.value),
             AVG(m.value) - c.lsl)
         / NULLIF(3 * STDDEV_SAMP(m.value), 0) AS ppk
FROM measurement m
JOIN characteristic c USING (characteristic_id)
WHERE c.is_special
  AND m.measured_at >= NOW() - INTERVAL '90 days'
GROUP BY m.supplier_id, c.characteristic_id, c.usl, c.lsl
HAVING COUNT(*) >= 100
ORDER BY ppk ASC;
```

This computes $P_{pk}$ (overall variation). $C_{pk}$ requires within-subgroup sigma and therefore a subgroup-aware calculation. The query also assumes stable, roughly normal data, so it is a screening view and not a substitute for chart review.

### Metrics and KPIs

| KPI | Definition | Use |
| --- | --- | --- |
| PPM / DPMO | Nonconforming parts or defects per million | Outcome quality at each tier interface |
| FPY / RTY | Step yield, and product of step yields | Hidden-factory exposure |
| $C_{pk}$ / $P_{pk}$ by characteristic | See formulas above | Process capability of key characteristics |
| Share of special characteristics under SPC | Characteristics with active control charts divided by total | Control coverage |
| OEE and loss breakdown | $A\times P\times Q$ | Equipment effectiveness |
| Lead time and PCE | See formulas above | Flow performance |
| Inventory days by tier | Stock divided by daily usage | Buffering and exposure |
| Changeover time | Stopped-line minutes per change | Batch size and flexibility |
| On-time delivery and schedule stability | Deliveries on time, share of schedule changed inside the frozen window | Flow reliability |
| COPQ | Internal and external failure cost | Financial impact |
| Project cycle time | Charter to closure | Program speed |
| Savings validated by finance | Hard savings after review | Program value |
| Sustainment rate | Projects still meeting target 12 months after closure | Durability |
| Repeat corrective action rate | Recurrence of a previously closed problem | Effectiveness of control |

### Technology Stack

| Layer | Capabilities | Examples of components |
| --- | --- | --- |
| Data capture | Gauges with digital output, machine controllers, vision systems, handheld entry | Digital gauges, PLC and MES interfaces |
| SPC and quality data | Real-time charts, rule alerts, capability reports | SPC software, QMS modules |
| Statistical analysis | Hypothesis tests, regression, DOE, MSA, simulation | Statistical packages, Python or R libraries |
| Process mining | Reconstruct actual process flow from event logs | Process mining platforms |
| Lean and shop-floor management | Andon, electronic kanban, visual management boards, OEE tracking | MES, e-kanban tools |
| Project management | Charters, tollgates, savings tracking, portfolio view | Project portfolio and QMS tools |
| Supplier collaboration | Shared dashboards, evidence exchange, corrective-action tracking | Supplier portals, secure data sharing |
| Master and genealogy data | Lot and serial links to measurements | ERP, MES, traceability repository |

Machine-learning models for anomaly detection or defect prediction can supplement control charts. Their performance depends on data and drift, so validate them against labeled data and keep a defined human review path before they trigger holds or supplier actions.

### Governance and Roles

| Function | Typical responsibilities |
| --- | --- |
| Executive sponsorship | Strategy, resources, project selection, sustaining the program |
| Continuous improvement office | Method standards, belt training, portfolio management |
| Supplier quality | Cross-tier projects, capability expectations, corrective action |
| Operations and process engineering | Process ownership, implementation, control plans |
| Quality engineering | MSA, SPC, FMEA, capability, product audits |
| Procurement | Contract terms for improvement cost sharing, schedule stability |
| Supply chain planning | Leveling, pull parameters, inventory policy |
| Finance | Savings validation, COPQ tracking |
| Regulatory and legal | Change notification, validation, data sharing and confidentiality |
| Suppliers (each tier) | Own process results, share data, run joint projects |

A cross-functional review forum typically reviews the portfolio, removes barriers, and approves closure and handover. Belt certification should reflect applied projects and demonstrated competence, not only training attendance.

### Common Failure Modes

| Failure mode | Impact | Mitigation |
| --- | --- | --- |
| Tool-driven projects with no clear problem | Effort without results | Charter with measurable problem and baseline |
| Skipping MSA | Conclusions based on measurement noise | Gage R&R before capability or hypothesis tests |
| Capability computed on unstable or small samples | Misleading indices | Check control chart first, use adequate sample |
| Averages hiding variation | Overlooking tails and stratified causes | Use distributions, stratification, and control charts |
| Pushing inventory upstream | Suppliers carry cost, risk is hidden | Joint inventory targets, shared savings, schedule stability |
| JIT without resilience | Supply disruption causes stoppage | Risk-based buffers for critical or long-lead items |
| Kaizen without standard work | Gains erode | Document and audit new standards |
| Improvement changes with no customer notification | Compliance breach, rejected shipments | Change classification and approval step in project plan |
| Gaming opportunity counts in DPMO | False sigma gains | Fixed operational definitions, periodic review |
| Savings double-counted across tiers | Overstated benefits | Finance validation and clear attribution rules |
| Poka-yoke defeated by operators | Defects return | Verification of devices, tamper-resistance, and audit |
| Control plan and FMEA not updated | Controls drift from reality | Link project closure to document updates |
| Over-reliance on inspection | High cost, escapes | Move to prevention and process control |
| Using the belt system as a status ladder | Training without application | Tie certification to completed, validated projects |
| Data held in silos | Cross-tier projects stall | Data-sharing agreements and common formats |

### Maturity Model

| Level | Description | Characteristics |
| --- | --- | --- |
| 1. Reactive | Firefighting, inspection-based quality | Few metrics, no standard work, rework hidden |
| 2. Structured | Basic Lean practices, local problem solving | 5S, standard work, some control charts |
| 3. Systematic | DMAIC projects with trained belts, SPC on key characteristics | MSA used, capability tracked, COPQ measured |
| 4. Integrated multi-tier | Joint projects and shared data across tiers, pull systems and leveled schedules with suppliers | Capability flow-down, shared savings, supplier development |
| 5. Predictive and adaptive | Real-time data, advanced analytics, continuous improvement embedded in daily management | Early detection, validated predictive models, sustained gains |

### Emerging Practices

- **Digital SPC and automated alerts** connect gauges, machines, and quality systems, reducing manual charting and speeding response.
- **Process mining** reconstructs actual flows from event logs, revealing rework loops and waiting not visible on a designed process map.
- **Digital twins and simulation** test flow and variation scenarios before changes are made.
- **Predictive analytics** flags emerging drift or defect risk, though models must be validated and monitored for drift.
- **Shared digital quality data across tiers** allows joint capability monitoring, subject to confidentiality and data-sharing agreements.
- **Resilience-aware Lean** balances waste reduction with strategic buffers and dual sourcing for critical items.

### Implementation Steps

1. **Define objectives:** link improvement goals to customer requirements, cost, delivery, and risk.
2. **Map the chain:** build an extended value stream map and identify critical interfaces between tiers.
3. **Establish measurement:** validate measurement systems, define metrics, and capture baselines (PPM, RTY, OEE, lead time).
4. **Select projects:** screen by impact and effort, with charters and sponsors.
5. **Train and certify practitioners:** cover Lean basics, statistics, MSA, SPC, and problem solving, and include supplier staff where relevant.
6. **Run projects with tollgate reviews:** apply DMAIC or Lean events and verify root causes with data.
7. **Control and standardize:** update control plans, FMEAs, standard work, and training, and notify customers where changes require it.
8. **Validate and share results:** finance validates savings, and tiers agree on attribution.
9. **Sustain and replicate:** audit sustainment, extend successful solutions to similar processes, and refresh the portfolio.

**Conclusion**

Lean and Six Sigma tools deliver value across tiers when four conditions hold:

1. Reliable data: validated measurement systems, consistent defect and opportunity definitions, and stable processes that make capability indices meaningful.
2. A balanced method: Lean to shorten flow and expose problems, and Six Sigma to find and remove the variation and defect causes that remain.
3. System-level thinking: yield, inventory, tolerance, and variation effects measured across tiers, with flow-down of key characteristics and shared improvement projects.
4. Durable control: control plans, standard work, SPC with reaction plans, change control, and verified savings.

Organizations that apply these practices reduce defects, lead time, and inventory together, and turn each tier from a source of propagated variation into a contributor to chain-wide quality. Those that apply the tools without data discipline, cross-tier visibility, or sustainment tend to shift cost between tiers without lowering it.

**Related Topics**

- Statistical Process Control and Control Chart Selection
- Measurement System Analysis and Gage R&R
- Process Capability and Performance Indices
- Failure Mode and Effects Analysis
- Value Stream Mapping and Extended Supply Chain Mapping
- Kanban, Pull Systems, and Vendor-Managed Inventory
- SMED and Changeover Reduction
- Total Productive Maintenance and OEE
- Design of Experiments for Process Optimization
- Poka-Yoke and Mistake-Proofing
- Supplier Corrective Action Requests and 8D Problem Solving
- Supplier Development and Capability Building
- Advanced Product Quality Planning and Production Part Approval
- Bullwhip Effect and Demand Variability
- Design for Six Sigma and Tolerance Design