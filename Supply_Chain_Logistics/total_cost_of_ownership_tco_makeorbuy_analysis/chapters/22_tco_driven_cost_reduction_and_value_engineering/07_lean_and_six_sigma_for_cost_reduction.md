## Lean and Six Sigma for Cost Reduction


### Definition and Scope

Lean and Six Sigma are two complementary process-improvement methodologies frequently combined into a single integrated discipline ("Lean Six Sigma") applied to reduce cost by eliminating waste and reducing variation in operational processes. **Lean** originated from the Toyota Production System and focuses on eliminating non-value-adding activity (waste) to increase process speed and flow. **Six Sigma** originated at Motorola and focuses on reducing process variation and defects through rigorous statistical analysis. Where Value Engineering targets the cost embedded in product design and DFMA/DFMS target the cost embedded in manufacturing and service design, Lean Six Sigma targets the cost embedded in *how work is actually performed* — the process steps, handoffs, and decision points that consume time and resources regardless of how well the underlying product itself is designed.

Both methodologies contribute directly to TCO reduction because process waste and variation manifest as cost throughout the value chain: excess inventory carrying cost, rework and scrap cost, cycle-time-driven overhead, and quality-failure cost that propagates downstream into warranty and field-service expense.

### Lean: The Eight Wastes (TIMWOODS)

Lean methodology organizes non-value-adding activity into eight recognized waste categories, commonly remembered by the mnemonic TIMWOODS:

| Waste | Description | Cost Impact |
| --- | --- | --- |
| **T**ransportation | Unnecessary movement of materials or products between process steps | Handling labor, damage risk, lead time |
| **I**nventory | Excess raw material, WIP, or finished goods beyond immediate need | Carrying cost, obsolescence risk, tied-up working capital |
| **M**otion | Unnecessary movement by people (reaching, walking, searching) | Labor time, ergonomic injury risk |
| **W**aiting | Idle time while material, information, or equipment is unavailable | Extended cycle time, underutilized labor |
| **O**verproduction | Producing more or sooner than immediately needed | Excess inventory, masked quality problems, cash flow impact |
| **O**verprocessing | Performing work beyond what the customer actually requires or values | Wasted labor and material on unneeded precision/features |
| **D**efects | Errors requiring rework, scrap, or field correction | Rework labor, scrap material, warranty cost, customer trust |
| **S**kills (underutilized) | Failing to use employees' full capability, knowledge, or ideas | Lost improvement opportunity, disengagement |

[Inference] Overproduction is frequently identified in Lean literature as the most damaging of the eight wastes because it directly generates several of the others (excess inventory, additional transportation and motion to store and retrieve it, and masked defects that go undetected longer), though the relative severity ranking can vary by specific operational context.

### Core Lean Tools for Cost Reduction

**Value Stream Mapping (VSM)**

- Documents every process step required to deliver a product or service, from raw material to customer delivery, classifying each step as value-adding, non-value-adding-but-necessary, or pure waste
- Calculates **Process Cycle Efficiency**:

$$Process\ Cycle\ Efficiency = \frac{Value\text{-}Adding\ Time}{Total\ Lead\ Time} \times 100$$

[Inference] Process cycle efficiency below roughly 5-10% is commonly cited as typical for unoptimized administrative and batch-manufacturing processes in Lean case studies, indicating the large majority of total lead time is waiting or non-value-adding activity rather than genuine value creation — though this baseline varies substantially by industry and process type.

**5S Workplace Organization**

- Sort, Set in order, Shine, Standardize, Sustain — a structured method to eliminate motion waste and search time by ensuring tools, materials, and information have a defined, visually managed location

**Kanban and Pull Systems**

- Replace forecast-driven "push" production with demand-driven "pull" signals, directly reducing overproduction and excess inventory waste

**Single-Minute Exchange of Die (SMED)**

- Reduces equipment changeover time, enabling smaller batch sizes without proportional loss of throughput, which reduces both inventory carrying cost and overproduction incentive

### Six Sigma: DMAIC Methodology

Six Sigma structures process improvement projects through a five-phase DMAIC framework:

```mermaid
flowchart LR
    D["Define<br/>Project scope,<br/>customer requirements,<br/>cost of poor quality"] --> M["Measure<br/>Baseline process<br/>performance and<br/>defect rate data"]
    M --> A["Analyze<br/>Root cause<br/>identification via<br/>statistical analysis"]
    A --> I["Improve<br/>Design and implement<br/>solutions addressing<br/>root causes"]
    I --> C["Control<br/>Sustain gains via<br/>monitoring and<br/>process controls"]
```

**Define**: Establish project charter, customer critical-to-quality (CTQ) requirements, and estimated cost of poor quality (COPQ) as the financial justification for the project

**Measure**: Establish a statistically valid baseline of current process performance, typically including defect rate expressed as **Defects Per Million Opportunities (DPMO)**:

$$DPMO = \frac{Number\ of\ Defects}{Number\ of\ Units \times Opportunities\ per\ Unit} \times 1{,}000{,}000$$

DPMO converts directly to a **sigma level**, the namesake metric of the methodology — a process operating at "Six Sigma" achieves approximately 3.4 DPMO, representing a very high degree of process control, while lower sigma levels correspond to progressively higher defect rates.

**Analyze**: Apply statistical tools (Pareto analysis, fishbone/Ishikawa diagrams, hypothesis testing, regression analysis) to identify statistically validated root causes rather than assumed causes

**Improve**: Develop, pilot, and validate solutions addressing the confirmed root causes, often using design of experiments (DOE) to optimize process parameters

**Control**: Implement statistical process control (SPC) charts, standard operating procedures, and monitoring systems to sustain the improvement and detect any regression

### Cost of Poor Quality (COPQ)

A central financial justification metric linking Six Sigma directly to TCO reduction:

$$COPQ = C_{internal\ failure} + C_{external\ failure} + C_{appraisal} + C_{prevention}$$

| Component | Description |
| --- | --- |
| Internal failure cost | Scrap, rework, re-inspection before the product reaches the customer |
| External failure cost | Warranty claims, returns, field service, liability, lost customer goodwill |
| Appraisal cost | Inspection, testing, and auditing activity to detect defects |
| Prevention cost | Process design, training, and error-proofing intended to prevent defects from occurring |

[Inference] A commonly cited principle in quality management literature holds that the cost of a defect increases by roughly an order of magnitude at each stage it escapes detection (design, production, customer use) — meaning prevention-stage investment typically returns a favorable ratio relative to external-failure cost avoided, though the precise multiplier varies by industry and specific defect type and should not be treated as a fixed universal constant.

### Worked Example: Six Sigma Project on a Welding Defect

An automotive component manufacturer identifies a weld-joint defect causing 2.1% of units to fail final inspection, requiring rework at $45/unit and occasionally escaping to the field, generating warranty claims averaging $310/incident.

**Define phase**: Baseline production is 400,000 units/year; COPQ estimated at $45 × (0.021 × 400,000 × 0.85 caught internally) + $310 × (0.021 × 400,000 × 0.15 escaping to field)

$$COPQ_{internal} = 45 \times (0.021 \times 400{,}000 \times 0.85) = 45 \times 7{,}140 = \$321{,}300$$



$$COPQ_{external} = 310 \times (0.021 \times 400{,}000 \times 0.15) = 310 \times 1{,}260 = \$390{,}600$$



$$Total\ COPQ = 321{,}300 + 390{,}600 = \$711{,}900\ annually$$

**Measure/Analyze phases**: Statistical analysis of weld parameters (current, voltage, travel speed, fixture positioning) via regression identified fixture positioning tolerance as the dominant root cause, accounting for the majority of defect variance.

**Improve phase**: Redesigned fixture with tighter locating tolerance and add-on sensor verifying part position before weld cycle initiation, validated via designed experiment showing defect rate reduction to 0.3%.

**Control phase**: Statistical process control chart implemented on weld current/voltage with automatic cycle abort on out-of-control signal.

**Result**:

$$COPQ_{new} = 45 \times (0.003 \times 400{,}000 \times 0.85) + 310 \times (0.003 \times 400{,}000 \times 0.15) = 45{,}900 + 55{,}800 = \$101{,}700$$



$$Annual\ Savings = 711{,}900 - 101{,}700 = \$610{,}200$$

[Inference] Reductions of this general magnitude are commonly reported in Six Sigma case studies where a dominant single root cause is identified and corrected, though results depend heavily on whether the true root cause was correctly isolated during the Analyze phase — projects that address a secondary or partial cause typically show smaller and less durable improvement.

### Lean Six Sigma Integration

```mermaid
flowchart TD
    A[Value Stream Map<br/>identifies waste-heavy<br/>process segment] --> B{Is the primary issue<br/>waste/flow or<br/>defects/variation?}
    B -- Waste/Flow --> C[Apply Lean tools:<br/>5S, Kanban, SMED]
    B -- Defects/Variation --> D[Launch DMAIC<br/>Six Sigma project]
    C --> E[Measure cycle time<br/>and inventory reduction]
    D --> F[Measure DPMO and<br/>COPQ reduction]
    E --> G[Sustain via visual<br/>management and standard work]
    F --> H[Sustain via SPC<br/>and control plans]
    G --> I[Re-map value stream<br/>for next improvement cycle]
    H --> I
```

### Relationship to Broader TCO and Cost Reduction Strategy

- **Value Engineering** and Lean Six Sigma are complementary but target different cost layers: VE optimizes what is designed into the product itself, while Lean Six Sigma optimizes how the product is actually produced and delivered given that design — a well-value-engineered product can still carry high hidden cost if its production process is waste-laden or defect-prone
- **Design for Manufacturability and Assembly** reduces the theoretical potential for defects and waste at the design stage; Lean Six Sigma ensures that potential is actually realized in the operating process, since even a well-designed product can be poorly executed
- **Specification rationalization** and Six Sigma's variation-reduction focus reinforce each other: reduced specification variety simplifies process control and makes statistical process control more effective, since fewer distinct specifications mean more homogeneous, higher-volume process data for control chart analysis

### Common Pitfalls in Lean and Six Sigma Cost Reduction Programs

- Applying Six Sigma's heavy statistical toolkit to problems that are actually pure Lean flow/waste issues, over-engineering the analysis relative to the problem's actual nature
- Applying Lean waste elimination to a process with a fundamental root-cause defect problem, achieving speed improvements without addressing the underlying quality issue
- Treating DMAIC as a one-time project rather than embedding the Control phase's monitoring discipline into ongoing operations, allowing the process to regress after the project team disbands
- Selecting projects based on visible symptom cost rather than validated Cost of Poor Quality analysis, leading to effort spent on low-impact problems while larger COPQ drivers go unaddressed
- Underestimating the organizational change-management effort required to sustain 5S and standard work discipline after initial implementation enthusiasm fades
- Pursuing local process optimization that inadvertently shifts waste or cost to an adjacent process step rather than achieving genuine end-to-end value stream improvement

### **Related Topics**

- Value Stream Mapping and Process Cycle Efficiency Analysis
- Statistical Process Control and Control Chart Design
- Design of Experiments (DOE) for Root Cause Validation
- Cost of Poor Quality Modeling and Financial Justification
- Value Analysis and Value Engineering (Function-Cost Optimization)
- Design for Manufacturability and Assembly
- Kanban and Pull-Based Production Systems
- Total Productive Maintenance (TPM) Integration with Lean Programs