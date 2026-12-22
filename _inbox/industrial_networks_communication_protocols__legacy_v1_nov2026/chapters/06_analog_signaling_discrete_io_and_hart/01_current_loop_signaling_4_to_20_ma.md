## Current Loop Signaling: 4 to 20 mA

### Overview

The 4 to 20 mA current loop is the dominant analog signaling method in process instrumentation. A transmitter regulates a DC current between 4 mA and 20 mA, and that current represents a measured process variable (PV) such as pressure, temperature, level, or flow. Because the same series current flows through every element of the loop, the signal does not degrade over cable resistance, and it can travel long distances through electrically noisy plants.

Three terms recur throughout this reference:

- **Live zero**: the signal's lower range value is 4 mA rather than 0 mA, so a reading of 0 mA can only mean a fault such as a broken wire or lost power.
- **Compliance voltage**: the supply voltage range over which a current source can hold its commanded current regardless of the load resistance.
- **Span**: the difference between the upper range value (URV) and the lower range value (LRV) of a measurement. In current terms the span is $20 - 4 = 16$ mA.

**Key Points**

- The measured variable is encoded in current. 4 mA corresponds to 0 % of span and 20 mA to 100 % of span.
- The live zero separates a true zero reading from a dead loop and also supplies operating power to two-wire transmitters.
- Loop length is limited by loop resistance and the supply's compliance voltage, not by signal attenuation.
- A conventional loop has exactly one current source, one power supply, and one or more series receivers.
- Fault signaling (NAMUR NE43) reserves current values below about 3.6 mA and above about 21 mA for diagnostics.
- A digital protocol such as HART can be superimposed on the same wires without disturbing the analog value.

### Origins and Standards

The 4 to 20 mA standard evolved from the 3 to 15 psi pneumatic signal range, which also used a live zero. Early electronic instruments used 10 to 50 mA, which was later replaced by the lower-power 4 to 20 mA range. The scaling between pneumatic and electrical signals is linear:

$$P = 3 + 12 \cdot \frac{I - 4}{16}\ \text{psi}$$

This works out to 0.75 psi per mA, which is the conversion an I/P (current-to-pressure) transducer performs.

| Standard / Document | Relevance |
| --- | --- |
| ISA-50.00.01 (formerly ANSI/ISA-50.1) | Compatibility of analog signals for electronic industrial process instruments |
| IEC 60381-1 | Analogue signals for process control systems, direct current signals |
| NAMUR NE43 | Standardization of the signal level for failure information of digital transmitters |
| NAMUR NE107 | Self-monitoring and diagnosis of field devices |
| IEC 60079 series | Explosive atmospheres, including intrinsically safe loops |

Edition numbers and national adoption vary, so confirm the edition applicable to your project.

### Why Current Instead of Voltage

| Property | Current loop (4 to 20 mA) | Voltage signal (e.g., 1 to 5 V, 0 to 10 V) |
| --- | --- | --- |
| Effect of wire resistance | None, within the compliance range, because current is the same in every series element | Introduces voltage drop and gain error |
| Noise susceptibility | Low. The source holds the current and the loop impedance is low | Higher, especially with long runs and high-impedance inputs |
| Typical practical distance | Hundreds of meters to kilometers | Short, typically within a panel or a few tens of meters |
| Fault detection | Built in through the live zero | Needs extra logic because 0 V can be a valid value |
| Powering the device | A two-wire transmitter can be powered from the signal current | Needs separate power wiring |
| Multiple receivers | Connected in series, which raises total loop resistance | Connected in parallel, which loads the source |

A transmitter behaves as a high-impedance, regulated current source. Series interference voltages and conductor voltage drops therefore do not change the loop current, provided the supply has enough headroom to keep the transmitter in compliance.

### Signal Scaling Mathematics

The relationship between the process variable and loop current is linear.

**PV to current**

$$I = 4 + 16 \cdot \frac{PV - LRV}{URV - LRV}\ \text{mA}$$

**Current to PV**

$$PV = LRV + \frac{I - 4}{16}\,(URV - LRV)$$

**Percent of span**

$$\%\text{span} = \frac{I - 4}{16} \times 100$$

One percent of span is 0.16 mA, and 1 mA is 6.25 % of span.

| % of span | Current (mA) |
| --- | --- |
| 0 | 4.0 |
| 25 | 8.0 |
| 50 | 12.0 |
| 75 | 16.0 |
| 100 | 20.0 |

**Example**

A pressure transmitter is ranged 0 to 10 bar ($LRV = 0$, $URV = 10$) and reads 12.0 mA:

$$PV = 0 + \frac{12 - 4}{16}\times 10 = 5\ \text{bar}$$

A temperature transmitter is ranged 50 to 250 °C and measures 100 °C:

$$I = 4 + 16\cdot\frac{100 - 50}{250 - 50} = 4 + 16\cdot 0.25 = 8\ \text{mA}$$

Square-root-extracted signals, such as differential-pressure flow transmitters configured for flow output, are non-linear in the PV but still linear in current against the configured output variable. Confirm what the transmitter is configured to output before scaling in the receiver.

### Voltage Conversion with a Sense Resistor

A receiver converts current to voltage with a precision resistor using Ohm's law, $V = I \cdot R$.

| Sense resistor | Voltage at 4 mA | Voltage at 20 mA |
| --- | --- | --- |
| 250 Ω | 1.0 V | 5.0 V |
| 500 Ω | 2.0 V | 10.0 V |
| 100 Ω | 0.4 V | 2.0 V |

The resistor dissipates $P = I^2 R$. For 250 Ω at 20 mA, $P = (0.02)^2 \times 250 = 0.1$ W. At the fault current of 22 mA it rises to about 0.12 W. Resistor tolerance and temperature coefficient add directly to measurement error.

### Loop Topologies

(svg_diagram) Two-Wire Loop-Powered Circuit

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" role="img" font-family="sans-serif" font-size="12">
<title>Two-Wire 4-20 mA Loop (svg_diagram)</title>
<text x="20" y="26" font-size="15" font-weight="bold" fill="currentColor">Two-Wire 4-20 mA Loop (svg_diagram)</text>
<rect x="60" y="120" width="110" height="110" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="115" y="170" text-anchor="middle" fill="currentColor">Loop supply</text>
<text x="115" y="188" text-anchor="middle" fill="currentColor">24 V DC</text>
<text x="124" y="114" fill="currentColor">+</text>
<text x="124" y="248" fill="currentColor">−</text>
<polyline points="115,120 115,80 270,80" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="270" y="50" width="170" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="355" y="76" text-anchor="middle" fill="currentColor">Two-wire transmitter</text>
<text x="355" y="94" text-anchor="middle" fill="currentColor">(loop powered)</text>
<polyline points="440,80 640,80 640,130" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="610" y="130" width="60" height="80" fill="none" stroke="currentColor" stroke-width="2" />
<text x="640" y="165" text-anchor="middle" fill="currentColor">250 Ω</text>
<text x="640" y="183" text-anchor="middle" fill="currentColor">sense</text>
<text x="640" y="232" text-anchor="middle" fill="currentColor">1–5 V at the input</text>
<polyline points="640,210 640,290 115,290 115,230" fill="none" stroke="currentColor" stroke-width="2" />
<polygon points="520,74 536,80 520,86" fill="currentColor" />
<text x="500" y="66" text-anchor="middle" fill="currentColor">I = 4–20 mA</text>
<polygon points="380,284 364,290 380,296" fill="currentColor" />
<text x="372" y="314" text-anchor="middle" fill="currentColor">Same current at every point in the loop</text>
<text x="355" y="168" text-anchor="middle" fill="currentColor">Transmitter minimum terminal voltage ≈ 10.5 V (typical)</text>
<text x="355" y="186" text-anchor="middle" fill="currentColor">Remaining supply voltage is available for receivers and wiring</text>
</svg>

#### Two-wire (loop-powered) transmitters

The transmitter draws all of its operating power from the signal pair. It must operate on no more than about 3.6 mA, so that it still works when it signals a downscale fault. This is the most common field configuration for pressure, temperature, and level devices.

#### Three-wire transmitters

Power is supplied on a separate wire and the signal current returns through a common conductor shared with the supply. Shared returns can create ground offset errors, so verify the common-conductor wiring carefully.

#### Four-wire transmitters

Separate conductors carry power and signal. The device can consume far more than 4 mA, so this is used for analyzers, magnetic flowmeters, and other power-hungry instruments. The 4 to 20 mA output can be either **active** (the device sources the loop current itself) or **passive** (isolated, and it needs an external loop supply).

#### Active vs. passive receiver inputs

| Input type | Who supplies loop power | Typical use |
| --- | --- | --- |
| Passive (sink) input | An external supply wired into the loop | Two-wire transmitter with a separate 24 V supply |
| Active (source) input | The analog input module | Two-wire transmitter powered directly from the module |

Terminology and wiring differ between vendors. Connecting an active output to an active input, or a passive output to a passive input without a supply, leaves the loop dead, and some mismatches can damage equipment. Always follow the module and device wiring diagrams.

### Loop Power Budget

The supply voltage must cover the transmitter's minimum terminal voltage plus the voltage drop across every series element at the maximum loop current.

$$V_{supply} \ge V_{tx,min} + I_{max}\,(R_{rx} + R_{wire} + R_{other})$$

The maximum total resistance the supply can drive is:

$$R_{loop,max} = \frac{V_{supply} - V_{tx,min}}{I_{max}}$$

Use for $I_{max}$ the highest current the transmitter can drive, which is the high-alarm current (commonly 21 to 23 mA) rather than 20 mA, so that fault signaling does not drive the transmitter out of compliance.

**Example**

- $V_{supply} = 24$ V, $V_{tx,min} = 10.5$ V (typical for a loop-powered transmitter, check the datasheet), $I_{max} = 20$ mA
- Receiver sense resistor $R_{rx} = 250$ Ω
- 1 km of 1.0 mm² copper cable, about 17.5 Ω per conductor, so $R_{wire} \approx 35$ Ω round trip

$$R_{loop,max} = \frac{24 - 10.5}{0.020} = 675\ \Omega$$



$$R_{total} = 250 + 35 = 285\ \Omega \;<\; 675\ \Omega$$

The voltage at the transmitter terminals at 20 mA is $24 - 0.020 \times 285 = 18.3$ V, a margin of 7.8 V over the 10.5 V minimum.

**Maximum cable length** from a given resistance budget, with per-conductor resistance $r$ in Ω per unit length:

$$L_{max} = \frac{R_{loop,max} - R_{rx}}{2\,r}$$

For the example, $L_{max} = (675 - 250) / (2 \times 17.5\ \Omega/\text{km}) \approx 12.1$ km. In practice the length is also limited by cable capacitance for digital overlays, by noise, and by installation practice, so this figure is a theoretical ceiling.

**Intrinsic safety barriers** and loop isolators add series resistance or a voltage drop of their own. Include the datasheet value for each in $R_{other}$, because zener barriers in particular can consume a substantial part of the available headroom.

### Fault Signaling and NAMUR NE43

Because 4 mA is the lowest valid reading, the range below it can signal diagnostic conditions. NAMUR NE43 defines these recommended values.

| Current range | Meaning |
| --- | --- |
| ≤ 3.6 mA | Failure signal, downscale |
| 3.6 to 3.8 mA | Under-range, measured value below the valid range |
| 3.8 to 20.5 mA | Valid measuring range, including normal over/under-range margin |
| 20.5 to 21.0 mA | Over-range |
| ≥ 21.0 mA | Failure signal, upscale |
| ≈ 0 mA | Open loop, no power, or hard failure (not a transmitter-issued signal) |

Many devices let you choose between high and low alarm direction through a jumper, a switch, or a configuration setting, and the exact alarm values vary by manufacturer (21.5, 22.5, or 23 mA are common upscale values). Choose the direction by the plant's safe state. A burnout toward a high or low reading that drives a control valve closed or open must be consistent with the process safety analysis.

### Resolution and Accuracy

A receiver with an $n$-bit ADC whose full scale corresponds to 20 mA has this many usable counts across the 4 to 20 mA span:

$$N_{span} = 2^{n} \cdot \frac{16}{20} = 0.8 \cdot 2^{n}$$

| ADC bits | Counts across 4 to 20 mA | Current per count | Resolution (% of span) |
| --- | --- | --- | --- |
| 12 | ≈ 3277 | ≈ 0.0049 mA | ≈ 0.031 % |
| 16 | ≈ 52429 | ≈ 0.0003 mA | ≈ 0.0019 % |

Some modules map 4 to 20 mA to a fixed nominal count range. For example, many Siemens analog input modules map the range to 0 to 27648 counts. Overshoot and undershoot regions extend beyond those counts. Count ranges are module-dependent, so verify them in the module manual.

**Error budget.** Independent error sources combine by root-sum-square (RSS):

$$E_{total} = \sqrt{E_{tx}^{2} + E_{R}^{2} + E_{ADC}^{2} + \dots}$$

**Example**

A transmitter accurate to 0.075 % of span, a 0.1 % sense resistor, and an ADC accurate to 0.05 % of span:

$$E_{total} = \sqrt{0.075^2 + 0.1^2 + 0.05^2} = \sqrt{0.018125} \approx 0.13\ \%\ \text{of span}$$

The resistor error applies only when conversion is done with an external resistor. When the module has an internal shunt, its accuracy is specified in the module datasheet.

### Receiver and Software Handling

The following Python sketch scales a loop current to engineering units and classifies the result against NE43 thresholds.

```python
NE43_LOW_FAIL = 3.6
NE43_LOW_VALID = 3.8
NE43_HIGH_VALID = 20.5
NE43_HIGH_FAIL = 21.0


def ma_to_pv(i_ma, lrv, urv):
    return lrv + (i_ma - 4.0) / 16.0 * (urv - lrv)


def pv_to_ma(pv, lrv, urv):
    return 4.0 + 16.0 * (pv - lrv) / (urv - lrv)


def classify(i_ma):
    if i_ma < 0.5:
        return "OPEN_CIRCUIT"
    if i_ma <= NE43_LOW_FAIL:
        return "FAULT_LOW"
    if i_ma < NE43_LOW_VALID:
        return "UNDER_RANGE"
    if i_ma <= NE43_HIGH_VALID:
        return "NORMAL"
    if i_ma < NE43_HIGH_FAIL:
        return "OVER_RANGE"
    return "FAULT_HIGH"


if __name__ == "__main__":
    lrv, urv = 0.0, 10.0  # bar
    for i in (0.0, 3.5, 3.7, 4.0, 12.0, 20.0, 20.7, 22.0):
        status = classify(i)
        if status in ("NORMAL", "UNDER_RANGE", "OVER_RANGE"):
            pv_text = f"{ma_to_pv(i, lrv, urv):.2f} bar"
        else:
            pv_text = "n/a"
        print(f"{i:5.2f} mA | {status} | {pv_text}")
```

**Output**



```
 0.00 mA | OPEN_CIRCUIT | n/a
 3.50 mA | FAULT_LOW | n/a
 3.70 mA | UNDER_RANGE | -0.19 bar
 4.00 mA | NORMAL | 0.00 bar
12.00 mA | NORMAL | 5.00 bar
20.00 mA | NORMAL | 10.00 bar
20.70 mA | OVER_RANGE | 10.44 bar
22.00 mA | FAULT_HIGH | n/a
```

The fault values are not converted to a PV because they carry diagnostic meaning rather than a measurement. Production control code should hold the last good value or force a defined safe state, and it should raise an alarm on any `FAULT_*` or `OPEN_CIRCUIT` status, with a debounce time suited to the process. Module diagnostics vary by vendor. Many analog input modules offer wire-break detection and underrange and overrange flags that should be used alongside software checks.

### HART Superimposed on the Loop

HART (Highway Addressable Remote Transducer) modulates a small digital signal on top of the 4 to 20 mA current using Bell 202 frequency-shift keying. A frequency of 1200 Hz represents a logic 1 and 2200 Hz a logic 0, at roughly ±0.5 mA amplitude. Because the modulation averages to zero over time, the DC analog value is not disturbed, and the same wires carry both the process signal and the diagnostic and configuration data.

| Design factor | Guidance |
| --- | --- |
| Loop resistance for HART | Typically 230 to 1100 Ω including receivers and wiring. Verify against device documentation |
| Low-pass filters in receivers | Excessive filtering on analog input channels can attenuate the HART signal, so use HART-compatible input modules or filter bypass paths |
| Cable capacitance | Adds a practical limit on length for digital communication that the analog signal does not have |
| Multidrop mode | Several devices share a pair, each fixed near 4 mA, so the analog PV is no longer usable. Variables are read digitally |

### Cabling, Grounding, and Isolation

- Use **shielded twisted-pair** cable. Twisting reduces inductive pickup and the shield reduces capacitive coupling.
- Ground the shield at **one end only**, normally the control-room end, to prevent ground-loop currents on the shield.
- Keep the loop **ungrounded except at a single point**, usually at the negative side of the supply or at the receiver. Two grounds at different potentials create a circulating error current.
- Use **galvanic isolation** (loop isolators or isolated analog input channels) when ground potential differences, multiple grounds, or mixed supplies are present.
- Route signal cables away from motor cables, VFD outputs, and power conductors. Cross power cables at right angles when separation is not possible.
- Provide **surge protection** at cable entries where lightning or switching transients are expected.
- In hazardous areas, use **intrinsically safe** barriers or isolators and respect the entity parameters ($U_o$, $I_o$, $P_o$, $C_o$, $L_o$ of the associated apparatus against $U_i$, $I_i$, $P_i$, $C_i$, $L_i$ of the field device plus cable).

### Calibration and Loop Checks

A standard five-point check exercises the full range.

| Test point | % of span | Current (mA) | Example PV (0 to 10 bar) |
| --- | --- | --- | --- |
| 1 | 0 | 4 | 0 bar |
| 2 | 25 | 8 | 2.5 bar |
| 3 | 50 | 12 | 5 bar |
| 4 | 75 | 16 | 7.5 bar |
| 5 | 100 | 20 | 10 bar |

Two complementary techniques are used:

- **Transmitter calibration**: apply a known process input (pressure, temperature) and read the output current with a calibrated meter in series with the loop, or with a loop calibrator.
- **Loop check (signal injection)**: with the transmitter disconnected or in a loop-test mode, inject known currents from a calibrator and confirm the receiver, scaling, and displays. Many transmitters have a **test jack across a diode** or a series test point, so that a meter can be connected without opening the loop.

Before opening any loop, confirm the effect on the process and on interlocks, because breaking a live loop drives the receiver to 0 mA and may trigger a trip or a control action.

### Troubleshooting

```mermaid
flowchart TD
    A[Suspect loop problem] --> B[Measure loop current with mA meter in series]
    B --> C{Reading}
    C -->|About 0 mA| D[Check supply voltage, fuses, polarity, open wiring, disconnected terminal]
    C -->|Below 3.6 mA| E[Transmitter fault or burnout downscale, check device diagnostics]
    C -->|3.8 to 20.5 mA| F[Compare mA with expected PV]
    C -->|21 mA or above| G[Transmitter fault upscale or saturated, check sensor and device]
    F -->|Matches| H[Check receiver scaling, range, units]
    F -->|Does not match| I[Check calibration, zero and span, sensor, impulse lines]
    D --> J[Measure voltage at transmitter terminals]
    J -->|Below minimum| K[Check loop resistance, supply sag, barrier drop]
    J -->|Adequate| L[Replace or bench-test transmitter]
```

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| 0 mA | Open wire, blown fuse, no supply, reversed polarity | Loop voltage, continuity, fuses |
| Stuck at about 3.6 mA | Downscale failure signal | Device diagnostics, sensor connection |
| Stuck at 21 to 23 mA | Upscale failure signal or saturation | Device diagnostics, sensor, process overrange |
| Output cannot reach 20 mA | Insufficient supply voltage or excessive loop resistance | Transmitter terminal voltage at maximum current |
| Reading offset or noisy | Ground loop, bad shield, resistor drift, interference | Grounding scheme, shield termination, isolation |
| Reading jumps with motor start | Induced noise or poor routing | Cable separation, shield, filtering |
| HART communication fails | Loop resistance too low or too high, filtering, no HART-capable input | Loop resistance, communicator connection point |
| Intermittent signal | Loose terminals, corroded connections, moisture in junction box | Inspect and re-torque terminations |

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Ignoring barrier or isolator voltage drop | Transmitter cannot reach full output | Include all series drops in the power budget |
| Designing for 20 mA instead of the high-alarm current | Failure signaling saturates the loop | Budget for the transmitter's maximum alarm current |
| Wiring two active devices together | No signal or equipment damage | Follow the source and sink wiring diagrams |
| Grounding the loop at two points | Ground loop error currents | Single-point ground or galvanic isolation |
| Treating 0 mA as a valid zero | A broken wire is read as a true zero reading | Detect values below 3.6 mA as faults |
| Using a low-accuracy sense resistor | Added gain error | Use 0.1 % or better, low-temperature-coefficient resistors |
| Over-filtering analog inputs | HART signal lost | Use HART-compatible inputs |
| Breaking the loop in service without checking | Process upset or trip | Use test jacks and check interlocks first |

### Comparison with Other Analog Signals

| Signal | Typical use | Notes |
| --- | --- | --- |
| 4 to 20 mA | Process instrumentation | Live zero, powers two-wire devices, best for long distances |
| 0 to 20 mA | Some drives and legacy equipment | No live zero, so a break cannot be distinguished from zero |
| 1 to 5 V | Often the voltage across a 250 Ω sense resistor | Short distances, inside panels |
| 0 to 10 V | Drives, building automation, short runs | Susceptible to noise and drops |
| 3 to 15 psi | Pneumatic control | 4 to 20 mA is converted to pressure by an I/P transducer |

### Practical Design Checklist

1. Define the measurement range (LRV and URV) and the units, and record them in the instrument index.
2. Select two-, three-, or four-wire devices and confirm the receiver's active or passive configuration.
3. Compute the loop power budget at the maximum alarm current, including all barriers, isolators, indicators, and cable resistance.
4. Choose the alarm direction (high or low) based on the safe state of the process.
5. Select cable, shield termination, and the grounding point, and plan the routing away from noise sources.
6. Confirm HART requirements, if any, for loop resistance and input module compatibility.
7. Configure scaling and fault detection in the controller, including diagnostics for under-range, over-range, and wire break.
8. Calibrate the transmitter and loop-check the signal path end to end before commissioning.
9. Document the loop in a loop diagram with the tag, range, supply, grounding, and terminal numbers.

Behavior and numeric limits such as minimum terminal voltage, alarm currents, and HART resistance ranges differ between manufacturers and device models, so confirm them in the datasheets of the devices actually installed.

### Conclusion

The 4 to 20 mA current loop remains the foundation of analog process instrumentation because it combines noise immunity, long cable reach, built-in fault detection through the live zero, and the ability to power a device and carry a digital overlay on the same pair of wires. Designing a reliable loop comes down to a few disciplines: a correct power budget at the maximum alarm current, a clean single-point grounding and shielding scheme, a consistent NE43-based fault philosophy, and verified scaling in the receiving system. Systematic calibration and loop checks keep the loop accurate over the instrument's life.

**Related Topics**

- HART protocol commands, device variables, and multidrop operation
- Intrinsically safe loop design: barriers, entity parameters, and loop isolators
- Analog input module architectures: ADC types, filtering, and isolation
- 0 to 10 V and other voltage-based analog signaling
- Discrete (digital) I/O: sinking, sourcing, and 24 V DC interfacing
- Signal conditioners, loop-powered indicators, and signal splitters
- Ground loops, shielding, and EMC practice in instrumentation cabling
- Instrument calibration procedures and uncertainty analysis
- NAMUR NE107 diagnostics and asset management integration
- Migration from analog loops to digital fieldbus and Ethernet-APL