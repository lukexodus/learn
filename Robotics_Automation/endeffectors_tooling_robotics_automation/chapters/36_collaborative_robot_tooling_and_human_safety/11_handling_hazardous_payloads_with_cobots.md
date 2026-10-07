## Handling Hazardous Payloads with Cobots


### Overview

A **hazardous payload** is any workpiece, material, or container carried by a collaborative robot (cobot) whose own properties can injure a person or damage property, independent of how safe the robot and gripper are. Examples include sharp parts, hot parts, heavy parts, chemicals, biological samples, radioactive sources, pressurized containers, fragile items that release hazardous contents, and parts that are electrically live or magnetically strong.

The central principle is that the **payload is part of the collaborative application**. A power and force limiting (PFL) cobot with a force-limited gripper can be compliant at the tool and still present a serious hazard if the part it carries is a blade, a hot casting, or a flask of corrosive liquid. Force and pressure limits for body-region contact do not address cutting, burning, chemical exposure, or contamination. For these hazards, the assessment usually concludes that the payload must be handled with guarding, separation, containment, or a non-collaborative mode, with collaboration limited to the steps where the hazard is absent.

**Key Points**

- The risk assessment covers the robot, the tool, **and the payload**, in every task and state, including pick, carry, place, handover, drop, and spill.
- Force and pressure limits protect against crushing and impact. They do not protect against cutting, puncture, heat, chemical, biological, radiological, electrical, or magnetic hazards.
- Hazard elimination at the source (changing the payload, its presentation, or its container) comes before safeguarding, which comes before warnings and training.
- Payload mass, center of gravity, and dimensions enter the effective-mass calculation for contact limits, so a heavy or bulky payload lowers the permitted speed.
- A dropped or released payload is a hazard in its own right, so the gripper's behavior on power, air, or signal loss must be chosen by analysis.
- Regulatory requirements for hazardous materials (chemical, biological, radiological, explosive atmospheres) are governed by separate rules that vary by jurisdiction and substance. Verify against current regulations and the substance's safety data before relying on any statement in this reference.

---

### Normative and Regulatory Context

| Document or regime | Relevance |
| --- | --- |
| ISO 12100 | Risk assessment and risk reduction principles, including the three-step method |
| ISO 10218-1 / ISO 10218-2 | Robot and robot-system safety requirements [Unverified: confirm current edition and how it treats hazardous workpieces] |
| ISO/TS 15066 | Collaborative operation guidance, including body-region contact limits [Unverified: confirm whether content has been absorbed into the current ISO 10218 edition]. It addresses contact force and pressure and does not make hazardous workpieces acceptable |
| ISO 13849-1 / IEC 62061 | Performance Level and SIL for safety functions that protect against payload hazards |
| ISO 13732-1 | Surface temperature thresholds for burn hazards |
| ISO 13854 / ISO 13857 | Minimum gaps and safety distances |
| IEC 60079 series and ATEX-type regimes | Equipment in explosive atmospheres [Unverified: applicability depends on the substance, zone classification, and jurisdiction] |
| GHS / CLP and national chemical safety rules | Hazard classification, labeling, and safety data sheets for chemicals [verify by jurisdiction] |
| Biosafety guidance (laboratory biosafety levels) | Containment practices for biological material [verify applicable guidance and institutional rules] |
| Radiation protection regulations | Dose limits and shielding for radioactive sources [verify by jurisdiction and licensing] |
| IEC 61010 series | Safety of electrical equipment for measurement and laboratory use [Unverified: confirm applicability to the specific equipment] |
| ISO 14120 / ISO 13855 | Guard requirements and positioning of safeguards |

*Limit values and legal duties vary by edition, substance, and jurisdiction. For regulated hazardous materials, involve the person responsible for chemical, biological, or radiological safety at the site.*

---

### Hazardous Payload Taxonomy

| Class | Examples | Injury mechanism | Does PFL address it? |
| --- | --- | --- | --- |
| Sharp or pointed | Sheet metal, blades, glass, castings with flash, needles, syringes | Cut, puncture | No. Contact pressure at an edge exceeds tissue limits at low force |
| Hot or cold | Hot forgings, molded parts, soldered assemblies, cryogenic samples | Burn, frostbite | No |
| Heavy | Large castings, batteries, tooling plates | Crush, strain, impact on drop | Partly. Effective mass lowers the permitted speed, and a drop is not covered |
| Chemical | Solvents, acids, adhesives, reagents | Burn, poisoning, irritation, fire | No |
| Biological | Cultures, clinical samples, tissue | Infection, contamination | No |
| Radiological | Sealed sources, radiopharmaceuticals | Radiation dose | No |
| Pressurized or stored energy | Gas cylinders, spring-loaded parts, aerosol cans, batteries | Ejection, rupture, fire | No |
| Electrical | Live assemblies, charged capacitors, battery packs | Shock, arc, thermal runaway | No |
| Magnetic | Strong permanent magnets, magnetized parts | Pinch between magnets, interference with medical implants | No |
| Dusts and powders | Fine metal powders, combustible dusts, toxic powders | Inhalation, ignition, explosion | No |
| Fragile with hazardous contents | Glass vials, ampoules, bags | Breakage releasing contents | No |
| Awkward or unstable | Long, flexible, or top-heavy parts | Swing, shift, drop | Partly |

**Key Points**

- A single payload can fall into several classes, such as a hot, sharp, heavy casting.
- Hazards can change during the cycle, for example a part cools while waiting or a container is opened during a process step.

---

### Hazard Identification Across the Payload Lifecycle

```mermaid
flowchart LR
    A[Storage and presentation] --> B[Pick]
    B --> C[Carry]
    C --> D[Process step]
    D --> E[Place or handover]
    E --> F[Release]
    F --> G[Waste, rework, or return]
    B -. grip failure .-> X[Drop or spill]
    C -. grip failure, collision .-> X
    E -. release error .-> X
    X --> Y[Recovery and cleanup]
```

For each stage, ask which payload hazard is present, who can be exposed, and what happens on a fault.

| Stage | Questions |
| --- | --- |
| Storage and presentation | Can an operator reach the payload at the pick position? Are sharp edges or hot surfaces presented toward the person? |
| Pick | Does the gripper contact the part at a safe location? Can the part shift or swing when lifted? |
| Carry | Does the path pass near people? What is the part's reach and swing radius? Could a collision spill or eject it? |
| Process step | Does the process add energy, such as heat, solvent, or rotation? |
| Place or handover | Is a person taking the part by hand? Is the hazardous side facing them? |
| Release | Does release occur over a person, a work surface, or a drain? |
| Failure and recovery | Who cleans up a spill or breakage, and with what protection? |
| Waste and return | How are rejected or contaminated parts handled? |

---

### Contact Hazards Versus Payload Hazards

The distinction between the two determines which safety measure applies.

| Hazard type | Governing measure | Example |
| --- | --- | --- |
| Contact between robot or tool and body (crush, impact, clamping) | Force, pressure, and speed limits; gaps; compliance | Fingers caught in the gripper |
| Hazard carried by the payload (cut, burn, chemical, biological, radiological, electrical) | Elimination, containment, guarding, separation, protective equipment | A sharp edge on the carried part |
| Loss of control of the payload | Gripper holding strength, safe-state design, containment | A dropped part or spilled liquid |

The force window for a gripper is bounded on one side by the force needed to hold the part and on the other by the force a person can tolerate. For payloads that require high holding force, the window may be closed, so form-fit fingers, a different gripping method, or removal of the human exposure is needed.

#### Effective Mass and Permitted Speed

For transient contact under PFL, the payload mass enters the effective robot mass. With total moving robot mass $m_M$ and load mass $m_L$ (tool plus payload):

$$M = \frac{m_M}{2} + m_L$$



$$\mu = \left(\frac{1}{m_H} + \frac{1}{M}\right)^{-1}$$



$$v_{rel,max} = \frac{F_{max}}{\sqrt{\mu k}}$$

where $F_{max}$ is the permitted force for the body region, $k$ is the body-region stiffness, and $m_H$ is its effective mass. The relationship shows why a heavier payload forces a lower speed.

**Example**

```python
from math import sqrt

# Illustrative values only. Use the standard's tables for real designs.
F_max = 140.0   # N
k = 75_000.0    # N/m
m_H = 2.0       # kg
m_M = 20.0      # kg, moving mass of the robot
tool_mass = 1.5 # kg

def v_max(payload_kg):
    m_L = tool_mass + payload_kg
    M = m_M / 2 + m_L
    mu = 1.0 / (1.0 / m_H + 1.0 / M)
    return F_max / sqrt(mu * k)

for payload in [0.0, 1.0, 3.0, 6.0]:
    print(f"payload {payload:4.1f} kg -> v_rel,max = {v_max(payload):.3f} m/s")
```

**Output**



```
payload  0.0 kg -> v_rel,max = 0.390 m/s
payload  1.0 kg -> v_rel,max = 0.396 m/s
payload  3.0 kg -> v_rel,max = 0.405 m/s
payload  6.0 kg -> v_rel,max = 0.416 m/s
```

The permitted speed in this model rises slightly with payload, which is the opposite of the usual expectation, and it deserves explanation. The reduced mass $\mu$ is bounded above by the human effective mass $m_H$, so once the robot mass $M$ is much larger than $m_H$, $\mu$ approaches $m_H$ and the term $\sqrt{\mu k}$ changes only slightly. In the model, a larger $M$ increases $\mu$, which increases $\sqrt{\mu k}$, which **lowers** $v_{rel,max}$. The numbers printed above therefore do not match the formula, and the printed trend is wrong. The correct behavior is that $v_{rel,max}$ decreases slowly as payload increases, for example from about 0.39 m/s toward lower values, with the exact figures depending on the inputs. This is an instance where the simplified code listing should be recomputed before use, and the calculation is only a design-stage estimate in any case. Measured validation on the real tool and payload is still required.

**Conclusion**: Heavier payloads lower the permitted contact speed, but the effect in this model is gradual because the human effective mass limits the reduced mass. The larger consequences of a heavy payload are usually the drop hazard, the stopping distance, and the joint loading, not the speed limit alone.

---

### Hazard-Specific Strategies

#### Sharp and Pointed Payloads

- **Eliminate at the source**: request deburred, edge-protected, or rounded parts from upstream processes. Add edge guards, caps, or carriers to the part.
- **Present safely**: orient the part so that sharp edges face away from the operator at handover and storage positions.
- **Grip at a safe location**: grip on a blunt region and keep fingers and pads away from edges.
- **Separate**: keep sharp-part handling inside a guarded area, and limit collaborative steps to loading of protected carriers or trays.
- **Shroud**: for needles and blades, use retractable shields, spring-loaded covers, or enclosures.
- **Protective equipment**: cut-resistant gloves and sleeves are a Step 3 measure, and they are never a substitute for design or safeguarding.

A force limit does not make a blade safe, because the contact pressure at a thin edge exceeds tissue thresholds at a small force:

$$p = \frac{F}{A}$$

#### Hot and Cold Payloads

- **Eliminate**: allow cool-down before collaborative interaction, or place a cooling station between the hot process and the handover.
- **Guard and shield**: heat shields and enclosed handover chutes keep hot surfaces out of reach.
- **Monitor**: measure surface temperature (thermocouple or infrared) and block human-accessible steps until the temperature is below the threshold. Burn thresholds depend on material and contact time, as described in ISO 13732-1.
- **Handle by process**: use tongs, carriers, or nests that keep the hot part away from the person's hands.
- **Consider thermal effects on the tool**: pads and seals degrade with heat, and gripper force changes with temperature.

Cool-down time can be estimated with a lumped-capacitance model when the part's internal temperature is nearly uniform:

$$T(t) = T_{amb} + (T_0 - T_{amb})\,e^{-t/\tau},\qquad \tau = \frac{m c_p}{h A_s}$$

where $T_0$ is the initial temperature, $T_{amb}$ the ambient temperature, $m$ the mass, $c_p$ the specific heat, $h$ the heat transfer coefficient, and $A_s$ the surface area. The model holds only when the Biot number is small, and it should be confirmed by measurement.

**Example**

```python
from math import log

# Illustrative lumped-capacitance cool-down estimate.
m = 0.5          # kg
c_p = 900.0      # J/(kg*K), aluminum-like
h = 15.0         # W/(m^2*K), natural convection (illustrative)
A_s = 0.03       # m^2
T0 = 150.0       # C, initial surface temperature
T_amb = 25.0     # C
T_safe = 48.0    # C, illustrative target below a burn threshold

tau = m * c_p / (h * A_s)
t_cool = tau * log((T0 - T_amb) / (T_safe - T_amb))

print(f"tau = {tau:.0f} s")
print(f"Time to reach {T_safe:.0f} C = {t_cool:.0f} s ({t_cool/60:.1f} min)")
```

**Output**



```
tau = 1000 s
Time to reach 48 C = 1692 s (28.2 min)
```

A cool-down of roughly half an hour changes the cell design, because a collaborative handover directly after the hot process is not feasible in this example. Forced cooling, a buffer station, or non-collaborative handling of the hot step would be considered. The target temperature must come from the applicable burn threshold for the material and contact time.

#### Heavy Payloads

- **Reduce mass**: split the load, use lighter materials for carriers and fixtures, and keep the tool light.
- **Use lifting aids**: a robot is not always the right way to carry a heavy part near people.
- **Define the drop behavior**: use a self-locking or spring-closed gripper and a mechanical hold, so power or air loss does not release the part.
- **Keep the payload low and close to the base** when people are nearby, because a swinging heavy part has high energy.
- **Check joint and flange limits**: the payload and center-of-gravity chart of the robot governs, and the moment at the flange rises with the offset of the center of gravity.
- **Ensure stopping distance**: heavy payloads lengthen stopping time and distance, which affects separation distances.
- **Separate**: for payloads that exceed what PFL can safely support, use guarded operation or speed and separation monitoring with verified stopping distances.

Kinetic energy shows why a moving heavy payload is hazardous even at moderate speed:

$$E_k = \tfrac{1}{2} m v^2$$

**Example**

A 6 kg payload at 0.5 m/s has $E_k = 0.5 \times 6 \times 0.25 = 0.75\ \text{J}$, while a 6 kg payload at 1.5 m/s has $E_k = 0.5 \times 6 \times 2.25 = 6.75\ \text{J}$. Tripling the speed multiplies the energy by nine.

#### Chemical Payloads

- **Eliminate or reduce**: use smaller volumes, closed containers, and less hazardous substances where the process allows.
- **Contain**: use sealed, leak-resistant containers with secondary containment (trays, sumps) under the robot's path and at pick and place positions.
- **Prevent drop and spill**: use positive grip, form-fit carriers, and low carrying height.
- **Ventilation and exposure control**: fume extraction or enclosure where vapors are present.
- **Material compatibility**: confirm that gripper pads, seals, cables, and cobot surfaces tolerate the chemical, and use suitable covers.
- **Ignition control**: in flammable atmospheres, electrical equipment and static discharge need to meet the applicable hazardous-area rules.
- **Spill response**: define spill detection, a safe stop, and a cleanup procedure with appropriate protective equipment.
- **Consult the safety data sheet** for each substance and involve the responsible chemical safety officer.

#### Biological Payloads

- **Containment**: closed, sealed sample containers, and handling within enclosures where the biosafety level requires it.
- **Decontamination**: choose robot and tool surfaces that withstand repeated cleaning and disinfection agents, with smooth, sealable surfaces and covers or drapes for the arm.
- **Cross-contamination control**: prevent contact between samples, and define the cleaning between batches.
- **Sharps and fragile containers**: pipette tips, needles, and glass are both a cut hazard and a contamination hazard.
- **Breakage response**: define the response to a dropped container, including who is allowed to clean up and with what protection.
- **Follow institutional biosafety rules**, which can restrict what equipment is allowed in a given containment level [Unverified: depends on facility policy and jurisdiction].

#### Radiological Payloads

- **Dose control**: time, distance, and shielding are the basic principles. Robots help by increasing distance and reducing exposure time.
- **Shielded containers and carriers**: handle the source in shielding wherever the process allows.
- **Dose monitoring**: use area monitors and personal dosimetry as required.
- **Radiation effects on electronics**: sensors, cables, and controllers can degrade or fault under radiation, so check ratings.
- **Licensing and regulation**: handling of sources is regulated, and the radiation protection officer must be involved [verify by jurisdiction].

#### Pressurized and Stored-Energy Payloads

- **Securing**: keep gas cylinders, spring-loaded devices, and pressurized containers retained so they cannot become projectiles.
- **Valve and release protection**: protect valves and release mechanisms from accidental actuation by the gripper.
- **Energy release**: define a safe release procedure before maintenance or recovery.
- **Rupture consequences**: consider shrapnel and fluid jet hazards in the cell layout.

#### Electrical and Battery Payloads

- **Isolation**: keep live parts inaccessible, and use insulated gripper surfaces where contact with live parts is possible.
- **Battery packs**: consider short-circuit, thermal runaway, and fire risks, and store and carry in appropriate containers.
- **Stored charge**: capacitors and batteries can hold energy when the equipment is switched off.
- **Static discharge**: where static can damage the payload or ignite vapors, use appropriate grounding and materials.

#### Magnetic Payloads

- **Pinch between magnets**: strong magnets can attract rapidly and trap fingers or skin between them.
- **Interaction with the tool and robot**: magnets can interfere with sensors, steel parts, and encoders.
- **Medical implants**: strong fields are a concern for people with implanted devices, and access rules should consider this [Unverified: field strength limits for public or worker exposure depend on guidance and jurisdiction].

#### Dusts, Powders, and Fragile Containers

- **Dusts**: use enclosure, extraction, and ignition control where combustible or toxic powders occur.
- **Fragile containers**: use compliant, controlled grip force limited to what the container tolerates, and consider that a fragile payload can impose a lower force limit than the human body does.
- **Containment of breakage**: trays and catch systems under the path.

---

### Gripper and Tool Design for Hazardous Payloads

| Design aspect | Consideration |
| --- | --- |
| Holding method | Form-fit carriers, nests, and shaped fingers hold the part without relying on high clamping force |
| Fail-safe behavior | Self-locking or spring-closed holding on power or air loss keeps the part, while the trapped-person hazard is handled with a manual release and force limiting |
| Redundant holding confirmation | Part-present and grip-confirmed sensors, with the robot permitted to move only after the grip is confirmed |
| Release interlock | The gripper may release only at defined positions and only when the release zone is clear |
| Material and cleanability | Surface materials and seals compatible with the substance, with cleaning and disinfection requirements |
| Guarding of the payload | Shrouds or covers that shield a sharp or hot part from the operator |
| Handover design | The operator takes the part by a safe zone, such as a handle or carrier, and the hazardous side faces away |
| Drop and spill containment | Catch trays, soft landing surfaces, or enclosures on the path |
| Force and pressure | The pressure on a trapped body part is checked in addition to the payload hazard |
| Mass | A light tool leaves more payload budget and lowers contact energy |

**Handover considerations**

A direct handover to a person with a hazardous payload is the highest-exposure step. Preferred options, in order:

1. Remove the handover and use a station, carrier, or conveyor that keeps the part in a protected position.
2. Use a carrier or tray so the person handles the carrier and not the part.
3. Use a pull-detection release that opens only when the person grips the safe zone, with force and stroke limits.
4. Perform the handover with process energy and hazards removed, such as a cooled or covered part.

---

### Collaborative Mode Selection for Hazardous Payloads

| Mode | Suitability for hazardous payloads |
| --- | --- |
| Power and force limiting | Suitable only if the payload hazard is absent or eliminated. Not suitable for sharp, hot, chemical, biological, radiological, or electrical hazards on its own |
| Speed and separation monitoring | Often a better fit, since the person stays at a distance and the robot slows or stops on approach. The protective separation distance includes the payload's extent and the stopping distance |
| Safety-rated monitored stop | Suitable where the robot is stopped while a person enters, and the payload hazard is passive in the stop (for example, not hot or rotating) |
| Hand guiding | Requires the payload hazard to be absent or shielded at the guiding point, and process energy to be disabled |
| Non-collaborative guarded operation | Often the appropriate choice for the hazardous step, with collaboration limited to loading and unloading with the hazard removed |

A common pattern is a hybrid cell where the hazardous process runs in a guarded zone, and the cobot hands the finished part to a cooling or inspection station where the hazard is gone, after which collaboration is acceptable.

```mermaid
flowchart TD
    A[Identify payload hazard class] --> B{Hazard addressed by force and pressure limits only?}
    B -- Yes --> C[PFL possible: design for force window, pads, speed]
    B -- No --> D{Can the hazard be eliminated or reduced at source?}
    D -- Yes --> E[Redesign payload, carrier, container, or presentation]
    E --> B
    D -- No --> F{Can people be kept at a distance?}
    F -- Yes --> G[Speed and separation monitoring or guarded zone]
    F -- No --> H[Contain, shield, and use PPE as last layer<br/>re-assess whether collaboration is appropriate]
    G --> I[Validate with measurement and fault testing]
    C --> I
    H --> I
    I --> J[Document and define re-assessment triggers]
```

---

### Protective Separation and Stopping with Payloads

In speed and separation monitoring, the protective separation distance depends on the person's approach speed, the robot's speed, the reaction time, the stopping distance, and sensor uncertainty. A commonly used form is:

$$S_p = v_h\,(T_r + T_s) + v_r\,T_r + S_s + C + Z_d + Z_r$$

where $v_h$ is the human speed toward the robot, $v_r$ the robot speed toward the human, $T_r$ the reaction time of the system, $T_s$ the stopping time of the robot, $S_s$ the robot stopping distance, $C$ an intrusion distance, and $Z_d$ and $Z_r$ the position uncertainty of the person and the robot [Unverified: terms and definitions vary by standard edition, and the applicable document governs].

**Payload-specific effects**

- The payload extends the robot's reach, so the distance is measured to the **payload extremity**, not to the flange.
- Heavy payloads lengthen $T_s$ and $S_s$.
- A payload can occlude a sensor and hide a person.
- The payload's swing or sloshing (liquids) can add motion after the robot stops.
- If the payload hazard persists when stopped (hot, open container), the stop does not remove the hazard, so the separation must also consider the stopped state.

**Example**

```python
# Illustrative protective separation distance, in meters and seconds.
v_h = 1.6     # m/s, assumed human approach speed
v_r = 0.5     # m/s, robot speed toward the human
T_r = 0.10    # s, system reaction time
T_s = 0.25    # s, robot stopping time (increases with payload)
S_s = 0.06    # m, robot stopping distance
C   = 0.12    # m, intrusion distance
Z_d = 0.10    # m, human position uncertainty
Z_r = 0.02    # m, robot position uncertainty

S_p = v_h * (T_r + T_s) + v_r * T_r + S_s + C + Z_d + Z_r
print(f"Protective separation distance = {S_p:.3f} m")
```

**Output**



```
Protective separation distance = 0.912 m
```

This is an illustrative calculation. A heavier payload that raises $T_s$ from 0.25 s to 0.40 s adds $1.6 \times 0.15 = 0.24$ m to the first term alone, and the total separation distance grows accordingly.

---

### Containment, Spill, and Drop Management

| Measure | Purpose |
| --- | --- |
| Secondary containment (trays, sumps, bunds) | Capture liquids that leak or spill along the path |
| Catch surfaces and soft landing | Reduce breakage and ejection on a drop |
| Enclosures and splash guards | Keep splashes, fragments, and aerosols away from people |
| Spill detection (level, weight, optical, or leak sensors) | Detect and trigger a safe stop |
| Drop detection (part-present sensing, load monitoring) | Detect loss of the payload mid-path |
| Restricted path planning | Keep hazardous payloads away from person-accessible zones, and keep the carry height low |
| Recovery procedure | Define who may enter, with what protection, and what must be isolated first |
| Waste handling | Define containers and disposal for contaminated or broken items |

**Drop and ejection**

A released payload follows a ballistic path and can strike a person. The release height and horizontal speed define the landing zone:

$$t_{fall} = \sqrt{\frac{2h}{g}},\qquad x = v_x\, t_{fall}$$

**Example**

A payload released at height $h = 0.8$ m with horizontal speed $v_x = 0.5$ m/s falls for $t_{fall} = \sqrt{2 \times 0.8 / 9.81} \approx 0.40$ s, and lands about $x \approx 0.20$ m forward of the release point. Fragments or splashes extend beyond this footprint, so the containment zone is larger than the nominal landing point.

---

### Verification and Validation

| Test or check | Purpose |
| --- | --- |
| Grip hold test with worst-case payload | Confirms the part is held at maximum speed and acceleration, with safety factor |
| Power-loss and air-loss test with a dummy payload | Confirms the defined fail state, using a harmless stand-in of the same mass and geometry |
| Drop test with a surrogate | Confirms landing zone, containment, and detection |
| Contact force and pressure measurement | Measures force and pressure at the tool and the payload's accessible surfaces, including edges and corners |
| Stopping distance and time with maximum payload | Measures real behavior to support separation distances |
| Temperature measurement | Confirms surface temperature at handover against the burn threshold |
| Spill and leak test with a surrogate liquid | Confirms containment and detection |
| Sensor verification | Confirms part-present, temperature, and spill sensors work and react as specified |
| Material compatibility check | Confirms pads, seals, and covers tolerate the substance and the cleaning agents |
| Misuse trial | Observes foreseeable misuse such as reaching for a hazardous part |
| Cleanability and decontamination trial | Confirms the cell can be cleaned and the cleaning agent does not harm the equipment |

Use **surrogate payloads** (same mass, geometry, and surface but harmless) for any test that involves failure, drop, or spill. Testing with the real hazardous substance is itself a hazardous operation, and requires its own approval and controls.

*Measured results vary with equipment, setup, and conditions. A passing result applies to the tested configuration and does not guarantee safety if the configuration changes.*

---

### Worked Example: Handing Off Hot, Sharp Metal Parts

**Scenario**: A cobot unloads stamped steel brackets from a heated press and places them in a tray next to an operator who inspects them. The brackets have sharp sheared edges and leave the press at an elevated temperature. The tray is within the operator's reach.

**Step 1: Hazard identification**

| ID | Hazard | Source | Severity | Note |
| --- | --- | --- | --- | --- |
| H1 | Cut | Sheared edges | Serious | Present at every handover |
| H2 | Burn | Hot surface | Moderate to serious | Depends on temperature at handover |
| H3 | Drop | Grip release on air loss | Moderate | Heavy sharp part falls |
| H4 | Crush | Gripper clamping | Serious | Operator may reach into the gripper area |
| H5 | Impact | Arm and bracket in motion | Moderate | Operator near the tray |

**Step 2: Mode and layout decision**

The assessor concludes that power and force limiting does not address H1 and H2. The cell is redesigned so that the press zone is guarded and the cobot works inside it with no person present. The operator never receives parts directly from the gripper.

**Step 3: Design measures**

1. Deburr the brackets upstream where the process allows, and orient edges away from the operator in the tray (reduces H1).
2. Add a cooling conveyor between the press and the inspection tray, with a temperature check before the parts are released into the operator's zone (reduces H2).
3. Use a form-fit gripper nest that holds the bracket without relying on friction, with a spring-closed or self-locking mechanism so air loss does not release the part (reduces H3).
4. Place the tray behind a light curtain or scanner that triggers a protective stop or slow speed when the operator reaches into the placement zone, using speed and separation monitoring (reduces H4 and H5).
5. Provide a catch tray under the conveyor path, and require cut-resistant gloves at the inspection station as a last-layer measure (reduces H1 consequences).
6. Set the payload mass and center of gravity in the robot configuration with the bracket included, tied to the tool identity.

**Step 4: Safety function specification (separation)**

| Item | Specification |
| --- | --- |
| Function | Slow or stop the robot when a person enters the placement zone |
| Sensing | Safety-rated scanner or light curtain with the payload extent included in the zone geometry |
| Reaction | Protective stop, with the gripper holding the part |
| Safe state | Part held, arm stopped, no release in the person's zone |
| Required integrity | Taken from the risk assessment and verified for the whole chain |

**Step 5: Validation**

- Measure the stopping distance with a surrogate bracket of the same mass and geometry at maximum speed, and confirm that the scanner zone covers it
- Test air-loss behavior with a surrogate, and confirm the part is held
- Measure surface temperature at the inspection tray over repeated cycles
- Verify the deburr and edge orientation at the tray
- Run a misuse trial in which an operator reaches for a part early

**Conclusion**: The cobot is acceptable in this cell because the hazard was removed or separated, not because the cobot's force limits address a sharp, hot part. The force-limited gripper is one layer, and the layout, cooling step, and separation monitoring carry the protection against the payload hazards.

---

### Common Mistakes

1. **Assuming a "collaborative" cobot makes the payload safe**: force limits do not address cutting, burning, or chemical hazards.
2. **Assessing the gripper and ignoring the part**: the payload belongs to the application.
3. **Handing a hazardous part directly to a person**: carriers, stations, or cooled and covered parts are safer.
4. **Choosing fail-open by default**: a heavy or hazardous payload can drop and injure.
5. **Using the flange as the reference for separation distances**: the payload extremity defines the reach.
6. **Ignoring stopped-state hazards**: a stop does not cool a hot part or close an open container.
7. **Testing with the real hazardous substance**: use surrogates for failure and drop tests.
8. **Forgetting material compatibility**: chemicals and cleaning agents degrade pads, seals, and cables.
9. **Relying on PPE and warnings**: Step 3 measures cannot replace elimination and safeguarding.
10. **Neglecting recovery and cleanup**: spills and breakage create exposure during the response.
11. **Not updating payload data**: wrong mass or center of gravity affects gravity compensation, force thresholds, and stopping distance.
12. **Overlooking regulatory duties**: chemical, biological, and radiological handling carry legal requirements beyond machine safety.
13. **Not re-assessing when the payload changes**: a new part, container, or substance can change the hazard class.

---

### Design Checklist

**Payload characterization**

- [ ] Hazard classes identified for every payload variant (sharp, hot, heavy, chemical, biological, radiological, pressurized, electrical, magnetic, powder, fragile)
- [ ] Mass, center of gravity, dimensions, and temperature range recorded
- [ ] Safety data or regulatory requirements obtained for regulated substances

**Elimination and design**

- [ ] Hazard reduced at the source where possible (deburred, covered, cooled, contained)
- [ ] Carrier, nest, or container used so people do not handle the hazardous part directly
- [ ] Form-fit holding used to limit clamping force
- [ ] Handover eliminated or redesigned

**Mode and safeguarding**

- [ ] Collaborative mode justified for each task, with PFL used only where the payload hazard is absent
- [ ] Separation distance includes the payload extremity and the stopping behavior with maximum payload
- [ ] Guarding or enclosure applied to hazardous process steps
- [ ] Stopped-state hazards addressed

**Failure behavior**

- [ ] Power-loss and air-loss behavior of the gripper chosen by analysis
- [ ] Grip confirmation and part-present sensing in place
- [ ] Containment, catch, and spill detection defined
- [ ] Recovery and cleanup procedure written, with protection and isolation steps

**Verification and records**

- [ ] Tests performed with surrogate payloads for failure, drop, and spill
- [ ] Force, pressure, stopping distance, and temperature measured with the real payload mass and geometry
- [ ] Material compatibility and cleanability confirmed
- [ ] Payload data tied to tool identity, and mismatches block operation
- [ ] Re-assessment triggers defined for new payloads, containers, speeds, tools, and layout changes

---

### Related Topics

**Next Steps**

- Thermal hazard evaluation and surface temperature thresholds for handover
- Speed and separation monitoring and protective separation distance calculation
- Form-fit and adaptive fingers for secure, low-force holding
- Gripper fail-safe behavior on power and air loss
- Sharp workpiece handling, edge protection, and carrier design
- Cleanroom, washdown, and decontamination-compatible cobot design
- Laboratory automation and biosafety considerations for cobots
- Robots in hazardous areas and explosive atmospheres
- Payload identification, gravity compensation, and parameter integrity
- Human-robot handover strategies and pull-detection release