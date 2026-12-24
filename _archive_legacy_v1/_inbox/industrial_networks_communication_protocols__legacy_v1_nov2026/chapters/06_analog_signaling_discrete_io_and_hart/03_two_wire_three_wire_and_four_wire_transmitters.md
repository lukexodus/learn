## Two Wire, Three Wire, and Four Wire Transmitters

### Overview

The "wire count" of a transmitter describes how many conductors connect the field device to the control system and how the device obtains its operating power. It decides how much power the device can consume, how the loop is powered, where the common return runs, and which receivers it can connect to. In this reference the term applies to analog process transmitters whose output is 4 to 20 mA (or, for some three-wire devices, a voltage).

Five terms recur throughout:

- **Loop-powered device**: a device that draws all of its operating power from the same two conductors that carry its output signal.
- **Live zero**: a lower range value of 4 mA rather than 0 mA, so a minimum-scale reading still supplies current to power a two-wire device and a reading of 0 mA indicates a fault.
- **Compliance voltage**: the voltage range over which a current source can hold its commanded current regardless of the load resistance.
- **Active output**: an output stage that generates the loop voltage itself and sources current into the receiver.
- **Passive output**: an output stage that only regulates (sinks) the loop current and needs an external supply to drive it.

**Key Points**

- A **two-wire** transmitter receives power and sends its signal over one pair. It must operate on no more than the minimum fault current (about 3.6 mA) and a terminal voltage of roughly 10 to 12 V.
- A **three-wire** transmitter has a power wire, a common wire, and an output wire. The common conductor carries both supply current and signal return current, so voltage drop on it can introduce error.
- A **four-wire** transmitter has separate power conductors and a separate signal pair. It is not limited by the signal current, so it suits high-power instruments.
- The 4 to 20 mA signal is the same in all three. What differs is the power path, the grounding behavior, and the wiring compatibility with the receiver.
- Mismatching active and passive outputs and inputs is among the most common commissioning errors.
- Pin counts and terminology vary between manufacturers, so always verify against the device wiring diagram.

### Wire Count Versus Sensor Wiring

The wire count of a transmitter should not be confused with the lead-wire configuration of a resistance temperature detector (RTD). RTD 2-wire, 3-wire, and 4-wire connections describe how the sensing element is wired to compensate for lead resistance. They are unrelated to how a transmitter is powered. A temperature transmitter with a 3-wire RTD input can itself be a two-wire loop-powered transmitter.

### Standards and Conventions

| Document | Relevance |
| --- | --- |
| ISA-50.00.01 | Compatibility of analog signals for electronic industrial process instruments |
| IEC 60381-1 | Analogue signals for process control systems, direct current signals |
| NAMUR NE43 | Signal levels for failure information of digital transmitters (see below) |
| IEC 60079 series | Explosive atmospheres, including intrinsic safety (IEC 60079-11) |
| IEC 61010-1 | Safety requirements for electrical equipment for measurement, control, and laboratory use |

Edition numbers and national adoption vary, so confirm the edition required by the project and the authority having jurisdiction.

**NAMUR NE43 refresher.** NE43 reserves current values outside the normal range for diagnostics. A reading at or below about 3.6 mA signals a downscale failure, and a reading at or above about 21 mA signals an upscale failure. Normal measurement lies between about 3.8 and 20.5 mA. Manufacturers commonly choose alarm currents such as 3.6 mA, 21 mA, 21.5 mA, 22.5 mA, or 23 mA, so the exact value depends on the device and its configuration.

### Topology Overview

(svg_diagram) Transmitter Wiring Topologies

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 350" width="860" height="350" role="img" font-family="sans-serif" font-size="12">
<title>Transmitter Wiring Topologies (svg_diagram)</title>
<text x="20" y="24" font-size="15" font-weight="bold" fill="currentColor">Transmitter Wiring Topologies (svg_diagram)</text>

<text x="20" y="50" font-weight="bold" fill="currentColor">Two-wire (loop-powered)</text>

<rect x="100" y="70" width="100" height="50" rx="4" fill="none" stroke="currentColor" stroke-width="2" />

<text x="150" y="100" text-anchor="middle" fill="currentColor">Transmitter</text>

<rect x="20" y="170" width="70" height="60" rx="4" fill="none" stroke="currentColor" stroke-width="2" />

<text x="55" y="196" text-anchor="middle" fill="currentColor">Supply</text>

<text x="55" y="214" text-anchor="middle" fill="currentColor">24 V DC</text>

<rect x="210" y="170" width="70" height="60" rx="4" fill="none" stroke="currentColor" stroke-width="2" />

<text x="245" y="196" text-anchor="middle" fill="currentColor">Receiver</text>

<text x="245" y="214" text-anchor="middle" fill="currentColor">250 Ω</text>

<polyline points="55,170 55,95 100,95" fill="none" stroke="currentColor" stroke-width="2" />

<polyline points="200,95 245,95 245,170" fill="none" stroke="currentColor" stroke-width="2" />

<polyline points="245,230 245,260 55,260 55,230" fill="none" stroke="currentColor" stroke-width="2" />

<text x="40" y="164" fill="currentColor">+</text>

<text x="40" y="248" fill="currentColor">−</text>

<text x="222" y="86" font-size="11" fill="currentColor">4–20 mA</text>

<text x="20" y="290" fill="currentColor">Power and signal share one pair.</text>

<text x="20" y="308" fill="currentColor">Electronics run on under 3.6 mA.</text>

<text x="320" y="50" font-weight="bold" fill="currentColor">Three-wire</text>

<rect x="400" y="70" width="100" height="60" rx="4" fill="none" stroke="currentColor" stroke-width="2" />

<text x="450" y="96" text-anchor="middle" fill="currentColor">Transmitter</text>

<text x="450" y="114" text-anchor="middle" fill="currentColor">sourcing out</text>

<rect x="320" y="190" width="70" height="60" rx="4" fill="none" stroke="currentColor" stroke-width="2" />

<text x="355" y="216" text-anchor="middle" fill="currentColor">Supply</text>

<text x="355" y="234" text-anchor="middle" fill="currentColor">24 V DC</text>

<rect x="510" y="190" width="70" height="60" rx="4" fill="none" stroke="currentColor" stroke-width="2" />

<text x="545" y="216" text-anchor="middle" fill="currentColor">Receiver</text>

<text x="545" y="234" text-anchor="middle" fill="currentColor">250 Ω</text>

<polyline points="355,190 355,85 400,85" fill="none" stroke="currentColor" stroke-width="2" />

<text x="366" y="78" font-size="11" fill="currentColor">+V</text>

<polyline points="500,85 545,85 545,190" fill="none" stroke="currentColor" stroke-width="2" />

<text x="508" y="78" font-size="11" fill="currentColor">OUT</text>

<polyline points="450,130 450,280" fill="none" stroke="currentColor" stroke-width="2" />

<text x="458" y="165" font-size="11" fill="currentColor">COM</text>

<polyline points="355,250 355,280 545,280 545,250" fill="none" stroke="currentColor" stroke-width="2" />

<text x="320" y="310" fill="currentColor">Supply and signal share one common wire.</text>

<text x="320" y="328" fill="currentColor">Common carries supply plus signal current.</text>

<text x="620" y="50" font-weight="bold" fill="currentColor">Four-wire</text>

<rect x="620" y="70" width="60" height="60" rx="4" fill="none" stroke="currentColor" stroke-width="2" />

<text x="650" y="96" text-anchor="middle" fill="currentColor">Power</text>

<text x="650" y="114" text-anchor="middle" fill="currentColor">supply</text>

<rect x="720" y="70" width="110" height="60" rx="4" fill="none" stroke="currentColor" stroke-width="2" />

<text x="775" y="96" text-anchor="middle" fill="currentColor">Transmitter</text>

<text x="775" y="114" text-anchor="middle" fill="currentColor">(high power)</text>

<polyline points="680,85 720,85" fill="none" stroke="currentColor" stroke-width="2" />

<polyline points="680,115 720,115" fill="none" stroke="currentColor" stroke-width="2" />

<rect x="720" y="190" width="110" height="60" rx="4" fill="none" stroke="currentColor" stroke-width="2" />

<text x="775" y="216" text-anchor="middle" fill="currentColor">Receiver</text>

<text x="775" y="234" text-anchor="middle" fill="currentColor">4–20 mA input</text>

<polyline points="745,130 745,190" fill="none" stroke="currentColor" stroke-width="2" />

<polyline points="805,130 805,190" fill="none" stroke="currentColor" stroke-width="2" />

<text x="775" y="165" text-anchor="middle" font-size="11" fill="currentColor">signal</text>

<text x="650" y="146" text-anchor="middle" font-size="11" fill="currentColor">2 power wires</text>

<text x="620" y="310" fill="currentColor">Separate pairs for power and signal.</text>

<text x="620" y="328" fill="currentColor">Output may be active or passive.</text>

</svg>

### Two-Wire Transmitters

#### Operating principle

A two-wire transmitter behaves as a variable current regulator in series with the loop. The measurement electronics are powered from the loop, and the output stage adjusts the total loop current so that it is proportional to the process variable (PV). The loop current is the sum of the device's own quiescent current and a controlled shunt current, so the electronics always see a current that stays at or below the minimum signal level, while the total current tracks the measurement.

The live zero is what makes this possible. At 0 % of span the loop still carries 4 mA, so the transmitter always has power available. The failure signal (about 3.6 mA or less) must also leave the electronics working, so the entire device must run on that current.

#### Terminal voltage and loop power budget

The transmitter needs a minimum terminal voltage ($V_{tx,min}$) to operate. Typical values are in the range of about 10 to 12 V, and the exact figure is on the datasheet. Everything else in the loop must fit within the remaining supply voltage.

$$V_{supply} \ge V_{tx,min} + I_{max}\,(R_{rx} + R_{wire} + R_{other}) + V_{fixed}$$

Here $I_{max}$ is the highest current the transmitter can output, which is the high-alarm current (commonly 21 to 23 mA) rather than 20 mA. $V_{fixed}$ collects fixed voltage drops such as diodes. The maximum series resistance the supply can drive is:

$$R_{loop,max} = \frac{V_{supply} - V_{tx,min}}{I_{max}}$$

For a 24 V supply, $V_{tx,min} = 10.5$ V, and $I_{max} = 22$ mA:

$$R_{loop,max} = \frac{24 - 10.5}{0.022} \approx 613.6\ \Omega$$

The actual terminal voltage at any loop current is:

$$V_{term} = V_{supply} - I\,(R_{rx} + R_{wire} + R_{other}) - V_{fixed}$$

#### Power available to the electronics

The electronics must work at the minimum loop current, so their power draw is bounded by:

$$P_{electronics} \lesssim I_{q,max} \times V_{tx,min} = 3.6\ \text{mA} \times 10.5\ \text{V} \approx 37.8\ \text{mW}$$

[Inference] In practice the usable figure is lower, because part of the terminal voltage is dropped across protection diodes, the current sense element, and regulators. This is why two-wire devices are built around low-power sensors and electronics, and why features such as backlit displays, relay outputs, and powerful excitation sources are constrained or require a four-wire design.

#### Typical devices

Pressure and differential-pressure transmitters, temperature transmitters, many level transmitters (hydrostatic, guided-wave radar, and some non-contacting radar), and many positioners are available as two-wire devices. Capabilities vary by model.

#### Advantages and limitations

| Advantages | Limitations |
| --- | --- |
| Only one cable pair per device | Very limited power for the device |
| Signal and power share a loop, so wiring cost is low | Supply voltage limits how much loop resistance is allowed |
| Well suited to intrinsically safe installations because low power is drawn | Total loop resistance includes barriers, indicators, and cable |
| A broken wire is detected immediately, because the loop current goes to 0 mA | Not suitable for measurements that need heaters, high-power excitation, or fast actuation |
| Simple to power and isolate from a single supply | Terminal voltage must be verified at the alarm current, not just at 20 mA |

#### Receiver compatibility

A two-wire transmitter needs a loop supply. It connects to a passive (sink) analog input together with an external 24 V supply, or to an active (source) analog input, where the input module supplies the loop power. A device that supplies the loop power is often called a "transmitter power supply" or "repeater power supply". These typically also provide galvanic isolation and an isolated 4 to 20 mA output.

### Three-Wire Transmitters

#### Operating principle

A three-wire transmitter has a supply terminal, a common terminal, and an output terminal. It draws its operating power from a separate supply wire (commonly 24 V DC), and its output signal is sourced between the output terminal and the common. The same common wire therefore carries the supply return current and the signal return current.

The output may be a current (4 to 20 mA) or a voltage (for example 0 to 10 V or 1 to 5 V), and voltage outputs are common in HVAC and OEM sensors. In this context "three-wire" is similar in structure to the three-wire discrete sensor used in 24 V DC digital I/O, but here the output is analog.

#### The shared-common problem

Because the common wire carries both currents, its resistance creates a voltage drop that appears as an offset between the transmitter reference and the receiver reference.

$$\Delta V = (I_q + I_{sig})\,R_{com}$$

For a voltage-output device, $\Delta V$ adds directly to the signal as an error.

**Example**

A three-wire transmitter draws $I_q = 25$ mA from the supply and outputs up to $I_{sig} = 20$ mA, so the common carries 45 mA at full scale. The cable is 500 m of 1.0 mm² copper, approximately 17.5 Ω per kilometer per conductor, so $R_{com} \approx 8.75\ \Omega$.

$$\Delta V = 0.045 \times 8.75 \approx 0.39\ \text{V}$$

For a 0 to 10 V output this is about 3.9 % of span, which is large compared with typical accuracy specifications. For a regulated current output the direct error is much smaller, because the output stage controls the current, but the drop still consumes compliance headroom, and some designs remain sensitive to it. The effect is design-dependent, so check the manufacturer's wiring guidance.

Mitigations:

1. Keep the cable run short, or use a larger conductor cross-section for the common.
2. Use a separate return for the signal (which makes the device functionally four-wire).
3. Use a differential receiver input that references the transmitter common directly.
4. Use galvanic isolation between the supply and the receiver.

#### Advantages and limitations

| Advantages | Limitations |
| --- | --- |
| More power available than a two-wire device, since supply current is not limited to the signal current | Three conductors per device |
| Simple, low-cost construction | Common-wire drop and ground offsets affect accuracy |
| Common in OEM, HVAC, and machine-level sensors | Supply and receiver grounds must be coordinated |
| Can provide voltage or current outputs | A break in the common wire can produce unpredictable output |

#### Receiver compatibility

The transmitter output is normally sourced, so it is connected to a receiver input that expects a sourcing device. The receiver and the supply must share a reference (the common). Some analog input modules have a single-ended input referenced to a module common, which suits three-wire devices directly. Isolated differential channels may need the common connected to a defined reference point.

### Four-Wire Transmitters

#### Operating principle

A four-wire transmitter takes power from a dedicated pair and provides its measurement signal on a separate pair. The device is therefore not limited by the signal current, and can consume as much power as its supply allows. The power supply may be 24 V DC or an AC supply such as 100 to 240 V AC (model-dependent), and in many designs the power supply, the sensing circuitry, and the output are galvanically isolated from each other.

#### Active and passive outputs

| Output type | Who powers the 4 to 20 mA loop | Typical receiver |
| --- | --- | --- |
| **Active (sourcing)** | The transmitter supplies the loop current and voltage | Passive input, which measures the current without driving it |
| **Passive (sinking)** | An external loop supply is required | Active input, which supplies the loop, or a passive input plus an external supply |

For an active output the maximum load resistance follows from the output compliance voltage $V_{comp}$:

$$R_{L,max} = \frac{V_{comp}}{I_{max}}$$

For example, a device with $V_{comp} = 12$ V and $I_{max} = 22$ mA allows up to about 545 Ω in the loop, and datasheets commonly state this limit as a maximum load.

#### Typical devices

Electromagnetic and Coriolis flowmeters, many ultrasonic and vortex meters, process analyzers (pH, conductivity, gas), heated or high-power sensors, and instruments with relays, displays, or additional outputs are often four-wire devices. Many manufacturers offer both a loop-powered and a four-wire variant for the same measurement principle, so the choice depends on the application.

#### Advantages and limitations

| Advantages | Limitations |
| --- | --- |
| Ample power for sensing, heaters, displays, and relay or digital outputs | Four conductors and a separate power source |
| No shared conductor between power and signal, so no common-wire error | Higher installation cost |
| Galvanic isolation is common | Harder to qualify for intrinsic safety, because mains-level or higher power is present |
| Output compliance is independent of the supply sharing | Power failure silences both the device and its signal, and the receiver reads about 0 mA |

#### Hazardous areas

Four-wire devices powered from mains or from higher-power supplies are normally installed using protection concepts other than intrinsic safety, such as flameproof enclosures or increased safety. Certification depends on the model and region.

### Comparison

| Property | Two-wire | Three-wire | Four-wire |
| --- | --- | --- | --- |
| Conductors per device | 2 | 3 | 4 (plus optional shield) |
| Power source | The signal loop | Separate supply, shared common | Separate supply pair |
| Power available to the device | Very low (tens of mW at most) | Moderate | High (watts to tens of watts, model-dependent) |
| Output type | 4 to 20 mA | 4 to 20 mA or voltage | 4 to 20 mA, often with additional outputs |
| Output role | Passive (regulates loop current) | Active (sourcing) | Active or passive |
| Common-wire error risk | None | Yes | None |
| Galvanic isolation | Depends on device | Usually not isolated | Often isolated |
| Intrinsic safety suitability | Good | Limited | Limited |
| Typical examples | Pressure, temperature, level | HVAC and OEM sensors, some analyzers | Mag meters, Coriolis, analyzers |
| Failure of power supply | Loop reads 0 mA | Output lost | Device and signal lost |

### Active and Passive Wiring Combinations

The most important commissioning question is who provides the loop power.

| Device output | Receiver input | Result |
| --- | --- | --- |
| Passive (two-wire, or passive four-wire) | Passive, with an external 24 V supply wired in series | Works, with the external supply in the loop |
| Passive | Active (module supplies the loop) | Works, because the module powers the loop |
| Active | Passive | Works, because the device powers the loop |
| Active | Active | Two supplies are in series or in conflict, so the signal is wrong or nonexistent, and equipment damage is possible |
| Passive | Passive, with no supply | No current flows, and the receiver reads about 0 mA |

Vendors use different terms such as source and sink, internally powered and externally powered, or active and passive, and they do not always use them with the same meaning. Rely on the wiring diagram and terminal markings of the specific devices rather than the names.

### Loop Power Budget Worked Example

This Python sketch checks the terminal voltage of a two-wire transmitter at its high-alarm current for several loop configurations. The resistance values and fixed drops are illustrative, so use datasheet values for real designs.

```python
from dataclasses import dataclass


@dataclass
class LoopElement:
    name: str
    resistance_ohm: float = 0.0
    drop_v: float = 0.0  # fixed drop, e.g. a diode


def evaluate(label, v_supply, v_tx_min, i_max_ma, elements):
    i = i_max_ma / 1000.0
    drop = sum(e.drop_v + i * e.resistance_ohm for e in elements)
    r_total = sum(e.resistance_ohm for e in elements)
    v_term = v_supply - drop
    margin = v_term - v_tx_min
    status = "PASS" if margin >= 0 else "FAIL"
    print(f"{label:<28} R={r_total:5.0f} ohm  V_term={v_term:6.2f} V  "
          f"margin={margin:+6.2f} V  {status}")


V_SUPPLY = 24.0
V_TX_MIN = 10.5
I_ALARM_MA = 22.0

receiver = LoopElement("Receiver sense resistor", resistance_ohm=250.0)
cable = LoopElement("Cable, round trip", resistance_ohm=20.0)
indicator = LoopElement("Field indicator", drop_v=1.0)
barrier = LoopElement("IS barrier", resistance_ohm=300.0)

print(f"Maximum series resistance at {I_ALARM_MA:.0f} mA: "
      f"{(V_SUPPLY - V_TX_MIN) / (I_ALARM_MA / 1000.0):.1f} ohm")
evaluate("A: indicator, no barrier", V_SUPPLY, V_TX_MIN, I_ALARM_MA,
         [receiver, cable, indicator])
evaluate("B: indicator + barrier", V_SUPPLY, V_TX_MIN, I_ALARM_MA,
         [receiver, cable, indicator, barrier])
evaluate("C: barrier, no indicator", V_SUPPLY, V_TX_MIN, I_ALARM_MA,
         [receiver, cable, barrier])
```

**Output**



```
Maximum series resistance at 22 mA: 613.6 ohm
A: indicator, no barrier     R=  270 ohm  V_term= 17.06 V  margin= +6.56 V  PASS
B: indicator + barrier       R=  570 ohm  V_term= 10.46 V  margin= -0.04 V  FAIL
C: barrier, no indicator     R=  570 ohm  V_term= 11.46 V  margin= +0.96 V  PASS
```

Case B fails by a few tens of millivolts at the alarm current. The loop would appear to work at normal currents and still lose its upscale alarm, which shows why the budget must be checked at the alarm current. The "maximum series resistance" line excludes fixed drops such as the indicator's 1.0 V, so it is an upper bound on resistance alone.

### Fault Behavior and Diagnostics

| Condition | Two-wire | Three-wire | Four-wire |
| --- | --- | --- | --- |
| Open signal wire | Loop current drops to about 0 mA | Output reads 0 mA or an undefined value | Active output reads about 0 mA, and a passive output with no loop current reads about 0 mA |
| Loss of power | Same as an open loop | Output lost | Device and signal lost, and the receiver reads about 0 mA |
| Sensor failure | Device drives the NE43 alarm current | Device may drive an alarm level or a defined state, depending on the model | Device drives the NE43 alarm current, plus relays or status outputs if fitted |
| Broken common wire | Not applicable | Output offset or erratic readings | Not applicable |

All three types rely on the receiver to treat readings below about 3.6 mA, above about 21 mA, and near 0 mA as faults rather than as measurements. Receiver diagnostics, such as wire-break detection, are vendor-specific.

### HART and Digital Communication

HART (Highway Addressable Remote Transducer) superimposes a digital signal on the 4 to 20 mA current using Bell 202 frequency-shift keying (1200 Hz for a 1 and 2200 Hz for a 0, roughly ±0.5 mA). The digital signal averages to zero over time, so the analog value is undisturbed.

| Topology | HART considerations |
| --- | --- |
| Two-wire | Needs a total loop resistance within the HART window (typically about 230 to 1100 Ω, verify per device). A communicator connects across the loop |
| Three-wire | HART is less common. Where supported, the same loop-resistance rules apply |
| Four-wire | Active outputs may have internal resistance, and a passive output needs a suitable loop supply and resistance for the HART signal |

Excess filtering at analog inputs can attenuate the HART signal, so use HART-compatible input channels where digital data is required.

### Grounding, Shielding, and Isolation

- Use **shielded twisted-pair** cable for signal conductors, and ground the shield at one end only, normally at the control-room end.
- Keep the loop referenced to **one** ground point. Two grounds at different potentials create circulating error currents.
- For three-wire devices, define the reference point deliberately. Consider the common conductor carefully, because it carries power and signal return.
- Use **galvanic isolation** (loop isolators, isolated input channels, or isolated repeater power supplies) when ground potential differences, multiple supplies, or mixed topologies are present.
- In hazardous areas, respect the intrinsic safety **entity parameters**, where the associated apparatus values ($U_o$, $I_o$, $P_o$, $C_o$, $L_o$) must be within the field device and cable values ($U_i$, $I_i$, $P_i$, $C_i$, $L_i$).
- Separate signal cables from power and motor cables, and provide surge protection where transients are likely.

### Selecting the Right Type

```mermaid
flowchart TD
    A["Start: define measurement and device power demand"] --> B{"Can the device run on under 3.6 mA of quiescent current?"}
    B -->|"Yes"| C["Two-wire loop-powered transmitter"]
    B -->|"No"| D{"Is a separate DC supply available and is a shared common acceptable?"}
    D -->|"Yes, moderate power, short run"| E["Three-wire transmitter"]
    D -->|"No, or high power, or isolation needed"| F["Four-wire transmitter"]
    C --> G{"Hazardous area?"}
    G -->|"Yes"| H["Intrinsic safety barrier or isolator, check entity parameters and voltage budget"]
    G -->|"No"| I["Check loop power budget at the alarm current"]
    E --> J["Check common-wire drop and grounding"]
    F --> K{"Active or passive output?"}
    K -->|"Active"| L["Connect to a passive input"]
    K -->|"Passive"| M["Provide loop supply, or use an active input"]
```

| Selection factor | Guidance |
| --- | --- |
| Power demand of the instrument | Low demand favors two-wire. High demand (heaters, coils, displays, relays) requires four-wire |
| Installation cost | Two-wire is typically the cheapest to wire. Four-wire costs more |
| Hazardous area classification | Two-wire is easiest to qualify as intrinsically safe |
| Accuracy and noise sensitivity | Avoid shared-common error by choosing two- or four-wire, or by controlling the common-wire drop |
| Isolation requirements | Four-wire devices often include galvanic isolation. Add isolators otherwise |
| Existing I/O hardware | Match the device to the active or passive input type available |
| Diagnostics and outputs | Four-wire devices often add relays, pulse or frequency outputs, and richer diagnostics |

### Commissioning and Verification

1. Confirm the **wire count and terminal assignments** against the manufacturer's wiring diagram, and verify the polarity.
2. For two-wire devices, measure the **terminal voltage** at 20 mA and, where possible, at the alarm current, and confirm it exceeds $V_{tx,min}$ with margin.
3. Verify whether the output is **active or passive**, and confirm that exactly one loop supply is present.
4. For three-wire devices, measure the **voltage between the transmitter common and the receiver common** under load to detect shared-common error.
5. Run a **five-point check** at 0, 25, 50, 75, and 100 % of span (4, 8, 12, 16, and 20 mA) and compare the receiver scaling.
6. Test **fault behavior**: simulate an open wire and a power loss, and verify the receiver raises an alarm and moves the process to its defined safe state.
7. Record the loop supply voltage, the terminal voltage, and the test results in the instrument record.

When using a loop calibrator, select the mode that matches the loop. A "source mA" mode drives a receiver input that has no loop supply, while a "simulate transmitter" mode makes the calibrator behave like a two-wire transmitter in a loop that already has a supply. Selecting the wrong mode produces a dead loop or a conflict between two supplies. Before breaking any live loop, check the effect on interlocks and the process, because the receiver will read 0 mA.

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Reads about 0 mA | Open wire, no supply, reversed polarity, passive output with no loop supply | Loop voltage, continuity, fuses, polarity, active or passive configuration |
| Cannot reach 20 mA, or loses the high alarm | Supply voltage too low, or too much loop resistance | Terminal voltage at the alarm current, barrier and indicator drops |
| Output stuck near 3.6 mA | Downscale failure signal | Device diagnostics, sensor connection |
| Output stuck at 21 to 23 mA | Upscale failure signal or saturation | Device diagnostics, process overrange |
| Offset that varies with load or supply current (three-wire) | Voltage drop on the shared common | Common conductor resistance and routing, use a separate return or isolator |
| Reading noisy or erratic | Ground loop, bad shield, multiple grounds | Single-point grounding, shield termination, isolation |
| No signal and possible damage after wiring | Active output connected to an active input | Confirm exactly one loop supply |
| HART communication fails | Loop resistance outside the HART window, filtering, no HART-capable input | Total loop resistance, input module compatibility |

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Designing the loop budget for 20 mA instead of the alarm current | Failure signaling saturates and the alarm is lost | Budget for the transmitter's maximum alarm current |
| Ignoring barrier and indicator drops | Insufficient terminal voltage | Include every series element in the budget |
| Connecting an active output to an active input | No signal, possible damage | Use passive on one side, or an isolator |
| Sharing the common of a three-wire voltage output with power return over long cables | Offset error | Use a dedicated return, shorten the run, or use an isolator |
| Assuming wire count implies output type | Wrong wiring | Verify active or passive per device |
| Grounding the loop at two points | Ground loop error currents | Single-point ground or galvanic isolation |
| Treating about 0 mA as a valid minimum reading | A fault is read as a true zero | Detect readings below about 3.6 mA as faults |
| Using a two-wire device where the application needs more power | Device cannot operate reliably | Select a four-wire variant |

### Practical Design Checklist

1. Decide the topology from the instrument's power demand, area classification, and installation constraints.
2. Confirm the **active or passive** nature of the device output and the receiver input, and the number of loop supplies.
3. Compute the **loop power budget** at the alarm current, including all barriers, isolators, indicators, and cable.
4. Specify the cable type, shield termination, and the single grounding point.
5. For three-wire devices, estimate the **common-wire drop** and confirm it is acceptable.
6. Choose the alarm direction (high or low) according to the safe state of the process.
7. Check HART requirements, if any, for loop resistance and input compatibility.
8. Document the topology, ranges, supplies, grounding, and terminal numbers on the loop diagram.

Behavior and numeric limits, such as minimum terminal voltage, alarm currents, maximum load resistance, and HART resistance windows, vary between manufacturers and models, so confirm them in the datasheets of the installed devices.

**Conclusion**

The wire count of a transmitter is a statement about its power path as much as its signal path. A two-wire device offers the lowest wiring cost, the best fit with intrinsic safety, and automatic fault detection from the live zero, at the price of a very small power budget and a loop that must be checked at the alarm current. A three-wire device offers more power at low cost, but its shared common makes it sensitive to wiring drop and grounding. A four-wire device provides ample power and isolation for demanding instruments, but costs more to install and needs careful attention to whether its output is active or passive. Matching the topology to the instrument, verifying the loop supply arrangement, and budgeting voltage at the alarm current are the habits that prevent most field problems.

**Related Topics**

- Current loop signaling: 4 to 20 mA
- Voltage signals: 0 to 10 V and variants
- HART protocol commands, device variables, and multidrop operation
- Intrinsically safe loop design: barriers, entity parameters, and loop isolators
- Loop-powered isolators, repeater power supplies, and signal conditioners
- Analog input module architectures: active and passive channels, filtering, and isolation
- Discrete I/O: sinking and sourcing, and PNP and NPN three-wire sensors
- Ground loops, shielding, and EMC practice in instrumentation cabling
- Loop calibrators and loop-check procedures
- NAMUR NE43 and NE107 diagnostics and asset management integration