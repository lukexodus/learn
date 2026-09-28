## Contact Probes and Coordinate-Measurement End-Effectors

### Overview

Contact probes are end-effectors that determine spatial position by physically touching a target surface and registering the location of that contact event. They form the sensing core of coordinate measuring machines (CMMs), robotic metrology arms, and in-process gauging systems. Unlike vision or laser-based non-contact sensors, contact probes derive position data from a mechanical trigger or continuous deflection, giving them very high point-to-point accuracy at the cost of measurement speed and the risk of surface damage on soft materials.

### Core Operating Principles

**Touch-Trigger Probing**

A touch-trigger probe reports a single discrete event: the instant the stylus tip contacts a surface. Internally, most touch-trigger probes (the Renishaw TP20/TP200 family is the reference design) use a kinematic seating mechanism — three pairs of contact points (often a three-cylinder-on-three-ball arrangement) held together by spring preload. When the stylus deflects in any direction, at least one of these six contact points lifts, breaking an electrical circuit. That break is timestamped and correlated with the machine's encoder position at that instant, yielding a single XYZ coordinate per touch.

Key characteristics:

- Repeatability typically in the 0.25–1 μm (1σ) range for precision kinematic probes.
- Pre-travel variation exists: the stylus must deflect a small amount before the circuit breaks, and that deflection is direction-dependent (lobing), which is calibrated out via a qualification sphere.
- Discrete, point-by-point data acquisition — the machine must decelerate, touch, retract, and reposition for every point.

**Scanning (Analog) Probing**

A scanning probe continuously reports stylus deflection along three axes (typically via strain gauges or optical encoders on an internal spring-suspended mechanism), rather than a single trigger event. This allows the CMM to move the probe along a surface at constant velocity while continuously recording deflection plus machine position, reconstructing a dense point cloud or profile.

Key characteristics:

- Enables form measurement (roundness, flatness, profile) far more densely than discrete touch-trigger sampling.
- Requires real-time servo control to maintain the stylus within its linear deflection range while following an unknown or approximately known surface.
- Typical linear scanning ranges are small (around ±0.5–1.5 mm), so a good approximate CAD-based or taught path is required to keep the stylus within range.

### Mechanical Architecture

**Stylus System**

The stylus is the replaceable contact element: a shaft (commonly tungsten carbide, ceramic, or carbon fiber) terminating in a tip, most often a ruby ball (aluminum oxide, extremely hard and low-friction) though silicon nitride or zirconia tips are used for measuring ferrous/steel parts where ruby can gall.

- Stylus length trades off accessibility (reaching into bores, recesses) against stiffness and bending error — longer styli amplify angular errors from probe deflection.
- Star styli (multiple balls radiating from a hub) allow single-orientation access to multiple feature sides without a probe head reorientation.
- Stylus mass and length are used to compute a "weighted length" figure that most CMM controllers use to select an appropriate approach speed, since heavier/longer styli require reduced touch speed to avoid overshoot.

**Probe Head / Indexing**

Contact probes mount to the CMM ram or robot wrist via a probe head, which may be:

- **Fixed** — single orientation, lowest cost, no repeatability loss from indexing.
- **Motorized indexing (e.g., Renishaw PH10)** — rotates in discrete angular increments (commonly 7.5°) about two axes, allowing the stylus to access features from multiple approach vectors without manual reconfiguration. Each index position is independently qualified against a reference sphere.
- **Continuous 5-axis (e.g., Renishaw REVO)** — combines head rotation with probe-tip deflection sensing so both axes contribute to scanning simultaneously, dramatically increasing throughput for complex 3D scanning versus a 3-axis machine repositioning for every patch.

**Kinematic Coupling and Exchange Racks**

Many probe systems use an automatic exchange rack: a kinematic coupling (three grooves or a Kelvin clamp) on the probe body mates repeatably to a receiver on the machine, allowing the controller to swap probe modules (different stylus configurations, touch-trigger vs. scanning heads) mid-program with sub-micron repeatability on re-seating.

### Signal and Control Chain

1. **Contact detection** — kinematic circuit break (touch-trigger) or strain gauge/optical deflection signal (scanning).
2. **Position latch** — on trigger, the CMM's position feedback (typically linear glass scale encoders) is latched at the exact trigger instant, often via a hardware interrupt to avoid software polling latency, which would introduce position error proportional to approach velocity.
3. **Pre-travel/lobing compensation** — the raw latched position is corrected using the probe's calibrated pre-travel vector, derived from qualifying against a certified reference sphere at multiple approach angles.
4. **Coordinate transformation** — corrected point is transformed from machine coordinates through any active indexing-head rotation matrix and stylus offset vector into the part coordinate system (workpiece datum).

### Integration on Robotic Arms vs. Dedicated CMMs

| Aspect | Dedicated CMM | Robot-Mounted Probe |
| --- | --- | --- |
| Positioning accuracy | Sub-micron to a few microns | Typically tens to hundreds of microns (robot joint compliance/backlash dominate) |
| Compensation | Encoder-based, minimal error | Often requires laser tracker or photogrammetry-based volumetric compensation |
| Use case | Lab/QC-grade dimensional metrology | In-line, in-cell inspection where speed and reach matter more than ultimate accuracy |
| Typical probe type | Touch-trigger or scanning | Touch-trigger (simpler signal chain, tolerant of robot jitter) |

When a touch-trigger probe is deployed on an industrial robot rather than a metrology-grade CMM, the robot's own repeatability (commonly 0.02–0.05 mm for a mid-size industrial arm) becomes the dominant error source, often exceeding the probe's own micron-level repeatability by an order of magnitude or more. This is why robot-mounted probing is typically paired with external metrology (laser trackers, photogrammetry targets, or on-part fiducials) for compensation when true CMM-grade accuracy is required.

### Force Control Considerations

Because the stylus must physically contact the surface, force management is critical:

- **Touch-trigger probes** rely on a fixed spring preload (commonly a few grams to tens of grams of trigger force) — low enough to avoid marking soft materials, high enough to give a clean, repeatable circuit break.
- **Scanning probes** actively regulate contact force via closed-loop control, holding a near-constant force (often on the order of 0.1–0.5 N) throughout a scan to prevent surface indentation while maintaining consistent stylus deflection for accurate profile reconstruction.
- **Crash protection** — most probe modules include an overtravel mechanism (a secondary, larger-range kinematic release) that trips before mechanical damage occurs if the stylus contacts a surface unexpectedly or is driven into a fixture; this is separate from the measurement trigger circuit and typically halts machine motion via an interlock.

### Example: Touch-Trigger Measurement Cycle (Pseudocode)

```plaintext
FUNCTION measure_point(approach_position, probe_direction, probe_speed):
    move_to(approach_position)                  # rapid traverse, safe clearance
    move_linear(target_surface_estimate, probe_speed)  # slow, controlled approach
    WAIT FOR trigger_signal OR overtravel_signal
    IF overtravel_signal:
        RAISE crash_condition
    raw_position = latch_encoder_position()
    corrected_position = apply_pretravel_compensation(raw_position, probe_direction)
    corrected_position = apply_stylus_offset(corrected_position, stylus_vector)
    retract_to(approach_position)
    RETURN corrected_position
```

### Diagram: Touch-Trigger Signal Path (svg_diagram)

<svg viewBox="0 0 760 300" xmlns="http://www.w3.org/2000/svg">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Touch-Trigger Probe Signal Path (svg_diagram)</text>
<rect x="20" y="60" width="140" height="60" rx="6" fill="#dbeafe" stroke="#2563eb"/>
<text x="90" y="95" text-anchor="middle" font-size="12" fill="#1a1a1a">Stylus contacts surface</text>
<rect x="200" y="60" width="140" height="60" rx="6" fill="#dbeafe" stroke="#2563eb"/>
<text x="270" y="85" text-anchor="middle" font-size="12" fill="#1a1a1a">Kinematic seat</text>
<text x="270" y="100" text-anchor="middle" font-size="12" fill="#1a1a1a">breaks circuit</text>
<rect x="380" y="60" width="140" height="60" rx="6" fill="#dcfce7" stroke="#16a34a"/>
<text x="450" y="85" text-anchor="middle" font-size="12" fill="#1a1a1a">Hardware interrupt</text>
<text x="450" y="100" text-anchor="middle" font-size="12" fill="#1a1a1a">fires</text>
<rect x="560" y="60" width="180" height="60" rx="6" fill="#dcfce7" stroke="#16a34a"/>
<text x="650" y="85" text-anchor="middle" font-size="12" fill="#1a1a1a">Encoder position</text>
<text x="650" y="100" text-anchor="middle" font-size="12" fill="#1a1a1a">latched at trigger instant</text>
<rect x="200" y="180" width="140" height="60" rx="6" fill="#fef9c3" stroke="#ca8a04"/>
<text x="270" y="205" text-anchor="middle" font-size="12" fill="#1a1a1a">Pre-travel /</text>
<text x="270" y="220" text-anchor="middle" font-size="12" fill="#1a1a1a">lobing correction</text>
<rect x="380" y="180" width="140" height="60" rx="6" fill="#fef9c3" stroke="#ca8a04"/>
<text x="450" y="205" text-anchor="middle" font-size="12" fill="#1a1a1a">Stylus offset &</text>
<text x="450" y="220" text-anchor="middle" font-size="12" fill="#1a1a1a">head rotation</text>
<rect x="560" y="180" width="180" height="60" rx="6" fill="#fce7f3" stroke="#db2777"/>
<text x="650" y="205" text-anchor="middle" font-size="12" fill="#1a1a1a">Corrected XYZ point</text>
<text x="650" y="220" text-anchor="middle" font-size="12" fill="#1a1a1a">in part coordinates</text>
<path d="M160 90 H200" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)"/>
<path d="M340 90 H380" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)"/>
<path d="M520 90 H560" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)"/>
<path d="M650 120 V180" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)"/>
<path d="M560 210 H520" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)"/>
<path d="M380 210 H340" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)"/>
<defs>
<marker id="arrow" markerWidth="8" markerHeight="8" refX="6" refY="3" orient="auto">
<path d="M0,0 L6,3 L0,6 Z" fill="#333"/>
</marker>
</defs>
</svg>

### Calibration / Qualification Workflow

```mermaid
flowchart TD
    A[Mount stylus configuration] --> B[Approach certified reference sphere]
    B --> C[Touch sphere at multiple approach angles: +X -X +Y -Y +Z]
    C --> D[Compute sphere center and effective stylus tip diameter]
    D --> E[Derive pre-travel vector per approach direction]
    E --> F{Additional head index positions?}
    F -- Yes --> B
    F -- No --> G[Store qualification data in probe configuration table]
    G --> H[Ready for measurement program execution]
```

### Common Failure Modes

- **False triggers** — vibration, coolant spray, or electrical noise causing spurious circuit breaks; mitigated with trigger debounce filtering and shielded cabling.
- **Stylus bending/breakage** — undetected micro-bends shift the effective ball-center offset, silently degrading accuracy until requalification; brittle ceramic/carbon-fiber shafts are especially vulnerable to lateral crash loads.
- **Battery/signal dropout** (wireless optical or radio-transmission probe heads) — loss of trigger transmission mid-program; most controllers timeout and flag a measurement fault rather than silently accepting a stale point.
- **Thermal drift** — probe body and stylus expansion under ambient temperature change shifts the calibrated offset; high-accuracy applications requalify periodically or operate in temperature-controlled metrology rooms (commonly 20°C ± 0.5°C).
- **Tip wear/contamination** — ruby tips accumulate debris or micro-pitting over many cycles, increasing trigger scatter; routine cleaning and periodic requalification are standard practice. [Inference: wear rate is highly application- and material-dependent and cannot be generalized to a fixed interval.]

### Selection Criteria

- **Point-based inspection of rigid, hard parts** → touch-trigger probe, fixed or indexing head.
- **Dense freeform surface/profile capture** → scanning probe, ideally paired with continuous 5-axis head for throughput.
- **In-cell robotic inspection, moderate accuracy** → touch-trigger probe on robot wrist, compensated with external tracking metrology if tight tolerances apply.
- **Multi-orientation access without operator intervention** → motorized indexing head with star or extension styli.
- **Soft or delicate materials** → consider non-contact alternatives (laser line scanning, structured light, photogrammetry) since contact probing risks surface marking; contact probing remains preferred where sub-micron discrete-point accuracy is mandatory.

**Related Topics**

- Non-contact metrology end-effectors (laser line scanners, structured-light and photogrammetry heads)
- Kinematic coupling design for automatic tool/probe exchange
- Laser tracker and photogrammetry compensation for robot-mounted metrology
- CMM software: feature construction, GD&T evaluation, and best-fit alignment algorithms
- Force-controlled compliant end-effectors for delicate-part handling
- Volumetric error mapping and robot accuracy compensation techniques