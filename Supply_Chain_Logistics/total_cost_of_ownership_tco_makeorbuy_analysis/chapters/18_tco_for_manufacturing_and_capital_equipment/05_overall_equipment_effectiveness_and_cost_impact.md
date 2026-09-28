## Overall Equipment Effectiveness and Cost Impact

### Overview

Overall Equipment Effectiveness (OEE) is a composite manufacturing metric that quantifies how effectively a piece of equipment is utilized relative to its theoretical maximum productive capacity. Within a Total Cost of Ownership (TCO) framework, OEE serves as the bridge between an asset's fixed ownership cost and its realized economic output: two identical machines with identical acquisition and operating costs can have very different effective per-unit costs depending on their OEE, making it a central input for Capital Equipment Selection Analysis and equipment replacement decisions.

### OEE Formula and the Three Factors

$$OEE = Availability \times Performance \times Quality$$

#### Availability

The proportion of scheduled production time the equipment is actually running, net of unplanned and planned stops:

$$Availability = \frac{Run\ Time}{Planned\ Production\ Time}$$



$$Run\ Time = Planned\ Production\ Time - Downtime$$

Downtime includes unplanned stops (breakdowns, jams) and planned stops that consume scheduled time (changeovers, setup, in some conventions).

#### Performance

The proportion of theoretical maximum output rate actually achieved while the equipment is running, capturing speed losses and minor stops:

$$Performance = \frac{Ideal\ Cycle\ Time \times Total\ Count}{Run\ Time}$$

Equivalently expressed as actual run rate divided by ideal (nameplate or design) run rate.

#### Quality

The proportion of produced units that meet quality specifications on the first pass, without rework:

$$Quality = \frac{Good\ Count}{Total\ Count}$$

**Example**

A stamping press has a Planned Production Time of 480 minutes/shift, with 60 minutes of downtime (Run Time = 420 minutes). Ideal cycle time is 2 seconds/part; the press produces 11,000 parts during run time, of which 10,450 pass quality inspection.

$$Availability = \frac{420}{480} = 0.875$$



$$Performance = \frac{(2/60) \times 11{,}000}{420} = \frac{366.7}{420} \approx 0.873$$



$$Quality = \frac{10{,}450}{11{,}000} \approx 0.950$$



$$OEE = 0.875 \times 0.873 \times 0.950 \approx 0.726 \text{ (72.6\%)}$$

### The Six Big Losses

OEE decomposes equipment loss into six standard categories, each mapping to one of the three OEE factors:

```mermaid
flowchart TD
    A[Planned Production Time] --> B[Availability Losses]
    A --> C[Performance Losses]
    A --> D[Quality Losses]
    B --> B1[Breakdowns / Equipment Failure]
    B --> B2[Setup and Adjustment]
    C --> C1[Idling and Minor Stops]
    C --> C2[Reduced Speed Running]
    D --> D1[Process Defects]
    D --> D2[Reduced Yield / Startup Rejects]
    B1 --> E[OEE Score]
    B2 --> E
    C1 --> E
    C2 --> E
    D1 --> E
    D2 --> E
```

### Translating OEE into Cost Impact

#### Effective Cost per Unit

Since ownership and operating costs are incurred against Planned Production Time regardless of OEE, a lower OEE spreads the same fixed cost base over fewer good units produced, raising effective cost per unit:

$$C_{effective/unit} = \frac{Fixed\ Cost_{annual}}{Theoretical\ Max\ Output_{annual} \times OEE}$$

**Example**

Continuing the stamping press example: annualized ownership cost is $29,440 (as computed in Machine and Equipment Ownership Costs), and theoretical maximum annual output at ideal cycle time across all planned production time is 2,592,000 parts.

At $OEE = 0.726$:

$$C_{effective/unit} = \frac{29{,}440}{2{,}592{,}000 \times 0.726} = \frac{29{,}440}{1{,}881{,}792} \approx \$0.01565 \text{ per part}$$

If OEE improved to 0.85 through reduced downtime and scrap, the same fixed cost would spread across 2,203,200 good parts, lowering effective ownership cost per unit to approximately $0.01336 — a reduction of roughly 15% in fixed cost burden per unit without any change in acquisition price.

#### Cost of Lost Capacity

The financial value of OEE losses can be quantified directly by valuing the lost good units at their contribution margin or, from a pure capacity standpoint, at the equipment's burdened hourly rate:

$$Cost\ of\ OEE\ Loss = (1 - OEE) \times Planned\ Production\ Time \times R_{machine,burdened}$$

This framing is particularly useful when comparing an OEE-improvement investment (e.g., predictive maintenance, faster changeover tooling) against a capital equipment replacement, since both compete for the same capital budget to close the same capacity gap.

### World-Class OEE Benchmarks

**Key Points**

- An OEE of 100% represents perfect production: only good parts, as fast as theoretically possible, with no stop time — a theoretical ceiling rather than a practical target.
- [Unverified] Commonly cited industry benchmarks place "world-class" OEE around 85%, with typical unoptimized discrete manufacturing operations often falling in the 40–60% range; these figures vary substantially by industry, process type, and measurement methodology, so they should be treated as general orientation rather than a universal standard.
- Benchmarking OEE against industry figures is less valuable than tracking OEE trend over time on the same equipment, since measurement conventions (e.g., what counts as "planned" downtime) differ across organizations.

### OEE's Role in Capital Decisions

**Key Points**

- In Capital Equipment Selection Analysis, projected OEE (informed by vendor reference data and historical performance of comparable equipment) should adjust the effective throughput used in life-cycle cost comparisons, not just nameplate speed.
- In Automation and Robotics Economics, OEE is the standard metric for quantifying an automation investment's productivity contribution, since automated cells often improve Performance and Quality factors even when Availability is comparable to manual operation.
- Low OEE on existing equipment is a key trigger for equipment replacement analysis: rising Performance and Quality losses (versus Availability losses from aging components) can distinguish a maintenance problem from a fundamental capacity/technology problem requiring capital investment.

### Common Pitfalls

**Key Points**

- Comparing OEE figures across facilities or machines without confirming both use the same definitions for planned production time and loss categorization, since inconsistent conventions make cross-comparisons misleading.
- Treating OEE improvement and capital replacement as mutually exclusive options rather than evaluating the marginal cost of closing the same capacity gap through each path.
- Focusing improvement efforts solely on the lowest of the three OEE factors without considering which loss category has the largest addressable financial impact, since a low score in one factor does not necessarily represent the largest cost opportunity.
- Excluding planned changeover and setup time from Availability loss tracking, which understates the true cost contribution of setup time already modeled separately in Tooling, Fixtures, and Setup Costs.

**Related Topics**

- Capital Equipment Selection Analysis
- Machine and Equipment Ownership Costs
- Tooling, Fixtures, and Setup Costs
- Automation and Robotics Economics
- Equipment Replacement Analysis and Economic Life Determination
- Predictive and Preventive Maintenance Cost Modeling
- Total Cost of Ownership (TCO) Modeling for Capital Assets