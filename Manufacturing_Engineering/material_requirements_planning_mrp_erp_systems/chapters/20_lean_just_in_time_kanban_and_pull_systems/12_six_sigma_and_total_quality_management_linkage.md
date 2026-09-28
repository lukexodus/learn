## Six Sigma and Total Quality Management Linkage


### Overview

Six Sigma and Total Quality Management (TQM) are two related but historically distinct quality-improvement philosophies that, together with Lean/JIT, form the broader continuous-improvement ecosystem in which modern MRP/ERP-driven manufacturing operates. TQM is an organization-wide management philosophy emphasizing continuous improvement, customer focus, and employee involvement across all functions, dating to the quality movements of Deming, Juran, and Ishikawa (1950s–1980s). Six Sigma is a more structured, statistically rigorous methodology (formalized at Motorola in 1986, popularized by General Electric in the 1990s) for reducing process variation and defects using the **DMAIC** (Define-Measure-Analyze-Improve-Control) framework. Their "linkage" lies in Six Sigma often being described as a specific, data-driven implementation vehicle operating within a broader TQM cultural framework — TQM provides the philosophical/organizational umbrella, Six Sigma provides a rigorous statistical toolkit for pursuing it.

### Key Points

- **TQM**: broad, culture-and-philosophy oriented; principles include customer focus, continuous improvement (*kaizen*), total employee involvement, process-centered thinking, integrated systems, and fact-based decision-making.
- **Six Sigma**: narrower, statistically rigorous; defines a defect as any output outside customer specification limits and targets a process capability of 3.4 defects per million opportunities (DPMO), corresponding to a 6σ process (with the commonly cited 1.5σ long-term shift adjustment).
- Both philosophies emphasize **process variation reduction** and **data-driven decision-making**, distinguishing them from purely inspection-based quality control.
- **Lean Six Sigma** is the common hybrid combining Six Sigma's variation-reduction statistical rigor with Lean's waste-elimination and flow-focused tools — highly relevant in JIT/pull environments where both defect reduction and flow efficiency matter simultaneously.
- In an MRP/ERP context, quality-linked data (defect rates, scrap, yield, Cpk/Ppk process capability indices) directly feed **scrap factors in BOMs**, **safety stock calculations**, and **supplier quality scorecards** used in sourcing decisions.

### TQM Core Principles

| Principle | Description |
| --- | --- |
| Customer Focus | Quality is defined by meeting/exceeding customer requirements, internal and external |
| Total Employee Involvement | All employees, not just quality specialists, are responsible for quality |
| Process-Centered Thinking | Quality is built into processes, not inspected in at the end |
| Integrated System | Quality initiatives connect across functions (design, procurement, production, service) rather than operating in silos |
| Continuous Improvement (Kaizen) | Ongoing incremental improvement is preferred over one-time fixes |
| Fact-Based Decision Making | Decisions rely on data and statistical analysis rather than opinion |
| Communication | Effective information flow supports morale and motivation toward quality goals |

TQM is commonly associated with frameworks such as the **Deming Cycle (PDCA: Plan-Do-Check-Act)**, Juran's Quality Trilogy (Planning, Control, Improvement), and Ishikawa's emphasis on root-cause tools (fishbone/cause-and-effect diagrams, quality circles).

### Six Sigma: DMAIC Methodology

```mermaid
flowchart LR
    D[Define<br/>Project charter, CTQs,<br/>voice of customer] --> M[Measure<br/>Baseline data collection,<br/>measurement system analysis]
    M --> A[Analyze<br/>Root cause analysis,<br/>hypothesis testing]
    A --> I[Improve<br/>Solution design,<br/>pilot testing, DOE]
    I --> C[Control<br/>Control plans,<br/>SPC charts, standardization]
    C -.sustain.-> D
```

**Sigma level and defect rate relationship** (with the standard 1.5σ long-term process shift):

| Sigma Level | DPMO | Yield |
| --- | --- | --- |
| 2σ | 308,537 | 69.1% |
| 3σ | 66,807 | 93.3% |
| 4σ | 6,210 | 99.38% |
| 5σ | 233 | 99.977% |
| 6σ | 3.4 | 99.99966% |

**Process capability indices**, central to Six Sigma's statistical rigor:

$$C_p = \frac{USL - LSL}{6\sigma}$$



$$C_{pk} = \min\left(\frac{USL - \mu}{3\sigma},\ \frac{\mu - LSL}{3\sigma}\right)$$

Where $USL$/$LSL$ are the upper/lower specification limits, $\mu$ is the process mean, and $\sigma$ is the process standard deviation. $C_p$ measures potential capability (assuming perfect centering); $C_{pk}$ measures actual capability accounting for how centered the process is between limits. A $C_{pk} \geq 1.33$ is a commonly cited minimum target for a capable process. [Unverified: specific Cpk thresholds vary by industry standard/customer specification.]

### Six Sigma Organizational Roles

- **Champions**: Senior leaders sponsoring projects and removing organizational barriers.
- **Master Black Belts**: Full-time experts training and coaching Black Belts, handling the most complex statistical methods.
- **Black Belts**: Full-time project leaders trained extensively in DMAIC and statistical tools (regression, ANOVA, design of experiments).
- **Green Belts**: Part-time project contributors with foundational Six Sigma training, typically leading smaller-scope projects alongside regular job duties.

### TQM–Six Sigma–Lean Relationship

| Dimension | TQM | Six Sigma | Lean/JIT |
| --- | --- | --- | --- |
| Primary focus | Organizational culture, customer satisfaction | Variation/defect reduction (statistical) | Waste elimination, flow speed |
| Toolset | Quality circles, PDCA, fishbone diagrams | DMAIC, SPC, DOE, hypothesis testing | Kanban, 5S, SMED, value stream mapping |
| Scope | Enterprise-wide philosophy | Project-based, statistically bounded | Process/flow-based |
| Metric emphasis | Customer satisfaction, quality culture maturity | DPMO, Cpk/Ppk, sigma level | Cycle time, WIP, takt adherence, OEE |
| Common hybrid | — | Lean Six Sigma (combines with Lean) | Lean Six Sigma (combines with Six Sigma) |

Rather than competing frameworks, most mature quality programs treat TQM as the overarching cultural commitment ("quality is everyone's job, driven by data and customer focus"), with Six Sigma supplying rigorous statistical project methodology for tackling specific chronic variation problems, and Lean/JIT tools addressing flow and waste — the three are frequently deployed together under a single continuous-improvement program umbrella (commonly branded "Lean Six Sigma" or "Operational Excellence").

### Integration with MRP/ERP Systems

- **Scrap/yield factors in BOMs**: Process capability data (Cpk, historical defect rates) determines the scrap percentage embedded in standard BOMs, directly affecting MRP's gross-to-net requirement calculations.
- **Supplier Quality Management (SQM) modules**: ERP-integrated supplier scorecards track incoming defect rates (PPM), corrective action requests (CAPA/SCAR), and Cpk data submitted by suppliers, feeding into sourcing and approved-vendor-list decisions that ultimately affect MRP's supplier lead-time and reliability assumptions.
- **Statistical Process Control (SPC) integration**: Many ERP/MES suites include SPC charting modules that feed real-time process capability data back into quality management and, indirectly, into safety stock/buffer sizing for chronically variable processes.
- **Non-conformance and corrective action tracking**: Quality modules (often labeled QM in SAP or Quality Management in other ERPs) log defects at receipt, in-process, and at customer return, generating the DPMO/yield data that Six Sigma projects use for baseline measurement.

### Worked Example

A precision-machined component has a specification of $10.00\ mm \pm 0.05\ mm$ (so $USL = 10.05$, $LSL = 9.95$). Sampled process data shows $\mu = 10.01\ mm$, $\sigma = 0.012\ mm$.

$$C_p = \frac{10.05 - 9.95}{6 \times 0.012} = \frac{0.10}{0.072} = 1.39$$



$$C_{pk} = \min\left(\frac{10.05 - 10.01}{3 \times 0.012},\ \frac{10.01 - 9.95}{3 \times 0.012}\right) = \min\left(\frac{0.04}{0.036},\ \frac{0.06}{0.036}\right) = \min(1.11,\ 1.67) = 1.11$$

Because $C_{pk}$ (1.11) is notably lower than $C_p$ (1.39), the process has adequate spread relative to tolerance but is **not well-centered** — it runs closer to the USL side. A Six Sigma Green Belt project applying DMAIC would likely target re-centering the process (an Improve-phase adjustment, e.g., tool offset correction) before pursuing further variance-reduction work, since centering is a lower-cost intervention than reducing $\sigma$ itself. Once corrected, the BOM's scrap factor and any associated safety stock buffer sized to cover historical defect-driven shortfalls could be revised downward in the MRP system.

### Common Pitfalls

- Treating Six Sigma as a replacement for TQM's cultural/organizational commitment rather than a complementary statistical toolkit — Six Sigma projects without genuine organizational buy-in tend to stall after initial pilot success.
- Applying Six Sigma's heavy statistical machinery to problems better solved with simple Lean tools (5 Whys, visual management), creating unnecessary project overhead.
- Setting BOM scrap factors from outdated Cpk data rather than current process capability, causing MRP requirements calculations to systematically over- or under-plan material.
- Confusing $C_p$ and $C_{pk}$ — a high $C_p$ with a low $C_{pk}$ indicates a centering problem, not a variation problem, and calls for a different corrective action.
- Running Six Sigma and Lean/TPM initiatives as separate, uncoordinated programs, leading to competing improvement priorities and conflicting data sources for the same underlying process.

### Next Steps

- Statistical Process Control (SPC) chart types and control limit calculation
- Design of Experiments (DOE) in the Improve phase of DMAIC
- Process capability studies: Cp, Cpk, Pp, Ppk distinctions
- Failure Mode and Effects Analysis (FMEA) as a Six Sigma Analyze-phase tool
- Lean Six Sigma project selection and prioritization (Pareto analysis, CTQ trees)
- Supplier Quality Management and PPM tracking in ERP systems
- Total Productive Maintenance (linkage to Quality Maintenance pillar)