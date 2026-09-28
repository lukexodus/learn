## Electrical Noise and EMI Mitigation


### Overview

Electromagnetic interference (EMI) is unwanted electrical noise coupled into control system conductors from external sources, capable of causing erratic PLC input readings, corrupted communication packets, nuisance tripping, or in severe cases, unpredictable output behavior. EMI mitigation is a systems-level discipline spanning panel layout, cable selection, grounding, filtering, and component selection, building on grounding, bonding, and shielding practices as the foundational noise-control layer, and extending them with additional filtering and suppression techniques.

### Sources of EMI in Industrial Environments

#### Conducted vs. Radiated EMI

- **Conducted EMI**: Noise traveling along a physical conductor (power line, signal cable, ground path) directly into equipment
- **Radiated EMI**: Noise transmitted through free space as an electromagnetic field and picked up by nearby conductors acting as unintended antennas

#### Common Industrial Noise Sources

| Source | Mechanism | Typical Frequency Range |
| --- | --- | --- |
| Variable Frequency Drives (VFDs) | High dv/dt PWM switching | Several kHz to tens of MHz |
| Contactor/relay coil switching | Inductive kickback (di/dt) | Broadband transient |
| Welding equipment | High-current arcing | Broadband, includes RF |
| Motor starters (across-the-line) | Inrush current transients | Broadband transient |
| Variable speed motor cables | Common-mode coupling | Matches VFD switching harmonics |
| Radio transmitters, wireless devices | Direct RF radiation | MHz to GHz |
| Lightning / utility switching | Induced surge | Broadband transient |
| Fluorescent/HID lighting ballasts | Switching noise | kHz range |

### Coupling Mechanisms

Understanding how noise couples into a circuit determines which mitigation technique applies.

```mermaid
flowchart TD
    A[EMI Source] --> B{Coupling Mechanism}
    B --> C[Conductive Coupling<br/>shared wiring/ground path]
    B --> D[Capacitive Coupling<br/>electric field, dV/dt]
    B --> E[Inductive Coupling<br/>magnetic field, dI/dt]
    B --> F[Radiative Coupling<br/>far-field EM radiation]
    C --> G[Mitigation: isolation,<br/>filtering, separate grounds]
    D --> H[Mitigation: shielding,<br/>increased spacing]
    E --> I[Mitigation: twisted pair,<br/>reduced loop area]
    F --> J[Mitigation: shielded enclosure,<br/>ferrite suppression]
```

- **Conductive coupling**: Noise shares a common conductor or ground impedance with the victim circuit — mitigated through galvanic isolation and proper single-point grounding
- **Capacitive coupling**: High dV/dt on a noise source couples through parasitic capacitance into a nearby conductor — mitigated with shielding and physical separation
- **Inductive coupling**: High dI/dt in a noise source induces voltage in a nearby loop via mutual inductance — mitigated by minimizing loop area (twisted pair) and physical separation
- **Radiative coupling**: Noise source acts as an antenna, radiating energy picked up at a distance — mitigated with shielded enclosures and ferrite suppression on cable runs

### Mitigation Techniques

#### Physical Separation and Routing

- **Key Points**
  - Maintain separation between power and signal cable trays/wireways; a commonly cited minimum is approximately 12 inches (300 mm) for parallel runs, increasing with cable length and current level [Inference: specific separation distances vary by governing standard, voltage/current level, and cable type — IEC 60204-1 and plant-specific engineering standards provide more precise values for a given installation]
  - Cross power and signal cable at 90-degree angles where crossing is unavoidable, minimizing the length of parallel exposure
  - Route VFD output cable in its own dedicated, grounded metal conduit or wireway, separate from all other conductors including the VFD's input power

#### Twisted-Pair and Differential Signaling

Twisted-pair construction reduces inductively coupled noise through common-mode rejection: induced EMI appears nearly equally on both conductors of the pair, and a differential receiver rejects this common-mode component while passing only the differential signal of interest.

$$V_{\text{signal}} = V_{\text{diff}} = V_{+} - V_{-}$$

Since induced noise $V_n$ appears approximately equally on both conductors ($V_+ + V_n$ and $V_- + V_n$), it cancels in the differential subtraction, leaving the original signal largely intact. This is the underlying principle behind RS-485, differential 4-20mA wiring, and twisted-pair Ethernet.

#### Shielding

As detailed under grounding and shielding practices, cable shields intercept capacitively and (to a lesser extent) inductively coupled noise. For EMI-heavy environments:

- Foil-braid combination shields provide broader frequency coverage than either type alone
- Shield continuity must be maintained through every connector and termination point — a single unshielded "pigtail" segment at a connector can reintroduce susceptibility

#### Ferrite Suppression

Ferrite cores/beads clamped around a cable introduce high impedance at high frequencies while presenting negligible impedance at the signal's fundamental frequency, attenuating common-mode high-frequency noise without affecting the intended low-frequency signal.

**Example application**: A ferrite clamp installed on a VFD control cable near the drive terminal block to suppress high-frequency common-mode noise coupled from the power stage onto the control wiring.

#### Isolation

- **Galvanic isolation** (isolation transformers, optically isolated I/O modules, isolated signal conditioners) breaks the conductive path between circuits, eliminating conducted noise and ground loop current entirely between the isolated sections
- Isolated analog input/output modules are standard practice when a field signal's reference is not confidently known to share the same ground potential as the PLC

#### Line Filtering and Surge Suppression

- **EMI/RFI line filters**: Installed on VFD input power and other switching-supply inputs to attenuate conducted noise from reaching the facility power distribution system (and vice versa)
- **Surge protective devices (SPDs)**: Clamp transient overvoltage from lightning or switching surges, per IEC 61643 or UL 1449
- **Snubber circuits (RC networks) or diode suppressors**: Applied across relay and contactor coils to suppress inductive kickback voltage spikes generated when the coil is de-energized

**Example snubber application (relay coil suppression):**

```plaintext
Relay Coil (DC) ---[Flyback Diode, cathode to +V]--- Coil
Relay Coil (AC) ---[RC Snubber: ~0.01-0.1 uF + 100-470 ohm in series]--- across coil
```

[Inference] Exact snubber component values depend on the specific coil's inductance, voltage rating, and switching frequency; manufacturer application notes or empirical testing typically guide final component selection rather than a single universal value.

#### VFD-Specific Mitigation

- Output reactors or dV/dt filters reduce the rate of voltage rise on VFD output, lowering both radiated and conducted emissions and reducing motor insulation stress
- Common-mode chokes on VFD output further reduce common-mode current that would otherwise return via the ground path and couple into other circuits

### PLC-Side Hardening

- **Isolated I/O modules**: Many industrial PLC I/O cards include optical isolation between the field-side circuit and the backplane/processor
- **Input filtering (debounce time)**: Digital input modules often allow configuration of an input filter/debounce time constant, which rejects short-duration noise transients from being interpreted as a valid signal transition, at the cost of added response latency
- **Watchdog timers**: While not an EMI mitigation technique directly, a properly configured watchdog timer limits the consequence of a noise-induced processor upset by forcing outputs to a safe state if the scan cycle is disrupted

### EMI Testing and Standards

| Standard | Scope |
| --- | --- |
| IEC 61000-4 series | Electromagnetic compatibility (EMC) immunity testing methods |
| IEC 61800-3 | EMC requirements specific to adjustable speed electrical power drive systems |
| CISPR 11 / EN 55011 | Radiated and conducted emission limits for industrial, scientific, medical (ISM) equipment |
| NFPA 79 | Electrical standards for industrial machinery, including EMC-relevant wiring practices |

Compliance thresholds and applicable test standards vary by product category, installation type, and jurisdiction, so the specific standard governing a given installation should be confirmed against the equipment's certification and the project's regulatory requirements.

### Diagnostic Approach to EMI Problems

```mermaid
flowchart TD
    A[Symptom: erratic I/O,<br/>comm errors, nuisance faults] --> B{Correlates with<br/>VFD/motor operation?}
    B -->|Yes| C[Investigate VFD cable routing,<br/>shielding, common-mode noise]
    B -->|No| D{Correlates with<br/>contactor/relay switching?}
    D -->|Yes| E[Check for missing snubbers/<br/>flyback diodes on coils]
    D -->|No| F{Intermittent, no clear<br/>correlation?}
    F -->|Yes| G[Check grounding integrity,<br/>ground loops, shield termination]
    F -->|No| H[Consider radiated EMI:<br/>nearby RF sources, poor enclosure bonding]
```

### Common Pitfalls

- **Treating EMI mitigation as an afterthought** rather than a design consideration during initial panel layout
- **Adding shielding without addressing grounding**, which can worsen noise issues if it creates a new ground loop path
- **Omitting snubbers/flyback diodes on relay and contactor coils**, generating voltage transients that couple into nearby circuits
- **Assuming digital signals are immune to noise**: excessive noise can still cause chattering or false state transitions if input filtering is inadequate
- **Under-filtering VFD input power**, allowing conducted emissions to propagate throughout the facility's power distribution

### Next Steps

- Grounding, Bonding, and Shielding Practices
- VFD Installation and Motor Cable Selection
- Control Panel Layout and Wiring Standards
- Industrial Communication Networks and Fieldbus Noise Immunity
- IEC 61000-4 Electromagnetic Compatibility Testing
- PLC Input/Output Module Selection and Isolation