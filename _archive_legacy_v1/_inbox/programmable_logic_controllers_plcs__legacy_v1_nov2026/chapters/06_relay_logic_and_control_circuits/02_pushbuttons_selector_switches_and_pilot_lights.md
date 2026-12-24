## Pushbuttons, Selector Switches, and Pilot Lights

Pushbuttons, selector switches, and pilot lights are the primary **operator interface devices** of an industrial control panel. Pushbuttons and selector switches are *input* devices: they convert a human action into an electrical contact state. Pilot lights are *output* devices: they convert an electrical signal into a visible status indication. In hardwired relay logic these devices sit directly in the control circuit. In PLC-based systems they connect to discrete (digital) input and output modules, and the PLC program interprets and drives them.

---

### 1. Role in Control Systems

A **control circuit** is the low-energy circuit (commonly 24 VDC, 24 VAC, or 120 VAC) that commands the **power circuit** (motors, heaters, valves) through contactors, relays, and starters. Operator devices belong to the control circuit.

```mermaid
flowchart LR
    OP[Operator] --> PB[Pushbutton / Selector Switch]
    PB --> IN[PLC Input Module]
    IN --> SCAN[CPU Scan: Program Execution]
    SCAN --> OUT[PLC Output Module]
    OUT --> PL[Pilot Light]
    OUT --> CT[Contactor / Starter Coil]
    PL --> OP
```

**Key Points**

- Pushbuttons and selector switches are **contact-based input devices**. Their contacts are normally open (NO) or normally closed (NC).
- Pilot lights are **indicators**. They report machine state, mode, alarms, or readiness.
- Together they form the human-machine interface (HMI) of a "control station," even on systems that also have a touchscreen.
- Hardwired interlocks (especially emergency stop) must not depend solely on PLC software.

---

### 2. Anatomy of a Modular Operator Device

Industrial operator devices are modular. A complete assembly consists of:

| Component | Function |
| --- | --- |
| **Operator head (actuator)** | The part the user touches: button, knob, lever, key, mushroom head, or lens |
| **Mounting ring / collar** | Clamps the device to the panel or enclosure door |
| **Contact block(s)** | Rear-mounted modules containing the electrical contacts, each NO or NC |
| **Lamp/LED module** | Provides illumination for pilot lights and illuminated pushbuttons |
| **Legend plate / label** | Identifies the function (START, STOP, HAND-OFF-AUTO) |
| **Anti-rotation key / tab** | Keeps the device oriented in the panel cutout |

Common panel cutout standards:

- **22 mm (22.5 mm cutout)**: the dominant metric/IEC standard, used worldwide.
- **30.5 mm (30 mm)**: the traditional North American heavy-duty oil-tight standard.
- **16 mm**: compact devices for space-limited panels.

#### Contact Terminal Designations

Under IEC 60947-5-1 (with function numbers from EN 50005), contact terminals use two-digit numbers:

| Contact type | Terminal numbers (example) |
| --- | --- |
| Normally open (NO) | 13–14, 23–24, 33–34 |
| Normally closed (NC) | 11–12, 21–22, 31–32 |

The first digit is the position in the block. The second digit is the *function digit*: 1–2 means NC and 3–4 means NO.

---

### 3. Pushbuttons

#### 3.1 Operating Behavior

| Type | Behavior | Typical Use |
| --- | --- | --- |
| **Momentary (spring-return)** | Contacts change state only while pressed | Start, stop, reset, jog |
| **Maintained (push-push / latching)** | Press once to latch, press again to release | Mode toggles, on/off |
| **Mushroom head** | Large operator for palm strikes | Emergency stop, quick stop |
| **Flush / extended / guarded (shrouded)** | Different heights protect against accidental actuation | Stop (extended), Start (flush or guarded) |
| **Illuminated** | Contains an LED or lamp inside the operator | Combined command and status |
| **Double-headed (dual)** | Two buttons in one housing, typically I (green) and O (red) | Compact start/stop station |
| **Key-operated** | Requires a key to actuate or release | Restricted access, reset by authorized staff |

#### 3.2 Contact Arrangements

A single pushbutton may carry one or more contact blocks: 1NO, 1NC, 1NO+1NC, 2NO+2NC, and so on.

- **NO contact**: open at rest, closes when pressed. It completes a circuit on actuation.
- **NC contact**: closed at rest, opens when pressed. It breaks a circuit on actuation.

#### 3.3 Slow-Action vs Snap-Action and Direct Opening

- **Snap-action** contacts change state quickly regardless of how slowly the operator moves.
- **Slow-action** (creep) contacts move with the actuator.
- **Direct opening action (positive opening)**: the NC contacts are forced open by the actuator through rigid mechanical linkage, even if the contacts are welded or the spring has failed. IEC 60947-5-1 Annex K defines this, and it is identified by the symbol ⊖ on the device. Safety-related stop and emergency stop functions rely on it.

#### 3.4 Pushbutton Color Conventions

Color conventions are defined by IEC 60204-1 and NFPA 79 (Electrical Standard for Industrial Machinery). The core rules are:

| Function | Preferred Color | Other Permitted Colors | Prohibited |
| --- | --- | --- | --- |
| **Start / On** | Green | White, gray, black | Red |
| **Stop / Off** | Red | Black, gray, white | Green |
| **Emergency stop** | Red (on a yellow background) | None | All others |
| **Alternating Start/Stop (same button)** | White, gray, black | None | Red, green |
| **Hold-to-run (jog)** | White, gray, black | None | Red, green |
| **Reset / Acknowledge** | Blue | Yellow, white, gray, black | Red or green where the button also acts as stop/start |

Legend symbols per IEC 60417: **I** (power on/start) and **O** (power off/stop). Confirm exact requirements against the current edition of the applicable standard and local regulations.

---

### 4. Emergency Stop Devices

An **emergency stop (E-stop)** pushbutton is a special-purpose pushbutton governed by IEC 60947-5-5, ISO 13850, and IEC 60204-1 (stop Categories 0, 1, and 2).

**Required characteristics:**

- Mushroom head, red, on a yellow background.
- **Latching**: stays pressed after actuation.
- **Direct-opening NC contacts**, which break the circuit even if contacts weld.
- Release by twist, pull, or key. It must **not** reset the machine by itself. A separate deliberate restart action is required.
- Often dual-channel (two NC contacts) for redundancy.

**Key Points**

- The E-stop function must be implemented in **hardwired** safety circuits (safety relay, safety contactor chain, or safety-rated PLC). It must not rely on standard PLC logic alone.
- Always wire the E-stop contact as **NC**, so a wire break or loose terminal causes a stop (fail-safe behavior).
- A standard (non-safety) PLC may monitor the E-stop status for diagnostics and HMI messaging, but it should not be the sole means of removing hazardous energy.

---

### 5. Selector Switches

A **selector switch** is a maintained operator that selects between two or more discrete positions. Each position closes or opens specific contact blocks through a cam mechanism.

#### 5.1 Types

| Type | Description | Example |
| --- | --- | --- |
| **2-position maintained** | Stays in either position | ON / OFF |
| **2-position spring return** | Returns to center/rest after release | Momentary test |
| **3-position maintained** | Stays in left, center, or right | HAND / OFF / AUTO |
| **3-position spring return (one or both sides)** | Returns to center | Jog forward / reverse |
| **Key selector** | Requires a key to turn or remove | Local/Remote with access control |
| **Multi-position (4+)** | Rotary cam with several positions | Speed or mode selection |

Operator styles include knob (standard), lever (easier to see the position), and key.

#### 5.2 Contact Operation Chart

Selector contacts are described by a *contact chart* or *truth table*. Each contact block closes in specific positions.

**Example: HAND-OFF-AUTO (HOA) selector with two NO contact blocks**

| Position | Contact Block 1 (Hand) | Contact Block 2 (Auto) |
| --- | --- | --- |
| HAND | Closed | Open |
| OFF | Open | Open |
| AUTO | Open | Closed |

At most one contact block is closed at any time. If a PLC reads both inputs TRUE simultaneously, that is an invalid state that indicates a wiring or mechanical fault.

#### 5.3 Typical Applications

- **HOA**: manual run, disabled, or PLC/automatic control of motors and pumps.
- **Local/Remote**: chooses between a local control station and a remote or network command.
- **Mode select**: Manual / Auto / Maintenance mode on a machine.
- **Key selector**: restricts mode changes to authorized personnel (for example, bypass or maintenance modes).

---

### 6. Pilot Lights

A **pilot light** (indicator light) is an output device that signals equipment status.

#### 6.1 Color Meanings

Per IEC 60204-1 and NFPA 79:

| Color | Meaning | Typical Use |
| --- | --- | --- |
| **Red** | Emergency / danger / alarm requiring immediate action | E-stop active, critical fault, overtemperature |
| **Yellow / Amber** | Abnormal condition / warning | Pressure out of range, low level warning |
| **Green** | Normal condition | Ready, power on, system healthy |
| **Blue** | Mandatory action required | Operator must reset or add material |
| **White (clear)** | Neutral / general information | Power available, cycle in progress |

**Note:** Some North American practice historically uses red for "motor running" and green for "motor stopped." Plant standards vary, so follow the site standard and apply it consistently across a facility.

#### 6.2 Light Source Technology

| Technology | Advantages | Disadvantages |
| --- | --- | --- |
| **Incandescent** | Simple, inexpensive | Short life, high cold-filament inrush current, fragile, hot |
| **LED** | Very long life, low current, vibration resistant, available in 24 VDC/AC and 120/230 VAC | Can glow faintly from leakage current, and may need bleed resistors with some outputs |
| **Neon** | Legacy, high-voltage | Rarely specified today |
| **Transformer-type (step-down)** | Allows lower-voltage lamps from line voltage | Larger body, additional component |

Features include **push-to-test** (press the lens to verify the lamp), **flashing** (via the PLC or an internal flasher module), and **full-voltage** versions that connect directly to control voltage without a separate resistor.

#### 6.3 Lamp Current Calculation

The current drawn by a lamp is:

$$I = \frac{P}{V}$$

**Example:** A 2 W LED pilot light at 24 VDC draws:

$$I = \frac{2}{24} \approx 0.083\ \text{A} = 83\ \text{mA}$$

Always check the manufacturer's datasheet for actual current, because LED modules usually include current-limiting circuitry and draw much less than their nominal wattage implies.

**Key Points**

- Incandescent lamps can draw roughly ten times their steady-state current at turn-on because the cold filament resistance is low [Inference: the exact inrush multiple varies by lamp design]. Size PLC output points and relays for inrush if incandescent lamps are used.
- LED lamps on AC outputs can glow dimly through the leakage current of triac or snubber circuits. A bleed (shunt) resistor across the lamp can suppress this.

---

### 7. Electrical Ratings and Selection Criteria

#### 7.1 Contact Ratings

- **IEC 60947-5-1 utilization categories:**
  - **AC-15**: control of AC electromagnetic loads (relays, contactor coils, solenoids)
  - **DC-13**: control of DC electromagnets
- **NEMA ICS 5 ratings (North America):**
  - **A600**: AC, 600 V maximum, 10 A thermal current. Typical make capacity is 7200 VA and break capacity is 720 VA at 120 V.
  - **P600 / Q300**: DC ratings with lower VA values.

Verify the actual figures against the manufacturer's datasheet, because ratings vary by device series.

#### 7.2 Low-Level (Dry Circuit) Switching

PLC inputs draw only a few milliamps. Silver-alloy contacts used for high-current switching may oxidize and become unreliable at very low currents. For such loads, use **gold-plated or low-level contact blocks** if the datasheet specifies a minimum switching current/voltage that the PLC input cannot meet. Many modern blocks list a minimum load, so check it.

#### 7.3 Enclosure and Environmental Ratings

| Rating | Meaning |
| --- | --- |
| **NEMA Type 4 / 4X** | Watertight, hose-down protected; Type 4X adds corrosion resistance |
| **NEMA Type 12 / 13** | Dust-tight and oil-tight indoor service (Type 13 for oil/coolant) |
| **IP65 / IP66 / IP67 / IP69K** | Dust-tight and protected against water jets, immersion, or high-pressure/high-temperature wash-down |

Oil-tight 30.5 mm devices are commonly rated for Types 4/13, though the exact rating depends on the manufacturer.

#### 7.4 Selection Checklist

| Criterion | Question |
| --- | --- |
| Control voltage | 24 VDC, 24 VAC, 120 VAC, or 230 VAC? |
| Contact configuration | How many NO/NC contacts are needed? |
| Mounting size | 22.5 mm or 30.5 mm cutout? |
| Environment | Washdown, oil, dust, outdoors, vibration? |
| Operator action | Momentary, maintained, key, mushroom? |
| Color/legend | Matches site and regulatory standards? |
| Safety function | Is direct-opening action or E-stop certification required? |
| Lamp technology | LED at the correct voltage, push-to-test needed? |

---

### 8. Hardwired Relay Logic Control Circuits

#### 8.1 Two-Wire vs Three-Wire Control

- **Two-wire control** uses a maintained device (selector switch or thermostat contact) in series with the coil. When the device opens, the load stops. When power returns while the device is still closed, the load **restarts automatically** (a hazard if unintended).
- **Three-wire control** uses a momentary START (NO) and STOP (NC) pushbutton plus a **seal-in (holding) contact**: an auxiliary NO contact of the contactor wired in parallel with START. After START is released, the contactor stays energized through its own contact. A power loss drops the coil out, and a restart requires pressing START again (**low-voltage protection**, preventing automatic restart).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" font-family="Arial, sans-serif" font-size="12">
<title>Three-Wire Start/Stop Control Circuit with Run Lamp (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Three-Wire Start/Stop Control Circuit with Run Lamp (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<line x1="40" y1="48" x2="40" y2="300" stroke-width="3" />
<line x1="720" y1="48" x2="720" y2="300" stroke-width="3" />
<line x1="40" y1="100" x2="100" y2="100" />
<line x1="100" y1="86" x2="100" y2="114" />
<line x1="120" y1="86" x2="120" y2="114" />
<line x1="94" y1="112" x2="126" y2="88" />
<line x1="120" y1="100" x2="250" y2="100" />
<line x1="250" y1="86" x2="250" y2="114" />
<line x1="270" y1="86" x2="270" y2="114" />
<line x1="270" y1="100" x2="420" y2="100" />
<line x1="200" y1="100" x2="200" y2="160" />
<line x1="340" y1="100" x2="340" y2="160" />
<line x1="200" y1="160" x2="250" y2="160" />
<line x1="250" y1="146" x2="250" y2="174" />
<line x1="270" y1="146" x2="270" y2="174" />
<line x1="270" y1="160" x2="340" y2="160" />
<line x1="420" y1="86" x2="420" y2="114" />
<line x1="440" y1="86" x2="440" y2="114" />
<line x1="414" y1="112" x2="446" y2="88" />
<line x1="440" y1="100" x2="580" y2="100" />
<circle cx="600" cy="100" r="20" />
<line x1="620" y1="100" x2="720" y2="100" />
<line x1="40" y1="250" x2="250" y2="250" />
<line x1="250" y1="236" x2="250" y2="264" />
<line x1="270" y1="236" x2="270" y2="264" />
<line x1="270" y1="250" x2="582" y2="250" />
<circle cx="600" cy="250" r="18" />
<line x1="587" y1="237" x2="613" y2="263" />
<line x1="613" y1="237" x2="587" y2="263" />
<line x1="618" y1="250" x2="720" y2="250" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="40" y="42">L1</text>
<text x="720" y="42">L2</text>
<text x="110" y="72">STOP PB (NC)</text>
<text x="260" y="72">START PB (NO)</text>
<text x="260" y="196">M aux (seal-in, NO)</text>
<text x="430" y="72">OL (NC)</text>
<text x="600" y="105" font-weight="bold">M</text>
<text x="600" y="138">M coil</text>
<text x="260" y="226">M aux (NO)</text>
<text x="600" y="286">PL1 RUN</text>
<text x="380" y="326">Control power between L1 and L2 (e.g., 120 VAC or 24 VDC)</text>
</g>
</svg>

#### 8.2 Sequence of Operation (Three-Wire Circuit)

1. Power is applied. The STOP contact is closed (NC), START is open, and coil M is de-energized.
2. The operator presses START. Current flows L1 → STOP → START → OL → coil M → L2, and the coil energizes.
3. The M auxiliary contact (seal-in) closes in parallel with START. The M power contacts close and the motor runs. The RUN pilot light turns on through a separate M auxiliary NO contact.
4. START is released. Current continues through the seal-in contact, and the motor keeps running.
5. The operator presses STOP, or the overload (OL) contact opens. The circuit is broken, coil M drops out, the seal-in opens, and the motor stops. The RUN lamp turns off.

**Output**

| State | STOP | START | OL | M Coil | RUN Lamp |
| --- | --- | --- | --- | --- | --- |
| Idle | Closed | Open | Closed | Off | Off |
| START pressed | Closed | Closed | Closed | On | On |
| Running (START released) | Closed | Open | Closed | On (sealed-in) | On |
| STOP pressed | Open | Open | Closed | Off | Off |
| Overload trip | Closed | Open | Open | Off | Off |

#### 8.3 Series and Parallel Rules

- **STOP-type devices (NC)** are wired in **series**. Any one opening stops the circuit.
- **START-type devices (NO)** are wired in **parallel**. Any one closing starts the circuit.
- **Interlocks and permissives** (guards, limit switches, E-stop) are wired in series, in the stop path.

---

### 9. Interfacing with PLCs

#### 9.1 Input Wiring

Pushbuttons and selector contacts connect to **discrete input modules**. The module detects voltage presence at its input terminal.

- **Sinking vs sourcing:** A *sinking* input module (current flows into the input terminal) is wired with the field switch connected to +24 V. A *sourcing* input module supplies current out of the terminal and the switch connects to 0 V (common). The correct arrangement depends on the module, so check the wiring diagram in the manual.
- Typical 24 VDC input modules draw only a few milliamps per point, though this varies by module.

**Wire-run voltage drop:** For a copper conductor, loop resistance is:

$$R_{loop} = \frac{2\rho L}{A}$$

where $\rho \approx 0.0172\ \Omega\cdot\text{mm}^2/\text{m}$ for copper, $L$ is the one-way length, and $A$ is the conductor cross-section.

**Example:** A 50 m run of 0.75 mm² wire:

$$R_{loop} = \frac{2 \times 0.0172 \times 50}{0.75} \approx 2.29\ \Omega$$

At 5 mA input current, the drop is $V = 0.005 \times 2.29 \approx 11\ \text{mV}$, which is negligible for a PLC input.

#### 9.2 NO vs NC Field Contacts and Program Logic

| Field Device | Wiring | Input State at Rest | PLC Instruction for "Not Pressed/Healthy" |
| --- | --- | --- | --- |
| START PB (NO) | NO contact | 0 | Examine-If-Closed (XIC) on button = pressed |
| STOP PB (NC) | NC contact | 1 | XIC: true means healthy (not pressed) |
| E-stop (NC) | NC contact (hardwired in the safety circuit, monitored by the PLC) | 1 | XIC: true means OK |

**Fail-safe principle:** Wire stops, E-stops, and overload contacts as NC. A broken wire reads as 0 in the PLC (stop condition), so the fault drives the machine to a safe state.

#### 9.3 Output Wiring for Pilot Lights

| Output Type | Notes |
| --- | --- |
| **Relay output** | Handles AC or DC lamps, has no leakage, and has limited switching life under heavy cycling |
| **Transistor (sourcing/sinking) output** | Suited to 24 VDC LED lamps; check the per-point current limit |
| **Triac output (AC)** | Suits 120/230 VAC loads but has off-state leakage, so LED lamps may glow faintly. Use a bleed resistor if needed |

Bleed resistor sizing rule: the leakage current through the resistor must produce less than the lamp's turn-on (glow) threshold voltage. In equation form:

$$R_{bleed} \le \frac{V_{threshold}}{I_{leak}}$$

where $V_{threshold}$ is the lamp's no-glow voltage limit and $I_{leak}$ is the output's off-state leakage current. Check lamp and module datasheets for both values.

#### 9.4 Debouncing and Input Filtering

Mechanical contacts "bounce" for a few milliseconds when they change state [Inference: duration varies by device and age]. PLC input modules provide configurable **input filter times**, often a few milliseconds by default, though ranges vary by manufacturer. Longer filter times improve noise immunity but slow the response to fast pulses.

#### 9.5 Tag Naming and Addressing

| Device | Symbolic Tag | Address (Allen-Bradley style) | Address (IEC 61131-3 / Siemens style) |
| --- | --- | --- | --- |
| START pushbutton (NO) | `Start_PB` | `I:0/0` | `%I0.0` |
| STOP pushbutton (NC) | `Stop_PB` | `I:0/1` | `%I0.1` |
| HOA – Hand | `HOA_Hand` | `I:0/2` | `%I0.2` |
| HOA – Auto | `HOA_Auto` | `I:0/3` | `%I0.3` |
| RUN pilot light | `PL_Run` | `O:0/0` | `%Q0.0` |
| FAULT pilot light | `PL_Fault` | `O:0/1` | `%Q0.1` |

---

### 10. PLC Programming Patterns

#### 10.1 Start/Stop Seal-In Rung (Ladder Logic)

`Stop_PB` is a field NC contact (TRUE when not pressed). `Overload_OK` is an NC overload contact (TRUE when healthy).

```text
| Stop_PB     Start_PB    Overload_OK              Motor_Run |
|---] [---+-----] [-----+----] [----------------------( )----|
|         |             |                                    |
|         |  Motor_Run  |                                    |
|         +-----] [-----+                                    |
|                                                            |
| Motor_Run                                       PL_Run     |
|---] [-----------------------------------------( )----------|
```

**Explanation:** The `Motor_Run` contact in parallel with `Start_PB` is the software equivalent of the hardwired seal-in contact. The pilot light `PL_Run` mirrors the motor-run state.

#### 10.2 Structured Text (IEC 61131-3) Equivalent

```iecst
(* Motor control with seal-in, HOA selector, fault lamp, and lamp test *)
VAR
    Stop_PB      : BOOL;   (* TRUE = not pressed (field NC contact) *)
    Start_PB     : BOOL;   (* TRUE = pressed (field NO contact)     *)
    Overload_OK  : BOOL;   (* TRUE = healthy (field NC contact)     *)
    HOA_Hand     : BOOL;
    HOA_Auto     : BOOL;
    Auto_Request : BOOL;   (* Command from higher-level logic       *)
    Lamp_Test_PB : BOOL;
    Motor_Run    : BOOL;
    PL_Run       : BOOL;
    PL_Fault     : BOOL;
    Sel_Fault    : BOOL;
    Flash_TON    : TON;
    Flash_State  : BOOL;
END_VAR

(* Invalid selector state: both positions TRUE indicates a wiring/contact fault *)
Sel_Fault := HOA_Hand AND HOA_Auto;

(* 1 Hz flasher: one-scan pulse every 500 ms toggles Flash_State *)
Flash_TON(IN := NOT Flash_TON.Q, PT := T#500ms);
IF Flash_TON.Q THEN
    Flash_State := NOT Flash_State;
END_IF;

(* Run logic *)
IF NOT Sel_Fault THEN
    IF HOA_Hand THEN
        (* Hand mode: three-wire seal-in using local START/STOP *)
        Motor_Run := Stop_PB AND Overload_OK AND (Start_PB OR Motor_Run);
    ELSIF HOA_Auto THEN
        (* Auto mode: run follows automatic request while healthy *)
        Motor_Run := Stop_PB AND Overload_OK AND Auto_Request;
    ELSE
        (* OFF position *)
        Motor_Run := FALSE;
    END_IF;
ELSE
    Motor_Run := FALSE;
END_IF;

(* Indicators: lamp test forces all lamps on *)
PL_Run   := Motor_Run OR Lamp_Test_PB;
PL_Fault := ((NOT Overload_OK OR Sel_Fault) AND Flash_State) OR Lamp_Test_PB;
```

[Inference] Self-referencing timer patterns such as `Flash_TON(IN := NOT Flash_TON.Q, ...)` are widely used, but evaluation order and behavior can differ between PLC runtimes. Test on the target platform, or use a system clock bit if one is available.

#### 10.3 Pushbutton Edge Detection and Toggle

A **one-shot (rising-edge) detector** produces a pulse lasting one scan when an input changes from FALSE to TRUE. It is used when one press must trigger one action (counter increment, toggle, alarm acknowledge).

```iecst
VAR
    Toggle_PB   : BOOL;
    Toggle_Trig : R_TRIG;
    Mode_Active : BOOL;
END_VAR

Toggle_Trig(CLK := Toggle_PB);
IF Toggle_Trig.Q THEN
    Mode_Active := NOT Mode_Active;   (* One press = one toggle *)
END_IF;
```

#### 10.4 Alarm Acknowledge and Reset Pattern

```iecst
VAR
    Fault_Active : BOOL;
    Fault_Ack_PB : BOOL;   (* Blue reset/acknowledge pushbutton *)
    Fault_Latched: BOOL;
    Ack_Trig     : R_TRIG;
END_VAR

Ack_Trig(CLK := Fault_Ack_PB);

IF Fault_Active THEN
    Fault_Latched := TRUE;                  (* Latch fault *)
ELSIF Ack_Trig.Q AND NOT Fault_Active THEN
    Fault_Latched := FALSE;                 (* Reset only if cause cleared *)
END_IF;
```

The pilot light behavior is typically: **flashing** = unacknowledged active fault, **steady** = acknowledged but still active, **off** = cleared.

#### 10.5 Programming Guidelines

- Use **symbolic tags** (`Start_PB`, `PL_Run`) and never raw addresses in logic.
- Document the **field contact type (NO/NC)** in the tag description. Mixing up the wiring convention is a common source of faults.
- Drive each output coil **once** in the program, to avoid conflicting double-coil logic.
- Implement a **lamp test** function so operators can verify indicators on demand.
- Treat an **impossible input combination** (for example, both HOA positions TRUE) as a diagnostic fault.
- Never use PLC logic as the only protection for personnel safety. Use certified safety hardware or a safety PLC.

---

### 11. Installation, Troubleshooting, and Maintenance

#### 11.1 Common Faults

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Machine will not start | STOP/E-stop latched, overload tripped, open interlock, loose wire | Check all series NC devices; measure voltage across each device |
| Machine starts without START pressed | Welded or bypassed contact, jumper left in, two-wire circuit restart | Inspect contact blocks and verify circuit type |
| PLC input never turns on | Wrong sink/source wiring, open wire, failed contact block | Verify wiring against the module diagram; check voltage at the terminal |
| PLC input flickers | Contact bounce, noise, loose terminal | Increase input filter, tighten terminals, check shielding |
| Pilot light dim when it should be off | Leakage current from triac output or capacitive coupling | Add a bleed resistor or use a relay output |
| Pilot light does not light | Failed LED module, wrong voltage, open circuit | Test with push-to-test or a meter; check the lamp module and polarity (for DC LEDs) |
| Contact block falls off or intermittent | Block not latched to operator, vibration | Re-seat the latch, use lock washers |

#### 11.2 Best Practices

- De-energize and apply lockout/tagout (LOTO) before working on control stations.
- Follow the manufacturer's **terminal torque** specifications.
- Label every device with a legend plate that matches the schematic.
- Use **ferrules** on stranded wire in screw terminals.
- Keep a spare stock of contact blocks and lamp modules, which are the most common replacement items.
- Test E-stops periodically as part of preventive maintenance, and verify that each one actually stops the machine.

**Conclusion**

Pushbuttons, selector switches, and pilot lights form the physical boundary between operator and control system. Correct selection of contact type, color code, rating, and enclosure protection ensures reliable and standards-compliant operation. Correct wiring practice, with NC stop devices, direct-opening E-stops, and proper input/output interfacing, provides fail-safe behavior. Clean programming patterns (seal-in rungs, edge detection, lamp test, selector validation) make the PLC logic predictable and maintainable.

---

**Related Topics**

- Seal-in (holding) circuits and latching relay logic
- Motor starters, contactors, and overload relays
- Interlocking circuits (electrical and mechanical)
- Emergency stop circuits, safety relays, and safety PLCs (ISO 13849-1, IEC 62061)
- Limit switches, proximity sensors, and photoelectric sensors
- Sinking vs sourcing discrete I/O wiring
- Ladder logic programming: one-shots, timers, and counters
- Stack lights, beacons, and annunciator panels
- Human-machine interface (HMI) screens and alarm management
- Control panel layout, labeling, and wire numbering standards (NFPA 79, IEC 60204-1)