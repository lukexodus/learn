## Torsional Vibration Dampers


### Overview

Torsional vibration dampers are devices installed on rotating shaft systems (crankshafts, drivetrains, generator shafts, compressor trains) to reduce the amplitude of angular (torsional) oscillations that arise from cyclic excitation torques, resonance with torsional natural frequencies, or transient events. Unlike lateral vibration, torsional vibration involves angular twist and rotational velocity fluctuation along the shaft axis, and is not directly detectable by standard radial vibration probes, making dedicated torsional measurement and mitigation hardware necessary.

### Sources of Torsional Excitation

**Key Points**

- Reciprocating engines: cyclic gas pressure and inertia torque from each cylinder firing, rich in harmonics of engine firing frequency.
- Electric machines: torque pulsations from variable-frequency drives (VFD) switching harmonics, synchronous motor starting transients, or generator short-circuit fault torques.
- Gear meshing: tooth-mesh frequency excitation and gear error-induced torque ripple.
- Couplings and universal joints: cyclic torque variation from misalignment (particularly Cardan/Hooke's joints, which inherently produce second-order torque fluctuation under angular misalignment).
- Driven-load fluctuation: reciprocating compressors, pumps with periodic load variation.

### Torsional System Modeling Fundamentals

A torsional system is modeled as a series of lumped mass moments of inertia $J_i$ connected by torsional stiffness elements $k_i$ (shaft sections, couplings), analogous to a lateral spring-mass system. The equation of motion for a multi-mass system is:

$$[J]\{\ddot{\theta}\} + [C_t]\{\dot{\theta}\} + [K_t]\{\theta\} = \{T(t)\}$$

where $[J]$ is the inertia matrix, $[K_t]$ the torsional stiffness matrix, $[C_t]$ torsional damping, $\{\theta\}$ angular displacement vector, and $\{T(t)\}$ the applied excitation torque vector.

For a simple two-mass system (inertias $J_1, J_2$ connected by shaft stiffness $k_t$), the torsional natural frequency is:

$$\omega_n = \sqrt{k_t \left(\frac{1}{J_1} + \frac{1}{J_2}\right)}$$

Multi-mass systems require eigenvalue analysis (holzer method or transfer matrix method historically, finite element or lumped-parameter software currently) to extract the full set of natural frequencies and mode shapes.

```mermaid
flowchart LR
    A["J1 (Flywheel)"] -- "k1 (shaft stiffness)" --- B["J2 (Coupling)"]
    B -- "k2 (shaft stiffness)" --- C["J3 (Damper Inertia)"]
    C -- "k3 (shaft stiffness)" --- D["J4 (Driven Load)"]
```

### Classification of Torsional Dampers

**Viscous (Houdaille) Dampers**

Consists of an inertia ring (the "damper mass") free to rotate relative to a housing fixed to the shaft, with the annular gap between them filled with high-viscosity silicone fluid. The device provides pure damping (no added spring stiffness), dissipating energy through fluid shear as relative motion occurs between the free ring and the shaft-mounted housing.

- Optimal design tuning ratio (ratio of damper inertia to system effective inertia at the mounting point) and optimal damping coefficient can be derived to minimize the resonant peak amplitude at the tuned frequency; classical Houdaille damper theory gives closed-form expressions for the optimum inertia ratio and damping ratio that flatten the resonance peak.
- Effective over a broad frequency band since it does not rely on tuning to a specific resonant frequency, but the added inertia may itself shift lower system natural frequencies. [Inference] The magnitude of this frequency shift is design-specific and should be verified by full-system torsional analysis rather than assumed negligible.
- Common in diesel engine crankshaft applications due to compact packaging and effectiveness across a range of engine operating speeds.

**Tuned (Spring-Mass) Torsional Vibration Dampers**

A secondary inertia is connected to the primary shaft through a resilient (rubber or spring) element, forming a two-degree-of-freedom dynamic vibration absorber tuned to a specific problematic order/frequency.

- Rubber-element dampers (elastomeric): the rubber provides both spring stiffness and inherent hysteretic damping; commonly used in automotive and light industrial crankshaft applications. Rubber properties are temperature- and frequency-dependent, so damper performance varies with operating conditions and rubber aging. [Inference] Specific stiffness/damping degradation curves over service life depend on the rubber compound and are typically provided by the damper manufacturer rather than derivable from first principles.
- Dual-mass flywheel (DMF): splits the flywheel into primary (engine-side) and secondary (transmission-side) inertias connected by arc springs, shifting the torsional natural frequency of the drivetrain below idle speed to prevent resonance excitation across the normal operating range; common in modern automotive diesel/manual-transmission applications.

**Centrifugal Pendulum Vibration Absorbers (CPVA)**

Small pendulum masses mounted on the rotating inertia (e.g., crankshaft counterweights) that swing on a specified path (commonly cycloidal or epicycloidal) under centrifugal force. Because the pendulum's natural frequency of oscillation relative to the rotating frame scales directly with rotational speed, a CPVA can be tuned to track a specific engine order (e.g., 2nd order for a 4-cylinder 4-stroke engine) across the entire speed range, rather than being effective only at one fixed frequency.

$$\omega_p = n \cdot \Omega$$

where $\omega_p$ is the pendulum's tuned oscillation frequency, $\Omega$ is shaft rotational speed, and $n$ is the target excitation order — this order-tracking behavior is the defining advantage of CPVA designs over fixed-frequency absorbers.

- Widely used in modern automotive engines (integrated into the flywheel or torque converter) to suppress specific firing-order harmonics without adding a separate damper housing.
- Design constraint: pendulum amplitude is limited by available swing path length before the pendulum "bottoms out" against mechanical stops, which caps the torque amplitude the absorber can counteract.

**Friction (Dry) Dampers**

Use Coulomb friction between relatively rotating members (often combined with springs) to dissipate energy; less common in modern designs due to wear, inconsistent friction coefficient over life, and noise, but historically used in early reciprocating engine and clutch-plate torsional damper designs.

```mermaid
flowchart TD
    A[Torsional Damper Types] --> B["Viscous / Houdaille<br/>Pure damping, broadband"]
    A --> C["Tuned Spring-Mass<br/>Elastomeric / Dual-Mass Flywheel"]
    A --> D["Centrifugal Pendulum<br/>Order-tracking across speed range"]
    A --> E["Friction / Dry<br/>Coulomb damping"]
```

### Design and Tuning Considerations

**Key Points**

- **Placement**: dampers are most effective when installed at the point of maximum angular displacement (antinode) of the torsional mode being targeted — typically the free end of the crankshaft opposite the flywheel, since this location experiences the largest twist amplitude for the fundamental mode.
- **Order matching**: for reciprocating engines, excitation occurs at integer or half-integer multiples of firing frequency (engine orders); the damper (particularly CPVA designs) must be tuned to the specific order expected to coincide with a torsional natural frequency within the operating speed range.
- **Thermal considerations**: viscous and elastomeric dampers generate heat through energy dissipation; sustained high-amplitude operation can degrade silicone fluid or rubber compounds over time, requiring periodic inspection or replacement per manufacturer service intervals.
- **Interaction with system natural frequencies**: adding any damper inertia modifies the overall system's natural frequency map; a torsional analysis of the complete driveline (not just the isolated damper) is required to confirm the damper does not merely shift a resonance into a different, still-problematic operating speed.

### Torsional Vibration Measurement

Because torsional vibration is angular twist/velocity fluctuation superimposed on steady rotation, dedicated measurement approaches are required:

- **Strain gauges** bonded to the shaft surface (often with telemetry or slip-ring signal transfer) measure surface shear strain directly proportional to transmitted torque.
- **Torsional accelerometers / laser torsional vibrometers** measure angular velocity fluctuation non-contact, using laser Doppler techniques on a shaft-mounted diffraction target or two closely spaced points.
- **Shaft encoders / gear-tooth sensors**: compare the instantaneous angular position (or zero-crossing timing) at multiple axial shaft locations against a reference to derive relative twist; commonly implemented using existing gear teeth as an incremental encoder ("zebra tape" or magnetic pickup methods) for field diagnostics.
- **Torsional Excitation Standards**: API 684 and API 617 provide guidance for torsional analysis and acceptable margins between torsional natural frequencies and excitation sources (e.g., typically requiring a minimum separation margin, commonly on the order of 10%, between any torsional natural frequency and known excitation frequencies within the operating speed range). [Inference] Exact required margins vary by standard edition, machine train type, and criticality classification, and should be confirmed against the specific applicable standard revision for a given project.

### Worked Example: Houdaille Damper Optimum Tuning

**Example**

Consider a Houdaille viscous damper with damper inertia $J_d$ and primary system effective inertia $J_p$ at the mounting location, with inertia ratio $\mu = J_d / J_p$.

Classical optimum tuning theory for an untuned viscous (Houdaille) damper gives the optimum damping ratio to minimize the peak dynamic magnifier at resonance:

$$\zeta_{opt} = \frac{1}{\sqrt{2(1+\mu)(2+\mu)}}$$

For a design with $\mu = 0.25$ (damper inertia 25% of primary system inertia):

$$\zeta_{opt} = \frac{1}{\sqrt{2(1.25)(2.25)}} = \frac{1}{\sqrt{5.625}} = \frac{1}{2.372} \approx 0.422$$

**Output**: The damper's silicone fluid viscosity and annular clearance geometry are selected during design so that the resulting damping coefficient corresponds to a damping ratio of approximately 0.422 relative to the damper's own free-oscillation frequency, which minimizes the resonant amplification peak for this inertia ratio. A verification torsional forced-response analysis across the full operating speed range should follow to confirm acceptable stress margins at all excitation orders.

### Related Topics

- Holzer method and transfer matrix method for multi-mass torsional natural frequency extraction
- Campbell diagram construction for torsional excitation order tracking
- Torsional coupling design (elastomeric vs. gear vs. disc couplings) and their stiffness contribution
- API 617/684 torsional analysis acceptance criteria for turbomachinery trains
- Electromechanical torsional interaction in VFD-driven compressor trains
- Fatigue life assessment of crankshafts under combined torsional and bending stress