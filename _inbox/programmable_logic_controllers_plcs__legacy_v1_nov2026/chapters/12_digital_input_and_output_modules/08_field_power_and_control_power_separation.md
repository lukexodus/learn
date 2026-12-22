## Field Power and Control Power Separation

### Overview

A PLC installation uses electrical power for two distinct purposes:

- **Control power** (also called logic power, system power, or backplane power) energizes the CPU, communication processors, module electronics, and backplane. It is normally a regulated low-voltage DC supply, often 24 VDC, or an AC supply feeding a rack power supply.
- **Field power** (also called load power, I/O power, or process power) energizes the devices connected to the I/O modules: sensors, solenoid valves, contactor coils, pilot lamps, relays, and similar loads. It may be 24 VDC, 120/230 VAC, or another voltage.

**Separation** means deliberately arranging these two power domains so that they are fed, protected, switched, and (where appropriate) isolated independently. A fault, noise burst, overload, or intentional shutdown on the field side should not take down, corrupt, or damage the controller, and the controller should be able to detect and respond to the loss of field power.

Separation is one of the most important design decisions in a PLC panel. It affects availability, safety, noise immunity, troubleshooting, and compliance with standards.

Module power arrangements, isolation ratings, terminal names, and supply requirements vary by manufacturer, series, and revision. All numeric values below are illustrative and must be verified against the datasheet and installation manual of the specific hardware, and against applicable electrical codes and standards.

**Key Points**

- Control power and field power serve different purposes and have different failure and noise characteristics, so they are normally supplied, fused, and switched independently.
- Many modules need both: control power from the backplane for logic, and field power at the group terminals for the field circuit.
- Isolation inside the module separates the field side from the backplane side, but the isolation is only effective if the external power distribution preserves it.
- Separate supplies allow the controller to stay powered and to diagnose, log, and alarm while field power is off, for example after an emergency stop.
- Field power should be monitored so the program can distinguish "device is OFF" from "no field power".
- Grounding must be planned so that separate supplies do not create ground loops or defeat isolation.
- Separation does not by itself provide functional safety. Safety functions require certified components and design methods.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Control power** | Power for the CPU, communication modules, and module logic circuits |
| **Backplane power** | Power distributed to modules through the rack or bus, derived from the rack power supply or system supply |
| **Field power** | Power delivered to field devices through the I/O modules and wiring |
| **Load power** | Synonym for field power, especially for output loads |
| **Sensor supply** | Power for input devices such as proximity sensors and transmitters |
| **Actuator supply** | Power for output loads such as valves and coils |
| **Galvanic isolation** | Separation that blocks conduction paths between circuits while allowing signal transfer |
| **Power domain** | A set of circuits sharing one supply and reference |
| **SELV / PELV** | Safety extra-low-voltage and protective extra-low-voltage systems, which define how low-voltage circuits are derived and earthed |
| **Power distribution block** | A terminal arrangement that feeds many devices from one protected source |

---

### Why Separate Field and Control Power

| Reason | Explanation |
| --- | --- |
| **Fault containment** | A short circuit or overload on a field circuit should trip a field fuse, not collapse the supply that keeps the CPU alive |
| **Noise isolation** | Inductive loads, motor drives, and relay coils generate electrical noise that can couple through a shared supply into logic circuits |
| **Voltage dips** | High inrush from lamps, coils, or capacitive loads can pull a shared supply below the CPU's minimum operating voltage and cause resets |
| **Controlled shutdown** | Field power can be removed (for example, by an emergency stop contactor) while the CPU stays online to diagnose and log |
| **Different voltage classes** | Field devices may need 120/230 VAC while the controller needs 24 VDC |
| **Maintenance** | Field circuits can be locked out for service while the controller stays running and communicating |
| **Diagnostics** | Separate monitoring identifies the source of a power problem (field versus control) more quickly |
| **Standards and practice** | Machine electrical standards expect appropriate separation, overcurrent protection, and disconnecting means for control circuits |

[Inference] Many machine builders use at least two 24 VDC supplies (or one supply with separately protected outputs): one for control electronics and one for field devices. The exact arrangement depends on machine size, safety concept, and cost.

---

### Power Paths in a Typical Module

A digital I/O module typically has up to three power connections:

1. **Backplane (bus) power.** Logic and communication circuits take power from the rack or bus. The user does not wire this directly in modular rack systems.
2. **Module supply terminals.** Some modules, particularly compact or remote I/O blocks, need their own control power terminals (for example, 24 VDC for electronics).
3. **Field power terminals.** Group commons and supply terminals feed the field circuit (sensor power, load power).

On many modules the field side is isolated from the backplane side. Where a module takes both control and field power from the same 24 VDC terminals, the module's isolation may be limited to a functional barrier or may be bypassed by the user's wiring. Check the manual for what is isolated from what.

```plaintext
Mains -> Control supply (24 VDC) -> CPU, rack, module logic
Mains -> Field supply (24 VDC or AC) -> I/O group commons -> field devices

Inside the module:
  Field terminals -> [input/output circuit] -> ===barrier=== -> backplane logic
```

#### Illustration: Separate Control and Field Supplies

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Separated Control and Field Power Domains (svg_diagram)</title>
<text x="20" y="24" font-size="16" font-weight="bold" fill="currentColor">Separated Control and Field Power Domains (svg_diagram)</text>
<rect x="20" y="50" width="120" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="80" y="76" text-anchor="middle" fill="currentColor">Mains</text>
<text x="80" y="96" text-anchor="middle" fill="currentColor">Distribution</text>
<line x1="140" y1="65" x2="200" y2="65" stroke="currentColor" stroke-width="2" />
<line x1="140" y1="95" x2="200" y2="95" stroke="currentColor" stroke-width="2" />
<line x1="170" y1="65" x2="170" y2="260" stroke="currentColor" stroke-width="2" />
<line x1="170" y1="260" x2="200" y2="260" stroke="currentColor" stroke-width="2" />
<rect x="200" y="45" width="120" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="260" y="70" text-anchor="middle" fill="currentColor">PS-CTRL</text>
<text x="260" y="90" text-anchor="middle" fill="currentColor">24 VDC control</text>
<rect x="200" y="230" width="120" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="260" y="255" text-anchor="middle" fill="currentColor">PS-FIELD</text>
<text x="260" y="275" text-anchor="middle" fill="currentColor">24 VDC field</text>
<line x1="320" y1="75" x2="380" y2="75" stroke="currentColor" stroke-width="2" />
<rect x="380" y="55" width="70" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="415" y="79" text-anchor="middle" fill="currentColor">F-CTRL</text>
<line x1="450" y1="75" x2="520" y2="75" stroke="currentColor" stroke-width="2" />
<rect x="520" y="45" width="160" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="600" y="70" text-anchor="middle" fill="currentColor">CPU, comms,</text>
<text x="600" y="90" text-anchor="middle" fill="currentColor">module logic</text>
<line x1="320" y1="260" x2="380" y2="260" stroke="currentColor" stroke-width="2" />
<rect x="380" y="240" width="70" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="415" y="264" text-anchor="middle" fill="currentColor">F-FIELD</text>
<line x1="450" y1="260" x2="470" y2="260" stroke="currentColor" stroke-width="2" />
<rect x="470" y="235" width="60" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="500" y="257" text-anchor="middle" font-size="12" fill="currentColor">Field</text>
<text x="500" y="273" text-anchor="middle" font-size="12" fill="currentColor">relay</text>
<line x1="530" y1="260" x2="560" y2="260" stroke="currentColor" stroke-width="2" />
<rect x="560" y="225" width="120" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<text x="620" y="255" text-anchor="middle" fill="currentColor">I/O group</text>
<text x="620" y="275" text-anchor="middle" fill="currentColor">commons</text>
<line x1="600" y1="105" x2="600" y2="150" stroke="currentColor" stroke-width="2" />
<line x1="600" y1="150" x2="620" y2="150" stroke="currentColor" stroke-width="2" />
<line x1="620" y1="150" x2="620" y2="225" stroke="currentColor" stroke-width="2" />
<rect x="560" y="140" width="40" height="20" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="4 3" />
<text x="700" y="150" font-size="12" fill="currentColor">module isolation</text>
<text x="700" y="166" font-size="12" fill="currentColor">barrier</text>
<line x1="20" y1="330" x2="760" y2="330" stroke="currentColor" stroke-width="1" stroke-dasharray="6 4" />
<text x="390" y="355" text-anchor="middle" font-size="12" fill="currentColor">Each domain has its own supply and fuse. Field power can be removed through a</text>
<text x="390" y="373" text-anchor="middle" font-size="12" fill="currentColor">contactor or relay while the control supply stays on.</text>
<text x="390" y="397" text-anchor="middle" font-size="12" fill="currentColor">Shared 0 V reference only where the wiring plan deliberately defines it.</text>
</svg>

---

### Power Domains in a Typical Machine

| Domain | Typical Voltage | Typical Loads | Notes |
| --- | --- | --- | --- |
| **Control power (electronics)** | 24 VDC | CPU, rack, communication modules, HMI, network switches | Stable, low-noise; should remain on during field shutdowns |
| **Sensor power** | 24 VDC | Proximity sensors, photoeyes, transmitters | May share the control supply on small machines, but is often fused separately |
| **Actuator / load power** | 24 VDC | Solenoid valves, relay coils, pilot lamps, brakes | Higher current, inductive loads, inrush; separate supply or separately protected branch |
| **Power (motor) circuits** | 230/400/480 VAC | Motors, drives, heaters | Not powered by the PLC supply; switched through contactors |
| **Auxiliary AC** | 120/230 VAC | AC solenoids, lamps, AC input devices | Separate branch with its own protection, usually fed from a control transformer |
| **Safety circuits** | 24 VDC or AC | Emergency stop, guard interlocks, safety relays and safety I/O | Kept separate from standard control; follows safety design rules |
| **Analog and communication** | 24 VDC or isolated | Transmitters, encoders, fieldbus devices | Often needs extra attention to noise and grounding |

---

### Separation Architectures

#### Architecture 1: Single Supply (Minimum Separation)

All circuits (CPU, sensors, actuators) share one 24 VDC supply. Individual branches have separate fuses.

- **Advantages:** lowest cost, simplest wiring.
- **Limitations:** noise, dips, or overload on one branch can propagate; a supply failure drops everything; no way to power down field devices while the CPU stays on, except by switching individual branches.
- **Typical use:** small machines, benchtop systems, low-risk applications.

#### Architecture 2: One Supply, Separately Protected Branches

A single supply feeds several electronic circuit protectors or fuse branches. The CPU branch is protected separately from sensor and actuator branches.

- **Advantages:** moderate cost; faults on one branch are isolated by its protector; supervision through electronic protectors is possible.
- **Limitations:** a common supply is still a common noise and dip path, and a supply failure removes everything.
- **Typical use:** medium machines with reasonable noise levels.

#### Architecture 3: Separate Supplies for Control and Field

Dedicated supplies feed control electronics and field devices. The 0 V connections are handled by the grounding scheme (see below).

- **Advantages:** field faults and inductive disturbances do not affect the CPU supply; field power can be switched off by a contactor while the controller stays on; easier fault diagnosis.
- **Limitations:** more hardware; must manage grounds and supervise both supplies.
- **Typical use:** most industrial machines and process skids.

#### Architecture 4: Fully Segregated Domains

Control, sensor, actuator, and safety supplies are independent, with controlled interconnection of 0 V references and individual monitoring. Redundant supplies may be used where availability demands it.

- **Advantages:** best fault containment and noise immunity; supports different shutdown strategies for different zones.
- **Limitations:** highest cost and complexity.
- **Typical use:** large or critical systems, hazardous processes, and distributed plants.

| Architecture | Fault Containment | Noise Isolation | Cost | Typical Application |
| --- | --- | --- | --- | --- |
| Single supply | Low | Low | Lowest | Small or simple machines |
| One supply, protected branches | Medium | Low to medium | Low to medium | Mid-size machines |
| Separate control and field supplies | High | Medium to high | Medium | Most industrial machines |
| Fully segregated domains | Highest | Highest | Highest | Large or critical systems |

---

### Supply Sizing

Each supply must be sized for its own domain.

**Control supply load.** Sum the current drawn by the CPU, modules, communication devices, HMI, and any sensors fed from this supply:

$$I_{ctrl} = \sum_{i} I_{module,i} + I_{CPU} + I_{HMI} + I_{other}$$

**Field supply load.** Sum the *simultaneous* load currents plus allowance for inrush:

$$I_{field} = \sum_{k} I_{load,k} \cdot d_k$$

where $d_k$ is a demand factor between 0 and 1 for loads not always on together. For safety margin, size the supply with headroom:

$$I_{PS,rated} \ge \frac{I_{total}}{u}$$

where $u$ is a target utilization, commonly in the range of 0.7 to 0.8 [Inference], with additional derating for ambient temperature, supply efficiency curves, and any redundancy scheme.

**Example**

A machine has these 24 VDC loads:

- Control domain: CPU 0.6 A, two I/O modules at 0.15 A each, HMI 0.8 A, switch 0.2 A
- Field domain: 24 digital inputs from sensors at 0.1 A each (all active), 12 solenoid valves at 0.25 A each (at most 8 on at once), 4 pilot lamps at 0.05 A each

Control domain:

$$I_{ctrl} = 0.6 + 2(0.15) + 0.8 + 0.2 = 1.9\ \text{A}$$

Field domain:

$$I_{field} = 24(0.1) + 8(0.25) + 4(0.05) = 2.4 + 2.0 + 0.2 = 4.6\ \text{A}$$

With 75% utilization:

$$I_{PS,ctrl} \ge \frac{1.9}{0.75} \approx 2.5\ \text{A}, \qquad I_{PS,field} \ge \frac{4.6}{0.75} \approx 6.1\ \text{A}$$

**Output**

- A 2.5 A or larger supply (for example, a standard 3 A or 5 A unit) suits the control domain.
- A 6.1 A or larger supply (for example, a standard 10 A unit) suits the field domain. Check inrush from valves and any capacitive loads against the supply's peak-current capability.
- Because the two domains are separate, a short circuit on a valve cannot pull the CPU supply below its minimum voltage.

---

### Overcurrent Protection and Disconnection

Each domain should be protected at its source and at its branches.

| Level | Typical Device | Purpose |
| --- | --- | --- |
| Primary (mains side) | Circuit breaker or fuse | Protects the supply and upstream wiring |
| Supply output | Supply's current limit, electronic protector, or fuse | Limits the fault current from the supply |
| Branch | Fuse terminal, miniature breaker, or electronic circuit protector | Isolates a fault to one branch or group |
| Per group | Fuse at the I/O group's supply feed | Protects module output circuits and wiring |

**Supply output considerations.** Switch-mode 24 VDC supplies often limit the output current to a modest multiple of their rating (for example 1.1 to 1.5 times), and the available fault current may be too low to trip a standard breaker quickly. This matters for branch protection: a branch breaker may not trip on a short circuit at the far end of a long, thin cable. Electronic circuit protectors, or supplies with higher short-circuit (power boost) capability, may be needed. [Inference] The suitable approach depends on the supply model and cable length, so verify with the supply datasheet and a fault-current calculation.

**Disconnecting means.** Electrical standards such as IEC 60204-1 and, in North America, NFPA 79 define requirements for disconnecting devices, control circuit protection, and the fact that some circuits may remain energized after the main disconnect is open. Field power may need its own disconnect or contactor, and voltages from other sources (for example, interlocked external supplies) should be marked. Verify the standard editions and any local amendments.

---

### Switching Field Power

A common practice is to switch field power (but not control power) through a contactor or relay controlled by a safety circuit or by an emergency stop. The CPU stays powered, so it can:

- Hold program state and communications.
- Report which condition removed power.
- Log events and generate alarms.
- Restart in a controlled sequence when field power is restored.

#### Illustration: Field Power Contactor Logic

```mermaid
flowchart TD
    A["Mains"] --> B["Control supply 24 VDC"]
    A --> C["Field supply 24 VDC"]
    B --> D["CPU and module logic stay powered"]
    C --> E["Field power contactor K1"]
    F["Emergency stop and safety circuit"] --> G["Safety relay or safety controller"]
    G --> E
    E --> H["I/O group commons and field devices"]
    E --> I["K1 feedback contact"]
    I --> D
    D --> J["Program reads field power status and raises alarms"]
```

Important points:

- **Feedback.** Wire an auxiliary contact (or a voltage monitor) to a PLC input to report whether field power is actually present.
- **Safety function.** If removing field power is a *safety* action, the contactor and its control must be part of a certified safety circuit (safety relay, safety controller, or safety-rated I/O), not a standard PLC output. A standard digital output does not provide a safety-rated stop function. Follow the applicable functional safety standard (for example, ISO 13849-1 or IEC 62061) and the machine's risk assessment.
- **Restart.** Do not allow outputs to re-energize automatically in an uncontrolled way when field power returns. The program should hold outputs OFF until a deliberate restart condition is met, as determined by the machine's risk assessment.
- **Inrush on restart.** Restoring field power to many loads at once can produce a large inrush. Stagger energization or restore by zone.

---

### Isolation, Grounding, and Reference Connections

#### What Separation Gives and What It Does Not

Separate supplies do not automatically mean electrical independence. Their 0 V (or neutral) connections, protective earth connections, and shields determine whether isolation barriers actually stay effective.

| Connection Choice | Effect |
| --- | --- |
| Control 0 V and field 0 V tied together at one point | Provides a common reference; reduces common-mode voltage differences; can reduce effective isolation between domains |
| Control 0 V and field 0 V kept separate | Preserves galvanic separation; requires the module's isolation to withstand any potential difference; floating references may drift or pick up noise |
| 0 V connected to protective earth at one point | Common in PELV practice; defines the reference and aids fault detection |
| 0 V connected to protective earth at several points | Creates ground loops and can defeat isolation |

#### Common-Mode Voltage

If the field 0 V and control 0 V sit at different potentials $\Delta V$, the module's isolation barrier must withstand it. The module's working voltage rating and common-mode transient immunity (CMTI) must exceed the expected values:

$$\Delta V_{max} < V_{working}$$

**Example**

A remote field supply in a distant enclosure shows a measured offset $\Delta V = 6\ \text{V}$ relative to the control 0 V during motor starts. The input module is rated for a working voltage of 50 V between field and backplane.

$$6\ \text{V} < 50\ \text{V}$$

**Output**

- The barrier handles this offset, so isolated group wiring is acceptable.
- On a non-isolated input, the same offset would add to the input voltage and could push an OFF input into the undefined region of its thresholds.

For this reason, isolation level, group structure, and where the commons are referenced all need to be read together. For module-level group and isolation details, use the manufacturer's isolation table.

#### Single-Point Reference

A frequently used practice is a **single reference point**: each supply 0 V is connected to protective earth (or to a common reference bar) at only one location, typically near the supplies. Sensors with their own cable shields are shielded at one end per the manufacturer's guidance. [Inference] The best approach depends on the machine, standards, and noise environment, and EMC guidance from the CPU and module manufacturers should be followed.

#### SELV and PELV

| System | Description | Implication for Separation |
| --- | --- | --- |
| **SELV** | Extra-low voltage circuit separated from hazardous voltages by double or reinforced insulation, and not connected to earth | Low shock risk with strict isolation from mains and other circuits |
| **PELV** | Same separation from hazardous voltages, but connected to protective earth | Most common for machine control; allows an earthed 0 V while maintaining protective separation |
| **FELV** | Extra-low voltage circuit without protective separation from mains | Needs protection against indirect contact; not typical for PLC supplies |

Use power supplies that are rated and marked for SELV/PELV output where the installation standard requires protective separation between mains and low-voltage control circuits.

---

### Noise and Disturbance Considerations

| Disturbance Source | Path to Controller | Separation Measure |
| --- | --- | --- |
| Relay and solenoid coil switching | Shared supply impedance, magnetic coupling | Separate field supply; suppress coils at the load |
| Motor drives (PWM, switching edges) | Radiated and conducted noise, ground currents | Segregate cabling; shielded motor cables; separate supplies; filters |
| Contactor switching | Supply dips and transients | Isolate the control supply; use supplies with good transient response |
| Capacitive load inrush | Supply voltage dip | Separate domains; soft start; supply with power reserve |
| Switch-mode supply ripple and EMI | Conducted into sensitive circuits | Place supplies away from analog circuits; use filtering as needed |
| Long cable runs | Coupled disturbances and ground offsets | Isolated modules; shielded cable; keep separate from power cables |

Beyond supply separation, route field wiring away from power conductors, separate AC and DC wiring, and follow the manufacturer's installation guide for spacing and shield termination.

---

### Monitoring Field and Control Power

#### What to Monitor

- Control supply voltage (OK signal from the supply or a PLC input).
- Field supply voltage or contactor status.
- Fuse status or electronic protector status per group or branch.
- Module diagnostics for field power loss, overload, or short circuit, where the module provides them.
- Supply DC-OK relay contact or digital signal, available on many industrial supplies.

#### Programming Example

```iecst
(* Illustrative tags; real names are vendor-specific *)
(* i_FieldPS_OK   : DC-OK signal from the field supply  *)
(* i_K1_Feedback  : feedback contact of the field power contactor *)
(* diag_Grp1_PwrOK: module diagnostic bit for group 1 field power *)

fieldPowerOK := i_FieldPS_OK AND i_K1_Feedback AND diag_Grp1_PwrOK;

(* Debounce the loss of field power to avoid nuisance alarms from brief dips *)
tFieldLoss(IN := NOT fieldPowerOK, PT := T#200ms);
alarmFieldPower := tFieldLoss.Q;

IF alarmFieldPower THEN
    inputsValid := FALSE;       (* do not trust field inputs *)
    allOutputsCmd := FALSE;     (* command outputs to a known state *)
ELSE
    inputsValid := TRUE;
END_IF;

(* Restart requires an explicit operator action after field power returns *)
IF NOT alarmFieldPower AND restartPB AND NOT restartLatched THEN
    restartLatched := TRUE;
END_IF;
IF alarmFieldPower THEN
    restartLatched := FALSE;
END_IF;
outputsEnable := restartLatched;
```

A typical DC input group reads FALSE for every point when its field supply is lost, which appears identical to "all sensors off". Qualifying logic with a field power health signal prevents misreading a power loss as a valid process state.

For safety-relevant signals, wire normally closed contacts and use certified safety devices. Standard digital I/O and the standard PLC program are not a replacement for safety-rated hardware.

---

### Power-Up and Power-Down Sequencing

Separate supplies introduce different power-up and power-down timing.

| Situation | Behavior to Plan For |
| --- | --- |
| Field power on before control power | Outputs may be energized by undefined states during CPU boot on some modules, so check the module's power-up output state specification |
| Control power on before field power | Inputs read OFF until field power appears; the program should not treat this as valid process state |
| Control power lost, field power present | Outputs go to the module's fault state (typically OFF) or to a configured hold or substitute value, depending on the product |
| Field power lost, control power present | Outputs cannot energize loads; the program should alarm and drive outputs to a safe state |
| Brownout on either supply | Possible partial operation; use supervision and ride-through settings where available |

Most modules force outputs to a defined state during power-up, but this behavior is vendor-specific and may be configurable. For applications where an undefined output state during boot is unacceptable, switch field power on only after the CPU reports a healthy state, for example by enabling the field power contactor from a verified PLC output or safety sequence. [Inference] Actual hardware behavior should be confirmed with the manufacturer's documentation and testing.

Backup power can be added to the control domain (a UPS or buffer module on the 24 VDC supply) so that the CPU can complete a controlled shutdown, save data, and report events when mains fails.

#### Illustration: Power Sequencing

```mermaid
sequenceDiagram
    participant M as Mains
    participant C as Control supply
    participant P as CPU
    participant K as Field contactor K1
    participant F as Field devices
    M->>C: Mains applied
    C->>P: 24 VDC applied, CPU boots
    P->>P: Self-test, outputs held OFF
    P->>K: Enable field power after healthy state and no active stop
    K->>F: Field power applied
    F->>P: Inputs become valid, field power OK reported
    P->>P: Operator restart, outputs enabled
    Note over M,F: Reverse order on shutdown: outputs OFF, field power removed, then control power
```

---

### Distribution Hardware

| Component | Use |
| --- | --- |
| **DIN-rail 24 VDC power supply** | Primary source for each domain; check output voltage adjustment, current limit mode, DC-OK output, and power boost |
| **Fuse terminal blocks** | Per-group or per-branch protection with indicators |
| **Electronic circuit protectors** | Selectable trip current, active current limiting, and remote signaling |
| **Power distribution blocks** | Feed multiple devices from one protected source |
| **Redundancy or decoupling modules** | Combine two supplies for N+1 redundancy; prevent back-feeding; use only with supplies suitable for parallel redundant operation |
| **Buffer or UPS modules** | Bridge short mains interruptions to the control domain |
| **Voltage monitors or DC-OK relays** | Provide status inputs to the PLC |
| **Isolating (galvanic) DC-DC converters** | Create an isolated domain from an existing supply, for example for a remote sensor segment |
| **Field power contactors and relays** | Switch field power under program or safety control |

Do not parallel ordinary supplies to increase capacity unless the manufacturer states they support it, because output voltage differences can cause unequal current sharing and damage.

---

### Design Workflow

```mermaid
flowchart TD
    A["List all loads and devices with voltage and current"] --> B["Group into domains: control, sensor, actuator, AC auxiliary, safety"]
    B --> C{"Does a field fault or inrush risk the CPU supply?"}
    C -- "Yes" --> D["Use separate supplies for control and field"]
    C -- "No" --> E["Single supply with protected branches may be acceptable"]
    D --> F{"Must field power be removed while the CPU stays on?"}
    E --> F
    F -- "Yes" --> G["Add field power contactor with feedback; safety function uses certified safety devices"]
    F -- "No" --> H["Fuse each branch and group"]
    G --> H
    H --> I["Size each supply with margin and check inrush and short-circuit capability"]
    I --> J["Define reference and earthing scheme: single reference point, no multiple earth loops"]
    J --> K["Verify module isolation ratings against expected common-mode voltages"]
    K --> L["Add power monitoring and program alarms; qualify inputs on field power health"]
    L --> M["Document supplies, fuses, references, and shutdown behavior"]
```

---

### Commissioning Checks

1. Verify each supply's output voltage, polarity, and current limit setting before connecting the load.
2. Confirm which terminals feed control power and which feed field power on each module, and check against the manual.
3. Verify with power removed and locked out that domains that must be separate are not bridged (continuity checks between control 0 V, field 0 V, and earth according to the grounding plan).
4. Confirm single-point reference connections and that no unintended earth loops exist.
5. Power control only and confirm the CPU boots, outputs remain OFF, and the program reports field power missing.
6. Apply field power and confirm field power status inputs and group diagnostics.
7. Simulate field power loss and verify alarm, safe output state, and controlled restart.
8. Simulate control power loss with field power present and observe module output behavior.
9. Measure supply load currents and compare them with the supply ratings.
10. Record supply settings, fuse values, and reference points on the drawings.

---

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| CPU resets when a solenoid or contactor energizes | Shared supply dips or coupled noise | Separate control and field supplies; suppress coils at the load; check supply capacity |
| All inputs in one group read OFF | Field supply lost, group common unconnected, or fuse open | Measure field voltage at group terminals; check fuse, contactor, and common wiring |
| CPU runs but outputs do nothing | Field power absent or contactor open | Check field supply, K1, group fuse, and module diagnostics |
| Outputs glow or twitch at power-up | Field power present before the CPU's output states are defined, or leakage | Sequence field power after the CPU is healthy; verify module power-up behavior; add bleeders for leakage |
| Inputs read erratically | Ground loop or offset between supplies; bridged commons | Review reference and earth connections; verify isolation; remove unintended bridges |
| Supply shuts down or hiccups on a branch short | Supply cannot deliver enough fault current, or its protection trips the whole supply | Use branch electronic protectors, supply with power boost, or reduce cable length |
| Intermittent faults when the motor drive runs | Conducted or radiated noise | Segregate cabling, add filtering, check shield termination, and separate supplies |
| Alarm for field power at start-up | Normal sequencing delay | Add start-up delay or sequence-aware alarm logic |
| Module damaged after insulation test | High-voltage test applied across the module barrier | Disconnect modules before testing; follow manufacturer limits |
| Redundant supplies overheat or fail | Paralleling without a decoupling module or with unsuitable supplies | Use a redundancy module and supplies rated for redundant operation |

---

### Common Design Mistakes

1. Feeding the CPU and heavy inductive loads from the same unprotected supply.
2. Tying isolated field and control references together in several places, creating ground loops and defeating isolation.
3. Omitting field power monitoring, so a lost supply looks like normal "OFF" inputs.
4. Using a standard PLC output as a safety-rated way to remove field power.
5. Allowing outputs to re-energize automatically when field power returns.
6. Assuming a branch breaker will trip on a short circuit when the supply's fault current is too low.
7. Paralleling supplies without redundancy hardware.
8. Powering both module logic and field circuits from one terminal set without checking what isolation remains.
9. Ignoring the module's behavior when one supply is present and the other is not.
10. Failing to document which supply and fuse feed which group.

---

### Design Checklist

1. Identify power domains: control, sensor, actuator, AC auxiliary, and safety.
2. Choose a separation architecture that matches fault containment, noise, and availability needs.
3. Read each module's manual to see which terminals carry control power and which carry field power, and what isolation exists.
4. Size each supply with margin for inrush, temperature, and growth.
5. Fuse or protect each branch and group, checking fault current and cable length.
6. Provide a disconnecting means and, if needed, a field power contactor with feedback.
7. Use certified safety components for any safety-related power removal.
8. Define the reference and earthing scheme with a single reference point and no unintended loops.
9. Verify isolation ratings and working voltage against expected common-mode voltages.
10. Segregate cabling and apply noise suppression at the load.
11. Monitor supplies and group power and qualify inputs on power health.
12. Plan power-up, power-down, and restart behavior.
13. Label and document supplies, fuses, and references on drawings.
14. Verify by measurement and simulated fault tests at commissioning.

**Conclusion**

Separating field power from control power keeps the controller alive and predictable when the field side misbehaves. Independent supplies, protective devices, and switching arrangements contain faults, reduce noise coupling, and allow controlled shutdowns, while careful reference and earthing design ensures that the isolation inside the modules is not defeated by the external wiring. Monitoring each domain and qualifying program logic on power health lets the controller tell a genuine process state from a power loss. The module and supply datasheets, the installation manuals, and applicable standards remain the authority for exact requirements.

**Related Topics**

- Common points and isolation groups
- Output current ratings and fusing
- Sinking and sourcing wiring for inputs and outputs
- 24 VDC power supply selection and redundancy
- Electronic circuit protectors and short-circuit capability
- SELV and PELV systems
- Grounding, shielding, and EMC in control panels
- Emergency stop circuits and safety relays
- Safety-rated I/O and functional safety standards
- Power-up and power-down behavior of I/O modules
- Uninterruptible and buffered power for controllers