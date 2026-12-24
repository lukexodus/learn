## Relay and Solid State Outputs

### Overview

A **discrete output** (also called a digital output) is a two-state control signal, ON or OFF, sent from a controller or remote I/O module to a field device such as a contactor coil, solenoid valve, indicator lamp, horn, or interposing relay. The output module converts a logic-level command, received over a backplane or an industrial network (for example EtherNet/IP, PROFINET, or Modbus TCP), into a switched field-level circuit. In doing so it provides **galvanic isolation**, **load-current capability**, and **protection**.

Three switching technologies dominate discrete output modules:

| Technology | Switching element | Typical load supply |
| --- | --- | --- |
| Relay output | Electromechanical contact | AC or DC |
| DC solid-state output | Transistor (MOSFET or BJT) | DC only |
| AC solid-state output | Triac or back-to-back SCR | AC only |

**Key Points**

- Relay outputs switch both AC and DC, tolerate a wide voltage range, and provide a true air gap. They are slow, wear with each operation, and suffer contact degradation under inductive loads.
- Transistor outputs are fast, silent, and have no mechanical wear. They are DC-only and come in sinking (NPN) or sourcing (PNP) polarity.
- Triac outputs are AC-only and have no mechanical wear. They exhibit off-state leakage current, a minimum load requirement, and a voltage drop that generates heat.
- Inductive loads require suppression (flyback diode, RC snubber, or MOV) regardless of technology.
- For networked I/O, the output's **fault action** (what it does on communication loss) matters as much as its electrical rating.

### Output Channel Architecture

Each output point is a chain of functional blocks. The exact implementation varies by manufacturer.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 210" width="780" height="210" font-family="sans-serif" font-size="12" fill="none" stroke="currentColor" stroke-width="1.5">
<title>Discrete Output Channel Architecture (svg_diagram)</title>
<text x="10" y="22" fill="currentColor" stroke="none" font-size="14" font-weight="bold">Discrete Output Channel Architecture (svg_diagram)</text>
<rect x="10" y="70" width="120" height="70" rx="4" />
<text x="70" y="100" text-anchor="middle" fill="currentColor" stroke="none">Backplane /</text>
<text x="70" y="116" text-anchor="middle" fill="currentColor" stroke="none">Network Adapter</text>
<line x1="130" y1="105" x2="160" y2="105" marker-end="url(#arr1)" />
<rect x="165" y="70" width="120" height="70" rx="4" />
<text x="225" y="100" text-anchor="middle" fill="currentColor" stroke="none">Isolation Barrier</text>
<text x="225" y="116" text-anchor="middle" fill="currentColor" stroke="none">(opto / coil gap)</text>
<line x1="285" y1="105" x2="315" y2="105" marker-end="url(#arr1)" />
<rect x="320" y="70" width="130" height="70" rx="4" />
<text x="385" y="95" text-anchor="middle" fill="currentColor" stroke="none">Output Driver</text>
<text x="385" y="111" text-anchor="middle" fill="currentColor" stroke="none">Relay | MOSFET</text>
<text x="385" y="127" text-anchor="middle" fill="currentColor" stroke="none">| Triac</text>
<line x1="450" y1="105" x2="480" y2="105" marker-end="url(#arr1)" />
<rect x="485" y="70" width="140" height="70" rx="4" />
<text x="555" y="95" text-anchor="middle" fill="currentColor" stroke="none">Protection</text>
<text x="555" y="111" text-anchor="middle" fill="currentColor" stroke="none">Fuse / Snubber /</text>
<text x="555" y="127" text-anchor="middle" fill="currentColor" stroke="none">Clamp / Limit</text>
<line x1="625" y1="105" x2="655" y2="105" marker-end="url(#arr1)" />
<rect x="660" y="70" width="110" height="70" rx="4" />
<text x="715" y="100" text-anchor="middle" fill="currentColor" stroke="none">Field Terminal</text>
<text x="715" y="116" text-anchor="middle" fill="currentColor" stroke="none">to Load</text>
<text x="70" y="175" text-anchor="middle" fill="currentColor" stroke="none">Status LED tap</text>
<line x1="70" y1="140" x2="70" y2="162" />
<text x="555" y="175" text-anchor="middle" fill="currentColor" stroke="none">Optional diagnostics</text>
<line x1="555" y1="140" x2="555" y2="162" />
</svg>

### Electromechanical Relay Outputs

#### Construction and Operation

An electromechanical relay contains a **coil**, an **armature**, a return spring, and one or more **contacts**. When the module logic energizes the coil, the resulting magnetic field pulls the armature, closing (or opening) the contact. The coil circuit and the contact circuit are physically separated, so the field circuit is galvanically isolated from the logic side by an air gap and insulation.

#### Contact Forms

| Form | Name | Description |
| --- | --- | --- |
| Form A | SPST-NO | Closes when energized (most common on PLC modules) |
| Form B | SPST-NC | Opens when energized |
| Form C | SPDT | One common, one NO, one NC terminal |

Relay modules are typically offered with **isolated** points (each relay has two independent terminals) or **grouped** points (shared common). Isolated points allow mixed voltages (for example 24 VDC and 230 VAC) on one module.

#### Typical Characteristics

Values below are typical ranges and vary by manufacturer and model. Always consult the datasheet.

| Parameter | Typical range |
| --- | --- |
| Switched voltage | 5–30 VDC and 5–250 VAC |
| Current per point | 2 A (module relays); 5–16 A (discrete relays) |
| Operate time | 5–15 ms |
| Release time | 3–10 ms |
| Contact bounce | 1–5 ms |
| Mechanical life | 10^7 to 10^8 operations |
| Electrical life at rated load | roughly 10^5 operations |
| Coil-to-contact isolation | 1500–4000 V AC |

#### Contact Materials and Minimum Load

- **Silver alloys** (AgNi, AgSnO₂, AgCdO) are used for power switching. They can form an insulating surface film at very low currents.
- **Gold-flashed** contacts suit low-level "dry circuit" signals.
- Many relays specify a **minimum switching load** (for example a few mA at 5 V). Below this, contact resistance may become unstable. Do not use a relay output designed for 2 A mains loads to switch microamp-level analog or logic signals unless the datasheet allows it.

#### AC versus DC Ratings

Relay contacts are rated far lower for DC than for AC at the same voltage. An AC current passes through zero twice per cycle, which extinguishes the arc. A DC arc has no natural zero crossing and can sustain itself across the opening gap, causing erosion, welding, or fire. A contact rated 5 A at 250 VAC may be rated well under 1 A at 110 VDC.

#### Utilization Categories

IEC 60947-5-1 defines utilization categories for control-circuit switching, for example **AC-15** (control of AC electromagnetic loads) and **DC-13** (control of DC electromagnets). Relay and contactor ratings referencing these categories account for inductive behavior rather than only resistive loads.

#### Advantages and Disadvantages

| Advantages | Disadvantages |
| --- | --- |
| Switches AC or DC | Finite electrical life |
| Wide voltage range | Slow operate/release |
| True air-gap isolation | Contact bounce, audible click |
| Very low on-state resistance (negligible heat) | Not suited to frequent cycling |
| No leakage current when open | Contact welding under inrush |
| Tolerates short overloads better than most semiconductors | Larger size per point |

### Solid-State Outputs

Solid-state outputs switch using semiconductors. They have no moving parts, so they have no contact bounce or mechanical wear. They do have finite semiconductor ratings and thermal limits.

#### DC Transistor Outputs: Sinking and Sourcing

A DC output module's switch can be placed on the **high side** (between +V and the output terminal) or the **low side** (between the output terminal and 0 V).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" font-family="sans-serif" font-size="12" fill="none" stroke="currentColor" stroke-width="1.5">
<title>Sourcing and Sinking DC Output Wiring (svg_diagram)</title>
<text x="30" y="22" fill="currentColor" stroke="none" font-size="13" font-weight="bold">Sourcing / PNP / High-Side Output (svg_diagram)</text>
<text x="30" y="42" fill="currentColor" stroke="none">+24 V DC</text>
<line x1="30" y1="50" x2="330" y2="50" />
<line x1="190" y1="50" x2="190" y2="70" />
<rect x="150" y="70" width="80" height="40" />
<text x="190" y="94" text-anchor="middle" fill="currentColor" stroke="none">PNP switch</text>
<line x1="190" y1="110" x2="190" y2="144" />
<circle cx="190" cy="150" r="6" />
<text x="205" y="154" fill="currentColor" stroke="none">OUT</text>
<line x1="190" y1="156" x2="190" y2="190" />
<rect x="150" y="190" width="80" height="40" />
<text x="190" y="214" text-anchor="middle" fill="currentColor" stroke="none">Load</text>
<line x1="190" y1="230" x2="190" y2="260" />
<line x1="30" y1="260" x2="330" y2="260" />
<text x="30" y="278" fill="currentColor" stroke="none">0 V</text>
<text x="245" y="130" fill="currentColor" stroke="none">I flows out of OUT</text>
<g transform="translate(400,0)">
<text x="30" y="22" fill="currentColor" stroke="none" font-size="13" font-weight="bold">Sinking / NPN / Low-Side Output (svg_diagram)</text>
<text x="30" y="42" fill="currentColor" stroke="none">+24 V DC</text>
<line x1="30" y1="50" x2="330" y2="50" />
<line x1="190" y1="50" x2="190" y2="70" />
<rect x="150" y="70" width="80" height="40" />
<text x="190" y="94" text-anchor="middle" fill="currentColor" stroke="none">Load</text>
<line x1="190" y1="110" x2="190" y2="144" />
<circle cx="190" cy="150" r="6" />
<text x="205" y="154" fill="currentColor" stroke="none">OUT</text>
<line x1="190" y1="156" x2="190" y2="190" />
<rect x="150" y="190" width="80" height="40" />
<text x="190" y="214" text-anchor="middle" fill="currentColor" stroke="none">NPN switch</text>
<line x1="190" y1="230" x2="190" y2="260" />
<line x1="30" y1="260" x2="330" y2="260" />
<text x="30" y="278" fill="currentColor" stroke="none">0 V</text>
<text x="245" y="130" fill="currentColor" stroke="none">I flows into OUT</text>
</g>
</svg>

- **Sourcing (PNP, high-side):** the module supplies current out of the output terminal to a load whose other side is at 0 V. The module's V+ terminal must be wired to the field supply.
- **Sinking (NPN, low-side):** the module draws current into the output terminal from a load connected to +V. The module's 0 V terminal must be wired to the field supply.
- When an output drives another electronic device's input (for example a drive's digital input), the polarities must complement. A sourcing output drives a sinking-type input, and a sinking output drives a sourcing-type input.
- Sinking (NPN) is traditionally more common in some Asian markets. Sourcing (PNP) is more common in Europe and North America. This is a general tendency, not a rule.

**DC transistor characteristics** (typical, vary by product):

| Parameter | Typical |
| --- | --- |
| Nominal voltage | 24 VDC (about 5–30 VDC range) |
| Current per point | 0.1–2 A |
| On-state voltage drop | roughly 0.1–1 V |
| Off-state leakage | well under 1 mA (often tens of µA) |
| Response | tens of µs to ~1 ms (module filtering and update rate dominate) |
| Protection | Short-circuit/overload current limiting, thermal shutdown, inductive clamp (model-dependent) |

Transistor outputs are suitable for rapid switching, including high-speed or pulse-train outputs on controllers that provide them. Sustained high-frequency switching of a typical relay or lamp load is not appropriate.

For a MOSFET switch, conduction power dissipation follows:

$$P = I^2 R_{DS(on)}$$

For a bipolar or saturated-switch model with a saturation drop:

$$P = V_{CE(sat)} \cdot I$$

#### AC Solid-State Outputs (Triac / SCR)

AC solid-state output points use a **triac** or a pair of antiparallel SCRs, optically triggered by an optocoupler. Once triggered, the device conducts until the current falls below its **holding current**, which occurs at the next zero crossing of the AC waveform.

Important behaviors:

- **Zero-cross turn-on:** triggering is delayed until the voltage crosses zero to reduce EMI and inrush. The turn-on delay can be up to a half-cycle: $t_{max} = \frac{1}{2f}$, or 8.33 ms at 60 Hz and 10 ms at 50 Hz.
- **Turn-off:** conduction ends at the next current zero, so turn-off delay can also be up to a half-cycle.
- **Off-state leakage:** the snubber network and the semiconductor leak a small current, typically on the order of 0.5–3 mA at line voltage. This is vendor-dependent.
- **Minimum load current:** a very small load may not draw enough current to hold the triac on, which causes flicker or misoperation.
- **On-state voltage drop:** approximately 1–1.6 V, which produces heat.
- **dv/dt and snubbing:** fast voltage transients can false-trigger a triac. Built-in RC snubbers address this at the cost of added leakage.
- **Inductive loads:** the current and voltage are out of phase at turn-off, which stresses the device. Keep within the module's rated power factor and consider external suppression.
- **Failure mode:** semiconductors often fail **shorted** (conducting) under severe overstress. [Inference: this is a commonly observed tendency, not guaranteed for every device.] Design safety-relevant circuits with this in mind.

Power dissipation:

$$P \approx V_T \cdot I_{rms}$$

where $V_T$ is the on-state voltage drop.

#### External Solid-State Relays (SSRs)

An external SSR is a standalone component, usually DIN-rail or panel mounted, with a DC control input (for example 3–32 VDC) driven by a controller output and a power output that switches heavier AC or DC loads. Variants include:

- **AC output SSR** (triac or antiparallel SCR, zero-cross or random-turn-on)
- **DC output SSR** (MOSFET-based)
- **AC/DC photovoltaic MOSFET relay** (typically low-current, signal-level loads)

SSRs with substantial load current require a **heatsink** and thermal derating per the manufacturer's curve. Standards for solid-state relays are given in IEC 62314 (electromechanical elementary relays are covered by IEC 61810-1).

### Comparison

| Feature | Relay | DC Transistor | AC Triac |
| --- | --- | --- | --- |
| Load supply | AC or DC | DC only | AC only |
| Switching speed | ms | µs–ms | up to half-cycle |
| Wear mechanism | Contact erosion | None (thermal/electrical overstress) | None (thermal/electrical overstress) |
| Off-state leakage | None | Very low | Noticeable (mA) |
| On-state drop | Negligible | Low | ~1–1.6 V |
| Inrush tolerance | Good (but welding risk) | Poor to moderate (current limit) | Moderate (surge rating) |
| Isolation | Air gap | Optical | Optical |
| Typical use | Mixed loads, low cycle rates | Valves, contactor coils, pilot lamps, fast switching | AC solenoids, AC lamps, small AC loads |
| Frequent cycling | Not recommended | Excellent | Good |

### Load Characteristics and Suppression

#### Resistive Loads

Heaters and simple lamps (steady-state) are the easiest to switch. Ratings are quoted for resistive loads and are the highest values on the datasheet.

#### Inductive Loads

Coils (contactors, solenoids, relays, motors) store energy:

$$E = \frac{1}{2} L I^2$$

When current is interrupted, the inductor forces current to continue, producing a voltage spike:

$$V = -L \frac{di}{dt}$$

Without suppression, this spike can reach hundreds of volts or more on a DC coil, causing relay contact arcing, transistor avalanche or failure, EMI, and noise coupled into neighboring wiring.

**Suppression methods:**

| Load type | Suppressor | Notes |
| --- | --- | --- |
| DC coil | Flyback (freewheel) diode across coil | Cathode toward +V. Slows dropout. |
| DC coil, faster release | Diode in series with Zener | Clamps at roughly $V_Z + V_F$. |
| AC coil | RC snubber or MOV across coil | Diodes do not apply to AC. |
| Relay contact switching inductive load | RC snubber across load or contact | Reduces arcing. |

The freewheel diode forces decay through the loop with the coil's time constant:

$$i(t) = I_0 e^{-t/\tau}, \quad \tau = \frac{L}{R}$$

A flyback diode lengthens the release time of a relay or solenoid, sometimes by a factor of several. [Inference: the exact increase depends on coil design and diode.] This is a concern when fast dropout is required.

A commonly used starting point for an RC snubber on small AC loads is a series combination of roughly 0.1 µF and around 100 Ω. [Inference: this is a rule of thumb; verify against the load and device datasheet.]

Many DC transistor modules include internal clamping, but it may be limited in energy. The module datasheet specifies the maximum inductive load.

#### Lamp and Motor Loads

- **Tungsten lamps** have cold-resistance inrush that can be 10–15 times steady-state current.
- **Motor** inrush can be 6–10 times full-load current.
- **Capacitive loads** (for example switching power supplies with large input capacitance) produce high-current spikes at turn-on.

Modules typically quote a **surge current** rating (for example 2× for a short interval). Loads with inrush beyond that should be driven through an interposing relay or contactor.

#### Interposing Relays

When load current or voltage exceeds the module rating, a common practice is to use the PLC output to drive a small **interposing relay** or **contactor coil**, which in turn switches the heavy load. A DC transistor output with a flyback diode across the interposing coil is a typical, robust arrangement.

### Ratings and Derating

Discrete output ratings are specified at three levels:

1. **Per point:** maximum continuous current per output.
2. **Per common/group:** maximum total current through a shared common or supply terminal.
3. **Per module:** maximum total current across all points, constrained by backplane current and heat.

Ratings generally derate with ambient temperature and with the number of simultaneously active points.

**Example: Module Current Budget**

A 16-point sourcing module is rated 0.5 A per point and 4 A per module in total.

- Points requested ON simultaneously: 10, each at 0.5 A
- Total: $10 \times 0.5 = 5\,\text{A}$

5 A exceeds the 4 A module limit. At most $4 / 0.5 = 8$ points can run at full rated current at the same time. Redistribute loads, reduce load current, or add another module.

**Example: Relay Life Estimate**

A relay output is rated at 100,000 electrical operations at its rated load. It is cycled once every 30 seconds (one close-and-open per 30 s).

$$\text{Operations per day} = \frac{86{,}400}{30} = 2{,}880$$



$$\text{Life} \approx \frac{100{,}000}{2{,}880} \approx 34.7\ \text{days}$$

This shows why relay outputs are unsuitable for frequent cycling. A solid-state output has no comparable operation-count limit. Operating below the rated load typically extends relay life considerably, according to the manufacturer's life curve.

**Example: Triac Heat Dissipation**

A triac point carries 1.5 A rms with an on-state drop of 1.3 V:

$$P = 1.3 \times 1.5 = 1.95\ \text{W per point}$$

If all 8 points of a module carry this current:

$$P_{module} = 8 \times 1.95 = 15.6\ \text{W}$$

This explains why vendors derate AC solid-state modules with the number of ON points and with temperature. Thermal rise is approximated by:

$$\Delta T = P \cdot R_{\theta}$$

where $R_{\theta}$ is the effective thermal resistance (device to ambient).

**Example: Leakage Current and Bleeder Resistor**

A triac output with 2 mA leakage drives a high-impedance AC load (a small relay with an equivalent resistance of 10 kΩ) on a 120 VAC supply. The voltage across the load when "off" is:

$$V_{load} = I_{leak} \times R_{load} = 0.002 \times 10{,}000 = 20\ \text{V}$$

If the relay's dropout voltage is about 12 V, it may not release. A bleeder resistor $R_b$ in parallel with the load lowers the effective resistance. The parallel resistance must satisfy:

$$R_{par} < \frac{12}{0.002} = 6\ \text{k}\Omega$$

With $R_{load} = 10\ \text{k}\Omega$:

$$\frac{1}{R_b} > \frac{1}{6000} - \frac{1}{10000} \approx 6.67 \times 10^{-5} \Rightarrow R_b < 15\ \text{k}\Omega$$

Choosing $R_b = 10\ \text{k}\Omega$ dissipates, when the load is on:

$$P_b = \frac{120^2}{10{,}000} = 1.44\ \text{W}$$

A resistor rated at least 3 W is appropriate for margin.

### Response Time and Network Latency

For networked I/O, the delay from a controller logic decision to a physical change at the field terminal is a sum of several contributions:

$$t_{total} = t_{scan} + t_{net} + t_{module} + t_{switch}$$

where $t_{scan}$ is the controller program scan or task period, $t_{net}$ is the network update or cycle time (for example the requested packet interval on EtherNet/IP, or the update time of a PROFINET IO cycle), $t_{module}$ is internal module processing and filtering delay, and $t_{switch}$ is the physical turn-on delay of the output element (milliseconds for a relay, microseconds for a transistor, up to a half-cycle for a zero-cross triac).

For a relay output, $t_{switch}$ is a small fraction of $t_{total}$ only if the network and scan times are large. For a transistor output on a fast network, $t_{switch}$ is negligible and the other terms dominate.

### Fail-Safe and Fault Behavior

#### Output State on Communication Loss

When a remote I/O module loses its connection to the controller, a configured behavior determines output state. The terminology is vendor-specific, and behavior varies by product and configuration:

| Behavior | Description |
| --- | --- |
| De-energize / go to OFF | All outputs turn OFF (the usual safe default) |
| Hold last state | Outputs remain in their last commanded state |
| Go to fault value | Outputs take a pre-configured per-point value |

Examples of where this is configured (names vary by vendor and software version):

- **EtherNet/IP I/O modules:** per-point or per-module fault-action and program-action settings, with hold-last-state or user-defined values.
- **PROFINET IO devices:** substitute value or keep-last-value reactions for a controller stop or a connection loss.
- **Modbus devices:** the standard does not define a fallback. Some devices provide a communication-timeout (watchdog) register or setting. [Unverified for any particular device; consult its manual.]

#### Design Considerations

- Wire outputs so the de-energized state is the safe state (for example a valve that closes on loss of power).
- A solid-state output failing shorted can leave a load energized. Safety-critical loads need independent protective measures.
- **Standard** discrete outputs, relay or solid state, are not safety outputs. Safety functions use safety-rated modules or safety relays with forcibly guided (mirror) contacts (see IEC 61810-3 for forcibly guided contacts), and safety PLC outputs with dual-channel architecture and diagnostics.

### Example: Modbus Write Single Coil

A Modbus device exposes discrete outputs as **coils**. Function code `0x05` (Write Single Coil) sets one output. The value `0xFF00` means ON and `0x0000` means OFF.

**Modbus RTU** request to slave 1, coil address 0, ON:

```plaintext
01 05 00 00 FF 00 8C 3A
```

| Field | Value |
| --- | --- |
| Slave address | 01 |
| Function | 05 |
| Coil address | 00 00 |
| Value | FF 00 (ON) |
| CRC-16 | 8C 3A |

**Modbus TCP** equivalent (no CRC; an MBAP header is used):

```plaintext
00 01 00 00 00 06 01 05 00 00 FF 00
```

| Field | Value |
| --- | --- |
| Transaction ID | 00 01 |
| Protocol ID | 00 00 |
| Length | 00 06 |
| Unit ID | 01 |
| PDU | 05 00 00 FF 00 |

A normal response is an echo of the request.

**Output**

A device that supports the command energizes its output point and echoes the request frame. Whether the physical output switches immediately depends on the device's own update cycle and output type.

### Example: Time-Proportional Control with an SSR

Relay and solid-state outputs are often used for slow "time-proportional" (slow PWM) control of heaters. A PID block produces a duty cycle in percent, and the output is pulsed ON for a fraction of a fixed cycle time. The IEC 61131-3 Structured Text sketch below is illustrative. Time arithmetic and conversion functions vary between programming environments.

```plaintext
VAR
    DutyPct    : REAL;                 // 0.0 .. 100.0 from the PID block
    CycleTime  : TIME := T#2S;         // time-proportioning period
    tOn        : TIME;
    tmrCycle   : TON;
    Heater_DO  : BOOL;                 // mapped to the SSR control output
END_VAR

// Clamp the demand
IF DutyPct < 0.0 THEN DutyPct := 0.0; END_IF;
IF DutyPct > 100.0 THEN DutyPct := 100.0; END_IF;

// ON time within the cycle
tOn := REAL_TO_TIME(DutyPct / 100.0 * TIME_TO_REAL(CycleTime));

// Free-running cycle timer
tmrCycle(IN := NOT tmrCycle.Q, PT := CycleTime);

// Output is ON during the first part of each cycle
Heater_DO := tmrCycle.ET < tOn;
```

**Cycle-time guidance:**

- An SSR can use short cycle times (for example 1–2 s, and shorter with zero-cross devices), limited by the heater's thermal response and by the zero-cross half-cycle resolution.
- A relay should use much longer cycle times to limit wear. A cycle of tens of seconds is typical in practice, at the cost of coarser control. [Inference: the exact value depends on relay life and process dynamics.]

### Selection Flow

```mermaid
flowchart TD
    A[Define load] --> B{Load supply type?}
    B -->|AC| C{Cycling frequently or fast response needed?}
    B -->|DC| D{Cycling frequently or fast response needed?}
    B -->|Mixed or unknown voltages| R[Relay output isolated points]
    C -->|Yes| E{Load current within triac rating and above minimum load?}
    C -->|No| R
    E -->|Yes| T[AC solid-state triac output]
    E -->|No, high current| X[Interposing relay or external SSR with heatsink]
    E -->|No, very low current| Y[Add bleeder or use relay]
    D -->|Yes| F{Load current within transistor rating?}
    D -->|No| G{Current and voltage within relay DC rating?}
    F -->|Yes| H[DC transistor output sinking or sourcing as required]
    F -->|No| X
    G -->|Yes| R
    G -->|No| X
    H --> I{Inductive load?}
    T --> I
    R --> I
    X --> I
    I -->|Yes| J[Add flyback diode, RC snubber, or MOV]
    I -->|No| K[Verify inrush and fault action]
    J --> K
```

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Output LED ON, load does not operate | Open load wiring, blown fuse, no field supply | Check field power and fuse, verify polarity |
| Load stays partially energized or dim when "off" | Triac or snubber leakage | Add bleeder resistor, use relay or DC output |
| Relay chatter or buzz | Marginal coil voltage or undersized supply | Check supply and wiring |
| Relay contacts weld closed | Inrush or inductive load beyond rating | Use suppression, interposing relay, or derate |
| Early relay failure | High cycle rate, DC inductive loads | Move to a solid-state output |
| Transistor output fails or trips on current limit | Short circuit, overload, unclamped inductive load | Check wiring and load, add flyback diode |
| Output works but load drops out late | Flyback diode slowing release | Use diode plus Zener, or accept the delay |
| Random noise or logic resets on the module | Unsuppressed inductive switching | Add suppression, separate wiring, improve grounding |
| Triac output flickers on a small load | Load below minimum holding current | Add a dummy load, or use a relay |

### Best Practices

- Match the output technology to the load supply type, current, and cycle rate before selecting the module.
- Always check inrush current and surge-current limits for lamps, motors, and capacitive loads.
- Suppress every inductive load at the load itself, close to the coil.
- Fuse each group per the manufacturer's recommendations, and fuse the field supply.
- Check module-level and group-level current limits as well as per-point limits.
- Configure the fault action of networked I/O explicitly rather than relying on defaults.
- Separate power and signal wiring where practicable, and keep suppression components physically close to the inductive device.
- Document the output type (relay, sinking, sourcing, triac) in the I/O schedule and drawings.
- Do not use standard outputs to implement safety functions.

**Conclusion**

Relay and solid-state outputs are the two fundamental ways a controller drives discrete field devices. Relays offer universal AC/DC compatibility, wide voltage range, and real isolation, but they wear, switch slowly, and need care with DC and inductive loads. Solid-state outputs provide fast, silent, wear-free switching but are restricted to their supply type, have leakage and thermal considerations, and require careful treatment of inductive and inrush loads. Correct selection depends on load type, cycling rate, response requirements, and the fault behavior the process needs when communications fail.

**Related Topics**

- Discrete input types (sinking/sourcing inputs, 24 VDC, 120 VAC)
- Sinking and sourcing compatibility between devices
- IEC 61131-2 electrical characteristics of PLC discrete I/O
- Interposing relays and contactor control circuits
- Inductive load suppression design (RC snubbers, MOVs, TVS diodes)
- Solid-state relay thermal design and heatsink sizing
- High-speed and pulse-train outputs
- Safety relays, forcibly guided contacts, and safe torque off
- Remote I/O fault actions and substitute values (EtherNet/IP, PROFINET, Modbus)
- Output diagnostics: short-circuit, wire-break, and load-loss detection
- Analog outputs (4–20 mA, 0–10 V) compared with discrete outputs