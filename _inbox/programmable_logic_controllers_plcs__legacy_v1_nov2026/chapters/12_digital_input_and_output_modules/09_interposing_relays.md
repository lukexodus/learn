## Interposing Relays

### Overview

An **interposing relay** is a relay placed between a PLC output (or input) and a field device so that the PLC signal controls the device indirectly. The PLC output energizes only the relay coil, which draws a small current. The relay contacts then switch the actual load, which may need more current, a different voltage, a different type (AC versus DC), or better isolation than the PLC module can provide. The same technique works in the opposite direction on the input side: a relay converts a field signal that the input module cannot accept directly (for example, a 120 VAC or 230 VAC status signal) into a clean contact closure or low-voltage signal.

The term covers several physical forms:

- **Electromechanical relays (EMR)**: a coil moves an armature that closes or opens metal contacts.
- **Solid-state relays (SSR)**: a semiconductor switch (triac, thyristor pair, MOSFET) driven by an optocoupler input, with no moving parts.
- **Slim interface relay modules**: 6 mm to 15 mm wide DIN-rail relays with a plug-in socket, an LED indicator, and often a built-in coil suppression component.
- **Relay output blocks and multi-channel relay boards**: several interposing relays in one housing, often connected to the PLC with a prefabricated cable.
- **Contactors** (used as heavy-duty interposing devices for motors and large loads, covered briefly below).

Relay ratings, coil characteristics, contact materials, terminal layouts, and built-in protection vary by manufacturer, series, and revision. All numeric values below are illustrative and must be verified against the datasheet of the specific relay and the PLC module.

**Key Points**

- An interposing relay lets a low-current PLC output control loads that exceed the output's current, voltage, or type limits.
- The PLC output must only drive the coil. Check the coil current against the per-point rating and the coil voltage against the output supply.
- Every relay coil is an inductive load and needs suppression (flyback diode for DC coils, RC snubber or varistor for AC coils), unless the relay has it built in.
- Contact ratings differ for resistive, inductive, lamp, and DC duty. A relay rated 10 A resistive at 250 VAC may carry far less on a 24 VDC inductive load.
- Relay contacts add a mechanical wear-out mechanism. Contact life must be estimated against the switching rate.
- Solid-state relays suit fast, frequent switching, but have leakage, voltage drop, and heat dissipation to consider.
- Interposing relays add isolation, but the isolation class and working voltage must be verified before mixing hazardous and low-voltage circuits.
- A standard interposing relay is not a safety device. Safety functions require safety-rated relays (positively guided contacts) or certified safety components.

---

### Why Use Interposing Relays

| Need | How the Interposing Relay Helps |
| --- | --- |
| **Higher load current** | The PLC output drives a coil of tens of milliamps; the contacts switch several amperes |
| **Different voltage** | A 24 VDC output switches a 120/230 VAC load through isolated contacts |
| **AC load on a DC output module** | Contacts switch AC without needing an AC output module |
| **Galvanic isolation** | The coil and contacts are separated by an insulating gap |
| **Load protection of the PLC** | Inductive spikes and short circuits occur on the contact side, away from the PLC transistor |
| **Multiple contacts per signal** | One coil operates several contacts (for example, 2 or 4 poles) to switch several circuits at once |
| **Leakage elimination** | Relay contacts have no off-state leakage, unlike triac or transistor outputs |
| **Input signal conversion** | A relay converts a high-voltage field signal into a dry contact that the input module can read |
| **Easy replacement** | A pluggable relay on a socket can be replaced in seconds, protecting the more expensive PLC module |
| **Signal level adaptation** | A relay bridges incompatible sinking/sourcing or voltage conventions |

#### Trade-Offs

| Disadvantage | Detail |
| --- | --- |
| Added hardware and wiring | More components, terminals, panel space, and cost |
| Mechanical wear | Contacts wear out; life is limited by the number of operations |
| Slower response | Operate and release times of roughly 5 to 20 ms for a typical electromechanical relay, plus bounce [Inference] |
| Contact bounce | Brief repeated make/break on closing, which can affect fast counters |
| Coil power | Continuous coil current adds to the supply and output budget |
| Possible leakage and holding issues | Parallel capacitance or indicator LEDs on long cables can partly hold a relay on |
| Failure modes | Contact welding or sticking, coil burnout, contamination |

---

### Relay Fundamentals

#### Coil Parameters

| Parameter | Meaning |
| --- | --- |
| **Rated coil voltage** | Nominal voltage at which the relay is specified to operate (for example, 24 VDC) |
| **Coil resistance** | DC resistance of the winding; for a DC coil, $I_{coil} = V/R_{coil}$ |
| **Rated coil power** | $P = V \cdot I$; typically around 0.2 W to 2 W for small interface relays |
| **Pick-up (operate) voltage** | Minimum voltage at which the relay reliably operates, often about 70% to 80% of rated voltage |
| **Drop-out (release) voltage** | Voltage below which the relay releases, often about 10% to 30% of rated voltage |
| **Operate time** | Time from coil energization to contact closure |
| **Release time** | Time from coil de-energization to contact opening |
| **Coil type** | DC coil, AC coil, or universal; AC and DC coils are generally not interchangeable |

**Example**

A 24 VDC interface relay has a coil resistance of 1,600 Ω.

$$I_{coil} = \frac{24}{1600} = 15\ \text{mA}, \qquad P_{coil} = 24 \times 0.015 = 0.36\ \text{W}$$

**Output**

- The coil draws 15 mA, which is far below a typical 0.5 A transistor output rating.
- A 16-point module with all outputs driving such relays draws $16 \times 15\ \text{mA} = 240\ \text{mA}$ in total, which the group and module budgets must still cover.

#### Contact Arrangements

| Designation | Name | Description |
| --- | --- | --- |
| **SPST-NO / Form A** | Single-pole, single-throw, normally open | One contact that closes when the coil is energized |
| **SPST-NC / Form B** | Single-pole, single-throw, normally closed | One contact that opens when the coil is energized |
| **SPDT / Form C** | Single-pole, double-throw (changeover) | One common terminal, one NO and one NC terminal |
| **DPDT** | Double-pole, double-throw | Two independent changeover contacts, operated together |
| **4PDT** and similar | Four-pole changeover | Four independent changeover contacts |

In schematics, relay terminals are often numbered by convention (A1/A2 for coil terminals; 11/12/14 for a changeover contact where 11 is common, 12 is normally closed, and 14 is normally open). Verify the numbering on the relay's datasheet.

#### Contact Ratings

Datasheets give ratings for specific load types and voltages. Typical entries are:

| Rating | Meaning |
| --- | --- |
| **Rated current (resistive)** | Continuous current at a stated voltage for a purely resistive load |
| **Maximum switching voltage** | Highest voltage that the contacts may interrupt |
| **Maximum switching power** | Product of voltage and current, in W or VA |
| **AC inductive rating** | Reduced current for coils and small motors at a stated power factor |
| **DC inductive rating** | Strongly reduced, because DC arcs persist without a current zero crossing |
| **Lamp / tungsten rating** | Accounts for the roughly 10 to 15 times inrush of cold filaments |
| **Minimum switching load** | Smallest voltage and current for reliable contact operation, for example 5 V and 10 mA |
| **Utilization category** | IEC 60947-5-1 style classes such as AC-12 (resistive), AC-15 (AC electromagnets), DC-12 (resistive DC), and DC-13 (DC electromagnets) |

**Contact material** affects both current capacity and low-level performance:

- **Silver alloys (for example AgNi, AgSnO₂, AgCdO historically)**: good for power switching; may build surface films at very low currents.
- **Gold-plated or gold-flashed contacts**: good for low-level signals (dry circuit, mV and µA range), but not for high power.

Using a power relay for tiny signal currents, or a gold-flashed signal relay for substantial loads, shortens contact life. Choose the contact type to match the load.

#### Contact Life

Electrical life depends on the load type, current, switching rate, and contact material. A common approximation is that life falls steeply as the switched current approaches the rated value, and manufacturers publish life curves. Mechanical life (no load) is much higher than electrical life, with typical illustrative figures of $10^7$ operations mechanical versus $10^5$ operations electrical at rated load [Inference].

Estimated time to reach the electrical life limit:

$$t_{life} = \frac{N_{elec}}{f_{op}}$$

where $N_{elec}$ is the electrical life in operations and $f_{op}$ is the average operation rate.

**Example**

A relay has $N_{elec} = 100{,}000$ operations at the actual load. It cycles once every 30 seconds, 24 hours a day.

$$f_{op} = \frac{1}{30}\ \text{s}^{-1}, \qquad t_{life} = 100{,}000 \times 30\ \text{s} = 3\times10^6\ \text{s} \approx 34.7\ \text{days}$$

**Output**

- The relay reaches its life limit in about five weeks, so this relay is unsuitable for this duty.
- A solid-state relay, a relay with a higher electrical life rating at that load, or a different design would be needed.

---

### Types of Interposing Relays

#### Electromechanical Relays

Best suited for:

- Moderate switching rates (less than about one operation per second in most cases)
- Mixed AC and DC loads
- Very low leakage and low on-state resistance
- Strong isolation between coil and contacts
- Multiple poles from one coil

Limitations: mechanical wear, contact bounce, noise, sensitivity to vibration, and finite operating temperature range.

#### Solid-State Relays

An SSR uses an LED input coupled to a semiconductor output stage. Common types:

| Type | Output Stage | Switches | Notes |
| --- | --- | --- | --- |
| **AC SSR (zero-cross)** | Triac or back-to-back SCRs, switching near the zero crossing of the line voltage | AC loads | Lower noise; poor for phase control; on resistive loads reduces inrush |
| **AC SSR (random-turn-on)** | Triac or SCRs, switching at any point in the cycle | AC inductive loads, phase control | More noise; useful when load needs immediate turn-on |
| **DC SSR** | MOSFET or transistor | DC loads | Observe polarity; inductive spike protection needed |
| **AC/DC MOSFET SSR (photoMOS)** | Back-to-back MOSFETs | Small AC or DC signals | Low leakage; low-current ratings |

SSR characteristics to check:

- **Input control range**: for example 3 to 32 VDC. Verify that the PLC output's on-state and off-state voltages fall inside the specified turn-on and turn-off thresholds.
- **On-state voltage drop** (about 1 to 1.6 V for triac types) and the resulting heat:

$$P_{SSR} \approx V_{on} \cdot I_{load}$$

- **Off-state leakage** (for example, a few mA for an AC SSR). Small loads may glow or fail to drop out.
- **Minimum load** current for proper latching on some triac types.
- **Heat sinking**: required for substantial currents. Derate with ambient temperature.
- **Failure mode**: semiconductors often fail shorted (load stays on), whereas relay contacts may fail welded or open.
- **$dV/dt$ and surge immunity** for inductive loads.

**Example**

An AC SSR with an on-state drop of 1.2 V carries 8 A:

$$P_{SSR} \approx 1.2 \times 8 = 9.6\ \text{W}$$

**Output**

- The SSR must dissipate about 9.6 W as heat, which normally requires a heat sink and adequate panel ventilation.
- An electromechanical relay's contacts, with a drop near 0.05 V at the same current, would dissipate under 1 W.

#### Comparison

| Criterion | Electromechanical Relay | Solid-State Relay |
| --- | --- | --- |
| Switching life | Limited by contact wear | Very high; no moving parts |
| Switching speed | Millisecond range, with bounce | Fast; zero-cross types switch at the next zero crossing |
| On-state drop | Very low | Higher (about 1 V or more for triac types) |
| Heat dissipation | Low | Can be significant; heat sink needed |
| Off-state leakage | None | Present (mA range for triac types) |
| Isolation | Air gap | Optical (opto-isolator) |
| Cost at low current | Low | Often higher |
| Audible noise | Clicks | Silent |
| Vibration tolerance | Moderate | High |
| Typical failure mode | Welded or worn contacts | Often shorted |
| Overcurrent tolerance | High brief surge capability | Limited; needs $I^2t$ protection |

---

### Matching the PLC Output to the Relay Coil

#### Current and Voltage Check

The PLC output must supply the relay coil with:

1. A coil voltage that is within the relay's operating range. For a 24 VDC coil on a 24 VDC output, allow for the output's on-state drop and supply tolerance.
2. A coil current within the per-point and per-common ratings.
3. A turn-off path that suppresses the coil's inductive spike.

For a coil on a transistor output, the coil voltage is:

$$V_{coil} = V_{supply} - V_{drop,out}$$

and for a typical ±10% supply tolerance, the worst-case low voltage still needs to exceed the pick-up voltage.

**Example**

A 24 VDC supply with a −10% tolerance drives a relay with 24 VDC coils. The output module has a 0.5 V on-state drop. The relay's pick-up voltage is 75% of rated.

$$V_{coil,min} = 24(0.90) - 0.5 = 21.1\ \text{V}, \qquad V_{pickup} = 0.75 \times 24 = 18\ \text{V}$$

**Output**

- $21.1\ \text{V} > 18\ \text{V}$, so the coil operates reliably with margin.
- A 12 VDC coil must not be driven directly from the 24 VDC output, because the over-voltage would overheat the coil.

#### Coil Current Budget

$$I_{common} = \sum_{k} I_{coil,k} \le I_{common,max}$$

Include other loads on the same common. With 15 mA coils, even a fully populated 16-point module draws only 240 mA of coil current.

#### Output Type Compatibility

| PLC Output Type | Interposing Relay Notes |
| --- | --- |
| **Sinking (NPN) transistor** | Coil connects between +24 V and the output; flyback diode with cathode to +24 V |
| **Sourcing (PNP) transistor** | Coil connects between the output and 0 V; flyback diode with cathode to the output side |
| **Relay output module** | Can drive larger coils; consider contact ratings; a second relay stage is normally unnecessary unless isolation or contact count is needed |
| **Triac AC output** | Needs an AC coil; leakage can hold the coil partially on; add a bleeder or use a relay output |
| **High-speed or PWM output** | Relays are generally unsuitable; use an SSR or a dedicated driver |

---

### Coil Suppression

A relay coil stores energy $E = \tfrac{1}{2}LI^2$, and releasing it generates a voltage spike at turn-off. Without suppression, the spike can damage a transistor output, create electrical noise, and disturb nearby inputs.

| Coil Type | Suppression | Notes |
| --- | --- | --- |
| **DC coil** | Flyback (freewheeling) diode across the coil | Cheapest and most common; slows release by about 2 to 6 times |
| **DC coil, fast release needed** | Diode plus Zener, or diode plus resistor | Faster release, higher spike |
| **DC coil, non-polarized** | Bidirectional TVS or varistor | Works for either polarity |
| **AC coil** | RC snubber or varistor (MOV) across the coil | A diode cannot be used |

Many interface relay modules and sockets include a built-in diode, an LED, and sometimes a reverse-polarity protection diode. A built-in diode is polarity-sensitive, so wiring the coil the wrong way round can short the supply.

Diode orientation depends on the PLC output type:

- **Sinking output:** diode cathode to the +24 V side of the coil, anode to the output side.
- **Sourcing output:** diode cathode to the output side of the coil, anode to the 0 V side.

For the complete coverage of inductive suppression, refer to the technique called *driving inductive loads* (flyback diodes, Zener clamps, RC snubbers, and varistors).

#### Release Time Increase

With a plain flyback diode across a DC coil, the current decays through the coil resistance with time constant $\tau = L/R$, so the relay releases more slowly than without a diode. For release-time-critical applications, the release time can be shortened with a diode plus Zener or diode plus resistor, at the cost of a higher voltage at the output terminal, which must remain below the output's rated maximum.

---

### Wiring Configurations

#### DC Sinking Output Driving a DC Relay Coil

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Sinking Output Driving an Interposing Relay (svg_diagram)</title>
<text x="20" y="24" font-size="16" font-weight="bold" fill="currentColor">Sinking Output Driving an Interposing Relay (svg_diagram)</text>
<text x="20" y="68" fill="currentColor">+24 V</text>
<line x1="80" y1="64" x2="420" y2="64" stroke="currentColor" stroke-width="2" />
<line x1="180" y1="64" x2="180" y2="100" stroke="currentColor" stroke-width="2" />
<rect x="160" y="100" width="40" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<text x="150" y="140" text-anchor="end" fill="currentColor">Relay coil A1/A2</text>
<line x1="180" y1="170" x2="180" y2="230" stroke="currentColor" stroke-width="2" />
<line x1="300" y1="64" x2="300" y2="104" stroke="currentColor" stroke-width="2" />
<line x1="286" y1="104" x2="314" y2="104" stroke="currentColor" stroke-width="2" />
<polygon points="286,150 314,150 300,108" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="300" y1="150" x2="300" y2="230" stroke="currentColor" stroke-width="2" />
<text x="325" y="132" fill="currentColor">D1</text>
<line x1="180" y1="230" x2="300" y2="230" stroke="currentColor" stroke-width="2" />
<circle cx="180" cy="230" r="4" fill="currentColor" />
<line x1="180" y1="230" x2="180" y2="262" stroke="currentColor" stroke-width="2" />
<rect x="80" y="262" width="200" height="56" fill="none" stroke="currentColor" stroke-width="2" />
<text x="180" y="285" text-anchor="middle" fill="currentColor">PLC Output Q0.0</text>
<text x="180" y="304" text-anchor="middle" fill="currentColor">Sinking transistor to 0 V</text>
<rect x="470" y="90" width="260" height="130" fill="none" stroke="currentColor" stroke-width="2" />
<text x="600" y="112" text-anchor="middle" font-weight="bold" fill="currentColor">Relay contact side</text>
<text x="485" y="140" fill="currentColor">Contact 11 / 14 switches</text>
<text x="485" y="160" fill="currentColor">the field load from its own</text>
<text x="485" y="180" fill="currentColor">supply (AC or DC), fused</text>
<text x="485" y="200" fill="currentColor">separately from the PLC.</text>
<line x1="200" y1="135" x2="470" y2="135" stroke="currentColor" stroke-width="1" stroke-dasharray="5 4" />
<text x="335" y="128" text-anchor="middle" font-size="11" fill="currentColor">mechanical link</text>
<text x="400" y="345" text-anchor="middle" font-size="12" fill="currentColor">Mount D1 across the coil terminals. A reversed diode shorts the supply when Q0.0 turns on.</text>
</svg>

#### Sourcing Output Driving a DC Relay Coil

The coil connects between the output and 0 V. The diode cathode goes to the output side of the coil and its anode to the 0 V side.

#### Switching a Higher-Voltage Load

The PLC output energizes the coil from the 24 VDC control or field supply. The relay contact, which is isolated from the coil, carries the load circuit from a separate supply, which may be 120/230 VAC. The load circuit has its own protective device, sized for the load and the wire.

The isolation between the coil and contacts of the relay must be rated for the highest voltage involved. If hazardous voltage is switched next to a PLC at extra-low voltage, the relay's **insulation class, working voltage, and creepage and clearance** must satisfy the applicable standard (for example, IEC 61010-1, IEC 60664-1, IEC 60947-5-1, or the machine standard IEC 60204-1). Do not run mains conductors and extra-low-voltage conductors through the same terminal group without the proper barriers and spacing.

#### Using Multiple Contacts

A multi-pole relay can:

- Switch several loads together (for example, a valve and a pilot lamp).
- Provide a contact for a feedback input to the PLC.
- Switch both lines (phase and neutral) for a load that must be fully isolated.

Keep circuits of different voltage classes on separate poles with the manufacturer's recommended spacing, and verify that different voltage classes sharing one relay are permitted by its insulation rating.

#### Feedback to the PLC

A common pattern uses a second (auxiliary) contact on the interposing relay, wired to a PLC input. The program compares the command to the feedback and can raise an alarm if the relay fails to operate, welds, or loses power.

```iecst
(* Illustrative tags; real names are vendor-specific *)
(* Q_K1_Coil  : PLC output driving the interposing relay coil *)
(* I_K1_Fbk   : PLC input wired to the relay's auxiliary contact *)

tFbkOn(IN := Q_K1_Coil AND NOT I_K1_Fbk, PT := T#100ms);   (* commanded ON, no feedback *)
tFbkOff(IN := NOT Q_K1_Coil AND I_K1_Fbk, PT := T#100ms);  (* commanded OFF, still fed back *)

alarmK1NoOperate := tFbkOn.Q;
alarmK1Welded    := tFbkOff.Q;
```

The delay must exceed the relay's operate and release times plus bounce, so that normal transitions do not trigger alarms.

---

### Contact Protection and Load Considerations

Switching loads through the relay moves the stress from the PLC module to the relay contacts. The contacts therefore need the same attention that the PLC output would have needed.

| Load | Concern | Contact-Side Measure |
| --- | --- | --- |
| **DC inductive load** | Sustained arcing; contact erosion and welding | Diode, diode plus Zener, or varistor across the load; use a relay with a DC inductive rating |
| **AC inductive load** | Arcing on break and inrush on make | RC snubber or MOV across the load; derate |
| **Incandescent lamp** | Roughly 10 to 15 times inrush on make | Use a lamp-rated relay, LED lamps, or inrush limiting |
| **Capacitive/electronic load** | High capacitor charging current | Soft-start, NTC thermistor, or a relay with a suitable rating |
| **Motor** | High inrush and inductive kickback | Use a contactor sized for the motor starting duty category |
| **Low-level signal** | Contact film resistance | Gold-flashed contacts or a relay with a minimum-load rating that fits |

**Contact-side suppression placement.** Place suppression directly across the load, not across the relay contacts. A capacitor or RC network across the contacts allows leakage current through the load when the contact is open, which may keep a sensitive load, such as an indicator or small coil, partially energized.

**Derating for DC loads.** A DC rating is usually much lower than an AC rating because DC arcs do not extinguish at a current zero crossing. Do not assume that a 250 VAC rating applies to DC.

**Example**

A relay datasheet gives:

- 8 A at 250 VAC resistive
- 8 A at 30 VDC resistive
- 0.2 A at 110 VDC resistive
- DC-13 duty: reduced further (value read from the datasheet)

A 24 VDC valve coil of 0.5 A is switched by this relay, with a flyback diode across the valve.

**Output**

- At 24 VDC, the relay's resistive rating covers 0.5 A with ample margin.
- The valve is inductive, so the relay's inductive DC rating or life curve at 24 VDC and 0.5 A should be consulted for contact life.
- A 110 VDC load is far more demanding, with only 0.2 A resistive rating; do not assume that 8 A is available at higher DC voltages.

---

### Input-Side Interposing Relays

Interposing relays on the input side serve to convert or isolate signals that the input module cannot safely accept:

| Situation | Relay Solution |
| --- | --- |
| **120/230 VAC signal into a 24 VDC input module** | The AC signal energizes an AC-rated coil; a contact (powered from the 24 VDC supply) closes to the PLC input |
| **Different DC voltage** | A coil rated for the signal voltage; a contact feeds the PLC input |
| **Signal needing galvanic separation** | The relay provides isolation between field wiring and PLC |
| **Wrong polarity (sinking/sourcing mismatch)** | A relay contact gives a dry contact usable with either input type |
| **Weak or leaky source** | The relay presents a defined contact state to the input |

Use these precautions:

- Verify that the relay coil voltage matches the field signal, including its tolerance and any residual voltage when "off".
- Cable capacitance on long AC runs can hold a coil on through leakage; a bleeder resistor or an appropriately sized coil prevents this.
- The contact on the PLC side is a *dry contact*, so a wetting current from the PLC input supply keeps the contact surface clean. A minimum-load rating compatible with typical input currents (a few milliamps at 24 VDC) is important. Gold-flashed contacts are often chosen for this reason.
- A relay adds a few milliseconds of delay and possible bounce, so check the input module's filter settings.

---

### Interposing Relay Selection Procedure

```mermaid
flowchart TD
    A["Identify load: voltage, type, steady current, inrush"] --> B["Choose relay type: EMR or SSR"]
    B --> C{"Switching rate high or life critical?"}
    C -- "Yes" --> D["Consider SSR or high-life relay; check leakage, heat, and minimum load"]
    C -- "No" --> E["Electromechanical relay is typically sufficient"]
    D --> F["Select contact rating for load type: resistive, inductive, lamp, DC"]
    E --> F
    F --> G{"Contact rating and life acceptable at actual voltage and current?"}
    G -- "No" --> H["Select larger relay, contactor, or different technology"]
    G -- "Yes" --> I["Select coil voltage and check PLC output current and voltage"]
    H --> F
    I --> J{"Coil current within per-point and per-common ratings?"}
    J -- "No" --> K["Use lower-power coil, SSR input, or additional driver stage"]
    J -- "Yes" --> L["Add coil suppression and contact-side suppression"]
    K --> I
    L --> M["Check insulation class, working voltage, and spacing between circuits"]
    M --> N["Add fusing, feedback contact, labeling, and documentation"]
```

---

### Relay Output Alternatives

| Option | When to Prefer It |
| --- | --- |
| **PLC relay output module** | A few loads of moderate current; no extra hardware; isolated outputs |
| **Transistor output + interposing relay** | Many outputs, mixed loads, or relays that must be pluggable and easy to replace |
| **Transistor output + SSR** | Frequent switching, silent operation, or fast response |
| **Triac module** | AC loads at low-to-moderate current with high switching rate; leakage acceptable |
| **Contactor** | Motors and high-current loads needing high capacity |
| **Remote relay I/O block** | Loads distributed across a plant, needing one fieldbus connection |

Using a PLC's built-in relay output is not always better than interposing relays. Replacing a worn relay output typically means replacing a PLC module or channel, whereas a socketed interposing relay is a small, low-cost item.

---

### Interposing Relays vs. Contactors and Safety Relays

| Device | Function | Notes |
| --- | --- | --- |
| **Interposing (interface) relay** | Signal-level switching of small to moderate loads | Coil driven by PLC; no safety function by itself |
| **Contactor** | Switching high-current loads, such as motors and heaters | Larger contacts, arc chutes, auxiliary contacts; coils may be 24 VDC or AC |
| **Safety relay (force-guided contacts)** | Implements safety functions in a monitored way | Mechanically linked NO and NC contacts allow detecting welded contacts; certified under standards such as ISO 13849-1 |
| **Motor starter / overload relay** | Motor control with thermal or electronic overload protection | Protection function, not a PLC interface device |

A standard interposing relay can control a contactor coil, but a standard relay and standard PLC output do not by themselves meet a safety integrity requirement. Safety functions need certified safety devices and design methods according to the machine's risk assessment.

---

### Installation Practices

- **Use sockets with retention clips and an LED indicator.** Indicator LEDs help troubleshooting and show coil state, not contact state.
- **Group by voltage class.** Keep 24 VDC relays and mains-switching relays in different sections or separated by barriers.
- **Keep wiring tidy.** Use common bridging bars or jumper links for coil commons to reduce wiring.
- **Use prefabricated cables** between PLC output modules and relay blocks to reduce miswiring.
- **Check mounting orientation and spacing.** Some relays require spacing for heat dissipation, and SSRs require space or a heat sink.
- **Separate relay wiring from analog and communication cabling.** Relay coils and contacts generate noise.
- **Label each relay** with its PLC address, function, and the circuit it serves.
- **Use finger-safe terminals** and covers where mains voltage is present.
- **Provide overcurrent protection** for the load side of each relay, sized for the contact rating and the wire.
- **Allow for replacement.** Stock spare relays of the same type and keep a record of ratings.
- **Mind the environment.** Dust, humidity, vibration, and temperature affect contact reliability and coil ratings.

---

### Programming Considerations

#### Accounting for Relay Delay

An output commanded in the PLC does not move the load at the same instant. Operate and release times, plus bounce, should be treated as part of the process timing.

```iecst
(* Allow for relay operate time before assuming the load is energized *)
tOperate(IN := Q_ValveRelay, PT := T#30ms);   (* time constant chosen from the relay datasheet and margin *)
valveEnergized := tOperate.Q;
```

#### Limiting Switching Rate

To protect contacts and reduce wear, enforce a minimum cycle time or off-time:

```iecst
(* Minimum off time before re-energizing the relay; timer syntax varies by platform *)
tOffGuard(IN := NOT Q_K1_Coil, PT := T#500ms);
Q_K1_Coil := cmdK1 AND (tOffGuard.Q OR Q_K1_Coil);
```

#### Cycle Counting for Predictive Maintenance

```iecst
(* rtCmd is an R_TRIG instance; names are illustrative *)
rtCmd(CLK := Q_K1_Coil);
IF rtCmd.Q THEN
    cycleCount := cycleCount + 1;
END_IF;

IF cycleCount >= (RELAY_LIFE_LIMIT * 8 / 10) THEN
    warnReplaceRelay := TRUE;    (* 80% of rated electrical life *)
END_IF;
```

#### Avoiding Chatter

Do not drive a relay coil directly from a noisy or rapidly toggling logic result. Add a debounce or minimum on-time so that the coil does not chatter, which would damage contacts and shorten the life of both the coil and the PLC output.

```iecst
tMinOn(IN := cmdRelay, PT := T#200ms);   (* retains the command for a minimum on-time *)
Q_Relay := cmdRelay OR (tMinOn.Q AND Q_Relay);
```

[Inference] The exact timer behavior and pulse-retention approach depend on the PLC platform. Use the platform's documented timer function blocks and test the result.

---

### Commissioning Checks

1. Verify coil voltage rating and polarity before applying power.
2. Confirm that the PLC output type (sinking or sourcing) matches the coil wiring and diode orientation.
3. Measure coil current and compare with the output's per-point and per-common ratings.
4. Confirm coil suppression is installed and correctly oriented.
5. Switch the output from the programming tool and check that the relay operates, the LED indicates, and the load responds.
6. Verify the contact-side voltage, fuse, and wiring before applying load power.
7. Measure load current and compare with the contact rating for the load type.
8. Verify feedback contacts and alarm logic by simulating fault conditions.
9. Verify clearance and separation between voltage classes.
10. Record relay type, coil voltage, contact rating, and fuse values on the drawings.

---

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Relay does not operate when output is ON | Coil wiring error, wrong coil voltage, blown group fuse, or failed output | Measure coil voltage at the relay; check polarity, supply, and output diagnostics |
| Relay chatters or buzzes | Low coil voltage, noisy command, or AC coil with a shorted shading ring | Check supply voltage during operation; add debounce in program; replace relay |
| Relay stays on after output turns OFF | Leakage current from the output or long cable, welded contacts, or a missing coil suppression path | Measure coil voltage with output OFF; add bleeder resistor; check contacts |
| Load stays on when relay is de-energized | Welded or stuck contacts | Isolate and replace the relay; add contact-side suppression and correct sizing |
| PLC output module damaged | Coil spike without suppression, or reversed diode | Replace the module; add or correct the diode |
| Relay contacts pitted or burned | Overload, inductive arcing, or inrush above the rating | Use a higher-rated relay, add suppression, or use a contactor |
| Fuse blows when the relay is energized | Load short circuit, wrong wiring, or reversed protection diode | Inspect the load, wiring, and diode polarity |
| Relay releases slowly | Flyback diode lengthens release time | Use a diode with Zener or resistor, or a different suppression method (observing the output voltage limit) |
| Small load glows when relay is OFF | Capacitor or RC network across contacts leaking current | Move suppression across the load, not the contacts |
| False input signals when relay switches | Coupled noise from relay coil or contact | Suppress coils and loads, separate wiring, and add input filtering |
| SSR load will not turn off | Off-state leakage or a shorted SSR | Add a bleeder resistor; check for failed (shorted) SSR |
| SSR overheats | Insufficient heat sinking or current above the derated rating | Add a heat sink, reduce load, or improve ventilation |
| Intermittent low-level signal | Contact film on power relay with very small current | Use a gold-flashed signal relay or add wetting current |

---

### Common Design Mistakes

1. Driving a relay coil directly without suppression, leaving the PLC output exposed to inductive spikes.
2. Installing a flyback diode backwards.
3. Using a 12 VDC coil on 24 VDC, or an AC coil on a DC output.
4. Assuming the relay's AC contact rating applies to DC loads.
5. Ignoring inrush when switching lamps or capacitive loads.
6. Choosing an electromechanical relay for high-frequency switching without checking contact life.
7. Choosing an SSR without checking off-state leakage, on-state drop, or heat.
8. Placing an RC network across the contacts of a relay switching a small load, thereby introducing leakage.
9. Mixing hazardous and extra-low voltages on adjacent relay terminals without verifying insulation ratings and spacing.
10. Treating a standard interposing relay as a safety-rated stop device.
11. Skipping feedback for critical outputs.
12. Leaving relays unlabeled and undocumented.

---

### Design Checklist

1. Define the load: voltage (AC/DC), steady current, inrush, and type.
2. Select relay technology (electromechanical or solid-state) based on switching rate, life, leakage, and heat.
3. Choose a contact rating that covers the actual load type and voltage, with margin.
4. Estimate electrical life at the real load and switching rate.
5. Select the coil voltage and check pick-up and drop-out against supply tolerance.
6. Verify that coil current fits the PLC output's per-point and per-common ratings.
7. Add coil suppression with correct polarity for sinking or sourcing outputs.
8. Add contact-side suppression across the load as needed.
9. Verify insulation class, working voltage, creepage, and clearance for the voltage classes used.
10. Fuse the load side of each relay for the load and the wiring.
11. Add feedback contacts and alarm logic for critical functions.
12. Use certified safety devices for any safety function.
13. Provide spare relays, labeling, and documentation.
14. Verify operation and timing at commissioning.

**Conclusion**

Interposing relays extend the reach of a PLC output module by letting a low-power coil circuit control loads that exceed the module's current, voltage, or type limits, while also adding isolation and protecting the PLC from field-side faults. Reliable use depends on matching the coil to the output, suppressing both coil and load transients, selecting contacts rated for the true load type, and estimating contact life against the actual switching rate. Solid-state relays trade mechanical wear for heat, leakage, and voltage drop, so the choice should follow the application. The relay and PLC module datasheets and the applicable standards remain the authority for exact ratings and requirements.

**Related Topics**

- Driving inductive and capacitive loads
- Output current ratings and fusing
- Relay, triac, and transistor output characteristics
- Common points and isolation groups
- Field power and control power separation
- Solid-state relays and heat management
- Contactors and motor starters
- Safety relays and force-guided contacts
- Input signal conditioning for high-voltage and AC signals
- Contact life, derating, and utilization categories