## Loop Checks and Instrument Calibration


### Purpose and Scope

A **loop check** is a functional test that proves a complete instrument loop works from the field device through the wiring, marshalling, and I/O hardware to the PLC program and operator interface (HMI/SCADA). It confirms that the right signal reaches the right PLC tag, with correct scaling, direction, alarm behavior, and display.

**Instrument calibration** is the comparison of an instrument's output against a traceable reference standard across its range, followed by adjustment if its error exceeds tolerance. It establishes that the device measures or actuates accurately.

The two activities answer different questions:

| Aspect | Loop Check | Instrument Calibration |
| --- | --- | --- |
| Question answered | Is the signal path wired, configured, and scaled correctly end to end? | Is the individual instrument accurate within tolerance? |
| Scope | Whole loop (sensor, cable, I/O, PLC, HMI) | One device (transmitter, valve positioner, analyzer) |
| Typical reference | Simulated signal or process stimulus | Traceable reference standard |
| Primary output | Signed loop check sheet | Calibration certificate or record (as-found/as-left) |
| Typical timing | After installation, before startup | Before or during loop check, and periodically in service |

In the commissioning sequence, both activities follow mechanical completion and installation inspection (supports, tubing, cable termination, power) and precede functional/interlock testing, process commissioning, and startup. They are executed during Site Acceptance Testing (SAT), the on-site verification that follows the Factory Acceptance Test (FAT) performed at the vendor's facility.

**Key Points**

- A loop check verifies **signal integrity and PLC configuration**, not instrument accuracy.
- A calibration verifies **instrument accuracy**, not wiring or PLC logic.
- Calibrate first, or confirm valid factory calibration, so the loop check does not chase instrument errors.
- Both produce records that become part of the permanent plant documentation.

---

### Terminology

| Term | Definition |
| --- | --- |
| 4–20 mA loop | Analog signaling standard where 4 mA represents 0% of range and 20 mA represents 100%. A live zero (4 mA) lets a wire break (0 mA) be distinguished from a valid zero reading. |
| HART | Highway Addressable Remote Transducer protocol. Digital communication (FSK) superimposed on a 4–20 mA signal. |
| LRV / URV | Lower Range Value and Upper Range Value: process values assigned to 4 mA and 20 mA. |
| Span | $URV - LRV$. |
| Zero error | Output error at the lower range value. |
| Span error | Error at the upper range value after zero error is removed. |
| Linearity | Deviation of the response from an ideal straight line. |
| Hysteresis | Difference in output at the same input depending on whether the input is rising or falling. |
| Repeatability | Agreement between successive measurements at the same input under the same conditions. |
| As-found | Instrument performance before any adjustment. |
| As-left | Instrument performance after adjustment. |
| Trim | Adjustment of a smart instrument's internal sensor or output stage to match a reference. |
| Rerange | Changing the LRV/URV assignment without calibrating against a reference. |
| TUR | Test Uncertainty Ratio: instrument tolerance divided by reference standard uncertainty. |
| Traceability | An unbroken chain of comparisons from the reference to a national or international standard. |
| Loop diagram | Document (ISA-5.4 style) showing all terminations, tags, and devices of a single loop. |
| I/O list | Master list of every field signal with its tag, type, range, and PLC address. |
| SIS | Safety Instrumented System: a system performing safety functions, governed by IEC 61511 in the process industries. |

---

### Signal Chain and Test Points

The raw SVG below shows an analog input loop with the standard locations where signals are injected or measured.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="900" height="300" role="img">
<title>Analog Input Loop Signal Chain and Test Points (svg_diagram)</title>
<rect x="0" y="0" width="900" height="300" fill="#ffffff" stroke="#999999" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Analog Input Loop Signal Chain and Test Points (svg_diagram)</text>
<rect x="20" y="80" width="140" height="80" rx="6" fill="#e8f0fe" stroke="#1a56a0" />
<text x="90" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Process Variable</text>
<text x="90" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">+ Sensor Element</text>
<rect x="195" y="80" width="140" height="80" rx="6" fill="#e8f0fe" stroke="#1a56a0" />
<text x="265" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Field Transmitter</text>
<text x="265" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">4-20 mA (HART)</text>
<rect x="370" y="80" width="140" height="80" rx="6" fill="#fff4e0" stroke="#b36b00" />
<text x="440" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Junction Box /</text>
<text x="440" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Marshalling Panel</text>
<rect x="545" y="80" width="140" height="80" rx="6" fill="#e6f4ea" stroke="#1e7a3a" />
<text x="615" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC Analog</text>
<text x="615" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Input Module</text>
<rect x="720" y="80" width="140" height="80" rx="6" fill="#e6f4ea" stroke="#1e7a3a" />
<text x="790" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC Program,</text>
<text x="790" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">HMI, Alarms</text>
<line x1="160" y1="120" x2="195" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="335" y1="120" x2="370" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="510" y1="120" x2="545" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="685" y1="120" x2="720" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<circle cx="90" cy="195" r="12" fill="#c62828" />
<text x="90" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">1</text>
<circle cx="265" cy="195" r="12" fill="#c62828" />
<text x="265" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">2</text>
<circle cx="440" cy="195" r="12" fill="#c62828" />
<text x="440" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">3</text>
<circle cx="615" cy="195" r="12" fill="#c62828" />
<text x="615" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">4</text>
<circle cx="790" cy="195" r="12" fill="#c62828" />
<text x="790" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">5</text>
<text x="90" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Apply real stimulus</text>
<text x="90" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(end-to-end check)</text>
<text x="265" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Simulate mA at</text>
<text x="265" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">transmitter terminals</text>
<text x="440" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Check continuity,</text>
<text x="440" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">polarity, tagging</text>
<text x="615" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Verify raw counts</text>
<text x="615" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">and channel status</text>
<text x="790" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Verify scaling, alarms,</text>
<text x="790" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">HMI and historian</text>
</svg>

---

### Workflow Overview

```mermaid
flowchart TD
    A["Pre-checks: documents, permits, isolation"] --> B["Visual and wiring inspection"]
    B --> C["Continuity, insulation, loop power checks"]
    C --> D["Instrument calibration or calibration verification"]
    D --> E{"Loop type"}
    E -->|"Analog input"| F["Inject 0, 25, 50, 75, 100 percent and verify PLC and HMI"]
    E -->|"Analog output"| G["Command output, measure mA, verify final element"]
    E -->|"Discrete input or output"| H["Toggle state, verify logic and field device"]
    F --> I{"Within tolerance and correct tag?"}
    G --> I
    H --> I
    I -->|"No"| J["Troubleshoot, correct, record on punch list"]
    J --> C
    I -->|"Yes"| K["Fault tests: wire break, alarms, interlocks"]
    K --> L["Sign off loop check sheet"]
    L --> M["Update as-built documents and remove forces"]
```

---

### Prerequisites

#### Documentation

- **P&IDs** (Piping and Instrumentation Diagrams) showing instrument tags and process connections.
- **Loop diagrams** with every terminal, cable, and junction box.
- **Instrument index and datasheets** with range, accuracy, materials, and output type.
- **I/O list** mapping each tag to a PLC address, module, and channel.
- **Cable schedule** and **wiring/termination drawings**.
- **Alarm and trip setpoint list** (HH, H, L, LL) with priorities and delays.
- **Cause-and-effect matrix** for interlocks and shutdowns.
- **Approved calibration and loop check procedures** with acceptance criteria.
- **PLC program and HMI/SCADA tag database** at a controlled revision.

#### Readiness Conditions

- Mechanical completion is certified for the loop's equipment and tubing.
- Control power, loop power supplies, and PLC I/O modules are energized and healthy.
- Required work permits are issued, and isolation or lockout/tagout is in place where needed.
- Test equipment has a valid calibration certificate and is appropriate for the area (intrinsically safe or hazardous-area rated where required).
- The process is in a safe state, and affected personnel (operations, safety) are informed before any output is forced or any interlock is exercised.

---

### Test Equipment

| Equipment | Use |
| --- | --- |
| Multifunction process calibrator | Sources and measures mA, V, mV, frequency, pulses; simulates RTD and thermocouple; supplies loop power (typically 24 V) |
| HART communicator or HART modem with software | Reads and writes device configuration; performs trims; reads diagnostics |
| Hand pump or pressure controller with reference gauge | Generates and measures pressure or vacuum |
| Deadweight tester | High-accuracy pressure reference |
| Dry-block or bath temperature calibrator with reference probe | Applies known temperatures to RTD and thermocouple sensors |
| Decade resistance box / RTD simulator | Simulates RTD resistance without a physical sensor |
| Digital multimeter | Continuity, voltage, and basic current checks |
| Insulation resistance tester | Cable insulation checks (disconnect electronics first) |
| Test weights, gas standards, buffer solutions, reference fluids | Calibration of weighing, analytical, pH, and similar instruments |

**Traceability and TUR.** Reference standards require calibration certificates traceable to a national metrology institute, commonly under ISO/IEC 17025 accredited laboratories. A widely used guideline is a Test Uncertainty Ratio of at least 4:1:

$$TUR = \frac{\text{Tolerance of instrument under test}}{\text{Uncertainty of reference standard}} \geq 4$$



---

### Loop Check Methodology

#### Check Strategies

- **Point-to-point (simulation) check:** A signal is simulated at the field termination or transmitter, and the result is verified in the PLC and HMI. It is fast, safe, and does not need process conditions.
- **End-to-end check:** A real stimulus (applied pressure, temperature block, mechanical stroke) is applied to the primary element, which also exercises the sensor and transmitter. It is more thorough but slower.

Project specifications often require simulation for most loops and end-to-end for critical or safety loops. The required approach is project-specific.

#### Analog Input (AI) Loop Check

1. Confirm the tag, location, and service match the loop diagram and I/O list.
2. Verify polarity, termination tightness, and shield grounding at one end only (normally the PLC/marshalling end) unless the design specifies otherwise.
3. Confirm loop power and measure the loop voltage at the transmitter terminals to confirm it exceeds the transmitter's minimum operating voltage.
4. Inject current at the transmitter terminals (or apply a real stimulus) at 0%, 25%, 50%, 75%, and 100% of range.
5. At each point, record the PLC raw count, the scaled engineering value, and the HMI value, and compare against expected values.
6. Test over-range and under-range behavior (e.g., 3.6 mA and 21 mA) to confirm fault diagnostics.
7. Verify alarm thresholds, deadbands, and delays at the HMI and in the alarm log.
8. Verify the tag appears on the correct HMI faceplate, trend, and historian point.
9. Lift one wire or reduce the signal to 0 mA to confirm wire-break detection and the defined fail-state in the PLC program.

**Standard test points**

| Range Point | Current (mA) | Pressure Example (0–10 bar) | Expected Scaled Value |
| --- | --- | --- | --- |
| 0% | 4.00 | 0.0 bar | 0.0 bar |
| 25% | 8.00 | 2.5 bar | 2.5 bar |
| 50% | 12.00 | 5.0 bar | 5.0 bar |
| 75% | 16.00 | 7.5 bar | 7.5 bar |
| 100% | 20.00 | 10.0 bar | 10.0 bar |
| Under-range fault | 3.60 | n/a | Bad quality / fault flag |
| Over-range fault | 21.00 | n/a | Bad quality / fault flag |

The 3.6 mA and 21 mA thresholds follow the NAMUR NE43 convention (valid measurement band 3.8–20.5 mA, failure signaling outside 3.6–21 mA). Individual devices may use different alarm currents, so confirm against the device datasheet.

#### Analog Output (AO) Loop Check

1. Verify the output module channel configuration (4–20 mA, loop-powered or externally powered).
2. Command the output from the HMI or a forced value at 0%, 25%, 50%, 75%, and 100%.
3. Measure the current at the field device (or in series at the marshalling panel) and compare it with the commanded value.
4. Observe the final element (control valve, VFD speed reference, damper) and confirm that travel matches the command.
5. Verify action and failure mode: air-to-open or air-to-close, direct or reverse acting, and the fail position on signal loss or air loss.
6. Verify feedback signals (valve position transmitter, limit switches) against the command.
7. Remove the command and confirm the output returns to the program-defined state.

#### Discrete Input (DI) and Discrete Output (DO) Loop Checks

- **DI (pushbuttons, switches, limit switches, proximity sensors):** Actuate the real device or simulate the contact. Confirm the PLC bit, normally open/normally closed logic sense, HMI indication, and alarm text. Verify that a wire break is detected when the circuit is supervised (end-of-line resistor or module diagnostics).
- **DO (contactors, solenoids, lamps, relays):** Command the output and verify that the field device actuates. Confirm that interlocks and permissives prevent unsafe operation. Confirm the de-energized state is the safe state where the design requires fail-safe operation.

#### Smart and Digital Loops

- **HART loops:** Verify the device tag, long tag, descriptor, polling address, range values, units, damping, transfer function (linear or square root), and write-protect state. A HART loop needs loop resistance of roughly 230–600 Ω to communicate. Multidrop mode forces a fixed loop current (commonly 4 mA), so confirm the loop is in point-to-point mode if analog signaling is required.
- **Fieldbus devices (e.g., PROFIBUS PA, FOUNDATION Fieldbus, IO-Link, PROFINET, EtherNet/IP):** The analog current check is replaced with a **digital value and status check**: device address or name, scaling in the device blocks (e.g., transducer/analog input blocks), data quality/status bits, cyclic data mapping into the PLC, and diagnostics.

#### Safety Instrumented Function Loops

For loops that are part of a safety function, the loop check includes the sensor, logic solver input, trip logic, output, and final element. Typical additions are:

- Testing trip setpoints with real or simulated process conditions.
- Measuring the final element's response time against the safety response time requirement.
- Documenting any bypass or override used during the test and confirming it is removed.
- Using independent verification and strict revision control of the safety program.

Applicable requirements are defined by IEC 61511 and the project's safety requirements specification.

---

### Scaling and Signal Mathematics

#### Current to Percent and Engineering Units

$$\%\,\text{Span} = \frac{I - 4}{16} \times 100$$



$$EU = LRV + \frac{I - 4}{16}\,(URV - LRV)$$

Where $I$ is the loop current in mA.

#### Raw Counts to Engineering Units

Raw count values depend on the module. For example, many Siemens analog modules present 4–20 mA as 0 to 27648 counts, while other manufacturers use different integer ranges or can scale to engineering units in the module itself. Always confirm against the module manual. For a module with count range $[C_{LRV}, C_{URV}]$:

$$EU = LRV + \frac{C - C_{LRV}}{C_{URV} - C_{LRV}}\,(URV - LRV)$$

**Example**

A pressure transmitter ranged 0–10 bar outputs 12 mA, and the module maps 4–20 mA to 0–27648 counts.

1. Percent of span: $\frac{12-4}{16} = 0.5$ (50%).
2. Expected counts: $0.5 \times 27648 = 13824$.
3. Expected engineering value: $0 + 0.5 \times 10 = 5.0$ bar.

**Output**

```text
Injected current   : 12.00 mA
Expected raw count : 13824
Expected PV        : 5.00 bar
Observed raw count : 13824
Observed PV        : 5.00 bar
Result             : PASS
```

#### Square-Root Flow Signals

A differential pressure (DP) flow transmitter measures $\Delta P$, which is proportional to the square of flow:

$$Q = k\sqrt{\Delta P}$$



$$\%\,\text{Flow} = 100\sqrt{\frac{I-4}{16}}$$

At 12 mA (50% of DP), flow is $100\sqrt{0.5} \approx 70.7\%$. Loop checks must confirm **where** the square-root extraction occurs (in the transmitter or in the PLC). Performing it in both places causes a significant, easily missed error. Low-flow cutoff values should also be verified.

#### Loop Compliance (Voltage Budget)

$$R_{max} = \frac{V_{supply} - V_{min,Tx}}{I_{max}}$$

**Example**

A 24 V supply, transmitter minimum operating voltage of 10.5 V, and maximum current of 22.5 mA:

$$R_{max} = \frac{24 - 10.5}{0.0225} = 600\ \Omega$$

With a 250 Ω input module and 40 Ω of cable resistance, total resistance is 290 Ω. The voltage consumed by the loop resistance at maximum current is $0.0225 \times 290 = 6.525$ V, so the transmitter still receives $24 - 6.525 = 17.475$ V, above its 10.5 V minimum. The loop has adequate headroom.

#### RTD and Thermocouple Reference Values

For a Pt100 RTD per IEC 60751, above 0 °C the Callendar–Van Dusen equation is:

$$R(T) = R_0\left(1 + AT + BT^2\right)$$

with $R_0 = 100\ \Omega$, $A = 3.9083\times10^{-3}\ ^\circ\text{C}^{-1}$, and $B = -5.775\times10^{-7}\ ^\circ\text{C}^{-2}$.

| Temperature | Pt100 Resistance | Type K Thermocouple (0 °C reference) |
| --- | --- | --- |
| 0 °C | 100.00 Ω | 0.000 mV |
| 50 °C | 119.40 Ω | 2.023 mV |
| 100 °C | 138.51 Ω | 4.096 mV |
| 200 °C | 175.86 Ω | 8.138 mV |

Thermocouple simulation requires the calibrator and PLC input to account for **cold-junction compensation**. Use thermocouple-compatible extension cable and verify the junction reference setting.

#### Hydrostatic Level

For a DP level transmitter, $\Delta P = \rho g h$. For a 2 m column of water ($\rho \approx 1000\ \text{kg/m}^3$):

$$\Delta P = 1000 \times 9.81 \times 2 = 19{,}620\ \text{Pa} \approx 19.62\ \text{kPa}$$

A different process fluid density changes the pressure for the same level, so range values must be set for the actual specific gravity. Wet-leg or dry-leg installations require zero suppression or elevation.

---

### PLC-Side Verification

#### Channel Configuration

- Input type and range (4–20 mA, 0–20 mA, voltage, RTD type, thermocouple type).
- 2-wire versus 4-wire connection mode and loop-powered versus externally powered configuration.
- Filtering, update rate, and wire-break/over-range diagnostics enabled.
- Fault behavior (hold last value, force to a default, or generate a diagnostic alarm).

#### Reference Scaling Function Block

The Structured Text (IEC 61131-3) example below scales a raw count to engineering units, detects under-range and over-range conditions, and provides a commissioning simulation override. Behavior and syntax details vary by PLC platform and IDE, so adapt data types and library functions to your target.

```pascal
FUNCTION_BLOCK FB_ScaleAI
VAR_INPUT
    RawIn       : INT;           // Raw counts from analog input channel
    RawAtLRV    : INT := 0;      // Counts at 4 mA (module dependent)
    RawAtURV    : INT := 27648;  // Counts at 20 mA (module dependent)
    RawFaultLo  : INT := -691;   // Below this: wire break or under-range (about 3.6 mA)
    RawFaultHi  : INT := 29376;  // Above this: over-range (about 21 mA)
    EuLRV       : REAL := 0.0;   // Engineering value at 4 mA
    EuURV       : REAL := 10.0;  // Engineering value at 20 mA
    SimEnable   : BOOL;          // Commissioning simulation enable
    SimValue    : REAL;          // Simulated engineering value
END_VAR
VAR_OUTPUT
    EuValue     : REAL;          // Scaled value (holds last good value on fault)
    PercentSpan : REAL;
    FaultLo     : BOOL;
    FaultHi     : BOOL;
    BadQuality  : BOOL;
    SimActive   : BOOL;
END_VAR
VAR
    Span        : REAL;
END_VAR

Span := INT_TO_REAL(RawAtURV) - INT_TO_REAL(RawAtLRV);

FaultLo    := RawIn < RawFaultLo;
FaultHi    := RawIn > RawFaultHi;
BadQuality := FaultLo OR FaultHi;
SimActive  := SimEnable;

IF SimEnable THEN
    EuValue := SimValue;
ELSIF (NOT BadQuality) AND (Span <> 0.0) THEN
    PercentSpan := (INT_TO_REAL(RawIn) - INT_TO_REAL(RawAtLRV)) / Span * 100.0;
    EuValue     := EuLRV + (PercentSpan / 100.0) * (EuURV - EuLRV);
END_IF;
END_FUNCTION_BLOCK
```

Holding the last good value on a fault is one option. The correct fail-state (hold, drive to a safe value, trip) is defined by the process design and must be tested against the I/O fault-handling requirements.

For an analog output, the inverse scaling is:

$$C_{out} = C_{LRV} + \frac{EU_{cmd} - LRV}{URV - LRV}\,(C_{URV} - C_{LRV})$$

#### Forcing and Simulation Controls

Forcing I/O or enabling a software simulation mode is the fastest way to test PLC logic and HMI, but it carries risk:

- Obtain authorization before forcing any point connected to live equipment.
- Record every force or simulation enabled.
- Review the force table and all simulation flags before startup, and remove them.
- Interlock simulation modes to a commissioning authorization key or permission, so they cannot be enabled during normal operation.

---

### Instrument Calibration Procedures

#### Calibration, Verification, Adjustment, and Trim

- **Calibration verification (check):** Compare the output against the reference at several points and record the errors. No adjustment is made if all points are within tolerance.
- **Adjustment:** Correct the instrument's response when errors exceed tolerance.
- **Sensor trim (smart transmitters):** Aligns the digital process variable to the applied reference input (zero trim and upper/lower sensor trim).
- **Output (DAC) trim:** Aligns the analog 4–20 mA output to a reference milliammeter at 4 mA and 20 mA.
- **Rerange:** Assigns new 4 mA and 20 mA points without applying a reference. It does **not** calibrate the sensor.

A common error is using rerange or a zero trim to "correct" a transmitter without a reference input. Trims must always be performed against a known applied stimulus.

#### General Five-Point Calibration Procedure

1. Record the instrument tag, serial number, range, tolerance, and reference equipment details.
2. Isolate the instrument from the process and safely vent, drain, or depressurize as required.
3. Connect the reference source and reference readout, and allow warm-up and stabilization time.
4. Apply 0%, 25%, 50%, 75%, and 100% of range upward, then 75%, 50%, 25%, and 0% downward.
5. Record the instrument output at each point (**as-found**).
6. Compute the error at each point and compare it with the tolerance.
7. If any point is out of tolerance, adjust (zero, span, trim) and repeat from step 4 to record **as-left** data.
8. Restore the instrument to service, restore damping and range values, and confirm write-protect settings.
9. Apply a calibration label and complete the calibration record.

Error at each point, expressed as a percentage of span for a 4–20 mA output:

$$E_{\%\,span} = \frac{I_{measured} - I_{expected}}{16} \times 100$$

where the expected current for an applied input $P$ is:

$$I_{expected} = 4 + 16\,\frac{P - LRV}{URV - LRV}$$

Hysteresis at a given point is the absolute difference between the upward and downward readings at that point.

**Example**

A pressure transmitter is ranged 0–100 psi with a tolerance of ±0.25% of span. The tolerance expressed in current is $0.0025 \times 16 = \pm 0.04$ mA.

| Applied (psi) | Expected (mA) | As-Found (mA) | As-Found Error (% span) | As-Left (mA) | As-Left Error (% span) |
| --- | --- | --- | --- | --- | --- |
| 0 | 4.000 | 4.080 | +0.500 | 4.005 | +0.031 |
| 25 | 8.000 | 8.090 | +0.563 | 8.004 | +0.025 |
| 50 | 12.000 | 12.100 | +0.625 | 12.002 | +0.013 |
| 75 | 16.000 | 16.110 | +0.688 | 16.000 | 0.000 |
| 100 | 20.000 | 20.120 | +0.750 | 19.996 | -0.025 |

**Output**

```text
As-found result : FAIL (all points exceed +/-0.25% of span)
Action          : Sensor trim (zero and span) and DAC trim performed
As-left result  : PASS (max error 0.031% of span)
```

The as-found data matters even when the instrument passes after adjustment. It documents how the device drifted since the previous calibration, which can indicate a need to evaluate whether earlier process measurements or product quality were affected.

```mermaid
flowchart TD
    A["Connect reference and instrument under test"] --> B["Apply 0, 25, 50, 75, 100 percent up and down"]
    B --> C["Record as-found data"]
    C --> D{"All points within tolerance?"}
    D -->|"Yes"| E["No adjustment, as-left equals as-found"]
    D -->|"No"| F["Adjust: sensor trim, output trim, zero, span"]
    F --> G["Repeat test and record as-left data"]
    G --> H{"Within tolerance?"}
    H -->|"No"| I["Repair or replace instrument"]
    I --> A
    H -->|"Yes"| J["Restore to service and label"]
    E --> J
    J --> K["Complete calibration record and update asset system"]
```

#### Calibration by Instrument Type

| Instrument | Method | Key Considerations |
| --- | --- | --- |
| Pressure / DP transmitter | Hand pump or pressure controller with reference gauge | Mount orientation affects zero; perform zero trim at atmospheric (gauge) or equalized (DP) conditions; allow settle time |
| Temperature (RTD/TC) | Dry-block with reference probe, or electrical simulation | Immersion depth, stabilization, cold-junction compensation, lead-wire resistance (3-wire/4-wire) |
| Temperature transmitter | Electrical simulation with decade box or calibrator | Sensor type, wiring mode, and sensor-break behavior |
| Level (DP) | Static head or simulated pressure | Fluid density, wet/dry leg, zero suppression/elevation |
| Radar/ultrasonic level | Verify against a known distance or a tape measurement | Tank geometry, reference points, echo curve, blocking distance |
| Flow (DP, orifice/venturi) | Calibrate the DP transmitter; verify the primary element dimensions | Square-root extraction location, low-flow cutoff |
| Flow (magnetic) | Electronics verification; factory-calibrated sensor | Full pipe, grounding, conductivity, zero check |
| Flow (Coriolis) | Zero adjustment at no flow; verification diagnostics | Must be zeroed with a full pipe and flow stopped |
| Control valve with positioner | Stroke test with auto-calibration or manual end-point calibration | Travel feedback, hysteresis, deadband, stroke time, fail position |
| Analyzers (gas, pH, conductivity) | Reference gas, buffer, or standard solution | Reference expiry, flow rate, temperature compensation, response time |
| Weighing / load cell | Certified test weights | Mechanical binding, corner loading, tare |
| Switches (pressure, level, temperature) | Ramp the process variable and record the trip and reset points | Setpoint, deadband, contact type |

---

### Loop Check Sheet and Records

A standard loop check sheet captures evidence and approvals for every loop. A typical layout is shown below.

| Field | Entry |
| --- | --- |
| Loop number / tag | PT-1010 |
| Service | Feed header pressure |
| Loop type | AI, 4–20 mA HART |
| I/O address | Rack 1, Slot 4, Ch 2 |
| Range | 0–10 bar |
| Alarms | LL 1.0, L 2.0, H 8.0, HH 9.0 bar |
| Calibration cert. no. | CAL-2026-0451 |
| Test equipment ID | Calibrator MFC-017 (cert. valid until 2027-03) |

| Test Point | Input (mA) | Expected EU | Raw Count | HMI Value | Pass/Fail |
| --- | --- | --- | --- | --- | --- |
| 0% | 4.00 | 0.0 | 0 | 0.0 | Pass |
| 50% | 12.00 | 5.0 | 13824 | 5.0 | Pass |
| 100% | 20.00 | 10.0 | 27648 | 10.0 | Pass |
| Wire break | 0 mA | Fault flag | below fault limit | Bad quality | Pass |

| Verification | Result |
| --- | --- |
| HMI tag, units, and faceplate correct | Pass |
| Alarm setpoints and priorities verified | Pass |
| Trend and historian configured | Pass |
| Interlock/trip action verified (if applicable) | N/A |
| Forces and simulations removed | Yes |

Each sheet carries the tester's name and signature with date, plus witness signatures (commissioning, operations, quality, or client representative as required). Defects found during the check go on a **punch list** with an owner and a retest requirement. Any wiring or configuration change made during the check is marked up on the loop diagram, and the as-built documents are updated.

Calibration records generally contain the asset identification, procedure reference, environmental conditions where relevant, the reference standard's ID and certificate, as-found and as-left data, tolerance, pass/fail result, adjustments made, technician identity, date, and next due date. Calibration intervals vary by criticality, manufacturer stability specifications, regulatory requirements, and historical drift data, so they are set per site policy rather than by a universal rule.

---

### Common Faults and Troubleshooting

| Symptom | Likely Causes | Corrective Action |
| --- | --- | --- |
| PLC reads 0 mA or a wire-break fault | Open circuit, loose termination, blown fuse, no loop power, polarity reversed | Check continuity, terminals, fuses, and loop supply; verify the polarity at the transmitter |
| Reading stuck at a fixed value (e.g., 4 mA or 20 mA) | Transmitter in fixed-current or multidrop mode, device alarm state, simulation active in PLC | Check the HART loop-current mode, device diagnostics, and the PLC simulation flag |
| Reading offset at all points | Transmitter zero shift, PLC scaling limits wrong, wrong LRV/URV | Verify the transmitter range, the PLC scaling constants, and the trim status |
| Reading non-linear or span error | Incorrect span, square-root extraction applied twice or not at all, damaged sensor | Verify the transfer function setting and where extraction occurs; recalibrate |
| Noisy or unstable reading | Poor shield grounding, ground loops, induced interference, loose terminal, excessive damping misconfigured | Verify single-point shield grounding, cable segregation, and isolators; check damping |
| HART communication fails | Loop resistance too low or too high, no 250 Ω equivalent, bad modem connection, wrong polling address | Add or verify loop resistance, check the address and cable |
| Value appears on the wrong HMI tag | Wrong I/O list mapping, wrong channel, tag database error | Verify the I/O list against the physical channel; correct and retest |
| Valve moves in the wrong direction | Positioner action reversed, air-to-open/close mismatch, scaling inverted | Verify the actuator action, the positioner setup, and the output scaling |
| Output current correct but valve does not stroke | No air supply, positioner fault, mechanical binding | Check the supply pressure, positioner status, and mechanical linkage |
| Alarm does not annunciate | Wrong setpoint, deadband or delay too long, alarm disabled, wrong priority | Verify the alarm configuration in PLC and HMI |

---

### Safety and Best Practices

- Obtain work permits and apply isolation or lockout/tagout before opening process connections or working on energized circuits.
- Never exercise trip or shutdown logic without operations approval and a defined process state.
- Use calibrators and test leads rated for the hazardous area classification, and follow intrinsic safety rules when working on intrinsically safe circuits.
- Disconnect electronic modules before insulation resistance testing to avoid damaging them.
- Calibrate or verify instruments **before** the loop check, so wiring and logic faults can be separated from instrument faults.
- Use the same engineering-unit and tag naming across the I/O list, PLC, HMI, and loop diagrams, and correct inconsistencies at the source.
- Document every simulation, force, bypass, and temporary modification, and confirm their removal before startup.
- Retain all test equipment certificates with the records.
- Test failure modes (wire break, power loss, air loss, communication loss) as well as normal operation.
- Preserve as-found data and reconcile all as-built changes in the controlled documents.

**Conclusion**

Loop checks and instrument calibration together establish that every measurement and control point in a PLC system is wired correctly, configured correctly, and accurate before the process starts. Calibration proves the instrument, the loop check proves the whole signal path, and the signed records give operations and maintenance a verified baseline for the life of the plant.

**Related Topics**

- Instrument loop diagrams and ISA-5.1 tagging conventions
- HART device configuration and diagnostics
- Fieldbus device commissioning (PROFIBUS PA, FOUNDATION Fieldbus, IO-Link)
- Site Acceptance Testing and Factory Acceptance Testing procedures
- Interlock, alarm, and cause-and-effect verification
- Safety instrumented function proof testing under IEC 61511
- Control valve and positioner commissioning
- Calibration management systems and asset management
- Measurement uncertainty analysis and TUR calculations
- PLC analog I/O module configuration and diagnostics