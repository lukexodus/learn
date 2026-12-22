## Safety Mats, Edge Sensors, and Two Hand Controls


### Overview

Safety mats, safety edges (edge sensors), and two-hand control devices are three distinct families of protective equipment used in machine safeguarding. Each one reduces risk through a different mechanism:

- **Pressure-sensitive safety mats** detect a person standing or stepping on a defined floor area and issue a stop command.
- **Pressure-sensitive safety edges, bumpers, and bars** detect contact with a person at a moving or sharp machine edge and issue a stop (and often a reversal) command.
- **Two-hand control devices** require both hands of the operator to be engaged at actuators placed away from the hazard, which keeps the hands out of the danger zone for the duration of the hazardous motion.

All three are **protective devices**, not guards. They do not prevent access physically. They detect or control the operator's position and rely on the machine stopping (or not starting) in time. They therefore depend on a correctly calculated **safety distance**, a validated **stopping time**, and a safety-rated control chain (safety relay or safety PLC). In a PLC-based system, their signals are wired to **safety-rated inputs**, and non-safety status is mirrored to the standard PLC for diagnostics only.

**Key Points**

- Safety mats and safety edges are classified as *pressure-sensitive protective equipment* (ISO 13856 series). Two-hand controls are covered by ISO 13851 (EN 574).
- Mats and edges are commonly **4-wire resistive or short-circuit-sensing** devices, monitored by a dedicated controller or a safety input module.
- Two-hand controls are classified into **Type I, II, IIIA, IIIB, and IIIC**, with Type III variants providing higher integrity (up to Category 4 / PL e for IIIC).
- Safety distance for mats, edges, and two-hand controls follows ISO 13855 principles, with device-specific terms.
- The achieved Performance Level depends on the complete safety function (sensor, logic, actuator), not on the device alone.

---

### Standards Landscape

| Standard | Scope |
| --- | --- |
| ISO 12100 | Risk assessment and risk reduction |
| ISO 13849-1 | Safety-related parts of control systems (PL, Category) |
| IEC 62061 / IEC 61508 | Functional safety (SIL) |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts |
| ISO 13856-1 | Pressure-sensitive mats and floors |
| ISO 13856-2 | Pressure-sensitive edges and bars |
| ISO 13856-3 | Pressure-sensitive bumpers, plates, wires, and similar devices |
| ISO 13851 (EN 574) | Two-hand control devices, functional aspects and design principles |
| IEC 60947-5-1 / -5-5 | Electromechanical control circuit devices (including actuators with positive opening) |
| ISO 13850 | Emergency stop function (relevant to actuator and mushroom button design) |
| ANSI B11.19, ANSI/RIA R15.06, OSHA 1910.217 | North American machine safeguarding and press requirements |
| UL 991 / UL 508 | Safety-related solid-state controls and industrial control equipment (North America) |

Regulatory note: In the EU, the Machinery Directive 2006/42/EC is being replaced by Regulation (EU) 2023/1230, applicable from 20 January 2027. Confirm which regulation and standard editions apply to a given installation.

---

### Safety Mats

#### Construction and Principle

A safety mat is a floor-level pressure-sensitive sensor. When a load above a threshold acts on the active surface, an internal contact system changes state. A mat assembly normally consists of:

- **Sensing mat(s)** with two conductive plates or a conductive membrane separated by spacers.
- **Edge trims and ramps** that prevent tripping and keep the mat edge sealed.
- **A controller (or a compatible safety input)** that monitors the mat circuit and provides the safety output.
- **Cabling and connectors** sealed against liquids and dust.

Common sensing technologies:

| Technology | Principle | Typical characteristic |
| --- | --- | --- |
| Four-wire (two-channel) short-circuit mat | Pressure shorts two internal plates. The controller injects current on separate loops and checks for short or open circuits. | Detects plate short (actuation) and wiring faults |
| Two-wire resistive mat | Pressure closes a circuit through a defined resistance. | Simpler, lower diagnostic coverage |
| Switching-contact mat | Mechanical contacts at defined points. | Older designs, limited monitoring |
| Pneumatic or fluid-filled mat | Pressure change in a chamber is detected. | Specialized environments |

A **four-wire** mat with a dedicated safety controller is the common choice for higher performance levels, because the controller can detect shorts between loops, open circuits, and cross-faults.

#### Detection Behavior

- **Minimum actuating force and area:** ISO 13856-1 specifies that a defined test piece (a cylinder of a given diameter) at a given force must trigger the mat anywhere on the active surface. Typical test pieces represent a small adult foot or a child's foot, and values are defined in the standard and device datasheet.
- **Response time:** Mat response is typically a few tens of milliseconds, but values depend on the controller and the device. Take response time from the datasheet.
- **Dead zones:** Mat edges and joins can have reduced sensitivity. Datasheets state the minimum distance of the sensitive area from the mat's physical edge.
- **Reset behavior:** Most mat applications require a **restart interlock** so that the machine does not restart automatically when the operator steps off the mat.

#### Typical Applications

- Floor-level perimeter guarding around robot cells and automated machinery where fencing is impractical.
- Access detection at the open side of a machine where people may step into the danger zone.
- Area-presence detection inside a cell to prevent startup while a person is inside (for example, behind a closed gate).

Mats are a poor choice where a person can reach the hazard **without stepping on the mat** (for example, by leaning over it), or where the mat surface can be bypassed with stilts, ladders, or other support.

#### Safety Distance for Mats

For a mat, a person moves toward the hazard and the mat triggers when a foot lands on it. ISO 13855 gives the following general form:

$$S = (K \times T) + C$$

where:

- $S$ is the minimum distance from the mat's outer detecting edge to the hazard (mm)
- $K$ is the approach speed (mm/s)
- $T = t_1 + t_2$ is the total stopping time (s), where $t_1$ is the response time of the mat, its controller, and the safety logic, and $t_2$ is the machine's stopping time
- $C$ is an intrusion distance (mm), which for mats accounts for the reach and body position at the moment of detection

For mats, ISO 13855 uses an approach speed of $K = 1600$ mm/s for walking speed, with a **stepping-intrusion term**:

$$S = 1600\,T + 1200$$

with 1200 mm being the standard term for the intrusion associated with reaching toward the hazard from the mat's edge (stride and reach). Verify the constants against the current edition of ISO 13855, and add the manufacturer's tolerance terms.

**Example**

A mat controller has a response time of 20 ms. The safety PLC adds 12 ms, the contactors add 30 ms, and the measured machine stopping time is 180 ms.

$$t_1 = 20 + 12 + 30 = 62\ \text{ms}, \quad t_2 = 180\ \text{ms}, \quad T = 0.242\ \text{s}$$



$$S = 1600 \times 0.242 + 1200 = 387.2 + 1200 = 1587.2\ \text{mm}$$

**Output**

```text
Minimum distance from mat detecting edge to hazard ≈ 1590 mm
(before manufacturer tolerances and any mat sensitive-area offset)
```

---

### Safety Edges, Bumpers, and Bars

#### Construction and Principle

A safety edge is a flexible profile mounted on the leading edge of a moving part. It detects contact or pressure and signals the control system to stop (and often reverse) motion before a crushing or shearing injury occurs. Typical applications include:

- Automatic doors, gates, and barriers
- Automated guided vehicles (AGVs) and mobile platforms (bumpers)
- Lifting platforms, tailgates, and scissor lifts
- Machine carriages, press brake backgauges, and linear axes with closing edges

Common sensing technologies:

| Technology | Principle | Notes |
| --- | --- | --- |
| Resistive (8k2 / 8.2 kΩ terminated) | Deformation changes internal resistance. A terminating resistor allows broken-wire detection. | Very common for simple edges with a dedicated controller |
| Four-wire short-circuit (conductive rubber) | Contact short-circuits conductive elements. | Similar to four-wire mats |
| Optical (infrared inside the profile) | An emitter and receiver inside a hollow profile detect a change in light when the profile deforms. | Faster response, no contacts, sensitive to cable and optics faults |
| Pneumatic | Air pressure in a hollow chamber rises on deformation and is detected by a pressure switch. | Robust in harsh environments, with a longer response and a limited profile length |
| Switching strips (mechanical contacts) | Contacts inside a profile close on pressure. | Legacy designs, limited diagnostics |

#### Key Characteristics

- **Actuating force:** The force required to trigger the edge (specified for a defined test piece and direction in ISO 13856-2). Lower force reduces crush injury risk but can increase nuisance trips.
- **Actuating angle:** The range of approach angles from which detection is guaranteed.
- **Overtravel (deformation reserve):** The distance the profile can still deform *after* triggering, before the hard machine surface is reached. This is critical, because the machine must stop within the overtravel distance.
- **Response time:** Typically from a few milliseconds (optical) to tens of milliseconds or more (pneumatic).
- **Sensitive length and dead zones:** End caps and corners are not sensitive. Datasheets define the non-sensitive lengths.

#### Overtravel and Stopping Distance

The edge only protects if the machine's stopping distance is smaller than the available deformation (overtravel) of the edge. The requirement is:

$$s_{stop} \le s_{overtravel}$$

where the machine stopping distance during the response and stopping time is:

$$s_{stop} = v \cdot t_{resp} + s_{brake}$$

with $v$ the speed of the moving part at the moment of contact, $t_{resp}$ the combined response time of the edge, controller, and safety logic, and $s_{brake}$ the braking distance of the machine.

**Example**

A sliding gate edge has a maximum speed of 0.25 m/s and an overtravel of 40 mm. The edge and controller response time is 25 ms, the safety logic and contactor time is 40 ms, and the measured braking distance is 12 mm.

$$t_{resp} = 25 + 40 = 65\ \text{ms}$$



$$s_{stop} = 250\ \text{mm/s} \times 0.065\ \text{s} + 12\ \text{mm} = 16.25 + 12 = 28.25\ \text{mm}$$

**Output**

```text
s_stop ≈ 28 mm  <  s_overtravel = 40 mm  →  acceptable (margin ≈ 12 mm)
```

If the stopping distance exceeds the overtravel, options include reducing speed, increasing overtravel (a deeper or softer profile), using a faster sensing technology, or adding a reversal function that actively retracts the moving part.

#### Stop Versus Reversal

Because a stopped machine can still hold a person trapped, many applications require **stop and reverse** (retract) after the edge is triggered. Reversal logic must itself be safety-rated, because its failure could leave a person clamped. Whether a retract function is required depends on the risk assessment.

#### Controllers and Terminated Circuits

Resistive edges use a controller or safety module that supplies a small test current and expects a defined resistance (commonly 8.2 kΩ at rest, with a lower value when pressed). The controller evaluates three states:

| Circuit state | Meaning |
| --- | --- |
| Resistance in the rest band | Edge not actuated, circuit healthy |
| Low resistance (short) | Edge actuated (or shorted wiring) |
| High resistance (open) | Broken wire, treated as a fault |

Exact thresholds and terminations are device-specific. Use the matched controller specified by the manufacturer.

---

### Two-Hand Control Devices

#### Purpose

A two-hand control (THC) forces the operator to use both hands, at two spaced actuators, to initiate and **maintain** a hazardous motion. Because both hands are busy at the actuators, they cannot be inside the danger zone. A THC protects only the person operating it. It offers **no protection to other people** nearby, so additional safeguards are required wherever others can reach the hazard.

#### Functional Requirements (ISO 13851)

A compliant two-hand control must provide, depending on type:

1. **Simultaneous actuation:** Both actuators must be operated within a defined time (typically within 0.5 s of each other) for a start to be accepted.
2. **Synchronous actuation (Types III):** The inputs must be actuated at nearly the same time. Otherwise, the start is rejected.
3. **Maintained actuation:** Hazardous motion stops immediately if either actuator is released during the hazardous part of the cycle.
4. **Prevention of defeat:** The two actuators must be arranged and guarded so that one hand, the hand and elbow, or an object cannot easily operate both actuators (for example, with a taped-down button or a body-part bridge).
5. **Re-initiation:** After either actuator is released, **both** must be released and re-actuated to restart.
6. **Monitoring and fault behavior:** A single fault must not lead to loss of the safety function (depending on type and category).

#### Types of Two-Hand Controls

| Type | Key requirements | Typical Category (ISO 13849-1) |
| --- | --- | --- |
| Type I | Maintained actuation, simple, fixed separation, no synchronous requirement | Category 1 |
| Type II | Adds a requirement that both inputs be released before a new cycle starts (re-initiation) | Category 1 |
| Type IIIA | Adds simultaneous actuation (within 0.5 s) | Category 3 |
| Type IIIB | Adds Category 3 safety with monitoring of the safety function | Category 3 |
| Type IIIC | Combines simultaneous actuation, release requirement, and a fault-tolerant circuit | Category 4 |

The table gives a simplified overview. Confirm exact requirements in ISO 13851, because type definitions and category assignments are defined there precisely and have changed between editions.

Types I and II are generally considered low-integrity and are rarely used for high-risk machines. Types IIIB and IIIC are typical for presses and similar hazards requiring PL d or PL e.

#### Design Features of the Actuators

- **Separation and shrouding:** The actuators are spaced and shielded so that one hand cannot operate both. A ring or bar around buttons prevents operation with an elbow or the body.
- **Positioning:** The actuators are fixed in place (or on a mobile stand that cannot be moved to a dangerous position).
- **Actuator type:** Positive-opening contacts, or electronic outputs with monitoring, are used.
- **Orientation and ergonomics:** Buttons must be easy to actuate with the full hand, but difficult to bridge or bypass.
- **Marking:** Controls must be clearly marked, and the device must not be confused with an emergency stop.

#### Safety Distance for Two-Hand Controls

The two-hand control must be positioned so that the operator cannot reach the hazard before the hazardous motion has stopped, once a hand is released. Per ISO 13855, with a hand approach speed $K = 1600$ mm/s:

$$S = 1600 \times T + C$$

where $T$ is the total stopping time (response of the THC, logic, and output devices plus machine stopping time) and $C$ is the intrusion distance for the application. For a two-hand control, ISO 13855 uses a minimum value of $C = 250$ mm for typical hand-removal reaching, with the standard giving conditions and alternative terms.

**Example**

A Type IIIC two-hand control module responds in 15 ms. The safety output and contactors add 35 ms, and the measured stopping time of the machine is 120 ms.

$$T = 15 + 35 + 120 = 170\ \text{ms} = 0.17\ \text{s}$$



$$S = 1600 \times 0.17 + 250 = 272 + 250 = 522\ \text{mm}$$

**Output**

```text
Minimum distance from the two-hand control actuators to the hazard ≈ 520 mm
(add manufacturer tolerances and verify constants against ISO 13855)
```

#### Typical Wiring Concepts

A Type IIIC control requires a dedicated safety module or safety PLC function that:

- Reads each actuator with **two independent channels** (for example, one NO and one NC contact per button, or two electronic channels).
- Checks that the two channels of each button change state consistently, and that both buttons change state within 0.5 s.
- Requires both buttons to be returned to the released state before the next cycle.
- Monitors the external output devices (EDM).

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> ArmedCheck: Button A or B pressed
    ArmedCheck --> Running: A and B both pressed within 0.5 s and channels consistent
    ArmedCheck --> Idle: timeout or inconsistent channels
    Running --> Stopped: A or B released
    Stopped --> WaitRelease: hazardous motion stopped
    WaitRelease --> Idle: A and B both released
    Running --> Fault: channel discrepancy or EDM error
    Fault --> Idle: fault cleared and manual reset
```

---

### Comparison of the Three Device Families

| Attribute | Safety Mat | Safety Edge / Bumper | Two-Hand Control |
| --- | --- | --- | --- |
| Protection principle | Detects presence on a floor area | Detects contact with a moving edge | Keeps hands at actuators away from the hazard |
| Who is protected | Anyone stepping on the mat | Anyone contacting the edge | Only the operator using the controls |
| Standard series | ISO 13856-1 | ISO 13856-2 / -3 | ISO 13851 |
| Typical output | Safety controller or safety input, with reset | Terminated controller or safety input, stop and sometimes reverse | Safety module or safety PLC function |
| Main design check | Safety distance with a stepping term | Stopping distance less than overtravel | Safety distance and anti-defeat design |
| Typical weakness | Can be bypassed by reaching over or by stepping across | Needs enough overtravel and a reliable response | Protects only the operator, can be defeated if poorly designed |
| Typical achievable level | Up to PL d / Category 3 with a good controller | Up to PL d, device dependent | Up to PL e with Type IIIC |

---

### Electrical Interface and Safety Chain

All three device types follow a common safety chain structure. The sensing device provides one or two channels. A safety relay or safety PLC evaluates them. Two redundant output devices (contactors, STO channels, safety valves) bring the machine to a safe state.

```mermaid
flowchart LR
    MAT["Safety Mat<br/>(4-wire)"] --> CTRL["Mat Controller"]
    EDGE["Safety Edge<br/>(8k2 / 4-wire)"] --> ECTRL["Edge Controller"]
    THC["Two-Hand Control<br/>(Buttons A and B)"] --> TMOD["THC Module<br/>or Safety PLC Function"]
    CTRL --> SL["Safety Logic<br/>(Safety Relay or Safety PLC)"]
    ECTRL --> SL
    TMOD --> SL
    RST["Monitored Reset"] --> SL
    SL --> K1["Output Device K1<br/>(Contactor or STO channel 1)"]
    SL --> K2["Output Device K2<br/>(Contactor or STO channel 2)"]
    K1 --> HZ["Hazardous Motion"]
    K2 --> HZ
    K1 -. "feedback (EDM)" .-> SL
    K2 -. "feedback (EDM)" .-> SL
    SL -. "non-safety status" .-> PLC["Standard PLC / HMI"]
```

#### Connection Options

1. **Dedicated controllers feeding a safety relay.** The mat or edge controller outputs two OSSD-style channels to a safety relay, which handles reset and EDM.
2. **Direct to safety PLC inputs.** Some edges and mats connect directly to a dual-channel safety input, with the PLC performing the monitoring (device-dependent, so confirm with the manufacturer).
3. **Safety fieldbus devices.** Some two-hand control stations and mat controllers can communicate over PROFIsafe, CIP Safety, FSoE, or similar protocols. Availability varies by manufacturer.

**Important:** Connecting a mat, edge, or two-hand button to a **standard** PLC input and using it for a safety function removes the safety integrity of that function. Standard PLC signals may only be used for non-safety information such as status display.

---

### PLC Integration

#### Allocation of Roles

| Item | Handled by |
| --- | --- |
| Monitoring of mat or edge circuit, reset, EDM | Safety relay or safety PLC |
| Two-hand synchronization (0.5 s window), release check | Safety module or safety PLC function block |
| Reversal logic after an edge trip (when safety-rated) | Safety PLC |
| Status, counters, alarms, HMI | Standard PLC |

#### Example: Two-Hand Control Function Block Usage

The following structured text sketch uses a PLCopen Safety-style two-hand control function block. Block names, parameters, and data types (for example `SAFEBOOL`) vary by vendor and library. Use the certified safety library of the actual platform.

```pascal
PROGRAM Safety_TwoHand
VAR
    // Safe inputs mapped from dual-channel F-DI modules
    S_BtnA_NO     : SAFEBOOL;
    S_BtnA_NC     : SAFEBOOL;
    S_BtnB_NO     : SAFEBOOL;
    S_BtnB_NC     : SAFEBOOL;
    S_ResetPB     : SAFEBOOL;
    S_K1K2_FB     : SAFEBOOL;

    fbTHC         : SF_TwoHandControlTypeIII;
    fbEDM         : SF_EDM;

    S_Enable      : SAFEBOOL;
END_VAR

// 1. Evaluate the two-hand control (Type III behavior)
fbTHC(
    Activate      := TRUE,
    S_Button1     := S_BtnA_NO,
    S_Button2     := S_BtnB_NO,
    DiscrepancyTime := T#500ms,   // simultaneity window
    S_StartReset  := FALSE
);

// 2. Monitor the output devices
fbEDM(
    Activate       := TRUE,
    S_OutControl   := fbTHC.S_TwoHandOut,
    S_EDM1         := S_K1K2_FB,
    S_EDM2         := S_K1K2_FB,
    MonitoringTime := T#300ms,
    S_StartReset   := FALSE,
    Reset          := S_ResetPB
);

S_Enable := fbEDM.S_EDM_Out;
```

**Explanation**

- The block output goes TRUE only if both buttons are pressed within the simultaneity window and remains TRUE only while both are held.
- Releasing either button drops the output immediately. Both must be released before a new cycle can begin.
- `fbEDM` blocks `S_Enable` if the contactor feedback does not match the expected state.
- Vendor libraries provide equivalent blocks (for example, Siemens `F_2HAND`-style blocks or a Rockwell Logix Dual Channel Input Start instruction in safety tasks). Confirm the exact names and parameters in the platform documentation.

#### Example: Edge Controller Monitoring Logic

When the edge controller is wired to a safety input as a dual-channel device, the safety program typically combines the edge signal with a reset and a stop-and-reverse request:

```pascal
PROGRAM Safety_Edge
VAR
    S_EdgeOK     : SAFEBOOL;   // TRUE = edge not actuated, circuit healthy
    S_ResetPB    : SAFEBOOL;
    fbESPE       : SF_ESPE;    // reused for generic protective device evaluation
    S_Enable     : SAFEBOOL;
    S_ReverseCmd : SAFEBOOL;   // to safe drive input (for example, a safe direction input)
END_VAR

fbESPE(
    Activate     := TRUE,
    S_OSSD_In    := S_EdgeOK,
    S_StartReset := FALSE,
    S_AutoReset  := FALSE,
    Reset        := S_ResetPB
);

S_Enable     := fbESPE.S_OSSD_Out;
S_ReverseCmd := NOT fbESPE.S_OSSD_Out;
```

This sketch is conceptual. A real reversal function needs safe drive support (for example, a safe direction or safe limited speed function), timing limits on the reversal travel, and its own validation.

#### Diagnostics to the Standard PLC

Non-safety signals worth mapping to the standard PLC and HMI:

- Mat or edge actuated
- Circuit fault (short, open, cross-fault)
- Waiting for reset
- Two-hand control: button A and B state, simultaneity failure, release required
- EDM fault
- Controller fault code or communication error

These signals inform operators and maintenance but must never enable hazardous motion.

---

### Performance Level Verification (ISO 13849-1)

The safety function (for example, "stop hazardous motion when a person steps on the mat") is split into subsystems. The total average probability of dangerous failure per hour is the sum:

$$PFH_D = PFH_{D,input} + PFH_{D,logic} + PFH_{D,output}$$

For each subsystem, the PL depends on the **Category**, **MTTF$_d$**, **DC** (diagnostic coverage), and **CCF** (common cause failure) measures.

| PL | PFH$_D$ range (1/h) |
| --- | --- |
| a | $\geq 10^{-5}$ to $< 10^{-4}$ |
| b | $\geq 3 \times 10^{-6}$ to $< 10^{-5}$ |
| c | $\geq 10^{-6}$ to $< 3 \times 10^{-6}$ |
| d | $\geq 10^{-7}$ to $< 10^{-6}$ |
| e | $\geq 10^{-8}$ to $< 10^{-7}$ |

**Example**

A four-wire safety mat with controller ($PFH_D = 4 \times 10^{-8}$ 1/h), a safety PLC input and logic path ($PFH_D = 3 \times 10^{-9}$ 1/h), and two redundant contactors with EDM ($PFH_D = 2 \times 10^{-8}$ 1/h) give:

$$PFH_D = 4 \times 10^{-8} + 3 \times 10^{-9} + 2 \times 10^{-8} = 6.3 \times 10^{-8}\ \text{1/h}$$

**Output**

```text
PFH_D = 6.3e-8 1/h → within the PL e numeric range (1e-8 to < 1e-7)
PL e additionally requires Category 4 structure, adequate DC, and CCF measures.
If the mat controller only supports Category 3, the function is limited to PL d.
```

The numeric PFH$_D$ alone is not enough. Category, MTTF$_d$, DC, and CCF must all be satisfied. Use manufacturer data and a validated calculation tool.

---

### Installation Guidelines

**Safety mats**

- Cover the full approach area so that no path to the hazard exists without stepping on the mat. Overlap or butt mats according to the manufacturer's instructions so that there are no gaps.
- Use **ramps and edge trims** to prevent tripping and to protect the mat edges.
- Fix the mat so that it cannot slide, and seal the cable entry.
- Avoid placing mats where debris, oil, coolant, or heavy point loads (such as forklift wheels) can damage them, unless the mat is rated for it.
- Prevent bypass: Place fixed guards, rails, or additional protective devices so a person cannot reach the hazard from outside the mat.
- Keep the mat clear of objects. A stationary object on the mat can mask or permanently actuate it.

**Safety edges and bumpers**

- Install the edge on the full leading surface of the moving part so there is no unprotected gap.
- Leave enough **overtravel** behind the edge and check that the machine can stop within it.
- Route cables so that flexing, pinching, and abrasion do not damage them. Use the specified end caps and cable connection housings.
- Consider thermal expansion, which can cause an edge to change length and its sensitivity to shift.
- Provide a defined position for the **termination resistor** where one is used.

**Two-hand controls**

- Place the actuators at the calculated safety distance from the hazard.
- Ensure the buttons cannot be bridged or operated with one hand, with a hand and an elbow, or with an object. Use shrouds, ring guards, and suitable button spacing.
- Fix the control station or restrict a movable station to positions that satisfy the safety distance.
- Provide **separate protection for other persons** in the area. A two-hand control does not protect bystanders.
- Make sure the operator has a clear view of the hazardous zone from the control position.

---

### Commissioning and Validation

A recommended validation sequence:

1. **Document review:** Verify the risk assessment, required PL, safety distance and overtravel calculations, and wiring diagrams.
2. **Visual inspection:** Check mounting, cabling, sealing, correct device type, and anti-defeat features.
3. **Functional test of the sensing device:**
   - *Mats:* Apply the test piece at several points (center, edges, corners, joins) and verify that the output turns OFF every time.
   - *Edges:* Apply a test piece along the length and at the ends, at multiple approach angles, and verify detection and the controller state.
   - *Two-hand control:* Press each button alone, both within and outside the 0.5 s window, hold one button and release the other, and try defeating the device (taped button, one-hand operation).
4. **Stopping-time and distance measurement:** Measure total stopping time $T$ (and for edges, the real stopping distance versus overtravel) with calibrated instruments.
5. **Reset and EDM tests:** Verify that restart requires a valid reset and that a simulated contactor feedback fault blocks restart.
6. **Fault injection:** Simulate wire break, short circuit, cross-fault, and loss of power on the device circuits. The machine must reach or remain in a safe state.
7. **Documentation:** Record the results and archive them with the machine's technical file.

---

### Maintenance and Periodic Testing

- Inspect mats for wear, cuts, delamination, and cable damage, and perform a function test at intervals defined by the risk assessment and manufacturer.
- Check edges for deformation, ageing, cracks, and connector integrity, and verify the overtravel is still available.
- Test two-hand controls regularly for button wear, contact failure, and any signs of tampering or defeat.
- Re-measure machine stopping time after brake or drive service, because wear increases $t_2$ and can invalidate the calculated safety distance.
- Re-verify safety distances after any change to machine speed, tooling, or layout.
- Replace devices only with identical or manufacturer-approved equivalents, and re-validate.
- Keep configuration and logic under controlled change management.

---

### Troubleshooting

| Symptom | Possible cause | Action |
| --- | --- | --- |
| Mat output stays OFF with nobody on it | Object on the mat, damaged mat, water ingress, wiring fault | Remove the object, inspect the mat and cable, check the controller diagnostic |
| Mat does not trip when stepped on | Dead zone, worn mat, wrong controller threshold | Test with the standard test piece, replace or repair, check controller setup |
| Edge controller reports a fault | Broken wire, missing or wrong termination resistor, damaged profile | Check continuity and resistor value, inspect the profile and end caps |
| Edge causes nuisance stops | Too sensitive, vibration, thermal expansion, trapped debris | Check mounting, temperature effects, and clean the profile |
| Two-hand control will not start | Buttons not pressed within 0.5 s, one button stuck, discrepancy fault | Release both, check the button contacts and the module diagnostic |
| Two-hand control starts with one hand | Defeat or bridging (design failure) | Stop use immediately, correct button spacing and shrouding, re-validate |
| Safety PLC reports discrepancy | Channels not switching together, wiring defect | Check both channel paths and the discrepancy settings |
| Cannot restart after contactor replacement | EDM monitoring time too short or wrong contact type | Verify force-guided contacts and the monitoring time |

Fault codes and behavior vary by manufacturer and model. Always consult the device manual.

---

### Common Design Mistakes

- Using a standard PLC input to read a mat, edge, or two-hand button for a safety function.
- Using a Type I or Type II two-hand control for a high-risk hazard.
- Assuming a two-hand control protects people other than the operator.
- Placing mats where a person can reach the hazard without stepping on the mat.
- Ignoring the overtravel limit of an edge, so that the machine continues to move after the edge is fully compressed.
- Calculating the safety distance with a nominal rather than a measured, worst-case stopping time.
- Omitting a restart interlock where a person can stand in the danger zone after stepping off a mat.
- Leaving the two-hand buttons unshrouded or too close together, so that they can be bridged.
- Forgetting that stationary objects on a mat can mask the detection function.
- Skipping re-validation after changing speed, tooling, or software.
- Forgetting that a stopped machine can still trap a person, and omitting a reversal or release function where the risk assessment requires one.

---

**Conclusion**

Safety mats, safety edges, and two-hand control devices serve different protective roles. Mats detect presence on the floor, edges detect contact at moving surfaces, and two-hand controls keep the operator's hands away from the hazard. Each one depends on a correct safety distance or overtravel calculation, a measured stopping time, safety-rated wiring and logic, a restart interlock and external device monitoring where applicable, and a verified Performance Level for the full safety function. Safety PLCs provide flexibility for monitoring, reversal logic, and diagnostics, while the standard PLC handles non-safety status and production logic. Careful validation, anti-defeat design, and periodic testing keep the protection effective over the machine's life.

**Related Topics**

- Risk assessment and risk reduction (ISO 12100)
- Performance Level determination and calculation (ISO 13849-1)
- SIL determination and verification (IEC 62061, IEC 61508)
- Safety distance calculation (ISO 13855)
- Safety relays and safety PLC architecture
- PLCopen Safety function blocks
- Safety fieldbus protocols (PROFIsafe, CIP Safety, FSoE)
- Emergency stop and safe stop functions (STO, SS1, SLS)
- Safety interlock switches and guard locking
- Light curtains and area scanners
- Enabling devices and hold-to-run controls
- Safe speed and safe position monitoring
- Mobile robot (AGV/AMR) safety and ISO 3691-4
- Anti-defeat and tamper-resistance measures
- Safeguard validation and documentation (technical file)