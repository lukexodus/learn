## Voltage Signals: 0 to 10 V and Variants

### Overview

Voltage-based analog signaling represents a measured or commanded quantity as a DC voltage level. The most widespread form is the 0 to 10 V signal, used in drives, building automation, valve and damper actuators, lighting dimmers, and short-range sensor interfaces. Several variants exist, differing in span, polarity, and whether the lower range value is offset from zero.

Four terms recur throughout this reference:

- **Single-ended signal**: a voltage measured between one signal conductor and a reference (common) conductor.
- **Differential signal**: a voltage measured between two signal conductors, neither of which is the reference, so common-mode interference is largely rejected.
- **Input impedance** ($R_{in}$): the resistance a receiver presents to the source. A high value minimizes loading of the source.
- **Live zero**: a lower range value that is above 0 V (for example 1 V or 2 V), so that a reading of 0 V indicates a fault such as a broken wire or lost power.

**Key Points**

- A voltage signal carries information as a potential difference, so its accuracy depends on wiring resistance, source output impedance, and receiver input impedance.
- Voltage signals are best suited to short runs, typically within a panel, a machine, or a single room, because cable resistance and interference directly affect the received value.
- 0 to 10 V has no live zero, so a broken wire cannot be distinguished from a true 0 % reading unless additional diagnostics are used.
- Variants with an offset (1 to 5 V, 2 to 10 V) restore fault detection and are often produced by dropping a 4 to 20 mA current across a precision resistor.
- Bipolar variants (for example ±10 V) carry direction as well as magnitude, as in speed or torque commands for servo drives.
- Source and receiver must agree on span, polarity, grounding scheme, and load limits. Mismatches cause offset, gain error, or damage.

### Common Voltage Signal Ranges

| Signal range | Polarity | Live zero | Typical use |
| --- | --- | --- | --- |
| 0 to 10 V | Unipolar | No | VFD speed reference, HVAC damper and valve actuators, dimming control, pressure and humidity sensors |
| 0 to 5 V | Unipolar | No | Embedded sensors, data acquisition front ends |
| 1 to 5 V | Unipolar | Yes (1 V) | Voltage across a 250 Ω resistor from a 4 to 20 mA loop |
| 2 to 10 V | Unipolar | Yes (2 V) | Voltage across a 500 Ω resistor from a 4 to 20 mA loop, some HVAC devices |
| 0 to 1 V, 0 to 2.5 V | Unipolar | No | Low-level sensor outputs, some analyzers |
| ±10 V | Bipolar | No (zero at mid-scale) | Servo and motion control references, analog I/O for torque, speed, or position |
| ±5 V | Bipolar | No | Data acquisition, instrumentation |
| 10 to 0 V (reverse acting) | Unipolar | No | Inverted control logic, some dimming and actuator schemes |

Ranges and conventions differ between vendors and industries, so confirm the exact span, polarity, and overrange handling in the device documentation.

### Signal Scaling Mathematics

For a unipolar signal spanning $V_{min}$ to $V_{max}$ and a process variable ranging from $LRV$ to $URV$, the relationship is linear.

**Process variable to voltage**

$$V = V_{min} + (V_{max} - V_{min})\cdot\frac{PV - LRV}{URV - LRV}$$

**Voltage to process variable**

$$PV = LRV + \frac{V - V_{min}}{V_{max} - V_{min}}\,(URV - LRV)$$

**Percent of span**

$$\%\text{span} = \frac{V - V_{min}}{V_{max} - V_{min}} \times 100$$

For 0 to 10 V, 1 % of span is 0.1 V and 1 V is 10 % of span.

| % of span | 0 to 10 V | 2 to 10 V | 1 to 5 V |
| --- | --- | --- | --- |
| 0 | 0.0 V | 2.0 V | 1.0 V |
| 25 | 2.5 V | 4.0 V | 2.0 V |
| 50 | 5.0 V | 6.0 V | 3.0 V |
| 75 | 7.5 V | 8.0 V | 4.0 V |
| 100 | 10.0 V | 10.0 V | 5.0 V |

**Example**

A VFD is configured so that 0 V gives 0 Hz and 10 V gives 50 Hz. A command of 35 Hz requires:

$$V = 10 \cdot \frac{35 - 0}{50 - 0} = 7.0\ \text{V}$$

A temperature sensor outputs 2 to 10 V for −20 to 80 °C, and the controller reads 6.4 V:

$$PV = -20 + \frac{6.4 - 2}{10 - 2}\,(80 - (-20)) = -20 + 0.55 \times 100 = 35\ \text{°C}$$

**Bipolar scaling (±10 V)**

$$V = -10 + 20\cdot\frac{PV - LRV}{URV - LRV}$$

For a speed command of −1500 to +1500 rpm, 0 V corresponds to 0 rpm, +5 V to +750 rpm, and −10 V to −1500 rpm.

### Interfacing 4 to 20 mA with Voltage Signals

A precision resistor converts a current loop into a voltage using Ohm's law, $V = I \cdot R$.

| Sense resistor | Voltage at 4 mA | Voltage at 20 mA | Resulting range |
| --- | --- | --- | --- |
| 250 Ω | 1.0 V | 5.0 V | 1 to 5 V |
| 500 Ω | 2.0 V | 10.0 V | 2 to 10 V |
| 100 Ω | 0.4 V | 2.0 V | 0.4 to 2 V |

Resistor power dissipation is $P = I^2 R$. At 20 mA across 500 Ω this is $(0.02)^2 \times 500 = 0.2$ W, so use a resistor with adequate rating and low temperature coefficient. A 0.1 % tolerance resistor adds up to 0.1 % of reading to the gain error.

Converting in the other direction (voltage to current) requires an active converter or a signal conditioner, because a resistor alone cannot produce a regulated current.

### Source and Receiver Characteristics

The received voltage depends on the output impedance of the source ($R_{out}$) and the input impedance of the receiver ($R_{in}$), which form a voltage divider.

$$V_{rx} = V_{src}\cdot\frac{R_{in}}{R_{in} + R_{out} + R_{wire}}$$

The relative loading error is:

$$\varepsilon = \frac{R_{out} + R_{wire}}{R_{in} + R_{out} + R_{wire}}$$

**Example**

A source with $R_{out} = 100\ \Omega$ drives a receiver with $R_{in} = 10\ \text{k}\Omega$ over a cable with $R_{wire} = 5\ \Omega$:

$$\varepsilon = \frac{105}{10105} \approx 0.0104 \approx 1.04\ \%$$

The receiver therefore reads about 1 % low. A receiver with $R_{in} = 1\ \text{M}\Omega$ reduces the loading error to about 0.01 %.

| Parameter | Typical consideration |
| --- | --- |
| Source output impedance | Should be much lower than the receiver input impedance |
| Receiver input impedance | Commonly 10 kΩ to over 1 MΩ for voltage inputs, and many industrial 0 to 10 V inputs use roughly 10 to 100 kΩ. Verify against the module datasheet |
| Maximum output current | Many 0 to 10 V outputs are rated for only a few mA (often 1 to 10 mA). A low-resistance load can pull the output down |
| Minimum load resistance | Datasheets specify it, for example 2 kΩ at 10 V corresponds to 5 mA |

The output current delivered into a load $R_L$ at voltage $V$ is $I = V / R_L$. A 10 V output driving a 1 kΩ load must supply 10 mA, which may exceed the rated limit.

### Single-Ended vs. Differential Inputs

| Property | Single-ended | Differential |
| --- | --- | --- |
| Wires used | One signal plus a shared common | Two signal conductors, plus optional shield |
| Noise rejection | Low, because common-conductor drops and pickup add directly to the signal | High, because the receiver subtracts the common-mode voltage |
| Channel count per terminal pair | Higher, since channels share a common | Lower |
| Typical use | Short runs inside a panel | Longer runs, noisy environments, low-level sensors |

The common-mode rejection ratio (CMRR) of a differential input is:

$$CMRR = 20\log_{10}\!\left(\frac{A_{d}}{A_{cm}}\right)\ \text{dB}$$

where $A_d$ is the differential gain and $A_{cm}$ is the common-mode gain. A 80 dB CMRR means that a common-mode disturbance is attenuated by a factor of 10000 relative to the wanted differential signal.

Common-mode voltage must also remain within the module's specified input range, or the measurement saturates or the input is damaged, regardless of CMRR.

(svg_diagram) Voltage Signal Loading and Wiring Model

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" font-family="sans-serif" font-size="12">
<title>Voltage Signal Loading and Wiring Model (svg_diagram)</title>
<text x="20" y="26" font-size="15" font-weight="bold" fill="currentColor">Voltage Signal Loading and Wiring Model (svg_diagram)</text>
<circle cx="90" cy="150" r="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="90" y="154" text-anchor="middle" fill="currentColor">V_src</text>
<text x="90" y="205" text-anchor="middle" fill="currentColor">0–10 V source</text>
<polyline points="90,120 90,80 190,80" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="190" y="65" width="70" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="225" y="84" text-anchor="middle" fill="currentColor">R_out</text>
<polyline points="260,80 330,80" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="330" y="65" width="90" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="375" y="84" text-anchor="middle" fill="currentColor">R_wire</text>
<polyline points="420,80 620,80 620,115" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="590" y="115" width="60" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<text x="620" y="146" text-anchor="middle" fill="currentColor">R_in</text>
<text x="620" y="164" text-anchor="middle" fill="currentColor">receiver</text>
<polyline points="620,185 620,250 90,250 90,180" fill="none" stroke="currentColor" stroke-width="2" />
<text x="355" y="270" text-anchor="middle" fill="currentColor">Common (reference) conductor</text>
<text x="520" y="64" text-anchor="middle" fill="currentColor">V_rx = V_src × R_in / (R_in + R_out + R_wire)</text>
<text x="355" y="150" text-anchor="middle" fill="currentColor">Loading error grows as R_in falls</text>
<text x="355" y="168" text-anchor="middle" fill="currentColor">or as wire and output resistance rise</text>
</svg>

### Noise, Interference, and Wiring Practice

Voltage signals are vulnerable to several error mechanisms:

| Mechanism | Cause | Mitigation |
| --- | --- | --- |
| Resistive drop | Current flowing through a shared or long common conductor | Use a dedicated return, keep runs short, use high-impedance inputs |
| Capacitive coupling | Nearby AC conductors couple charge into a high-impedance signal line | Shielded cable, physical separation |
| Inductive coupling | Magnetic fields from motor cables and VFD outputs induce voltage in loops | Twisted pairs, small loop area, separation from power cables |
| Ground loops | Two ground connections at different potentials cause circulating current | Single-point grounding, differential inputs, or isolation |
| Ground potential difference | Source and receiver referenced to different grounds | Isolated signal conditioners or isolated I/O channels |
| Thermal EMF and contact resistance | Dissimilar metals and poor terminations | Quality terminations, periodic inspection |

Practical rules:

1. Use **shielded twisted-pair** cable for any run that leaves the enclosure.
2. Ground the shield at **one end only**, usually at the receiver, to avoid ground-loop currents on the shield. Some EMC practices terminate both ends with a capacitor on one side. Follow the system manufacturer's guidance.
3. Keep signal wiring **separated** from motor leads, VFD outputs, and mains conductors. Cross power cables at right angles when unavoidable.
4. Do not share the **common conductor** of an analog signal with power return currents.
5. Prefer **differential inputs** or **galvanic isolation** when source and receiver are not within the same grounding system.
6. Keep cable runs short. As a general engineering rule, voltage signals are used for runs of up to a few tens of meters, and beyond that a current loop is the usual choice. [Inference] The practical limit depends on noise environment, input impedance, and required accuracy.

**Cable resistance effect**

For a conductor with resistance $R_{wire}$ in series with a receiver of resistance $R_{in}$, the error from wire resistance alone is approximately $R_{wire}/R_{in}$. With 20 Ω of total wire resistance and $R_{in} = 10\ \text{k}\Omega$, the error is about 0.2 %.

### Fault Detection with Voltage Signals

A 0 to 10 V signal has no inherent way to flag a break, because an open input or lost source can look like 0 V.

| Approach | Description |
| --- | --- |
| Live-zero variant (2 to 10 V, 1 to 5 V) | Treat readings below the live zero (for example below 1.8 V on a 2 to 10 V signal) as a fault |
| Input module diagnostics | Wire-break and underrange detection available on many analog input modules for certain ranges. Support for voltage ranges is vendor-specific |
| Pull-up or bias resistor | Forces a defined out-of-range voltage when the source is disconnected, which can then be detected |
| Redundant channel or feedback signal | A second signal (for example an actuator position feedback) confirms that the command was followed |
| Plausibility checks in software | Compare the value against rate-of-change limits or a correlated variable |

Selecting a live-zero range, where the device supports it, is the simplest option when fault detection matters.

### Resolution and Accuracy

An $n$-bit analog-to-digital converter with full-scale voltage $V_{FS}$ has a least significant bit (LSB) of:

$$LSB = \frac{V_{FS}}{2^{n}}$$

| Resolution | LSB for a 10 V range | Resolution (% of span) |
| --- | --- | --- |
| 10-bit | ≈ 9.77 mV | ≈ 0.098 % |
| 12-bit | ≈ 2.44 mV | ≈ 0.024 % |
| 16-bit | ≈ 0.153 mV | ≈ 0.0015 % |

For a live-zero range such as 2 to 10 V, the usable span is 8 V, so the effective counts across the span are reduced to $2^{n}\cdot 8/10$.

Independent error contributions combine by root-sum-square:

$$E_{total} = \sqrt{E_{src}^{2} + E_{load}^{2} + E_{ADC}^{2} + E_{noise}^{2}}$$

**Example**

A sensor accurate to 0.2 % of span, a loading error of 0.05 %, an ADC error of 0.1 %, and noise of 0.1 %:

$$E_{total} = \sqrt{0.2^2 + 0.05^2 + 0.1^2 + 0.1^2} = \sqrt{0.0625} = 0.25\ \%\ \text{of span}$$

Module data sheets state accuracy separately for gain, offset, temperature drift, and linearity, and the values also depend on the selected filter time. Verify them for the installed hardware.

### Receiver Handling in Code

The following Python sketch converts voltage readings to engineering units for a configurable span, applies a live-zero fault check, and handles bipolar ranges.

```python
from dataclasses import dataclass


@dataclass
class VoltageChannel:
    v_min: float
    v_max: float
    lrv: float
    urv: float
    fault_below: float | None = None   # e.g. 1.8 for a 2-10 V live-zero range
    fault_above: float | None = None   # e.g. 10.5 V overrange limit


def to_engineering(ch: VoltageChannel, volts: float):
    if ch.fault_below is not None and volts < ch.fault_below:
        return None, "FAULT_LOW"
    if ch.fault_above is not None and volts > ch.fault_above:
        return None, "FAULT_HIGH"
    fraction = (volts - ch.v_min) / (ch.v_max - ch.v_min)
    value = ch.lrv + fraction * (ch.urv - ch.lrv)
    status = "OK" if 0.0 <= fraction <= 1.0 else "OUT_OF_RANGE"
    return value, status


def to_volts(ch: VoltageChannel, value: float) -> float:
    fraction = (value - ch.lrv) / (ch.urv - ch.lrv)
    fraction = min(max(fraction, 0.0), 1.0)
    return ch.v_min + fraction * (ch.v_max - ch.v_min)


if __name__ == "__main__":
    drive = VoltageChannel(0.0, 10.0, 0.0, 50.0)
    temp = VoltageChannel(2.0, 10.0, -20.0, 80.0, fault_below=1.8, fault_above=10.5)
    servo = VoltageChannel(-10.0, 10.0, -1500.0, 1500.0)

    print("Drive command 35 Hz ->", f"{to_volts(drive, 35.0):.2f} V")
    for v in (0.0, 1.5, 2.0, 6.4, 10.0, 10.8):
        val, st = to_engineering(temp, v)
        txt = f"{val:.1f} C" if val is not None else "n/a"
        print(f"Temp  {v:5.2f} V -> {txt:>8} | {st}")
    for v in (-10.0, -5.0, 0.0, 5.0, 10.0):
        val, st = to_engineering(servo, v)
        print(f"Servo {v:6.2f} V -> {val:8.1f} rpm | {st}")
```

**Output**



```
Drive command 35 Hz -> 7.00 V
Temp   0.00 V ->      n/a | FAULT_LOW
Temp   1.50 V ->      n/a | FAULT_LOW
Temp   2.00 V ->  -20.0 C | OK
Temp   6.40 V ->   35.0 C | OK
Temp  10.00 V ->   80.0 C | OK
Temp  10.80 V ->      n/a | FAULT_HIGH
Servo -10.00 V -> -1500.0 rpm | OK
Servo  -5.00 V ->  -750.0 rpm | OK
Servo   0.00 V ->     0.0 rpm | OK
Servo   5.00 V ->   750.0 rpm | OK
Servo  10.00 V ->  1500.0 rpm | OK
```

The `int | None` annotation syntax requires Python 3.10 or later. In control code, a fault status should drive a defined safe state and raise an alarm, with debounce suited to the process.

### Typical Applications

| Application | Signal | Notes |
| --- | --- | --- |
| VFD speed reference | 0 to 10 V (sometimes 2 to 10 V) | Parameters set minimum and maximum frequency for 0 % and 100 % reference. Many drives also accept 4 to 20 mA on a different terminal or via a jumper |
| HVAC damper and valve actuators | 0 to 10 V or 2 to 10 V | The input accepts a position command, and a separate 0 to 10 V output often provides feedback |
| Lighting dimming | 0 to 10 V (often 1 to 10 V) | Common for LED drivers. Output polarity and the minimum dim level depend on the driver |
| Sensors (pressure, humidity, CO₂) | 0 to 10 V, 0 to 5 V | Three-wire devices with separate supply and signal |
| Servo and motion control | ±10 V | Torque, velocity, or position commands, with sign indicating direction |
| Data acquisition | ±10 V, ±5 V, 0 to 5 V | Differential inputs common |
| Potentiometer feedback | 0 to 10 V ratiometric | Excitation voltage from the controller, wiper voltage read back |

Intrinsically safe, long-distance, or noisy installations generally prefer 4 to 20 mA instead.

### Voltage Signals vs. Current Loop Signals

| Aspect | Voltage (0 to 10 V and variants) | Current (4 to 20 mA) |
| --- | --- | --- |
| Cable resistance effect | Causes loading error | No effect within compliance voltage |
| Noise susceptibility | Higher | Lower |
| Practical distance | Short | Long |
| Fault detection | Needs a live-zero variant or extra diagnostics | Built in by live zero |
| Powering a field device | Needs separate power wires | Two-wire devices can be powered from the loop |
| Multiple receivers | In parallel, which reduces effective load resistance | In series, which raises loop resistance |
| Component cost and simplicity | Low | Moderate |
| Typical use | Panel, machine, building control | Process plants, long field runs |

### Commissioning and Verification

1. Confirm the **range and polarity** configured at both ends (for example 0 to 10 V versus 2 to 10 V, and whether the signal is reverse acting).
2. Measure the **voltage at the receiver terminals** with the source at known commanded values, for example 0 %, 50 %, and 100 %, using a calibrated multimeter or a signal calibrator.
3. Verify the **load**: confirm that the source's output current rating is not exceeded by the receiver's input resistance and any parallel loads.
4. Check **grounding and shield** terminations and confirm there is no second ground connection.
5. Inject a **simulated signal** from a calibrator to confirm scaling, units, and alarm limits in the controller.
6. Test the **fault behavior**: disconnect the signal and confirm that the system detects the fault and moves to its defined safe state.

A five-point check at 0, 25, 50, 75, and 100 % of span exercises the full range.

### Troubleshooting

```mermaid
flowchart TD
    A[Suspect voltage signal problem] --> B[Measure voltage at receiver terminals]
    B --> C{Reading}
    C -->|0 V| D[Check source supply, output enable, wiring continuity, polarity]
    C -->|Lower than expected| E[Check loading: R_in, parallel loads, output current limit]
    C -->|Higher than expected or saturated| F[Check range setting, reverse acting, source calibration]
    C -->|Matches source| G[Check receiver scaling, units, range configuration]
    C -->|Unstable or noisy| H[Check shield, grounding, cable routing, filtering]
    E --> I[Measure source voltage with load disconnected]
    I -->|Rises to correct value| J[Reduce load or buffer the signal]
    I -->|Still wrong| K[Recalibrate or replace source]
    H --> L[Check for ground loop, use differential input or isolator]
```

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Reading 0 V | Open wire, source off, wrong terminal, no supply | Continuity, supply, enable signal |
| Reading lower than commanded | Overloaded source, low-impedance receiver, voltage drop on common | Disconnect the load and compare, check wiring and parallel inputs |
| Offset when machine runs | Induced noise, ground potential shift | Cable separation, shield, isolator |
| Value saturates at full scale | Range mismatch, reverse-acting configuration, overrange | Verify spans and polarity at both ends |
| Drift over time or temperature | Reference or resistor drift, source temperature coefficient | Calibration check, thermal environment |
| Reading changes with other loads | Shared common conductor, shared supply | Separate returns, isolate channels |
| Signal noisy only with VFD running | EMI from motor cable | Shielded cable, ferrites, routing, filter at the input |

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Treating 0 V as a safe valid reading | A broken wire is read as 0 % | Use a live-zero range or independent diagnostics |
| Using a low-impedance receiver on a weak source | Signal sags below the true value | Choose high input impedance or add a buffer |
| Sharing the common conductor with power return currents | Offset from voltage drop on the common | Use a dedicated signal return |
| Grounding the shield at both ends without a plan | Ground-loop current and noise | Single-end shield grounding, or follow the EMC guidance of the system |
| Mixing ranges (0 to 10 V source with 2 to 10 V input) | Scaling errors and false alarms | Verify configured spans at both ends |
| Running long unshielded cables near VFD outputs | Interference and unstable readings | Use shielded twisted pair and keep distance from power |
| Connecting a current-output device to a voltage input without a sense resistor | No valid reading, or damage | Use the proper input type or a precision resistor |
| Exceeding the source's rated output current | Voltage collapses, output stage may overheat | Respect the minimum load resistance |

### Design Checklist

1. Define the **span, polarity, and live-zero requirement** for each signal.
2. Verify the **source output rating** and the **receiver input impedance** for loading error.
3. Choose **single-ended or differential** inputs according to the noise environment and grounding scheme.
4. Plan **cable type, shield termination, routing, and maximum length**.
5. Provide **isolation** where grounding or common-mode voltages are uncertain.
6. Define **fault detection** and the safe state on loss of signal.
7. Document the signal in the **loop or wiring diagram** with tag, range, scaling, terminal numbers, and grounding.
8. Perform the **commissioning checks** and store the results with the instrument record.

Behavior, rated loads, input impedances, and diagnostic features differ between manufacturers and models, so confirm them in the datasheets and manuals of the installed equipment.

### Conclusion

Voltage signaling in the 0 to 10 V family is simple, inexpensive, and widely supported, which explains its dominance in drives, building automation, and machine-level analog I/O. Its weaknesses follow directly from its physics: the signal is sensitive to loading, wiring resistance, and interference, and the plain 0 to 10 V form cannot flag a broken wire. Good practice is to keep runs short, use shielded twisted-pair cable with sound grounding, match source and receiver impedances, choose differential or isolated inputs when the environment demands it, and select a live-zero variant or independent diagnostics wherever loss of signal must be detected.

**Related Topics**

- Current loop signaling: 4 to 20 mA
- HART protocol overlay on analog loops
- Analog input module architectures: ADCs, filtering, and isolation
- Signal conditioners, isolators, and converters (V to mA, mA to V)
- Ground loops, shielding, and EMC practice in instrumentation cabling
- Discrete (digital) I/O: sinking, sourcing, and 24 V DC interfacing
- Variable frequency drive analog interfaces and parameterization
- Thermocouple, RTD, and low-level sensor signal conditioning
- Instrument calibration procedures and uncertainty analysis