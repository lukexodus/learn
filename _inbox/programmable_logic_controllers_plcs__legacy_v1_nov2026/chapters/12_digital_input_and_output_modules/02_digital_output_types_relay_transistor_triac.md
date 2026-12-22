## Digital Output Types (relay, transistor, triac)


### Overview

A *digital output module* (also called a discrete output module) converts a logic bit in the PLC's output image into a switched field circuit. The output image is a memory table that the processor updates during the *scan cycle*, the repeating sequence in which a PLC reads inputs, executes the user program, writes outputs, and performs housekeeping. The module reads the image through the backplane or network and drives each output point to the ON or OFF state.

A digital output is a *switch*, not a power source. The module connects a load to a supply that the user provides, such as 24 VDC, 120 VAC, or 230 VAC. The load can be a solenoid valve, contactor coil, indicator lamp, buzzer, small motor, or an input on another device.

Three switching technologies dominate PLC output modules:

| Technology | Switching Element | Switches | One-Line Summary |
| --- | --- | --- | --- |
| Relay | Electromechanical contact | AC or DC | Flexible and isolated, but slow, with finite contact life |
| Transistor | BJT or MOSFET | DC only | Fast and long-lived, but limited current and polarity-sensitive |
| Triac | Bidirectional thyristor (often optically triggered) | AC only | Solid-state AC switching with no moving parts, but with leakage and minimum-load limits |

Each output channel typically provides these functions:

1. **Receive** the command bit from the backplane and latch it.
2. **Isolate** the logic side from the field side with an optocoupler, relay coil, or optotriac.
3. **Switch** the load current through a contact, transistor, or triac.
4. **Protect** the switch with surge suppression, current limiting, or thermal shutdown (varies by module).
5. **Indicate** state with a status LED and, on some modules, report diagnostics.

> Ratings, response times, leakage values, and protection features vary by manufacturer, model, and revision. The numbers in this reference are representative values for explanation. Confirm them against the module datasheet before design or installation.

### Output Signal Chain

```mermaid
flowchart LR
    A["Program sets output bit"] --> B["Output image table"]
    B --> C["Written to module at end of scan"]
    C --> D["Module logic latch"]
    D --> E["Isolation: optocoupler or relay coil"]
    E --> F{"Output switch type"}
    F --> G["Relay contact"]
    F --> H["Transistor: sourcing or sinking"]
    F --> I["Triac with zero-cross control"]
    G --> J["Field wiring and terminals"]
    H --> J
    I --> J
    J --> K["Load: valve, coil, lamp, buzzer"]
    K --> L["Return path to supply"]
```

### Relay Outputs

#### Operating Principle

A relay output energizes an electromagnetic coil that closes a mechanical contact. The field circuit passes only through the contact, never through the coil or the module electronics. The contact is galvanically isolated from the logic side, and the contact material (typically a silver alloy) conducts AC or DC equally well.

Common contact arrangements:

| Form | Description | Terminals |
| --- | --- | --- |
| Form A (SPST-NO) | One normally open contact | Two terminals per point |
| Form C (SPDT) | One changeover contact | Three terminals per point (COM, NO, NC) |
| Isolated Form A | Each point has its own two terminals | Allows different supplies and voltages per point |
| Shared common | Several Form A contacts share one terminal | Cheaper, but all points on that common share one supply |

#### Characteristics

| Parameter | Typical Value (Representative) | Comment |
| --- | --- | --- |
| Switched voltage | 5 to 250 VAC, 5 to 30 VDC | Mixed AC/DC and different voltages per point on isolated modules |
| Rated current | 2 A per point (resistive) | Module total per common is also limited |
| Operate time | About 5 to 15 ms | Includes contact bounce settling |
| Release time | About 5 to 15 ms |  |
| Mechanical life | About 10 million operations | Without load |
| Electrical life | About 100,000 operations at rated resistive load | Falls with inductive or inrush loads |
| OFF-state leakage | Essentially zero | The contact is an air gap |
| ON-state voltage drop | Negligible | Contact resistance only |
| Isolation | Per point, often 1.5 to 4 kV (vendor-specific) | Reinforced insulation on some modules |
| Switching rate | Low, commonly specified in the range of tens of operations per minute | Higher rates shorten life drastically |

#### Contact Ratings Depend on the Load

The contact rating printed on the module applies to a specific load type. Inductive loads and DC loads stress contacts much more than resistive AC loads.

| Load Type | Why It Stresses the Contact | Typical Rating Effect (Representative) |
| --- | --- | --- |
| Resistive AC | Arc extinguishes at the current zero-crossing | Full rating (for example 2 A at 250 VAC) |
| Resistive DC | No zero-crossing, so the arc persists | Lower voltage rating (for example 2 A at 30 VDC) |
| Inductive AC (coils, small motors) | Stored energy sustains an arc, and voltage spikes appear | Rating often reduced by half or more |
| Inductive DC (solenoids, DC coils) | Persistent arc plus stored energy | Severe derating (for example 0.5 A at 24 VDC) |
| Incandescent lamps and capacitive loads | Inrush current can be many times steady-state current | Welding risk, so derate or use an interposing device |

IEC 60947-5-1 defines utilization categories for control-circuit contacts. AC-15 covers control of electromagnetic loads on AC, and DC-13 covers control of electromagnets on DC. When a datasheet gives AC-15 or DC-13 ratings, use them for coils and solenoids.

#### Relay Life and the Switching-Rate Trap

The expected life in calendar time depends on operations per day:

$$L_{days} = \frac{N_{life}}{n_{ops/day}}$$

where $N_{life}$ is the rated number of operations for the actual load and $n_{ops/day}$ is the number of operations per day.

**Example**

A relay output is rated for 100,000 electrical operations at its rated resistive load and 10 million mechanical operations. A machine cycles it 10 times per minute around the clock.

- Operations per day: $10 \times 60 \times 24 = 14{,}400$
- Electrical life: $L_{days} = \frac{100{,}000}{14{,}400} = 6.9\ days$
- Even with no load (mechanical life only): $\frac{10{,}000{,}000}{14{,}400} = 694\ days$, which is about 1.9 years

A relay output is a poor choice for rapid, repetitive cycling. A transistor or triac output suits this duty, because it has no mechanical wear.

#### Relay Output Cautions

- **Minimum load:** Contacts rated for power switching can oxidize or film over at very low currents. Datasheets specify a minimum switching load (for example 5 V and 10 mA). Below that, the contact may not make a reliable connection. For dry-circuit signal switching, use gold-flashed relays or a dedicated signal relay.
- **Contact welding:** Lamp or capacitor inrush can weld the contacts closed. A welded contact leaves the load permanently energized, so protect safety-relevant loads with independent means.
- **Arc suppression:** Inductive loads need suppression at the load, as described in the transistor section below. For AC coils use an RC snubber or varistor, and for DC coils use a diode or a diode-Zener combination. Placing suppression at the load, not at the module, shortens the arc path.
- **Fusing:** Fuse each relay point or each common group according to the datasheet. A short circuit can weld a contact before a breaker trips.
- **Mixed voltages:** Isolated-point modules may switch different voltages on different points. Verify that the module's insulation rating covers the highest voltage present on adjacent terminals.

### Transistor Outputs

#### Operating Principle

A transistor output uses a semiconductor switch, either a bipolar junction transistor (BJT) or, more commonly in modern modules, a MOSFET. An optocoupler isolates the logic signal from the gate or base drive. When the output is ON, the transistor conducts and connects the load to a supply rail. The switch passes current in only one direction, so transistor outputs switch DC loads only.

#### Sourcing and Sinking Outputs

These terms describe the direction of conventional current at the output terminal.

- A **sourcing output** (PNP or high-side switch) connects the load to +24 V through the output transistor. Current flows *out of* the output terminal into the load, and the load's other terminal connects to 0 V.
- A **sinking output** (NPN or low-side switch) connects the load to 0 V through the output transistor. Current flows *into* the output terminal. The load's other terminal connects to +24 V.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 370" width="800" height="370" font-family="Arial, Helvetica, sans-serif">
<title>Sourcing and Sinking Transistor Outputs (svg_diagram)</title>
<rect x="0" y="0" width="800" height="370" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Sourcing and Sinking Transistor Outputs (svg_diagram)</text>
<line x1="400" y1="34" x2="400" y2="355" stroke="#bdbdbd" stroke-dasharray="4 4" />
<text x="200" y="52" text-anchor="middle" font-size="13" font-weight="bold" fill="#0d47a1">Sourcing output (PNP, high-side)</text>
<text x="600" y="52" text-anchor="middle" font-size="13" font-weight="bold" fill="#1b5e20">Sinking output (NPN, low-side)</text>
<text x="30" y="70" font-size="11" fill="#c62828">+24 V</text>
<line x1="30" y1="76" x2="150" y2="76" stroke="#c62828" stroke-width="2" />
<line x1="150" y1="76" x2="150" y2="125" stroke="#c62828" stroke-width="2" />
<rect x="110" y="90" width="160" height="190" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="156" y="116" font-size="11" fill="#1a1a1a">V+</text>
<rect x="120" y="125" width="60" height="36" rx="4" fill="#ffffff" stroke="#1565c0" stroke-width="1.5" />
<text x="150" y="148" text-anchor="middle" font-size="12" fill="#1a1a1a">Switch</text>
<line x1="150" y1="161" x2="150" y2="200" stroke="#424242" stroke-width="2" />
<line x1="150" y1="200" x2="330" y2="200" stroke="#424242" stroke-width="2" />
<text x="240" y="194" font-size="11" fill="#1a1a1a">OUT</text>
<polygon points="200,195 210,200 200,205" fill="#e65100" />
<text x="200" y="189" font-size="11" fill="#e65100">I</text>
<text x="190" y="262" text-anchor="middle" font-size="11" font-weight="bold" fill="#0d47a1">Sourcing output module</text>
<line x1="330" y1="200" x2="330" y2="215" stroke="#424242" stroke-width="2" />
<rect x="305" y="215" width="50" height="40" rx="4" fill="#fff8e1" stroke="#f9a825" stroke-width="2" />
<text x="330" y="240" text-anchor="middle" font-size="12" fill="#1a1a1a">Load</text>
<line x1="330" y1="255" x2="330" y2="320" stroke="#1a1a1a" stroke-width="2" />
<line x1="150" y1="280" x2="150" y2="320" stroke="#1a1a1a" stroke-width="2" />
<line x1="30" y1="320" x2="330" y2="320" stroke="#1a1a1a" stroke-width="2" />
<text x="156" y="302" font-size="11" fill="#1a1a1a">COM</text>
<text x="30" y="314" font-size="11" fill="#1a1a1a">0 V</text>
<text x="200" y="348" text-anchor="middle" font-size="11" fill="#1a1a1a">Current flows out of OUT, through the load, to 0 V</text>
<text x="430" y="70" font-size="11" fill="#c62828">+24 V</text>
<line x1="430" y1="76" x2="480" y2="76" stroke="#c62828" stroke-width="2" />
<line x1="455" y1="76" x2="455" y2="100" stroke="#c62828" stroke-width="2" />
<rect x="430" y="100" width="50" height="40" rx="4" fill="#fff8e1" stroke="#f9a825" stroke-width="2" />
<text x="455" y="125" text-anchor="middle" font-size="12" fill="#1a1a1a">Load</text>
<line x1="455" y1="140" x2="455" y2="200" stroke="#424242" stroke-width="2" />
<polygon points="450,165 455,175 460,165" fill="#e65100" />
<text x="466" y="172" font-size="11" fill="#e65100">I</text>
<rect x="510" y="90" width="160" height="190" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="590" y="108" text-anchor="middle" font-size="11" font-weight="bold" fill="#1b5e20">Sinking output module</text>
<line x1="455" y1="200" x2="605" y2="200" stroke="#424242" stroke-width="2" />
<text x="516" y="194" font-size="11" fill="#1a1a1a">OUT</text>
<line x1="605" y1="200" x2="605" y2="215" stroke="#424242" stroke-width="2" />
<rect x="575" y="215" width="60" height="36" rx="4" fill="#ffffff" stroke="#2e7d32" stroke-width="1.5" />
<text x="605" y="238" text-anchor="middle" font-size="12" fill="#1a1a1a">Switch</text>
<line x1="605" y1="251" x2="605" y2="320" stroke="#1a1a1a" stroke-width="2" />
<line x1="430" y1="320" x2="620" y2="320" stroke="#1a1a1a" stroke-width="2" />
<text x="611" y="302" font-size="11" fill="#1a1a1a">COM</text>
<text x="430" y="314" font-size="11" fill="#1a1a1a">0 V</text>
<text x="600" y="348" text-anchor="middle" font-size="11" fill="#1a1a1a">Current flows from +24 V, through the load, into OUT</text>
</svg>

| Property | Sourcing Output (PNP) | Sinking Output (NPN) |
| --- | --- | --- |
| Switch position | Between +24 V and the load | Between the load and 0 V |
| Output terminal when ON | Near +24 V | Near 0 V |
| Output terminal when OFF | Floating (high impedance) | Floating (high impedance) |
| Load connects to | 0 V | +24 V |
| Pairs directly with a digital input of type | Sinking input | Sourcing input |
| Typical regional preference | IEC and European practice | Common in some Asian and legacy systems |
| Fault consideration | A short from the load wiring to 0 V overloads the output | A short from the load wiring to +24 V overloads the output |

**Naming caution:** Vendors differ in how they name these types. Some name the module by the transistor type and others by the field-device view. Terms such as "P-type," "N-type," "plus-switching," and "minus-switching" are not used uniformly. Confirm the wiring diagram and measure COM polarity before connecting loads.

#### Characteristics

| Parameter | Typical Value (Representative) | Comment |
| --- | --- | --- |
| Switched voltage | 12 to 30 VDC nominal 24 VDC | DC only |
| Rated current per point | 0.1, 0.5, 1, or 2 A | Per-group and per-module totals are also limited |
| ON-state voltage drop | About 0.1 to 0.5 V (MOSFET), up to about 1 to 3 V (older BJT designs) | Affects heat and available load voltage |
| OFF-state leakage | Below about 0.5 mA, often much lower | Small, but can matter for high-impedance inputs |
| Switching time | Below about 0.1 to 1 ms for standard points | Microsecond range for high-speed points |
| Life | Not limited by switching cycles | Limited by thermal and surge stress |
| Surge and overload | Built-in current limiting or thermal shutdown on many modules | Behavior after a fault (auto-restart or latch off) is vendor-specific |

IEC 61131-2 characterizes 24 VDC digital outputs by rated current classes, maximum ON-state voltage drop, and maximum OFF-state leakage current. Check the current edition of the standard and the module datasheet for the governing values.

#### Power Dissipation

Heat inside the module and cabinet depends on how many outputs are ON. The loss per point is:

$$P_{point} = V_{drop} \times I_{load}$$

where $V_{drop}$ is the ON-state voltage drop and $I_{load}$ is the load current.

**Example**

A 16-point transistor module with MOSFET outputs has $V_{drop} = 0.3\,V$. Every point drives 0.5 A.

- Loss per point: $0.3 \times 0.5 = 0.15\,W$
- Loss with all 16 points ON: $16 \times 0.15 = 2.4\,W$
- Total load current on the field supply: $16 \times 0.5 = 8\,A$

Datasheets often specify derating: the number of simultaneously ON points or the allowed current per point decreases at higher ambient temperatures. Check the derating curve.

#### Inductive Loads and Flyback Protection

An *inductive load* is a coil such as a solenoid valve, relay, or contactor coil. When the switch opens, the coil's stored energy cannot vanish instantly, and the inductor forces current through whatever path exists. The stored energy is:

$$E = \frac{1}{2} L I^{2}$$

where $L$ is the coil inductance and $I$ is the current at turn-off. The voltage across the coil is:

$$v_L = -L\frac{di}{dt}$$

When the current is interrupted quickly, $di/dt$ is very large, and the voltage spike can reach hundreds of volts. This spike can damage the transistor. Many modules include internal clamping that protects the output for small inductive loads, but the clamp has a limited energy rating. Always check the datasheet for the maximum inductive load. For larger coils or fast switching, add external suppression across the coil.

The standard suppressors for DC coils:

| Suppressor | How It Works | Effect on Release Time |
| --- | --- | --- |
| Flyback (freewheel) diode across the coil | Gives the current a path to decay through the coil resistance | Slowest release |
| Diode in series with a Zener across the coil | Allows a controlled reverse voltage during decay | Faster release than a diode alone |
| TVS or varistor across the coil or across the output | Clamps the voltage to a fixed level | Fast release, but the clamp absorbs the energy |
| RC snubber | Absorbs energy in a capacitor | Moderate, with a leakage path on AC |

Install the diode with its cathode on the +24 V side of the coil and its anode on the switched side. A reversed diode creates a short circuit when the output turns ON.

**Example**

A 24 VDC solenoid coil has $L = 0.5\,H$ and a coil power of 2.4 W.

- Steady-state current: $I_0 = \frac{2.4}{24} = 0.1\,A$
- Coil resistance: $R = \frac{24}{0.1} = 240\,\Omega$
- Stored energy: $E = \frac{1}{2}(0.5)(0.1)^2 = 2.5\,mJ$
- With a plain flyback diode, the current decays as $i(t) = I_0 e^{-t R/L}$ with time constant $\tau = \frac{L}{R} = \frac{0.5}{240} = 2.08\,ms$. The current falls to 10% of its initial value in about $\tau \ln 10 = 4.8\,ms$.
- With a diode in series with a 30 V Zener (diode drop about 0.7 V), the decay time is approximately $t \approx \frac{L I_0}{V_Z + V_D} = \frac{0.5 \times 0.1}{30.7} = 1.6\,ms$.

The plain diode is the simplest and slowest choice. The valve may close several milliseconds later than expected. If the valve must drop out quickly, use the diode-plus-Zener or a TVS arrangement. Values here are first-order estimates that ignore coil resistance in the Zener case, so verify with measurement.

#### Other Load Considerations for Transistor Outputs

- **Incandescent lamps:** A cold filament draws roughly ten times its steady-state current at turn-on. Check the module's lamp load rating. LED indicators avoid the problem.
- **Capacitive loads:** Switching a large capacitor or an input with a big filter capacitor produces inrush. The module's current limit may trip.
- **Parallel outputs:** Do not connect two outputs in parallel to double the current unless the datasheet explicitly allows it. Unequal sharing can overload one point.
- **Output-to-input connections:** A sourcing (PNP) output connects directly to a sinking input. A sinking (NPN) output connects to a sourcing input. Mixing the pairs produces no current path.
- **Residual voltage and leakage:** A transistor's small OFF-state leakage is harmless for most loads. For very high-impedance loads, such as some input circuits, a small voltage can appear at the OFF terminal. Check the receiving device.

#### High-Speed and PWM Outputs

Standard outputs switch in about a millisecond or slower. Dedicated high-speed outputs on compact PLCs or technology modules generate *pulse-train outputs (PTO)* for stepper and servo drives and *pulse-width modulation (PWM)* for proportional control. These outputs use faster transistor stages, often rated at lower current. Signal levels may be 24 V push-pull, 5 V TTL, or differential, so match the receiving drive.

For PWM, the average output is set by the duty cycle $D$:

$$V_{avg} = D \times V_{supply}$$

Because relay outputs are far too slow for PWM, use only transistor-type outputs for pulse generation.

### Triac Outputs

#### Operating Principle

A *triac* is a bidirectional thyristor that conducts current in both directions when it receives a gate trigger pulse. Once triggered, it stays on until the load current falls below its *holding current*, which in an AC circuit happens at each current zero-crossing. PLC triac modules usually use an *optotriac* (an LED optically coupled to a photo-triac) to trigger the power triac and to isolate the field side from the logic side.

Key behaviors that follow from the physics:

- **AC only:** A DC circuit has no zero-crossing, so a triac that turns on cannot turn off. Never use a triac output for a DC load.
- **Zero-cross turn-on:** Most triac modules turn on at the next zero-crossing of the supply voltage. This reduces electrical noise and inrush but adds a delay of up to half a cycle (8.3 ms at 60 Hz or 10 ms at 50 Hz).
- **Turn-off at current zero:** After the command goes OFF, the triac stops at the next current zero-crossing, which adds up to half a cycle.
- **Snubber network:** An RC snubber across the triac prevents false triggering from fast voltage changes ($dv/dt$) and limits the voltage spike at turn-off. The snubber is the main source of OFF-state leakage current.

#### Characteristics

| Parameter | Typical Value (Representative) | Comment |
| --- | --- | --- |
| Switched voltage | 24, 120, or 240 VAC (50/60 Hz) | AC only, with a per-module voltage range |
| Rated current per point | 0.5 to 2 A | Per-group and per-module totals also apply |
| ON-state voltage drop | About 1 to 2 V | Higher than a MOSFET, so higher heat per amp |
| OFF-state leakage | About 1 to 3 mA, vendor-specific | The key limitation for small or high-impedance loads |
| Minimum load current | Tens of milliamps (vendor-specific) | Below the holding current the triac may not latch |
| Surge current | Several times the rating for one cycle (vendor-specific) | Handles inrush from lamps and coils better than a transistor |
| Turn-on delay | Up to half a cycle with zero-cross control |  |
| Turn-off delay | Up to half a cycle |  |
| Life | Not limited by switching cycles | Limited by thermal and surge stress |

#### Power Dissipation

The loss follows the same form as for the transistor, with a larger voltage drop:

$$P_{point} \approx V_{T} \times I_{rms}$$

where $V_T$ is the triac's ON-state voltage drop and $I_{rms}$ is the RMS load current. At 0.5 A and $V_T = 1.5\,V$, the loss is about 0.75 W per point. This is five times the 0.15 W per point of the MOSFET example above, so triac modules often have tighter derating rules.

#### Leakage Current and Bleeder Resistors

The snubber capacitor allows a small current to flow through the triac even when it is OFF. A high-impedance load, such as a small LED pilot lamp, a neon lamp, or the coil of a low-power relay, can see enough voltage from this leakage current to glow, hum, or stay energized.

The OFF-state leakage current through a snubber capacitor $C$ at frequency $f$ and voltage $V$ is approximately:

$$I_{leak} = 2\pi f C V$$

The voltage that develops across the load in the OFF state is:

$$V_{off} = I_{leak} \times \left(R_b \parallel Z_{load}\right)$$

where $Z_{load}$ is the load impedance and $R_b$ is an optional bleeder resistor connected in parallel with the load. The load stays OFF when $V_{off}$ is below its drop-out or visible-glow voltage $V_{target}$. Solving for the largest allowable bleeder gives:

$$R_{b,max} = \frac{1}{\dfrac{I_{leak}}{V_{target}} - \dfrac{1}{Z_{load}}}$$

This is a first-order model that treats the leakage as a current source. Confirm the result by measuring the voltage across the load with the output OFF.

**Example**

A triac output has 2 mA of OFF-state leakage at 120 VAC. Two loads connect to it:

- A contactor coil with $Z_{load} = 1.2\,k\Omega$ (sealed current about 0.1 A)
- An LED pilot lamp with an equivalent impedance of $40\,k\Omega$, which should show less than 10 V when OFF (an assumed visibility limit)

```python
I_leak = 2.0e-3          # OFF-state leakage current (A)
V_supply = 120.0         # Supply voltage (V RMS)
V_target = 10.0          # Maximum acceptable OFF-state voltage on the lamp (V)

loads = {"Contactor coil": 1_200.0, "LED pilot lamp": 40_000.0}

for name, Z in loads.items():
    V_nb = min(I_leak * Z, V_supply)
    print(f"{name:<15} Z = {Z / 1000:5.1f} kOhm, OFF voltage without bleeder = {V_nb:5.1f} V")

Z = loads["LED pilot lamp"]
R_par_max = V_target / I_leak
R_b_max = 1.0 / (1.0 / R_par_max - 1.0 / Z)

R_b = 5_600.0                                  # Chosen standard value
R_par = (R_b * Z) / (R_b + Z)
V_with = I_leak * R_par
P_b = V_supply ** 2 / R_b

print(f"Max bleeder resistance: {R_b_max / 1000:.2f} kOhm")
print(f"With {R_b / 1000:.1f} kOhm bleeder: {V_with:.2f} V across the lamp")
print(f"Bleeder dissipation (output ON): {P_b:.2f} W")
```

**Output**

```text
Contactor coil  Z =   1.2 kOhm, OFF voltage without bleeder =   2.4 V
LED pilot lamp  Z =  40.0 kOhm, OFF voltage without bleeder =  80.0 V
Max bleeder resistance: 5.71 kOhm
With 5.6 kOhm bleeder: 9.82 V across the lamp
Bleeder dissipation (output ON): 2.57 W
```

The contactor coil sees only 2.4 V in the OFF state, far below any realistic drop-out voltage, so no bleeder is needed. The LED lamp would see about 80 V without correction. A 5.6 kΩ bleeder brings that down to about 9.8 V. The bleeder dissipates 2.57 W continuously whenever the output is ON, so it needs a power rating well above that (for example 5 W). If the extra heat and load are unacceptable, a relay output is the better choice for such a load.

#### Holding-Current Limit

A load that draws less than the triac's minimum current may flicker or fail to latch, because the load current falls below the holding current before the next gate pulse takes effect. A very small AC indicator lamp (a few milliamps) is typical. Fixes include a parallel load resistor that raises the total current, a relay output, or a transistor output with a DC lamp.

#### Inductive Loads and Commutation

On an inductive AC load, the current lags the voltage. At the instant the current crosses zero, the voltage across the triac is not zero, and the voltage rises quickly. If the rate of rise $dv/dt$ exceeds the triac's commutation rating, the triac can turn back on and fail to stop. The snubber addresses this for typical coils, but large inductive loads (such as bigger motors) are better switched with a contactor. Connect a varistor across the load for additional spike suppression when the datasheet recommends it.

#### Surge Capability

Triacs tolerate short overloads better than transistors. A module may be rated for 0.5 A continuous and several amps for one cycle. This suits the inrush of contactor coils, solenoids, and small lamps. Check both numbers: the surge rating protects against inrush, and the continuous rating protects against heat.

### Comparison of Output Types

| Criterion | Relay | Transistor | Triac |
| --- | --- | --- | --- |
| Load supply | AC or DC | DC only | AC only |
| Typical voltage range | Up to about 250 VAC or 30 VDC | About 12 to 30 VDC | About 24 to 240 VAC |
| Current per point | Up to about 2 A | 0.1 to 2 A | 0.5 to 2 A |
| Switching speed | Slow (about 5 to 15 ms) | Fast (sub-millisecond; microseconds for high-speed) | Up to half a cycle |
| Switching life | Limited (about 100,000 electrical operations at rated load) | Practically unlimited | Practically unlimited |
| OFF-state leakage | None | Very low | Significant (about 1 to 3 mA) |
| ON-state drop | Negligible | Low (about 0.1 to 0.5 V) | About 1 to 2 V |
| Per-point isolation | Yes, on isolated modules | Usually grouped on a common | Usually grouped on a common |
| Mixed voltages on one module | Possible with isolated points | No | Same phase and voltage per group |
| Inrush tolerance | Poor to moderate (welding risk) | Poor (current limit trips) | Good (surge rating) |
| Polarity sensitive | No | Yes | No |
| Audible noise | Click | Silent | Silent (possible hum on inductive loads) |
| Relative cost | Moderate | Low | Moderate |
| Typical use | Mixed loads, dry-contact signals, infrequent switching | Valves, indicators, drives, frequent switching | AC valves, contactor coils, AC indicators |

### Output Timing and the Scan Cycle

A program that sets an output bit does not change the field terminal immediately. The processor writes the output image to the module at the end of the scan, and then the hardware switches. The worst-case delay from the program setting the bit to the physical output change is approximately:

$$t_{out,max} \approx T_{scan} + t_{hw}$$

where $T_{scan}$ is the PLC scan time and $t_{hw}$ is the hardware switching delay of the output type.

**Example**

With a scan time of 4 ms:

| Output Type | $t_{hw}$ (Representative) | $t_{out,max}$ |
| --- | --- | --- |
| Transistor (standard) | 0.5 ms | $4 + 0.5 = 4.5\,ms$ |
| Relay | 10 ms | $4 + 10 = 14\,ms$ |
| Triac (60 Hz, zero-cross) | Up to 8.3 ms | $4 + 8.3 = 12.3\,ms$ |

A function that must respond within 10 ms rules out the relay and, with the triac's half-cycle delay, is marginal for the triac. Use a transistor output, or an immediate-output or interrupt feature if the controller offers one.

### Output Groups, Commons, and Fusing

Outputs are organized into groups that share a common terminal or supply terminal.

| Grouping | Description | Consideration |
| --- | --- | --- |
| Shared common (4, 8, or 16 points) | One supply or return terminal per group | Lowest cost, but all points share voltage and polarity |
| Isolated groups | Each group has its own supply terminal | Allows different voltages or phases per group |
| Point-to-point isolated | Each point has its own two terminals | Highest flexibility, typical for relay outputs |

Rules and checks:

- **Per-point rating:** Do not exceed the current rating of any one point.
- **Per-group rating:** The sum of simultaneous currents on one common must stay below the group limit. A 16-point module rated 0.5 A per point does not necessarily allow 8 A on one common.
- **Per-module rating:** Check the module's total field-side current and its temperature derating.
- **Field supply:** Transistor and triac modules usually need an external supply wired to the module's supply terminals. A missing supply leaves every output on that group dead, even if the status LED lights (the LED shows the logic-side command only).
- **Fusing:** Fuse each group or each point per the datasheet. Fuse on the supply side to protect the module and the wiring.
- **Sink/source and phase:** Do not mix PNP and NPN loads in one group. Do not mix phases or different AC sources on a shared AC common unless the module is rated for it.

The group-current check is:

$$\sum_{i \in group} D_i \, I_i \le I_{group,max}$$

where $I_i$ is the load current of point $i$, and $D_i$ is 1 for loads that can be ON at the same time. A diversity factor below 1 is valid only when the control logic guarantees that some outputs are never ON together.

### Fault Behavior and Diagnostics

| Topic | What to Verify |
| --- | --- |
| Output state at CPU STOP | Options usually include turn OFF, hold last state, or apply a predefined substitute value. Choose per output, because a hold-last-state valve may keep running when the program stops. |
| Output state at communication loss | For remote or distributed output modules, check the substitute-value and hold-last-state settings and their timeouts. |
| State at power loss | Outputs go OFF when the module loses supply. Relays release, and the load de-energizes unless it has a separate supply. |
| Short-circuit protection | Many transistor modules limit current or shut down thermally. Check whether they restart automatically or require a command to reset. |
| Wire-break detection | Some modules detect an open load in the OFF or ON state by sensing a small test current or the load current. |
| Overtemperature | Some modules signal a thermal fault and switch off the affected points. |
| Missing field supply | Some modules report a supply fault to the controller diagnostics. |
| Output forcing | Forcing in the programming software overrides the program, so use lockout procedures and clear forces before release. |

Safety functions require a certified safety output, meaning a safety module or a safety relay chain. A standard output of any type is not suitable for a safety function.

### Software Practices in Structured Text

#### Protecting Relay Outputs

The function block below enforces minimum ON and OFF times so that a program fault cannot chatter a relay, and it counts operations so that maintenance can replace the relay or the module before the contact life ends.

```iecst
FUNCTION_BLOCK FB_RelayOutputGuard
VAR_INPUT
    bCmd        : BOOL;                // Requested state from the control logic
    tMinOn      : TIME := T#2S;        // Minimum time the output stays ON
    tMinOff     : TIME := T#2S;        // Minimum time the output stays OFF
    udiLimit    : UDINT := 100000;     // Rated electrical life in operations
    bResetCount : BOOL;                // Reset the counter after relay replacement
END_VAR
VAR_OUTPUT
    bQ          : BOOL;                // Guarded output to map to the relay point
    udiCycles   : UDINT;               // Operation count
    bWearAlarm  : BOOL;                // TRUE at 80 percent of rated life
END_VAR
VAR
    tonOnTime   : TON;                 // Measures how long bQ has been ON
    tonOffTime  : TON;                 // Measures how long bQ has been OFF
    bPrevQ      : BOOL;
END_VAR
VAR RETAIN
    udiCnt      : UDINT;               // Retentive counter (retention keyword is platform-dependent)
END_VAR

tonOnTime(IN := bQ, PT := tMinOn);
tonOffTime(IN := NOT bQ, PT := tMinOff);

IF bQ THEN
    IF (NOT bCmd) AND tonOnTime.Q THEN
        bQ := FALSE;
    END_IF
ELSE
    IF bCmd AND tonOffTime.Q THEN
        bQ := TRUE;
    END_IF
END_IF

IF bQ AND NOT bPrevQ THEN
    udiCnt := udiCnt + 1;
END_IF
bPrevQ := bQ;

IF bResetCount THEN
    udiCnt := 0;
END_IF

udiCycles  := udiCnt;
bWearAlarm := udiCnt >= (udiLimit / 5) * 4;
END_FUNCTION_BLOCK
```

Notes on use:

- The output stays OFF for `tMinOff` after the controller starts, because the OFF timer begins at power-up. Set the time to zero where this delay is unacceptable.
- Call the block exactly once per scan so that the timers and edge detection work correctly.
- The minimum-time logic delays the command, so do not use it on outputs with real-time response requirements.
- Retention behavior and the `RETAIN` keyword vary by platform, so verify how counters persist across power cycles on the target controller.

#### Monitoring Output Feedback

For a contactor or valve with a feedback contact or sensor, compare the commanded state with the feedback. A mismatch that lasts longer than the expected response time indicates a welded contact, a failed coil, a blown fuse, a missing field supply, or a wire break.

```iecst
FUNCTION_BLOCK FB_OutputFeedback
VAR_INPUT
    bCmd        : BOOL;                // Commanded state sent to the output
    bFeedback   : BOOL;                // Feedback contact or sensor
    tTimeout    : TIME := T#500MS;     // Allowed response time
END_VAR
VAR_OUTPUT
    bFault      : BOOL;                // TRUE while command and feedback disagree beyond timeout
END_VAR
VAR
    tonMismatch : TON;
END_VAR

tonMismatch(IN := (bCmd <> bFeedback), PT := tTimeout);
bFault := tonMismatch.Q;
END_FUNCTION_BLOCK
```

The fault output is not latched. Add a latch and reset in the calling logic if an operator must acknowledge the alarm. Set `tTimeout` longer than the slowest expected response, including the scan time, the output hardware delay, and the mechanical travel time of the load.

### Selecting the Output Type

```mermaid
flowchart TD
    A["Start: identify load, supply, and duty"] --> B{"Load supply type?"}
    B -- "DC" --> C{"Fast switching, PWM, or pulse train required?"}
    C -- Yes --> D["Transistor output; use high-speed point for PTO or PWM"]
    C -- No --> E{"Need per-point isolation, mixed voltages, dry contact, or current above module rating?"}
    E -- Yes --> F["Relay output, or interposing relay or contactor"]
    E -- No --> G["Transistor output; match sinking or sourcing and add flyback protection"]
    B -- "AC" --> H{"Frequent switching or long life needed?"}
    H -- Yes --> I{"Load current above holding current and leakage acceptable?"}
    I -- Yes --> J["Triac output; check surge rating; add bleeder if needed"]
    I -- No --> K["Relay output or external solid-state relay"]
    H -- No --> L{"Load above module rating, motor, heater, or high inrush?"}
    L -- Yes --> M["Interposing contactor or solid-state relay driven by a transistor output"]
    L -- No --> N["Relay output or triac output, per leakage and isolation needs"]
    D --> O["Verify ratings, group current, derating, and suppression"]
    F --> O
    G --> O
    J --> O
    K --> O
    M --> O
    N --> O
```

| Load | Recommended Output | Notes |
| --- | --- | --- |
| 24 VDC solenoid valve | Transistor | Add flyback protection. Watch the release-time penalty of a plain diode. |
| 24 VDC LED indicator | Transistor | Low current. Check the OFF-state leakage for very sensitive LEDs. |
| 24 VDC incandescent lamp | Transistor with a lamp rating, or relay | Check for inrush. |
| Drive digital command input | Transistor or relay | Match the drive input type. A relay avoids sink/source questions. |
| 120/230 VAC contactor coil | Triac or relay | Verify coil inrush and holding current. |
| 120/230 VAC solenoid valve | Triac or relay | Check leakage against the drop-out voltage. |
| 120/230 VAC indicator lamp (small) | Relay, or triac with bleeder | Triac leakage can make small lamps glow. |
| Motor, heater, or large load | Contactor or solid-state relay, driven by a PLC output | Do not switch directly from a small output. |
| Dry-contact signal to another system | Relay | Isolation and voltage freedom. |
| Pulse train to a stepper or servo drive | Transistor high-speed point | Match the signal levels. |

### Worked Example: Sizing Output Modules

**Application:** A machine has these loads:

- 12 solenoid valves, 24 VDC, 2.4 W each, switched at up to 2 Hz
- 8 LED indicators, 24 VDC, 20 mA each
- 4 contactor coils, 120 VAC, sealed current 0.1 A, inrush about 1 A for a few cycles (assumed)
- 1 beacon, 230 VAC, 0.5 A, switched a few times per shift
- 1 dry-contact alarm output to a third-party 24 VDC system, 50 mA

**Step 1: Classify the loads.**

| Group | Count | Output Type | Reason |
| --- | --- | --- | --- |
| Solenoid valves | 12 | Transistor (sourcing) | DC, rapid switching |
| LED indicators | 8 | Transistor (sourcing) | DC, low current |
| Contactor coils | 4 | Triac | 120 VAC, frequent enough, good surge handling |
| Beacon (230 VAC) and third-party alarm | 2 | Relay (isolated points) | Different voltages and isolation |

**Step 2: Apply 20% spare capacity and select module size.**

$$N_{req} = \lceil N_{base} \times 1.2 \rceil$$

- Transistor: $20 \times 1.2 = 24$, so 24 points, for example one 16-point and one 8-point module
- Triac: $4 \times 1.2 = 4.8$, rounded up to 5, so one 8-point triac module
- Relay: $2 \times 1.2 = 2.4$, rounded up to 3, so one 4-point or 8-point isolated relay module

**Step 3: Check group and field-supply current (transistor modules).**

- Valves: $12 \times \frac{2.4}{24} = 12 \times 0.1 = 1.2\,A$
- LEDs: $8 \times 0.02 = 0.16\,A$
- Total: $1.2 + 0.16 = 1.36\,A$
- With a 25% margin: $1.36 \times 1.25 = 1.7\,A$

Each valve draws 0.1 A, well below an assumed 0.5 A per-point rating. Splitting the load across commons, for example 8 valves on one group (0.8 A) and 4 valves plus 8 LEDs on another (0.56 A), keeps both below an assumed 4 A group limit. A 24 VDC field supply of 2 A or larger covers the requirement, and the next standard size leaves headroom.

**Step 4: Check the triac points.**

- Inrush: 1 A against an assumed 5 A one-cycle surge rating, which passes
- Continuous: $4 \times 0.1 = 0.4\,A$ against an assumed 2 A group rating, which passes
- Leakage: with 2 mA leakage and a coil impedance of $\frac{120}{0.1} = 1.2\,k\Omega$, the OFF-state voltage is $0.002 \times 1200 = 2.4\,V$, which is a small fraction of a typical drop-out voltage and passes

**Step 5: Check the relay points.**

- The 230 VAC beacon needs an AC-rated contact for 0.5 A. Check the AC-15 rating if it has a coil, or the resistive rating if it is a lamp or LED unit.
- The dry-contact alarm carries 50 mA at 24 VDC, which is above typical minimum switching loads (check the datasheet minimum).
- Both points need isolation from each other, because they carry different voltages. Use isolated-point relays and verify the insulation rating.

**Step 6: Apply suppression and protection.**

- Install flyback diodes (or diode-Zener combinations if fast release matters) across all 12 DC valve coils.
- Install RC snubbers or varistors across the AC coils and the beacon per the datasheet.
- Fuse each transistor and triac group as recommended.

**Result:** One 16-point and one 8-point 24 VDC sourcing transistor module, one 8-point 120 VAC triac module, and one isolated relay module, with external suppression on every inductive load.

### Wiring and Installation Practices

- Confirm the polarity of sourcing and sinking outputs before connecting loads, and check the wiring diagram and the load datasheet.
- Provide each output group with a fused, correct-voltage supply. Do not rely on the status LED to prove that the field supply is present.
- Place flyback diodes, snubbers, and varistors directly across the load coil, not at the module terminals, so that the spike current loop stays short.
- Segregate output wiring that carries inductive spikes from sensitive input and analog wiring.
- Use interposing relays or contactors for loads that exceed the module rating, for motors, and for loads that need dedicated isolation.
- Provide a manual emergency stop that removes power from the load circuit independently of the PLC output state.
- Label each terminal with the output address, the load, the group common, and the polarity.
- Leave spare points and spare terminals for future loads.
- Apply lockout and tagout before working on circuits that carry mains voltage, and verify de-energization with a meter.

### Troubleshooting

| Symptom | Probable Cause | Check or Fix |
| --- | --- | --- |
| Output LED lights, load does not operate | Missing field supply, blown fuse, open wiring, wrong polarity | Measure supply at the module terminals and voltage at the load |
| Load stays ON when the output is OFF (triac) | OFF-state leakage with a high-impedance load, or a failed triac | Measure the voltage across the OFF load, and add a bleeder or change to a relay |
| Load stays ON when the output is OFF (relay) | Welded contact | Replace the relay or the module, and find the cause (inrush, short circuit) |
| Load glows or hums when OFF | Triac or snubber leakage | Add a bleeder, or use a relay or transistor with a DC lamp |
| Triac load flickers or will not latch | Load current below the holding current | Add a parallel load or use a different output type |
| Relay chatters or fails early | Excessive switching rate, inductive load without suppression | Add suppression, reduce the cycle rate, or move to a transistor or triac output |
| Transistor output trips or resets | Overload, short circuit, inrush from a lamp or capacitive load | Check the load current and the module's lamp or capacitive rating |
| Module overheats | Too many points ON at high current, poor ventilation | Check the derating curve, and improve cooling or redistribute loads |
| Valve closes slowly | Plain flyback diode slows coil decay | Use a diode-Zener or TVS suppressor |
| Output works on the bench but not in the machine | Voltage drop in the supply or cable, missing return | Measure the load voltage while the output is ON |
| Output turns ON randomly when a nearby coil switches | Coupling from unsuppressed inductive loads | Add suppression and separate wiring |

### Common Pitfalls

- Using a relay output for fast, repetitive cycling, and wearing out the contacts within days or weeks.
- Connecting a DC load to a triac output, or an AC load to a transistor output.
- Assuming the vendor's sinking or sourcing terminology matches another vendor's convention.
- Omitting a flyback diode or snubber on inductive loads.
- Ignoring the release-time penalty of a plain diode across a valve coil.
- Ignoring triac leakage on small lamps, neon indicators, and low-power relay coils.
- Exceeding the group or module current limit while staying within the per-point rating.
- Forgetting that DC inductive and DC resistive relay contact ratings are much lower than the AC rating.
- Paralleling outputs to increase current.
- Relying on the LED indicator as proof that voltage reaches the load.
- Leaving the CPU-stop output behavior at its default for outputs that drive hazardous motion.
- Treating a standard output as suitable for a safety function.

**Key Points**

- A digital output is a switch for a user-supplied load circuit. Relay, transistor, and triac outputs differ in the load supply they can switch, speed, life, leakage, and isolation.
- Relay outputs switch AC or DC and give isolation per point, but they are slow and have limited electrical life. The life depends heavily on load type and switching rate.
- Transistor outputs are fast and long-lived but switch DC only. They are sourcing (PNP, high-side) or sinking (NPN, low-side), and the type must match the load wiring and any receiving input.
- Triac outputs switch AC only, with zero-cross turn-on, turn-off at current zero, and OFF-state leakage that can keep small loads energized. A bleeder resistor corrects the leakage, and a minimum load current is required for reliable latching.
- Inductive loads need suppression at the load. A plain flyback diode is simple but slows the release, while a diode with a Zener or a TVS releases faster.
- The worst-case delay from setting an output bit to a physical change is about one scan time plus the hardware switching delay.
- Check per-point, per-group, and per-module current limits, along with temperature derating.
- Choose the CPU-stop and fault behavior of each output deliberately, and use certified safety outputs for safety functions.
- All ratings and timings vary by product, so verify them against the module datasheet.

**Conclusion**

Choosing a digital output type means matching the load to the switch: supply type, current and inrush, switching rate, isolation needs, and tolerance to leakage. Relay outputs offer flexibility and isolation at the cost of speed and life. Transistor outputs give fast, durable DC switching, with attention to polarity and suppression. Triac outputs give durable AC switching, with attention to leakage, holding current, and surge. Careful checks of group current, derating, suppression, and fault behavior prevent most commissioning and long-term reliability problems.

**Related Topics**

- Digital input types for AC and DC signals, including sinking and sourcing inputs
- Sinking and sourcing wiring practices and field device interfacing
- Interposing relays, contactors, and solid-state relays
- IEC 61131-2 electrical requirements for programmable controllers
- Relay contact materials, arc physics, and utilization categories (AC-15, DC-13)
- Surge suppression: flyback diodes, RC snubbers, varistors, and TVS devices
- High-speed outputs: PTO, PWM, and stepper or servo drive interfacing
- Output fault modes, substitute values, and output forcing practices
- Safety output modules, safety relays, and safe torque off
- Remote and distributed I/O output blocks and IO-Link
- Panel design, derating, and thermal management
- Motor control circuits: starters, contactors, and soft starters