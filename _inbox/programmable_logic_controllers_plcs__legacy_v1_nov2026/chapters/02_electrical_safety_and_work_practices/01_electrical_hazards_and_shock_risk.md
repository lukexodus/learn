## Electrical Hazards and Shock Risk


### Overview

Electrical hazards are among the most serious risks in industrial automation work. A **Programmable Logic Controller (PLC)** is a ruggedized, deterministic industrial computer that executes control logic in a cyclic scan (read inputs, solve logic, write outputs). While PLC logic circuits typically operate at low voltage (commonly 24 VDC), the surrounding control panel often contains **mains-voltage** equipment: incoming power, motor starters, variable frequency drives (VFDs), transformers, and relay circuits at 120, 240, 480, or 600 VAC and above. Technicians and engineers working on PLC systems are therefore exposed to the same electrical hazards as electricians.

An **electrical hazard** is a condition in which a person can be injured by electrical energy through shock, burns, arc flash, arc blast, fire, or secondary effects such as falls caused by startle reactions. **Electric shock** occurs when the body becomes part of a circuit and current flows through tissue.

This topic covers hazard types, the physiology of shock, factors that determine severity, shock paths and typical PLC panel scenarios, hazard identification and risk assessment, protective measures and the hierarchy of controls, emergency response, and applicable standards. Standards, limits, and legal requirements vary by country and jurisdiction, and this material is general technical education that does not replace local electrical codes, employer procedures, or qualified training.

**Key Points**

- Current, not voltage alone, causes injury, but voltage determines how much current can be driven through the body's resistance.
- Currents as low as roughly 50 mA across the chest can be life-threatening, which is far below the current available from even a small power supply.
- Low-voltage (for example 24 VDC) circuits are generally lower risk, but they are not risk-free, and the same panel often contains lethal voltages.
- The safest condition is an **electrically safe work condition**: de-energized, locked out, tagged, and verified.
- Hazards include shock, arc flash, arc blast, thermal burns, fire, stored energy, and induced or back-fed voltage.

---

### Categories of Electrical Hazards

```mermaid
flowchart TD
    A[Electrical Hazards] --> B[Shock and Electrocution]
    A --> C[Arc Flash and Arc Blast]
    A --> D[Thermal Burns and Fire]
    A --> E[Stored and Residual Energy]
    A --> F[Secondary Hazards]

    B --> B1[Direct Contact]
    B --> B2[Indirect Contact via Faulted Enclosure]
    B --> B3[Step and Touch Potential]

    C --> C1[Intense Heat and Light]
    C --> C2[Pressure Wave and Shrapnel]
    C --> C3[Toxic Vapors]

    D --> D1[Overloaded Conductors]
    D --> D2[Loose Terminations]
    D --> D3[Ignition of Surroundings]

    E --> E1[Capacitors in VFDs]
    E --> E2[Back-fed or Induced Voltage]
    E --> E3[Battery and UPS Systems]

    F --> F1[Falls from Startle Reaction]
    F --> F2[Unexpected Machine Motion]
    F --> F3[Loss of Safety Function]
```

| Hazard | Description | Typical PLC / Panel Source |
| --- | --- | --- |
| Electric shock | Current passing through the body | Exposed terminals, damaged insulation, faulted enclosures |
| Electrocution | Fatal electric shock | Contact with higher-voltage conductors, no protective device operation |
| Arc flash | Rapid release of energy from an electrical arc | Short circuits in panels, switchgear, motor control centers |
| Arc blast | Pressure wave, molten metal, and shrapnel from an arc | Same sources as arc flash, particularly at higher fault currents |
| Thermal burns | Contact with hot conductors or components | Overloaded terminals, resistor banks, power supplies |
| Fire | Ignition from overheating or arcing | Loose connections, undersized wire, tracking across contamination |
| Stored energy | Energy retained after power is removed | VFD DC bus capacitors, filter capacitors, UPS batteries |
| Unexpected motion | Equipment restarts or moves while being worked on | Remote start commands, stored pneumatic or hydraulic energy |
| Secondary injuries | Injury from reaction to shock | Falls from ladders, contact with moving parts |

---

### Physiology of Electric Shock

Electric current affects the body in several ways: it can stimulate nerves and muscles, disrupt the heart's rhythm, and generate heat in tissue.

#### Effects of Current Level

Typical physiological effects of **alternating current at 50/60 Hz** through the body (approximate thresholds; individual susceptibility varies significantly, and these are generalized values drawn from commonly cited safety literature such as IEC 60479-1):

| Current (mA) | Typical Effect |
| --- | --- |
| Below about 0.5 to 1 | Threshold of perception, barely noticeable tingle |
| 1 to 5 | Perceptible, may cause startle reaction |
| 5 to 10 | Painful, muscular contraction begins |
| 10 to 30 | "Let-go" threshold passes for many people, so the person cannot release the conductor, and breathing may be affected |
| 30 to 75 | Respiratory paralysis possible, heart rhythm disturbance risk rises |
| 50 to 100+ | Ventricular fibrillation possible, which can be fatal without prompt defibrillation |
| Several hundred mA to amperes | Cardiac arrest, severe internal burns, tissue damage |

[Inference] Exact thresholds depend on duration, current path, frequency, individual physiology, and contact conditions, so these values illustrate general magnitudes rather than precise safe or unsafe limits.

#### The Let-Go Threshold

The **let-go current** is the maximum current at which a person can voluntarily release a gripped conductor. Above it, muscular contraction (tetany) can prevent release, prolonging exposure. Commonly cited approximate values for 50/60 Hz AC are around 10 mA for an average adult, with lower values for some individuals. This is why a seemingly "small" current is dangerous: the victim cannot let go, the contact time lengthens, and injury severity rises.

#### Ventricular Fibrillation

**Ventricular fibrillation (VF)** is a disorganized, ineffective quivering of the heart's lower chambers that stops blood circulation. It does not self-correct, and usually requires defibrillation. Susceptibility depends on current magnitude, the time current flows relative to the heart's cardiac cycle, and the path through the chest. Contact durations that overlap the vulnerable portion of the cardiac cycle are especially dangerous.

A widely used empirical relationship for the fibrillation threshold of short-duration shocks (the Dalziel relationship, for roughly 0.03 to 3 seconds) is:

$$I = \frac{k}{\sqrt{t}}$$

where $I$ is the current in mA, $t$ is the duration in seconds, and $k$ is an empirical constant (commonly cited values of about 116 for a 0.5 percent fibrillation probability in a 50 kg person and about 165 for a 70 kg person). [Inference] These constants depend on population assumptions and the study referenced, so treat them as illustrative.

**Example**

Using $k = 116$ and a contact duration of $t = 1$ s:

$$I = \frac{116}{\sqrt{1}} = 116\ \text{mA}$$

For $t = 0.1$ s:

$$I = \frac{116}{\sqrt{0.1}} \approx 367\ \text{mA}$$

**Output**

Shorter exposures tolerate higher currents before fibrillation risk emerges. This is the physical rationale behind fast-acting protective devices such as residual current devices (RCDs) and ground-fault circuit interrupters (GFCIs), which trip in tens of milliseconds at very low leakage currents.

#### Direct Current vs Alternating Current

| Aspect | AC (50/60 Hz) | DC |
| --- | --- | --- |
| Muscle contraction | Sustained tetany above let-go threshold | Often a single contraction at make and break of contact |
| Let-go threshold | Lower, commonly cited around 10 mA | Higher thresholds commonly cited |
| Fibrillation threshold | Lower for a given duration | Higher, approximately several times that of AC |
| Electrolytic effects | Minimal | Can cause tissue electrolysis at prolonged contact |
| Overall | More dangerous at equal current in many scenarios | Still dangerous, particularly at high voltage and long contact |

DC is often perceived as safer, but this is not a license to ignore DC systems. High-voltage DC, such as the DC bus in a VFD (commonly around 540 to 800 VDC depending on supply voltage), can be lethal.

#### Frequency Effects

The body's susceptibility is generally highest around power frequencies (50/60 Hz). At higher frequencies (kHz and above), the sensation of shock reduces and current tends to flow nearer the skin surface, but heating and burn injuries remain a risk. This is relevant near VFD outputs and switching power supplies. [Inference] The extent to which high-frequency currents reduce fibrillation risk depends on the frequency range and exposure conditions.

---

### Factors That Determine Shock Severity

```mermaid
flowchart LR
    V[Voltage] --> I[Current Through Body]
    R[Body and Contact Resistance] --> I
    I --> S[Injury Severity]
    T[Duration of Contact] --> S
    P[Current Path Through Body] --> S
    F[Frequency AC or DC] --> S
    H[Individual Health and Condition] --> S
```

Ohm's law gives the relationship between voltage, resistance, and current:

$$I = \frac{V}{R_{body} + R_{contact} + R_{other}}$$

#### Body Resistance

Body resistance is not constant. Typical commonly cited ranges:

| Condition | Approximate Resistance |
| --- | --- |
| Dry skin, hand to hand or hand to foot | 1,000 to 100,000 ohms or more |
| Wet or sweaty skin | 500 to several thousand ohms |
| Internal body resistance (excluding skin) | Roughly 300 to 1,000 ohms |
| Broken skin or immersion | Can fall to a few hundred ohms |

Skin provides most of the resistance for dry, intact contact, and it breaks down as voltage rises, perspiration increases, or contact area and pressure grow.

**Example**

Compare contact with a 24 VDC circuit and a 480 VAC circuit, assuming a total body-path resistance of 1,000 ohms (a conservative wet or good-contact case):

$$I_{24V} = \frac{24}{1000} = 0.024\ \text{A} = 24\ \text{mA}$$



$$I_{480V} = \frac{480}{1000} = 0.48\ \text{A} = 480\ \text{mA}$$

With a drier path of 10,000 ohms:

$$I_{24V} = \frac{24}{10000} = 2.4\ \text{mA}$$



$$I_{480V} = \frac{480}{10000} = 48\ \text{mA}$$

**Output**

| Scenario | 24 V | 480 V |
| --- | --- | --- |
| $R = 1{,}000\ \Omega$ | 24 mA | 480 mA |
| $R = 10{,}000\ \Omega$ | 2.4 mA | 48 mA |

At 480 V, even the drier case approaches the range of serious injury, while 24 V in the dry case is below the perception-to-pain range. In wet, high-contact conditions even 24 V can reach levels associated with discomfort or let-go problems, which explains why low voltage is "lower risk" rather than "no risk." Actual outcomes depend on the source's current capability and real contact conditions.

#### Current Path

The path current takes through the body strongly influences outcome. Paths crossing the chest, such as **hand to hand** or **hand to foot**, place the heart in the current path and are the most dangerous. Paths involving a single limb, for example between two fingers of the same hand, are less likely to cause fibrillation but can still cause severe local burns.

IEC 60479-1 uses a **heart-current factor** to express how dangerous a given path is relative to the left-hand-to-feet reference path. A path with a factor of 0.4 means the same body current is roughly 0.4 times as hazardous to the heart as the reference path. [Inference] Specific factor values should be taken from the standard itself for any quantitative analysis.

#### Duration

Longer contact increases injury severity, as the Dalziel relationship illustrates. Duration is why protective devices that trip quickly reduce risk, and why the let-go effect is so dangerous.

#### Voltage Level and Source Capability

Higher voltage can break down skin resistance and drive more current. The **available fault current** and source impedance also matter, because a supply that cannot deliver sufficient current is inherently less hazardous. This is the principle behind **Safety Extra-Low Voltage (SELV)** and **Protective Extra-Low Voltage (PELV)** systems, which are designed so that touch voltage stays below defined limits.

#### Environmental and Individual Factors

- Wet, humid, or conductive environments reduce resistance and increase risk.
- Metal enclosures, structural steel, and tools can provide good grounding paths.
- Pre-existing medical conditions, certain medications, and cardiac devices can increase vulnerability.
- Fatigue and rushing raise the likelihood of mistakes.

---

### Shock Mechanisms and Typical Paths

#### Direct Contact

The person touches a conductor that is normally energized. Examples: touching live terminals on a contactor or VFD input, probing a live panel with a bare finger or an uninsulated tool.

#### Indirect Contact

The person touches an exposed conductive part that has become energized because of a fault, for example a metal enclosure energized by damaged insulation. **Protective earthing (grounding)** and automatic disconnection by overcurrent or residual current devices mitigate this hazard.

#### Touch and Step Potential

When fault current flows into earth, voltage gradients form in the soil or floor surface. **Touch voltage** is the potential difference between an energized object and the point where a person's feet stand. **Step voltage** is the potential difference between a person's feet. These are principally concerns for outdoor substations and grounding systems but can be relevant in large industrial installations.

#### Capacitive and Inductive Effects

- **Stored charge**: capacitors, especially in VFD DC buses and power supplies, can hold hazardous voltage after the supply is disconnected.
- **Induced voltage**: long parallel conductors or nearby high-current circuits can induce voltages in de-energized conductors.
- **Back-feed**: control power transformers or external circuits (for example from a separately powered interlocked panel, UPS, or multiple supply sources) can energize circuits that appear isolated.

```mermaid
flowchart TD
    A[Source of Energy] --> B{Is Protective Device Effective?}
    B -- Yes --> C[Fault Cleared Quickly: Reduced Injury Risk]
    B -- No --> D[Prolonged Fault: High Risk]
    A --> E{Does Person Contact Energized Part?}
    E -- No --> F[No Shock]
    E -- Yes --> G{Is a Complete Circuit Formed?}
    G -- No --> H[No Current Flow Through Body]
    G -- Yes --> I[Current Flows Through Body]
    I --> J[Severity Depends on Magnitude, Path, Duration]
```

---

### Electrical Hazards Specific to PLC and Control Panel Work

| Location / Equipment | Hazard | Notes |
| --- | --- | --- |
| Main disconnect and incoming terminals | Line voltage remains live even when the disconnect is off | The supply side of a disconnect is energized unless upstream isolation is applied |
| Motor starters and contactors | Line and load terminals at motor voltage | Contacts can weld closed, so output may remain live after "stop" |
| VFD input, DC bus, and output | High-voltage DC bus with stored energy, high-frequency switched output | Wait for the discharge time specified by the manufacturer and verify with a meter |
| Control power transformer | Primary at line voltage, secondary at control voltage | Secondary back-feed can energize the primary |
| 24 VDC power supply | Primary side at mains voltage, output at low voltage | Primary terminals are hazardous even if the output is low voltage |
| PLC I/O terminals | Can carry 120/240 VAC for some AC I/O modules | Check module type and field wiring before assuming low voltage |
| Foreign-powered circuits | Circuits powered from a separate source, such as interlocks to other panels | Often color-coded, for example with distinct wire colors, but conventions vary by region |
| Batteries and UPS | Stored energy that remains after mains removal | UPS output may remain live |
| Heaters and resistive loads | Burn hazards from hot surfaces, plus live conductors | Allow cool-down time |
| Enclosure doors | Energized equipment behind the door | Door interlocks and covers reduce, but do not always eliminate, exposure |

#### Interlocked Panels and Multiple Sources

A panel may contain several power sources, for example the main supply, a UPS, and a separately powered circuit from another machine. De-energizing only the main disconnect does not necessarily make everything safe. A complete electrical isolation check requires identifying **all** energy sources and verifying zero energy.

#### Common Misconceptions

| Misconception | Reality |
| --- | --- |
| "It's only 24 V, so it can't hurt me" | The panel likely contains higher voltages nearby, and under wet conditions even low voltage can reach harmful levels |
| "The breaker is off, so the circuit is dead" | The breaker may be mislabeled, miswired, or the circuit may be fed from another source |
| "I've done this many times, so I don't need to test" | Familiarity breeds complacency, and conditions change between visits |
| "Current kills, so voltage doesn't matter" | Voltage determines how much current can flow through body resistance |
| "Rubber gloves make me completely safe" | Gloves must be rated, tested, and undamaged, and are one layer of protection, not a replacement for de-energizing |
| "DC isn't dangerous" | High-voltage DC (VFD bus, batteries, solar) can be lethal |

---

### Arc Flash and Arc Blast (Overview)

An **arc flash** is a rapid release of energy caused by an electrical arc between conductors or from a conductor to ground. It produces extremely high temperatures (arc temperatures can reach many thousands of degrees), intense light, pressure waves, molten metal, and toxic vapors. Arc flash events are a leading cause of severe burn injuries in electrical work. They can occur during switching, racking breakers, troubleshooting live equipment, or from dropped tools and loose conductors bridging live parts.

**Incident energy** is the heat energy delivered at a working distance, typically expressed in cal/cm². Under NFPA 70E in North America, the **arc flash boundary** is the distance at which incident energy equals 1.2 cal/cm², the onset of a second-degree burn on unprotected skin. Equipment is labeled with incident energy or PPE category information based on an arc flash risk assessment. The widely used calculation methods are defined in **IEEE 1584**, and their results depend on system voltage, available fault current, clearing time of the protective device, electrode configuration, enclosure dimensions, and working distance.

A simplified relationship that illustrates the main sensitivity is that incident energy rises with arcing current and with **clearing time**, and falls rapidly with distance:

$$E \propto \frac{I_{arc} \cdot t}{D^{x}}$$

where $E$ is incident energy, $I_{arc}$ is the arcing current, $t$ is the arc duration (protective device clearing time), $D$ is the working distance, and $x$ is a distance exponent that depends on equipment type. [Inference] This proportionality is illustrative only, and real calculations must use the full IEEE 1584 model or manufacturer and software tools.

**Key Points on Arc Flash**

- Faster protective device clearing reduces incident energy significantly.
- Arc flash risk is a primary reason to avoid working on energized equipment whenever possible.
- Arc-rated clothing and face protection are required where an arc flash hazard exists and energized work is justified.
- Arc flash studies and labeling are the responsibility of the facility, and technicians should read and respect equipment labels.

---

### Hazard Identification and Risk Assessment

#### Hierarchy of Controls Applied to Electrical Hazards

```mermaid
flowchart TD
    A[1. Elimination: De-energize and Lock Out] --> B[2. Substitution: Lower Voltage or Safer Equipment]
    B --> C[3. Engineering Controls: Guards, Barriers, Finger-Safe Terminals, RCDs]
    C --> D[4. Administrative Controls: Procedures, Training, Labels, Permits]
    D --> E[5. PPE: Insulated Gloves, Arc-Rated Clothing, Face Shields]
```

The most effective controls are at the top. PPE is the last line of defense and should not be relied upon as the primary protection.

| Control Level | Electrical Examples |
| --- | --- |
| Elimination | De-energize equipment, apply lockout/tagout, verify zero energy, and ground where required |
| Substitution | Use SELV/PELV circuits, lower control voltage, or use battery-powered test equipment where suitable |
| Engineering | Finger-safe terminal blocks, covers and barriers, interlocked doors, insulated enclosures, RCDs/GFCIs, current-limiting fuses, arc-resistant switchgear, remote racking |
| Administrative | Safe work procedures, energized work permits, labels, training, qualified-person requirements, two-person rule where required |
| PPE | Voltage-rated insulated gloves with leather protectors, arc-rated clothing, face shields or balaclavas, safety glasses, hearing protection, insulated tools, dielectric footwear where specified |

#### Pre-Task Risk Assessment Questions

1. What voltages, currents, and energy sources are present, including stored and foreign-powered sources?
2. Can the equipment be de-energized, and if not, why not?
3. What is the worst credible outcome (shock, arc flash, unexpected motion)?
4. What is the likelihood of an incident given the task, environment, and my competence?
5. What controls are in place, and what residual risk remains?
6. Who is qualified, and who must be present or notified?

A simple qualitative risk matrix helps to structure judgment:

| Likelihood \ Severity | Minor | Serious | Fatal |
| --- | --- | --- | --- |
| Unlikely | Low | Medium | High |
| Possible | Low | High | Very High |
| Likely | Medium | Very High | Very High |

Electrical shock and arc flash usually carry a **fatal** or **serious** severity classification, so even "unlikely" events call for rigorous controls.

---

### Qualified and Unqualified Persons

Most electrical safety frameworks distinguish between **qualified** persons, who have demonstrated skills and knowledge related to the equipment and the associated hazards, and **unqualified** persons, who do not. Definitions differ among jurisdictions, but the general principles include:

- A qualified person has received training on hazard recognition, safe work practices, and the specific equipment.
- Qualification is task- and equipment-specific, so a person qualified on a 24 VDC training rig is not automatically qualified for a 480 VAC motor control center.
- Unqualified persons should stay outside defined approach boundaries (in NFPA 70E terms, the limited approach boundary) unless escorted by a qualified person.

Approach boundaries, such as **limited approach**, **restricted approach**, and **prohibited approach** in NFPA 70E, define distances from exposed energized parts based on nominal system voltage. Consult the current edition of the standard for specific distances, because they are revised periodically.

---

### Protective Devices and Their Role in Shock Protection

| Device | Function | Shock-Related Role |
| --- | --- | --- |
| Fuse | Opens on overcurrent | Limits fault energy and duration |
| Circuit breaker | Opens on overcurrent or short circuit | Interrupts faults, but does not typically protect people from low-level shock currents |
| Residual current device (RCD) / GFCI | Trips when current imbalance (leakage to earth) exceeds threshold | Provides personnel protection, with typical personnel thresholds of about 5 to 30 mA depending on region and device class |
| Arc fault circuit interrupter (AFCI) | Detects arcing signatures | Fire prevention, primarily in building wiring |
| Insulation monitoring device (IMD) | Monitors insulation resistance in ungrounded (IT) systems | Warns of first earth faults |
| Safety relay / E-stop circuit | Removes hazardous power from machinery | Addresses machine hazards, not a substitute for electrical isolation |

A critical point: an **emergency stop** or safety function removes power from machine actuators for process safety, but it does **not** necessarily de-energize the panel's internal conductors. Never treat an E-stop as electrical isolation for maintenance.

#### Protective Earthing and Bonding

Earthing and equipotential bonding ensure that exposed conductive parts remain at or near the same potential and that a fault path of sufficiently low impedance exists to operate the protective device quickly. For automatic disconnection in a TN system, the standard condition is:

$$Z_s \times I_a \le U_0$$

where $Z_s$ is the earth fault loop impedance, $I_a$ is the current that causes the protective device to operate within the required time, and $U_0$ is the nominal voltage to earth.

**Example**

A 230 V circuit protected by a breaker that trips instantly at $I_a = 160$ A:

$$Z_{s,max} = \frac{U_0}{I_a} = \frac{230}{160} \approx 1.44\ \Omega$$

**Output**

The measured earth fault loop impedance must not exceed about 1.44 ohms for this protective device to meet the disconnection condition. Specific limits and times are set by the applicable wiring regulations and vary by region and system type.

---

### Safe Work Practices Overview

The foundational rule is to treat every conductor as energized until proven otherwise. The following are core principles. Chapters dedicated to lockout/tagout, PPE, and procedures cover them in detail.

#### Establishing an Electrically Safe Work Condition

A commonly used sequence (adapt to local procedures and standards):

1. Identify all sources of electrical energy, including control power, UPS, and foreign-powered circuits.
2. Obtain authorization and notify affected personnel.
3. Interrupt the load current and open the disconnecting device.
4. Visually verify the open position where possible.
5. Apply lockout/tagout devices.
6. Release or restrain stored energy (discharge capacitors, ground where required, block mechanical energy).
7. Verify absence of voltage using a properly rated tester (**live-dead-live** check: test the tester on a known live source, test the target, retest the tester).
8. Apply temporary protective grounds where there is a risk of back-feed or induction, if required by the procedure.
9. Proceed with work, and keep the lock on until the work is complete and all personnel are clear.

```mermaid
flowchart TD
    A[Plan Task and Identify Energy Sources] --> B[Notify and Obtain Authorization]
    B --> C[Shut Down and Open Disconnect]
    C --> D[Apply Lock and Tag]
    D --> E[Release Stored Energy]
    E --> F[Test Meter on Known Source]
    F --> G[Test Target for Absence of Voltage]
    G --> H[Retest Meter on Known Source]
    H --> I{Zero Voltage Confirmed?}
    I -- Yes --> J[Begin Work]
    I -- No --> K[Stop and Re-evaluate]
    K --> A
```

#### Working on or Near Energized Parts

Energized work is justified only where de-energizing introduces greater hazards or is infeasible (for example, certain diagnostics and testing). When it is unavoidable:

- Obtain an **energized work permit** where required.
- Use appropriate **insulated tools**, **PPE**, and barriers.
- Use a **second qualified person** where required or advisable.
- Keep one hand away from grounded surfaces where practical (the one-hand rule), and avoid wearing conductive jewelry.
- Prepare an emergency plan, including locating the nearest disconnect and first aid or AED equipment.

#### Test Equipment

Use test instruments rated for the voltage category (**CAT II, III, or IV**) and voltage level of the environment. In PLC panels, **CAT III** rated equipment is commonly recommended for distribution-level work, and CAT IV applies at the service entrance. Inspect leads and probes for damage before each use, and use fused leads. Never use a damaged or non-rated meter on mains circuits.

#### Housekeeping and Panel Practices

- Keep panel doors closed and secured when not being serviced.
- Install covers and barriers after work, and do not leave exposed terminals.
- Use finger-safe terminal blocks and label hazardous voltage terminals clearly.
- Segregate and label circuits by voltage level and source (for instance, foreign voltage warning labels).
- Avoid storing items inside enclosures.
- Replace damaged conductors and enclosures promptly, and tighten terminations to specified torque values to avoid overheating.

---

### Hazard Labels and Signs

| Label Type | Purpose |
| --- | --- |
| Danger / High Voltage | Indicates lethal voltage present |
| Warning: Arc Flash | Identifies arc flash hazard and typically lists incident energy or PPE category, boundary distance, and voltage |
| Foreign voltage warning | Indicates a circuit powered from a source other than the main disconnect |
| Multiple source warning | Alerts that more than one disconnect must be opened |
| Stored energy warning | Indicates capacitors or springs that retain energy (common on VFDs) |
| Qualified personnel only | Restricts access to enclosures |

Label formats and colors follow ANSI Z535, ISO 7010, IEC, or local regulations, which vary by country.

---

### Emergency Response to Electric Shock

Emergency procedures should be established and practiced before work begins. General guidance (follow the instructions of your organization and local emergency services):

1. **Do not touch the victim** while they may still be in contact with the energized source, because you could become a second victim.
2. **Remove power** if it can be done safely: open the disconnect, press the E-stop if it removes power to the hazard, or unplug the equipment.
3. If power cannot be turned off, separate the victim only with a dry, non-conductive object (for example a dry wooden pole or rope) while staying clear. For high-voltage situations, do not approach and wait for the utility or qualified rescuers.
4. **Call emergency services** immediately.
5. Check responsiveness, breathing, and pulse. If the victim is unresponsive and not breathing normally, start CPR and use an **AED** as soon as one is available.
6. Treat burns by covering them with clean, dry dressings. Do not apply ice or ointments.
7. Keep the victim still and warm, and monitor until help arrives.
8. **All electric shock victims require medical evaluation**, even if they appear well, because internal injuries and delayed cardiac rhythm problems can develop.

Facilities should locate AEDs, first aid kits, and emergency disconnects in known, accessible places, and workers should be trained in CPR and first aid.

[Inference] Survival rates for cardiac arrest decline with each minute without defibrillation, which is why early CPR and AED use are emphasized in electrical safety programs.

---

### Common Causes of Electrical Incidents

| Cause | Prevention |
| --- | --- |
| Working on energized equipment without necessity | Default to de-energized work, and require permits for exceptions |
| Failure to verify absence of voltage | Enforce live-dead-live testing |
| Incomplete lockout (missed energy sources) | Use panel-specific lockout procedures and energy source diagrams |
| Defective or improper tools and meters | Inspect before use and use correctly rated equipment |
| Removed or missing covers and barriers | Re-install and verify before re-energizing |
| Poor grounding or bonding | Inspect and test the grounding system periodically |
| Unqualified persons performing electrical work | Enforce qualification and supervision rules |
| Time pressure and complacency | Pre-job briefings, stop-work authority, and a culture that supports it |
| Poor documentation and unlabeled circuits | Maintain current schematics and clear labeling |
| Stored energy not released | Include discharge and verification steps in procedures |

---

### Applicable Standards and Regulations (Overview)

Requirements differ by country. Examples commonly referenced in industrial automation include:

| Standard / Regulation | Region | Scope |
| --- | --- | --- |
| NFPA 70E | United States | Electrical safety in the workplace, including approach boundaries, arc flash, PPE, and safe work condition |
| NFPA 70 (NEC) | United States | Installation requirements for electrical systems |
| NFPA 79 | United States | Electrical standard for industrial machinery |
| OSHA 29 CFR 1910 Subpart S and 1910.147 | United States | General electrical safety requirements and control of hazardous energy |
| CSA Z462 | Canada | Workplace electrical safety (aligned with NFPA 70E) |
| IEC 60204-1 | International | Electrical equipment of machines |
| IEC 60479-1 | International | Effects of current on human beings and livestock |
| IEC 61140 | International | Protection against electric shock, common aspects |
| IEC 60364 | International / Europe | Low-voltage electrical installations |
| EN 50110-1 | Europe | Operation of electrical installations |
| IEEE 1584 | International | Arc flash hazard calculation guide |
| IEEE 80 | International | Substation grounding |
| ISO 45001 | International | Occupational health and safety management systems |
| Local electrical codes (for example Philippine Electrical Code, PEC, and related occupational safety rules) | Country-specific | National installation and safety rules |

Edition years and requirements are updated regularly, so confirm the version in force in your jurisdiction.

---

### Practical Case Studies

#### Case 1: Live Terminals on a "Low-Voltage" PLC Panel

A technician troubleshooting a PLC input module assumes the whole panel is 24 VDC. The module is an AC input type wired to 120 VAC field devices. Touching the terminals with a wet hand creates a path to the grounded metal enclosure.

**Lessons**: verify the module type and voltage before work, test with a meter, use insulated tools, and de-energize if feasible. Treat unlabeled terminals as potentially live.

#### Case 2: VFD Capacitor Energy

A maintenance worker opens a VFD enclosure immediately after turning off the disconnect and touches the DC bus terminals. The capacitors retain several hundred volts.

**Lessons**: follow the manufacturer's discharge wait time (often several minutes) and measure the DC bus voltage with a rated meter before touching any internal part.

#### Case 3: Foreign-Powered Circuit

A technician isolates the main disconnect to replace a relay in a machine panel. The relay coil circuit is supplied from an adjacent machine's control panel and remains energized.

**Lessons**: identify all sources through drawings and labels, apply a documented lockout for each source, and verify zero voltage at the work location.

#### Case 4: Contactor Welded Closed

A contactor appears "off" in the PLC but its contacts have welded closed, leaving the motor terminals live even though the output is deactivated.

**Lessons**: never rely on PLC output states as an indication of isolation. Isolation is always achieved with a physical disconnect and verified by testing.

---

### Quick Reference: Safe Habits Checklist

- Assume all conductors are live until verified otherwise.
- Never rely on PLC outputs, HMI buttons, or E-stops as electrical isolation.
- De-energize, lock out, tag out, release stored energy, and test before touching.
- Use correctly rated meters and tools in good condition.
- Keep one hand free and avoid conductive jewelry where practical.
- Keep the work area dry, tidy, and well lit.
- Know the location of disconnects, AEDs, and emergency contacts.
- Do not work alone on energized or high-hazard tasks.
- Stop and ask if you are uncertain, and stop work if conditions change.
- Replace covers and barriers before re-energizing.

---

**Conclusion**

Electric shock and related hazards result from the interaction of voltage, resistance, current path, and duration, and the consequences range from a mild tingle to fatal cardiac arrest or severe arc flash burns. PLC and control panel work often mixes low-voltage logic with mains-voltage power circuits, stored energy, and foreign-powered sources, so a low-voltage mindset is not enough. The reliable protection is a disciplined approach: identify hazards, eliminate them by establishing an electrically safe work condition, verify through testing, and use engineering controls, procedures, and PPE as layered defenses. Safety standards and local regulations govern specific requirements, and workers should be trained and authorized for the tasks they perform.

**Related Topics**

- Lockout/Tagout (LOTO) procedures and energy isolation
- Arc flash risk assessment and incident energy labeling
- Electrical PPE selection, inspection, and care
- Grounding, bonding, and earthing system fundamentals
- Test instrument categories and verification procedures
- Approach boundaries and qualified person requirements
- Safe work procedures for control panel troubleshooting
- VFD safety and stored energy discharge
- Residual current protection and ground-fault protection
- Emergency response, first aid, CPR, and AED use
- Machine safeguarding and functional safety interfaces
- Electrical risk assessment methods and permits to work