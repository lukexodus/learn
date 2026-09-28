## Special Process and Critical Characteristic Control


### Overview

Special Process and Critical Characteristic Control addresses a category of quality risk that ordinary dimensional inspection cannot catch: some manufacturing processes produce results whose conformance cannot be fully verified by examining the finished part, and some product features carry consequences severe enough that ordinary sampling-based acceptance is insufficient. Both concepts exist because standard incoming/outgoing inspection assumes a defect is visible or measurable after the fact — special processes and critical characteristics are precisely the cases where that assumption fails, requiring control to shift from inspecting the output to controlling the process itself.

### Special Processes

**Definition**

A special process (the term originates in AS9100/aerospace quality systems but the underlying concept is universal) is one whose output quality cannot be fully verified by subsequent inspection or testing of the finished product — the process itself must be controlled, monitored, and validated because conformance can only be assured by controlling how the process was run, not by examining what came out of it.

**Canonical Examples**

- **Heat treatment**: internal metallurgical properties (hardness distribution, grain structure) resulting from a specific time-temperature profile cannot be verified externally without destructive testing, and even destructive testing of a sample does not guarantee every unit in the batch received an identical thermal profile.
- **Welding**: internal weld integrity (penetration, absence of subsurface porosity or inclusions) is often only fully verifiable through destructive sectioning or specialized non-destructive testing (radiography, ultrasonic testing), not visual inspection of the weld bead.
- **Plating and coating**: adhesion strength and coating thickness uniformity depend on bath chemistry, temperature, and current density during the process; a coating can appear visually acceptable while having inadequate adhesion that only manifests under later mechanical or environmental stress.
- **Composite curing / adhesive bonding**: bond strength depends on cure temperature profile, pressure, and time; a visually intact bonded joint provides no direct evidence the cure cycle was executed correctly.
- **Non-destructive testing (NDT) itself**: ironically, NDT processes (the inspection method used to verify other special processes) are themselves often classified as special processes, because the reliability of an NDT result depends on operator certification, equipment calibration, and technique parameters that cannot be verified by examining the NDT result alone.

**Control Mechanism: Process Qualification Rather Than Output Inspection**

Because the output cannot be reliably inspected after the fact, special process control shifts the verification burden to the front and middle of the process:

```mermaid
flowchart TD
    A["Process specification defined
(time, temperature, pressure parameters)"] --> B["Equipment qualified
(furnace uniformity survey, calibration)"]
    B --> C["Operator certified
(NADCAP, welding certification, etc.)"]
    C --> D["Process validated
(first article + destructive sample testing)"]
    D --> E["Production run executed
per qualified parameters"]
    E --> F["In-process monitoring
(continuous temperature logging, etc.)"]
    F --> G["Periodic requalification
(equipment, personnel, or process re-audit)"]
```

**Key Points**

- Equipment used for a special process typically requires periodic **uniformity/capability surveys** (e.g., a furnace temperature uniformity survey confirming every location in the load chamber stays within tolerance) rather than simple calibration of a single sensor, because the risk is spatial and temporal variation across the actual production load, not single-point measurement accuracy.
- Operators performing special processes frequently require **formal certification** (welding certifications per AWS/ASME codes, NDT operator certification per NAS410, or accreditation under aerospace-specific programs like **NADCAP**) rather than general on-the-job training, because the skill directly determines outcome quality in a way inspection cannot retroactively catch.
- Special process qualification at a supplier is a common **flow-down requirement**: an OEM's quality system frequently mandates that any supplier tier performing a special process hold specific accreditation (NADCAP is the dominant example in aerospace) as a condition of the supply agreement, because the OEM cannot practically re-verify the process itself and instead relies on accredited third-party audit of the supplier's process control.

### Critical Characteristics

**Definition**

A critical characteristic (also called a Key Characteristic or Critical-to-Quality characteristic, terminology varies by industry and standard) is a product feature whose variation has a disproportionately severe effect on safety, performance, fit, or regulatory compliance, such that its control receives elevated rigor compared to ordinary dimensions on the same part.

**Identification**

Critical characteristics are typically identified during design-stage risk analysis (Design FMEA) by cross-functional teams evaluating which dimensions or properties, if out of specification, would produce a severity-9-or-10-level consequence (using the standard FMEA severity scale) — commonly: safety-related failure, loss of a primary function, or a regulatory non-compliance. This designation is then flowed onto engineering drawings using a standardized symbol (in automotive, the diamond or shield symbol under IATF 16949-linked conventions; in aerospace, similarly distinct drawing notations) so that every downstream tier handling the part recognizes the elevated control requirement without needing separate written instruction.

**Elevated Control Requirements for Critical Characteristics**

- **100% inspection or elevated sampling**: standard AQL (Acceptable Quality Level) sampling plans are frequently overridden for critical characteristics in favor of full inspection, because a sampling-based miss on a critical dimension carries consequences that ordinary sampling risk tolerance does not account for.
- **Statistical Process Control (SPC) monitoring**: critical characteristics are commonly placed under active SPC (control charts tracking the characteristic continuously during production) so that drift is caught before it produces an out-of-specification part, rather than being caught only at final inspection.
- **Process capability requirements**: critical characteristics frequently carry a mandated minimum process capability index ($C_{pk}$), commonly $C_{pk} \geq 1.33$ or higher depending on customer requirement, as a precondition for continued production without 100% inspection.
- **Poka-Yoke (error-proofing)**: where feasible, physical or logical error-proofing is preferred over reliance on inspection for critical characteristics, since a design that makes an out-of-tolerance condition physically impossible to produce or pass forward is inherently more reliable than any downstream detection method.

$$C_{pk} = \min\left(\frac{USL - \mu}{3\sigma}, \frac{\mu - LSL}{3\sigma}\right)$$

where $USL$ and $LSL$ are the upper and lower specification limits, $\mu$ is the process mean, and $\sigma$ is the process standard deviation.

### Interaction Across Tiers

**Key Points**

- Both special process accreditation and critical characteristic designation must flow down through drawings, specifications, and purchase orders to every tier that performs the relevant process or produces the relevant feature — a critical characteristic designated at the OEM's top-level drawing is meaningless if the flow-down to a Tier 3 sub-supplier's shop drawing drops the designation.
- When a critical characteristic or special process is performed at a lower tier, the upstream customer's own incoming inspection and PPAP/qualification requirements (see Change Notification and Engineering Change Control for the PPAP linkage) typically require objective evidence specific to that characteristic or process — a general Certificate of Conformance is usually insufficient; SPC data, capability study results, or NDT records specific to the critical feature are required.
- A special process performed at one tier but only detectable as defective several tiers downstream (e.g., a heat-treatment defect that only manifests as a field failure after months of service load) is precisely the scenario that makes root cause investigation (8D) technically difficult — the defect's origin and its point of detection may be separated by both tiers and time, requiring the genealogy and process records to reconstruct.

### Common Failure Modes

- **Special process performed by an uncertified operator or on unqualified equipment** due to schedule pressure, with the assumption that final inspection will catch any resulting defect — an assumption the special-process definition itself explicitly invalidates.
- **Critical characteristic designation lost during drawing flow-down**: a sub-tier's internal shop drawing fails to carry forward the critical characteristic symbol from the top-level drawing, resulting in standard (non-elevated) inspection being applied to a feature that required 100% inspection or SPC monitoring.
- **Process capability studies performed once at qualification and never revisited**: a process that was capable ($C_{pk} \geq 1.33$) at PPAP time drifts over months of production without ongoing SPC monitoring catching the degradation.
- **Accreditation lapse not caught before use**: a supplier's NADCAP or equivalent special-process accreditation expires, and parts continue to be accepted under the assumption the accreditation remains current without an active verification check at receipt.

### Related Topics

- Design and Process FMEA (Failure Mode and Effects Analysis)
- Statistical Process Control (SPC) and control chart methodology
- PPAP (Production Part Approval Process) and First Article Inspection
- NADCAP and special process accreditation programs
- Poka-Yoke and error-proofing design principles
- Corrective Action Processes (8D) applied to latent special-process defects