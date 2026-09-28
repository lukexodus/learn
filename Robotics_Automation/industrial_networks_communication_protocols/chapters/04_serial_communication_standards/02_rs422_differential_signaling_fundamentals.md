## RS-422 Differential Signaling Fundamentals

### Overview

RS-422 (formally TIA/EIA-422) is a differential serial communication standard defining the electrical characteristics for balanced, point-to-point or point-to-multipoint transmission over twisted-pair conductors. It was developed as a higher-performance alternative to the single-ended RS-232 standard (covered as a distinct point-to-point communication method), addressing RS-232's core weaknesses: limited noise immunity, short maximum distance, and low maximum data rate. RS-422 introduced the balanced differential signaling principle that RS-485 later extended to support true multi-drop bus topologies, making RS-422 foundational to understanding the electrical layer beneath many industrial serial fieldbus implementations.

### Differential Signaling Principle

**Key Points**

RS-422 transmits each logical signal as the voltage difference between two dedicated conductors, conventionally labeled A and B (or "+" and "−"), rather than referencing a single conductor to a shared ground:

$$V_{diff} = V_A - V_B$$

A logic state is determined by the polarity and magnitude of $V_{diff}$ rather than an absolute voltage level referenced to ground. Because external electromagnetic interference tends to couple nearly identically onto both conductors of a tightly twisted pair (as common-mode noise), the differential subtraction at the receiver cancels the bulk of that noise:

$$V_A' = V_A + V_{noise}, \quad V_B' = V_B + V_{noise}$$



$$V_{diff}' = V_A' - V_B' = (V_A - V_B) + (V_{noise} - V_{noise}) = V_A - V_B$$

This cancellation is the central mechanism explaining RS-422's substantially improved noise immunity and extended reach compared to RS-232's single-ended approach.

### Electrical Specifications

**Key Points**

- **Driver output voltage**: Minimum differential output of 2 V across a 100 Ω load, with typical unloaded driver output around 4–5 V differential.
- **Receiver sensitivity**: Must reliably detect a differential input as small as ±200 mV, providing substantial noise margin relative to the driver's multi-volt output swing.
- **Common-mode voltage range**: Receivers must tolerate a common-mode voltage (the average of $V_A$ and $V_B$ relative to local ground) within a specified range, typically −7 V to +7 V or wider depending on the specific transceiver implementation, accommodating ground potential differences between the two ends of a long cable run.
- **Maximum cable length**: Commonly cited as up to 1200 m (4000 ft) at lower data rates, though — as with RS-232 — the standard actually specifies a length/data-rate tradeoff rather than an absolute fixed distance.
- **Maximum data rate**: Up to approximately 10 Mbit/s at short distances, with the achievable rate dropping as cable length increases, following the standard's published length-vs-rate curve.

### Length vs. Data Rate Tradeoff

**Key Points**

RS-422 (and RS-485) performance is governed by an inverse relationship between maximum reliable data rate and cable length, driven by cumulative signal attenuation, cable capacitance, and accumulated propagation delay/skew at higher lengths:

| Approximate Cable Length | Approximate Maximum Data Rate |
| --- | --- |
| 12 m (40 ft) | ~10 Mbit/s |
| 120 m (400 ft) | ~1 Mbit/s |
| 1200 m (4000 ft) | ~100 kbit/s |

[Inference: these figures represent commonly cited reference points from the standard's length/rate curve; actual achievable performance depends on cable quality, termination, and transceiver characteristics, and should be verified against the specific transceiver datasheet for a given design.]

### Point-to-Point vs. Point-to-Multipoint Topology

**Key Points**

RS-422 is most commonly deployed as a **point-to-point** link (one driver, one receiver) but the standard also explicitly supports **point-to-multipoint** configurations: a single driver transmitting to as many as 10 receivers on the same balanced pair, with all receivers passively listening to the same driven signal.

This is a critical distinction from RS-485: RS-422 does not support multiple *drivers* sharing the same pair (no bus arbitration or tri-state driver capability is required by the base standard), so it cannot form a true multi-drop bus where multiple devices take turns transmitting. RS-485 extends the RS-422 electrical specification specifically by requiring tri-statable (high-impedance) driver outputs, enabling many transmitters to share one bus safely.

### Illustration: RS-422 Point-to-Multipoint Topology (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 280">
\<style\>
.box { fill: #eef2f7; stroke: #333; stroke-width: 1.5; }
.drvbox { fill: #e3edfb; stroke: #1a5fb4; stroke-width: 2; }
.wire { stroke: #333; stroke-width: 2; fill: none; }
.lbl { font-family: monospace; font-size: 12px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
\</style\>
<text x="20" y="25" class="title">RS-422 Point-to-Multipoint (svg_diagram)</text>
<rect x="30" y="120" width="140" height="50" class="drvbox" />
<text x="45" y="150" class="lbl">Single Driver</text>
<line x1="170" y1="135" x2="620" y2="135" class="wire" />
<line x1="170" y1="155" x2="620" y2="155" class="wire" />
<text x="180" y="115" class="lbl">A (+)</text>
<text x="180" y="185" class="lbl">B (-)</text>
<rect x="250" y="40" width="110" height="45" class="box" />
<text x="262" y="65" class="lbl">Receiver 1</text>
<line x1="300" y1="85" x2="300" y2="135" class="wire" stroke-dasharray="3,2" />
<rect x="400" y="40" width="110" height="45" class="box" />
<text x="412" y="65" class="lbl">Receiver 2</text>
<line x1="450" y1="85" x2="450" y2="135" class="wire" stroke-dasharray="3,2" />
<rect x="550" y="200" width="110" height="45" class="box" />
<text x="558" y="225" class="lbl">Receiver N (max 10)</text>
<line x1="600" y1="200" x2="600" y2="155" class="wire" stroke-dasharray="3,2" />

<text x="30" y="240" class="lbl">No bus arbitration - only one active driver, all receivers listen passively</text>

</svg>

### Termination Requirements

**Key Points**

To prevent signal reflections on the transmission line, a termination resistor matching the cable's characteristic impedance (commonly 100–120 Ω for typical twisted-pair cable) is placed at the receiving end farthest from the driver. Because RS-422 has a single, fixed driver location, termination placement is straightforward compared to RS-485 multi-drop buses, where termination must be placed at both physical ends of the bus regardless of which device happens to be transmitting at a given moment.

**Example**

For a point-to-multipoint RS-422 link with receivers distributed along a cable run, only the receiver electrically at the far end of the cable (the greatest distance from the driver) requires the termination resistor; intermediate receivers along the run are typically installed as high-impedance stubs and do not terminate the line.

### Connector and Wiring Conventions

**Key Points**

Unlike RS-232's standardized DB-9 pinout, RS-422 has no single universal connector standard; implementations vary by manufacturer and application. Common conventions include:

- **4-wire full-duplex**: Separate differential pairs for transmit (TX A/B) and receive (RX A/B), allowing simultaneous bidirectional communication — a capability RS-485 half-duplex configurations lack.
- **Signal ground**: Often included as a reference conductor even though data is carried differentially, primarily to keep the common-mode voltage between transceivers within the receiver's tolerated range over long cable runs.
- **Shield**: A cable shield, grounded per the installation's grounding strategy, is commonly used to further reject capacitively-coupled EMI (as covered under noise immunity design techniques).

### Full-Duplex Capability

**Key Points**

Because RS-422's driver/receiver model does not require tri-state bus-sharing, a 4-wire RS-422 link can implement genuine **full-duplex** operation: one twisted pair dedicated to transmission and a separate pair dedicated to reception, allowing both ends to send and receive simultaneously without collision or turnaround delay. This contrasts with the more common **half-duplex** RS-485 multi-drop configuration, where all devices share a single pair and must take turns transmitting.

### Common Industrial Applications

**Example**

- **Point-to-point instrumentation links**: Connecting a single remote sensor or controller to a host system over distances exceeding RS-232's practical range, where multi-drop bus capability is not required.
- **CNC and motion control encoder feedback**: RS-422 differential signaling is widely used for encoder feedback lines (e.g., quadrature encoder outputs converted to differential pairs) due to its noise immunity in electrically noisy motor-drive environments.
- **Legacy SCADA radio telemetry backhaul**: Point-to-point differential links between a radio unit and RTU, particularly where cable runs exceed RS-232's reliable distance.
- **Video/broadcast synchronization signals**: Certain broadcast industry timing/sync signals adopted RS-422 electrical characteristics for reliable point-to-point clock distribution. [Inference: application-domain usage patterns like this reflect general industry practice rather than a strict protocol requirement within RS-422 itself.]

### Mermaid Diagram: RS-422 vs RS-485 Decision Path

```mermaid
flowchart TD
    A[Need Differential Signaling?] -->|No| B[Consider RS-232]
    A -->|Yes| C{Multiple Transmitting Devices on Same Bus?}
    C -->|No, single driver only| D[RS-422 Point-to-Point or Point-to-Multipoint]
    C -->|Yes, multi-drop bus required| E[RS-485 with Tri-State Drivers]
    D --> F{Need Simultaneous Bidirectional Comm?}
    F -->|Yes| G[4-Wire Full-Duplex RS-422]
    F -->|No| H[2-Wire Simplex RS-422]
```

**Related Topics**

- RS-485 Multi-Drop Bus Architecture and Termination
- RS-232 Point-to-Point Communication
- Differential Encoder Feedback Wiring in Motion Control
- Transmission Line Impedance Matching and Reflection
- Shielded Twisted-Pair Cable Selection for Industrial Serial Links
- Modbus RTU over Serial Physical Layers