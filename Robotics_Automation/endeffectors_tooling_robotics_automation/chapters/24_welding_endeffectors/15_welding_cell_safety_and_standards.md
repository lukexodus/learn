## Welding Cell Safety and Standards


### Overview

A robotic welding cell combines **hazards that each have their own safety discipline**: robot and positioner motion (mechanical), high welding currents (electrical), arc or laser emission (optical radiation), fume and gases (chemical and atmospheric), spatter and hot surfaces (thermal and fire), and noise. Cell safety is the engineering of the whole system, covering the robot, welding power source, torch or laser head, positioner, fixtures, guarding, safety controls, ventilation, and operating procedures, so that none of these hazards can injure a person during production, teaching, maintenance, or fault recovery.

Standards give this work a common structure. They define how to assess risk, how to place and select safeguards, how reliable the safety-related controls must be, and how to verify and document the result. The welding end-effector appears in this picture as both a hazard source (arc, laser beam, hot torch, spatter) and a component that must integrate with the safety system (collision protection, process-power disable, shutters, interlocks).

**Key Points**

- Safety design starts with a **documented risk assessment** (ISO 12100 method) and ends with **verification and validation** of every safety function.
- Hazards are mitigated in a fixed priority order: inherently safe design, then safeguarding and complementary measures, then information for use (signs, manuals, training). PPE and procedures do not replace guarding.
- Welding adds hazards that generic robot-cell rules do not cover: UV and visible arc radiation, laser beams, fume, shielding-gas asphyxiation, stray welding currents, and fire.
- The **safe state of a welding cell** means the robot is stopped *and* the welding energy (arc power, laser emission, wire feed) is isolated. Stopping the robot alone is not sufficient.
- Safeguard placement is calculated from stopping time and approach speed (ISO 13855). Degraded brakes or slow safety devices can silently invalidate a layout.
- Standards and regional laws are revised periodically. **Verify the current edition and the applicable jurisdictional requirements** before relying on any clause reference in this document.

### Hazard Inventory

| Hazard group | Typical sources in a welding cell | Typical consequence | Primary controls |
| --- | --- | --- | --- |
| Mechanical | Robot arm, positioner or turntable, linear track, clamps, wire feeder, dress pack | Crushing, impact, entrapment, shearing | Fixed and interlocked guarding, presence sensing, speed limits in manual mode, enabling device |
| Electrical | Mains supply, welding power source output, high-frequency ignition, capacitors, damaged cables | Shock, burns, cardiac effects | Insulation, grounding, lockout, qualified work, residual-energy discharge time |
| Optical radiation (arc) | UV, visible (including blue light), and IR from arc and pool | Photokeratitis ("arc eye"), skin burns, retinal damage | Opaque or filtered barriers, welding-grade viewing windows, curtains, interlocks |
| Optical radiation (laser) | Class 4 beams, specular and diffuse reflections | Eye and skin injury, fire | Enclosure to Class 1 cell, interlocked shutter, rated windows, eyewear for alignment |
| Fume and gases | Metal fume, ozone, nitrogen oxides, decomposition products, shielding gas | Respiratory harm, cancer risk, asphyxiation in confined volumes | Source extraction, enclosure ventilation, oxygen monitoring |
| Fire and explosion | Spatter, hot slag, combustible dust, flammable materials, gas cylinders | Fire, dust explosion | Hot-work controls, spatter-resistant surfaces, combustible dust collectors, detection and suppression |
| Thermal | Torch, nozzle, workpiece, fixtures, hot coolant | Burns | Guarding, cool-down interlocks, warning signs |
| Pressure and stored energy | Compressed air, gas cylinders, coolant, robot arm gravity load, counterbalances | Whiplash, ejection, falling loads | Isolation valves, lockout, mechanical blocks, cylinder securing |
| Noise | Arc, plasma, ultrasonic subharmonics, air jets, extraction fans | Hearing loss | Enclosure, source reduction, hearing protection |
| Electromagnetic fields | High-current cables and power sources | Interference with implanted devices, EMC faults | Cable routing, distance, EMC compliance, local assessment |
| Ergonomic and human factors | Manual loading, repetitive handling, reach into hazard zones | Musculoskeletal injury, bypassing of safeguards | Load-station design, task analysis, defeat-resistant interlocks |

#### Process-Specific Hazards

| Process | Particular hazards beyond the common set |
| --- | --- |
| GMAW / GTAW / plasma arc | Heavy fume and UV, spatter, high currents, high-frequency start (GTAW), ozone |
| Laser welding | Class 4 beam, reflections from the workpiece and fixtures, plume and fume, fiber-break events |
| Resistance spot welding | Pinch and crush at electrode closure, expulsion of molten metal, high secondary current |
| Friction stir welding | Entanglement near the rotating tool, tool fracture ejecting fragments, high axial and traverse loads |
| Ultrasonic welding | Pinch and crush at the press, noise including subharmonic audible tones, horn contact burns |
| Hybrid and additive processes | Combination of the above, plus powder or wire handling hazards |

### Standards and Regulatory Landscape

> **Verification note.** The tables below identify the standards that are typically applied. Edition years, harmonization status, and national adoptions change over time. Treat these as a map of where to look, and confirm the current edition and legal status with the standards body or a conformity assessment organization.

#### Machinery and Robot Cell Standards

| Standard | Scope | Relevance to the cell |
| --- | --- | --- |
| ISO 12100 | General principles for risk assessment and risk reduction | The basic method for identifying hazards and reducing risk |
| ISO 10218-1 | Safety requirements for industrial robots (the robot itself) | Robot design, stop functions, manual-mode speed limiting, enabling device |
| ISO 10218-2 | Safety requirements for robot applications and cells (integration) | Layout, safeguarding, operating modes, cell-level validation |
| ISO/TS 15066 | Collaborative robot operation (technical specification) | Contact limits and collaborative modes. [Inference] Its content is understood to have been folded into the 2025 revision of ISO 10218, so check the current editions |
| ANSI/RIA R15.06 | US national adoption of the ISO 10218 series | North American robot safety reference |
| CSA Z434 | Canadian robot standard aligned with ISO 10218 | Canadian requirement reference |
| ISO 11161 | Safety of integrated manufacturing systems | Systems with several coordinated machines |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts | Minimum distance calculation for light curtains and scanners |
| ISO 13857 | Safety distances to prevent reaching hazard zones | Fence height and opening dimensions |
| ISO 14119 | Interlocking devices associated with guards | Selection, mounting, and anti-defeat measures for door switches |
| ISO 14120 | General requirements for guards | Fixed and movable guard construction |
| ISO 13850 | Emergency stop function | E-stop principles and requirements |
| ISO 14118 | Prevention of unexpected start-up | Isolation, restart prevention |

#### Safety-Related Control and Electrical Standards

| Standard | Scope | Relevance to the cell |
| --- | --- | --- |
| ISO 13849-1 | Safety-related parts of control systems: Performance Level (PL a to e), Categories B, 1, 2, 3, 4 | Design and rating of safety functions |
| ISO 13849-2 | Validation of safety-related control systems | Test and validation procedures |
| IEC 62061 | Functional safety of safety-related control systems, Safety Integrity Level (SIL 1 to 3) | Alternative or complementary to ISO 13849-1 |
| IEC 60204-1 | Electrical equipment of machines | Wiring, protective bonding, stop categories 0, 1, 2 |
| NFPA 79 | Electrical standard for industrial machinery (US) | US counterpart for machine electrical design |
| UL 1740 | Robots and robotic equipment (US listing standard) | Product safety listing in North America |
| IEC 62443 | Industrial network and system security | Protects networked safety and process controls |

#### Welding-Specific Standards

| Standard | Scope | Relevance to the cell |
| --- | --- | --- |
| IEC 60974 series | Arc welding equipment (power sources, torches, wire feeders, EMC) | Electrical safety and EMC of welding equipment |
| IEC 62135-1 | Resistance welding equipment safety | Resistance spot and seam welding equipment |
| ANSI Z49.1 | Safety in welding, cutting, and allied processes (AWS, US) | Comprehensive welding safety practice reference |
| CSA W117.2 | Safety in welding, cutting, and allied processes (Canada) | Canadian welding safety requirements |
| ISO 21904 series | Welding fume: requirements, testing, and marking of air-filtration equipment | Extractor and filter performance. [Inference] It replaced the earlier ISO 15012 series in part, so check which applies |
| ISO 25980 | Low-light-transmission screens and curtains for arc welding | Cell curtains and screens |
| EN 169 / ANSI Z87.1 and Z49.1 | Welding eye and face filter shades and requirements | Viewing windows and personal eye protection |
| NFPA 51B | Fire prevention during welding, cutting, and other hot work | Hot-work controls, fire watch |
| NFPA 70 Article 630 | Electric welders (US electrical code) | Installation requirements for welding supply |

#### Laser Safety Standards

| Standard | Scope | Relevance to the cell |
| --- | --- | --- |
| IEC 60825-1 | Laser product classification and requirements | Defines Class 1 to Class 4 and maximum permissible exposure basis |
| ISO 11553-1 | Safety of laser processing machines | Enclosure, interlocks, and shutter requirements for laser welding machines |
| IEC 60825-4 | Laser guards | Guards and barriers for laser enclosures |
| ANSI Z136.1 and Z136.9 | Safe use of lasers and lasers in manufacturing environments (US) | Laser safety program, Laser Safety Officer role |
| EN 207 / EN 208 | Laser protective eyewear | Eyewear rating for beam exposure and alignment work |

#### Regional Legal Frameworks

| Region | Framework | Notes |
| --- | --- | --- |
| European Union | Machinery Directive 2006/42/EC, being replaced by Machinery Regulation (EU) 2023/1230, with the regulation scheduled to apply from January 2027. Also Low Voltage and EMC Directives. | The cell integrator acts as the manufacturer of the complete machinery and issues the technical file and declaration of conformity. The robot arm is typically supplied as partly completed machinery with a declaration of incorporation. |
| European Union (workers) | Optical Radiation Directive 2006/25/EC, Chemical Agents Directive 98/24/EC, Carcinogens and Mutagens Directive 2004/37/EC | Employer duties on exposure, including welding radiation and fume constituents |
| United States | OSHA 29 CFR 1910 (including Subpart Q welding, machine guarding, lockout/tagout, respiratory protection, hexavalent chromium) | The employer is responsible. R15.06 is widely treated as recognized good practice. Listing by a Nationally Recognized Testing Laboratory is common. |
| Canada | Provincial occupational safety regulations with CSA standards | Standards are frequently referenced by regulators |
| Other regions | National adoptions of ISO and IEC standards and local occupational safety law | Check the local authority |

**Health classification context:** the International Agency for Research on Cancer (IARC) has classified welding fumes and ultraviolet radiation from welding as carcinogenic to humans (Group 1). This is one reason regulators treat fume capture and radiation shielding as primary controls, not optional extras.

### Risk Assessment

#### Process

```mermaid
flowchart TD
    A["Define limits of the cell: use, space, time, foreseeable misuse"] --> B["Identify hazards across all life phases: production, teach, setup, maintenance, fault recovery"]
    B --> C["Estimate risk: severity, exposure frequency, possibility of avoidance"]
    C --> D{"Risk acceptable?"}
    D -- "Yes" --> H["Document the assessment and residual risk"]
    D -- "No" --> E["Step 1: Inherently safe design"]
    E --> F["Step 2: Safeguarding and complementary protective measures"]
    F --> G["Step 3: Information for use, training, PPE"]
    G --> C
    H --> I["Verify and validate safety functions"]
    I --> J["Review on any change to cell, process, or product"]
```

Risk assessment is **iterative**. It covers every task a person performs near the cell, including teaching, torch and tip changes, fixture loading, jam recovery, cleaning of the nozzle station, filter changes, and troubleshooting, because most injuries occur during these non-production tasks.

#### Required Performance Level from the Risk Graph

ISO 13849-1 provides a risk graph (informative annex) that maps severity (S), frequency or duration of exposure (F), and possibility of avoiding or limiting harm (P) to a **required Performance Level** (PLr) for each safety function:

| Severity | Frequency | Avoidance | PLr |
| --- | --- | --- | --- |
| S1 (slight, reversible) | F1 (seldom) | P1 (possible) | a |
| S1 | F1 | P2 (scarcely possible) | b |
| S1 | F2 (frequent) | P1 | b |
| S1 | F2 | P2 | c |
| S2 (serious, irreversible) | F1 | P1 | c |
| S2 | F1 | P2 | d |
| S2 | F2 | P1 | d |
| S2 | F2 | P2 | e |

The achieved PL of a safety function depends on architecture (Category), component reliability (MTTF$_d$), diagnostic coverage (DC), and common-cause failure measures. Each PL corresponds to a band of average probability of dangerous failure per hour (PFH$_d$):

| PL | PFH$_d$ band (per hour) | Comparable SIL |
| --- | --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ | none |
| b | $\ge 3\times10^{-6}$ to $< 10^{-5}$ | SIL 1 (approx.) |
| c | $\ge 10^{-6}$ to $< 3\times10^{-6}$ | SIL 1 |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ | SIL 2 |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ | SIL 3 |

[Inference] Robot standards have historically set a default expectation of PL d with Category 3 (or an equivalent SIL 2 architecture) for robot safety functions unless the risk assessment justifies something different. Confirm the requirement in the current edition.

### Cell Architecture and Safeguarding

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 430" width="700" height="430" role="img">
<title>Welding Cell Plan View (svg_diagram)</title>
<rect x="0" y="0" width="700" height="430" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Welding Cell Plan View (svg_diagram)</text>
<rect x="40" y="50" width="520" height="320" fill="none" stroke="#111111" stroke-width="3" />
<circle cx="170" cy="210" r="22" fill="#90a4ae" stroke="#111111" stroke-width="1.5" />
<text x="170" y="258" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Robot</text>
<line x1="170" y1="210" x2="305" y2="182" stroke="#546e7a" stroke-width="8" />
<circle cx="310" cy="181" r="6" fill="#ef6c00" stroke="#111111" stroke-width="1" />
<text x="310" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#e65100">Torch</text>
<rect x="330" y="130" width="170" height="160" fill="#eceff1" stroke="#111111" stroke-width="1.5" />
<line x1="415" y1="120" x2="415" y2="300" stroke="#c62828" stroke-width="6" />
<text x="372" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Weld side</text>
<text x="458" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Load side</text>
<text x="415" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#b71c1c">Arc screen</text>
<rect x="300" y="60" width="80" height="22" fill="#ffcc80" stroke="#111111" stroke-width="1.2" />
<text x="340" y="76" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Fume hood</text>
<line x1="560" y1="130" x2="560" y2="290" stroke="#1565c0" stroke-width="4" stroke-dasharray="8,5" />
<text x="572" y="128" font-family="sans-serif" font-size="11" fill="#1565c0">Light curtain</text>
<line x1="500" y1="312" x2="560" y2="312" stroke="#1565c0" stroke-width="2" />
<text x="530" y="330" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1565c0">S</text>
<circle cx="620" cy="210" r="10" fill="#fff59d" stroke="#111111" stroke-width="1.2" />
<line x1="620" y1="220" x2="620" y2="250" stroke="#111111" stroke-width="3" />
<text x="620" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Operator</text>
<rect x="100" y="364" width="70" height="12" fill="#ffe082" stroke="#111111" stroke-width="1.2" />
<rect x="96" y="358" width="9" height="9" fill="#1565c0" />
<text x="135" y="396" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Interlocked guard door</text>
<circle cx="250" cy="370" r="8" fill="#c62828" stroke="#111111" stroke-width="1" />
<text x="250" y="396" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">E-stop</text>
<circle cx="600" cy="330" r="8" fill="#c62828" stroke="#111111" stroke-width="1" />
<text x="600" y="352" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">E-stop</text>
<text x="350" y="418" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Positioner rotates the fixture between sides. The opaque arc screen separates the operator from the arc.</text>
</svg>

The layout shows the common **shared-station arrangement**: a positioner carries two fixtures. The robot welds on one side while the operator unloads and reloads the other, and the positioner indexes between them. The arrangement is productive, but it creates three specific obligations:

1. The **arc screen** between the sides must block UV and visible light and contain spatter. A light curtain alone does not stop optical radiation.
2. The **positioner rotation** must be inhibited, or must run only with the operator verified clear, because it creates a crush hazard at the load side.
3. The **light curtain distance** $S$ must be calculated from the full stopping time of the hazardous motion (see the distance calculation below).

#### Safeguarding Measures

| Measure | Purpose | Welding-specific cautions |
| --- | --- | --- |
| Fixed guards (fence, panels) | Prevent access to the hazard zone | Use spatter-resistant, flame-resistant, and radiation-opaque materials. Height and gap dimensions follow ISO 13857 |
| Interlocked movable guards (doors) | Allow access with a safe stop on opening | Use coded, tamper-resistant switches per ISO 14119, with guard locking if stopping takes time |
| Guard locking | Keeps the door closed until the hazard has ended | Needed where robot or positioner coasting, arc afterglow, or stored energy outlasts the door opening |
| Light curtains and laser scanners | Detect presence at open access points | Must be positioned by calculation. Arc and welding light can cause nuisance trips, so choose devices rated for the environment |
| Safety mats and pressure-sensitive edges | Detect standing or contact | Spatter and swarf can damage them, so protect and inspect |
| Emergency stop devices | Allow anyone to stop the hazard | Provide at the load station, doors, pendant, and control cabinet. They are complementary and do not replace safeguarding |
| Enabling device | Three-position switch that permits motion only while held in the middle position | Required for teach and manual modes |
| Two-hand control | Keeps both hands clear of the hazard during an action | Used at some press and clamping stations |
| Key-exchange or trapped-key systems | Ensure the key that allows entry also holds the cell safe | Prevents restart while a person is inside |
| Laser enclosure, shutter, and beam interlocks | Prevent laser emission when access is opened | Required for Class 4 laser welding cells |

#### Operating Modes

| Mode | Typical protection |
| --- | --- |
| Automatic production | All guards closed and locked, presence sensing active, safety functions fully engaged |
| Manual reduced speed (teach, program verification) | Enabling device held, reduced speed limit (commonly 250 mm/s at the tool center point in the robot standard), operator in cell only under controlled conditions |
| Manual high speed (if permitted) | Not used by default, requires specific risk assessment and additional measures |
| Maintenance and setup | Lockout of energy sources where possible, procedures for the remaining powered tasks |
| Fault recovery and restart | Defined procedure with check that the cell is clear, manual reset from a position with a view of the hazard area |

Manual teaching near a *live arc* is a distinct hazard. Arc-on test welds should be done from outside the cell or behind rated screens, and the process-power enable should be separate from the robot motion enable.

### Safety Control System

#### Typical Safety Functions

| Safety function | Trigger | Required action | Typical rated PL (illustrative) |
| --- | --- | --- | --- |
| Emergency stop | E-stop pressed | Stop robot and positioner, remove welding energy, close laser shutter | d |
| Guard door interlock | Door opened | Safe stop of motion, disable welding power, release lock after safe state | d |
| Load-station presence sensing | Light curtain broken | Stop or inhibit positioner and robot motion toward the load side | d |
| Enabling device | Released or squeezed fully | Remove drive power, stop motion | d |
| Safely limited speed | Manual mode active | Monitor tool center point speed, stop if limit exceeded | d |
| Welding power disable | Any safe-stop condition | Open the welding enable circuit, isolate the arc or laser emission | d |
| Laser shutter and emission control | Door open, interlock open, or fault | Close shutter, inhibit laser emission | per laser standard, commonly d or higher |

Required PL values are results of the risk assessment, so the "illustrative" column is not a design target.

#### Stop Categories

| Category | Behavior | Typical use |
| --- | --- | --- |
| 0 | Immediate removal of power to the actuators | Hard stops, brake application |
| 1 | Controlled stop with power available to stop, then power removed | Robot stops that should preserve the path to avoid dragging a torch through a fixture |
| 2 | Controlled stop with power maintained | Holding position with drives enabled |

Stop category choice affects both safety and equipment damage. A category 0 stop of a high-speed robot can swing the tool off its path, while a category 1 stop usually decelerates along the path. The total stopping time feeds directly into the safeguard distance.

#### Architecture Notes

- **Redundant, monitored channels** (Category 3 or 4 in ISO 13849-1 terms) are the usual architecture for robot cells, so a single fault does not cause loss of the safety function and faults are detected.
- **Safety PLCs or safety relays** combine inputs (doors, light curtains, E-stops, enabling device) and drive safe outputs (safe torque off, contactors) for the robot, positioner, and welding source.
- **The welding source must be inside the safety chain.** The enable signal to the power source (or the contactor on its supply) should be a safety output. A process-control signal alone is not a safety-rated isolation.
- **Standard (non-safety) interlocks** such as coolant flow, shielding gas pressure, and extraction airflow protect equipment and weld quality. They should be kept logically separate from safety functions, unless the risk assessment makes one of them safety-relevant (for example, oxygen depletion monitoring).
- **Networked safety** (safety fieldbus protocols) simplifies wiring, and the safety communication and the cybersecurity of the network need to be considered together (see IEC 62443 in the standards table).

### Safeguard Distance Calculation

The minimum distance between a presence-sensing device and the hazard follows the ISO 13855 formula:

$$S = K\,T + C$$

where:

- $S$ is the minimum distance (mm) from the detection zone to the hazard,
- $K$ is the approach speed (mm/s), commonly 2000 mm/s, and 1600 mm/s may be used for the distance beyond 500 mm,
- $T = t_1 + t_2$ is the total stopping time (s), with $t_1$ the response time of the safeguard and control, and $t_2$ the stopping time of the machine, including robot or positioner brake time,
- $C$ is an intrusion allowance (mm), which for a light curtain with detection capability $d \le 40$ mm is $C = 8\,(d - 14)$ (not less than zero). For coarser detection capability, other rules apply.

[Inference] Most robot and positioner stopping times come from the manufacturer's stop-time data or measured values under worst-case load, speed, and payload conditions. Measured values should be used rather than catalog values when available, and the measurement should be repeated at intervals because brakes wear.

For a light curtain placed to guard an opening, a **second layer of protection** is required to prevent reaching around or over the device, and a person who can pass fully through the curtain and stand in the cell must be detected by other means or prevented from restarting automatic operation (for example, a manual reset that requires the operator to confirm the cell is empty).

### Optical Radiation

#### Arc Radiation

Arc welding emits ultraviolet, visible, and infrared radiation. For a point-like source, irradiance falls with the inverse square of distance:

$$E = \frac{P_{rad}}{4\pi r^2}$$

This idealization overstates the benefit of distance for extended sources, reflections, and enclosures, so the actual exposure should be assessed against the applicable exposure limits or filter-shade tables. Practical consequences:

- **Viewing windows** use welding-grade filter plates of the shade appropriate to the process and current. Ordinary clear or tinted plastic does not provide UV and IR protection of the required standard.
- **Curtains and screens** must be rated for arc radiation. Some transparent welding curtains are tinted for particular wavelength bands, and their ratings differ.
- **Reflective surfaces** inside the cell (bare metal walls, glossy fixtures) scatter radiation outside the opening, so interior surfaces are usually matte and dark.
- **Bystanders and maintenance staff** can be exposed from arcs seen through gaps or doors, so the cell must be tight to radiation, and interlocks must stop the arc when access opens.

#### Laser Radiation

Laser welding uses Class 4 lasers whose direct and diffuse reflections can injure eyes and skin and ignite materials. The **Nominal Ocular Hazard Distance** (NOHD) is the distance beyond which the beam irradiance falls below the maximum permissible exposure. For a circular beam with small divergence:

$$\mathrm{NOHD} = \frac{1}{\theta}\left(\sqrt{\frac{4\,\Phi}{\pi\,\mathrm{MPE}}} - a\right)$$

where $\Phi$ is beam power, $\mathrm{MPE}$ is the maximum permissible exposure irradiance (taken from the applicable laser safety standard for the wavelength and exposure time), $\theta$ is the full-angle divergence, and $a$ is the initial beam diameter. For multi-kilowatt industrial lasers the NOHD can be large, so the practical control is a **fully enclosed, interlocked cell** (a Class 1 installation), with:

- **Laser-rated viewing windows** specified for wavelength and optical density against the power and exposure time,
- **Interlocked access** that closes a shutter or inhibits emission when opened,
- **Beam stops and enclosure walls** designed to withstand a worst-case direct or reflected beam for a defined time (the enclosure must resist burn-through during the time needed for the control system to react),
- **Fiber-break and back-reflection monitoring** in the laser source or delivery path,
- **Appointed laser safety responsibility** (a Laser Safety Officer role in many jurisdictions).

Laser eyewear is used for alignment and service tasks, and the eyewear's rated wavelength and protection level must match the laser, because eyewear for one wavelength gives no protection at another.

### Electrical Safety

- **Isolation of the welding circuit.** The welding source output has an open-circuit voltage that is lower than mains, but the primary side and any high-frequency ignition or inverter stage can be lethal. Maintenance on the source requires lockout and verified discharge of capacitors per the manufacturer.
- **Return current path.** Welding current takes the lowest-impedance path. If the work return is poorly connected, current can pass through robot bearings, gearboxes, cable shields, or the safety circuit, causing damage, arcing, and false safety trips. Use a dedicated return cable placed close to the weld, isolate the torch from the robot with an insulating adapter, and keep the safety wiring separated from welding cables.
- **Grounding and bonding.** Fixtures, fences, and robot bases must be bonded per the electrical standard, with the bonding strategy considered together with the return path so that fault current has a defined route.
- **Cable condition.** Damaged insulation, kinked conduits, and worn dress packs are inspection items. Water-cooled torches combine coolant and current, so leaks need prompt attention.
- **Electromagnetic compatibility.** Welding sources can generate interference that disturbs safety devices and sensors, which is why EMC conformity of equipment (IEC 60974-10) and shielded, separated cabling matter for safety-related controls.
- **Qualified persons.** Work on live electrical equipment is restricted to qualified personnel following the applicable electrical safety rules.

### Fire, Gas, and Atmosphere

- **Hot-work controls.** Remove or cover combustibles near the cell, use non-combustible fixtures and floor surfaces, and follow the hot-work permit and fire-watch rules applicable to the site (see NFPA 51B).
- **Spatter containment.** Curtains, shields, and walls should resist spatter ignition, and gaps at the floor and doors should be controlled.
- **Combustible dust.** Aluminum, magnesium, titanium, and some other fume and dust can be combustible. The collector needs spark arrestors, grounding, appropriate venting or suppression, and separate collection per metal.
- **Fire detection and suppression.** Cells with high ignition risk (laser cells, aluminum or magnesium welding, oil-contaminated parts) often need detectors and an extinguishing system, selected so that the agent is compatible with the materials and the electrical equipment.
- **Shielding gas and oxygen depletion.** Argon and carbon dioxide are asphyxiants. Argon is heavier than air and collects in pits, enclosures, and low spaces. Cells with enclosed volumes, tanks, or pits should have ventilation and, where the risk assessment demands, oxygen monitors with alarms. Confined spaces need entry procedures.
- **Cylinders and gas distribution.** Secure cylinders, protect regulators, check hoses and fittings, and provide gas shut-off isolation that is part of the lockout procedure.

### Entry, Lockout, and Restart

The most important procedures are the ones used when a person enters the cell. They are designed so that **no single mistake leaves a person inside a cell that can start**.

```mermaid
flowchart TD
    A["Operator requests entry"] --> B["Robot reaches safe stop at end of cycle or on stop command"]
    B --> C["Welding power, wire feed, and shielding gas isolated, laser shutter closed"]
    C --> D["Guard lock releases only after safe state is confirmed"]
    D --> E["Operator takes personal lock or trapped key, then enters"]
    E --> F{"Task requires powered motion?"}
    F -- "No" --> G["Perform task with energy isolated"]
    F -- "Yes" --> H["Manual mode: enabling device held, reduced speed, process power inhibited unless required"]
    G --> I["All persons out, tools and material removed"]
    H --> I
    I --> J["Key or lock returned, door closed"]
    J --> K["Manual reset from outside with a clear view of the cell"]
    K --> L["Deliberate start command returns cell to automatic mode"]
```

Key principles of this sequence:

- **Isolation includes all energy sources:** electrical supply, pneumatics, coolant, shielding gas, and stored energy such as the robot arm's gravity load (use mechanical blocks where required) and welding source capacitors.
- **Personal control of the restart** (personal locks, trapped keys, or equivalent) prevents another person from restarting the cell while someone is inside.
- **Reset is deliberate and separate:** restoring the safety circuit and restarting the cycle are different actions, and neither should be possible from inside the cell.
- **Defeat prevention:** interlock switches should be fixed so they cannot easily be bypassed with a spare actuator or tape, and the control system should flag unusual patterns (for example, a door that is never detected as open). Interlock defeat is a major cause of injuries in automated cells, and it usually reflects a process or layout problem (frequent need for access) that should be fixed by design.

### Collaborative Welding

Collaborative robots are sometimes used for welding to reduce guarding and enable shared workspaces. The key point is that **a collaborative robot does not make a welding application collaborative.** Power and force limiting addresses *contact between the robot and the person*. It does not address:

- arc and laser radiation,
- fume,
- hot torch, nozzle, and workpiece contact,
- spatter,
- electrical hazards of the welding circuit.

A collaborative welding application therefore needs, at minimum, a risk assessment that treats the **tool and process** as hazards, with radiation screening, a process enable that stops welding when a person is detected in the zone, and thermal protection of reachable surfaces. Collaborative operation is more naturally applied to **tasks around the weld** (loading, tack welding at low energy, hand-guided torch positioning) than to the welding process itself. Contact force and pressure limits for collaborative operation come from the robot and collaborative operation standards and should be taken from the current editions rather than from general guidance.

### Verification and Validation

| Activity | What is checked | Typical evidence |
| --- | --- | --- |
| Design verification | Each safety function meets its required PL or SIL by calculation | Architecture diagrams, component data, PFH$_d$ calculation, diagnostic coverage and common-cause assessment |
| Functional testing | Each safety function operates as intended, including fault insertion | Test records for E-stops, doors, curtains, enabling device, speed limits, welding power disable, laser shutter |
| Stopping-time measurement | Total stopping time and distance at worst-case conditions | Measured times used in the safeguard distance calculation |
| Safeguard distance check | Installed distances match the calculation | Measurement records, drawings |
| Radiation verification | Windows, curtains, and enclosures block radiation | Rating documents, measurements where appropriate |
| Fume and ventilation verification | Capture efficiency and air quality | Airflow measurements, exposure assessments by a qualified person |
| Electrical verification | Protective bonding continuity, insulation resistance, and function of the circuits | Test records per the electrical standard |
| Documentation | Manuals, schematics, risk assessment, and conformity documents | Technical file or equivalent, instructions for use, maintenance schedule |
| Management of change | New risk assessment on any modification | Revision records |

For markets requiring conformity marking, the integrator typically compiles a technical file and a declaration of conformity. In other markets, the employer's duty to maintain a safe workplace and local listing or inspection requirements take their place.

### Practical Example: Required PL, Safeguard Distance, and PFH Summation

The script below shows three calculations used in cell design: the required PL from the risk graph, the ISO 13855 minimum distance for a light curtain, and a simple series summation of PFH$_d$ values for a safety function. All numeric inputs are **illustrative** and must be replaced with measured and datasheet values.

```python
def required_pl(severity, frequency, possibility):
    """ISO 13849-1 risk graph. severity S1/S2, frequency F1/F2, possibility P1/P2."""
    table = {
        ("S1", "F1", "P1"): "a", ("S1", "F1", "P2"): "b",
        ("S1", "F2", "P1"): "b", ("S1", "F2", "P2"): "c",
        ("S2", "F1", "P1"): "c", ("S2", "F1", "P2"): "d",
        ("S2", "F2", "P1"): "d", ("S2", "F2", "P2"): "e",
    }
    return table[(severity, frequency, possibility)]


def min_distance_mm(d_mm, t1_s, t2_s):
    """ISO 13855-style minimum distance S = K*T + C for a light curtain."""
    T = t1_s + t2_s
    if d_mm <= 40:
        C = max(0.0, 8.0 * (d_mm - 14.0))
        S = 2000.0 * T + C
        if S > 500.0:                       # recompute with K = 1600 mm/s
            S = max(1600.0 * T + C, 500.0)
    else:
        C = 850.0
        S = 1600.0 * T + C
    return S, T, C


def pl_band(pfhd):
    bands = [(1e-8, 1e-7, "e"), (1e-7, 1e-6, "d"), (1e-6, 3e-6, "c"),
             (3e-6, 1e-5, "b"), (1e-5, 1e-4, "a")]
    for lo, hi, pl in bands:
        if lo <= pfhd < hi:
            return pl
    return "below PL e band" if pfhd < 1e-8 else "outside PL a-e"


print("--- Required PL (illustrative scenarios) ---")
scenarios = [
    ("Door entry for maintenance (seldom)", "S2", "F1", "P2"),
    ("Load station reach (frequent)",       "S2", "F2", "P1"),
    ("Spatter contact at fence line",       "S1", "F2", "P1"),
]
for name, s, f, p in scenarios:
    print(f"{name:<38}{s}/{f}/{p}  -> PLr {required_pl(s, f, p)}")

print("\n--- Light curtain minimum distance ---")
cases = [(14, 0.02, 0.23), (30, 0.02, 0.33), (40, 0.03, 0.47), (70, 0.03, 0.32)]
for d, t1, t2 in cases:
    S, T, C = min_distance_mm(d, t1, t2)
    print(f"d={d:>2} mm  T={T:.2f} s  C={C:>4.0f} mm  S_min={S:>7.1f} mm")

print("\n--- PFHd summation (series subsystems, illustrative) ---")
subsystems = {"Light curtain (Type 4)": 7.0e-9,
              "Safety PLC": 3.0e-9,
              "Output contactors": 2.5e-8}
total = sum(subsystems.values())
print(f"PFHd total = {total:.2e} 1/h -> PFHd band of PL {pl_band(total)}")
```

**Output**



```
--- Required PL (illustrative scenarios) ---
Door entry for maintenance (seldom)   S2/F1/P2  -> PLr d
Load station reach (frequent)         S2/F2/P1  -> PLr d
Spatter contact at fence line         S1/F2/P1  -> PLr b

--- Light curtain minimum distance ---
d=14 mm  T=0.25 s  C=   0 mm  S_min=  500.0 mm
d=30 mm  T=0.35 s  C= 128 mm  S_min=  688.0 mm
d=40 mm  T=0.50 s  C= 208 mm  S_min= 1008.0 mm
d=70 mm  T=0.35 s  C= 850 mm  S_min= 1410.0 mm

--- PFHd summation (series subsystems, illustrative) ---
PFHd total = 3.50e-08 1/h -> PFHd band of PL e
```

The distance results show how strongly stopping time drives layout. Lengthening the total stopping time from 0.25 s to 0.50 s moves the required distance from 500 mm to over 1000 mm for fine-resolution curtains, which is why worn brakes and slow contactors must be tracked. The PFH$_d$ sum lands in the band associated with PL e, but **the PFH$_d$ value alone does not establish PL e**. The architecture category, diagnostic coverage, common-cause failure measures, and systematic-fault requirements must also be satisfied.

### Maintenance and Periodic Testing

| Item | What to check | Interval |
| --- | --- | --- |
| E-stop devices | Function and release behavior | Set by the risk assessment and the manufacturer, commonly on a regular schedule |
| Door interlocks and guard locks | Switch function, actuator alignment, signs of tampering | Regular, and after any adjustment |
| Light curtains and scanners | Alignment, function with a test piece, lens cleanliness | Per manufacturer, and after any layout change |
| Stopping time and distance | Re-measurement against the calculated values | Periodic, and after brake or drive service |
| Welding power disable | Verified isolation when the safety chain opens | Regular |
| Laser shutter, interlocks, and viewing windows | Shutter function, window damage, label legibility | Per laser safety program |
| Radiation barriers | Tears, gaps, discoloration of curtains and windows | Regular visual inspection |
| Extraction and ventilation | Airflow, filter loading, duct leaks | Per ventilation maintenance schedule |
| Fire detection and suppression | Functional test, extinguisher condition | Per fire protection rules |
| Cables and bonding | Insulation damage, continuity of protective bonding | Regular |
| Oxygen monitors (where used) | Calibration and alarm function | Per manufacturer |
| Training and procedures | Operator and maintenance competence, procedure currency | Regular and on change |

### Troubleshooting

| Symptom | Possible cause | Corrective action |
| --- | --- | --- |
| Nuisance safety trips from light curtain | Arc light, spatter, misalignment, reflections | Realign, add shrouds, choose a device suited to the environment, never bypass |
| Operators bypass door switch | Frequent access need, awkward procedures, easy-to-defeat switch | Fix the process (add a fixture access, reduce interventions), upgrade to coded or locked interlocks |
| Safety circuit faults during welding | Stray welding current or EMC coupling into safety wiring | Improve return path, separate and shield cabling, check bonding |
| Robot overshoots after a stop | Brake wear or payload change | Re-measure stop time, service brakes, update safeguard distance |
| Arc continues when door opens | Welding enable not part of the safety chain | Place the power source enable on a safe output and re-validate |
| Light leaking through viewing window | Wrong shade or damaged filter plate | Replace with the correctly rated plate and verify |
| Smoke or fume visible outside the cell | Poor capture, damaged seals, cross-drafts | Improve enclosure sealing and extraction, check airflow |
| Laser burn marks on enclosure | Reflection path not covered by a beam stop | Add a beam stop, review enclosure design, re-assess |
| Oxygen alarm in an enclosed space | Gas leak or inadequate ventilation | Evacuate, ventilate, find and repair the leak, then verify |

### Design Checklist

1. Define the cell's intended use, all tasks performed near it, and foreseeable misuse, then complete the risk assessment per ISO 12100.
2. Identify the applicable standards and legal framework for the region and product, and confirm the current editions.
3. Select the layout and operating modes, and decide the safeguarding method for each access point (fixed guard, interlocked door, light curtain, scanner).
4. Calculate safeguard distances from measured stopping times and verify the installed geometry.
5. Define each safety function with its required PL or SIL, and design the safety-related control architecture accordingly.
6. Put the welding source, laser emission, and wire feed under the safety chain, so that the safe state isolates welding energy.
7. Design radiation protection: opaque barriers, correctly rated viewing windows, and for lasers, a rated enclosure with shutter and interlocks.
8. Integrate fume capture, ventilation, fire protection, and (where needed) oxygen monitoring.
9. Address electrical safety: protective bonding, return current path, cable routing, and EMC.
10. Define entry, lockout, restart, and fault-recovery procedures, and provide the locks, keys, and signage they need.
11. Validate every safety function by test, including stopping time and fault insertion, and document the results.
12. Establish periodic testing, training, and a management-of-change process.

**Conclusion**

Welding cell safety is the integration of several safety disciplines around one objective: no person should be able to reach a hazard while it is active. The robot's motion, the welding energy, the radiation, the fume, and the fire risk are each controlled, and the safety-related control system ties them to a single safe state. Standards provide the shared method (risk assessment, safeguard distance, performance level, validation) and the regional laws provide the legal obligation. In practice, durable safety depends as much on human factors as on hardware: layouts that avoid frequent access, interlocks that are hard to defeat, procedures that make entry and restart unambiguous, and periodic checks that catch degraded stopping performance. The standards and calculations in this reference are starting points. Final designs must rest on the current editions of the applicable standards, measured data, and a documented risk assessment, and behavior may vary with equipment, process, and jurisdiction.

**Related Topics**

- Risk assessment methods and documentation for robotic cells
- Safety PLC architecture and ISO 13849-1 Performance Level calculation
- Robot stopping time and distance measurement
- Collaborative robot safety and power and force limiting
- Laser safety enclosures, interlocks, and Laser Safety Officer duties
- Arc radiation shielding, welding curtains, and viewing-window selection
- Fume extraction systems and exposure assessment
- Hot-work fire prevention and combustible dust management
- Lockout/tagout and trapped-key systems for automated cells
- Machinery Regulation conformity assessment and technical file preparation
- Cybersecurity of safety-related industrial networks