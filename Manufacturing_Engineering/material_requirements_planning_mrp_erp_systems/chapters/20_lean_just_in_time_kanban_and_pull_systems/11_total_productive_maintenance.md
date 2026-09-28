## Total Productive Maintenance


### Overview

Total Productive Maintenance (TPM) is a holistic equipment-management philosophy that integrates maintenance activities directly into production operations, shifting maintenance from a specialized, reactive function performed solely by maintenance technicians to a shared responsibility involving operators, maintenance staff, and engineering. TPM's core objective is to maximize **Overall Equipment Effectiveness (OEE)** by systematically eliminating the six major losses that reduce equipment productivity, primarily through **autonomous maintenance** (operators performing routine care) and **planned/preventive maintenance** (scheduled, condition-based, or predictive interventions before failure occurs).

TPM is foundational to Lean/JIT systems because pull-based, low-inventory environments have little buffer to absorb unplanned equipment downtime — a single unplanned stoppage in a JIT line can halt the entire value stream far more disruptively than in a push system with WIP buffers.

### Key Points

- TPM was formalized in Japan (Nippondenso, a Toyota Group supplier, mid-1960s–1971) and is often associated with the **Japan Institute of Plant Maintenance (JIPM)**, which codified the "8 Pillars" framework.
- Core metric: **Overall Equipment Effectiveness (OEE)**, calculated as the product of Availability, Performance, and Quality.
- **Autonomous Maintenance** transfers routine cleaning, inspection, lubrication, and minor adjustment tasks to machine operators, freeing skilled maintenance technicians for higher-value diagnostic and repair work.
- TPM targets **zero breakdowns, zero defects, and zero accidents** as aspirational goals, pursued through systematic loss elimination rather than accepted as inherent to equipment operation.
- TPM and MRP/ERP intersect primarily through **maintenance scheduling integration** (CMMS/EAM modules), **capacity planning accuracy** (OEE data feeds realistic available-capacity figures into MRP's capacity requirements planning), and **downtime data capture** used to refine planned lead times and safety stock buffers.

### Overall Equipment Effectiveness (OEE)

$$OEE = Availability \times Performance \times Quality$$

**Availability** — proportion of scheduled time the equipment is actually running:

$$Availability = \frac{Operating\ Time}{Planned\ Production\ Time} = \frac{Planned\ Production\ Time - Downtime}{Planned\ Production\ Time}$$

**Performance** — proportion of maximum speed achieved while running:

$$Performance = \frac{Ideal\ Cycle\ Time \times Total\ Units\ Produced}{Operating\ Time}$$

**Quality** — proportion of good units produced:

$$Quality = \frac{Good\ Units}{Total\ Units\ Produced}$$

A "world-class" OEE benchmark commonly cited is 85%, though this varies significantly by industry and equipment type. [Unverified: benchmark figures vary by source and industry — treat as a general reference point, not a universal standard.]

### The Six Big Losses

TPM organizes equipment losses into six categories, each mapped to one of the three OEE components:

| Loss Category | OEE Component Affected | Description |
| --- | --- | --- |
| Equipment failure/breakdown | Availability | Unplanned stoppage due to component failure |
| Setup and adjustment | Availability | Changeover time between product runs, including adjustment/calibration |
| Idling and minor stoppages | Performance | Short stops (often <5 min) not logged as formal breakdowns — jams, sensor faults, misfeeds |
| Reduced speed | Performance | Equipment running below its designed/ideal cycle time |
| Process defects | Quality | Scrap and in-process defects produced during stable running |
| Reduced yield / startup defects | Quality | Defects produced during startup, warm-up, or after a changeover before the process stabilizes |

### The 8 Pillars of TPM

```mermaid
flowchart TD
    ROOT["Total Productive Maintenance (svg_diagram)"] --> P1[1. Autonomous Maintenance]
    ROOT --> P2[2. Planned Maintenance]
    ROOT --> P3[3. Quality Maintenance]
    ROOT --> P4[4. Focused Improvement / Kaizen]
    ROOT --> P5[5. Early Equipment Management]
    ROOT --> P6[6. Training and Education]
    ROOT --> P7[7. Safety, Health, and Environment]
    ROOT --> P8[8. TPM in Administration]
    ROOT --> F["Foundation: 5S (Sort, Set in Order, Shine, Standardize, Sustain)"]
```

1. **Autonomous Maintenance (Jishu Hozen)**: Operators own routine cleaning, inspection, lubrication, and minor tightening/adjustment on their own equipment, typically implemented in a structured 7-step progression (initial cleaning → eliminate contamination sources → develop cleaning/lubrication standards → general inspection training → autonomous inspection → standardization → full self-management).
2. **Planned Maintenance**: Structured preventive maintenance (time-based), predictive maintenance (condition-based, using vibration analysis, thermography, oil analysis), and corrective maintenance scheduling coordinated to minimize unplanned downtime.
3. **Quality Maintenance (Hinshitsu Hozen)**: Equipment condition control aimed at preventing defects at the source, establishing conditions that make defect generation impossible rather than inspecting defects out afterward.
4. **Focused Improvement (Kobetsu Kaizen)**: Small cross-functional teams systematically attack specific chronic losses (one of the Six Big Losses) using root-cause analysis.
5. **Early Equipment Management**: Feeding lessons learned from existing equipment's failure modes and maintainability issues into the design and procurement of new equipment (Maintenance Prevention design).
6. **Training and Education**: Structured skill development for both operators (autonomous maintenance competency) and maintenance technicians (diagnostic/specialist competency).
7. **Safety, Health, and Environment**: Embedding zero-accident goals into equipment design and maintenance procedures, since many maintenance interventions carry elevated safety risk (lockout/tagout, confined space, etc.).
8. **TPM in Administration**: Extending loss-elimination and process-efficiency principles to administrative/office functions supporting production (order processing, procurement, planning).

The entire structure rests on a **5S foundation** (Sort, Set in Order, Shine, Standardize, Sustain), since workplace organization and visual standards are prerequisite to reliably detecting abnormal equipment conditions.

### Maintenance Strategy Spectrum

| Strategy | Trigger | Characteristics |
| --- | --- | --- |
| Reactive/Breakdown Maintenance | Equipment failure occurs | Lowest planning overhead, highest unplanned downtime risk and cost |
| Preventive Maintenance (PM) | Fixed time/usage interval (calendar or meter-based) | Scheduled regardless of actual condition; risk of both over-maintenance and missed failures between intervals |
| Predictive Maintenance (PdM) | Condition-monitoring data crosses a threshold (vibration, temperature, oil particulate) | Maintenance performed based on actual equipment condition, reducing unnecessary interventions |
| Reliability-Centered Maintenance (RCM) | Systematic failure-mode analysis (FMEA-based) determines optimal strategy per component | Most rigorous; assigns the most appropriate strategy (reactive/preventive/predictive) per failure mode rather than uniformly |

### Integration with MRP/ERP Systems

- **CMMS/EAM Integration**: Computerized Maintenance Management Systems (CMMS) or Enterprise Asset Management (EAM) modules — often embedded within the ERP suite (e.g., SAP PM, Oracle EAM) — schedule preventive maintenance work orders that must be coordinated with the MRP-driven production schedule to avoid capacity conflicts.
- **Capacity Requirements Planning (CRP) accuracy**: OEE and downtime history feed realistic **available capacity** figures into MRP/CRP calculations; using nameplate (theoretical) capacity instead of OEE-adjusted capacity is a common cause of chronically infeasible MRP schedules.
- **Maintenance BOMs and spare parts as MRP-planned items**: Critical spare parts are frequently managed as independent-demand or safety-stock items within the same MRP/inventory system used for production materials, requiring coordination between the maintenance planning function and standard MRP net-requirements logic.
- **Downtime data feeding safety stock/lead time calculations**: Historical unplanned downtime distributions inform safety stock and safety lead time parameters elsewhere in the MRP system, since equipment reliability directly affects the variability MRP must buffer against.

### Worked Example

A stamping press line has a planned production time of 480 minutes/shift.

- Downtime logged: 45 minutes (30 min unplanned breakdown, 15 min changeover).
- Operating time: $480 - 45 = 435$ minutes.
- Ideal cycle time: 2 seconds/part (0.0333 min/part).
- Total units produced: 11,800.
- Good units: 11,320 (480 rejected for dimensional defects).

$$Availability = \frac{435}{480} = 0.906\ (90.6\%)$$



$$Performance = \frac{0.0333 \times 11{,}800}{435} = \frac{393.1}{435} = 0.904\ (90.4\%)$$



$$Quality = \frac{11{,}320}{11{,}800} = 0.959\ (95.9\%)$$



$$OEE = 0.906 \times 0.904 \times 0.959 = 0.785\ (78.5\%)$$

A focused improvement team would prioritize the loss category with the largest gap to target — here, Availability and Performance are both near 90%, while Quality (95.9%) is comparatively stronger, suggesting the team should investigate the 30-minute breakdown's root cause and the sources of the ~10% performance gap (minor stops or reduced speed) before addressing the dimensional defect rate.

### Common Pitfalls

- Treating TPM as solely a maintenance-department initiative rather than a cross-functional program requiring operator ownership — autonomous maintenance fails without genuine operator buy-in and skill development.
- Feeding MRP capacity calculations with theoretical/nameplate capacity instead of OEE-adjusted effective capacity, producing schedules the shop floor cannot achieve.
- Measuring OEE inconsistently across lines/plants (differing definitions of "planned production time" or what counts as a "minor stoppage"), making cross-facility benchmarking meaningless.
- Pursuing preventive maintenance intervals set arbitrarily rather than derived from actual failure-mode data (RCM analysis), leading to either excessive unnecessary maintenance or missed failures.
- Neglecting the 5S foundation, which undermines the ability to visually detect abnormal conditions that autonomous maintenance and planned maintenance depend on.

### Next Steps

- **Overall Equipment Effectiveness (OEE)**: detailed loss-tree analysis techniques
- **Autonomous Maintenance** 7-step implementation methodology
- **Reliability-Centered Maintenance (RCM)** and Failure Mode and Effects Analysis (FMEA)
- **Predictive maintenance technologies**: vibration analysis, thermography, oil analysis, IoT condition monitoring
- **Single-Minute Exchange of Die (SMED)** and its overlap with TPM's setup/adjustment loss category
- **CMMS/EAM system integration** with ERP capacity planning modules
- Hybrid Push-Pull Systems and MRP Integration (capacity planning linkage)