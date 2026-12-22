## Output Current Ratings and Fusing

### Overview

Every PLC digital output module has electrical limits on how much current it can switch and carry. These limits are published as current ratings: per point, per common (group), per module, and often for surge or inrush. The ratings are tied to the output technology (relay, triac, or transistor), the load type, the supply voltage, and the ambient temperature.

Fusing is the complementary protective measure. A fuse or other overcurrent protective device opens the circuit when a fault, such as a short circuit or sustained overload, exceeds what the output device, the wiring, or the load can tolerate. Correct rating analysis prevents nuisance failures during normal operation. Correct fusing limits damage when something goes wrong.

Ratings, derating curves, built-in protection, and fuse arrangements vary by manufacturer, series, and revision. The numeric values below are illustrative. Always verify against the datasheet and installation manual of the specific module.

**Key Points**

- Ratings are layered: a load must satisfy the per-point, per-common, and per-module limits at the same time.
- Inrush, inductive kickback, and temperature can reduce the usable current well below the nominal rating.
- Fuses protect against faults; they are not a substitute for correct load selection.
- A fuse must be sized against three things: the load current, the module/group rating, and the wire ampacity.
- Solid-state outputs (triac and transistor) are far less tolerant of overcurrent than relay contacts, so fuse speed and $I^2t$ coordination matter.

---

### Output Technology and Rating Structure

| Output Type | Typical Switched Voltage | Typical Per-Point Rating (illustrative) | Surge / Inrush Tolerance | Key Rating Concerns |
| --- | --- | --- | --- | --- |
| Relay (electromechanical) | 5–30 VDC, 24–250 VAC | 1–5 A (resistive) | High for short durations, limited by contact welding | AC vs DC rating, inductive derating, contact life, minimum load |
| Triac / AC solid-state | 24–240 VAC | 0.5–2 A | Specified as e.g. 10–20 A for one cycle | Off-state leakage, minimum load, $dV/dt$, $I^2t$ |
| DC transistor (sinking/NPN or sourcing/PNP) | 5–30 VDC | 0.1–2 A | Often a short specified surge (e.g. a few times rated for tens of ms) | Per-common limit, thermal limit, inductive clamping, short-circuit behavior |

### Rating Terminology

**Per-point (per-channel) continuous rating** is the maximum steady current one output may carry. It is usually specified at a stated temperature and load type.

**Per-common (per-group) rating** is the maximum total current through all outputs sharing one common or supply terminal. It is often lower than the arithmetic sum of the per-point ratings. For example, eight 0.5 A points (4 A) may share a 3 A group limit.

**Per-module rating** is the maximum total current for the entire module. It reflects thermal dissipation and internal bus or trace limits.

**Surge (inrush) rating** is a short-duration peak current the output can tolerate, usually stated with a duration and a repetition limit.

**Off-state leakage current** is the small current that flows through a nominally "off" solid-state output. It is typically below 1 mA for DC transistors and larger for triacs with snubbers.

**Minimum load current** is the smallest current a triac or relay output needs to switch reliably.

**Resistive vs. inductive rating** is the current an output can switch with a heater or lamp versus a coil or motor. Inductive and AC power-factor loads often carry lower ratings.

**Temperature derating** is the reduction of permitted current as ambient or internal temperature rises.

---

### Load Characteristics That Affect Usable Current

#### Resistive Loads

For a resistive load, steady-state current follows Ohm's law and the power relationship:

$$I = \frac{P}{V}$$

For example, a 24 VDC, 6 W valve coil draws $I = 6/24 = 0.25$ A.

#### Incandescent Lamp Inrush

A cold tungsten filament has a resistance roughly one-tenth to one-fifteenth of its hot resistance, so turn-on current is much greater than steady-state current:

$$I_{inrush} \approx \frac{V}{R_{cold}} \approx (10\text{ to }15)\times I_{steady}$$

The surge usually decays within a fraction of a second, but it can exceed the per-point surge rating of a transistor output. Replace the lamp with an LED type, add a current limiter, or use an interposing relay.

#### Inductive Loads (Coils, Solenoids, Contactors, Small Motors)

When current through an inductor is interrupted, the collapsing field produces a voltage spike:

$$V = L\frac{di}{dt}$$

Without suppression, this spike can exceed the output's voltage rating and damage a transistor, shorten relay contact life, or cause electrical noise. Typical suppression:

- **DC coils:** a flyback (freewheeling) diode across the coil. This slows drop-out; a diode plus Zener or a TVS device speeds it up.
- **AC coils:** an RC snubber or a metal-oxide varistor (MOV) across the coil.

For a DC coil with a flyback diode, the clamped voltage is approximately:

$$V_{clamp} \approx V_{supply} + V_{F}$$

where $V_F$ is the forward voltage drop of the diode.

AC coils such as contactors and motor starters draw a high **seal-in (inrush) current**, often several times the holding current, for one or more cycles. The module's AC surge rating must cover this peak.

#### Capacitive and Switching-Supply Loads

Loads with input capacitors, such as LED drivers or small power supplies, can draw a large, brief charging current when switched on. Treat them like lamps for inrush analysis.

---

### Building a Current Budget

Verify every condition below for each module:

$$I_{point,k} \le I_{point,max}$$



$$I_{common,j} = \sum_{k \in group\ j} I_{point,k} \le I_{common,max}$$



$$I_{module} = \sum_{j} I_{common,j} \le I_{module,max}$$

Then check inrush against the surge rating and check ambient temperature against the derating curve.

#### Temperature Derating

Many manufacturers specify linear derating between two temperatures. A generic model:

$$I_{allowed}(T) = I_{max} - \left(I_{max} - I_{min}\right)\frac{T - T_{1}}{T_{2} - T_{1}}, \quad T_1 \le T \le T_2$$

where $T_1$ is the temperature up to which the full rating applies and $I_{min}$ is the rating at $T_2$. The actual curve (linear, stepped, or per-mounting-orientation) is manufacturer-specific.

**Example**

A 16-point, 24 VDC sourcing module has these illustrative ratings:

- 0.5 A per point
- 3 A per group of eight points
- 6 A per module at up to 40 °C, derating linearly to 3 A at 60 °C

Loads:

- Group 1: six valves at 0.15 A each, one contactor coil at 0.25 A, one beacon at 0.4 A
- Group 2: eight valves at 0.15 A each

Group sums:

$$I_{G1} = 6(0.15) + 0.25 + 0.4 = 1.55\ \text{A} \le 3\ \text{A}$$



$$I_{G2} = 8(0.15) = 1.20\ \text{A} \le 3\ \text{A}$$

Module total:

$$I_{module} = 1.55 + 1.20 = 2.75\ \text{A}$$

Allowed total at an enclosure temperature of 55 °C:

$$I_{allowed}(55) = 6 - (6-3)\frac{55-40}{60-40} = 6 - 2.25 = 3.75\ \text{A}$$

**Output**

- Per-point: all loads are at or below 0.5 A, so the check passes.
- Per-group: 1.55 A and 1.20 A are both below 3 A, so the check passes.
- Module at 55 °C: 2.75 A is below 3.75 A, so the check passes with about 1 A of margin.

#### Inrush Check Example

A 24 V, 5 W incandescent indicator lamp has these currents:

$$I_{steady} = \frac{5}{24} \approx 0.21\ \text{A}, \qquad I_{inrush} \approx 10 \times 0.21 \approx 2.1\ \text{A}$$

The 2.1 A peak is about four times the 0.5 A continuous point rating. Whether this is acceptable depends on the module's stated surge rating (current, duration, and repetition). If the datasheet does not explicitly allow it, use an LED lamp or an interposing relay.

---

### Fusing Fundamentals

#### Purposes of Output Fusing

1. **Protect the output device.** Transistors and triacs can fail short-circuit or open-circuit within milliseconds of overcurrent.
2. **Protect the wiring.** Conductors must not carry more than their ampacity during a fault.
3. **Protect the load and supply.** A shorted field device can overload a shared field power supply and drop the voltage on other outputs.

#### Built-In vs. External Protection

Manufacturers use different approaches, and some combine several:

- **No protection:** the module relies entirely on external fuses or breakers (common for relay and triac modules).
- **User-replaceable fuses** per group or per point, sometimes with a blown-fuse indicator.
- **Electronic short-circuit/overcurrent limiting** with automatic retry, latching shutdown, or thermal shutdown.

Even where electronic protection exists, the datasheet may still require or recommend external fuses to protect field wiring or to meet codes. An output's built-in protection typically does not protect the wiring downstream.

#### Fuse Selection Criteria

| Criterion | Guidance |
| --- | --- |
| Current rating | Large enough to carry the load continuously, small enough to protect the output and wire |
| Voltage rating | At least equal to the circuit voltage; AC-rated fuses are not automatically suitable for DC |
| Interrupting (breaking) capacity | Greater than the maximum available fault current of the supply |
| Speed characteristic | Fast-acting for solid-state outputs; time-delay (slow-blow) where loads have inrush |
| $I^2t$ | The fuse's clearing $I^2t$ should be lower than the output device's withstand $I^2t$ |
| Form factor | Glass or ceramic cartridge, blade type, DIN-rail fuse terminal block, or electronic circuit protector |

#### Fuse Current Sizing

Fuses are generally not intended to carry their full nominal rating continuously, and many applications load them to about 80% of that rating or less. A common starting equation is:

$$I_{fuse} \ge \frac{I_{load,continuous}}{0.8} = 1.25 \times I_{load,continuous}$$

with an upper bound:

$$I_{fuse} \le \min\left(I_{common,max},\ I_{wire,ampacity}\right)$$

[Inference] The 125%-of-load rule is a widely used practical guideline, not a universal standard. The manufacturer's instruction for the specific module takes priority, as do the fuse maker's derating notes and applicable electrical codes.

**Example**

Using the module from the budget example above:

- Group 1 load is 1.55 A, so $I_{fuse} \ge 1.55/0.8 \approx 1.94$ A. The group rating is 3 A, so a 2.5 A fast-acting fuse falls within the 1.94 A to 3 A window.
- Group 2 load is 1.20 A, so $I_{fuse} \ge 1.5$ A. A 2 A fast-acting fuse is acceptable.

**Output**

- Group 1 uses a 2.5 A fast-acting fuse.
- Group 2 uses a 2 A fast-acting fuse.
- Both are at or below the 3 A group rating and above the 80% sizing floor.

#### Fast-Acting vs. Time-Delay Fuses

- **Fast-acting:** clears quickly on overload, which suits transistor and triac outputs. The tradeoff is that it may open on harmless inrush.
- **Time-delay (slow-blow):** tolerates short surges such as lamp or motor-coil inrush but lets overloads persist longer. It may not clear fast enough to save a solid-state output, so check the $I^2t$ coordination.

#### $I^2t$ Coordination

The $I^2t$ value is the let-through energy:

$$I^2t = \int_{t_0}^{t_1} i(t)^2\,dt$$

For protection of a solid-state output:

$$\left(I^2t\right)_{fuse,\ clearing} < \left(I^2t\right)_{device,\ withstand}$$

**Example:** If a triac output is rated at $0.4\ \text{A}^2\text{s}$ withstand and a candidate fuse has a clearing $I^2t$ of $0.15\ \text{A}^2\text{s}$ at the expected fault current, the fuse should clear before the triac is damaged. A time-delay fuse with a clearing $I^2t$ of $2\ \text{A}^2\text{s}$ would not provide that protection. Fuse $I^2t$ varies with prospective fault current and must be read from the manufacturer's curve.

#### Wire Coordination

The fuse must protect the smallest conductor in its circuit. For example, under the United States National Electrical Code Article 725, Class 1 control circuits have maximum overcurrent protection limits of 7 A for 18 AWG and 10 A for 16 AWG. Verify the current edition and any local amendments. In IEC-based installations, IEC 60204-1 sets requirements for protecting control circuits and conductors. Applicable codes differ by country and installation type.

#### Where to Place the Fuse

- **Sourcing (PNP) modules:** the field supply (positive) feeds the module's group power terminal, so fuse the positive feed to each group.
- **Sinking (NPN) modules:** current flows from the load supply through the load into the output, so fuse the load supply path, typically in the positive line to the loads or the load group.
- **Relay modules:** fuse each contact circuit, or each group fed from a common supply, at the common feed.
- **AC (triac) modules:** fuse the line (hot) conductor feeding the common, and observe polarity conventions.

Per-point fusing gives the best fault isolation and diagnostics at the price of more components and space. Per-group fusing is cheaper but a single fault can drop an entire group. Use per-point or electronic protection for critical, high-current, or hard-to-troubleshoot outputs.

#### Fuse Types Common in PLC Panels

| Type | Typical Use |
| --- | --- |
| 5×20 mm glass or ceramic cartridge | Low-current (up to ~10 A) DIN-rail fuse terminal blocks |
| 10×38 mm midget | Branch circuits up to ~30 A, including control transformer secondaries |
| Blade (automotive) fuse | 24 VDC supply branches on some terminal blocks |
| Class CC and similar UL-listed | Industrial control circuits |
| Miniature circuit breaker (MCB) | Resettable branch protection (check curve type and DC rating) |
| Electronic circuit protector | 24 VDC branches with adjustable trip, active current limiting, and remote signaling |

Electronic protectors can use active current limiting to ride through high capacitive or lamp inrush while still isolating a short.

---

### Fault Behavior by Output Type

**Relay outputs.** A sustained overload or short can weld the contacts closed, so the output stays on even when commanded off. A properly sized upstream fuse is essential to protect both contacts and wiring.

**Triac outputs.** A short circuit can destroy the triac almost instantly, and it often fails shorted (the load stays on). Fast fuses and $I^2t$ coordination are critical.

**Transistor outputs.** Depending on the design, they may include:

- Current limiting with thermal shutdown
- Auto-retry or latching fault behavior
- Diagnostic bits or fault LEDs

The response varies by manufacturer. Some designs reset automatically after the load is cleared, while others require a power cycle or a command from the program.

---

### Interposing Relays and Load Expansion

When load current, voltage, or type exceeds the module's capability, use an interposing relay or solid-state relay:

1. The PLC output drives only the relay coil, well below the per-point rating.
2. The relay contacts switch the heavy load from a properly fused supply.
3. Suppress the coil (flyback diode or snubber) to protect the PLC output from coil kickback.

Do not connect PLC outputs in parallel to increase current capacity unless the manufacturer explicitly allows it. Differences in switching timing and on-state resistance can overload a single channel.

---

### Programming Considerations

#### Reducing Simultaneous Inrush

Energizing many high-inrush loads in the same scan can exceed the per-common surge rating and trip protective devices. Stagger the energization:

```iecst
(* Staggered turn-on of a lamp bank; timer syntax varies by platform *)
tDly2(IN := cmdBank, PT := T#150ms);
tDly3(IN := cmdBank, PT := T#300ms);

Q_Lamp1 := cmdBank;
Q_Lamp2 := tDly2.Q;
Q_Lamp3 := tDly3.Q;
```

#### Using Diagnostic Information

Modules with diagnostic reporting can expose per-group or per-point fault bits (short circuit, overload, blown fuse, wire break, over-temperature). The tag names and data layout are vendor-specific:

```iecst
(* Hypothetical diagnostic tag; real names are vendor-specific *)
alarmOutGroup1 := modDiag_Group1_Fault;

IF alarmOutGroup1 THEN
    sequenceEnable := FALSE;   (* inhibit dependent outputs *)
END_IF;
```

Log the alarm with the group number so maintenance can go directly to the right fuse or load.

---

### Decision Workflow

```mermaid
flowchart TD
    A["Identify load type and voltage"] --> B["Determine continuous current and inrush current"]
    B --> C{"Within per-point rating and surge rating?"}
    C -- "No" --> X["Use interposing relay or contactor, change load type, or select a higher-rated module"]
    C -- "Yes" --> D{"Group sum within per-common rating?"}
    D -- "No" --> Y["Redistribute loads across groups or add a module"]
    D -- "Yes" --> E{"Module total within derated limit at maximum ambient temperature?"}
    E -- "No" --> Z["Improve cooling, reduce load, or add a module"]
    E -- "Yes" --> F["Select fuse: current, voltage, speed, interrupting capacity"]
    F --> G{"Fuse I2t lower than device withstand I2t, and wire protected?"}
    G -- "No" --> H["Choose faster fuse or larger conductor or smaller fuse"]
    G -- "Yes" --> I["Add suppression for inductive loads, label, and document"]
    X --> A
    Y --> D
    Z --> E
    H --> F
```

### Fused Output Group Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Fused Sourcing Output Group (svg_diagram)</title>
<text x="20" y="24" font-size="16" font-weight="bold" fill="currentColor">Fused Sourcing Output Group (svg_diagram)</text>
<rect x="20" y="110" width="110" height="100" fill="none" stroke="currentColor" stroke-width="2" />
<text x="75" y="150" text-anchor="middle" fill="currentColor">24 VDC</text>
<text x="75" y="170" text-anchor="middle" fill="currentColor">Field Supply</text>
<text x="112" y="145" text-anchor="end" fill="currentColor">+</text>
<text x="112" y="205" text-anchor="end" fill="currentColor">0 V</text>
<line x1="130" y1="150" x2="200" y2="150" stroke="currentColor" stroke-width="2" />
<rect x="200" y="138" width="70" height="24" fill="none" stroke="currentColor" stroke-width="2" />
<text x="235" y="155" text-anchor="middle" fill="currentColor">F1 2.5 A</text>
<line x1="270" y1="150" x2="340" y2="150" stroke="currentColor" stroke-width="2" />
<rect x="340" y="60" width="190" height="190" fill="none" stroke="currentColor" stroke-width="2" />
<text x="435" y="76" text-anchor="middle" fill="currentColor">Digital Output Module</text>
<text x="345" y="143" font-size="11" fill="currentColor">VC</text>
<line x1="340" y1="150" x2="380" y2="150" stroke="currentColor" stroke-width="2" />
<line x1="380" y1="95" x2="380" y2="205" stroke="currentColor" stroke-width="2" />
<line x1="380" y1="95" x2="420" y2="95" stroke="currentColor" stroke-width="2" />
<rect x="420" y="82" width="70" height="26" fill="none" stroke="currentColor" stroke-width="2" />
<text x="455" y="100" text-anchor="middle" fill="currentColor">Q0.0</text>
<line x1="490" y1="95" x2="600" y2="95" stroke="currentColor" stroke-width="2" />
<rect x="600" y="80" width="80" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="640" y="100" text-anchor="middle" fill="currentColor">Load 1</text>
<line x1="680" y1="95" x2="720" y2="95" stroke="currentColor" stroke-width="2" />
<line x1="380" y1="150" x2="420" y2="150" stroke="currentColor" stroke-width="2" />
<rect x="420" y="137" width="70" height="26" fill="none" stroke="currentColor" stroke-width="2" />
<text x="455" y="155" text-anchor="middle" fill="currentColor">Q0.1</text>
<line x1="490" y1="150" x2="600" y2="150" stroke="currentColor" stroke-width="2" />
<rect x="600" y="135" width="80" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="640" y="155" text-anchor="middle" fill="currentColor">Load 2</text>
<line x1="680" y1="150" x2="720" y2="150" stroke="currentColor" stroke-width="2" />
<line x1="380" y1="205" x2="420" y2="205" stroke="currentColor" stroke-width="2" />
<rect x="420" y="192" width="70" height="26" fill="none" stroke="currentColor" stroke-width="2" />
<text x="455" y="210" text-anchor="middle" fill="currentColor">Q0.2</text>
<line x1="490" y1="205" x2="600" y2="205" stroke="currentColor" stroke-width="2" />
<rect x="600" y="190" width="80" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="640" y="210" text-anchor="middle" fill="currentColor">Load 3</text>
<line x1="680" y1="205" x2="720" y2="205" stroke="currentColor" stroke-width="2" />
<line x1="720" y1="95" x2="720" y2="290" stroke="currentColor" stroke-width="2" />
<line x1="720" y1="290" x2="75" y2="290" stroke="currentColor" stroke-width="2" />
<line x1="75" y1="290" x2="75" y2="210" stroke="currentColor" stroke-width="2" />
<text x="400" y="310" text-anchor="middle" fill="currentColor">Group sum of Q0.0 to Q0.2 must stay below the per-common rating; F1 protects the group feed</text>
</svg>

---

### Troubleshooting Output Overcurrent Problems

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Group of outputs dead, other groups normal | Blown group fuse or tripped group protection | Check the fuse and indicator, find the shorted or overloaded load, and then replace the fuse with the same type and rating |
| Fuse blows each time a lamp or coil is energized | Inrush exceeds a fast-acting fuse's tolerance | Reduce inrush, use LED lamps, stagger turn-on, or use a time-delay fuse if the output can tolerate it |
| Single output fails shorted (load stays on) | Triac or transistor damaged by overcurrent or inductive spike | Replace the module or channel, add suppression, and verify fuse speed and $I^2t$ |
| Relay output stuck on | Welded contacts from overload or inductive arcing | Replace the module or relay and add a fuse and suppression |
| Small load glows or stays on when output is off | Off-state leakage from a solid-state output | Add a bleeder resistor or use a relay output |
| Output module overheats or resets at high ambient | Total current exceeds the derated module rating | Reduce load, improve cooling, or spread loads across modules |
| Output works, but connected device behaves erratically | Voltage drop from an undersized fuse or conductor | Measure the drop under load and verify wire size and fuse current rating |

Leakage with a bleeder resistor satisfies:

$$R_{bleed} < \frac{V_{dropout}}{I_{leak}}$$

where $V_{dropout}$ is the load's maximum drop-out voltage. Also confirm that the bleeder's power dissipation $P = V^2/R$ is acceptable and that the extra load stays above the module's minimum load current.

#### Maintenance and Safety Practices

- De-energize and lock out the field supply before replacing a fuse. Do not rely on the PLC program to isolate power.
- Replace a blown fuse only after locating the fault; repeated fuse replacement without diagnosis risks damage.
- Replace with the same type, voltage rating, speed class, and current rating.
- Keep spare fuses and record their ratings on the panel drawings and fuse holder labels.
- Verify indicator LEDs and diagnostic bits during commissioning by temporarily simulating a fault, following site safety procedures.

---

### Common Design Mistakes

1. Adding the per-point ratings and assuming the module can carry that total, instead of respecting the per-common and per-module limits.
2. Ignoring lamp, coil, or capacitive inrush that exceeds the surge rating.
3. Omitting flyback diodes or snubbers on inductive loads.
4. Using a fuse with an AC-only voltage rating on a DC circuit.
5. Sizing the fuse to the load but not checking that it protects the conductor and does not exceed the module group rating.
6. Using a slow-blow fuse in front of a solid-state output without checking $I^2t$.
7. Forgetting temperature derating in a sealed or hot enclosure.
8. Paralleling outputs to boost capacity without manufacturer approval.

---

### Design Checklist

1. Identify load type, voltage, continuous current, and inrush.
2. Compare each point against the per-point and surge ratings.
3. Sum the groups and verify the per-common ratings.
4. Sum the module total and apply the derating for the maximum ambient temperature.
5. Decide on fuse placement (per point or per group) and select the type.
6. Size the fuse current, voltage, speed, and interrupting capacity.
7. Verify $I^2t$ coordination for solid-state outputs.
8. Verify conductor ampacity and applicable code limits.
9. Add suppression for inductive loads.
10. Use an interposing relay or contactor where the load exceeds module capability.
11. Map diagnostic bits into alarms.
12. Label fuses and document ratings on the drawings.

**Conclusion**

Output current ratings define what a digital output module can safely deliver under steady, surge, thermal, and load-type conditions, while fusing limits the consequences when those boundaries are exceeded. A robust design checks the point, group, and module limits together, accounts for inrush and inductive effects, and derates for temperature. It then selects fuses that coordinate with the output device, the wiring, and the available fault current. The module datasheet and installation manual remain the authority for exact values and protection requirements.

**Related Topics**

- Sinking and sourcing output wiring
- Relay, triac, and transistor output characteristics
- Inductive load suppression (flyback diodes, RC snubbers, MOVs)
- Interposing relays and solid-state relays
- Output diagnostics and fault reporting
- 24 VDC power distribution and electronic circuit protectors
- Short-circuit current and interrupting capacity
- Wire sizing and overcurrent protection codes (NEC, IEC 60204-1)
- Thermal management and enclosure derating