## Scrap, Rework, and Yield Losses

### Overview

Scrap, Rework, and Yield Losses represent the cost of producing output that fails to meet specification on the first pass. This is the Quality factor's underlying cost driver within Overall Equipment Effectiveness (OEE), and it constitutes a variable operating cost category in Total Cost of Ownership (TCO) analysis — one that scales with production volume and process capability rather than with equipment ownership or setup activity. Unlike tooling wear or setup cost, quality loss cost is often the most difficult category to estimate accurately because it accumulates across material, labor, and capacity dimensions simultaneously.

### Definitions and Distinctions

**Key Points**

- **Scrap**: units that fail inspection and cannot be economically recovered; the full material, labor, and machine-time investment in that unit is lost.
- **Rework**: units that fail inspection but can be corrected through additional processing to meet specification; recovers the unit but adds incremental cost.
- **Yield**: the proportion of input material or started units that emerge as good, first-pass output, often expressed as First Pass Yield (FPY) or Rolled Throughput Yield (RTY) across multi-step processes.
- **First Pass Yield (FPY)**: $\frac{Good\ Units\ (no\ rework)}{Total\ Units\ Started}$ at a single process step.
- **Rolled Throughput Yield (RTY)**: the compounded probability that a unit passes all process steps without defect, calculated as the product of each step's FPY.

### Yield Loss Cost Model

#### Scrap Cost

$$C_{scrap} = N_{scrap} \times (C_{material} + C_{labor} + C_{machine\ burden})$$

Where $N_{scrap}$ is the number of scrapped units and each cost component reflects the cumulative investment made in the unit up to the point of scrap detection. A critical driver is *when* in the process the defect is caught: a unit scrapped after the final operation carries the full cumulative cost of every upstream step, while a unit caught at the first operation carries only that step's cost.

**Example**

A part passes through four operations, each adding $3.50 in labor/machine burden on top of a $6.00 raw material cost. If scrap is detected only at final inspection (after all four operations):

$$C_{scrap/unit} = 6.00 + (4 \times 3.50) = 6.00 + 14.00 = \$20.00$$

If the same defect could instead be detected after the first operation via in-process inspection:

$$C_{scrap/unit,early} = 6.00 + 3.50 = \$9.50$$

This illustrates why in-process inspection and poka-yoke (error-proofing) investment is frequently justified purely on scrap-cost-avoidance grounds, independent of any customer-quality benefit.

#### Rework Cost

$$C_{rework} = N_{rework} \times (C_{rework\ labor} + C_{rework\ material} + C_{rework\ machine\ time})$$

Rework cost is added on top of the unit's original production cost rather than replacing it, and rework operations frequently consume disproportionate machine capacity since they are typically manual, non-standard operations that do not benefit from the same cycle-time optimization as the primary process.

$$Total\ Unit\ Cost_{reworked} = C_{original\ production} + C_{rework}$$

#### Rolled Throughput Yield and Compounded Cost

For a multi-step process with per-step FPY of $Y_1, Y_2, \ldots, Y_n$:

$$RTY = Y_1 \times Y_2 \times \cdots \times Y_n$$

**Example**

A five-step process with per-step FPY of 98%, 97%, 99%, 96%, and 98%:

$$RTY = 0.98 \times 0.97 \times 0.99 \times 0.96 \times 0.98 \approx 0.874$$

Despite every individual step appearing to have an acceptable ~96–99% yield, the compounded effect drops overall first-pass yield to roughly 87.4%, meaning nearly 1 in 8 units requires scrap or rework by the end of the process. [Inference] This compounding effect is frequently underappreciated in practice, since individual step-level yield metrics can each look acceptable in isolation while producing a materially higher aggregate loss rate than intuition would suggest.

### Yield Loss Cost as a Multiplier on Input Requirements

To produce a target quantity of good output $Q_{good}$ given an RTY, the required starting input quantity is:

$$Q_{start} = \frac{Q_{good}}{RTY}$$

**Example**

To deliver 10,000 good units at $RTY = 0.874$:

$$Q_{start} = \frac{10{,}000}{0.874} \approx 11{,}442 \text{ units must be started}$$

The additional 1,442 units consume raw material, machine capacity, and labor without contributing to sellable output — this "hidden factory" effect is a direct capacity and cost tax on the entire production system, and it directly reduces effective throughput as covered in Throughput and Capacity Cost Analysis.

### Cost of Quality Framework

Scrap and rework sit within the broader Cost of Quality (COQ) model, which categorizes quality-related cost into four buckets:

```mermaid
flowchart TD
    A[Cost of Quality] --> B[Prevention Costs]
    A --> C[Appraisal Costs]
    A --> D[Internal Failure Costs]
    A --> E[External Failure Costs]
    B --> B1[Process Design, Training, Poka-Yoke Investment]
    C --> C1[Inspection, Testing, Calibration]
    D --> D1[Scrap, Rework, Downgrade - Caught Before Shipment]
    E --> E1[Warranty, Returns, Field Failures, Recalls]
```

Internal failure costs (scrap and rework as covered here) are generally far less expensive than external failure costs, which is the standard justification for prevention and appraisal investment: catching a defect internally, even after significant processing cost has accumulated, is typically far cheaper than a defect reaching the customer.

### Yield Loss Impact on TCO and Equipment Decisions

**Key Points**

- In Capital Equipment Selection Analysis, a machine's process capability index ($C_{pk}$) and historical yield performance should be weighted alongside throughput and cost, since a faster but lower-yield machine can have a higher effective cost per good unit than a slower, higher-yield alternative.
- In Automation and Robotics Economics, quality/yield improvement is frequently a larger driver of automation ROI than labor displacement alone, particularly for processes where human variability is the dominant defect source.
- Yield losses directly reduce the effective output used in per-unit ownership and capacity cost calculations (see Overall Equipment Effectiveness and Cost Impact and Throughput and Capacity Cost Analysis), meaning yield improvement initiatives compete directly with capital equipment investment as a lever for reducing effective per-unit cost.

### Common Pitfalls

**Key Points**

- Costing scrap using only raw material cost, omitting the accumulated labor and machine-burden investment in units scrapped late in the process.
- Evaluating individual process-step yield in isolation without calculating Rolled Throughput Yield, understating the compounded cost impact across a multi-step process.
- Treating rework as cost-neutral recovery rather than an added cost on top of original production cost, and failing to account for the disproportionate capacity consumption of manual rework operations.
- Underinvesting in early-detection inspection because its cost is visible and immediate, while the scrap-cost-avoidance benefit it generates is diffuse and easy to underweight in a simple cost comparison.
- Excluding external failure costs (warranty, returns, recalls) from the broader quality cost picture, focusing exclusively on internal scrap/rework and understating the full financial case for quality investment.

**Related Topics**

- Overall Equipment Effectiveness and Cost Impact
- Throughput and Capacity Cost Analysis
- Capital Equipment Selection Analysis
- Automation and Robotics Economics
- Cost of Quality (COQ) Framework
- Process Capability Analysis ($C_p$, $C_{pk}$)
- Statistical Process Control and Defect Prevention