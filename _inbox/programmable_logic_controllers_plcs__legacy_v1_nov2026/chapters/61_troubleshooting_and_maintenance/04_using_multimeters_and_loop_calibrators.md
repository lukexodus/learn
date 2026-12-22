## Using Multimeters and Loop Calibrators


### Overview

Multimeters and loop calibrators are the two primary handheld instruments for verifying the **physical layer** of a PLC system: power supplies, discrete field devices, analog signals, and wiring. Software tools show what the controller *believes* a signal to be. These instruments show what the signal *actually is* at the terminal.

- A **digital multimeter (DMM)** measures voltage, current, resistance, continuity, and (on many models) frequency, capacitance, diode drop, and temperature.
- A **loop calibrator** sources, simulates, and measures standard process signals, typically 4-20 mA, 0-10 V, and 0-20 mA, and often supplies loop power and an HART-compatible resistor [model-dependent].

**Key Points**

- Software values and field reality can disagree. A meter resolves which one is wrong.
- Measurement category (CAT) rating, fusing, and lead condition determine whether a meter is safe to use on a given circuit.
- The safest voltage measurement is the one made after proving the meter works, and the safest resistance or continuity measurement is the one made with power removed and verified absent.
- Specifications, menu layouts, and features vary by manufacturer and model. Confirm details in the instrument's manual.

### Safety Fundamentals

#### Electrical Safety Principles

1. **Follow lockout/tagout (LOTO) and your site's electrical safety procedures** (for example, NFPA 70E or local equivalents) and use required PPE.
2. **Treat circuits as energized until proven otherwise** with a properly functioning meter.
3. **Use the proper CAT-rated meter and leads** for the environment.
4. **Inspect the meter and leads** before every use: cracked insulation, exposed conductor, damaged probe shrouds, or a damaged case means the instrument must be taken out of service.
5. **Keep one hand clear** of the circuit when practical, and keep fingers behind the probe guards.
6. **Never measure resistance or continuity on a live circuit.** It can damage the meter and give false readings.
7. **Never connect a meter set for current across a voltage source.** A current input is a near-short circuit and can blow the fuse or cause a hazardous arc.

#### Measurement Category (CAT) Ratings

CAT ratings describe the transient overvoltage withstand level of the instrument based on where in the electrical installation it will be used.

| CAT Rating | Typical Location | Example in a Plant |
| --- | --- | --- |
| CAT I | Protected electronic circuits, low-energy | Bench electronics |
| CAT II | Single-phase receptacle loads | Plug-in equipment, outlets |
| CAT III | Distribution level, fixed installations | Panels, motor control centers, feeders, branch circuits |
| CAT IV | Origin of installation | Service entrance, utility connection |

Higher CAT numbers indicate closer proximity to the power source and higher available fault energy. For control panels and MCCs, a CAT III (or higher) rated meter with matching, fused leads is typical practice. Also check the **voltage rating** stated with the CAT rating (for example, CAT III 600 V), because the category applies only up to the stated voltage.

#### Live-Dead-Live Test

Before touching conductors that must be de-energized:

1. **Live:** Verify the meter on a known live source (or a proving unit).
2. **Dead:** Test the target circuit and confirm 0 V between all conductor pairs and each conductor to ground.
3. **Live:** Re-verify the meter on the known source to confirm it did not fail during the test.

**Key Points**

- Use only a meter or tester rated for the task, with leads and probes in good condition.
- Test all phase-to-phase and phase-to-ground combinations on multi-conductor circuits.
- Non-contact voltage detectors are screening aids only; do not rely on them as the sole proof of a de-energized state.

### Digital Multimeter Fundamentals

#### Front Panel Anatomy

```mermaid
flowchart TD
    A["DMM"] --> B["Rotary selector or function buttons"]
    A --> C["Input jacks"]
    A --> D["Display"]
    A --> E["Special functions"]
    B --> B1["V AC / V DC / mV"]
    B --> B2["Ohms / Continuity / Diode"]
    B --> B3["mA / A (current)"]
    C --> C1["COM (black lead, always)"]
    C --> C2["V/Ohm jack (red lead)"]
    C --> C3["mA jack (fused)"]
    C --> C4["A jack (high-current, fused)"]
    E --> E1["Hold / Min-Max"]
    E --> E2["Range"]
    E --> E3["Relative / Zero"]
    E --> E4["Low-input-impedance / LoZ mode"]
```

#### Key Specifications

| Specification | What It Means | Why It Matters for PLC Work |
| --- | --- | --- |
| **Input impedance** | Resistance the meter presents to the circuit when measuring voltage (typically around $10\ \text{M}\Omega$ for DC) | High impedance minimizes loading but can show "ghost" voltages |
| **Resolution** | Smallest displayed increment | Determines whether a small mA change is visible |
| **Accuracy** | Allowed error, often $\pm(\%\ \text{of reading} + \text{counts})$ | Sets the confidence of a calibration check |
| **True RMS** | Correctly measures non-sinusoidal AC | Important on VFD outputs and distorted waveforms |
| **Burden voltage** | Voltage drop across the meter's current shunt | Affects loop operation when the meter is inserted in series |
| **Fuse rating** | Protection for the current inputs | Must match the manufacturer's specified fuse |

Accuracy specifications are expressed typically as:

$$\text{Error} = \pm\left(\frac{p}{100} \times \text{Reading} + n \times \text{LSD}\right)$$

where $p$ is the percent-of-reading term and $n$ is the number of counts of the least significant digit (LSD).

**Example**

A meter specified at $\pm(0.05\% + 2\ \text{counts})$ on its 40 mA range with $0.001\ \text{mA}$ resolution reads $12.000\ \text{mA}$:

$$\text{Error} = \pm\left(0.0005 \times 12.000 + 2 \times 0.001\right) = \pm(0.006 + 0.002) = \pm 0.008\ \text{mA}$$

The true value lies within $11.992$ to $12.008\ \text{mA}$ (assuming the specification is met and the meter is within its calibration interval).

### Core Measurements

#### 1. Voltage Measurement (Parallel)

Voltage is measured **across** a component or between two points. The meter is connected in **parallel**.

| Step | Action |
| --- | --- |
| 1 | Select V DC (or V AC) and an appropriate range, or use auto-range |
| 2 | Black lead in COM, red lead in the V jack |
| 3 | Touch the leads to the two measurement points |
| 4 | Read the value and note polarity (DC) |

**Typical PLC panel voltage checks**

| Circuit | Expected Reading | Notes |
| --- | --- | --- |
| 24 VDC supply output | Within the supply's specified tolerance (commonly about 24 V nominal) | Check under load, not only unloaded |
| PLC input terminal, input ON | Roughly the supply voltage relative to the input common reference, depending on sinking/sourcing type | Verify against the module datasheet |
| PLC output terminal, output ON | Near the field supply voltage on a sourcing output [wiring-dependent] | Some outputs only show voltage when connected to a load |
| 120/230 VAC control power | Per nominal system voltage within tolerance | Use CAT-rated meter |

**Ghost voltage (phantom voltage):** On long cable runs, induced voltage can couple into an unterminated conductor and make a high-impedance meter display a substantial voltage that disappears under load. Use a low-impedance (LoZ) meter mode or apply a known load to confirm a real source [model-dependent].

**Measuring ripple on a DC supply:** Select the AC component or use the meter's AC mV mode (if available) across the DC output to estimate ripple. For accurate ripple and noise assessment, an oscilloscope is the proper tool.

#### 2. Current Measurement (Series)

Current is measured **through** the circuit, so the meter must be inserted **in series**, which requires breaking the circuit.

| Step | Action |
| --- | --- |
| 1 | De-energize and lock out the circuit |
| 2 | Break the circuit at the point of measurement |
| 3 | Move the red lead to the mA/A jack and select the matching function |
| 4 | Connect the meter in series so the current flows through it |
| 5 | Restore power, read the value, then de-energize before removing the meter |
| 6 | Return the leads and selector to the voltage position |

**Key Points**

- Use the highest current range first when the value is unknown.
- Never leave the leads in the current jacks after the measurement. Placing them across a voltage source later will blow a fuse or cause a hazardous event.
- Many meters enforce a short duty cycle on high-current ranges; follow the manual.

**Clamp meters** measure AC (and, with Hall-effect models, DC) current without breaking the circuit, which is useful for motor and heater current. For low-level 4-20 mA loops, a standard clamp is unsuitable; use a dedicated mA clamp or an in-series method.

#### 3. Resistance Measurement

Resistance is measured with the circuit **de-energized and isolated**.

$$R = \frac{V}{I}$$

The meter sources a small known current, measures the resulting voltage, and computes resistance.

| Step | Action |
| --- | --- |
| 1 | Verify the circuit is dead (live-dead-live) |
| 2 | Disconnect at least one end of the device or wiring under test so that parallel paths do not distort the reading |
| 3 | Select the Ω function |
| 4 | Short the leads together and note the lead resistance (use the relative/zero function if available) |
| 5 | Measure and compare to the expected value |

**Typical expected values**

| Item | Typical Reading | Interpretation |
| --- | --- | --- |
| Intact wire | Near 0 Ω | Continuous |
| Open wire or contact | Overload ("OL") | Open circuit |
| Solenoid or relay coil | Tens to thousands of ohms, per datasheet | Open (OL) = failed; very low = possible shorted turns |
| RTD (for example, Pt100) | About 100 Ω at 0 °C and about 138.5 Ω at 100 °C | Compare to the standard table for the sensor type |
| Thermocouple loop | Low resistance (wire dependent) | Do not use resistance to judge the temperature; use millivolts |

**Note:** Resistance readings through semiconductors (for example, an input module's circuitry) can be misleading because the meter's test voltage can forward-bias junctions.

#### 4. Continuity Test

Continuity mode produces an audible tone below a threshold resistance (often tens of ohms; the exact threshold is model-specific).

- Used for **wiring verification**, fuse checks, switch contact checks, and wire identification.
- Requires a **de-energized** circuit.
- A tone confirms a low-resistance path but does not prove the connection is *good enough* for current flow. A loose or corroded termination can pass a meter test with little current and fail under load.

#### 5. Diode Test

Diode mode applies a small current and displays the forward voltage drop.

| Result | Interpretation |
| --- | --- |
| About 0.5-0.8 V forward (silicon, typical), OL reversed | Healthy diode |
| Near 0 V both directions | Shorted |
| OL both directions | Open |

This is useful for **flyback (suppression) diodes** on DC coils, and for checking polarity protection diodes in power supplies.

#### 6. Frequency, Duty Cycle, and Capacitance (Where Available)

- **Frequency:** checks pulse outputs from encoders, flow meters, and proximity sensors within the meter's input frequency range.
- **Duty cycle:** estimates PWM output behavior.
- **Capacitance:** checks capacitors in power supplies and motor start circuits (discharge capacitors first).

For high-speed or noisy signals, an oscilloscope provides greater fidelity than a handheld DMM.

### Troubleshooting Discrete I/O with a Multimeter

#### Input Troubleshooting

```mermaid
flowchart TD
    A["Input status in software does not match device"] --> B["Measure voltage at input terminal vs. common"]
    B --> C{"Expected voltage present?"}
    C -- "Yes, device ON but module shows OFF" --> D["Check module LED, channel, common wiring, module health"]
    C -- "No, device ON" --> E["Measure at the field device terminals"]
    E --> F{"Voltage at device?"}
    F -- "No" --> G["Check supply, fuse, upstream wiring"]
    F -- "Yes" --> H["Check device output, sensor contact, wiring between device and module"]
    C -- "Voltage present, device OFF" --> I["Suspect leakage, ghost voltage, or shorted device"]
    D --> J["Replace module or correct wiring"]
    G --> K["Repair and retest"]
    H --> K
    I --> K
```

**Key checks**

1. **Supply:** Confirm the field power supply voltage at the input module and at the sensor.
2. **Common and polarity:** Sinking and sourcing wiring are not interchangeable. Confirm against the module's wiring diagram.
3. **Voltage drop:** Measure voltage across long wire runs and connections. A large drop indicates high resistance in a splice, terminal, or connector.
4. **Leakage:** Two-wire proximity sensors and solid-state switches conduct a small off-state leakage current. Leakage can hold a high-impedance input ON. A **bleeder resistor** across the input can address this, sized per the sensor and module specifications.

The voltage drop across a conductor segment is:

$$V_{drop} = I \times R_{wire}$$

**Example**

A 24 VDC sensor draws $0.2\ \text{A}$ through $150\ \text{m}$ of conductor pair with total loop resistance of approximately $5\ \Omega$:

$$V_{drop} = 0.2 \times 5 = 1.0\ \text{V}$$

The sensor sees about $23\ \text{V}$, which is usually acceptable. If a corroded terminal adds $20\ \Omega$ of resistance, the drop becomes $0.2 \times 25 = 5\ \text{V}$, leaving about $19\ \text{V}$, which can fall below the device's minimum operating voltage.

#### Output Troubleshooting

| Observation | Likely Direction |
| --- | --- |
| Output LED on, no voltage at terminal | Failed output (blown fuse on the module, damaged driver) |
| Output LED on, voltage present, load inactive | Open load, broken wire, loose terminal, failed load |
| Output LED on, voltage present at terminal but low at load | Excess resistance in wiring or terminals |
| Output LED off but voltage present | Leakage current or a shorted output driver |
| Output LED off, load energized | Stuck output driver, bypassed contact, or foreign voltage in the wiring |

**Voltage under load vs. open circuit:** A solid-state output with leakage can read full voltage with no load connected. Always confirm the measurement with the load connected, because the meter's high impedance will not draw enough current to expose a weak connection.

#### Checking Relays, Contactors, and Solenoids

1. Measure **coil voltage** while commanded ON. It should be within the coil's rated range.
2. De-energize and measure **coil resistance**; compare to the datasheet.
3. Check **contact continuity** or voltage drop across closed contacts: a large drop across closed contacts indicates pitting or contamination.
4. For DC coils, confirm the flyback diode is present and healthy using the diode test.

### Analog Signals: 4-20 mA Loops

#### Why 4-20 mA

The 4-20 mA standard is widely used because:

- A **live zero** at 4 mA distinguishes a zero process value from a broken wire (0 mA).
- Current signals are less sensitive to voltage drop and noise over long cables.
- A single pair can both power a two-wire transmitter and carry its signal.

The conversion from loop current to engineering units is linear:

$$PV = PV_{min} + \frac{I - 4}{16} \times (PV_{max} - PV_{min})$$

where $I$ is the loop current in mA, and $PV_{min}$, $PV_{max}$ are the lower and upper range values of the transmitter.

**Example**

A pressure transmitter is ranged 0-10 bar. The loop reads $13.6\ \text{mA}$:

$$PV = 0 + \frac{13.6 - 4}{16} \times 10 = \frac{9.6}{16} \times 10 = 6.0\ \text{bar}$$

Percent of span is:

$$\%\ \text{span} = \frac{I - 4}{16} \times 100$$

At $13.6\ \text{mA}$, this is $60\%$.

#### Typical Loop Configurations

| Type | Description | Power Source |
| --- | --- | --- |
| **Two-wire (loop-powered) transmitter** | Wire pair carries both power and signal | External 24 VDC loop supply in series with the PLC analog input |
| **Four-wire transmitter** | Separate power and signal pairs | Separate power supply; signal can be active or passive |
| **Active (sourcing) input/output** | The module supplies loop power | Module supplies power |
| **Passive (sinking) input/output** | The module expects external loop power | External supply required |

Wiring depends on the exact transmitter and module. Verify with the datasheets.

#### Loop Compliance and Supply Sizing

A loop-powered transmitter requires a minimum terminal voltage. The supply voltage must cover the transmitter minimum, the voltage drops across the receiver (input resistance), and wire resistance at the maximum current (20 mA, or about 22-24 mA at alarm levels):

$$V_{supply} \ge V_{tx,min} + I_{max}\left(R_{receiver} + R_{wire} + R_{other}\right)$$

**Example**

A 24 V supply feeds a two-wire transmitter with $V_{tx,min} = 12\ \text{V}$. The analog input presents $250\ \Omega$, wire resistance is $30\ \Omega$, and a HART resistor adds $0\ \Omega$ (none installed). At $I_{max} = 22\ \text{mA}$:

$$V_{required} = 12 + 0.022 \times (250 + 30) = 12 + 6.16 = 18.16\ \text{V}$$

A 24 V supply has margin. If the burden is much larger (for example, extra indicators in series), margin shrinks and the transmitter can fall out of compliance at high signal levels, a typical symptom is the reading flattening near the top of the range.

#### Measuring a 4-20 mA Loop

There are three practical methods.

**Method A: In-series mA measurement (meter or calibrator in mA mode)**

1. Safely isolate or bypass as required by procedure; breaking a loop can trigger alarms, interlocks, or control actions. Notify operations and place the controller in a safe state.
2. Break the loop at a convenient terminal.
3. Insert the meter in series, using mA mode.
4. Read the current. Note that the meter's burden voltage adds to the loop burden.

**Method B: Voltage across a precision sense resistor (no loop break)**

If the loop has a known resistor (for example, a $250\ \Omega$ resistor at the PLC input), measure the voltage across it:

$$I = \frac{V}{R}$$

| Loop Current | Voltage across $250\ \Omega$ |
| --- | --- |
| 4 mA | 1.0 V |
| 12 mA | 3.0 V |
| 20 mA | 5.0 V |

Accuracy depends on the resistor's tolerance and temperature coefficient. This method gives a good field estimate without breaking the loop.

**Method C: Test points / diode jack on the transmitter (where provided)**

Some transmitters have test terminals with a built-in series diode or low-value shunt that allows in-situ mA measurement without breaking the loop. Consult the transmitter manual.

#### Interpreting Abnormal Loop Values

| Reading | Likely Meaning |
| --- | --- |
| 0 mA | Open loop, no power, broken wire, or blown fuse |
| Below 4 mA but above 0 (for example, 3.6 mA or 3.8 mA) | Process below range or transmitter in a downscale fault condition (often 3.6-3.8 mA per NAMUR NE43 conventions [verify configuration]) |
| 4-20 mA | Normal range |
| Above 20 mA (for example, 20.5-21.5 mA) | Process above range or an upscale fault (NAMUR NE43 uses 20.5-23 mA for fault indication [verify configuration]) |
| Stuck at one value | Failed sensor, transmitter in fixed-current/test mode, or a loop wiring problem |
| Noisy/oscillating | Electrical interference, ground loop, loose termination, or a process fluctuation |
| Reads low compared to expectation | Leakage to ground, wet junction box, or a wrong range configuration |

### Loop Calibrators

#### What a Loop Calibrator Does

A loop calibrator is a portable instrument designed specifically for process-signal work. Common modes include:

| Mode | Function | Use |
| --- | --- | --- |
| **Measure mA** | Reads loop current | Verify transmitter output or the loop's response |
| **Measure mA with loop power** | Supplies 24 V (typically) to power a two-wire transmitter while measuring | Bench calibration of transmitters |
| **Source mA** | Generates a precise current into a passive input | Test the PLC input channel and scaling |
| **Simulate transmitter** | Acts as a variable current sink in series with an external supply | Test the loop wiring, receiver, and PLC channel as though a transmitter were present |
| **Measure/Source V** | Reads or generates 0-10 V and similar signals | Test voltage-type analog channels |
| **Step / ramp / auto-step** | Automatically cycles outputs between set points | Fast linearity checks without manual adjustment |
| **% of span display** | Shows current as a percentage of the 4-20 mA range | Simplifies readings |
| **Sensor simulation (multifunction models)** | Simulates thermocouples, RTDs, or mV [model-dependent] | Calibrate temperature channels |
| **HART resistor / communication support** | Inserts loop resistance for HART communicators [model-dependent] | Digital configuration checks |

#### Source vs. Simulate: A Critical Distinction

| Mode | Loop Power | Connect To | Typical Application |
| --- | --- | --- | --- |
| **Source mA** | The calibrator provides the energy | A passive analog input that **does not** supply loop power (or the calibrator is the only source) | Checking an input module with no field loop connected |
| **Simulate (sink) mA** | An external supply provides the energy; calibrator regulates the current | In series with an existing loop supply, replacing the transmitter | Checking a live loop including the PLC's loop supply, wiring, and input |
| **Measure with loop power** | The calibrator provides 24 V | A two-wire transmitter | Bench test of the transmitter |

Using the wrong mode is a common error. Two active sources connected together can result in no current, an error, or instrument damage. Follow the connection diagrams in the calibrator's manual.

#### Simplified Connection Diagrams

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" font-family="sans-serif" font-size="12">
<text x="350" y="20" text-anchor="middle" font-weight="bold" fill="currentColor">Loop Calibrator Connection Modes (svg_diagram)</text>

<text x="20" y="50" font-weight="bold" fill="currentColor">A. Source mA into a passive PLC input</text>

<rect x="30" y="60" width="140" height="50" rx="6" fill="none" stroke="#888" stroke-width="1.5" />

<text x="100" y="82" text-anchor="middle" fill="currentColor">Loop Calibrator</text>

<text x="100" y="98" text-anchor="middle" fill="currentColor">(SOURCE mA)</text>

<rect x="400" y="60" width="150" height="50" rx="6" fill="none" stroke="#888" stroke-width="1.5" />

<text x="475" y="82" text-anchor="middle" fill="currentColor">PLC Analog Input</text>

<text x="475" y="98" text-anchor="middle" fill="currentColor">(passive, IN+ / IN-)</text>

<line x1="170" y1="72" x2="400" y2="72" stroke="`#d9822b`" stroke-width="2" />

<line x1="170" y1="98" x2="400" y2="98" stroke="`#d9822b`" stroke-width="2" />

<text x="285" y="66" text-anchor="middle" fill="currentColor">+ / -</text>

<text x="20" y="150" font-weight="bold" fill="currentColor">B. Simulate transmitter in a live loop</text>

<rect x="30" y="160" width="130" height="50" rx="6" fill="none" stroke="#888" stroke-width="1.5" />

<text x="95" y="182" text-anchor="middle" fill="currentColor">24 VDC Loop</text>

<text x="95" y="198" text-anchor="middle" fill="currentColor">Supply</text>

<rect x="270" y="160" width="130" height="50" rx="6" fill="none" stroke="#888" stroke-width="1.5" />

<text x="335" y="182" text-anchor="middle" fill="currentColor">Calibrator</text>

<text x="335" y="198" text-anchor="middle" fill="currentColor">(SIMULATE)</text>

<rect x="510" y="160" width="160" height="50" rx="6" fill="none" stroke="#888" stroke-width="1.5" />

<text x="590" y="182" text-anchor="middle" fill="currentColor">PLC Input</text>

<text x="590" y="198" text-anchor="middle" fill="currentColor">(receiver)</text>

<line x1="160" y1="172" x2="270" y2="172" stroke="`#d9822b`" stroke-width="2" />

<line x1="400" y1="172" x2="510" y2="172" stroke="`#d9822b`" stroke-width="2" />

<line x1="590" y1="210" x2="590" y2="235" stroke="`#d9822b`" stroke-width="2" />

<line x1="95" y1="210" x2="95" y2="235" stroke="`#d9822b`" stroke-width="2" />

<line x1="95" y1="235" x2="590" y2="235" stroke="`#d9822b`" stroke-width="2" />

<text x="20" y="275" font-weight="bold" fill="currentColor">C. Measure with loop power (bench test of a two-wire transmitter)</text>

<rect x="30" y="285" width="160" height="34" rx="6" fill="none" stroke="#888" stroke-width="1.5" />

<text x="110" y="307" text-anchor="middle" fill="currentColor">Calibrator (24 V + mA)</text>

<rect x="400" y="285" width="160" height="34" rx="6" fill="none" stroke="#888" stroke-width="1.5" />

<text x="480" y="307" text-anchor="middle" fill="currentColor">2-wire Transmitter</text>

<line x1="190" y1="296" x2="400" y2="296" stroke="`#d9822b`" stroke-width="2" />

<line x1="190" y1="310" x2="400" y2="310" stroke="`#d9822b`" stroke-width="2" />

</svg>

These diagrams are simplified. Terminal labels differ across calibrators and analog modules.

### Loop Calibration and Verification Procedures

#### A. Verifying a PLC Analog Input Channel (Input Check)

Purpose: confirm that the wiring, module channel, and scaling in the PLC respond correctly to a known signal.

**Example**

| Step | Action |
| --- | --- |
| 1 | Notify operations, obtain permits, and place the loop in manual or bypass per procedure |
| 2 | Disconnect the transmitter wiring from the PLC input |
| 3 | Connect the calibrator in **source mA** mode to the input terminals (or in simulate mode if the loop supply is part of the circuit) |
| 4 | Apply 4, 8, 12, 16, and 20 mA |
| 5 | Record the PLC engineering-unit value (online monitoring/watch table) at each point |
| 6 | Compare to expected values and compute the error |
| 7 | Restore wiring, remove calibrator, and return the loop to service |

Expected values for a 0-100 PSI range:

| Applied (mA) | Expected (PSI) | PLC Reading (PSI) | Error (PSI) | Error (% span) |
| --- | --- | --- | --- | --- |
| 4 | 0.0 | 0.0 | 0.0 | 0.00 |
| 8 | 25.0 | 25.1 | +0.1 | +0.10 |
| 12 | 50.0 | 50.1 | +0.1 | +0.10 |
| 16 | 75.0 | 75.2 | +0.2 | +0.20 |
| 20 | 100.0 | 100.2 | +0.2 | +0.20 |

The percentage error calculation is:

$$\%\ \text{error} = \frac{PV_{measured} - PV_{expected}}{PV_{max} - PV_{min}} \times 100$$

Acceptance criteria are defined by the site's calibration procedure and the loop's required tolerance, not by the meter alone.

#### B. Verifying a Transmitter (Output Check)

Purpose: confirm the transmitter produces the right current for a known process input.

1. Isolate and depressurize (or otherwise make safe) according to the site procedure.
2. Connect the transmitter to a calibrator (measure mA with loop power) or insert the calibrator in series with the loop.
3. Apply a known reference (for example, a pressure calibrator or deadweight tester) at 0%, 25%, 50%, 75%, and 100% of span, ascending and descending.
4. Record the transmitter output current at each point.
5. Compare to expected values and adjust (trim) in accordance with the manufacturer's procedure.

The reference standard should be traceable and, per common practice, significantly more accurate than the device under test. The often-cited guideline is a test accuracy ratio (TAR) of at least 4:1, though the required ratio depends on your quality system.

$$TAR = \frac{\text{Tolerance of device under test}}{\text{Uncertainty of reference standard}}$$

#### C. Loop Check (End-to-End)

A loop check verifies the complete signal path: field device, wiring, marshalling, I/O module, PLC scaling, and HMI/SCADA display.

```mermaid
flowchart LR
    A["Process variable or simulated input"] --> B["Transmitter / Calibrator"]
    B --> C["Field wiring and junction boxes"]
    C --> D["Marshalling / terminals / barriers"]
    D --> E["PLC analog input module"]
    E --> F["PLC scaling logic"]
    F --> G["HMI / SCADA display"]
    G --> H["Compare displayed value to applied value"]
```

Typical points tested: 0%, 25%, 50%, 75%, 100% of span (many sites also check alarms and trip setpoints).

#### D. Testing a PLC Analog Output Channel

Purpose: verify that a PLC analog output delivers the expected current to a final control element, such as a valve positioner or VFD speed reference.

1. Place the control loop in manual and make sure the process can tolerate the movement.
2. Disconnect the output from the field device if required, or insert the calibrator in **measure mA** mode in series.
3. Write known values (for example, 0%, 25%, 50%, 75%, 100%) to the output using the PLC's online modify or the HMI manual mode.
4. Record the measured current and compare with expected.
5. Restore wiring and return to automatic only after verifying the final element's response.

Expected output current for a given command:

$$I_{out} = 4 + 16 \times \frac{\%\ \text{command}}{100}$$

#### E. Testing Voltage-Type Analog Channels (0-10 V, 1-5 V, ±10 V)

1. Confirm the channel type configured in the module software and the hardware (jumper or switch, if applicable).
2. Use the calibrator or a precision source in voltage output mode (for input tests) or the meter in DC volts (for output tests).
3. Apply or measure values at 0%, 50%, and 100% of span.
4. Compare with the PLC engineering-unit readings.

Voltage signals are more sensitive to wire resistance, grounding, and noise than current signals. Shielded, twisted-pair cable with the shield terminated at one end is a widely used practice, though the specific method depends on the manufacturer's installation guide.

### Thermocouple and RTD Troubleshooting

#### Thermocouples

A thermocouple produces a small DC voltage (millivolts) that depends on the temperature **difference** between the measuring junction and the reference (cold) junction.

| Check | Method | Observation |
| --- | --- | --- |
| Open thermocouple | Resistance (power off, isolated) | OL indicates a break |
| Loop resistance | Resistance | Excessive resistance can indicate corroded connections |
| Generated voltage | mV DC with the sensor in the process | Compare with a standard table for the thermocouple type, corrected for the reference junction |
| Ground fault | Resistance from conductors to ground (power off) | Should be very high (megohms), per the sensor type |

**Key Points**

- Thermocouples use specific alloy extension wire; ordinary copper wire introduces errors.
- A handheld DMM can read millivolts, but converting to temperature requires reference-junction compensation. A multifunction calibrator that reads thermocouples directly gives a more convenient and accurate result [model-dependent].
- Reversed polarity produces a reading that moves in the wrong direction as temperature changes.

#### RTDs

RTDs change resistance with temperature. For platinum Pt100 sensors (alpha = 0.00385), nominal resistance is $100\ \Omega$ at $0\ ^\circ\text{C}$.

An approximate linear relationship near 0 °C is:

$$R_T \approx R_0 \left(1 + \alpha T\right)$$

with $R_0 = 100\ \Omega$ and $\alpha = 0.00385\ /^\circ\text{C}$.

**Example**

At $T = 50\ ^\circ\text{C}$:

$$R_T \approx 100 \times (1 + 0.00385 \times 50) = 100 \times 1.1925 = 119.25\ \Omega$$

The exact value from the IEC 60751 standard is about $119.40\ \Omega$. The linear formula is only a rough approximation; use the standard's table or the Callendar-Van Dusen equation for accurate work.

| Wiring | Characteristic |
| --- | --- |
| 2-wire | Lead resistance adds directly to the measurement |
| 3-wire | Compensates for lead resistance if the leads match |
| 4-wire | Eliminates lead resistance error |

For 3-wire RTD troubleshooting, measure between the three terminals: two of the leads should show the same low resistance, and the third pair should show the element's resistance plus lead resistance. A significant mismatch indicates a faulty lead or connection.

A multimeter's test current can cause slight self-heating on small RTDs; keep measurements brief.

### Advanced Techniques and Considerations

#### Minimum/Maximum and Hold Functions

- **Min/Max/Avg:** captures extremes over time, helpful for intermittent undervoltage (power supply dips) or intermittent open circuits under vibration.
- **Hold:** freezes the display. Useful when the display cannot be seen while probing.
- Meter response times limit the capture of very fast transients; use a scope or power quality logger for those.

#### Relative (Zero) Mode

Subtracts a reference value from subsequent readings. Use it to cancel lead resistance in low-ohm measurements or offsets in mV readings.

#### Insulation Resistance Testing (Megohmmeter)

A standard DMM's resistance function is **not** a substitute for an insulation resistance tester. For cable and motor winding insulation checks, use a megohmmeter that applies a test voltage (commonly 250 V to 1000 V or more for power circuits). **Never** apply an insulation test voltage with electronics connected: disconnect the PLC modules and sensitive devices first. Always follow the instrument and procedure instructions.

#### Ground Loops and Shield Problems

Symptoms: analog signals with 50/60 Hz noise, offsets, or drift that change when equipment starts or stops.

| Check | Method |
| --- | --- |
| Shield continuity | Resistance, de-energized |
| Unintended shield-to-ground connections | Resistance between shield and ground at the far end, power off, with one end lifted |
| AC voltage on a signal line | Measure AC mV between signal conductors and ground |
| Common-mode noise | Compare readings with the meter on battery vs. floating (use caution) or use an oscilloscope |

Ground-loop analysis involves wiring architecture. Follow the manufacturer's grounding guidance and site standards.

#### Power Supply Verification

1. Measure the output voltage under load. A supply that reads 24.1 V unloaded but falls below 22 V under load has insufficient capacity or a failing component.
2. Check input voltage at the supply terminals.
3. Measure AC ripple with a meter in AC mV mode as an indicator, and confirm with a scope if instability is suspected.
4. Inspect for overheating, bulged capacitors, and loose terminals.

Rule of thumb for supply sizing: $I_{supply} \ge 1.25 \times \sum I_{loads}$ (a commonly used 25% margin; actual margin depends on design standards).

### Calibration Management and Documentation

#### Instrument Calibration Status

- Multimeters and calibrators are measurement instruments and require **periodic calibration** against traceable standards at an interval set by the manufacturer's recommendation, quality system, and usage.
- Check the calibration label and due date **before** using an instrument for a calibration or quality-critical check.
- If an instrument is found out of tolerance during its calibration, an assessment of previous work performed with it may be required under many quality systems.

#### As-Found / As-Left Records

| Record | Description |
| --- | --- |
| **As-found** | Instrument or loop performance before any adjustment |
| **As-left** | Performance after adjustment |
| **Reference instruments** | Serial numbers and calibration due dates |
| **Procedure/reference** | The document followed |
| **Technician, date, conditions** | For traceability |

Do not adjust a loop that is already within tolerance. Unnecessary adjustment can introduce error and obscure drift history.

#### Calibration Uncertainty Basics

Total uncertainty of a measurement chain combines contributions from the reference standard, the device under test resolution, environmental effects, and procedure. A common (root-sum-square) combination for independent contributions is:

$$U_{total} = \sqrt{u_1^2 + u_2^2 + \cdots + u_n^2}$$

Rigorous calibration work follows a recognized uncertainty guide, such as the GUM.

### Common Mistakes and How to Avoid Them

| Mistake | Consequence | Prevention |
| --- | --- | --- |
| Leads left in the mA jack | Blown fuse or arc flash when measuring voltage | Always return leads and selector to voltage after current checks |
| Measuring resistance on a live circuit | Incorrect reading or meter damage | Prove the circuit is de-energized first |
| Wrong calibrator mode (source vs. simulate) | No signal, wrong reading, or instrument fault | Review the connection diagram before connecting |
| Breaking a live loop without notifying operations | Process upset, alarms, or trips | Obtain permit, place the loop in manual/bypass |
| Using a meter without a CAT rating suited to the environment | Risk of injury from transients | Use rated instruments and leads |
| Trusting a ghost voltage reading | Misdiagnosis of a "live" wire | Use LoZ mode or load the circuit |
| Ignoring burden voltage of a meter in a loop | Reading error or transmitter dropout | Check the burden specification of the meter's mA range |
| Using an out-of-calibration instrument | Invalid test results | Check calibration labels |
| Not recording as-found data | Lost drift history | Always record before adjusting |
| Replacing parts before verifying power and wiring | Wasted time and parts | Measure first: supply, continuity, signal |

### Troubleshooting Quick Reference

| Symptom | First Measurements | Likely Causes |
| --- | --- | --- |
| Analog input reads 0 or minimum with transmitter installed | Loop current (mA), supply voltage at the transmitter | Open loop, blown fuse, no loop power, wrong polarity |
| Analog input reads maximum/overrange | Loop current | Shorted transmitter, upscale fault, wrong range config |
| Reading oscillates | Loop current with min/max, shield and ground checks | Noise, loose terminal, unstable process |
| Reading disagrees with local gauge | Loop current vs. expected current for the gauge reading | Transmitter drift, wrong scaling, impulse line plugging |
| Input never turns ON | Voltage at input terminal during device activation | Open device contact, wiring fault, supply failure |
| Input stuck ON | Voltage with the device OFF, wire resistance to common | Leakage, shorted wire, miswired common |
| Output LED on, load silent | Voltage at output terminal and at load | Open wire, failed load, blown output fuse |
| PLC resets or loses power randomly | Supply voltage under load, min/max capture, ripple | Overloaded or failing supply, loose terminal, voltage sag |
| Temperature reading erratic | RTD resistance or TC mV, wiring continuity | Loose connection, moisture, damaged sensor, EMI |

### Best Practices Checklist

1. Select the right instrument (DMM, clamp meter, loop calibrator, insulation tester, oscilloscope) for the measurement.
2. Inspect the instrument and leads before each use, and confirm calibration status.
3. Use CAT-rated, fused leads and meters appropriate for the circuit.
4. Prove the instrument on a known source before and after confirming a circuit is dead.
5. Measure systematically from source to load, and document each reading.
6. Cross-check the instrument's reading against the PLC's online value to isolate field versus logic faults. Software and meter disagreement is itself diagnostic information.
7. Notify operations and follow permit procedures before disturbing live loops.
8. Record as-found and as-left data for calibrations.
9. Return the system to its original configuration, remove temporary jumpers and test equipment, and verify normal operation.
10. Restore the meter to the voltage function and store it properly.

**Key Points**

- Always verify instrument capability against the measurement: range, accuracy, CAT rating, and burden.
- Behavior and wiring of analog modules vary widely by manufacturer and model. Confirm the connection method in the module's installation manual.
- This content is a general technical reference and does not replace site procedures, manufacturer instructions, or applicable electrical codes.

### Next Steps and Practice

1. Practice live-dead-live testing on a training panel, including the proving step.
2. Build a 24 VDC input panel with a sensor and measure voltage at the input terminal in ON and OFF states, then repeat with a deliberately loosened terminal and observe the voltage drop.
3. Use a loop calibrator in source mode to apply 4, 8, 12, 16, and 20 mA to a PLC analog input and record the as-found error table.
4. Wire a two-wire transmitter and use the calibrator's loop-power measure mode to verify its output at several pressures.
5. Measure a Pt100 simulator or sensor in 2-wire, 3-wire, and 4-wire configurations and compare the effect of lead resistance.
6. Use Min/Max recording to catch an intermittent supply dip.

**Related Topics**

- Online Monitoring and Cross Reference Tools
- Analog I/O Scaling and Engineering Units
- Discrete I/O Wiring: Sinking and Sourcing
- HART Communication and Smart Transmitter Configuration
- Grounding, Shielding, and Noise Mitigation
- Power Supply Selection, Sizing, and Troubleshooting
- Thermocouple and RTD Signal Conditioning
- Oscilloscope Use in Industrial Troubleshooting
- Insulation Resistance Testing and Megohmmeters
- Calibration Procedures, Traceability, and Documentation
- Lockout/Tagout and Electrical Safety (NFPA 70E)