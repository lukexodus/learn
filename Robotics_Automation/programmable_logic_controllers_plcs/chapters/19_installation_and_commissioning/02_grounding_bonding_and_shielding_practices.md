## Grounding, Bonding, and Shielding Practices


### Overview

Grounding, bonding, and shielding are three related but distinct electrical practices that protect personnel, protect equipment, and preserve signal integrity in PLC-based control systems. Confusing these concepts is a common source of both safety violations and hard-to-diagnose noise problems in analog and communication circuits. Grounding provides a reference point and fault current path; bonding ensures conductive parts are electrically continuous at the same potential; shielding excludes electromagnetic interference (EMI) from sensitive conductors.

### Definitions and Distinctions

- **Grounding**: Intentional connection of an electrical system or equipment to earth (or a designated ground reference), providing a low-impedance path for fault current and stabilizing voltage reference
- **Bonding**: Connecting two or more conductive parts together to ensure they are at the same electrical potential, minimizing shock hazard between metal surfaces
- **Shielding**: A conductive layer (foil or braid) surrounding a signal conductor that intercepts and diverts induced electromagnetic noise away from the signal conductors inside

**Key Points**

- Grounding is primarily a safety function tied to code compliance (NFPA 70, IEC 60364)
- Bonding prevents dangerous potential differences between metal enclosures, conduit, and structural steel
- Shielding is primarily a signal-integrity function, especially critical for 4-20mA analog loops, RTD/thermocouple wiring, and high-speed communication buses

### Grounding System Architecture

#### System (Service) Grounding vs. Equipment Grounding

- **System grounding**: Connects one conductor of the power system (e.g., the neutral) to earth at the service entrance, establishing a system-wide voltage reference
- **Equipment grounding**: Connects non-current-carrying metal parts (enclosures, conduit, motor frames) to the equipment grounding conductor (EGC), providing a fault-current return path to trip overcurrent protection

$$Z_{\text{ground path}} \text{ must be low enough that } I_{\text{fault}} = \frac{V_{\text{system}}}{Z_{\text{ground path}}} \text{ exceeds the breaker/fuse trip threshold}$$

A high-impedance ground path can allow a fault to persist without tripping protection, leaving an enclosure energized — this is the core safety rationale behind equipment grounding conductor sizing tables in NFPA 70 Article 250.

#### Star (Single-Point) Grounding for Control Systems

For PLC and instrumentation systems, a single-point (star) grounding topology is the standard practice to prevent ground loops:

```mermaid
flowchart TD
    G[Single Ground<br/>Reference Point] --> A[PLC Chassis Ground]
    G --> B[Panel Enclosure Ground]
    G --> C[Instrument Ground Bus]
    G --> D[Shield Drain Termination Point]
    G --> E[Building/Facility Ground]
    style G fill:#2e7d32,color:#fff
```

A ground loop occurs when two points that should be at the same potential are connected through more than one path, allowing circulating current driven by small potential differences between physically separated grounds. This circulating current induces noise directly into low-level analog signals (4-20mA, thermocouple millivolt signals) or digital communication lines.

### Bonding Practices

- All conductive enclosure parts (doors, side panels, subpanels) must be bonded to the main enclosure ground, typically using braided ground straps at hinges rather than relying on paint-to-metal contact, which is unreliable and no substitute for a bonding jumper
- Conduit and cable tray systems require bonding jumpers across any non-continuous joints (expansion fittings, flexible conduit sections) to maintain electrical continuity along the entire raceway
- Bonding jumper sizing follows the same NFPA 70 Table 250.122 (or equivalent IEC 60364 tables) used for equipment grounding conductors, scaled to the upstream overcurrent device rating

**Example bonding calculation reference:**

| Overcurrent Device Rating | Minimum Copper EGC/Bonding Jumper Size (AWG) |
| --- | --- |
| 20 A | 12 AWG |
| 60 A | 10 AWG |
| 100 A | 8 AWG |
| 200 A | 6 AWG |

[Unverified] specific table values without confirming against the current edition of NFPA 70 or the applicable local code, as these tables are periodically revised between code cycles.

### Shielding Practices

#### Cable Shield Types

- **Foil shield**: Aluminum/mylar foil wrap, lighter weight, effective against high-frequency EMI, typically paired with a drain wire
- **Braided shield**: Woven copper braid, lower DC resistance, better mechanical durability, often preferred for continuously flexed cable
- **Combination (foil + braid)**: Used in high-noise environments such as VFD output cabling

#### Shield Grounding Practices

- **Key Points**
  - For low-frequency analog signals (4-20mA, thermocouples, RTDs), the shield is typically grounded at **one end only** — usually the PLC/control system end — to prevent a return path for ground-loop current through the shield itself
  - For high-frequency signals and most industrial communication cables (Ethernet, some fieldbus implementations), grounding the shield at **both ends** is often specified by the cable/protocol standard, since at high frequencies the shield needs a low-impedance path at both ends to function as an effective EMI barrier
  - The correct termination method depends on the specific signal type, frequency, and applicable cable/protocol specification — this is not a single universal rule across all cable types
  - The ungrounded end of a single-ended shield should be individually insulated and isolated, not left floating in bare contact with the enclosure, to prevent unintended grounding at that end

**Shield termination comparison diagram:**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" font-family="sans-serif">
<text x="350" y="22" font-size="15" text-anchor="middle" font-weight="bold">Shield Grounding: One-End vs. Two-End (svg_diagram)</text>

<text x="175" y="50" font-size="12" text-anchor="middle" font-weight="bold">Low-Frequency Analog Signal</text>

<rect x="60" y="70" width="230" height="30" fill="`#e3f2fd`" stroke="`#1565c0`" />

<text x="175" y="90" font-size="10" text-anchor="middle">Field Transmitter</text>

<line x1="290" y1="85" x2="380" y2="85" stroke="#555" stroke-width="1.5" stroke-dasharray="4,2" />

<rect x="60" y="130" width="230" height="30" fill="`#e3f2fd`" stroke="`#1565c0`" />

<text x="175" y="150" font-size="10" text-anchor="middle">PLC Analog Input</text>

<line x1="90" y1="100" x2="90" y2="130" stroke="#333" stroke-width="2" />

<line x1="260" y1="100" x2="260" y2="130" stroke="#333" stroke-width="2" />

<line x1="260" y1="145" x2="330" y2="145" stroke="`#2e7d32`" stroke-width="3" />

<circle cx="330" cy="145" r="5" fill="`#2e7d32`" />

<text x="330" y="170" font-size="9" text-anchor="middle">Grounded (PLC end)</text>

<line x1="90" y1="85" x2="30" y2="85" stroke="`#c62828`" stroke-width="3" />

<text x="20" y="70" font-size="9" text-anchor="middle">Isolated /<br />not grounded</text>

<text x="525" y="50" font-size="12" text-anchor="middle" font-weight="bold">High-Frequency Comm Cable</text>

<rect x="410" y="70" width="230" height="30" fill="`#fff3e0`" stroke="`#e65100`" />

<text x="525" y="90" font-size="10" text-anchor="middle">Switch / Device A</text>

<rect x="410" y="130" width="230" height="30" fill="`#fff3e0`" stroke="`#e65100`" />

<text x="525" y="150" font-size="10" text-anchor="middle">Switch / Device B</text>

<line x1="440" y1="100" x2="440" y2="130" stroke="#333" stroke-width="2" />

<line x1="610" y1="100" x2="610" y2="130" stroke="#333" stroke-width="2" />

<line x1="440" y1="115" x2="410" y2="115" stroke="`#2e7d32`" stroke-width="3" />

<circle cx="410" cy="115" r="5" fill="`#2e7d32`" />

<line x1="610" y1="115" x2="640" y2="115" stroke="`#2e7d32`" stroke-width="3" />

<circle cx="640" cy="115" r="5" fill="`#2e7d32`" />

<text x="525" y="200" font-size="9" text-anchor="middle">Grounded at both ends (per cable/protocol spec)</text>

</svg>

#### Cable Routing to Minimize Induced Noise

- Maintain physical separation between shielded signal cable and AC power/VFD output cable; parallel runs should be separated, and any unavoidable crossing should occur at a 90-degree angle to minimize inductive coupling
- Route signal cable in dedicated, grounded metal wireway or conduit separate from power wireway
- Twisted-pair construction (in addition to shielding) further reduces noise pickup via common-mode rejection, since induced noise appears nearly equally on both conductors of the twisted pair and cancels at the differential receiver

### Instrument and Sensor Grounding

- 4-20mA loop-powered transmitters typically float relative to the enclosure unless explicitly designed otherwise; the loop's reference is established at the receiving analog input card, not at the field device
- Thermocouple grounding requires attention to whether the thermocouple junction is grounded or ungrounded type — a grounded-junction thermocouple in a grounded process vessel can itself create an unintended ground loop path, which is why ungrounded (isolated) junction thermocouples are often specified for this application [Inference: the appropriate junction type depends on the specific installation and measurement requirements]

### Special Case: Variable Frequency Drives (VFDs)

VFDs are one of the most significant EMI sources in a control panel due to high dv/dt PWM switching on the output to the motor.

- **Key Points**
  - Motor cable between VFD and motor should be shielded, with the shield grounded at both the VFD end and motor end
  - VFD output cable must be routed separately from all other wiring, including the VFD's own input power cable when possible
  - A dedicated VFD ground conductor (in addition to the motor cable shield) run alongside the motor conductors, rather than relying solely on conduit for the ground path, is a widely recommended practice from VFD manufacturers to reduce common-mode noise coupling into other circuits

### Testing and Verification

- **Ground resistance testing**: Performed using a ground resistance tester (fall-of-potential or clamp-on method) to verify the grounding electrode system meets the target resistance value specified by the applicable code or engineering specification
- **Continuity testing**: Verifying bonding jumper continuity with a low-resistance ohmmeter (micro-ohmmeter) after installation and periodically during preventive maintenance
- **Insulation resistance testing (megger testing)**: Confirms shield-to-conductor and conductor-to-ground insulation integrity, particularly important after installation and before energizing

### Common Pitfalls

- **Multi-point shield grounding** on low-frequency analog cable, creating an unintended ground loop through the shield itself
- **Relying on painted enclosure surfaces** for bonding continuity rather than using a proper bonding jumper with a bare or star-washer connection point
- **Mixing signal and power wiring in the same conduit or wireway**, defeating the purpose of shielding
- **Leaving the non-grounded end of a shield unterminated and exposed**, risking accidental contact with a grounded surface
- **Undersized bonding jumpers** that don't meet code-mandated ampacity for the associated overcurrent device

### Next Steps

- NFPA 70 Article 250 — Grounding and Bonding Requirements
- Analog Signal Wiring and 4-20mA Loop Design
- VFD Installation and Common-Mode Noise Mitigation
- Control Panel Layout and Wiring Standards
- Ground Resistance and Insulation Resistance Testing Procedures
- Twisted-Pair and Fieldbus Cable Specifications