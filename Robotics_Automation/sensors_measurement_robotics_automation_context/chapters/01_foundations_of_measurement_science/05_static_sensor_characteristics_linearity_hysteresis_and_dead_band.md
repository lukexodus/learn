## Static Sensor Characteristics: Linearity, Hysteresis, and Dead Band


### Overview

Static characteristics describe a sensor's input-output behavior under steady-state, time-invariant conditions — after any transient response has settled. They are distinct from dynamic characteristics (which govern how a sensor responds to time-varying inputs) and are typically extracted from a **calibration curve**: a plot of sensor output against a series of known, applied reference inputs. Linearity, hysteresis, and dead band are three of the most consequential static characteristics for sensor selection and system-level accuracy budgeting in robotics and automation.

### Linearity

**Linearity** describes how closely a sensor's actual calibration curve follows an ideal straight-line relationship between input and output. Nonlinearity is the maximum deviation of the actual calibration curve from the specified reference straight line, typically expressed as a percentage of full-scale output (%FS).

$$\text{Nonlinearity} = \frac{\max|y_{actual}(x) - y_{ideal}(x)|}{y_{FS}} \times 100\%$$

**Reference Line Conventions**

The choice of reference straight line materially changes the reported nonlinearity figure:

| Method | Description |
| --- | --- |
| Terminal-based linearity | Line drawn through the actual output at zero and full-scale input |
| Independent (best-fit) linearity | Line positioned (typically by least-squares regression) to minimize maximum deviation across the full range |
| Zero-based linearity | Line forced through zero, slope set by least-squares fit |

**Key Points**

- Best-fit (independent) linearity specifications generally yield smaller nonlinearity figures than terminal-based specifications for the same physical sensor, since the reference line is optimized rather than fixed at the endpoints — datasheets should always be checked for which convention is used before comparing sensors across manufacturers.
- Nonlinearity is a systematic characteristic: it is repeatable and, if characterized, can be corrected in software via a lookup table or polynomial compensation curve rather than treated as a random error source.
- A sensor with poor linearity is often still usable in a control system if the nonlinearity is well-characterized and compensated computationally — the practical concern is unmodeled or batch-to-batch variable nonlinearity, not nonlinearity itself.

### Visualizing Linearity Error

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Linearity Error (svg_diagram)</text>

<line x1="70" y1="320" x2="650" y2="320" stroke="#374151" stroke-width="1.5" />
<line x1="70" y1="320" x2="70" y2="50" stroke="#374151" stroke-width="1.5" />
<text x="360" y="355" text-anchor="middle" font-size="12" fill="#374151">Input (Applied Reference Value)</text>
<text x="30" y="185" text-anchor="middle" font-size="12" fill="#374151" transform="rotate(-90 30 185)">Output</text>

<line x1="70" y1="320" x2="650" y2="70" stroke="#dc2626" stroke-width="2" stroke-dasharray="6,4" />
<text x="560" y="90" font-size="11" fill="#dc2626">Ideal (reference) line</text>

<path d="M 70 320 C 200 280, 250 150, 360 195 C 470 235, 550 110, 650 70" fill="none" stroke="#2563eb" stroke-width="2.5" />
<text x="380" y="260" font-size="11" fill="#2563eb">Actual calibration curve</text>

<line x1="360" y1="195" x2="360" y2="235" stroke="#059669" stroke-width="2" />
<text x="400" y="220" font-size="11" fill="#059669">Max deviation</text>
<text x="400" y="234" font-size="11" fill="#059669">(nonlinearity)</text>
</svg>

### Hysteresis

**Hysteresis** is the maximum difference in output for a given input value, depending on whether that input was approached from an increasing or decreasing direction. It is quantified as the maximum output difference between the up-scale (ascending) and down-scale (descending) calibration curves, expressed as %FS.

$$\text{Hysteresis} = \frac{\max|y_{ascending}(x) - y_{descending}(x)|}{y_{FS}} \times 100\%$$

**Common Sources**

- **Mechanical hysteresis** — elastic lag, friction, or backlash in mechanical linkages (e.g., a Bourdon-tube pressure gauge, a mechanically coupled potentiometer).
- **Magnetic hysteresis** — residual magnetization lag in ferromagnetic-core inductive or magnetostrictive sensors.
- **Material hysteresis** — molecular-level lag in polymer or elastomer-based sensors (e.g., capacitive humidity sensors, some flexible strain sensors).
- **Thermal hysteresis** — lag from thermal expansion/contraction cycles affecting sensor geometry.

**Key Points**

- Unlike linearity error, hysteresis is generally **not** correctable by a simple static compensation curve, because the output depends on measurement history (the direction of approach), not solely on the current input value — this path dependency is the defining feature of hysteretic behavior.
- Hysteresis is characterized by traversing the full input range upward, then downward, and comparing the two resulting curves at each input point — this full up/down traversal is what distinguishes a hysteresis measurement from a simple linearity measurement.
- Some correction is possible with direction-aware compensation (tracking whether the input is currently increasing or decreasing and applying a different correction curve accordingly), but this adds complexity and is imperfect where the input direction itself is ambiguous or noisy near a reversal point.

### Visualizing Hysteresis

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Hysteresis Loop (svg_diagram)</text>
<line x1="70" y1="320" x2="650" y2="320" stroke="#374151" stroke-width="1.5" />
<line x1="70" y1="320" x2="70" y2="50" stroke="#374151" stroke-width="1.5" />
<text x="360" y="355" text-anchor="middle" font-size="12" fill="#374151">Input</text>
<text x="30" y="185" text-anchor="middle" font-size="12" fill="#374151" transform="rotate(-90 30 185)">Output</text>

<path d="M 100 300 C 250 240, 400 160, 600 90" fill="none" stroke="#2563eb" stroke-width="2.5" />
<text x="420" y="140" font-size="11" fill="#2563eb">Ascending (increasing input)</text>

<path d="M 600 90 C 400 220, 250 280, 100 300" fill="none" stroke="#d97706" stroke-width="2.5" />
<text x="250" y="255" font-size="11" fill="#d97706">Descending (decreasing input)</text>

<line x1="360" y1="165" x2="360" y2="235" stroke="#dc2626" stroke-width="2" stroke-dasharray="3,2" />
<text x="380" y="205" font-size="11" fill="#dc2626">Hysteresis gap</text>
</svg>

### Dead Band (Dead Zone)

**Dead band** is the range of input values over which a change in input produces no detectable, measurable, or repeatable change in output. It represents a region of insensitivity typically centered near a reference point (often zero or a mechanical null position).

**Common Sources**

- **Mechanical backlash** in gear trains, lead screws, or linkage joints — a common contributor in geared DC motor position feedback and robotic joint mechanisms.
- **Static friction (stiction)** that must be overcome before mechanical motion — and thus sensor response — begins.
- **Electronic threshold effects** — comparator or Schmitt-trigger circuits with intentional or parasitic switching thresholds.
- **Intentional dead band** — deliberately introduced in control system design to prevent output "chatter" or actuator hunting near a setpoint (distinct from an unwanted sensor artifact, though the mathematical treatment is similar).

**Key Points**

- Dead band directly degrades a control system's ability to detect and respond to small input changes near the dead-band region, and is a common source of steady-state positioning error in closed-loop position control (e.g., robotic joint servos with geartrain backlash).
- Distinguished from resolution: dead band is a region of **zero** response to changing input, whereas resolution describes the smallest detectable *step* in an otherwise responsive sensor — a sensor can have fine resolution everywhere except within its dead band.
- Dead band is often, though not universally, associated with a hysteresis-like mechanism (e.g., backlash contributes to both), but the two are conceptually and measurably distinct: dead band is measured as a range of unresponsive input, hysteresis as a path-dependent output difference across the full operating range.

### Comparative Summary

| Characteristic | Defining Behavior | Typical Cause | Compensable via Static Curve? |
| --- | --- | --- | --- |
| Nonlinearity | Output deviates from ideal straight line | Transducer physics, material properties | Yes (lookup table/polynomial fit) |
| Hysteresis | Output depends on direction of input approach | Mechanical/magnetic/material lag | Difficult (requires direction tracking) |
| Dead Band | No output response within an input range | Backlash, stiction, switching thresholds | Partially (minimum detectable input threshold can be documented, but the insensitive region itself cannot be "corrected away") |

### System-Level Impact in Robotics

```mermaid
flowchart TD
    A["Joint Position Command<br/>(setpoint change)"] --> B["Actuator + Geartrain<br/>(mechanical backlash)"]
    B --> C{"Within Dead Band?"}
    C -->|Yes| D["No detectable output change<br/>Position feedback unchanged"]
    C -->|No| E["Position Sensor Response"]
    E --> F{"Approaching from<br/>which direction?"}
    F -->|Increasing| G["Ascending calibration curve"]
    F -->|Decreasing| H["Descending calibration curve"]
    G --> I["Reported Position<br/>(includes nonlinearity + hysteresis error)"]
    H --> I
    D --> J["Steady-state error persists<br/>until dead band is exceeded"]
```

**Example**

A robotic joint uses a geared DC motor with a potentiometric position sensor. The system exhibits:

- $\pm 0.3\%FS$ nonlinearity (correctable via a stored polynomial compensation curve)
- $\pm 0.5\%FS$ hysteresis from gear backlash (direction-dependent, only partially compensable)
- $0.2^\circ$ dead band near each direction reversal (stiction-dominated)

For a closed-loop position controller attempting fine positioning near a reversal point, the dead band alone imposes an irreducible $0.2^\circ$ steady-state positioning uncertainty that persists regardless of sensor resolution or control gain tuning, since the mechanism itself produces no responsive signal to close the loop against within that band. [Inference] In practice, this is a well-established practical motivation for anti-backlash gearing or dedicated dead-band compensation logic in precision robotic joint design, though the specific compensation approach and its effectiveness are application- and mechanism-dependent.

### Common Pitfalls

- Attempting to correct hysteresis with a single static lookup table, which cannot represent the path-dependent (direction-sensitive) nature of the error.
- Confusing dead band with low resolution — a coarse-resolution sensor still responds (in discrete steps) across its whole range, whereas a dead band is a genuine zone of non-response.
- Comparing linearity specifications across sensors without confirming both use the same reference-line convention (terminal-based vs. independent/best-fit), which can make an inferior sensor appear numerically superior.
- Neglecting that hysteresis and dead band are typically load- and rate-dependent in mechanical systems, meaning a specification measured under one loading or traversal-speed condition may not hold under different operating conditions. [Unverified] the specific sensitivity of a given sensor's hysteresis or dead-band spec to traversal rate or load should be confirmed against its datasheet or through direct characterization rather than assumed.

### Related Topics

- Dynamic Sensor Characteristics: Response Time, Bandwidth, and Settling Time
- Sensor Calibration Techniques (Zero/Span, Multi-Point, Linearization)
- Systematic Error, Random Error, and Error Propagation
- Backlash and Compliance in Robotic Actuator/Geartrain Design
- Closed-Loop Position Control and Steady-State Error Sources
- Repeatability vs. Reproducibility in Sensor Specifications