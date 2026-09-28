## 4-20 mA Current Loop Communication

### Overview

The 4-20 mA current loop is an analog signaling standard widely used in industrial process instrumentation to transmit a continuous measured variable (temperature, pressure, flow, level) or a control command over a single twisted-pair wire circuit. Rather than encoding information as a voltage level, the loop encodes information as the **magnitude of current** flowing through a series circuit, making it inherently robust against a specific class of wiring faults and voltage-drop errors that would corrupt a voltage-based analog signal. Although not a digital serial protocol in the same sense as RS-485 or Modbus, the 4-20 mA loop remains foundational to industrial physical-layer design because it is the substrate onto which the HART digital protocol is superimposed, and because it directly informs Intrinsic Safety entity-parameter calculations for hazardous-area field instrumentation.

### Why Current Rather Than Voltage

**Key Points**

In a series current loop, the same current flows through every component in the circuit — the transmitter, the wiring, and the receiver's input resistor — regardless of wiring resistance, provided the loop's total resistance stays within the power supply's compliance voltage. This is the standard's central advantage over voltage signaling:

$$I_{loop} = \frac{V_{supply}}{R_{total}} = \frac{V_{supply}}{R_{transmitter} + R_{wire} + R_{receiver}}$$

Because $I_{loop}$ is common to every point in the series circuit by Kirchhoff's Current Law, voltage drops across wiring resistance (caused by long cable runs or connector degradation) do not attenuate the *information-carrying* quantity, unlike a voltage-signaling scheme where such drops directly corrupt the received signal level. This makes current loops highly tolerant of cable length and moderate wiring resistance changes, a significant noise-immunity advantage.

### Signal Range and Live-Zero Convention

**Key Points**

- **0% of measured range**: Represented by **4 mA**, not 0 mA — this offset "live zero" is a deliberate design choice.
- **100% of measured range**: Represented by **20 mA**.
- **Below 4 mA (typically 3.6–3.8 mA or lower)**: Commonly used by instrument manufacturers as an out-of-range or fault indication (NAMUR NE43 recommended practice defines standardized fault-current bands, such as below 3.6 mA or above 20.5–21 mA, to distinguish a genuine process reading from a wiring fault or sensor failure).
- **Live-zero rationale**: Using 4 mA rather than 0 mA as the zero-scale reference allows the receiving system to distinguish a legitimate "zero measurement" reading from a broken wire, disconnected sensor, or powered-down transmitter — all of which would otherwise present as 0 mA, indistinguishable from a valid low reading on a 0-20 mA scheme.

### Scaling Calculation

**Example**

For a pressure transmitter calibrated to a range of 0-100 psi, a measured process value of 45 psi is scaled as:

$$I = 4\text{mA} + \left(\frac{PV - PV_{min}}{PV_{max} - PV_{min}}\right) \times 16\text{mA}$$



$$I = 4\text{mA} + \left(\frac{45 - 0}{100 - 0}\right) \times 16\text{mA} = 4\text{mA} + 7.2\text{mA} = 11.2\text{mA}$$

Conversely, a receiving system converts a measured loop current back to engineering units using the inverse relationship, which is the standard calculation performed by a PLC analog input module's scaling configuration.

### Loop Powering Configurations

**Key Points**

- **2-wire (loop-powered) transmitter**: The transmitter itself draws its operating power from the same two conductors that carry the signal current; the external loop power supply must provide enough voltage headroom (compliance voltage) to power both the transmitter's internal electronics and the voltage drop across wiring and receiver resistance, at the maximum 20 mA condition.
- **3-wire transmitter**: Separate power supply conductors (often a DC supply pair) power the transmitter, while a third conductor carries the 4-20 mA signal current referenced to a common return; used when the transmitter's power requirements exceed what a 2-wire loop-powered device can support at low current.
- **4-wire transmitter**: Fully separate power supply circuit (which may be AC or DC) and independent signal output circuit; commonly used for higher-power transmitters (e.g., certain flow meters or analyzers with significant internal computation or actuation requirements).

### Compliance Voltage and Loop Resistance Budget

**Key Points**

**Example**

For a 24 V DC loop power supply driving a 2-wire transmitter requiring 10 V minimum headroom for its internal electronics, with a receiving PLC analog input resistance of 250 Ω, and 200 m of 22 AWG twisted-pair cable (approximately 16.2 Ω per 100 m per conductor, so 32.4 Ω per 100 m round-trip, giving roughly 64.8 Ω total for 200 m):

At maximum loop current (20 mA):

$$V_{drop,wire} = 0.020\text{A} \times 64.8\Omega \approx 1.30\text{V}$$



$$V_{drop,receiver} = 0.020\text{A} \times 250\Omega = 5.0\text{V}$$



$$V_{available for transmitter} = 24\text{V} - 1.30\text{V} - 5.0\text{V} = 17.7\text{V}$$

Since 17.7 V exceeds the transmitter's stated 10 V minimum headroom requirement, the loop design is valid at this cable length. This calculation is the standard method for verifying maximum permissible cable length or receiver resistance in a given loop design. [Inference: actual cable resistance-per-length figures vary by conductor gauge and manufacturer; values used here are illustrative and should be confirmed against the specific cable's datasheet.]

### Illustration: 2-Wire Loop-Powered Current Loop (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
\<style\>
.box { fill: #eef2f7; stroke: #333; stroke-width: 1.5; }
.psu { fill: #fdf3d0; stroke: #a87b00; stroke-width: 1.5; }
.wire { stroke: #333; stroke-width: 2; fill: none; }
.lbl { font-family: monospace; font-size: 12px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
\</style\>
<text x="20" y="25" class="title">2-Wire Loop-Powered Current Loop (svg_diagram)</text>
<rect x="30" y="100" width="130" height="60" class="psu" />
<text x="45" y="135" class="lbl">24V DC Supply</text>
<rect x="280" y="40" width="140" height="60" class="box" />
<text x="295" y="75" class="lbl">Transmitter</text>
<rect x="530" y="100" width="140" height="60" class="box" />
<text x="545" y="135" class="lbl">PLC AI (250Ω)</text>
<path d="M160,110 L280,70" class="wire" />
<path d="M420,70 L560,110" class="wire" />
<path d="M670,150 L160,150" class="wire" />

<text x="180" y="90" class="lbl">Same I flows</text>

<text x="440" y="90" class="lbl">through entire loop</text>

<text x="300" y="185" class="lbl">Series circuit: I = V / (R_wire + R_transmitter + R_receiver)</text>

</svg>

### Receiver-Side Measurement

**Key Points**

Because current cannot be directly digitized by a standard analog-to-digital converter, a receiving PLC or DCS analog input module converts loop current to a voltage using a precision **shunt (sense) resistor**, commonly 250 Ω, producing a standardized 1-5 V DC range corresponding to the 4-20 mA range:

$$V_{sense} = I_{loop} \times R_{sense}$$



$$V_{sense,min} = 0.004\text{A} \times 250\Omega = 1.0\text{V}, \quad V_{sense,max} = 0.020\text{A} \times 250\Omega = 5.0\text{V}$$

This 1-5 V range is a long-standing de facto standard for analog input module design, chosen because it maps conveniently onto common ADC reference voltage ranges while avoiding the ambiguity of a 0 V lower bound.

### HART Protocol as a Digital Overlay

**Key Points**

The **HART (Highway Addressable Remote Transducer)** protocol superimposes a low-amplitude Frequency Shift Keying (FSK) digital signal onto the 4-20 mA loop, using two discrete frequencies (1200 Hz representing logic 1, 2200 Hz representing logic 0, per the Bell 202 modem standard) to carry digital configuration, diagnostic, and secondary process-variable data without disturbing the primary analog measurement. Because the average value of the FSK sine wave over a full cycle is zero, it superimposes on the analog current without shifting its DC value, allowing simultaneous analog and digital communication on the same two wires. HART is covered in depth as its own protocol topic; this section notes only its dependency on the 4-20 mA physical layer described here.

### Common Field Issues and Troubleshooting

**Example**

- **Insufficient compliance voltage**: A loop that was originally designed with a shorter cable run, later extended without re-verifying the voltage budget, may fail to reach 20 mA at high process values, appearing as a "pinned" or non-responsive reading at the top of the range.
- **Ground loops from improperly grounded shields**: As covered under EMI noise immunity design, a current loop's shield grounded at both ends can introduce circulating ground currents that superimpose noise onto the sense resistor's measured voltage.
- **Reversed polarity wiring**: Most modern transmitters are polarity-protected, but older or lower-cost devices may fail to operate (rather than reading incorrectly) if the loop polarity is reversed at installation.
- **Multiple receivers inadvertently placed in parallel rather than series**: Since the loop is fundamentally a series circuit, incorrectly wiring a second receiver in parallel (rather than daisy-chaining it in series) diverts current away from the intended series path and produces an incorrect reading at both devices.
- **NAMUR NE43 fault-band misconfiguration**: A receiving system not configured to recognize the standardized below-3.6 mA / above-21 mA fault bands may treat a wiring fault as a legitimate extreme process reading rather than flagging an alarm condition.

### Mermaid Diagram: 4-20 mA Signal Scaling and Fault Detection

```mermaid
flowchart TD
    A[Measured Loop Current] --> B{Current below ~3.6 mA?}
    B -->|Yes| C[NAMUR NE43: Under-range Fault]
    B -->|No| D{Current above ~21 mA?}
    D -->|Yes| E[NAMUR NE43: Over-range Fault]
    D -->|No| F{Current between 4 and 20 mA?}
    F -->|Yes| G[Valid Process Reading - Scale to Engineering Units]
    F -->|No, in dead-band| H[Ambiguous - Manufacturer-Specific Handling]
```

**Related Topics**

- HART Protocol Digital Communication over Analog Loops
- Intrinsic Safety and Hazardous Area Considerations
- Electromagnetic Interference and Noise Immunity
- Analog Input Module Signal Conditioning and Scaling
- NAMUR NE43 Fault Signal Standardization
- Two-Wire, Three-Wire, and Four-Wire Transmitter Wiring Practices