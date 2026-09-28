## EMI and Noise Considerations in Drives


### Purpose and Scope

Electromagnetic interference (EMI) and electrical noise are inherent byproducts of the high-frequency switching action fundamental to modern motor drives, and managing them is a critical design discipline distinct from, but closely coupled to, the switching and thermal design of the power stage itself. Poorly controlled EMI can degrade a drive's own control accuracy (through corrupted sensor or communication signals), interfere with other nearby electronic equipment, and cause a product to fail regulatory electromagnetic compatibility (EMC) requirements, making EMI/noise management an essential system-level consideration rather than an afterthought layered onto a completed power electronic design.

### Sources of EMI in Motor Drives

**Switching Transitions (dV/dt and dI/dt)**

The rapid voltage and current transitions inherent to PWM switching are the fundamental EMI source in any motor drive: fast voltage rise/fall rates (dV/dt) at the switching device's output node couple capacitively into nearby conductors and the motor cable, while fast current rise/fall rates (dI/dt) through circuit parasitic inductance induce both conducted and radiated noise. Faster switching transitions (favored for lower switching loss, as discussed in switching and thermal design) inherently generate broader-bandwidth, higher-amplitude EMI content, creating a direct design tension between switching efficiency and EMI performance.

**Common-Mode Voltage**

In multi-phase inverter-driven motor systems, the sum of the instantaneous phase voltages relative to a reference point (commonly the DC bus midpoint or ground) does not remain constant during PWM switching, producing a rapidly varying common-mode voltage that drives common-mode current through the parasitic capacitance between the motor windings and the motor frame/ground (and, in motors on bearings, potentially through the motor bearings themselves via capacitive coupling), a major source of both conducted EMI on the power supply lines and, in some installations, accelerated bearing wear from electrical discharge machining (EDM)-like bearing current damage.

**Motor Cable Reflections**

Long motor cables between the drive and motor, combined with the fast voltage rise times of modern switching devices, can create transmission-line reflection effects at the motor terminals, producing voltage overshoot at the motor that can significantly exceed the drive's nominal output voltage — a particular concern for motor winding insulation stress with fast-switching devices (especially SiC/GaN-based drives) and longer cable runs, where the cable length relative to the switching edge's effective wavelength becomes electrically significant.

**Gate Drive and Layout Parasitics**

Parasitic inductance in the power stage's physical layout (particularly in the commutation loop connecting the DC bus capacitor to the switching devices) interacts with the fast current transitions during switching to produce voltage ringing and overshoot at the switch, itself both a potential device stress concern and an EMI source; minimizing this parasitic (commutation loop) inductance through careful power stage physical layout is a key practical EMI and switching-stress mitigation technique.

### EMI Propagation Paths

**Conducted EMI**

- Noise currents/voltages that propagate along physical conductors — power supply cables, motor cables, signal/communication cables, and the equipment's own internal wiring and ground connections — potentially disrupting other equipment sharing the same power distribution system or signal wiring pathways.
- Typically categorized (per most EMC standards) into differential-mode conducted noise (current flowing out on one conductor and returning on another, such as the line and neutral of a power supply) and common-mode conducted noise (current flowing in the same direction on multiple conductors, returning via a separate ground/earth path), with common-mode noise generally the dominant conducted EMI mechanism in switched power electronic equipment due to the common-mode voltage generation mechanism described above.

**Radiated EMI**

- Noise energy that propagates as electromagnetic radiation directly through space, from both intentional current-carrying conductors (acting as unintentional antennas at the frequencies present in the switching waveform's harmonic content) and from any loop formed by circuit conductors, with loop area and the frequency content of the circulating current together determining radiated emission efficiency at a given frequency.

### EMI Mitigation Techniques

**Input EMI Filtering**

A dedicated EMI filter (typically combining common-mode chokes, differential-mode inductors, and X/Y-rated filter capacitors) is commonly installed at the drive's AC line input to attenuate conducted noise before it can propagate onto the facility's power distribution system, sized and designed to meet the specific conducted emission limits of the applicable EMC regulatory standard for the product's intended market and application.

**Output (Motor-Side) Filtering**

- **dV/dt (Output) Filters**: Inductor-based filters placed between the drive and motor cable specifically to reduce the voltage rise time of the drive's PWM output, mitigating motor cable reflection overshoot and reducing high-frequency EMI content, particularly valuable with long motor cable runs or fast-switching wide-bandgap semiconductor drives.
- **Sinusoidal Output Filters**: More extensive LC filtering that reconstructs a near-sinusoidal voltage waveform at the motor terminals from the PWM switched output, providing the most thorough reduction of motor cable reflection and high-frequency motor winding stress, at the cost of additional filter size, weight, and expense compared to a simpler dV/dt filter.
- **Common-Mode Chokes (Motor-Side)**: Ferrite-core chokes placed around the motor cable's phase conductors together, presenting high impedance specifically to common-mode current while having minimal effect on the differential-mode motor drive current, directly targeting the common-mode voltage/current EMI mechanism.

**Shielded Cabling and Grounding Practices**

- Shielded motor cable, with the shield properly bonded (typically 360°, full-circumference bonding at both drive and motor ends for best high-frequency shield effectiveness) to the equipment's grounding system, provides an effective return path for common-mode current close to the source conductors, substantially reducing radiated emission from the motor cable run.
- Proper grounding system design (low-impedance, low-inductance ground connections, appropriate separation and routing of power versus signal/communication cabling) is a foundational EMI mitigation practice independent of any specific filter component, since a compromised grounding system can undermine the effectiveness of otherwise well-designed filtering.

**Enclosure and Physical Layout Considerations**

- Metal equipment enclosures, when properly bonded and with attention to seam/opening design (avoiding slots or gaps that are electrically long relative to the wavelength of significant EMI frequency content), provide a degree of inherent radiated emission shielding.
- Physical separation and orthogonal routing of noisy power cabling (motor cables, DC bus wiring) from sensitive signal cabling (encoder feedback, analog sensor signals, communication cabling) reduces capacitive and inductive coupling between the two, a standard and highly effective low-cost EMI mitigation practice applied during system-level cable routing and panel layout design.

**Bearing Current Mitigation**

Where common-mode voltage-induced motor bearing current is a concern (particularly in larger motors or those with fast-switching drives), mitigation techniques include insulated bearings (electrically isolating one bearing from the shaft/housing current path), shaft grounding rings/brushes (providing a low-impedance path for shaft-induced current to bypass the bearings), and the output filtering techniques described above that reduce the underlying common-mode voltage generation.

### Sensor and Feedback Signal Integrity Under EMI

Because motor drives are themselves significant EMI sources located in close physical proximity to the position/velocity feedback sensors and cabling essential to closed-loop control, careful attention to feedback signal integrity is required specifically within drive system design: differential signaling (as used in RS-422 quadrature encoder outputs and similar interfaces), shielded and properly grounded feedback cabling, and physical routing separation from power cabling are standard practices to prevent drive-generated EMI from corrupting the position/velocity feedback signal the drive itself depends on for accurate control — a case where the drive's own switching noise, left unmitigated, directly threatens the integrity of its own control loop.

### Regulatory and Standards Context

Motor drives sold into commercial and industrial markets are typically subject to formal EMC regulatory requirements (varying by target market/region) governing both conducted and radiated emission limits, as well as immunity requirements (the equipment's own ability to tolerate external EMI without malfunction); [Unverified] the specific applicable standards and limit values vary significantly by product category, power level, and target market, so compliance strategy and applicable standard selection should be confirmed against current regulatory requirements for the specific product and market rather than assumed from general principles.

### Example

An industrial servo drive using SiC MOSFETs, selected for their fast switching and low loss as discussed in switching and thermal design, requires more attentive EMI mitigation than an equivalent silicon IGBT-based drive at the same switching frequency, specifically because SiC's much faster voltage transition times generate broader-bandwidth, higher-amplitude EMI content and more severe motor cable reflection overshoot for a given cable length. The drive manufacturer addresses this by incorporating a motor-side dV/dt filter as standard equipment, specifying shielded motor cable with 360° shield bonding as a mandatory installation requirement, and providing motor-side common-mode chokes as a recommended accessory for installations with cable runs exceeding a specified length — mitigations that would be less critical, though still good practice, for a comparable slower-switching silicon-based drive.

### EMI Source-to-Mitigation Mapping

```mermaid
flowchart TD
    A[PWM Switching Transitions] --> B[Fast dV/dt and dI/dt]
    B --> C[Common-Mode Voltage Generation]
    B --> D[Motor Cable Reflection Overshoot]
    C --> E[Conducted EMI on Power Lines]
    C --> F[Motor Bearing Current]
    D --> G[Winding Insulation Stress]
    A --> H[Radiated EMI from Cable Loops]
    E --> I[Input EMI Filter: Common-Mode Choke + CM/DM Capacitors]
    F --> J[Insulated Bearings or Shaft Grounding Ring]
    D --> K[Motor-Side dV/dt or Sinusoidal Filter]
    H --> L[Shielded Cabling with 360-Degree Bonding]
    G --> K
```

### Key Points

- PWM switching transitions generate EMI through fast dV/dt and dI/dt effects, common-mode voltage generation, and motor cable reflection overshoot, with faster-switching wide-bandgap devices intensifying these effects relative to comparable silicon designs.
- Conducted EMI (predominantly common-mode in switched power electronics) and radiated EMI represent the two primary propagation paths requiring distinct, complementary mitigation approaches.
- Input EMI filters address conducted noise onto the power supply; motor-side filters (dV/dt, sinusoidal, or common-mode chokes) address motor cable reflection, winding stress, and bearing current concerns.
- Shielded cabling with proper 360° bonding, sound grounding practice, and physical separation of power from signal cabling are foundational, broadly applicable EMI mitigation practices independent of specific filter component selection.
- Feedback sensor signal integrity requires specific EMI-hardening attention within drive system design, since the drive's own switching noise can directly corrupt the position/velocity feedback signals its control loop depends on.

**Related Topics**

- Power electronics switching and thermal design trade-offs
- Motor bearing current and electrical discharge machining (EDM) damage mechanisms
- Shielded cable and grounding system design for industrial control panels
- EMC regulatory standards and compliance testing for motor drives
- Wide-bandgap semiconductor (SiC/GaN) adoption and associated EMI implications
- Sensor integration and signal integrity in closed-loop control systems