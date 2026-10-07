## Safety-Rated Scanners and Standards


A **safety-rated laser scanner** (also called a *safety laser scanner*, *safety LiDAR*, or in standards language an **Electro-Sensitive Protective Equipment, ESPE**, of type **Active Opto-electronic Protective Device responsive to Diffuse Reflection, AOPDDR**) is a certified sensor that detects the presence of people or objects in configurable zones around an Autonomous Mobile Robot (AMR) and triggers a safe stop or speed reduction through a **safety-rated output**. Unlike a navigation LiDAR, whose data feeds probabilistic algorithms, a safety scanner is engineered, tested, and certified so that a dangerous failure of its detection function is demonstrably improbable to a defined level. This makes it a component of the AMR's **safety-related control system**, independent of the navigation software stack.

### 1. Navigation LiDAR vs. Safety-Rated Scanner

**Key Points**

- A navigation LiDAR maximizes information (range, resolution, update rate, point-cloud quality) for mapping and localization; it provides no guarantee that it will detect an obstacle, or that it will report its own failure.
- A safety scanner maximizes *dependable detection of a defined test body within a defined zone* and *self-diagnosis*; it outputs a binary or low-bandwidth safety signal, not a rich point cloud (though many models also expose measurement data as a non-safety secondary channel).
- Safety scanners contain redundant, diverse internal channels (typically two independent processing channels with cross-comparison), continuous self-tests, and defined **safe-state behavior** on fault.

| Attribute | Navigation LiDAR | Safety-Rated Scanner |
| --- | --- | --- |
| Primary purpose | Perception, mapping, localization | Personnel/asset protection |
| Certification | Typically none (laser eye-safety only) | Third-party certified (e.g., by a notified body) to functional-safety standards |
| Failure behavior | Undefined or best-effort | Defined safe state (outputs de-energize) |
| Output | Point cloud / scan array | Safety outputs (OSSD) or safe network telegrams, plus optional measurement data |
| Diagnostics | Basic | Continuous internal self-test, contamination monitoring, cross-checking |
| Configuration | Software parameters | Safety-configured zones, checksummed, often password/lock protected |
| Software change control | Flexible | Controlled configuration with validation and signature |

Never substitute a navigation LiDAR for a safety scanner in a protective function, and never rely on the navigation stack as the sole means of preventing injury.

### 2. Operating Principle

Most safety laser scanners use **pulsed time-of-flight (ToF)** measurement with a rotating mirror (or equivalent scanning mechanism) to sweep an infrared laser across a planar field of view, commonly 190° to 275° for AMR-class devices (270°–275° is typical of corner-mounted units; 360° is achieved by mounting two devices on diagonal corners). Range is computed from the round-trip time of a pulse:

$$d = \frac{c\,\Delta t}{2}$$

where $c$ is the speed of light and $\Delta t$ is the measured round-trip time. Many devices additionally evaluate **remission (reflected intensity)** to discriminate dark or low-reflectivity objects, which is essential because the certified detection capability is specified against a test body of defined low reflectivity.

**Detection capability** is stated as the minimum diameter of a test object reliably detected in the protective field (for example, leg detection at 50–70 mm, or body detection at 150 mm; the precise values are product-configurable options and are published in the device's data sheet and safety manual).

```mermaid
flowchart LR
    A[Laser Emitter<br/>pulsed IR] --> B[Rotating Mirror<br/>scan sweep]
    B --> C[Environment]
    C --> D[Receiver<br/>photodiode]
    D --> E[Channel 1<br/>ToF + evaluation]
    D --> F[Channel 2<br/>ToF + evaluation]
    E --> G{Cross-comparison<br/>and self-test}
    F --> G
    G -->|Zone clear + healthy| H[OSSD / Safe Output ON]
    G -->|Intrusion or fault| I[OSSD / Safe Output OFF]
    I --> J[Safety Controller<br/>or Safe Drive Stop]
```

### 3. Zone Concept: Protective, Warning, and Monitoring Fields

Safety scanners use user-defined **fields** whose geometry is programmed and stored in the device.

- **Protective field (safety field):** Intrusion causes the safety output to switch to the OFF-state, initiating a protective stop. Its size is calculated from the robot's stopping performance (Section 5).
- **Warning field:** Larger than the protective field; intrusion triggers a non-safety signal (speed reduction, audible or visual alert) but is not itself relied upon for the safety function unless separately validated.
- **Field sets / switching cases:** Multiple field pairs are stored and selected in real time (via digital inputs, encoder inputs, or safe network) according to the AMR's operating state, such as speed, steering angle, or direction. This allows short fields at creep speed and long fields at cruising speed, maximizing productivity while preserving safe stopping distance.
- **Simultaneous monitoring cases:** Some devices evaluate several fields at once for staged reactions (for example, slow down in field 2, stop in field 1).
- **Contour and reference monitoring:** Detects unintended change in the mounting geometry or the surrounding boundary.

**Key Points**

- The protective field must include margins for stopping distance, response time, measurement error, reflectivity effects, and (for vertical or oblique mounting) the geometry of the approach.
- Field sets must be selected by a **safe** signal source (safety-rated encoder, safe speed monitor, or safe bus), because a wrong field selection is a dangerous failure.

### 4. Key Standards Landscape

Applicable standards depend on the machine type, region, and industry sector. The list below is representative; always consult the current editions and applicable legal requirements for the specific product and market (editions and numbering change over time).

| Standard | Scope and Relevance to AMR Safety Scanners |
| --- | --- |
| **ISO 13849-1** | Safety-related parts of control systems: defines **Performance Level (PL a–e)**, categories (B, 1–4), diagnostic coverage (DC), MTTFd, CCF. Widely used for AMR safety functions. |
| **ISO 13849-2** | Validation of safety functions under ISO 13849-1. |
| **IEC 62061** | Functional safety of machinery electrical/electronic control systems, using **Safety Integrity Level (SIL 1–3)**. Alternative to ISO 13849-1. |
| **IEC 61508** (Parts 1–7) | Generic functional-safety basis for E/E/PE systems; scanner manufacturers typically certify devices against it (SIL claim limit). |
| **IEC 61496-1** | Electro-sensitive protective equipment (ESPE): general requirements and tests. |
| **IEC 61496-3** (and CLC/TS 61496-3) | Particular requirements for **AOPDDR**: the class of safety laser scanners. |
| **IEC/TS 62998-1** | Safety of machinery: use of sensors for person protection, covering selection and application of protective sensors, including mobile applications. |
| **ISO 3691-4** | Industrial trucks: safety requirements for **driverless industrial trucks and their systems** (AGVs/AMRs used as industrial trucks); defines personnel detection, stopping behavior, and verification. |
| **ANSI/ITSDF B56.5** | US safety standard for driverless, automatic guided industrial vehicles and automated functions of manned vehicles. |
| **ANSI/RIA R15.08** (parts 1–2, where applicable) | US standard for industrial mobile robots (safety requirements for the IMR, its systems, and integration). Note: R15.08-1 covers the robot manufacturer's requirements; parts are aligned with ISO 3691-4 concepts. |
| **ISO 13855** | Positioning of safeguards with respect to the approach speeds of body parts (minimum distance calculations). |
| **ISO 12100** | General principles for design, risk assessment, and risk reduction. |
| **ISO 13482** | Safety requirements for personal care robots (mobile servant robots, etc.); relevant for service/consumer-facing mobile robots. |
| **IEC 60825-1** | Laser product safety classification; safety scanners are generally Class 1 (eye-safe). |
| **IEC 61131-6 / IEC 61784-3 (Functional safety fieldbus profiles)** | Safety protocols (e.g., PROFIsafe, CIP Safety, FSoE) for safe communication of scanner data. |
| **UL 3100 / UL 1740** | North American standards for automated mobile platforms / robots (UL 3100 was developed for automated mobile platforms; applicability varies). |
| **ISO 10218-1/-2 and ISO/TS 15066** | Industrial robot arms and collaborative operation; relevant to **mobile manipulators**, where the arm and base each carry hazards. |

**Key Points**

- **ISO 3691-4** is the anchor AMR-specific standard in many markets; it requires that persons in the path be detected by a **personnel detection system** with safety-related performance, typically PL d (Category 3) for the protective function, unless the risk assessment justifies otherwise.
- The **performance level required** ($PL_r$) is determined by risk assessment (severity, exposure frequency, possibility of avoidance) per ISO 13849-1 risk graph; it is not automatically PL d.
- Regulatory frameworks (e.g., the EU **Machinery Directive 2006/42/EC** and its successor **Machinery Regulation (EU) 2023/1230**, applicable from January 2027) require conformity assessment; harmonized standards provide "presumption of conformity" [Inference: transitional details and harmonization status should be verified for the target date and product].

### 5. Performance Level, Category, and Safety Integrity

#### 5.1 ISO 13849-1 Concepts

The achieved Performance Level of a safety function depends on:

- **Category (B, 1, 2, 3, 4):** Structural architecture and fault-behavior requirements. Category 3 requires that a single fault does not lead to loss of the safety function and, where reasonably practicable, is detected. Category 4 requires that accumulation of faults does not lead to loss of the safety function.
- **MTTF$_d$:** Mean time to dangerous failure of each channel (classified low: 3–<10 years, medium: 10–<30 years, high: 30–100 years, per the standard's channel-level ranges).
- **DC (Diagnostic Coverage):** Fraction of dangerous failures detected by tests (none <60%, low 60–<90%, medium 90–<99%, high ≥99%).
- **CCF (Common Cause Failure):** Scored measures against shared-cause failures (a minimum score of 65 points is required).

Typical certified safety laser scanners for AMR use are rated **Type 3 (IEC 61496), SIL 2 (IEC 61508 / IEC 62061), PL d (ISO 13849-1), Category 3**. Some devices claim higher ratings when used in specific configurations (verify per datasheet).

#### 5.2 Relating PL and SIL (Indicative)

| PL | Approx. PFH$_D$ (1/h) | Approx. SIL |
| --- | --- | --- |
| a | $\geq 10^{-5}$ to $<10^{-4}$ | – |
| b | $\geq 3 \times 10^{-6}$ to $<10^{-5}$ | 1 |
| c | $\geq 10^{-6}$ to $<3 \times 10^{-6}$ | 1 |
| d | $\geq 10^{-7}$ to $<10^{-6}$ | 2 |
| e | $\geq 10^{-8}$ to $<10^{-7}$ | 3 |

The mapping is an approximate correspondence for comparison; PL and SIL are determined by different methodologies and should not be treated as interchangeable without checking the standard's guidance.

#### 5.3 Combining Subsystems

A safety function typically includes an **input** (scanner), **logic** (safety controller or safe PLC), and **output** (safe torque off, contactors, brake). The overall PFH$_D$ is estimated by summation:

$$PFH_{D,\text{total}} \approx PFH_{D,\text{sensor}} + PFH_{D,\text{logic}} + PFH_{D,\text{output}}$$

The overall PL is determined from the total PFH$_D$ (or via the simplified combination table in ISO 13849-1), so the achieved PL of the whole function can never exceed that of the weakest subsystem.

### 6. Calculating the Protective Field (Stopping Distance)

The protective field must be at least as long as the distance the AMR travels between the moment a person enters the field and the moment the AMR has come to a complete stop, plus margins. A commonly used decomposition (consistent with ISO 3691-4 and ISO 13855 principles; verify against the standard and the scanner's safety manual for the exact formula):

$$S_{\text{field}} = S_{\text{stop}} + S_{\text{response}} + Z_{\text{gen}} + Z_{\text{refl}} + Z_{\text{tol}} + C$$

where:

- $S_{\text{stop}}$: braking distance of the vehicle (loaded, worst-case slope, worn brakes/tires, worst-case friction)
- $S_{\text{response}}$: distance traveled during total response time $T_{\text{resp}}$ (scanner response + safety controller + drive/brake actuation)
- $Z_{\text{gen}}$: general measurement-error zone supplement of the scanner (from the manual)
- $Z_{\text{refl}}$: supplement for retro-reflectors in the scan plane, if applicable
- $Z_{\text{tol}}$: supplement for tolerances such as speed measurement error, mounting, mechanical play
- $C$: intrusion-distance or approach margin for body parts, if applicable

For the two dominant terms:

$$S_{\text{response}} = v \, T_{\text{resp}}, \qquad S_{\text{stop}} = \frac{v^2}{2\,a_{\text{brake}}}$$



$$S_{\text{field}} \approx v\,T_{\text{resp}} + \frac{v^2}{2\,a_{\text{brake}}} + Z_{\text{gen}} + Z_{\text{refl}} + Z_{\text{tol}} + C$$

**Example**

An AMR travels at $v = 1.2\ \text{m/s}$. Measured worst-case deceleration under safe stop is $a_{\text{brake}} = 0.6\ \text{m/s}^2$. Total response time (scanner + safety controller + drive contactor/STO) is $T_{\text{resp}} = 0.25\ \text{s}$. Assume supplements $Z_{\text{gen}} = 0.10\ \text{m}$, $Z_{\text{tol}} = 0.05\ \text{m}$, $Z_{\text{refl}} = 0$, $C = 0.10\ \text{m}$.

$$S_{\text{response}} = 1.2 \times 0.25 = 0.30\ \text{m}$$



$$S_{\text{stop}} = \frac{1.2^2}{2 \times 0.6} = \frac{1.44}{1.2} = 1.20\ \text{m}$$



$$S_{\text{field}} \approx 0.30 + 1.20 + 0.10 + 0.05 + 0 + 0.10 = 1.75\ \text{m}$$

**Output**

Protective field length in the direction of travel is approximately **1.75 m** at 1.2 m/s. Halving speed to 0.6 m/s gives $S_{\text{stop}} = 0.30\ \text{m}$ and $S_{\text{response}} = 0.15\ \text{m}$, so $S_{\text{field}} \approx 0.70\ \text{m}$, illustrating why speed-dependent field switching materially increases usable aisle capacity. These numbers are illustrative; actual values must come from measured stopping performance and the manufacturer's manual.

The dependence is quadratic in speed for the braking term, so speed limits and safe speed monitoring are among the most effective levers for reducing required field size.

### 7. Safety Outputs and Connectivity

- **OSSD (Output Signal Switching Device):** Two redundant, short-circuit-monitored, PNP semiconductor outputs (OSSD1/OSSD2) that switch ON together when the field is clear and OFF on intrusion or fault. They are cross-monitored by the downstream safety relay/controller, which detects cross-faults and stuck outputs using test pulses.
- **Safe fieldbus:** Many modern scanners provide safe communication over industrial Ethernet, including **PROFIsafe**, **CIP Safety**, and **FSoE (FailSafe over EtherCAT)**, enabling networked field-set switching and safe status feedback with certified black-channel protocols.
- **Non-safe data channel:** Ethernet/UDP or serial interface for diagnostics, configuration, and (optionally) measurement data for navigation use. Measurement data from a safety scanner is generally **not** safety-rated unless the manufacturer states otherwise.
- **Inputs:** Field-set selection (static or dynamic), restart signals, muting/bypass (if permitted), and incremental-encoder inputs for speed-dependent switching.
- **Restart interlock:** After a protective stop, the safety function must not restart automatically unless the risk assessment and the standard permit automatic restart under defined conditions. A manual reset device located outside the hazard zone with clear view is the default.

### 8. System Architecture for an AMR Safety Function

```mermaid
flowchart TD
    subgraph Sensing
        S1[Front Safety Scanner<br/>Type 3, PL d]
        S2[Rear Safety Scanner<br/>Type 3, PL d]
        E1[Safe Wheel Encoders]
    end
    subgraph Safety_Logic
        SC[Safety Controller<br/>or Safety PLC]
    end
    subgraph Actuation
        STO[Safe Torque Off<br/>in Motor Drives]
        BR[Safety-Rated Brakes]
    end
    subgraph Non_Safety
        NAV[Navigation and<br/>Motion Control Stack]
        HMI[Status / Warning<br/>Indicators]
    end
    S1 -->|OSSD / safe bus| SC
    S2 -->|OSSD / safe bus| SC
    E1 -->|speed| SC
    SC -->|field-set select| S1
    SC -->|field-set select| S2
    SC --> STO
    SC --> BR
    SC -->|status| NAV
    NAV -->|velocity commands| STO
    SC --> HMI
```

**Key Points**

- The **safety chain is independent** of the navigation stack: even if navigation software crashes or commands a collision, the safety controller can remove drive torque.
- The navigation stack must treat safety trips as a normal, expected state (not a fault to be fought), and should slow before reaching protective fields using the warning field or its own costmap.
- Safe speed monitoring (SLS: Safely Limited Speed) can be provided by the drive (per IEC 61800-5-2) or the safety controller, and feeds field-set selection.

### 9. Mounting, Coverage, and Environmental Considerations

- **Mounting height:** Typically low (about 150–300 mm above the floor) to detect legs and low obstacles. A single-plane scanner does not detect objects above or below its scan plane, so overhanging loads, forks, tables, and shelves may require supplementary sensors (3D cameras, additional upward-tilted scanners, bumpers, or mechanical guards).
- **Corner placement:** Two 270° scanners diagonally mounted yield 360° coverage, but blind areas at the vehicle body edges must be assessed against the standard's requirements.
- **Tilt and alignment:** Scan plane must remain within tolerance of the floor plane; floor slopes, ramps, and load pitching can cause the beam to strike the floor (false trips) or pass over low obstacles (missed detection). Mounting tolerance and dynamic pitch must be included in the field design.
- **Reflectivity:** Detection is validated against a low-reflectivity test body (commonly around 1.8% remission for the certified detection capability); very dark clothing must therefore be detected within the certified range.
- **Retro-reflectors:** High-reflectivity markers in or near the scan plane can cause range-estimation errors; some scanners provide reflector supplements.
- **Contamination:** Dust, condensation, oil, and cleaning residue on the optics cover are monitored; the device will warn and then fault (safe state) when a threshold is exceeded. Maintenance schedules and cleaning procedures must follow the manual.
- **Ambient light, EMC, vibration, temperature:** Devices are tested to environmental standards, but installation conditions (strong sunlight, other IR emitters, reflective glass, high vibration on AMR chassis) can reduce availability (nuisance trips) even if safety is preserved.
- **Mutual interference:** Multiple scanners in the same space can interfere; manufacturers implement coding and filtering, but validation in the real environment is recommended.

### 10. Configuration, Validation, and Verification

#### 10.1 Configuration

- Configure with the manufacturer's software (for example, a PC-based safety configuration tool), define zones, resolution, response time, contour/reference checks, and input/output mapping.
- Configurations are **checksummed** and often signed; a confirmed configuration is stored on the device and/or in a removable memory module.
- Access is controlled through password or authorization levels; changes after commissioning require re-validation.

#### 10.2 Validation (per ISO 13849-2 and ISO 3691-4 principles)

1. **Documentation review:** Risk assessment, safety requirements specification, PL$_r$ derivation, safety function definitions.
2. **Calculation verification:** PL/SIL calculation, stopping distance, field length, MTTF$_d$, DC, CCF.
3. **Functional tests:** Verify detection in every field set and every switching case, at maximum speed, with the manufacturer's test bodies.
4. **Stopping distance test:** Measure actual stopping distance under worst-case load and conditions; confirm it is less than the field length minus margins.
5. **Fault injection:** Simulate cable disconnect, OSSD short, encoder loss, contamination, and verify safe-state behavior.
6. **Environmental and edge-case tests:** Ramps, thresholds, reflective surfaces, narrow aisles, occlusions.
7. **Records:** Store the validation report, configuration checksum, and version identifiers.

#### 10.3 Periodic Verification

- Regular checks (daily/shift-level function checks, periodic thorough inspection) as prescribed by the manufacturer and applicable standards.
- Re-validation after any change to hardware, mounting, firmware, speed, load, payload geometry, or field configuration.

### 11. Example: Field-Set Selection Logic

**Example**

A simplified, non-safety illustration of how an AMR's speed bands map to protective field sets. In a real system this mapping runs inside the **safety controller** using safe speed inputs, not in application software.

```python
# Illustrative only: in production, this logic executes in a certified safety
# controller with safe speed inputs (not in the navigation stack).

FIELD_SETS = [
    # (max_speed_mps, field_set_id, protective_length_m)
    (0.3, 1, 0.45),
    (0.6, 2, 0.70),
    (1.0, 3, 1.35),
    (1.2, 4, 1.75),
]

def select_field_set(measured_speed_mps: float, margin_mps: float = 0.05):
    """Select the smallest field set that covers current speed + margin.

    Returns (field_set_id, protective_length_m) or None if speed exceeds
    the maximum validated speed (a safe-stop condition).
    """
    v = abs(measured_speed_mps) + margin_mps
    for v_max, fs_id, length in FIELD_SETS:
        if v <= v_max:
            return fs_id, length
    return None  # exceeds validated speed range -> trigger safe stop

# select_field_set(0.55) -> (2, 0.70)
# select_field_set(1.25) -> None (over-speed: safe stop required)
```

**Output**

At 0.55 m/s the controller selects field set 2 (0.70 m); at 1.25 m/s no validated set applies, so the safe-stop path is taken. The important design principle is that over-range or invalid speed data must fail *toward* the largest field or a stop, never toward a smaller field.

### 12. Integration with Navigation Behavior

- **Avoid nuisance trips:** Use navigation-layer slowing (costmap inflation, speed limits near people, warning-field response) so that the safety field is a last resort rather than the routine controller.
- **Recovery after a stop:** After a protective stop clears, follow the restart-interlock rules; the navigation stack should re-plan or wait, and must not command motion faster than the safety controller allows.
- **Consistency of footprints:** Align the safety field geometry with the navigation footprint and turning envelope, especially during rotation and curved paths, where the swept area differs from a straight-line extrusion. Steering-angle-dependent field sets (or curve-adaptive fields) address this.
- **Dual use of scanner data:** If the scanner's non-safety measurement stream is also used for localization, treat it as an ordinary sensor with respect to navigation, and never as a substitute for the safety function.
- **Logging:** Record safety trips, field-set states, and contamination warnings for maintenance and incident analysis.

### 13. Beyond Single-Plane Scanners

- **Multi-plane / 3D safety scanners and safety-rated 3D cameras/ToF sensors:** Provide volumetric protection for overhangs and manipulators; certification maturity and standard coverage vary by product and region [Inference].
- **Safety-rated radar:** Emerging for outdoor or harsh conditions (dust, fog, rain) where optical methods degrade; adoption depends on standards coverage and product availability [Unverified].
- **Bumpers and tactile edges:** Mechanical contact sensors provide a final-stage detection mechanism to complement non-contact protection, often required or recommended in risk assessments (with limits on contact force/pressure to reduce injury risk).
- **Safe wireless/e-stop, light curtains, and mobile-manipulator protections:** Extend the safety concept when the AMR includes a robotic arm or interacts with fixed machinery.

### 14. Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using non-certified LiDAR for personnel protection | No defined failure behavior; non-compliance | Use certified AOPDDR devices; document conformity |
| Field sized only from nominal braking | Collisions when brakes wear or payload is heavy | Use worst-case braking, measured values, and safety margins |
| Ignoring response time of downstream elements | Field too short | Sum scanner, controller, drive, and brake response times |
| Field-set switching driven by non-safe data | Dangerous failure of selection | Use safe encoders or safe bus for switching inputs |
| Not accounting for load overhang or pitch | Undetected obstacles above/below scan plane | Supplementary sensors, geometry analysis, tilt tolerance |
| Excess nuisance trips from reflections, dust, or ramps | Low availability; users bypass safety | Field optimization, contamination management, layout changes, never bypassing |
| Post-validation changes without revalidation | Invalid safety claim | Change control and configuration checksum verification |
| Assuming PL d from the scanner alone | Whole-function PL is lower | Calculate PL for entire chain (input, logic, output) |
| Conflating safety and navigation obstacle avoidance | Gaps in coverage and responsibility | Separate architectures; navigation is best-effort, safety is certified |

### 15. Design Checklist

1. Perform hazard identification and risk assessment (ISO 12100); determine PL$_r$ for each safety function.
2. Select applicable standards for the machine type and target market (ISO 3691-4, ANSI/RIA R15.08, ISO 13482, and others as appropriate).
3. Choose a certified scanner (Type 3, SIL 2 / PL d or higher as required) with suitable detection capability, range, angular coverage, and interfaces.
4. Define safety functions (protective stop, speed limiting, field switching, restart) and allocate them to certified subsystems.
5. Measure or conservatively derive stopping performance under worst-case conditions.
6. Compute field lengths with all supplements; define speed- and steering-dependent field sets.
7. Assess blind spots, overhangs, and vertical coverage; add supplementary safeguards as needed.
8. Verify PFH$_D$/PL for the entire chain (sensor, logic, output).
9. Configure, lock, and checksum; validate functionally and by fault injection; document.
10. Establish maintenance, cleaning, periodic testing, and change-control procedures.

**Conclusion**

Safety-rated scanners are the cornerstone of personnel protection on AMRs because they provide a certified, self-monitoring, independently evaluated detection function whose failures lead to a safe state rather than silent loss of protection. Effective use depends on more than selecting a compliant device: the protective field must be derived from measured stopping performance, the safety chain must be assessed end-to-end to the required Performance Level, field switching must rely on safe inputs, coverage gaps must be closed with complementary measures, and the resulting configuration must be validated and kept under strict change control. Navigation-layer obstacle avoidance and social-aware planning reduce how often the safety function is triggered, but they never replace it. Behavior, ratings, and required calculations vary by product, standard edition, and jurisdiction, so always reference the current standards and the manufacturer's safety manual for a specific implementation.

**Next Steps**

- Perform a worked ISO 13849-1 PL calculation (MTTF$_d$, DC, CCF, category) for a complete scanner-controller-drive chain
- Study ISO 3691-4 requirements and test procedures for personnel detection and stopping-distance verification
- Explore safe speed monitoring (SLS, SS1, SS2, STO) and safe drive functions per IEC 61800-5-2
- Design curve-adaptive and steering-dependent dynamic fields for differential-drive and omnidirectional AMRs
- Investigate safety-rated 3D sensing for mobile manipulators and overhang detection
- Learn safe fieldbus integration (PROFIsafe, CIP Safety, FSoE) for networked scanner configuration
- Review EU Machinery Regulation (EU) 2023/1230 transition requirements and UL 3100 / ANSI R15.08 conformity paths
- Develop a validation plan template covering functional tests, fault injection, and periodic verification

**Related Topics**

- Speed and Separation Monitoring (SSM) and Power and Force Limiting (PFL)
- Safe Torque Off (STO), Safe Stop 1/2, and safety-rated brakes
- Functional safety lifecycle (IEC 61508, V-model, FMEA/FTA)
- Bumpers, tactile edges, and contact-force limiting
- Human-aware navigation and social force models
- Cybersecurity for safety-configured devices (IEC 62443 interplay with functional safety)
- Fleet-level safety: traffic management, zone locking, and intersection control
- Laser eye safety and IEC 60825-1 classification