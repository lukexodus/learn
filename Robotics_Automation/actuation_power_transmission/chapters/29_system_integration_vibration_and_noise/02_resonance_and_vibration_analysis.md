## Resonance and Vibration Analysis


### Overview

Resonance and vibration analysis is the study of how mechanical systems respond to dynamic excitation at or near their natural frequencies, and the analytical and experimental techniques used to predict, measure, and mitigate resonant behavior in actuation and power transmission systems. Uncontrolled resonance is a leading cause of premature mechanical failure, acoustic noise, positioning error, and control instability in drivetrains, making vibration analysis a core discipline in system integration.

### Fundamentals of Mechanical Resonance

#### Single Degree-of-Freedom (SDOF) Model

The simplest vibration model represents a system as a single mass, spring, and damper:

$$m\ddot{x} + c\dot{x} + kx = F(t)$$

with natural (undamped) frequency and damping ratio:

$$\omega_n = \sqrt{\frac{k}{m}} \qquad \zeta = \frac{c}{2\sqrt{km}}$$

At resonance (excitation frequency $\omega \approx \omega_n$), the response amplitude is amplified relative to the static deflection the same force would produce, with the amplification factor governed primarily by damping ratio $\zeta$:

$$\text{Amplification factor} \approx \frac{1}{2\zeta} \quad \text{(at } \omega = \omega_n\text{, for lightly damped systems)}$$

**Key Points**

- Lightly damped systems (low $\zeta$, common in precision-machined metal drivetrain components with minimal inherent damping) exhibit sharp, high-amplitude resonant peaks — small excitation near the natural frequency can produce large-amplitude response.
- The two-inertia, spring-coupled drivetrain model introduced under series elastic actuators and revisited under backlash/compliance/stiffness is a direct extension of this SDOF concept to two masses coupled by a single compliance, and is the most common minimal model used for drivetrain resonance analysis.
- Real drivetrains typically exhibit **multiple resonant modes** (not just one), corresponding to the multiple mass-and-compliance pairs distributed through motor, transmission, shafts, and structure — a full modal analysis (rather than a single SDOF approximation) is often necessary to capture all significant modes.

### Resonance Response Curve

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" font-family="monospace" font-size="11">
<text x="150" y="18" font-size="13" font-weight="bold">Frequency Response Amplitude near Resonance (svg_diagram)</text>
<line x1="60" y1="220" x2="600" y2="220" stroke="#333" stroke-width="1" />
<line x1="60" y1="220" x2="60" y2="40" stroke="#333" stroke-width="1" />
<text x="20" y="45" fill="#333">|X/F|</text>
<text x="590" y="240" fill="#333">ω</text>
<path d="M60,210 Q250,200 320,60 T420,200 Q500,210 580,213" fill="none" stroke="#d93025" stroke-width="2.5" />
<text x="290" y="230" fill="#555" font-size="10">ω_n (low damping)</text>
<path d="M60,210 Q250,205 320,150 T420,205 Q500,210 580,213" fill="none" stroke="#1a73e8" stroke-width="2" stroke-dasharray="4,3" />
<text x="420" y="150" fill="#1a73e8" font-size="10">higher damping</text>
</svg>

### Sources of Vibration Excitation in Actuation Systems

| Excitation Source | Characteristic Frequency Content | Relevance |
| --- | --- | --- |
| Motor cogging torque | Multiple of pole-pair count × rotational speed | Excites structural/drivetrain resonances at specific rotational speeds; particularly relevant at low speed where torque ripple is proportionally significant |
| PWM switching (motor drive electronics) | Switching frequency and harmonics (typically kHz range) | Primarily an electrical/acoustic noise concern rather than mechanical resonance, though can couple into current ripple and torque ripple |
| Gear mesh frequency | Number of teeth × rotational speed | Classic gearbox vibration signature; used diagnostically in condition monitoring (gear mesh frequency and its sidebands indicate gear health) |
| Transmission-specific harmonics (harmonic drive "wave" frequency, cycloidal disc frequency) | Related to wave generator or eccentric rotational speed | Transmission-specific vibration signatures distinct from simple gear mesh |
| External/environmental excitation | Broadband or application-specific (e.g., vehicle/platform vibration, aerodynamic buffeting) | Relevant in mobile robotics and aerospace, as discussed under precision transmission in robotics and aerospace |
| Control-loop-induced excitation | Related to servo bandwidth and any backlash/compliance nonlinearity | Can excite resonance directly if closed-loop bandwidth approaches a structural natural frequency, as discussed under backlash, compliance, and stiffness in drivetrains |

### Modal Analysis

**Key Points**

- **Modal analysis** identifies a structure's or drivetrain's natural frequencies, mode shapes (the spatial pattern of deflection at each resonant frequency), and modal damping, typically via either analytical/numerical methods (finite element analysis, FEA) or experimental methods (impact hammer testing, shaker testing with accelerometers).
- **Experimental modal analysis** (impact/hammer testing) excites the structure with a broadband impulse and measures the resulting vibration response with accelerometers, then computes a frequency response function (FRF) whose peaks identify natural frequencies and whose associated mode shapes are reconstructed from multiple measurement points.
- **Finite element modal analysis** predicts natural frequencies and mode shapes computationally from a structure's geometry, material properties, and boundary conditions, and is commonly used during design (before a physical prototype exists) to identify and redesign around problematic resonances early. [Inference] FEA modal predictions typically require experimental validation/correlation against a physical prototype, since boundary condition idealization, joint stiffness modeling, and manufacturing variation commonly introduce discrepancies between predicted and measured natural frequencies.
- Identifying which specific mode shape corresponds to a problematic resonance (e.g., a torsional drivetrain mode vs. a structural bending mode of a robot link) is essential for selecting an effective mitigation strategy, since torsional and structural modes typically require different remedies (drivetrain stiffness/damping changes vs. structural stiffening, respectively).

### Vibration Mitigation Strategies

| Strategy | Mechanism | Applicability |
| --- | --- | --- |
| Increase stiffness | Raises $\omega_n$ above the excitation frequency range or above the desired control bandwidth | Effective when added mass/cost for stiffening is acceptable; addressed at the drivetrain level under backlash/compliance/stiffness |
| Add damping (viscous, friction, or material damping treatments) | Reduces resonant peak amplitude without necessarily changing $\omega_n$ | Effective for reducing peak vibration amplitude and settling time; does not eliminate the resonant frequency itself |
| Mass/inertia redistribution | Shifts $\omega_n$ away from problematic excitation frequencies | Requires structural or drivetrain redesign; often explored via FEA parametric studies |
| Vibration isolation (isolators/mounts) | Decouples the source of excitation from the sensitive structure via a compliant mount tuned below the excitation frequency | Common for isolating motor vibration from a sensitive sensor or optical payload |
| Tuned mass damper (auxiliary resonator) | An added secondary mass-spring-damper tuned to counteract vibration at a specific target frequency | Effective for a single, well-characterized dominant resonant frequency; adds mass and complexity |
| Active vibration control / notch filtering (control-loop-based) | Controller-implemented compensation (notch filters, resonance-aware feedback) that avoids exciting or actively damps a known resonant mode | Common in servo drives, as referenced under control loop stability and tuning and backlash/compliance/stiffness in drivetrains |
| Avoid operating at resonant speeds | Operational/scheduling constraint: pass through (rather than dwell at) a known resonant rotational speed during acceleration/deceleration | Relevant when a resonance falls within the normal operating speed range but dwelling there is avoidable |

### Notch Filtering in Servo Control

Where a known structural or drivetrain resonance falls within or near the desired control bandwidth, a **notch filter** is commonly added to the servo controller's feedback or command path to attenuate gain specifically at the resonant frequency, allowing higher overall loop gain/bandwidth elsewhere without exciting the resonance:

```mermaid
graph LR
    Error["Error Signal"] --> Notch["Notch Filter (attenuates ω_res)"]
    Notch --> PID["PID/Compensator"]
    PID --> Plant["Motor + Drivetrain (includes resonance)"]
    Plant --> Feedback["Position/Velocity Feedback"]
    Feedback -.-> Error
```

[Unverified] Specific notch filter design parameters (center frequency, bandwidth/Q-factor, depth) must be tuned to the actual measured resonant frequency of the specific system, since a mismatched notch filter can fail to suppress the resonance or can introduce excessive phase lag that degrades overall control performance; this is typically performed using measured frequency response data rather than a generic default setting.

### Damping Mechanisms in Drivetrain Components

**Key Points**

- **Material (hysteretic) damping** arises from internal friction within a material as it cyclically deforms; generally low in metals (especially precision-machined steel and aluminum components common in drivetrains) but can be significant in polymers, composites, or specifically engineered damping materials.
- **Friction (Coulomb) damping** arises from sliding contact (e.g., at bearing surfaces, gear tooth flanks, or seals) and is generally velocity-independent in magnitude, distinguishing it from viscous damping's velocity-proportional behavior.
- **Viscous damping** arises from fluid resistance (lubricant film shear, dashpot-type dampers) and scales with velocity; commonly the dominant intentional damping mechanism in engineered dampers and some bearing/lubrication systems.
- Total system damping in a real drivetrain is typically a combination of all three mechanisms plus, in a closed-loop servo system, "active damping" contributed by the control loop itself — distinguishing the drivetrain's inherent open-loop damping from the effective closed-loop damping the controller provides is important when diagnosing whether a vibration problem is mechanical or control-related.

### Example: Resonant Frequency Shift via Stiffness Increase

Given a drivetrain currently exhibiting a resonance at $f_n = 15\ \text{Hz}$ (identified via experimental modal testing) with an effective stiffness $k_1$ and mass $m$, where the goal is to shift resonance above a desired control bandwidth of 25 Hz:

Since $\omega_n = \sqrt{k/m}$, and frequency scales with the square root of stiffness for fixed mass, achieving a target $f_2 = 30\ \text{Hz}$ (providing margin above the 25 Hz bandwidth target) requires:

$$\frac{f_2}{f_1} = \sqrt{\frac{k_2}{k_1}} \implies \frac{k_2}{k_1} = \left(\frac{f_2}{f_1}\right)^2 = \left(\frac{30}{15}\right)^2 = 4$$

This indicates the relevant stiffness contribution would need to approximately quadruple to shift the resonance from 15 Hz to 30 Hz for a fixed mass — illustrating why resonance shifting via stiffening alone often requires substantial mechanical redesign rather than incremental adjustment, and why damping-based or active (notch-filter) mitigation is frequently pursued as an alternative or complement when large stiffness increases are impractical. [Inference] This calculation assumes mass remains constant; in practice, stiffening a structure (e.g., adding material) often also increases mass, which partially offsets the frequency increase and must be accounted for in an actual redesign via updated FEA or experimental verification rather than the simplified scaling relationship alone.

**Related Topics**

- Backlash, compliance, and stiffness in drivetrains (the structural basis of resonant modes)
- Series elastic actuators as deliberately-designed compliant/resonant elements
- Control loop stability and tuning, including notch filtering and bandwidth limits imposed by resonance
- Condition monitoring and diagnostics using gear mesh frequency and vibration signature analysis
- Finite element analysis (FEA) workflows for predictive modal analysis in mechanical design