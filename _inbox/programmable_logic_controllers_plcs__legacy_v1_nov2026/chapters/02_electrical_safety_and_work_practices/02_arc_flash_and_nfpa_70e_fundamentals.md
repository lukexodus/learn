## Arc Flash and NFPA 70E Fundamentals


### Overview and Scope

An **arc flash** is a rapid release of energy caused by an electrical arc between energized conductors, or between a conductor and ground. NFPA 70E, *Standard for Electrical Safety in the Workplace*, is the consensus standard that tells employers and workers how to identify, assess and control the shock and arc flash hazards of electrical work.

For PLC professionals this matters because PLC work takes place inside control panels, motor control centers (MCCs), variable frequency drive (VFD) enclosures and distribution equipment. Panel builders, controls engineers, maintenance technicians and integrators routinely open enclosures that contain 480 V, 240 V, 120 V and 24 V circuits side by side.

This reference covers:

- The physics and consequences of arc flash
- The regulatory framework around NFPA 70E
- The structure of the standard
- Risk assessment methods
- Boundaries and labeling
- PPE selection
- Engineering mitigation
- Practical PLC panel scenarios

> **Version note:** Article, section and table numbers cited here follow the 2024 edition numbering and may differ in the current edition. Always confirm against a licensed copy of the edition adopted by your employer or jurisdiction.

---

### The Anatomy of an Arc Flash Event

An arc flash occurs when insulation or isolation between energized parts breaks down and current flows through ionized air (plasma). The arc fault current is usually lower than the bolted fault current but is still very large, and the arc can persist until an upstream protective device clears it.

**Common initiating causes:**

- Dropped tools or loose hardware bridging conductors
- Accidental contact by test probes
- Insulation failure, contamination, moisture or corrosion
- Loose or deteriorated connections and worn components
- Rodents and other animals, or dust and debris accumulation
- Improperly installed or maintained equipment, and equipment failure at the moment of operation (for example, a breaker closing into a fault)

**Hazards released by an arc event:**

| Hazard | Description | Typical Consequence |
| --- | --- | --- |
| Thermal radiation / incident energy | Intense radiant and convective heat | Second- and third-degree burns, ignited clothing |
| Arc blast pressure wave | Rapid expansion of heated air and vaporized metal | Blunt trauma, ruptured eardrums, thrown workers |
| Molten metal and shrapnel | Expelled conductor and enclosure material | Penetrating injuries, burns |
| Intense light (UV/IR) | Very bright flash | Eye damage |
| Sound pressure | Commonly cited levels can reach or exceed 140 dB | Hearing loss |
| Toxic vapors | Vaporized copper, aluminum and insulation | Inhalation injury |

Commonly cited approximate figures include arc terminal temperatures of roughly 35,000 °F (about 19,400 °C) and copper expanding to tens of thousands of times its solid volume on vaporization. Treat these as order-of-magnitude illustrations, not design values.

**Key energy threshold:** NFPA 70E uses an incident energy of $1.2\ \text{cal/cm}^2$ ($5.0\ \text{J/cm}^2$) as the onset of a second-degree burn on unprotected skin. This threshold defines the arc flash boundary.

Unit conversion:

$$1\ \text{cal/cm}^2 = 4.184\ \text{J/cm}^2$$

#### Shock Hazard Context

NFPA 70E addresses shock and arc flash together because both are part of the same energized-work decision. Approximate AC (60 Hz) body-current effects are:

| Approximate Current | Typical Effect |
| --- | --- |
| ~1 mA | Threshold of perception |
| ~10–20 mA | "Let-go" threshold; muscles may not release the conductor |
| ~20–50 mA | Breathing difficulty, severe muscle contraction |
| ~50–100+ mA | Possible ventricular fibrillation, depending on duration and path |

These values vary with the person, current path, frequency and contact duration, so they are guidance, not guarantees.

---

### Regulatory and Standards Landscape

| Document | Role |
| --- | --- |
| **OSHA 29 CFR 1910 Subpart S** (e.g., 1910.303, .333, .335), **1910.147**, **1910.132** | Legally enforceable requirements for general industry: electrical work practices, lockout/tagout (LOTO) of machinery, PPE |
| **NFPA 70E** | Consensus standard for electrical safety in the workplace; widely used as a means of demonstrating compliance with OSHA's requirements. It is not itself law unless adopted by a jurisdiction |
| **NFPA 70 (NEC)** | Installation requirements, including field-applied arc flash warning labels (110.16) and arc energy reduction requirements for large breakers (e.g., 240.87) |
| **NFPA 70B** | Electrical equipment maintenance; properly maintained protective devices clear faults as designed |
| **IEEE 1584** | Guide for performing arc flash hazard calculations (incident energy and arc flash boundary) |
| **NFPA 79** | Electrical standard for industrial machinery, including control panels and PLC-based machine control |
| **ASTM standards** | Test methods and specifications for arc-rated PPE (e.g., F1959, F1506) and rubber insulating gloves (D120, F496) |

OSHA does not enforce NFPA 70E directly but has historically referenced it as evidence of recognized industry practice, and employers' obligations to protect workers from recognized hazards apply regardless of the consensus standard.

---

### Structure of NFPA 70E

| Part | Content |
| --- | --- |
| **Article 90** | Introduction, purpose and scope |
| **Chapter 1: Safety-Related Work Practices** | Article 100 (Definitions), 105 (Application), 110 (General requirements, including the electrical safety program, training and job briefings), 120 (Establishing an electrically safe work condition), 130 (Work involving electrical hazards) |
| **Chapter 2: Safety-Related Maintenance Requirements** | Maintenance of equipment to preserve safety (e.g., Articles 205, 210, 225) |
| **Chapter 3: Safety Requirements for Special Equipment** | Batteries and battery rooms, lasers, power electronics, research and development equipment, solar photovoltaic systems and others |
| **Annexes** | Informative material, including the hierarchy of risk controls, risk assessment examples and the Lee/IEEE 1584 calculation references |

The standard follows a three-year revision cycle.

---

### Current Edition Status and 2027 Changes

The 2027 edition of NFPA 70E is reported to have become effective on May 6, 2026, superseding the 2024 edition. Training providers describe the 2027 edition as the version currently in effect. [ohsonline](https://ohsonline.com/articles/2026/10/print/building-greater-confidence-in-arc-rated-ppe.aspx)[360training](https://www.360training.com/course/nfpa-70e-2027-standard-electrical-safety-workplace)

Reported changes affecting arc flash and energized work programs include:

- The 2027 edition is the 14th edition and introduces changes touching energized electrical work, testing, PPE, battery systems and photovoltaic installations. [graceport](https://www.graceport.com/blog/nfpa-70e-2027-what-changed-and-what-it-means-for-your-electrical-safety-program)
- A new requirement for an additional person for certain energized work, stricter verification that arc-rated PPE complies with requirements, and new coverage of electrical double layer capacitors. [Unverified] The exact conditions that trigger the additional-person requirement should be confirmed in the licensed text. [360training](https://www.360training.com/course/nfpa-70e-2027-standard-electrical-safety-workplace)
- Strengthened conformity-assessment expectations for arc-rated protective clothing. [ohsonline](https://ohsonline.com/articles/2026/10/print/building-greater-confidence-in-arc-rated-ppe.aspx)
- Absence-of-current testing for current-driven circuits. The 2024 edition's electrically safe work condition process has eight steps, with step seven being the test for absence of voltage, and the 2027 edition adds a new exception to that step. [brainfiller](https://brainfiller.com/classes/2027-nfpa-70e-major-changes/)[brainfiller](https://brainfiller.com/?p=48801)
- Updates to energized work practices, electrically safe work conditions, documentation and battery energy storage systems. [ohsonline](https://ohsonline.com/webcasts/2026/10/nfpa-70e-2027-what-changed-what-it-means-for-electrical-safety-program.aspx)

**Practical implication:** Training materials, work procedures, permits and PPE specifications written to a prior edition should be reviewed against the edition in force at your site.

---

### Core Definitions

| Term | Meaning |
| --- | --- |
| **Qualified person** | A person who has demonstrated skills and knowledge related to the construction and operation of electrical equipment and has received safety training to identify and avoid the hazards involved |
| **Unqualified person** | A person not meeting the qualified-person criteria for the task |
| **Electrically safe work condition** | A state in which the conductor or circuit part has been disconnected, secured against re-energization with lockout/tagout, tested to verify absence of voltage, and grounded if necessary |
| **Arc flash hazard** | A source of possible injury or damage to health associated with the release of energy caused by an electric arc |
| **Incident energy** | Energy received at a given working distance during an electrical arc event (typically cal/cm² or J/cm²) |
| **Working distance** | Distance from a prospective arc source to the worker's face and chest |
| **Arc flash boundary** | Distance from the arc source at which incident energy equals $1.2\ \text{cal/cm}^2$ |
| **Limited approach boundary** | Shock boundary within which only qualified persons, or unqualified persons escorted by them, may enter |
| **Restricted approach boundary** | Shock boundary within which there is an increased likelihood of electrical shock; requires a plan, PPE and justification |
| **Arc rating** | Value (ATPV or EBT, in cal/cm²) of a material's performance when exposed to an arc, per ASTM F1959 |
| **Arcing current** | The current flowing through the arc, generally lower than the bolted fault current |
| **Bolted fault current** | Theoretical short-circuit current with zero impedance at the fault point |
| **Arcing duration / clearing time** | Time for the upstream protective device to interrupt the arc |

---

### The Electrical Safety Program (Article 110)

NFPA 70E requires the employer to implement and document an **electrical safety program (ESP)** that is appropriate to the voltage, energy level and circuit conditions. Typical components are:

1. **Policy and responsibilities:** Clear management and worker roles
2. **Hazard identification and risk assessment procedures:** Shock and arc flash
3. **Hierarchy of risk controls:** Elimination first, PPE last
4. **Lockout/tagout procedures and electrically safe work condition process**
5. **Energized work permit procedures** where required
6. **Job briefings and planning**
7. **Training and qualification records**
8. **Equipment labeling** and documentation of system information
9. **Maintenance programs** so protective devices operate as assumed
10. **Audits:**
    - ESP audit at intervals not exceeding three years
    - Field work audits at least annually
    - LOTO procedure audits at least annually
    - Arc flash risk assessment review at intervals not exceeding five years, or sooner when modifications occur

> Audit intervals reflect the 2024-edition requirements as commonly summarized; verify current values before relying on them.

---

### Hierarchy of Risk Controls

Risk controls are applied from most to least effective:

| Priority | Control | PLC / Panel Example |
| --- | --- | --- |
| 1 | **Elimination** | De-energize and lock out before working; remove the hazard from the task |
| 2 | **Substitution** | Replace a high-energy design with lower-energy equipment; use lower-voltage control circuits |
| 3 | **Engineering controls** | Arc-resistant gear, current-limiting fuses, remote racking, IR inspection windows, finger-safe terminal blocks, separate low-voltage compartments |
| 4 | **Awareness** | Warning labels, signage, arc flash labels |
| 5 | **Administrative controls** | Procedures, permits, job briefings, training, access restriction |
| 6 | **PPE** | Arc-rated clothing, face shields, insulating gloves; the last line of defense |

PPE does not stop an arc event. It only reduces the injury severity a worker would sustain.

---

### Electrically Safe Work Condition (Article 120)

The default for electrical work is to **de-energize**. An electrically safe work condition is established by following a documented process. A common eight-step sequence (2024-edition pattern) is:

1. Determine all possible sources of electrical supply (including multiple feeds, backfeeds, control power, UPS and external interlock sources).
2. Properly interrupt the load current.
3. Open the disconnecting device(s) for each source.
4. Visually verify, where possible, that all blades of the disconnecting devices are fully open or that drawout devices are fully withdrawn.
5. Release stored electrical energy (e.g., capacitors, springs, hydraulic or pneumatic stored energy).
6. Apply lockout/tagout devices per the documented program.
7. Use an adequately rated test instrument to test each phase conductor or circuit part to verify absence of voltage (the "test-before-touch" step), after first verifying the instrument operates correctly on a known source and again afterward.
8. Where induced voltage or stored energy may exist, ground the phase conductors before touching them.

#### PLC-Specific Traps

- **Foreign (external) voltage circuits:** A PLC panel may contain 120 VAC or 24 VDC circuits powered from a source other than the panel's main disconnect (for example, interlocks tied to a neighboring machine). Opening the main disconnect leaves these energized. Industrial machine standards typically require distinctive wire color or marking for such circuits (commonly orange, with yellow used in older conventions) [version-dependent].
- **Stored energy in VFDs and power supplies:** DC bus capacitors can remain charged after power removal; follow the manufacturer's wait time and verify bus voltage.
- **Backfeed through control transformers:** A secondary supplied by a control power transformer or UPS can back-feed the primary.
- **Battery-backed and UPS-supplied circuits:** These remain energized after the primary disconnect is opened.

---

### Energized Work: Justification and Permits (130.2)

Working on or near exposed energized parts is permitted only when **de-energizing introduces additional or increased hazards or is infeasible** because of equipment design or operational limitations. Examples include:

- Troubleshooting a circuit that can only be diagnosed while live
- Work on a process whose shutdown creates greater hazards (e.g., life-support or hazardous ventilation)
- Circuits below $50\ \text{V}$ may be treated differently for shock, but energy sources such as batteries can still create burn and arc hazards

Economic inconvenience or production schedule alone is not an acceptable justification.

**Energized electrical work permit contents** (typical elements):

- Description of the circuit, equipment and location
- Justification for working energized
- Description of safe work practices to be used
- Results of the shock risk assessment (including approach boundaries)
- Results of the arc flash risk assessment (including arc flash boundary, incident energy or PPE category, and necessary PPE)
- Means to restrict unqualified persons from the area
- Evidence of completion of a job briefing
- Approval signatures from responsible management

NFPA 70E exempts certain activities from a written permit, such as testing, troubleshooting and voltage measuring by qualified persons using appropriate procedures and PPE [version-dependent; verify the exact exemption conditions in the current edition].

---

### Shock Hazard Risk Assessment and Approach Boundaries

For AC systems, the limited and restricted approach boundaries scale with nominal system voltage. Representative values from the 2018–2024 era AC table (Table 130.4(E)(a)):

| Nominal System Voltage (phase to phase) | Limited Approach: Exposed Movable Conductor | Limited Approach: Exposed Fixed Circuit Part | Restricted Approach |
| --- | --- | --- | --- |
| Less than 50 V | Not specified | Not specified | Not specified |
| 50 V–150 V | 3.0 m (10 ft 0 in) | 1.0 m (3 ft 6 in) | Avoid contact |
| 151 V–750 V | 3.0 m (10 ft 0 in) | 1.0 m (3 ft 6 in) | 0.3 m (1 ft 0 in) |
| 751 V–15 kV | 3.0 m (10 ft 0 in) | 1.5 m (5 ft 0 in) | 0.7 m (2 ft 2 in) |

> Confirm exact values and the DC counterpart table (130.4(E)(b)) against the current edition. The arc flash boundary is determined separately and may lie inside or outside the shock boundaries.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" aria-label="Approach boundaries and arc flash boundary (svg_diagram)">
<title>Approach Boundaries and Arc Flash Boundary (svg_diagram)</title>
<rect width="640" height="400" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Approach Boundaries and Arc Flash Boundary (svg_diagram)</text>
<ellipse cx="320" cy="215" rx="290" ry="160" fill="#fff4e5" stroke="#d9822b" stroke-width="2" stroke-dasharray="8 5" />
<text x="320" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#8a4b08">Arc Flash Boundary (1.2 cal/cm2 distance)</text>
<ellipse cx="320" cy="215" rx="215" ry="115" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="320" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a4a80">Limited Approach Boundary (shock)</text>
<ellipse cx="320" cy="215" rx="125" ry="68" fill="#fde8e8" stroke="#c53030" stroke-width="2" />
<text x="320" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#8b1d1d">Restricted Approach Boundary (shock)</text>
<rect x="270" y="195" width="100" height="40" rx="4" fill="#4a5568" stroke="#1a202c" stroke-width="2" />
<text x="320" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Energized Equipment</text>
<text x="320" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Not to scale. Boundary sizes come from the standard's tables and the arc flash risk assessment.</text>
</svg>

---

### Arc Flash Risk Assessment (130.5)

An **arc flash risk assessment** is required before work within the arc flash boundary on energized equipment. It must:

1. Identify arc flash hazards
2. Estimate the **likelihood of occurrence** and the **potential severity of injury or damage**
3. Determine the **arc flash boundary**
4. Determine **PPE** and other protective measures

Factors influencing likelihood include the task being performed, equipment condition (properly installed, maintained, doors closed, no evidence of impending failure), and whether the task involves interaction with exposed conductors or operating a device.

Two methods are used to select arc flash PPE. They should not be mixed for selecting PPE on the same piece of equipment [version-dependent].

```mermaid
flowchart TD
    A["Define task and equipment"] --> B{"Can equipment be de-energized without added hazard?"}
    B -->|"Yes"| C["Establish electrically safe work condition (Article 120)"]
    C --> D["Perform work and restore"]
    B -->|"No"| E["Document justification for energized work"]
    E --> F["Shock risk assessment: approach boundaries and PPE"]
    E --> G["Arc flash risk assessment"]
    G --> H{"Method"}
    H -->|"Incident energy analysis"| I["Calculate incident energy (IEEE 1584) and boundary"]
    H -->|"PPE category method"| J["Use task tables: categories 1-4"]
    I --> K["Select arc-rated PPE"]
    J --> K
    F --> K
    K --> L["Complete energized work permit if required"]
    L --> M["Job briefing"]
    M --> N["Perform work with safeguards"]
    N --> O["Close out and review lessons learned"]
```

#### Incident Energy Analysis Method

The incident energy analysis method calculates incident energy and arc flash boundary for the specific equipment, typically using **IEEE 1584-2018**. Inputs include:

- Nominal system voltage and system grounding type
- Bolted fault current at the equipment
- Electrode configuration (e.g., vertical, horizontal, in enclosure, open air; typically denoted VCB, VCBB, HCB, VOA, HOA)
- Conductor gap
- Enclosure dimensions
- Working distance
- Protective device characteristics and **arcing duration**

IEEE 1584-2018 applies approximately to three-phase systems from 208 V up to 15 kV and within defined fault current and geometry ranges [verify applicability ranges in the guide]. Results are usually produced by software tied to a short-circuit and protective device coordination study.

##### Simplified Illustrative Model (Lee Method)

The theoretical Lee method estimates the maximum open-air incident energy and is included here to show **how variables scale**, not for compliance calculations:

$$E = 2.142\times10^{6}\,V\,I_{bf}\,\frac{t}{D^{2}}$$

where $E$ is incident energy in $\text{J/cm}^2$, $V$ is system voltage in kV, $I_{bf}$ is bolted fault current in kA, $t$ is arc duration in seconds and $D$ is distance in mm.

Key takeaways:

- Energy is proportional to **time** $t$ (hence fast clearing helps dramatically)
- Energy falls with the **square of distance** in this model
- Enclosed equipment can concentrate energy in a direction, so IEEE 1584 results can exceed open-air estimates

The arc flash boundary where $E = 5\ \text{J/cm}^2$ follows from rearranging:

$$D_{AFB} = \sqrt{\frac{2.142\times10^{6}\,V\,I_{bf}\,t}{5}}$$

**Example**

Parameters: $V = 0.48\ \text{kV}$, $I_{bf} = 20\ \text{kA}$, $t = 0.5\ \text{s}$, $D = 455\ \text{mm}$ (18 in).

$$E = \frac{2.142\times10^{6}\times0.48\times20\times0.5}{455^{2}} \approx 49.7\ \text{J/cm}^2 \approx 11.9\ \text{cal/cm}^2$$

Boundary at $5\ \text{J/cm}^2$:

$$D_{AFB} = \sqrt{\frac{2.142\times10^{6}\times0.48\times20\times0.5}{5}} \approx 1434\ \text{mm} \approx 56\ \text{in}$$

If the upstream device clears in $t = 0.05\ \text{s}$ instead:

$$E \approx 4.97\ \text{J/cm}^2 \approx 1.2\ \text{cal/cm}^2$$

**Output**

| Case | Clearing Time | Illustrative Incident Energy |
| --- | --- | --- |
| Slow clearing | 0.5 s | ≈ 11.9 cal/cm² |
| Fast clearing | 0.05 s | ≈ 1.2 cal/cm² |

[Inference] In real equipment, faster clearing through current-limiting protection may also reduce arcing current, so actual IEEE 1584 results will differ from this linear time scaling. Use a formal study for decisions.

#### PPE Category Method

The PPE category method uses task-based tables (e.g., Tables 130.7(C)(15)(a) for AC and (b) for DC) that assign a **PPE category** (1 to 4) based on equipment type, task and maximum parameters (available short-circuit current, fault clearing time and working distance). If the equipment's actual parameters exceed the table's assumptions, the table cannot be used and an incident energy analysis is needed.

| PPE Category | Minimum Arc Rating of PPE |
| --- | --- |
| 1 | 4 cal/cm² |
| 2 | 8 cal/cm² |
| 3 | 25 cal/cm² |
| 4 | 40 cal/cm² |

Typical category equipment includes arc-rated long-sleeve shirt and pants (or coveralls), arc-rated face shield with balaclava or hood/suit, arc-rated hard hat liner as required, safety glasses, hearing protection, heavy-duty leather footwear and insulating or leather gloves as the task requires. Higher categories add layers or a multilayer arc flash suit.

A commonly cited informational threshold treats incident energy exceeding $40\ \text{cal/cm}^2$ as a reason to prioritize de-energizing and engineering controls because PPE protection becomes impractical and the risk of severe injury remains high.

---

### Arc Flash Labeling (130.5(H))

Equipment likely to require examination, adjustment, servicing or maintenance while energized (switchboards, panelboards, industrial control panels, MCCs, meter socket enclosures) must be field-marked with a label. Minimum content of an arc flash label commonly includes:

- Nominal system voltage
- Arc flash boundary
- At least one of the following:
  - Available incident energy and the corresponding working distance, **or**
  - Minimum arc rating of clothing, **or**
  - Required level of PPE (PPE category or site-specific level)
- The date of the assessment (or label review) and, in many programs, the equipment identifier

The equipment owner is responsible for documenting, installing and maintaining labels, and labels must be updated when changes to the system alter the hazard. The NEC's 110.16 independently requires an arc flash warning label (general hazard warning) on such equipment [verify the edition adopted locally].

---

### PPE Selection and Use (130.7)

#### Arc-Rated Clothing

- **Arc rating** is expressed as ATPV (arc thermal performance value) or EBT (energy of breakopen threshold), measured per ASTM F1959. Select PPE whose arc rating meets or exceeds the incident energy at the working distance.
- **Layering** increases protection; the arc rating of a layered system is determined by testing the combination, not by adding individual ratings.
- **Non-melting underlayers** only. Fabrics such as nylon, polyester and spandex can melt to skin and must not be worn alone or as underlayers. Untreated natural fibers (e.g., cotton) are generally acceptable as underlayers.
- **Fit and coverage:** Clothing should be properly closed and cover all skin; loose or damaged garments reduce protection. Metal jewelry, chains and watches should be removed.
- **Conformity and care:** Follow manufacturer laundering and inspection guidance. Reflect the edition's expectations on verifying conformity of arc-rated products [version-dependent].

#### Other PPE

| Item | Standard or Notes |
| --- | --- |
| Rubber insulating gloves with leather protectors | ASTM D120 (gloves), ASTM F496 (in-service care), ASTM F696 (protectors); inspect and air-test before use |
| Arc-rated face shield or hood | ASTM F2178 |
| Safety glasses | ANSI/ISEA Z87.1; worn beneath face shield |
| Hard hat | ANSI/ISEA Z89.1, typically Class E for electrical work |
| Hearing protection | Ear canal inserts rated for arc blast exposure |
| Footwear | Heavy-duty leather; EH-rated where appropriate |
| Insulated tools | Rated per ASTM F1505 or equivalent for tools used in contact with live parts |

Rubber insulating glove classes and maximum AC use voltage:

| Class | Maximum AC Use Voltage |
| --- | --- |
| 00 | 500 V |
| 0 | 1,000 V |
| 1 | 7,500 V |
| 2 | 17,000 V |
| 3 | 26,500 V |
| 4 | 36,000 V |

---

### Engineering Controls and Incident Energy Reduction

Reducing incident energy at the source is generally more reliable than relying on PPE. Common measures:

| Measure | How It Helps |
| --- | --- |
| **Current-limiting fuses** (Class J, RK1, L, T) | Limit let-through current and clear in less than one cycle for faults in their current-limiting range |
| **Protective device coordination study** | Identifies slow clearing times and opportunities to adjust settings |
| **Maintenance mode / arc energy reduction switch** | Temporarily lowers instantaneous trip pickup during maintenance (NEC 240.87-style methods) |
| **Zone-selective interlocking (ZSI)** | Allows upstream breaker to trip faster for faults in its zone |
| **Arc flash relays with optical sensors** | Detect light and current and trip within milliseconds |
| **Differential protection** | Rapid detection of internal bus faults |
| **Arc-resistant switchgear** (IEEE C37.20.7) | Directs arc energy away from personnel |
| **Remote racking and remote switching** | Moves the worker outside the arc flash boundary |
| **IR windows and permanent diagnostic ports** | Allow thermography and data collection without opening energized enclosures |
| **Finger-safe components and barriers** | Reduce accidental contact, common in PLC and I/O panels |
| **Separate low-voltage control compartment** | Keeps PLC troubleshooting away from power conductors |
| **High-resistance grounding** | Limits ground-fault current and reduces ground-fault arc likelihood |
| **Equipment maintenance (NFPA 70B)** | Ensures breakers and relays trip within expected times |

Design behavior varies by manufacturer and system, so verify device-specific data.

---

### Test Instruments and Safe Testing

NFPA 70E requires test instruments, meters and leads to be rated for the environment and voltage, and the standard references category ratings under IEC 61010-1:

| Category | Typical Location | Example |
| --- | --- | --- |
| CAT II | Receptacle-level, plug-connected loads | Appliances |
| CAT III | Distribution level: panelboards, MCCs, feeders, fixed installation | PLC panel power distribution |
| CAT IV | Origin of installation: service entrance, utility connection | Service equipment |

**Safe testing practice ("live-dead-live"):**

1. Verify the meter on a known live source (or proving unit).
2. Test the target circuit phase-to-phase and phase-to-ground.
3. Re-verify the meter on the known source.

Other practices include using fused leads, inspecting instruments and leads before use, keeping one hand away from the enclosure where practical, and keeping probe exposed tips minimal. Voltage testing is an energized task with its own risk assessment; it is not exempt from boundaries and PPE requirements merely because it is "just measuring."

---

### Practical Application: PLC Control Panel Scenario

**Example**

A conveyor control panel contains:

- A 480 V, three-phase supply with a 30 A fusible disconnect
- A VFD driving a conveyor motor
- A 480–120 VAC control transformer
- A 24 VDC power supply feeding a PLC, I/O modules and field sensors
- A 120 VAC interlock circuit from an adjacent machine

**Task A: Replace a failed 24 VDC input module.**

- *Assessment:* The task can be done de-energized, so energized work is not justified.
- *Action:* Open the disconnect, lock out and tag out, release stored energy (VFD bus), identify and isolate foreign-voltage interlock circuits, test absence of voltage on all circuits to be touched, then replace the module.
- *Result:* Electrically safe work condition established, no arc flash PPE needed for the work itself (PPE is still used while opening and testing as the program requires).

**Task B: Diagnose intermittent VFD faults requiring measurement at the 480 V input terminals while running.**

- *Justification:* The diagnostic requires the drive to be powered and running.
- *Shock assessment:* The 480 V nominal voltage places the restricted approach boundary at about 0.3 m (1 ft 0 in) by the representative table values; only a qualified person may enter and must use rated insulating gloves, insulated tools and rated test instruments.
- *Arc flash assessment (incident energy method):* The study label reads $4.8\ \text{cal/cm}^2$ at 455 mm with an arc flash boundary of 760 mm. Select arc-rated PPE with a rating of at least $4.8\ \text{cal/cm}^2$ (commonly an 8 cal/cm² rated system for margin) with face shield and balaclava, hearing protection, insulating gloves with leather protectors and safety glasses.
- *Controls:* Restrict access to the area, use a second qualified person or standby as required by the program, hold a job briefing, and confirm the enclosure doors, covers and barriers are in place except where the task requires access. Use a permit if the task falls outside the exemption for testing and troubleshooting [version-dependent].
- *Mitigation opportunity:* If the label shows high energy due to slow upstream clearing, a coordination study and current-limiting fuses could lower the incident energy and reduce PPE burden.

**Output**

| Task | Method | Work Condition | Key Controls |
| --- | --- | --- | --- |
| A: Replace I/O module | Article 120 process | De-energized | LOTO, stored energy release, foreign-voltage isolation, test before touch |
| B: Measure VFD input live | Incident energy label | Energized | Qualified person, ≥ 4.8 cal/cm² arc-rated PPE, insulating gloves, rated meter, job briefing, boundary control |

---

### Training, Qualification and Documentation

- **Qualified persons** require training on the specific equipment and tasks, including hazard recognition, safe work practices, PPE selection and use, and rescue/emergency procedures.
- **Retraining** is required at intervals not exceeding three years, and sooner when practices change or performance gaps are observed.
- **First aid and CPR/AED:** Workers exposed to energized conductors must be trained in methods of release of victims from contact and in CPR and AED use, with refreshers at the intervals required by the standard [verify current requirement].
- **Documentation:** Keep training records, job briefing records, permits, risk assessments, labels, one-line diagrams, short-circuit and coordination study results, and audit findings.
- **Host and contract employers:** Employers must exchange information about hazards and safety rules when contractors work on their sites.
- NFPA 70E is revised on a three-year cycle, and organizations are expected to keep their requirements and practices current. [brainfiller](https://brainfiller.com/es/?p=49025)

---

### Emergency Response Basics

- Remove the worker from the hazard only when it is safe to do so; treat the area as still energized until confirmed otherwise.
- Call emergency services immediately and start CPR/AED if indicated.
- Cool burns with cool (not ice-cold) running water for burns that are not accompanied by other trauma, cover with clean dry dressings, and do not remove clothing stuck to the skin.
- Treat all arc blast victims as potentially having internal and blunt-force injuries, hearing damage and eye injuries.
- Report and investigate the incident, preserve evidence and review the program afterward.

---

### Common Mistakes and Misconceptions

| Misconception | Reality |
| --- | --- |
| "It's only 24 V, so there is no hazard." | Low-voltage DC supplies, batteries and capacitors can still create burns and arcs; shock thresholds apply only to the circuit being touched, and the panel may also contain 480 V or 120 V conductors |
| "PPE makes the work safe." | PPE only reduces injury severity; elimination and engineering controls come first |
| "Opening the main disconnect de-energizes everything." | Foreign voltage, UPS, batteries and stored energy can keep parts live |
| "A label means the data is correct forever." | Labels must be updated after system changes and reviewed periodically |
| "Higher category is always better." | Excess PPE can add heat stress and reduce dexterity and visibility, raising other risks; use the right PPE for the assessed hazard |
| "Arc flash only happens in large switchgear." | Smaller equipment and panels can sustain damaging arcs, especially at 480 V |
| "Mixing the PPE category tables and incident energy values is fine." | The two methods should not be mixed for PPE selection on the same equipment |
| "Meter category ratings do not matter." | An underrated meter can fail catastrophically on a high-energy circuit |

---

**Key Points**

- NFPA 70E is a consensus standard that complements OSHA regulations and defines how to protect workers from shock and arc flash hazards.
- Elimination (de-energize and verify absence of voltage) is the default; energized work requires justification and, where applicable, a permit.
- Arc flash risk is assessed by either incident energy analysis (IEEE 1584) or the PPE category tables; the two should not be mixed on the same equipment.
- Incident energy scales with arcing time and falls rapidly with distance; reducing clearing time is among the most effective mitigations.
- Labels, training, audits and documentation are integral parts of the electrical safety program.
- The 2027 edition is reported to be current and to add or revise requirements on additional-person staffing, PPE conformity verification, absence-of-current testing and battery and capacitor systems; confirm details in the licensed text.

**Conclusion**

Arc flash protection for PLC and control panel work rests on a few disciplined habits: identify every energy source, de-energize and test before touch, assess the shock and arc flash risk when energized work is unavoidable, use the PPE and engineering controls the assessment supports, and keep labels, studies and training current.

**Related Topics**

- Lockout/Tagout procedures and group lockout
- IEEE 1584-2018 calculation workflow and electrode configurations
- Short-circuit, coordination and protective device studies
- Arc-resistant switchgear and arc flash relays
- NFPA 79 requirements for industrial machinery control panels
- UL 508A and short-circuit current rating (SCCR) of industrial control panels
- DC arc flash and battery energy storage hazards
- VFD DC bus capacitor discharge and verification
- Qualified person training and competency documentation
- NFPA 70B electrical equipment maintenance programs
- Thermography and condition monitoring for predictive maintenance