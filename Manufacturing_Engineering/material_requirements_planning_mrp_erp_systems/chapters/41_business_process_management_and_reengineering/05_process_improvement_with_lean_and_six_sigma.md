## Process Improvement with Lean and Six Sigma


### Overview

Lean and Six Sigma are two distinct but complementary continuous improvement methodologies, frequently combined in practice as "Lean Six Sigma." Where Business Process Reengineering (covered previously) pursues radical, clean-slate redesign, Lean and Six Sigma represent the incremental improvement side of the spectrum introduced in that discussion — Lean focused on eliminating waste and improving flow, Six Sigma focused on reducing process variation and defects through statistical rigor. In ERP/MRP contexts, both methodologies apply directly to manufacturing execution, order fulfillment, and planning process quality, and both provide structured techniques for the ongoing process refinement that follows initial ERP go-live.

### Lean vs. Six Sigma: Core Distinction

```mermaid
flowchart LR
    A[Process Improvement (svg_diagram)] --> B[Lean: Eliminate Waste, Improve Flow]
    A --> C[Six Sigma: Reduce Variation, Eliminate Defects]
    B --> D[Speed and Efficiency Focus]
    C --> E[Quality and Consistency Focus]
    D --> F[Lean Six Sigma: Combined Methodology]
    E --> F
```



```
| Dimension | Lean | Six Sigma |
|---|---|---|
| Origin | Toyota Production System | Motorola, later popularized by GE |
| Primary target | Waste (non-value-added activity) | Variation and defects |
| Core question | "Is this step necessary?" | "Why does this step's output vary?" |
| Typical tools | Value Stream Mapping, 5S, Kanban, Pull systems | DMAIC, statistical process control, hypothesis testing |
| Measurement basis | Cycle time, flow efficiency | Defect rate, process capability (Cp/Cpk), sigma level |

**Key Points**
- Lean and Six Sigma are frequently combined precisely because they address different failure modes that often coexist in the same process: a process can be fast but inconsistent (Lean-improved, Six-Sigma-deficient), or consistent but slow (Six-Sigma-improved, Lean-deficient) — genuine process excellence typically requires addressing both dimensions.

### Lean Principles

#### The Five Lean Principles

```mermaid
flowchart TD
    A[1. Define Value from Customer Perspective (svg_diagram)] --> B[2. Map the Value Stream]
    B --> C[3. Create Flow]
    C --> D[4. Establish Pull]
    D --> E[5. Pursue Perfection]
    E -.continuous cycle.-> A
```
```

1. **Define Value**: specify value strictly from the end customer's perspective — a step exists to serve this definition of value, or it doesn't belong in the process at all.
2. **Map the Value Stream**: identify every step in the process and classify each as value-adding, non-value-adding-but-necessary, or pure waste — this directly connects to the Value Stream Mapping technique introduced under process mapping techniques.
3. **Create Flow**: eliminate delays, batching, and interruptions so work moves smoothly from step to step without unnecessary waiting.
4. **Establish Pull**: produce or process only what downstream demand actually calls for, rather than pushing work forward based on upstream capacity or forecast alone — directly relevant to MRP philosophy, where pull-based (kanban, reorder-point) planning contrasts with push-based (forecast-driven MRP) planning discussed elsewhere in materials planning coverage.
5. **Pursue Perfection**: treat waste elimination as an ongoing discipline rather than a one-time project, consistent with the continuous, non-discrete nature that distinguishes incremental improvement from BPR's project-bounded approach.

#### The Eight Wastes (Lean/TIMWOOD+S)

| Waste | Description | ERP/MRP Example |
| --- | --- | --- |
| Transportation | Unnecessary movement of materials | Excess intra-plant material handling due to poor layout |
| Inventory | Excess stock beyond immediate need | Over-conservative safety stock settings in material master |
| Motion | Unnecessary movement of people | Inefficient warehouse picking paths |
| Waiting | Idle time between process steps | Approval queue delays discussed under master data workflows |
| Overproduction | Producing more/sooner than needed | Lot-sizing rules generating excess planned order quantities |
| Overprocessing | Doing more work than the customer values | Redundant data entry/re-validation across systems (directly the failure BPR Principle 7 addresses) |
| Defects | Errors requiring rework | Data quality defects propagating into planning errors, as covered under data quality dimensions |
| Skills (the "+S") | Underutilizing people's knowledge/capability | Not involving process participants in improvement design |

**Key Points**

- The Inventory and Overproduction wastes connect directly to MRP lot-sizing configuration (covered under material master data): a fixed lot size set too large, or safety stock set conservatively without empirical justification, directly manifests as Lean waste even though the system is functioning exactly as configured.
- The Defects waste explicitly ties process improvement back to the data quality dimensions discussed earlier — a data accuracy or completeness defect is not merely an abstract quality metric but a concrete instance of Lean waste requiring rework downstream.

#### Common Lean Tools

- **Value Stream Mapping (VSM)**: as covered under process mapping techniques, used to visualize and quantify waste across an end-to-end flow.
- **5S**: a workplace organization method (Sort, Set in Order, Shine, Standardize, Sustain) commonly applied to physical warehouse/shop-floor environments to reduce motion and search-time waste.
- **Kanban**: a visual, pull-based signaling system controlling work-in-process and replenishment — directly implementable as an MRP type/reorder-point configuration in ERP material master data for suitable components.
- **Kaizen Events**: focused, time-boxed improvement workshops targeting a specific process segment, typically involving the front-line staff who perform the work.

### Six Sigma: DMAIC Methodology

Six Sigma's structured problem-solving framework, DMAIC, provides the standard phased approach for process improvement projects.

```mermaid
flowchart LR
    A[Define (svg_diagram)] --> B[Measure]
    B --> C[Analyze]
    C --> D[Improve]
    D --> E[Control]
```



```
#### Define

- Establish the problem statement, project scope, customer requirements (Voice of the Customer), and success metrics.
- **ERP Example**: "Reduce planned order due-date variance from actual receipt date for Category X components from ±5 days to ±1 day."

#### Measure

- Establish current-state baseline measurements using validated data collection methods — directly parallels the baseline metrics capture step in As-Is process modeling discussed previously.
- **ERP Example**: extracting historical planned-order vs. actual-receipt data from the ERP to quantify current variance distribution.

#### Analyze

- Identify root causes of variation/defects using statistical tools (Pareto analysis, fishbone/Ishikawa diagrams, regression analysis, hypothesis testing) rather than relying on assumption or anecdote.
- **ERP Example**: statistical analysis reveals that variance correlates strongly with a specific vendor's category rather than being distributed evenly — directly actionable as a sourcing/vendor evaluation insight, connecting back to the vendor master data domain and vendor evaluation scoring covered earlier.

#### Improve

- Design and pilot-test solutions addressing the validated root causes identified in Analyze, rather than the assumed causes that motivated the project's initiation.
- **ERP Example**: adjusting the planned delivery time master data field for the affected vendor/material combination based on empirically measured actual lead time, rather than the vendor's quoted (and, per the analysis, unreliable) lead time.

#### Control

- Implement measures to sustain the improvement over time — statistical process control charts, updated standard operating procedures, and often a formal handoff from the project team to process owners.
- **ERP Example**: establishing an ongoing monitoring report comparing planned vs. actual receipt dates, with an alert threshold flagging renewed variance drift — directly analogous to the data quality monitoring and reconciliation mechanisms discussed under ERP-APS integration.

**Key Points**
- DMAIC's emphasis on measurement before action (Measure and Analyze phases preceding Improve) is a direct methodological safeguard against the common failure of implementing a plausible-sounding fix that doesn't actually address the empirically validated root cause.
- The Control phase is frequently under-resourced in practice relative to Define/Measure/Analyze/Improve, yet is what prevents regression to the prior state — this mirrors the broader governance principle (discussed under data governance frameworks) that a one-time improvement without ongoing monitoring tends to erode over time.

### Statistical Process Control and Process Capability

Six Sigma's namesake refers to a specific statistical process capability target — a process operating at six sigma produces extremely few defects per million opportunities, reflecting very tight control of variation relative to specification limits.

$$C_{pk} = \min\left(\frac{USL - \mu}{3\sigma}, \frac{\mu - LSL}{3\sigma}\right)$$

where $USL$ and $LSL$ are the upper and lower specification limits, $\mu$ is the process mean, and $\sigma$ is the process standard deviation. A higher $C_{pk}$ indicates a process more capable of consistently meeting specification.

**Key Points**
- $C_{pk}$ is a standard process capability metric used to quantify whether a process is not only centered correctly (its mean is near target) but also tight enough (low variation) to reliably stay within specification — both conditions must hold, since a well-centered but highly variable process, or a tightly consistent but off-center process, can each still produce defects.
- In ERP/MRP terms, this statistical framework applies directly to manufacturing quality processes (dimensional tolerances on produced parts) but can equally be applied to planning process metrics themselves (e.g., forecast accuracy variance, on-time delivery consistency), treating the planning process as a system subject to the same variation-reduction discipline as a physical manufacturing process.

### Lean Six Sigma Applied to ERP/MRP-Relevant Processes

```mermaid
flowchart TD
    A[Candidate Process for Improvement (svg_diagram)] --> B{Primary Problem: Speed/Waste or Variation/Defects?}
    B -->|Excess waiting, batching, unnecessary steps| C[Apply Lean Tools: VSM, Flow Analysis, Kanban]
    B -->|Inconsistent outcomes, unpredictable quality| D[Apply Six Sigma: DMAIC]
    B -->|Both present| E[Combined Lean Six Sigma Approach]
```
```

| Process | Lean Application | Six Sigma Application |
| --- | --- | --- |
| Master data creation workflow | Eliminate unnecessary approval steps/waiting (as discussed under creation workflows) | Reduce variance in request-to-activation cycle time |
| MRP planning run | Establish pull-based signals for suitable components (kanban) | Reduce planned-vs-actual order timing variance |
| Procure-to-pay | Reduce non-value-added handoffs and waiting | Reduce invoice/PO matching defect rate |
| Production scheduling | Reduce changeover/setup waste | Reduce schedule adherence variance |

### Relationship to Prior BPR Discussion

**Key Points**

- Lean and Six Sigma are appropriately applied to processes that are fundamentally sound but need refinement, whereas BPR (covered previously) targets processes fundamentally misaligned with current needs — selecting the wrong methodology for the situation (applying incremental DMAIC rigor to a process that genuinely needs clean-slate redesign, or applying disruptive BPR to a process merely needing tighter variance control) wastes effort and risks unnecessary disruption.
- In post-go-live ERP operation specifically, Lean Six Sigma is generally the more appropriate ongoing methodology, since the major structural redesign decisions have already been made during implementation (via the As-Is/To-Be and, where applicable, BPR work) — post-go-live process management is typically a continuous-improvement phase rather than a repeated radical-redesign phase.

### Common Pitfalls

**Key Points**

- Applying Lean or Six Sigma tools without first establishing a valid data baseline, undermining the Measure phase's core purpose and risking improvement decisions based on anecdote rather than evidence.
- Treating Lean's waste elimination as a one-time initiative rather than the ongoing discipline the "Pursue Perfection" principle explicitly calls for, allowing waste to silently re-accumulate.
- Skipping the Control phase in Six Sigma projects, achieving a measured improvement that regresses once project attention moves elsewhere.
- Misapplying Six Sigma's statistical rigor to processes better suited to Lean's simpler flow-and-waste analysis (or vice versa), adding methodological overhead disproportionate to the problem's actual nature.
- Pursuing incremental Lean/Six Sigma refinement on a process that data actually indicates is fundamentally broken and better addressed through BPR-style redesign, achieving only marginal gains on a process that needed more fundamental rethinking.
- Excluding front-line process participants from improvement design (violating the Lean "Skills" waste principle), missing practical insight into root causes that only hands-on process execution reveals.

### Related Topics

- Value Stream Mapping techniques in depth (introduced under business process mapping)
- Statistical process control chart design and interpretation for planning process metrics
- Kanban and pull-based replenishment configuration in MRP material master settings
- DMAIC project chartering and Voice of the Customer (VOC) capture methods
- Process capability analysis (Cp/Cpk) applied to manufacturing and planning processes
- Change management and sustaining continuous improvement culture post-ERP go-live