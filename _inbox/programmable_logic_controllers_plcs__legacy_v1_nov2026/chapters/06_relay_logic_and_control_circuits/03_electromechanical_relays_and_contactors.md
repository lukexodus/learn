## Electromechanical Relays and Contactors


An **electromechanical relay (EMR)** is an electrically operated switch in which a small control current energizes a coil, creating a magnetic field that moves an armature and changes the state of one or more sets of contacts. A **contactor** is a heavy-duty relay designed specifically to switch high-current power circuits (motors, heaters, lighting, capacitor banks) repeatedly and reliably. Both devices provide **galvanic isolation** between the low-energy control circuit and the load circuit, and both are the building blocks of hardwired relay logic. In PLC systems, EMRs and contactors form the interface between low-power PLC output modules and field loads, and they supply the physical power-switching and safety-isolation functions that software alone cannot provide.

---

### 1. Operating Principle

Current through the coil winding produces magnetomotive force and magnetic flux in the core. The flux attracts the armature, which moves the contact carrier against a return spring. When the coil is de-energized, the spring returns the armature and contacts to their rest state.

$$F \propto \frac{(N I)^2}{g^2}$$

where $N$ is the number of coil turns, $I$ is the coil current, and $g$ is the air gap. This proportionality shows why the pull force rises sharply as the armature closes and the air gap shrinks.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" font-family="Arial, sans-serif" font-size="12">
<title>Electromechanical Relay Construction (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Electromechanical Relay Construction (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<rect x="80" y="200" width="60" height="110" />
<rect x="150" y="215" width="120" height="80" />
<line x1="150" y1="230" x2="270" y2="230" />
<line x1="150" y1="245" x2="270" y2="245" />
<line x1="150" y1="260" x2="270" y2="260" />
<line x1="150" y1="275" x2="270" y2="275" />
<line x1="80" y1="200" x2="300" y2="200" />
<line x1="270" y1="150" x2="270" y2="200" />
<line x1="270" y1="150" x2="470" y2="130" />
<line x1="470" y1="130" x2="470" y2="120" />
<line x1="300" y1="200" x2="300" y2="260" stroke-dasharray="4 3" />
<line x1="400" y1="200" x2="430" y2="150" />
<line x1="410" y1="100" x2="520" y2="100" stroke-width="4" />
<line x1="440" y1="290" x2="560" y2="290" stroke-width="4" />
<line x1="480" y1="105" x2="480" y2="130" />
<rect x="590" y="110" width="60" height="30" />
<line x1="520" y1="100" x2="590" y2="125" />
</g>
<g fill="currentColor">
<text x="80" y="335">Iron core + coil (A1/A2)</text>
<text x="230" y="140">Armature (hinged)</text>
<text x="300" y="195">Air gap</text>
<text x="420" y="85">NO fixed contact</text>
<text x="400" y="320">NC fixed contact</text>
<text x="500" y="160">Moving contact</text>
<text x="330" y="270">Return spring</text>
<text x="590" y="158">COM terminal</text>
</g>
</svg>

**Key Points**

- The coil circuit and the contact circuit are electrically separate (galvanic isolation).
- Contact state changes only while the coil is energized. Spring force restores the rest state on de-energization.
- Pull-in (operate) voltage is lower than the rated coil voltage. Drop-out (release) voltage is lower than pull-in voltage, which creates hysteresis. Typical values are datasheet-specific.

---

### 2. Relay Types

| Type | Description | Typical Use |
| --- | --- | --- |
| **General-purpose (power) relay** | Plug-in or PCB-mounted, 1–4 poles, 5–16 A contacts | Control-circuit logic, PLC output interposing |
| **Ice-cube relay** | Small plug-in relay (octal, 8/11-pin, or 14-pin) with a clear cover | Panel logic, easy visual inspection |
| **Slim interface relay** | 6 mm to 15 mm wide DIN-rail module with a socket | PLC output interfacing |
| **Control relay (industrial, NEMA)** | Heavy-duty panel relay (e.g., 600 V, 10 A rated) | Machine control panels |
| **Latching (bistable) relay** | Holds its position without continuous coil power | Memory, power-loss retention |
| **Reed relay** | Sealed reed switch in a coil | Low-level, fast signal switching |
| **Time-delay relay** | Adds on-delay or off-delay timing | Sequencing, star-delta changeover |
| **Overload relay** | Thermal or electronic trip device | Motor protection (paired with a contactor) |
| **Safety relay** | Force-guided contacts, monitored, redundant | Emergency stop, guard monitoring |
| **Solid-state relay (SSR)** | No moving parts (compared for contrast) | High-cycle, silent switching |

#### 2.1 Latching Relays

- **Single-coil (set/reset by polarity or pulse):** polarity or pulse direction selects the state.
- **Dual-coil (set coil and reset coil):** a pulse on the set coil closes the contacts, and a pulse on the reset coil opens them.
- **Mechanical latching contactor:** holds closed mechanically, commonly used in lighting control to eliminate coil heat and hum.

#### 2.2 Force-Guided (Mechanically Linked) Contacts

In a **force-guided** relay (IEC 60947-5-1 Annex L, EN 50205), NO and NC contacts are mechanically linked. If an NO contact welds closed, all NC contacts stay open by at least a specified gap (0.5 mm). This lets a safety circuit detect contact failure by monitoring the NC contact. Safety relays and safety-rated contactors use this feature.

---

### 3. Contactors

A contactor resembles a relay but is built for **high current, high voltage, and high switching frequency**, with these distinguishing features:

- **Main (power) contacts** rated for the load current, typically three poles for three-phase loads (1/L1–2/T1, 3/L2–4/T2, 5/L3–6/T3).
- **Arc chutes / arc quenching** structures that split, cool, and extinguish the arc formed when contacts open under load.
- **Auxiliary contacts** (small, low-current NO/NC contacts) used for seal-in, interlock, and PLC feedback.
- **Double-break contacts**, with two break points per pole, to divide arc energy.
- Silver-alloy contact tips (for example, silver-cadmium-oxide or silver-tin-oxide) resistant to welding and erosion.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" width="700" height="320" font-family="Arial, sans-serif" font-size="12">
<title>Three-Pole Contactor Symbol and Terminal Layout (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Three-Pole Contactor Symbol and Terminal Layout (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<line x1="120" y1="60" x2="120" y2="120" />
<line x1="120" y1="120" x2="104" y2="165" />
<line x1="120" y1="180" x2="120" y2="240" />
<line x1="220" y1="60" x2="220" y2="120" />
<line x1="220" y1="120" x2="204" y2="165" />
<line x1="220" y1="180" x2="220" y2="240" />
<line x1="320" y1="60" x2="320" y2="120" />
<line x1="320" y1="120" x2="304" y2="165" />
<line x1="320" y1="180" x2="320" y2="240" />
<line x1="90" y1="150" x2="340" y2="150" stroke-dasharray="6 4" />
<rect x="450" y="120" width="70" height="60" />
<line x1="485" y1="80" x2="485" y2="120" />
<line x1="485" y1="180" x2="485" y2="220" />
<line x1="600" y1="80" x2="600" y2="120" />
<line x1="600" y1="120" x2="588" y2="160" />
<line x1="600" y1="170" x2="600" y2="220" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="120" y="52">1/L1</text>
<text x="220" y="52">3/L2</text>
<text x="320" y="52">5/L3</text>
<text x="120" y="258">2/T1</text>
<text x="220" y="258">4/T2</text>
<text x="320" y="258">6/T3</text>
<text x="485" y="72">A1</text>
<text x="485" y="238">A2</text>
<text x="485" y="155">COIL</text>
<text x="600" y="72">13</text>
<text x="600" y="238">14</text>
<text x="600" y="260">Aux NO</text>
<text x="220" y="285">Main power poles (dashed line = mechanical linkage to coil)</text>
</g>
</svg>

#### 3.1 Relay vs Contactor

| Attribute | Control Relay | Contactor |
| --- | --- | --- |
| Primary purpose | Logic, signal multiplication, isolation | Switching power loads |
| Contact rating | Typically about 3 A to 16 A | Typically from about 9 A to over 1000 A |
| Arc management | Minimal | Arc chutes, magnetic blowout, double-break contacts |
| Pole count | 1 to 4 | Usually 3 or 4 power poles plus auxiliaries |
| Auxiliary add-ons | Rare | Side- or top-mounted aux blocks, surge suppressors, timers |
| Typical mounting | Socket, DIN rail, PCB | Panel or DIN rail |
| Cost and size | Small and inexpensive | Larger and costlier |

The boundary is blurry. Many standards classify any switching device meeting certain power ratings as a contactor.

---

### 4. Coil Characteristics

#### 4.1 AC vs DC Coils

| Property | AC Coil | DC Coil |
| --- | --- | --- |
| Inrush current | High (low impedance when armature is open) | Equal to holding current |
| Holding current | Much lower than inrush once the armature seals | Constant |
| Core design | Laminated, with a **shading ring** to prevent hum and chatter | Solid core |
| Common voltages | 24, 48, 120, 230, 400 VAC | 12, 24, 48, 110 VDC |
| Operating noise | May hum | Quiet |
| Coil burnout risk | Yes, if the armature fails to seat (inrush persists) | Lower |

**Shading ring:** a copper ring on part of the pole face. It creates a phase-shifted flux so total holding force never passes through zero during the AC cycle, which prevents chatter at 50/60 Hz.

#### 4.2 Coil Power and Current

$$I_{coil} = \frac{P_{coil}}{V_{coil}} \quad \text{(DC coil)}$$

**Example:** A DC relay coil rated 0.5 W at 24 VDC draws:

$$I_{coil} = \frac{0.5}{24} \approx 20.8\ \text{mA}$$

For an AC coil, the sealed holding burden is specified in VA, and the inrush VA is several times higher [Inference: the exact inrush multiple varies by contactor size and manufacturer]. Always read the datasheet.

#### 4.3 Coil Voltage Tolerance

IEC and NEMA devices must reliably pull in across a voltage window. Typical specifications (values vary by manufacturer and standard):

- Operating range of about 85 % to 110 % of rated coil voltage for AC contactors.
- Drop-out typically between about 20 % and 75 % of rated voltage.

#### 4.4 Coil Suppression (Flyback Protection)

Switching off an inductive coil produces a voltage spike (inductive kick). The spike energy is:

$$E = \tfrac{1}{2} L I^2$$

and the instantaneous voltage during turn-off is:

$$V = L \frac{di}{dt}$$

An unsuppressed coil can produce spikes of hundreds of volts that damage PLC output transistors and cause electrical noise [Inference: peak magnitude depends on coil inductance, current, and switch characteristics].

| Suppression Method | Applies To | Notes |
| --- | --- | --- |
| **Flyback (freewheel) diode** | DC coil | Placed across the coil, cathode to positive. Simple and effective. Slows drop-out time (can lengthen release time). |
| **Diode + Zener** | DC coil | Faster drop-out than a plain diode |
| **RC snubber** | AC or DC coil | Resistor in series with a capacitor across the coil |
| **Varistor (MOV)** | AC or DC coil | Clamps voltage at a threshold |
| **TVS diode** | DC coil | Fast clamping, bidirectional versions for AC |

**Key Points**

- Many plug-in relay sockets and contactor auxiliary modules include built-in suppression. Check before adding another.
- Place a diode with correct polarity. A reversed diode across a DC coil creates a short circuit when energized.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="Arial, sans-serif" font-size="12">
<title>DC Relay Coil with Flyback Diode (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">DC Relay Coil with Flyback Diode (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<line x1="80" y1="50" x2="80" y2="210" />
<line x1="80" y1="50" x2="200" y2="50" />
<line x1="200" y1="36" x2="200" y2="64" />
<line x1="220" y1="30" x2="220" y2="70" />
<line x1="220" y1="50" x2="320" y2="50" />
<line x1="320" y1="50" x2="320" y2="80" />
<line x1="320" y1="80" x2="440" y2="80" />
<line x1="320" y1="140" x2="440" y2="140" />
<line x1="440" y1="50" x2="440" y2="80" />
<line x1="440" y1="50" x2="560" y2="50" />
<path d="M320 80 q15 15 0 30 q15 15 0 30" stroke-width="3" />
<line x1="440" y1="80" x2="440" y2="100" />
<polygon points="425,100 455,100 440,125" />
<line x1="425" y1="125" x2="455" y2="125" />
<line x1="440" y1="125" x2="440" y2="140" />
<line x1="320" y1="140" x2="320" y2="210" />
<line x1="80" y1="210" x2="320" y2="210" />
<line x1="560" y1="50" x2="560" y2="210" />
<line x1="320" y1="210" x2="560" y2="210" />
</g>
<g fill="currentColor">
<text x="60" y="40">+24 V</text>
<text x="185" y="26">PLC output / switch</text>
<text x="335" y="115">Coil</text>
<text x="465" y="118">Flyback diode (cathode up, toward +V)</text>
<text x="60" y="230">0 V</text>
</g>
</svg>

---

### 5. Contact Systems

#### 5.1 Contact Forms (Arrangements)

| Notation | Name | Description |
| --- | --- | --- |
| **SPST-NO** (Form A) | Single-pole, single-throw, normally open | Closes when energized |
| **SPST-NC** (Form B) | Single-pole, single-throw, normally closed | Opens when energized |
| **SPDT** (Form C) | Single-pole, double-throw (changeover) | One common, one NO, one NC |
| **DPDT** | Double-pole, double-throw | Two independent changeover sets |
| **Make-before-break** | Overlapping changeover | Used in some specialized circuits |
| **Break-before-make** | Standard changeover | Opens before closing, so no momentary short between circuits |

#### 5.2 Contact Materials

| Material | Characteristics |
| --- | --- |
| Silver (Ag) | Excellent conductivity, can sulfide in contaminated atmospheres |
| Silver-nickel (AgNi) | Good wear resistance, general-purpose |
| Silver-cadmium-oxide (AgCdO) | Strong arc resistance, widely used historically (RoHS restricts cadmium in some regions) |
| Silver-tin-oxide (AgSnO₂) | Cadmium-free, high inrush resistance, common for lamp and capacitive loads |
| Gold-plated or gold-flashed | Reliable at low-level (dry-circuit) loads |

#### 5.3 Minimum Load and Dry Circuit Switching

Contacts rated for heavy loads may accumulate surface films that do not clear at tiny currents. Many datasheets specify a minimum switching load (for example, 10 mA at 5 V, with values varying by relay). For milliamp PLC input signals or low-level analog signals, choose **bifurcated (twin) gold-clad contacts** or reed relays.

#### 5.4 Contact Ratings and Utilization Categories (IEC 60947-4-1)

| Category | Load | Duty |
| --- | --- | --- |
| **AC-1** | Non-inductive or slightly inductive loads | Resistive heaters, furnaces |
| **AC-2** | Slip-ring motors | Starting, switching off |
| **AC-3** | Squirrel-cage motors | Starting, switching off running motors |
| **AC-4** | Squirrel-cage motors | Starting, plugging, inching (severe duty) |
| **AC-5a / AC-5b** | Electric discharge and incandescent lamps | Lighting |
| **AC-6a / AC-6b** | Transformers and capacitor banks | Inrush-heavy loads |
| **AC-15** | AC electromagnetic loads (up to 72 VA) | Control circuit switching |
| **DC-1** | Non-inductive DC loads | Resistive DC |
| **DC-3 / DC-5** | DC shunt and series motors | DC motor starting and plugging |
| **DC-13** | DC electromagnets | Control circuit DC coils |

**Key Points**

- A contactor rated 25 A in AC-1 carries a much lower current rating in AC-3 or AC-4. Always select based on the actual load category.
- NEMA (North America) uses size numbers (00, 0, 1, 2, 3, 4, 5…) tied to maximum horsepower ratings. IEC uses current ratings by utilization category, so the two ratings are not interchangeable without checking the datasheet.

---

### 6. Ratings and Selection

#### 6.1 Selection Parameters

| Parameter | Description |
| --- | --- |
| Rated operational voltage ($U_e$) | Maximum voltage on the load circuit |
| Rated operational current ($I_e$) | Continuous current by utilization category |
| Rated insulation voltage ($U_i$) | Dielectric withstand rating |
| Coil voltage and type | AC or DC and its level |
| Number and type of poles | 3P, 4P, plus auxiliaries |
| Electrical life | Operations under rated load (often hundreds of thousands to millions of operations, depending on category) |
| Mechanical life | Operations with no load (typically millions to tens of millions) |
| Switching frequency | Operating cycles per hour |
| Short-circuit coordination | Type 1 or Type 2 coordination with the protective device |

#### 6.2 Contactor Sizing Example

**Example:** Select a contactor for a three-phase 400 V, 7.5 kW squirrel-cage motor under AC-3 duty. Assuming a power factor of 0.85 and an efficiency of 0.90:

$$I = \frac{P}{\sqrt{3} \cdot V \cdot \eta \cdot \cos\varphi}$$



$$I = \frac{7500}{1.732 \times 400 \times 0.90 \times 0.85} \approx 14.2\ \text{A}$$

Choose a contactor with an AC-3 rating of at least 14.2 A. In practice, select the next standard size (for example, 18 A or 25 A) and confirm with the manufacturer's coordination tables. Use the motor nameplate full-load current when available, because it is more accurate than a calculated value.

#### 6.3 Contact Life Estimation

Electrical life falls sharply as load current rises above rating and as inductive loads increase arcing. Manufacturers publish **life curves** showing operations versus breaking current for each utilization category. [Inference: the shape of a life curve is manufacturer- and model-specific.]

---

### 7. Hardwired Relay Logic Using Relays and Contactors

#### 7.1 Basic Logic Functions

| Function | Relay Contact Arrangement |
| --- | --- |
| **AND** | NO contacts in series |
| **OR** | NO contacts in parallel |
| **NOT** | NC contact |
| **NAND** | NC contacts in parallel |
| **NOR** | NC contacts in series |
| **Memory (latch)** | Seal-in contact in parallel with the start condition |

#### 7.2 Motor Start/Stop with Seal-In

```mermaid
flowchart LR
    L1["L1 (control supply)"] --> STOP["STOP PB (NC)"]
    STOP --> NODE{{"Junction"}}
    NODE --> START["START PB (NO)"]
    NODE --> SEAL["K1 aux (NO) seal-in"]
    START --> OL["Overload (NC)"]
    SEAL --> OL
    OL --> COIL["K1 coil"]
    COIL --> L2["L2 / 0 V"]
```

**Sequence of Operation**

1. START pressed: the K1 coil energizes through STOP, START, and the overload contact.
2. K1 main contacts close and power the motor. K1 auxiliary contact 13-14 closes, sealing in around START.
3. START released: the coil stays energized through the seal-in contact.
4. STOP pressed or overload trips: the coil de-energizes and everything returns to rest.

#### 7.3 Reversing Starter with Interlocking

A reversing starter uses two contactors, **KF (forward)** and **KR (reverse)**. Two of the three phases are swapped between them. If both closed simultaneously, the swapped phases would short together.

Protection against this is provided in two layers:

- **Electrical interlock:** an NC auxiliary contact of KF is placed in series with the KR coil, and an NC auxiliary contact of KR is placed in series with the KF coil.
- **Mechanical interlock:** a physical bar or linkage between the two contactors makes simultaneous closing physically impossible.

```mermaid
flowchart TD
    A[FWD PB pressed] --> B{KR aux NC closed?}
    B -- Yes --> C[KF coil energizes]
    B -- No --> D[Blocked by interlock]
    C --> E[KF main contacts close: Motor runs forward]
    C --> F[KF aux NC opens: KR coil blocked]
    G[REV PB pressed] --> H{KF aux NC closed?}
    H -- Yes --> I[KR coil energizes]
    H -- No --> J[Blocked by interlock]
    I --> K[KR main contacts close: Motor runs reverse]
    I --> L[KR aux NC opens: KF coil blocked]
```

**Key Points**

- Both electrical and mechanical interlocks are normally used together for reversing starters, because contact welding or mechanical failure can defeat one layer alone.
- A short **time delay** between direction changes lets the motor decelerate and lets the arc extinguish before the opposite contactor closes.

#### 7.4 Star-Delta (Wye-Delta) Starting

Three contactors and a timer implement reduced-voltage starting:

- **KM1 (main)** connects the supply to the motor.
- **KM2 (star)** connects the windings in star for the starting phase, reducing starting current to roughly one-third of direct-on-line (DOL) current.
- **KM3 (delta)** connects the windings in delta for running.
- A **timer** switches from star to delta after the motor accelerates. KM2 and KM3 are interlocked so they can never be closed together.

**Output (typical sequence)**

| Phase | KM1 | KM2 (Star) | KM3 (Delta) |
| --- | --- | --- | --- |
| Stopped | Off | Off | Off |
| Starting (star) | On | On | Off |
| Transition (open star, brief gap) | On | Off | Off |
| Running (delta) | On | Off | On |

---

### 8. Interfacing with PLCs

#### 8.1 Why Use Interposing Relays and Contactors

PLC output points have limited current capability. For example, a transistor output may handle only about 0.5 A, and a relay output about 2 A, though ratings vary by module. A PLC output typically energizes a **contactor coil (or interposing relay)**, which in turn switches the load.

```mermaid
flowchart LR
    CPU[PLC CPU] --> OUT[PLC Output Module]
    OUT --> COIL[Contactor Coil A1/A2]
    COIL --> MAIN[Contactor Main Contacts]
    MAIN --> LOAD[Motor / Heater / Load]
    AUX[Contactor Aux Contact NO] --> IN[PLC Input Module]
    IN --> CPU
```

#### 8.2 Output Modules and Coil Compatibility

| PLC Output Type | Suitable Coil | Concerns |
| --- | --- | --- |
| **Relay output** | AC or DC coils within the contact rating | Contact life limits, and suppression is still recommended |
| **Transistor (DC)** | DC coils | Needs a flyback diode, and watch the current limit |
| **Triac (AC)** | AC coils | Leakage current can hold in a small coil; check minimum load and inrush rating |

**Triac leakage check:** if the output's off-state leakage current times the coil's impedance produces a voltage above the coil's drop-out threshold, the coil may not release. A bleed resistor across the coil or a relay output resolves this.

#### 8.3 Feedback (Auxiliary) Contacts

Wire a contactor auxiliary NO contact to a PLC input to confirm that the contactor actually closed. The program compares the command (output) against the feedback (input).

```iecst
(* Contactor command with feedback supervision and fault latch *)
VAR
    Run_Cmd        : BOOL;    (* Command to contactor coil (PLC output) *)
    K1_Feedback    : BOOL;    (* Aux NO contact input: TRUE = contactor closed *)
    Fail_To_Close  : BOOL;
    Fail_To_Open   : BOOL;
    Fault_Latched  : BOOL;
    Fault_Reset    : BOOL;
    Close_Timer    : TON;
    Open_Timer     : TOF;
    Open_Check     : TON;
    Open_Check_En  : BOOL;
END_VAR

(* Fail-to-close: command ON but feedback not TRUE after 500 ms *)
Close_Timer(IN := Run_Cmd AND NOT K1_Feedback, PT := T#500ms);
Fail_To_Close := Close_Timer.Q;

(* Fail-to-open (welded contacts): command OFF but feedback still TRUE after 500 ms *)
Open_Check_En := NOT Run_Cmd AND K1_Feedback;
Open_Check(IN := Open_Check_En, PT := T#500ms);
Fail_To_Open := Open_Check.Q;

(* Latch any contactor fault until reset *)
IF Fail_To_Close OR Fail_To_Open THEN
    Fault_Latched := TRUE;
ELSIF Fault_Reset THEN
    Fault_Latched := FALSE;
END_IF;

(* Inhibit the run command while a fault is latched *)
Run_Cmd := Run_Request AND NOT Fault_Latched;
```

[Inference] The declaration of `Run_Request` and the unused `Open_Timer` variable are omitted or left over for brevity. Declare `Run_Request : BOOL` and remove unused variables in production code. Exact syntax and timer behavior may vary between IEC 61131-3 runtimes.

#### 8.4 Ladder Logic Version of Start/Stop with Feedback

```text
| Stop_PB    Start_PB   Overload_OK   Fault_Latched         K1_Cmd |
|---] [---+----] [----+----] [--------]/[--------------------( )---|
|         |           |                                            |
|         | K1_Feedback                                           |
|         +----] [----+                                           |
|                                                                 |
| K1_Cmd    K1_Feedback        TON (500 ms)                       |
|---] [-------]/[------------[Close_Timer]----------------------|
|                                                                 |
| Close_Timer.DN                                  Fault_Latched   |
|---] [-------------------------------------------(L)------------|
|                                                                 |
| Fault_Reset                                     Fault_Latched   |
|---] [-------------------------------------------(U)------------|
```

Using the contactor's own feedback as the seal-in (instead of the command bit) means the circuit seals only if the contactor genuinely closed.

#### 8.5 Dual-Channel Safety Contactor Monitoring

For safety functions, a safety relay or safety PLC controls two series-connected, force-guided contactors. The **external device monitoring (EDM)** or feedback loop wires each contactor's NC auxiliary contact in series into the reset circuit. If either contactor welds, its NC contact stays open and the system cannot be reset. Safety circuits must be designed and validated to the required performance level (ISO 13849-1) or SIL (IEC 62061), and exact architectures depend on the risk assessment.

---

### 9. Electromechanical Relays vs Solid-State Relays and PLC Outputs

| Attribute | Electromechanical Relay | Solid-State Relay |
| --- | --- | --- |
| Isolation | Physical air gap | Optical, magnetic, or semiconductor-based |
| Switching life | Limited by contact wear | Very long, no moving parts |
| Switching speed | Milliseconds (typically 5–20 ms) | Microseconds to a millisecond |
| Off-state leakage | None | Small leakage current present |
| On-state drop | Near zero | About 1 V to 2 V, producing heat |
| Heat dissipation | Low | Needs heat sinking at high current |
| Noise (acoustic/EMI) | Clicks, arcing | Silent, low EMI (zero-cross versions) |
| Surge tolerance | Generally robust | Needs oversizing for inrush loads |
| Failure mode | Often open, or welded closed | Commonly shorted (fails on) |

**Selection guideline:** use EMRs and contactors for occasional switching, high-current loads, and wide-range load types. Use SSRs for high-cycle switching (for example, heater PWM control).

---

### 10. Installation and Wiring Practices

- Mount contactors and relays in the orientation specified by the manufacturer. Some are orientation-sensitive.
- Leave the clearances specified for ventilation and arc venting.
- Tighten terminals to the stated torque. Loose power terminals are a leading cause of overheating.
- Use **wire ferrules** on stranded conductors.
- Group coil and power wiring separately from low-level signal wiring to limit electrical noise.
- Mark every terminal and coil with the schematic reference. IEC coil terminals are **A1/A2**.
- Suppress coils at the coil (not at the switching output) so the transient is clamped locally.
- Coordinate each contactor with its upstream short-circuit protective device and downstream overload relay per the manufacturer's tables.

---

### 11. Maintenance and Troubleshooting

#### 11.1 Common Faults

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Contactor will not pull in | No coil voltage, open overload or interlock contact, blown control fuse, failed coil | Measure voltage at A1/A2, check series NC devices |
| Contactor chatters or hums | Low coil voltage, broken shading ring, dirty or misaligned pole faces | Check voltage under load, inspect and clean the core |
| Coil overheats or burns out | Overvoltage, undervoltage with a stuck armature (AC), wrong coil voltage, high ambient temperature | Verify voltage rating and armature free movement |
| Contacts weld shut | Overload, motor jam, excessive inrush, bounce on closing | Check load current, coil voltage, and sizing for the duty category |
| Contacts pitted or burned | Arcing from inductive loads, undersized device, contact bounce | Replace the contact kit, verify the utilization category |
| Contactor drops out intermittently | Voltage dips, loose wiring, failing PLC output | Monitor coil voltage, tighten terminals, and test the output |
| Motor runs on after STOP | Welded main contacts | Lock out, inspect and replace the contacts or contactor |
| Increased contact resistance or heating | Loose terminals, worn tips | Thermal-imaging inspection, retorque, replace contacts |

#### 11.2 Preventive Maintenance

- Follow lockout/tagout (LOTO) procedures and confirm zero energy before servicing.
- Inspect contact tips for pitting, erosion, and discoloration. Replace tips as a complete set, never one pole alone.
- Verify coil voltage during pull-in.
- Check auxiliary contacts and PLC feedback signals during routine testing.
- Keep devices clean, and do not file silver contacts, because the contact material layer is thin.
- Track the number of operations and replace devices at the manufacturer's rated life [Inference: actual service life depends on duty, load, and environment].

**Key Points**

- Never bypass or "jump" a contactor to test a circuit without a proper procedure and de-energized power section.
- If a contactor in a safety circuit shows any sign of welding or abnormal behavior, replace the whole device rather than repairing it.

---

### 12. Standards Overview

| Standard | Scope |
| --- | --- |
| **IEC 60947-4-1** | Low-voltage contactors and motor starters, electromechanical type |
| **IEC 60947-5-1** | Control circuit devices and switching elements (including auxiliary contacts) |
| **IEC 61810-1** | Electromechanical elementary relays |
| **NEMA ICS 2 / ICS 5** | North American industrial control devices, contactors, and control-circuit ratings |
| **UL 508 / UL 60947-4-1** | Safety listing for industrial control equipment |
| **EN 50205 / IEC 60947-5-1 Annex L** | Relays with forcibly guided (mechanically linked) contacts |
| **IEC 60204-1 / NFPA 79** | Electrical equipment of machines, covering control circuit design |
| **ISO 13849-1 / IEC 62061** | Safety of machinery, functional safety of control systems |

Confirm current editions and regional adoption before applying a standard to a design.

---

**Conclusion**

Electromechanical relays provide galvanic isolation, signal multiplication, and basic logic. Contactors extend the same principle to power switching, with arc management and high-current contacts. Correct selection depends on coil type and voltage, contact form and material, and the utilization category of the load. Reliable systems use proper suppression, interlocking, feedback monitoring, and fail-safe wiring, and they use certified force-guided contacts where safety is involved. In PLC systems, relays and contactors remain the standard interface between low-power outputs and real-world loads.

---

**Related Topics**

- Overload relays and motor protection (thermal and electronic)
- Time-delay relays (on-delay, off-delay, interval, flasher)
- Solid-state relays and hybrid relays
- Motor starter types: DOL, reversing, star-delta, soft starter
- Interlocking circuits and mutual exclusion
- Safety relays, force-guided contacts, and safety PLCs
- Surge suppression for inductive loads
- Sinking and sourcing discrete I/O wiring
- Ladder logic fundamentals: seal-in, one-shots, and timers
- Control transformers, fuses, and short-circuit protective devices
- Control panel design, labeling, and wire numbering