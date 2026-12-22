## Motor Starters and Overload Relays


A **motor starter** is an assembly that starts, stops, and protects an electric motor. At minimum it combines a **contactor** (the power-switching device) with an **overload relay** (the thermal or electronic motor-protection device). A contactor is a heavy-duty electromagnetic switch that connects and disconnects the motor's power circuit when its coil is energized. An **overload relay** is a protective device that monitors motor current and opens a control-circuit contact when the current-versus-time characteristic indicates dangerous overheating. Short-circuit protection is provided separately upstream by a fuse or circuit breaker. In PLC-based systems, the PLC commands the starter coil through an output module and monitors the overload contact, auxiliary contact, and operator devices through input modules.

---

### 1. Motor Starter Fundamentals

#### 1.1 Functions of a Motor Starter

| Function | Provided By |
| --- | --- |
| Switching the motor on and off | Contactor |
| Overload (thermal) protection | Overload relay |
| Short-circuit protection | Fuses or a circuit breaker (upstream) |
| Disconnecting means (isolation) | Disconnect switch or breaker |
| Undervoltage / low-voltage release | Seal-in (three-wire) control circuit or electronic monitoring |
| Reduced-voltage starting (optional) | Star-delta, autotransformer, soft starter |
| Remote and automatic control | Control circuit, PLC outputs and inputs |

#### 1.2 Motor Branch Circuit Components

A complete motor branch circuit is an ordered chain of devices. Each element has a distinct duty.

```mermaid
flowchart LR
    SRC[Supply] --> DISC[Disconnect Switch]
    DISC --> SCPD[Short-Circuit Protective Device: Fuse or Breaker]
    SCPD --> CONT[Contactor Main Contacts]
    CONT --> OLR[Overload Relay Heater / Sensor]
    OLR --> MTR[Motor]
    CTRL[Control Circuit: Start/Stop, PLC] --> COIL[Contactor Coil]
    COIL -. actuates .-> CONT
    OLR -. trip contact 95-96 .-> CTRL
```

**Key Points**

- **Short-circuit protection** clears very large fault currents. **Overload protection** handles modest sustained overcurrents. They are different functions and neither replaces the other.
- A contactor plus an overload relay (and the required enclosure and control devices) is commonly called a **starter**.
- A contactor alone is **not** a starter, because it has no overload protection.

---

### 2. Starter Types

| Type | Description | Typical Use |
| --- | --- | --- |
| **Manual starter** | Toggle or pushbutton switch with a built-in thermal overload; no coil | Small single-phase or fractional-horsepower motors, fans, pumps |
| **Magnetic starter** | Contactor plus overload relay, operated remotely by a coil | Most industrial motors |
| **Combination starter** | Magnetic starter plus a disconnect (fuses or a circuit breaker) in one enclosure | Complete motor branch circuit in a single unit |
| **Motor circuit protector (MCP) / manual motor starter (MMS)** | Magnetic-trip-only breaker or a breaker with adjustable thermal overload | Compact motor protection, short-circuit and overload in one device |
| **Reversing starter** | Two contactors (forward and reverse) with interlocking | Conveyors, hoists, doors |
| **Two-speed starter** | Contactors for separate windings or consequent-pole connection | Fans and pumps with two speeds |
| **Reduced-voltage starter** | Limits starting current and torque | Large motors, weak supplies |
| **Soft starter** | Solid-state ramp of voltage | Smooth acceleration, reduced mechanical stress |
| **Variable frequency drive (VFD)** | Controls speed by varying frequency and voltage | Speed control, energy savings |

---

### 3. Direct-On-Line (DOL) Starter

A **DOL (across-the-line, full-voltage)** starter connects the motor directly to full supply voltage when the contactor closes.

**Characteristics**

- Simple, inexpensive, and highly reliable.
- High starting (locked-rotor) current, often about 6 to 8 times full-load current for standard induction motors [Inference: the exact multiple varies by motor design and NEMA/IEC code letter].
- High starting torque, which is suitable for most loads when the supply can tolerate the current inrush.

#### 3.1 Power and Control Circuit Overview

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 520" width="760" height="520" font-family="Arial, sans-serif" font-size="12">
<title>DOL Motor Starter Power and Control Circuit (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">DOL Motor Starter Power and Control Circuit (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<line x1="80" y1="50" x2="80" y2="80" />
<line x1="150" y1="50" x2="150" y2="80" />
<line x1="220" y1="50" x2="220" y2="80" />
<rect x="65" y="80" width="30" height="30" />
<rect x="135" y="80" width="30" height="30" />
<rect x="205" y="80" width="30" height="30" />
<line x1="80" y1="110" x2="80" y2="150" />
<line x1="150" y1="110" x2="150" y2="150" />
<line x1="220" y1="110" x2="220" y2="150" />
<line x1="80" y1="150" x2="80" y2="195" />
<line x1="80" y1="195" x2="66" y2="215" />
<line x1="150" y1="150" x2="150" y2="195" />
<line x1="150" y1="195" x2="136" y2="215" />
<line x1="220" y1="150" x2="220" y2="195" />
<line x1="220" y1="195" x2="206" y2="215" />
<line x1="80" y1="225" x2="80" y2="260" />
<line x1="150" y1="225" x2="150" y2="260" />
<line x1="220" y1="225" x2="220" y2="260" />
<line x1="60" y1="205" x2="240" y2="205" stroke-dasharray="6 4" />
<rect x="60" y="260" width="180" height="40" />
<line x1="80" y1="300" x2="80" y2="340" />
<line x1="150" y1="300" x2="150" y2="340" />
<line x1="220" y1="300" x2="220" y2="340" />
<circle cx="150" cy="380" r="40" />
<line x1="400" y1="50" x2="400" y2="470" stroke-width="3" />
<line x1="720" y1="50" x2="720" y2="470" stroke-width="3" />
<line x1="400" y1="110" x2="450" y2="110" />
<line x1="450" y1="96" x2="450" y2="124" />
<line x1="470" y1="96" x2="470" y2="124" />
<line x1="444" y1="122" x2="476" y2="98" />
<line x1="470" y1="110" x2="540" y2="110" />
<line x1="540" y1="96" x2="540" y2="124" />
<line x1="560" y1="96" x2="560" y2="124" />
<line x1="560" y1="110" x2="610" y2="110" />
<line x1="500" y1="110" x2="500" y2="170" />
<line x1="610" y1="110" x2="610" y2="170" />
<line x1="500" y1="170" x2="540" y2="170" />
<line x1="540" y1="156" x2="540" y2="184" />
<line x1="560" y1="156" x2="560" y2="184" />
<line x1="560" y1="170" x2="610" y2="170" />
<line x1="610" y1="110" x2="650" y2="110" />
<line x1="650" y1="96" x2="650" y2="124" />
<line x1="670" y1="96" x2="670" y2="124" />
<line x1="644" y1="122" x2="676" y2="98" />
<line x1="670" y1="110" x2="690" y2="110" />
<circle cx="705" cy="110" r="15" />
<line x1="720" y1="110" x2="720" y2="110" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="80" y="42">L1</text>
<text x="150" y="42">L2</text>
<text x="220" y="42">L3</text>
<text x="150" y="130">Fuses / MCCB</text>
<text x="150" y="245">K1 main contacts</text>
<text x="150" y="285">Overload relay (F1)</text>
<text x="150" y="385" font-weight="bold">M 3~</text>
<text x="150" y="445">Power circuit</text>
<text x="560" y="445">Control circuit</text>
<text x="458" y="88">STOP (NC)</text>
<text x="550" y="88">START (NO)</text>
<text x="550" y="206">K1 aux (seal-in)</text>
<text x="660" y="88">F1 95-96</text>
<text x="705" y="114" font-weight="bold">K1</text>
<text x="400" y="42">L1</text>
<text x="720" y="42">N / L2</text>
</g>
</svg>

#### 3.2 Control Circuit Sequence

1. Closing the disconnect applies power to the control circuit with the contactor coil de-energized.
2. Pressing START energizes the K1 coil through the STOP (NC) contact, START (NO) contact, and the overload relay's NC contact (95-96).
3. K1 main contacts close and the motor starts. The K1 auxiliary contact (13-14) closes in parallel with START, which seals in the coil.
4. Releasing START leaves the coil energized through the seal-in.
5. Pressing STOP or an overload trip (opening 95-96) de-energizes the coil. The motor stops, and restart requires a new START command.

**Key Points**

- Wire **STOP and overload contacts as NC in series** with the coil so a wire break or tripped overload fails safe.
- The three-wire circuit provides **low-voltage protection**: after a power loss the motor does not restart automatically.
- A two-wire circuit (maintained contact such as a selector or thermostat) restarts automatically when power returns, which can be hazardous. Use it only where that behavior is intentionally permitted.

---

### 4. Overload Relays

#### 4.1 Purpose and Principle

Motors tolerate brief overcurrents (such as starting) but not sustained ones, because winding insulation life falls as temperature rises. An overload relay models the motor's **thermal state** by integrating current over time, and it opens its contact when the modeled heating becomes unacceptable.

The heat generated in the windings is proportional to the square of current:

$$P_{heat} = I^2 R$$

This $I^2 t$ relationship is why overload relays have **inverse-time** characteristics: the larger the overcurrent, the faster the trip.

#### 4.2 Overload vs Short Circuit

| Condition | Current Level | Time Scale | Protective Device |
| --- | --- | --- | --- |
| **Overload** | Roughly 1.05 to 6 times rated current | Seconds to minutes | Overload relay |
| **Short circuit** | Tens to thousands of times rated current | Milliseconds or less | Fuse, circuit breaker, or MCP |

#### 4.3 Overload Relay Technologies

| Technology | How It Works | Advantages | Disadvantages |
| --- | --- | --- | --- |
| **Melting alloy (solder pot)** | Heater warms a eutectic alloy that melts, freeing a ratchet and tripping the contact | Simple, tamper-resistant, accurate | Manual reset only; must be replaced if heater elements change |
| **Bimetallic (thermal)** | Heater bends a bimetal strip, which actuates a trip mechanism | Low cost, adjustable, manual/auto reset | Ambient temperature sensitive unless compensated |
| **Electronic (solid-state)** | Current transformers feed electronics that calculate thermal capacity | Wide current range, phase-loss detection, adjustable trip class, diagnostics | Higher cost |
| **Smart / communicating (motor protection relay)** | Electronic relay with network interface | Current, thermal-state, and fault data sent to PLC | Highest cost and configuration effort |
| **Thermistor (PTC) relay** | Reads PTC sensors embedded in the motor windings | Measures actual winding temperature | Needs motor with built-in sensors |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" font-family="Arial, sans-serif" font-size="12">
<title>Bimetallic Thermal Overload Relay Operation (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Bimetallic Thermal Overload Relay Operation (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<line x1="60" y1="120" x2="200" y2="120" />
<path d="M200 120 l10 -12 l20 24 l20 -24 l20 24 l20 -24 l10 12" />
<line x1="280" y1="120" x2="340" y2="120" />
<line x1="340" y1="120" x2="340" y2="150" />
<line x1="200" y1="190" x2="400" y2="190" stroke-width="5" />
<path d="M200 190 Q300 170 400 160" stroke-dasharray="5 4" />
<line x1="400" y1="160" x2="440" y2="150" />
<line x1="440" y1="130" x2="440" y2="170" />
<line x1="440" y1="150" x2="500" y2="150" />
<rect x="500" y="130" width="40" height="40" />
<line x1="520" y1="130" x2="520" y2="100" />
<line x1="500" y1="100" x2="600" y2="100" />
<line x1="600" y1="86" x2="600" y2="114" />
<line x1="620" y1="86" x2="620" y2="114" />
<line x1="620" y1="100" x2="680" y2="100" />
</g>
<g fill="currentColor">
<text x="60" y="108">Motor current in</text>
<text x="205" y="102">Heater element</text>
<text x="200" y="215">Bimetal strip (bends when heated)</text>
<text x="360" y="140">Latch / trip lever</text>
<text x="470" y="190">Trip mechanism</text>
<text x="520" y="85">Contact 95-96 opens</text>
<text x="60" y="270">Higher current produces more heat, a faster bend, and a quicker trip (inverse-time).</text>
</g>
</svg>

---

### 5. Trip Classes and Time-Current Characteristics

#### 5.1 IEC Trip Classes

The **trip class** states the maximum time in which the relay must trip when carrying **7.2 times** its set current from a cold state (IEC 60947-4-1).

| Class | Trip Time at 7.2 × $I_{set}$ (cold) | Typical Application |
| --- | --- | --- |
| **5** | Up to 5 s | Fast-heating motors, submersible pumps, hermetic compressors |
| **10A** | 2 s to 10 s | General-purpose, quick-heating motors |
| **10** | 4 s to 10 s | Standard motors with short starts |
| **20** | 6 s to 20 s | Most industrial motors; the common default |
| **30** | 9 s to 30 s | Loads with long acceleration: large fans, centrifuges, crushers |

NEMA ICS 2 uses the same class numbers (10, 20, 30) for the same purpose. Verify the exact tolerance bands in the applicable standard and the manufacturer's trip curves.

**Key Points**

- Choose a trip class that allows the **starting time** without nuisance trips yet still protects the motor in a stall. If a motor needs 15 s to accelerate, a Class 10 relay will probably trip during normal starting.
- Higher trip classes allow longer overloads and offer less protection. Use the lowest class that works.

#### 5.2 Time-Current Curve

The trip curve plots time to trip on a log scale versus multiples of set current. A typical thermal curve passes through points such as:

| Multiple of $I_{set}$ | Approximate Trip Time (Class 20, cold) |
| --- | --- |
| 1.05 | Does not trip (specified no-trip limit) |
| 1.2 | Trips within roughly 2 hours (specified limit) |
| 1.5 | Roughly several minutes [Inference] |
| 6 | Roughly 10 s to 20 s [Inference] |
| 7.2 | 6 s to 20 s (Class 20 definition) |

IEC 60947-4-1 requires: no trip at 1.05 × $I_{set}$ within the 2-hour test, and a trip within 2 hours at 1.2 × $I_{set}$. Values between those points are manufacturer-specific, so use the published curves.

#### 5.3 Thermal Memory

A real motor stays warm after stopping. A **cold** trip curve (starting from ambient) takes longer than a **hot** trip curve (motor already at operating temperature). Bimetallic relays retain heat in the bimetal naturally. Electronic relays maintain a calculated **thermal capacity used** value and cool it over time using a programmable cooling time constant.

---

### 6. Overload Relay Settings and Sizing

#### 6.1 Setting the Trip Current

The overload relay is set from the **motor nameplate full-load current (FLA)** and the **service factor (SF)**. In North America under the NEC (NFPA 70, Article 430), typical trip settings are:

| Motor Nameplate | Maximum Overload Setting |
| --- | --- |
| Service factor 1.15 or more, or marked temperature rise of 40 °C or less | 125 % of FLA |
| All other motors | 115 % of FLA |

If the resulting setting is not sufficient to start or carry the load, the NEC allows higher limits (up to 140 % and 130 % respectively) when permitted. IEC-based designs generally set the relay at the **nameplate rated current**. Always confirm the current edition of the applicable code and the motor and relay manufacturers' instructions.

$$I_{set} = k \times I_{FLA}$$

where $k$ is the applicable setting factor (for example 1.00, 1.15, or 1.25 according to the rule in force).

**Example:** A motor has a nameplate FLA of 14.0 A and a service factor of 1.15, in a jurisdiction using the NEC rule:

$$I_{set} = 1.25 \times 14.0 = 17.5\ \text{A}$$

Select an overload relay whose adjustable range includes 17.5 A and, ideally, with that value toward the middle of its dial range.

#### 6.2 Heater Element Selection (Melting-Alloy and Some Bimetallic Types)

Fixed heater elements are selected from a manufacturer's **heater table** using the motor FLA. The table accounts for ambient temperature, motor type, and trip class. Use the heater table for the exact starter model, because the same FLA maps to different heater numbers on different devices.

#### 6.3 Ambient Temperature Compensation

A bimetallic relay in a hot enclosure trips earlier than expected, and one in a cold enclosure trips later. Ambient-compensated relays reduce this drift. When the motor and starter are in different temperature zones, correct the setting per the manufacturer's data [Inference: the correction factor is device-specific].

---

### 7. Reset Modes

| Mode | Behavior | Hazard / Use |
| --- | --- | --- |
| **Manual reset** | Operator must press a reset button after the relay cools | Preferred for most machines. Forces someone to inspect the cause |
| **Automatic reset** | Relay resets itself after cooling | Can restart the motor unexpectedly. Use only where that is safe and intended (for example, remote pumping stations with a three-wire circuit) |
| **Remote (electrical) reset** | A coil on the overload relay resets it on command from a pushbutton or PLC | Reset without opening the enclosure |

**Key Points**

- Automatic reset on a **two-wire** control circuit can restart a motor without warning. Evaluate this hazard before using it.
- Always find and correct the **cause** of an overload trip before resetting.

---

### 8. Overload Relay Contacts and Terminals

| Terminal | Function |
| --- | --- |
| **1/L1, 3/L2, 5/L3** | Line-side power terminals |
| **2/T1, 4/T2, 6/T3** | Load-side terminals to the motor |
| **95-96** | NC auxiliary contact. Wired in series with the contactor coil so a trip removes coil power |
| **97-98** | NO auxiliary contact. Used for PLC trip signaling, alarms, or indicator lamps |

Both auxiliary contacts change state on a trip. The NC 95-96 contact opens and the NO 97-98 contact closes.

---

### 9. Single-Phasing, Phase Loss, and Unbalance

**Single-phasing** occurs when one supply phase is lost (a blown fuse is a common cause). A three-phase motor can keep running on two phases, drawing excess current in the remaining windings, and may overheat.

- **Differential (phase-loss-sensitive) bimetallic relays** respond faster to unbalanced currents than a standard relay.
- **Electronic overload relays** detect phase loss and current unbalance directly.

Current unbalance is commonly expressed as:

$$\%\ \text{Unbalance} = \frac{\text{Max deviation from average}}{\text{Average current}} \times 100$$

**Example:** Phase currents are 10 A, 12 A, and 11 A. The average is 11 A and the maximum deviation is 1 A:

$$\%\ \text{Unbalance} = \frac{1}{11} \times 100 \approx 9.1\ \%$$

Voltage unbalance causes a much larger current unbalance, often several times the voltage unbalance percentage [Inference: the multiplier depends on the motor design].

---

### 10. Electronic Overload Relays and Motor Protection Relays

Electronic overload relays add functions beyond a thermal model:

| Feature | Description |
| --- | --- |
| Wide adjustment range | One device covers a broad current span (for example 5:1 or greater) |
| Selectable trip class | Class 10, 20, 30 set by dial or software |
| Phase-loss and unbalance trip | Protects against single-phasing |
| Ground-fault protection | Detects current leakage to earth |
| Jam / stall protection | Trips on sudden high current during running |
| Underload / loss-of-load trip | Detects a broken shaft, dry-running pump, or broken belt |
| Thermal capacity reporting | Reports percent thermal capacity used |
| Communications | EtherNet/IP, PROFINET, Modbus, and others for PLC integration |
| Event logging | Records trip causes and counts |

#### 10.1 Typical PLC Data Points from a Communicating Relay

| Data Point | Use |
| --- | --- |
| Phase currents (A) | Monitoring, energy and load analysis |
| Thermal capacity used (%) | Predicting trips, load shedding |
| Trip/warning status and cause | Diagnostics, alarm messages |
| Running/stopped status | Feedback |
| Reset command (write) | Remote reset from the HMI or program |

Tag names and structures vary by vendor and network, so consult the device's data-point documentation.

---

### 11. Reduced-Voltage Starters and Related Methods

#### 11.1 Why Reduce Starting Voltage

Starting current is proportional to applied voltage, and starting torque is proportional to the **square** of the voltage:

$$T \propto V^2$$

Reducing voltage to $0.58 V$ (star connection) cuts starting torque to roughly one-third, which must still exceed the load torque or the motor will not accelerate.

#### 11.2 Comparison

| Method | Starting Current (relative to DOL) | Starting Torque (relative to DOL) | Notes |
| --- | --- | --- | --- |
| **DOL** | 100 % | 100 % | Simplest. Highest inrush |
| **Star-delta (wye-delta)** | About 33 % | About 33 % | Three contactors and a timer. Needs a motor with six terminals. Open or closed transition |
| **Autotransformer** | Reduced by the square of the tap ratio (e.g., 65 % tap gives about 42 % current at the line) | Same fraction as current at line (for example about 42 %) | Higher cost. Several taps available |
| **Primary resistor/reactor** | Reduced by series impedance | Lower | Smooth, but wastes energy as heat (resistor) |
| **Part-winding** | About 50 to 65 % | About 50 % | For motors with two parallel windings |
| **Soft starter** | Adjustable (often 2 to 5 times FLA limit) | Adjustable ramp | Solid-state SCRs. Bypass contactor often added |
| **VFD** | Typically up to 100 to 150 % of FLA | Full torque available at low speed | Speed control and energy savings |

[Inference] The percentages above are typical textbook values. Actual performance depends on motor design, tap or ramp settings, and the supply.

#### 11.3 Star-Delta Sequence

```mermaid
flowchart TD
    A[START pressed] --> B[Close KM1 main and KM2 star]
    B --> C[Start timer T1]
    C --> D{T1 elapsed?}
    D -- No --> D
    D -- Yes --> E[Open KM2 star]
    E --> F[Short interlock delay]
    F --> G[Close KM3 delta]
    G --> H[Motor runs in delta]
    H --> I[STOP or overload trip: open all contactors]
```

Key control details:

- **KM2 and KM3 must never close together**. Electrical (NC auxiliary) and mechanical interlocks are normally both fitted.
- The overload relay in a star-delta circuit is normally connected in series with the **motor winding (phase) current**, which is about $1/\sqrt{3}$ of the line current. Set it from the manufacturer's connection diagram and the motor nameplate.
- Typical star time is a few seconds up to ten or more, based on load acceleration. Transition to delta before the motor reaches near-full speed causes a large current spike [Inference: the severity depends on the motor and the load].

---

### 12. Reversing Starters

A reversing starter uses two contactors that swap two of the three supply phases to reverse rotation.

| Component | Role |
| --- | --- |
| **KF (forward) contactor** | Connects L1, L2, L3 to T1, T2, T3 |
| **KR (reverse) contactor** | Connects L1, L2, L3 to T3, T2, T1 (two phases swapped) |
| **Electrical interlock** | NC auxiliary contact of each contactor in series with the other contactor's coil |
| **Mechanical interlock** | Physical bar preventing both contactors from closing |
| **Pushbutton interlock (optional)** | Double-contact pushbuttons break the opposite circuit |
| **Shared overload relay** | Protects the motor in both directions, normally placed after the contactors |

**Key Points**

- Closing both contactors would short two phases together. Use both electrical and mechanical interlocks.
- Allow the motor to decelerate before reversing, particularly on high-inertia loads, to limit current and mechanical shock.

---

### 13. PLC Interface and Programming

#### 13.1 Typical I/O Allocation

| Signal | Direction | Type | Note |
| --- | --- | --- | --- |
| Start pushbutton (NO) | Input | Discrete | Field device |
| Stop pushbutton (NC) | Input | Discrete | TRUE = not pressed (healthy) |
| Overload relay NC (95-96) | Input | Discrete | TRUE = healthy; FALSE = tripped or wire break |
| Contactor auxiliary feedback (13-14) | Input | Discrete | TRUE = contactor closed |
| Contactor coil command | Output | Discrete | Drives K1 coil via relay or transistor output |
| Run lamp | Output | Discrete | Pilot light |
| Overload trip lamp | Output | Discrete | Flashing or steady |

#### 13.2 Ladder Logic: Start/Stop with Overload Interlock

```text
| Stop_PB   Start_PB   OL_OK                                   K1_Cmd |
|---] [---+---] [---+---] [------------------------------------( )---|
|         |         |                                                 |
|         |  K1_Cmd |                                                 |
|         +---] [---+                                                 |
|                                                                     |
| K1_Cmd                                                    PL_Run    |
|---] [-------------------------------------------------( )----------|
|                                                                     |
| OL_OK                                                     PL_OLTrip |
|---]/[-------------------------------------------------( )----------|
```

#### 13.3 Structured Text with Feedback Supervision and Overload Latch

```iecst
(* Motor starter control with overload latch and contactor feedback supervision *)
VAR
    Stop_PB        : BOOL;   (* TRUE = not pressed (field NC contact) *)
    Start_PB       : BOOL;   (* TRUE = pressed (field NO contact)     *)
    OL_OK          : BOOL;   (* TRUE = overload healthy (NC 95-96)    *)
    K1_Feedback    : BOOL;   (* TRUE = contactor closed (aux 13-14)   *)
    Fault_Reset_PB : BOOL;
    Auto_Request   : BOOL;
    Auto_Mode      : BOOL;

    Run_Request    : BOOL;
    K1_Cmd         : BOOL;
    OL_Tripped     : BOOL;
    Fail_To_Close  : BOOL;
    Fail_To_Open   : BOOL;
    Fault_Latched  : BOOL;

    Close_Timer    : TON;
    Open_Timer     : TON;
    Reset_Trig     : R_TRIG;

    PL_Run         : BOOL;
    PL_Fault       : BOOL;
END_VAR

Reset_Trig(CLK := Fault_Reset_PB);

(* Overload trip is latched until the relay is healthy AND the operator resets *)
IF NOT OL_OK THEN
    OL_Tripped := TRUE;
ELSIF Reset_Trig.Q THEN
    OL_Tripped := FALSE;
END_IF;

(* Feedback supervision *)
Close_Timer(IN := K1_Cmd AND NOT K1_Feedback, PT := T#1s);
Open_Timer(IN := NOT K1_Cmd AND K1_Feedback, PT := T#1s);
Fail_To_Close := Close_Timer.Q;
Fail_To_Open  := Open_Timer.Q;

IF Fail_To_Close OR Fail_To_Open THEN
    Fault_Latched := TRUE;
ELSIF Reset_Trig.Q AND NOT (K1_Cmd AND NOT K1_Feedback) AND NOT (NOT K1_Cmd AND K1_Feedback) THEN
    Fault_Latched := FALSE;
END_IF;

(* Run request: local seal-in or automatic *)
IF Auto_Mode THEN
    Run_Request := Auto_Request;
ELSE
    Run_Request := Start_PB OR (K1_Cmd AND K1_Feedback);
END_IF;

(* Final command: all permissives must be satisfied *)
K1_Cmd := Run_Request AND Stop_PB AND OL_OK AND NOT OL_Tripped AND NOT Fault_Latched;

(* Indicators *)
PL_Run   := K1_Feedback;
PL_Fault := OL_Tripped OR Fault_Latched;
```

**Explanation**

- `OL_Tripped` latches a transient trip so the operator is aware that a trip occurred, and clears only after a deliberate reset. It does not clear while the overload contact is still open.
- Feedback supervision detects a contactor that fails to close or a welded contactor that fails to open.
- In local mode, the seal-in uses the **feedback** signal so the circuit seals only if the contactor genuinely closes.
- [Inference] Because `K1_Cmd` is read in the run-request logic before it is assigned in the same scan, the seal-in uses the previous scan's value. This is typical behavior, but evaluation details vary between IEC 61131-3 runtimes, so test on the target platform.

#### 13.4 Programming Guidelines

- Do not use PLC logic as the only means of stopping a motor where personnel safety is involved. Use hardwired or safety-rated stopping circuits.
- Keep the overload NC contact **hardwired in series with the contactor coil** as well as monitored by the PLC when a hardware-level trip is required, so a PLC failure cannot keep the coil energized through an overload.
- Add motor **run-hour** and **start-count** counters for maintenance planning.
- Limit **starts per hour** using a lockout timer. Repeated starts heat the motor and wear the contactor.
- After an overload trip, do not auto-restart without a deliberate, risk-assessed decision.

---

### 14. Protection Coordination

#### 14.1 Elements to Coordinate

| Device | Protects Against | Coordination Principle |
| --- | --- | --- |
| Short-circuit protective device (SCPD) | Short circuits and ground faults | Must not trip on motor starting inrush; must clear faults before the contactor and overload relay are damaged |
| Contactor | Switching duty | Must handle the make and break current of the motor category (AC-3/AC-4) |
| Overload relay | Sustained overcurrent | Trip curve must lie below the motor's thermal damage curve and above its starting curve |

#### 14.2 IEC Coordination Types (IEC 60947-4-1)

| Type | Condition After a Short Circuit |
| --- | --- |
| **Type 1** | The starter may be damaged and unfit for further service without repair or replacement. No danger to people |
| **Type 2** | No damage other than light contact welding that can be easily separated. The starter remains fit for service |

Use the manufacturer's **coordination tables** to pair a specific SCPD with a specific starter, since the allowed combinations are tested and listed.

#### 14.3 Sizing Example

**Example:** A three-phase 400 V, 11 kW motor with nameplate FLA of 22 A and service factor 1.0 (IEC-style design):

- Overload relay set to the nameplate current, about 22 A. Select a relay with a range such as 18 to 25 A and a Class 10 or 20 trip as required by the starting time.
- Contactor chosen for AC-3 duty at a current rating above 22 A (for example, a 25 A or 32 A AC-3 device, per the manufacturer's catalog).
- SCPD selected from the coordination table, large enough to pass the starting current and small enough to protect the starter.

[Inference] The specific device ratings above are illustrative. Use manufacturer catalogs and local code requirements for an actual design.

---

### 15. Troubleshooting

#### 15.1 Common Faults

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Motor will not start | Overload tripped, STOP/E-stop open, no coil voltage, blown control fuse | Check the overload flag and reset, measure voltage at A1/A2, check NC devices in series |
| Overload trips immediately at start | Relay set too low, wrong trip class, locked rotor, mechanical jam | Verify FLA and setting, check trip class against starting time, inspect the load |
| Overload trips after running a while | Overloaded machine, high ambient temperature, low supply voltage, poor ventilation, bearing failure | Measure running current, inspect the load and bearings, check voltage |
| Overload trips when no fault is present | Wrong heater or setting, hot enclosure, loose power terminals | Recheck heater table, add ventilation, retorque terminals |
| Overload does not trip on a clear overload | Setting too high, wrong heater, damaged relay, contact bypassed | Verify setting, test the relay, check the wiring |
| One phase carries much higher current | Phase loss, unbalanced supply, winding fault | Measure phase currents and voltages, check fuses and connections |
| Contactor chatters | Low control voltage, loose coil wiring, dirty pole faces | Check voltage during pull-in, inspect the core |
| Motor runs after STOP | Welded main contacts | Lock out and replace the contactor |
| Starter trips the SCPD on start | SCPD undersized for inrush, motor or cable fault | Check the coordination table, test the insulation |

#### 15.2 Test Procedure (Overload Relay)

1. Apply lockout/tagout and verify zero energy.
2. Inspect for discoloration, loose terminals, and signs of overheating.
3. Check the setting dial against the nameplate FLA and applicable code.
4. Use the relay's **TEST** function to confirm the trip contact operates.
5. Verify the NC contact (95-96) continuity when reset and open when tripped.
6. Measure motor running current with a clamp meter and compare to the setting and nameplate.

#### 15.3 Insulation and Winding Checks

Use an insulation resistance tester (megohmmeter) per the motor manufacturer's procedure. Low readings indicate winding or cable insulation problems that can cause repeated trips. Never megger with a drive or solid-state devices connected unless the manufacturer permits it.

---

### 16. Installation and Maintenance Best Practices

- Select starters by **utilization category** (AC-3 for normal induction motor duty), not just by horsepower or current alone.
- Mount the overload relay in the manufacturer's specified position and respect required clearances.
- Use the correct **wire size and temperature rating**, and torque terminals to specification.
- Keep the overload relay in the same ambient temperature as the motor where feasible, or apply compensation.
- Record the as-set trip value and trip class in the panel documentation.
- Include thermal imaging in preventive maintenance to detect hot terminals and loose connections.
- Replace contactor contact kits as complete sets and follow the manufacturer's contact-wear indicators.
- Never replace a tripped overload relay's heater with a larger one to avoid nuisance trips. That defeats the protection and can cause motor damage.
- Always investigate the cause of a trip before resetting.

---

### 17. Standards Overview

| Standard | Scope |
| --- | --- |
| **IEC 60947-4-1** | Contactors and motor starters, electromechanical, including overload relays and coordination types |
| **IEC 60947-4-2 / -4-3** | Semiconductor motor controllers and starters (soft starters) |
| **IEC 60947-5-1** | Control circuit devices including auxiliary contacts |
| **IEC 60034-1** | Rotating electrical machines, ratings and performance |
| **NEMA ICS 2** | Industrial controls: contactors, starters, and overload relays (North America) |
| **NEC / NFPA 70 Article 430** | Motor circuits and overload protection requirements (North America) |
| **UL 508 / UL 60947-4-1** | Listing of industrial control equipment |
| **IEC 60204-1 / NFPA 79** | Electrical equipment of machines |
| **ISO 13849-1 / IEC 62061** | Functional safety of machinery control systems |

Confirm current editions and local adoption before applying any standard to a design.

---

**Conclusion**

A motor starter combines a contactor for switching and an overload relay for thermal protection, with a separate short-circuit device upstream. Correct operation depends on matching the overload setting and trip class to the motor's nameplate and starting characteristics, wiring protective contacts as NC in series with the coil, and choosing a starting method (DOL, star-delta, soft starter, or VFD) that suits the supply and the load. Interlocked reversing circuits, feedback supervision, latched trip handling, and deliberate manual reset make the system safer and easier to diagnose. In PLC-based control, hardwired protection remains the foundation, and the PLC adds monitoring, sequencing, and diagnostics.

---

**Related Topics**

- Contactors and electromechanical relays
- Time-delay relays and timers for star-delta transition
- Soft starters and variable frequency drives
- Motor nameplate data, service factor, and NEMA/IEC motor design classes
- Short-circuit protection: fuses, MCCBs, and motor circuit protectors
- Safety relays, emergency stop circuits, and safe torque off
- Motor protection relays and smart motor control centers (MCCs)
- Interlocking, sequencing, and reversing control circuits
- Phase-loss, phase-sequence, and undervoltage monitoring relays
- Control panel design, wiring, and labeling standards