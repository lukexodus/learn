## Timing Relays


A **timing relay** (also called a **time-delay relay**, **timer relay**, or **TDR**) is a control relay that adds a programmed time interval between an input event and a change in its output contacts. The input is usually the application or removal of control voltage at the coil/supply terminals, or a separate trigger signal. The output is one or more contact sets (relay contacts or a solid-state output) whose state changes after the preset delay. Timing relays implement sequencing, delayed starting and stopping, pulse generation, flashing, and anti-recycle protection in hardwired relay logic. In PLC systems, the same functions are implemented in software as timer instructions (TON, TOF, TP, RTO), but external timing relays remain valuable for hardwired safety sequences, star-delta changeover, and functions that must work independently of the PLC.

---

### 1. Fundamentals

#### 1.1 Terminology

| Term | Meaning |
| --- | --- |
| **Delay time (preset)** | The programmed interval between the triggering event and the output change |
| **Timing range** | The adjustable span of a device (for example 0.1 s to 10 min) |
| **Time base / multiplier** | Range selector that scales the dial value (for example ×1 s, ×10 s, ×1 min) |
| **Repeat accuracy** | Variation in delay between identical successive cycles under the same conditions |
| **Setting accuracy** | Difference between the dial setting and the actual delay |
| **Reset time** | Minimum time the relay needs to be de-energized or untriggered to reset the timing cycle fully |
| **Recovery time** | Time after reset before the relay will time accurately again |
| **Trigger** | The event that starts timing (supply applied, supply removed, or separate input) |
| **Time-delayed (TD) contacts** | Contacts that change after the delay |
| **Instantaneous (INST) contacts** | Contacts that change immediately with the coil or supply |

#### 1.2 Contact Nomenclature

Timing-relay contacts are described by their **rest state** and **timed behavior**.

| Abbreviation | Name | Behavior |
| --- | --- | --- |
| **NOTC** | Normally open, timed closed (on-delay NO) | Open at rest. Closes after the delay when timing starts |
| **NCTO** | Normally closed, timed open (on-delay NC) | Closed at rest. Opens after the delay when timing starts |
| **NOTO** | Normally open, timed open (off-delay NO) | Closes instantly on energization. Opens after the delay when the coil is de-energized |
| **NCTC** | Normally closed, timed closed (off-delay NC) | Opens instantly on energization. Closes after the delay when the coil is de-energized |

Naming conventions differ between manufacturers and standards. Some use "TC/TO" to mean "time closing/time opening" while others use "ON-delay/OFF-delay". Always confirm using the device datasheet and its timing diagram.

#### 1.3 Terminal Markings

Under IEC 60947-5-1, supply (coil) terminals are **A1/A2**. Contact terminals use the function digits 15-16-18 for changeover contacts (15 common, 16 NC, 18 NO), and 55-56-58 or 65-66-68 for second sets, though manufacturers vary. Some devices have a trigger or control input terminal (for example **B1**, **B3**, or **S**). Always verify on the device's wiring diagram.

---

### 2. Timing Technologies

| Technology | How It Works | Advantages | Limitations |
| --- | --- | --- | --- |
| **Pneumatic (air-dashpot)** | A bellows or diaphragm meters air through an adjustable needle valve; delay set by valve opening | Mounts on a contactor, no extra power, tolerant of voltage variation | Limited accuracy, shorter range, affected by dust, temperature and humidity, and wears over time |
| **Motor-driven (synchronous motor / clutch)** | A synchronous motor drives gears and a clutch to a cam that closes contacts | Long ranges (minutes to hours), accurate to line frequency | Moving parts, slow reset, requires continuous power during timing |
| **Thermal (bimetallic)** | A heater warms a bimetal strip until it bends and operates contacts | Simple, low cost | Poor accuracy, long reset time, sensitive to ambient temperature (rare today) |
| **Dashpot (fluid)** | Fluid damping in a cylinder delays plunger travel | Simple | Temperature-dependent viscosity and limited accuracy |
| **Analog electronic (RC)** | A resistor-capacitor network charges to a threshold that triggers an output | Low cost, no moving parts, adjustable by potentiometer | Moderate accuracy, drift with temperature and aging, limited range |
| **Digital electronic (microcontroller/oscillator)** | A crystal or internal oscillator feeds a counter | High accuracy and repeatability, wide ranges, multifunction | Requires a stable supply and good surge immunity |
| **Programmable / smart timing relay** | Digital relay with LCD, buttons, or software for functions and ranges | Highly flexible; one device replaces many | Higher cost, configuration needed |

The **RC delay** underlying analog timers follows the capacitor charging equation:

$$V_C(t) = V_s\left(1 - e^{-t/RC}\right)$$

The time to reach a threshold voltage $V_{th}$ is:

$$t = -RC \ln\left(1 - \frac{V_{th}}{V_s}\right)$$

**Example:** With $R = 1\ \text{M}\Omega$, $C = 10\ \mu\text{F}$, a supply of $V_s = 12\ \text{V}$, and a trigger threshold of $V_{th} = 8\ \text{V}$:

$$t = -(1\times10^{6})(10\times10^{-6}) \ln\left(1 - \tfrac{8}{12}\right) = -10 \times \ln(0.333) \approx 10 \times 1.0986 \approx 11.0\ \text{s}$$

[Inference] Real analog timers also have leakage and component tolerances, so measured delays differ from this ideal calculation.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" font-family="Arial, sans-serif" font-size="12">
<title>RC Analog On-Delay Timing Circuit (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">RC Analog On-Delay Timing Circuit (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<line x1="80" y1="70" x2="180" y2="70" />
<path d="M180 70 l10 -12 l20 24 l20 -24 l20 24 l20 -24 l10 12" />
<line x1="280" y1="70" x2="380" y2="70" />
<line x1="380" y1="70" x2="380" y2="110" />
<line x1="360" y1="110" x2="400" y2="110" />
<line x1="360" y1="122" x2="400" y2="122" />
<line x1="380" y1="122" x2="380" y2="230" />
<line x1="80" y1="230" x2="560" y2="230" />
<line x1="80" y1="70" x2="80" y2="230" />
<line x1="380" y1="70" x2="460" y2="70" />
<polygon points="460,50 460,90 500,70" />
<line x1="500" y1="70" x2="540" y2="70" />
<circle cx="560" cy="70" r="20" />
<line x1="560" y1="90" x2="560" y2="230" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="230" y="55">R (adjustable)</text>
<text x="420" y="118">C</text>
<text x="480" y="42">Threshold comparator</text>
<text x="560" y="74" font-weight="bold">K</text>
<text x="560" y="115">Output relay</text>
<text x="80" y="55">+V</text>
<text x="80" y="252">0 V</text>
<text x="320" y="280">Turning R up lengthens the charge time and therefore the delay</text>
</g>
</svg>

---

### 3. Timing Functions

#### 3.1 On-Delay (Delay-On-Operate)

The delay begins when the timer is **energized**. After the preset time, the output changes. When power is removed, the output returns to rest **immediately**.

- **Use:** Delayed start of a second motor, conveyor sequencing, pump priming delays, alarm delays.

#### 3.2 Off-Delay (Delay-On-Release)

The output changes **immediately** when energized (or triggered). When power is removed or the trigger is released, the output stays changed for the preset time, then returns to rest.

- **Use:** Cooling fan run-on after a motor stops, lubrication run-on, lights that stay on after a door closes.
- **Two sub-types:**
  - **Power-off delay (no trigger input):** Timing needs stored energy in the relay (capacitor or battery), so it works only for short delays and requires the supply to remain connected for charging.
  - **Trigger-controlled off-delay (with a separate trigger terminal):** The supply stays connected. Timing starts when the trigger input is removed. This is the more reliable and accurate design.

#### 3.3 One-Shot (Interval, Single Shot)

The output energizes for a **fixed time** after the timer is triggered, then returns to rest regardless of how long the trigger remains.

| Variant | Behavior |
| --- | --- |
| **Interval on (power-triggered)** | Output turns on when power is applied and off after the preset time |
| **One-shot (trigger-controlled)** | Output turns on when the trigger input closes. Timing ends after the preset time |
| **Retriggerable** | A new trigger during timing restarts the interval |
| **Non-retriggerable** | New triggers during timing are ignored |
| **Leading-edge / trailing-edge** | Timing starts on the rising edge (trigger applied) or the falling edge (trigger removed) |

- **Use:** Timed pulse to a counter or solenoid, timed lubrication shot, door-open pulse.

#### 3.4 Repeat Cycle (Flasher / Cycle Timer)

The output alternates ON and OFF while powered, with independently adjustable ON and OFF times.

| Variant | Behavior |
| --- | --- |
| **Delay-on first (OFF-ON)** | The OFF period occurs first after power-up |
| **Pulse-on first (ON-OFF)** | The ON period occurs first after power-up |
| **Symmetrical flasher** | Equal ON and OFF times |
| **Asymmetrical** | Separate adjustment for ON and OFF times |

- **Use:** Flashing pilot lights and beacons, blinking alarms, periodic lubrication or aeration.

#### 3.5 Other Common Functions

| Function | Behavior | Typical Use |
| --- | --- | --- |
| **On-delay and off-delay combined (delay on make and break)** | Delays both energizing and de-energizing of the output | Motor sequencing that needs symmetrical delays |
| **Star-delta (wye-delta) timer** | Two outputs: star contact closes at power-up, star opens after the star time, then a short transition gap precedes the delta contact closing | Reduced-voltage motor starting |
| **Anti-recycle (restart delay)** | Blocks restart for a set time after a stop | Compressor protection, HVAC |
| **Watchdog / missing pulse (pulse monitor)** | Output changes if a periodic trigger fails to arrive within the preset time | Shaft rotation monitoring, conveyor stall detection |
| **Pulse delay / pulse extend** | Delays or lengthens an incoming pulse | Signal conditioning |
| **Ratio / cascade timers** | Output pulse timing derived from the multiple or fraction of another timer | Sequential processes |
| **Calendar / real-time clock (time switch)** | Operates contacts according to hour, day of week, or date | Lighting, scheduled heating |
| **Elapsed-time (hour) meter** | Totalizes the runtime but does not delay contacts | Maintenance scheduling |

#### 3.6 Timing Diagram Summary

```mermaid
flowchart TD
    A[Timing Relay Function] --> B[On-Delay]
    A --> C[Off-Delay]
    A --> D[One-Shot / Interval]
    A --> E[Repeat Cycle / Flasher]
    A --> F[Star-Delta]
    A --> G[Anti-Recycle]
    A --> H[Watchdog / Missing Pulse]
    B --> B1[Delay begins on power-up; output follows after T; resets instantly on power loss]
    C --> C1[Output on immediately; holds for T after power removed]
    D --> D1[Output on for fixed T per trigger]
    E --> E1[Alternating ON and OFF periods while powered]
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="Arial, sans-serif" font-size="12">
<title>Timing Diagrams for On-Delay and Off-Delay (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Timing Diagrams for On-Delay and Off-Delay (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<polyline points="120,90 200,90 200,50 400,50 400,90 600,90" />
<polyline points="120,170 260,170 260,130 400,130 400,170 600,170" />
<line x1="200" y1="100" x2="260" y2="100" stroke-dasharray="4 3" />
<polyline points="120,290 200,290 200,250 400,250 400,290 600,290" />
<polyline points="120,370 200,370 200,330 460,330 460,370 600,370" />
<line x1="400" y1="380" x2="460" y2="380" stroke-dasharray="4 3" />
</g>
<g fill="currentColor">
<text x="20" y="75">Supply (A1-A2)</text>
<text x="20" y="155">On-delay output</text>
<text x="205" y="115">Delay T</text>
<text x="20" y="275">Supply (A1-A2)</text>
<text x="20" y="355">Off-delay output</text>
<text x="405" y="397">Delay T</text>
</g>
</svg>

**Key Points**

- **On-delay:** the timing starts at power-up and ends with the output changing. Power loss resets the cycle immediately.
- **Off-delay:** the output follows the trigger at once and falls back only after the delay once the trigger is removed.
- **Interval and one-shot:** the output duration is fixed by the setting rather than by the trigger duration.
- A relay that offers **multiple functions** by rotary switch can replace several single-function types. Verify the selected function against the timing diagram printed on the device.

---

### 4. Contacts, Outputs, and Ratings

#### 4.1 Output Types

| Output | Description | Considerations |
| --- | --- | --- |
| **Electromechanical relay contacts** | SPDT or DPDT dry contacts | Galvanic isolation, AC/DC capability, finite life |
| **Solid-state (transistor, triac, or SCR)** | No moving parts | Silent, long life, but has leakage current and a minimum load |
| **Instantaneous contact(s)** | Switch with the coil, with no delay | Useful for seal-in or indicators |
| **Mixed outputs** | Timed and instantaneous contacts combined | Common on ice-cube and contactor-mounted timers |

#### 4.2 Supply and Coil Characteristics

| Specification | Notes |
| --- | --- |
| **Supply voltage** | AC, DC, or multi-voltage (for example 24–240 V AC/DC) |
| **Power consumption** | Typically a few VA or watts [Inference: varies by device] |
| **Voltage tolerance** | Often ±10 % to ±15 % of nominal for accurate timing |
| **Frequency** | 50/60 Hz for AC types |
| **Inrush** | Small, but check for solid-state supplies |
| **Isolation** | Between supply, trigger input, and output contacts |

#### 4.3 Contact Ratings

Contact ratings follow the same conventions as general control relays, for example IEC 60947-5-1 categories **AC-15** and **DC-13** and NEMA ratings such as **B300** (pilot duty) for control-relay contacts. Ratings differ widely among products, so check the datasheet for the maximum current, voltage, and minimum switching load.

**Key Points**

- **Solid-state outputs** often leak a small current when OFF. A high-impedance PLC input or a small LED lamp can read this leakage as ON. A bleed resistor or a relay-output model addresses it.
- Timing relays with triac outputs may have a **minimum load current** below which the output may not latch reliably.

---

### 5. Mounting Styles and Form Factors

| Form Factor | Description | Typical Use |
| --- | --- | --- |
| **Plug-in (octal 8-pin, 11-pin, 14-pin)** | Sits in a standard socket, quickly replaceable | Legacy and general panels |
| **DIN-rail module** | Narrow rail-mounted housing, screw or spring terminals | Modern control panels |
| **Contactor-mounted (add-on block)** | Clips onto a contactor and switches auxiliary contacts after the delay | Compact star-delta and sequencing circuits |
| **Surface-mount / chassis** | Screws to a panel | Specialized uses |
| **PCB-mounted** | Soldered onto electronic boards | OEM equipment |
| **Panel-mount (1/16, 1/8 DIN)** | Fits a panel cutout with a front display and keypad | Digital timers and counters |

---

### 6. Settings, Accuracy, and Selection Criteria

#### 6.1 Setting Methods

- **Dial/potentiometer and range switch:** common for analog and simple digital units.
- **Thumbwheel switches or DIP switches:** produce fixed, repeatable settings.
- **Pushbutton keypad with LCD:** programmable units.
- **Software or app configuration (for example NFC or Bluetooth):** newer smart models.
- **Fixed-time versions:** factory-set, tamper-resistant.

For a dial that covers a range from $t_{min}$ to $t_{max}$ with a scale multiplier $M$, the effective delay is:

$$t_{delay} = D \times M$$

where $D$ is the dial reading and $M$ is the selected time-base multiplier.

**Example:** A dial reading of 4.5 with the ×10 s range selected gives $t = 4.5 \times 10 = 45\ \text{s}$. Set the dial toward the middle or upper part of its scale because accuracy is usually better there [Inference: dial linearity varies by device].

#### 6.2 Accuracy Terms

| Term | Meaning | Typical Magnitude |
| --- | --- | --- |
| **Setting accuracy** | Dial error versus the true delay | Often ±5 % to ±10 % (analog), better for digital |
| **Repeat accuracy** | Variation between cycles | Often ±0.5 % to ±2 % [Inference: manufacturer-specific] |
| **Temperature drift** | Change of delay with ambient temperature | Smaller on digital timers |
| **Voltage drift** | Change of delay with supply voltage | Small on regulated electronic timers; larger on RC and pneumatic |

#### 6.3 Selection Checklist

| Criterion | Question |
| --- | --- |
| **Function** | On-delay, off-delay, one-shot, flasher, star-delta, or multifunction? |
| **Timing range** | Does the range cover the shortest and longest delay needed with the setting near mid-scale? |
| **Supply** | Voltage, AC or DC, and frequency; does it match the control circuit? |
| **Trigger** | Supply-triggered or separate trigger input? |
| **Output** | Relay or solid-state? Number of contacts and ratings? |
| **Accuracy and repeatability** | Does the process tolerate the specified error? |
| **Environment** | Temperature, vibration, humidity, dust? |
| **Mounting** | Socket, DIN rail, contactor-mounted, or panel mount? |
| **Standards** | UL, CE, IEC 61812-1 (timing relays) compliance? |
| **Safety role** | Is the function safety-related, and so needs a safety-rated timer? |

---

### 7. Circuit Examples

#### 7.1 On-Delay Sequential Motor Start

Motor M2 must start 10 s after motor M1 to limit inrush on the supply. Timer TD1 (on-delay) is wired in parallel with the M1 contactor coil. Its timed NO contact enables the M2 contactor coil.

```mermaid
flowchart LR
    S[Start M1] --> K1[K1 coil: M1 runs]
    K1 --> TD1[TD1 on-delay timer: 10 s]
    TD1 --> K2[K2 coil: M2 starts after delay]
    STOP[STOP or overload] -. de-energizes .-> K1
    STOP -. de-energizes .-> TD1
```

**Sequence of Operation**

1. Pressing START energizes K1 (and TD1 in parallel). Motor M1 starts and K1 seals in.
2. TD1 begins timing at the moment it is energized.
3. After 10 s, TD1's NOTC contact closes and energizes K2. Motor M2 starts.
4. STOP drops K1 and TD1. TD1's contact opens immediately, so K2 drops and M2 stops.

#### 7.2 Off-Delay Cooling Fan Run-On

A fan must continue for 60 s after the heater is switched off. Use an off-delay timer (trigger-controlled) whose coil follows the heater command.

**Sequence of Operation**

1. The heater is switched ON. The off-delay timer's NO contact closes instantly and the fan runs.
2. The heater is switched OFF. The timer starts its 60 s delay.
3. After 60 s, the contact opens and the fan stops.

#### 7.3 Star-Delta Starter with a Timing Relay

```mermaid
flowchart TD
    A[START pressed] --> B[Close KM1 main and KM2 star]
    B --> C[Star-delta timer starts: star time T1]
    C --> D{T1 elapsed?}
    D -- No --> D
    D -- Yes --> E[Open KM2 star]
    E --> F[Transition time T2: about 50 to 100 ms gap]
    F --> G[Close KM3 delta]
    G --> H[Motor runs in delta]
    H --> I[STOP or overload: open all contactors]
```

- **T1 (star time):** typically a few seconds up to about 30 s depending on the load, set long enough for the motor to approach rated speed.
- **T2 (transition time):** a short gap (often tens of milliseconds, for example 40 to 100 ms, adjustable on many timers) so KM2 is open before KM3 closes. This prevents a phase-to-phase short through both contactors [Inference: the appropriate gap depends on contactor opening time and arc extinction].
- KM2 and KM3 should also carry **electrical NC interlocks** and, where possible, a **mechanical interlock**.

#### 7.4 Anti-Recycle Compressor Protection

A compressor restart is blocked for 3 minutes after shutdown. The timer starts when the compressor stops. Until the delay expires, the timer's contact is open in series with the compressor contactor coil, so a quick re-call from the thermostat cannot restart the compressor against high head pressure.

#### 7.5 Flasher for an Alarm Beacon

A repeat-cycle timer with ON = 0.5 s and OFF = 0.5 s drives the beacon whenever the alarm contact is closed. This gives a 1 Hz flash with a 50 % duty cycle:

$$f = \frac{1}{T_{ON} + T_{OFF}} = \frac{1}{0.5 + 0.5} = 1\ \text{Hz}$$



$$\text{Duty cycle} = \frac{T_{ON}}{T_{ON} + T_{OFF}} \times 100 = 50\ \%$$

#### 7.6 Pneumatic Timer Block on a Contactor

An add-on block clipped to a contactor provides timed contacts that follow the contactor coil. Adjusting the needle valve on the block sets the delay. Pneumatic blocks are available as on-delay or off-delay types. The delay is tied to the contactor's operation and needs no separate supply.

---

### 8. PLC Integration

#### 8.1 External Timing Relay vs PLC Timer

| Consideration | External Timing Relay | PLC Timer Instruction |
| --- | --- | --- |
| **Independence** | Works regardless of PLC state or program | Stops with the PLC |
| **Flexibility** | Fixed function. Change requires rewiring or a dial adjustment | Instantly changed in software |
| **Accuracy** | Depends on the device | Limited by scan time and the timer resolution of the platform |
| **Wiring** | Extra devices, terminals, and panel space | None |
| **Safety function** | Safety-rated timing relays can be certified | Standard PLC timers are not safety-rated |
| **Typical role** | Star-delta, hardwired sequences, safety delay, backup | Machine sequencing, process timing |

**Key Points**

- Use a **safety-rated timing relay or safety PLC** for safety-delayed functions (for example the delay of a Category 1 stop). A standard PLC timer must not be the only means of ensuring a safe delay.
- Standard PLC timers are scan-based. The resolution is therefore related to the scan time and the timer's time base [Inference: the achievable precision varies by platform].

#### 8.2 PLC Timer Types (IEC 61131-3)

| Timer | Behavior | Equivalent Relay Function |
| --- | --- | --- |
| **TON (on-delay)** | Output $Q$ goes TRUE after the input $IN$ has been TRUE for the preset time $PT$. Resets when $IN$ goes FALSE | On-delay |
| **TOF (off-delay)** | $Q$ goes TRUE as soon as $IN$ is TRUE. After $IN$ goes FALSE, $Q$ stays TRUE for $PT$ | Off-delay |
| **TP (pulse)** | $Q$ goes TRUE on a rising edge of $IN$ for a fixed time $PT$, regardless of $IN$ | One-shot (non-retriggerable) |
| **RTO (retentive on-delay, vendor-specific)** | Accumulates time while $IN$ is TRUE and holds the value when $IN$ goes FALSE. Reset by a separate instruction | Accumulating or totalizing timer |

Each IEC timer exposes **$ET$** (elapsed time) as well as **$Q$**. Allen-Bradley timers use **.PRE** (preset), **.ACC** (accumulator), **.EN**, **.TT**, and **.DN** bits, and the exact names and behaviors vary among vendors.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Arial, sans-serif" font-size="12">
<title>IEC 61131-3 TON, TOF, and TP Timing Behavior (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">IEC 61131-3 TON, TOF, and TP Timing Behavior (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<polyline points="120,80 200,80 200,40 440,40 440,80 640,80" />
<polyline points="120,160 300,160 300,120 440,120 440,160 640,160" />
<polyline points="120,240 200,240 200,200 440,200 440,240 640,240" />
<polyline points="120,320 200,320 200,280 560,280 560,320 640,320" />
<line x1="200" y1="170" x2="300" y2="170" stroke-dasharray="4 3" />
<line x1="440" y1="330" x2="560" y2="330" stroke-dasharray="4 3" />
</g>
<g fill="currentColor">
<text x="20" y="65">IN (TON)</text>
<text x="20" y="145">Q (TON)</text>
<text x="20" y="225">IN (TOF)</text>
<text x="20" y="305">Q (TOF)</text>
<text x="235" y="188">PT</text>
<text x="480" y="348">PT</text>
</g>
</svg>

#### 8.3 Ladder Logic Implementations

**On-delay (TON) equivalent:**

```text
| Start_Seq                          TON                         |
|-----] [--------------------[TON  T1  PT=10s]------------------|
|                                                                |
| T1.DN                                              M2_Run      |
|-----] [---------------------------------------------( )--------|
```

**Off-delay (TOF) cooling fan run-on:**

```text
| Heater_On                          TOF                         |
|-----] [--------------------[TOF  T2  PT=60s]------------------|
|                                                                |
| T2.Q                                             Fan_Run       |
|-----] [---------------------------------------------( )--------|
```

#### 8.4 Structured Text Examples

```iecst
(* Timer functions: on-delay, off-delay, pulse, flasher, and anti-recycle *)
VAR
    Start_Seq      : BOOL;
    M1_Run         : BOOL;
    M2_Run         : BOOL;
    Heater_On      : BOOL;
    Fan_Run        : BOOL;
    Alarm_Active   : BOOL;
    Beacon         : BOOL;
    Comp_Call      : BOOL;
    Comp_Run       : BOOL;
    Comp_Running_Prev : BOOL;

    Seq_TON        : TON;    (* On-delay: M2 starts 10 s after M1  *)
    Fan_TOF        : TOF;    (* Off-delay: fan run-on 60 s         *)
    Flash_Off_TON  : TON;    (* Flasher OFF-time timer             *)
    Flash_On_TON   : TON;    (* Flasher ON-time timer              *)
    Flash_State    : BOOL;
    Anti_TON       : TON;    (* Anti-recycle timer                 *)
    Comp_Stop_Trig : F_TRIG;
    Anti_Active    : BOOL;
END_VAR

(* 1. On-delay: M2 follows M1 after 10 s *)
Seq_TON(IN := M1_Run, PT := T#10s);
M2_Run := Seq_TON.Q;

(* 2. Off-delay: fan runs while heater is on and 60 s after *)
Fan_TOF(IN := Heater_On, PT := T#60s);
Fan_Run := Fan_TOF.Q;

(* 3. Flasher: 0.5 s on / 0.5 s off while the alarm is active *)
IF Alarm_Active THEN
    IF NOT Flash_State THEN
        Flash_Off_TON(IN := TRUE, PT := T#500ms);
        Flash_On_TON(IN := FALSE);
        IF Flash_Off_TON.Q THEN
            Flash_State := TRUE;
        END_IF;
    ELSE
        Flash_On_TON(IN := TRUE, PT := T#500ms);
        Flash_Off_TON(IN := FALSE);
        IF Flash_On_TON.Q THEN
            Flash_State := FALSE;
        END_IF;
    END_IF;
ELSE
    Flash_State := FALSE;
    Flash_Off_TON(IN := FALSE);
    Flash_On_TON(IN := FALSE);
END_IF;
Beacon := Alarm_Active AND Flash_State;

(* 4. Anti-recycle: block restart for 180 s after the compressor stops *)
Comp_Stop_Trig(CLK := Comp_Run);          (* falling edge = compressor just stopped *)
Anti_TON(IN := NOT Comp_Run, PT := T#180s);
Anti_Active := NOT Anti_TON.Q;            (* TRUE until 180 s of OFF time elapse *)
Comp_Run := Comp_Call AND NOT Anti_Active;
```

[Inference] Self-referential logic such as `Comp_Run` appearing in both its own condition and its assignment uses the previous scan's value. This is common, but evaluation order and timer behavior vary between IEC 61131-3 runtimes. In the anti-recycle example, `Anti_TON` counts only while `Comp_Run` is FALSE, so the lockout also applies after power-up. Verify on the target platform. The `Comp_Stop_Trig`, `Comp_Running_Prev`, and unused variables are included only as illustration and can be removed.

#### 8.5 Flasher Using a Single Self-Resetting Timer Pattern

A compact alternative uses a single TON that resets itself. The pattern toggles a state bit every 500 ms:

```iecst
VAR
    Tick_TON   : TON;
    Flash_Bit  : BOOL;
END_VAR

Tick_TON(IN := NOT Tick_TON.Q, PT := T#500ms);
IF Tick_TON.Q THEN
    Flash_Bit := NOT Flash_Bit;
END_IF;
```

[Inference] Self-resetting timers (`IN := NOT Tick_TON.Q`) are widely used, but evaluation order differs among runtimes and may cause a missed or doubled tick. Many platforms provide a system clock bit or memory byte (for example a 1 Hz clock) that is more dependable.

#### 8.6 Programming Guidelines

- Use **symbolic names** and document the preset (for example `Seq_Delay_PT`).
- Keep presets in **configurable parameters** (HMI-adjustable) rather than hard-coded where the process may need tuning.
- Drive each timer instance **once** per scan.
- Reset or release retentive timers deliberately, and note that retentive values survive power cycling in some platforms.
- Do not use standard PLC timers as the sole means of a **safety delay**.
- Consider **scan-time effects** for delays shorter than a few scan cycles.

---

### 9. Installation and Wiring Practices

- Verify the **supply voltage and function** against the nameplate before applying power.
- Connect the **trigger** terminal exactly as shown in the wiring diagram. Some trigger inputs are voltage-free (dry contact) and others require supply-level voltage.
- Wire protective **NC contacts** (stop, overload, E-stop) in series with the coil circuit so a break or fault stops the sequence.
- Keep the **reset time** in mind. Cycling supply power faster than the reset time can shorten the next delay.
- Group low-level trigger wiring away from high-current power wiring to limit noise pickup.
- Suppress **inductive loads** switched by the timer contacts (coils, solenoids) with RC snubbers, varistors, or diodes to protect the contacts [Inference: the recommended method depends on load type].
- Include a **label** showing the function, time setting, and tag name so field technicians can match the device to the schematic.
- Lock or seal adjustment dials where tampering would be hazardous, or use fixed-time devices.

---

### 10. Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Delay does not start | No supply, wrong supply voltage, missing trigger, wrong function selected | Check terminals A1/A2, trigger wiring, and the function switch against the timing diagram |
| Output changes immediately instead of after the delay | Dial set to zero, wrong time-range selection, function set to instantaneous or off-delay, welded contacts | Check dial and range, verify the function, inspect contacts |
| Delay shorter or longer than set | Dial misread, wrong range multiplier, drift, low supply voltage, temperature | Verify the multiplier, check supply voltage, replace or recalibrate if drifting |
| Delay varies from cycle to cycle | Insufficient reset time, unstable supply voltage, worn pneumatic bellows or leaking dashpot | Increase the off time between cycles, stabilize the supply, replace the timer |
| Timer resets unexpectedly | Supply dips, loose terminal, intermittent trigger | Monitor the supply, retorque terminals, inspect trigger wiring |
| Off-delay does not hold | Power-off delay type used with an inadequate supply charge, or a trigger-controlled type wired without a trigger | Confirm the model type and wiring, and keep the supply connected for trigger-type devices |
| Solid-state output appears ON when OFF | Leakage current into a high-impedance load | Add a bleed resistor or use a relay output |
| Contacts burned or welded | Inductive load without suppression, current above rating | Add suppression, verify the load and rating, replace the device |
| Star-delta circuit causes a short at changeover | Transition time too short, contactor sticking | Increase the transition delay, check the interlocks, inspect contacts |
| Digital timer shows an error or does not respond | Incorrect configuration, supply outside range, internal fault | Reset to defaults, verify supply, replace the unit |

**Key Points**

- Always **lock out and verify zero energy** before inspecting wiring.
- Check the **timing diagram printed on the device** first. It is the most reliable reference for function behavior.
- Test with a stopwatch or a timer-measurement function at representative supply voltage and temperature to confirm real-world performance.

---

### 11. Standards Overview

| Standard | Scope |
| --- | --- |
| **IEC 61812-1** | Specified-time relays for industrial use, covering time-delay relay requirements and tests |
| **IEC 61810-1** | Electromechanical elementary relays |
| **IEC 60947-5-1** | Control circuit devices and switching elements, including contact ratings |
| **IEC 60947-4-1** | Contactors and motor starters, relevant to contactor-mounted timer blocks |
| **IEC 61131-3** | PLC programming languages, defining the TON, TOF, and TP timer function blocks |
| **UL 508** | Industrial control equipment |
| **UL 60947-5-1** | Control circuit devices (North America) |
| **NEMA ICS 5** | Industrial control relay and pilot device ratings |
| **IEC 60204-1 / NFPA 79** | Electrical equipment of machines, covering control circuit design |
| **ISO 13849-1 / IEC 62061** | Functional safety, relevant to safety-rated time delays |

Confirm current editions and local adoption before applying any standard to a design.

---

**Conclusion**

Timing relays turn a trigger or a change in supply into a precisely delayed, pulsed, or repeated output. The core functions are on-delay, off-delay, one-shot, and repeat-cycle, extended by purpose-built variants such as star-delta, anti-recycle, and watchdog timers. Correct selection depends on the function, timing range, accuracy, supply, output type, and mounting style, while correct application depends on reading the device's timing diagram and wiring the trigger and supply as specified. In PLC systems the same behaviors are implemented with TON, TOF, and TP timers, and external timing relays still earn their place wherever hardwired independence, contactor-level sequencing, or certified safety timing is required.

---

**Related Topics**

- PLC timer and counter instructions (TON, TOF, RTO, TP)
- Star-delta (wye-delta) starter design
- Motor starters and overload relays
- Electromechanical relays and contactors
- Safety relays and safety timers (stop categories 0, 1, and 2)
- Seal-in circuits and sequential control logic
- Phase monitoring and voltage monitoring relays
- Surge and transient suppression for relay coils
- Real-time clocks, time switches, and scheduling
- Control panel design, wiring, and labeling