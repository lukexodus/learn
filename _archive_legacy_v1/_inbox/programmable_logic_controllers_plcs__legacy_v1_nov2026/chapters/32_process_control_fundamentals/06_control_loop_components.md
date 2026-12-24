## Control Loop Components


### Overview

A **control loop** is a group of devices that work together to keep a process variable (such as temperature, pressure, level, or flow) at a desired value. In a PLC-based system, the PLC executes the control algorithm, and field instruments connect it to the physical process.

There are two basic loop architectures:

- **Open loop (manual or feed-forward only):** the controller output is set without checking the result. A timer-driven heater that runs 10 minutes per cycle is an example.
- **Closed loop (feedback):** the controller measures the result, compares it to the desired value, and adjusts its output to reduce the difference. This is the architecture most process control uses.

**Key Points**

- Every closed loop has five functional roles: **measure**, **transmit**, **compare and decide**, **actuate**, and **process**.
- Each component adds gain, lag (time constant), and sometimes dead time. Together these determine how easily the loop can be tuned.
- A loop is only as good as its weakest component. A poorly sized valve or a noisy sensor cannot be fixed by tuning.
- The PLC contributes its own timing effects: input scan, program scan, output update, and any filtering.

---

### Essential Terminology

| Term | Symbol | Meaning |
| --- | --- | --- |
| Process variable | PV | The measured quantity being controlled (e.g., tank temperature) |
| Setpoint | SP | The desired value of the PV |
| Error | $e$ | The difference between SP and PV: $e = SP - PV$ |
| Controller output | CV or OP | The signal the controller sends to the final control element, usually 0–100% |
| Manipulated variable | MV | The physical quantity the final element changes (e.g., steam flow) |
| Disturbance | D | Any uncontrolled input that pushes the PV away from SP (feed temperature change, load change) |
| Process gain | $K_p$ (process) | Change in PV per unit change in CV at steady state |
| Time constant | $\tau$ | Time for the PV to complete about 63.2% of its change after a step |
| Dead time | $\theta$ | Delay between a change in CV and the first visible response in PV |

> The symbol $K_p$ is also commonly used for PID proportional gain. In this document, *process* gain is written as $K_{proc}$ and *controller* proportional gain as $K_c$ wherever both appear.

---

### Closed-Loop Block Diagram

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="100%" font-family="sans-serif" font-size="12">
<text x="450" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Feedback Control Loop Signal Path (svg_diagram)</text>
<rect x="150" y="45" width="385" height="255" fill="none" stroke="currentColor" stroke-dasharray="6 4" />
<text x="342" y="292" text-anchor="middle" font-size="11" fill="currentColor">PLC CPU and I/O modules</text>
<rect x="20" y="60" width="90" height="60" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="65" y="87" text-anchor="middle" fill="currentColor">Setpoint</text>
<text x="65" y="104" text-anchor="middle" font-size="11" fill="currentColor">(operator/HMI)</text>
<line x1="110" y1="90" x2="152" y2="90" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<circle cx="170" cy="90" r="16" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="170" y="95" text-anchor="middle" font-size="14" fill="currentColor">Σ</text>
<text x="140" y="84" text-anchor="middle" font-size="11" fill="currentColor">+</text>
<text x="183" y="128" text-anchor="middle" font-size="11" fill="currentColor">−</text>
<line x1="186" y1="90" x2="228" y2="90" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="207" y="82" text-anchor="middle" font-size="11" fill="currentColor">e</text>
<rect x="230" y="60" width="140" height="60" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="300" y="87" text-anchor="middle" fill="currentColor">Controller</text>
<text x="300" y="104" text-anchor="middle" font-size="11" fill="currentColor">PID algorithm</text>
<line x1="370" y1="90" x2="408" y2="90" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="389" y="82" text-anchor="middle" font-size="10" fill="currentColor">CV</text>
<rect x="410" y="60" width="110" height="60" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="465" y="87" text-anchor="middle" fill="currentColor">AO module</text>
<text x="465" y="104" text-anchor="middle" font-size="11" fill="currentColor">DAC</text>
<line x1="520" y1="90" x2="558" y2="90" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="539" y="82" text-anchor="middle" font-size="10" fill="currentColor">4-20 mA</text>
<rect x="560" y="60" width="130" height="60" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="625" y="87" text-anchor="middle" fill="currentColor">Final element</text>
<text x="625" y="104" text-anchor="middle" font-size="11" fill="currentColor">positioner + valve</text>
<line x1="690" y1="90" x2="728" y2="90" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="709" y="82" text-anchor="middle" font-size="10" fill="currentColor">MV</text>
<rect x="730" y="60" width="140" height="60" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="800" y="95" text-anchor="middle" fill="currentColor">Process</text>
<text x="800" y="40" text-anchor="middle" font-size="11" fill="currentColor">Disturbances (load, feed, ambient)</text>
<line x1="800" y1="46" x2="800" y2="58" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<polyline points="800,120 800,250 712,250" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="812" y="190" font-size="11" fill="currentColor">PV (physical)</text>
<rect x="560" y="220" width="150" height="60" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="635" y="247" text-anchor="middle" fill="currentColor">Sensor +</text>
<text x="635" y="264" text-anchor="middle" fill="currentColor">transmitter</text>
<line x1="560" y1="250" x2="522" y2="250" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="541" y="242" text-anchor="middle" font-size="10" fill="currentColor">4-20 mA</text>
<rect x="410" y="220" width="110" height="60" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="465" y="247" text-anchor="middle" fill="currentColor">AI module</text>
<text x="465" y="264" text-anchor="middle" font-size="11" fill="currentColor">ADC</text>
<polyline points="410,250 170,250 170,108" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="290" y="242" text-anchor="middle" font-size="11" fill="currentColor">PV (engineering units)</text>
<text x="450" y="325" text-anchor="middle" font-size="11" fill="currentColor">Operator interface (left) | PLC (dashed box) | Field devices (right)</text>
</svg>

---

### Component Summary

| Component | Role in the loop | Typical examples | PLC-side connection |
| --- | --- | --- | --- |
| Process | The physical system being controlled | Tank, heat exchanger, pipe, reactor, conveyor | None (physical) |
| Primary element / sensor | Converts the physical variable into a measurable effect | RTD, thermocouple, orifice plate, strain gauge, radar level sensor | Via transmitter |
| Transmitter | Conditions the sensor signal and sends a standard signal | 2-wire 4–20 mA smart transmitter | Analog input (AI) module or fieldbus |
| Signal transmission | Carries the measurement and command | Twisted shielded pair, fieldbus cable, wireless | Terminals, marshalling |
| Input interface | Digitizes the measurement | AI module with ADC | Rack, slot, channel |
| Controller | Computes the corrective action | PID instruction or function block in the PLC | Program logic |
| Setpoint source | Supplies the target | Operator via HMI, recipe, supervisory or cascade master | Tag in PLC memory |
| Output interface | Converts the controller output to a field signal | AO module with DAC | Analog output (AO) module |
| Final control element | Physically changes the manipulated variable | Control valve, VFD, damper, SSR or SCR heater controller | Via positioner or drive |
| Operator interface | Display, alarms, manual/auto control | HMI, SCADA, trend display | Communications |

---

### Process (Plant)

The process is the physical system whose variable is being controlled. Its behavior defines the control problem. Three dynamic properties matter most:

- **Gain ($K_{proc}$):** how much the PV moves per unit of CV change. A high-gain process responds strongly and needs a lower controller gain.
- **Time constant ($\tau$):** how fast the process responds. Large tanks and heavy thermal masses have large time constants.
- **Dead time ($\theta$):** pure transport delay, such as the time for fluid to travel from a heater to a downstream temperature sensor.

Many self-regulating processes are approximated by a **first-order-plus-dead-time (FOPDT)** model:

$$G(s) = \frac{K_{proc}\,e^{-\theta s}}{\tau s + 1}$$

Some processes do not settle on their own. A tank with a pump-controlled outflow is an **integrating process**: it ramps continuously until inflow equals outflow. It is modeled as:

$$G(s) = \frac{K_i}{s}$$

**Rule of thumb:** the ratio $\theta/\tau$ indicates controllability. A small ratio (well below 0.1) is easy to control, and a ratio near or above 1 is difficult and often needs advanced strategies such as a Smith predictor or feed-forward control. These thresholds are guidelines, not hard limits.

**Typical process behavior by loop type**

| Loop type | Typical character | Notes |
| --- | --- | --- |
| Flow | Fast, self-regulating, noisy | Usually PI control, with derivative avoided |
| Pressure (liquid) | Very fast | Can be unstable if the valve is oversized |
| Pressure (gas) | Fast to moderate | Depends on vessel volume |
| Level | Integrating (slow) | Often averaging level control is wanted rather than tight control |
| Temperature | Slow, with lag and dead time | Sensor lag and thermowell lag add to the loop delay |
| Analytical (pH, concentration) | Slow, with large dead time and nonlinear gain | Often needs gain scheduling or special strategies |

---

### Sensors and Primary Elements

The **sensor** (primary element) reacts to the process variable. The **transmitter** converts that reaction into a standard signal. In some devices both are in one housing and are simply called "the transmitter."

#### Common Sensor Technologies

| Variable | Technologies | Notes |
| --- | --- | --- |
| Temperature | RTD (Pt100), thermocouple (Types J, K, T, and others), thermistor | RTDs give high accuracy and stability. Thermocouples cover wider temperature ranges and respond faster. |
| Pressure | Piezoresistive, capacitive, strain gauge | Gauge, absolute, and differential versions exist |
| Flow | DP across orifice or venturi, magnetic, Coriolis, vortex, turbine, ultrasonic | Magnetic needs a conductive liquid. Coriolis measures mass flow directly. |
| Level | DP (hydrostatic), radar, ultrasonic, guided wave, float, capacitance | Radar is unaffected by most vapors. DP is simple and common. |
| Analytical | pH, conductivity, dissolved oxygen, turbidity | Require calibration and cleaning schedules |
| Speed and position | Encoder, proximity sensor, LVDT, potentiometer | Often connect to high-speed counter or position modules |

#### Sensor Performance Terms

| Term | Definition |
| --- | --- |
| Range | The span of values the instrument is calibrated to measure (e.g., 0–10 bar) |
| Accuracy | Maximum expected deviation from the true value, usually as a % of span or reading |
| Repeatability | Ability to give the same reading under the same conditions |
| Resolution | Smallest detectable change |
| Response time | Time to reach a given fraction of a step change. This adds lag to the loop. |
| Drift | Slow change in output over time at constant input |
| Turndown | Ratio of maximum to minimum usable measurement |

**Key Points**

- Sensor lag adds directly to the loop's total lag. A thermowell can add significant delay to a temperature measurement.
- Place the sensor where the measurement is representative but not so far downstream that transport delay becomes large.
- Control cannot be better than measurement quality. A sensor with ±2% error cannot hold a variable to ±0.5%.

---

### Transmitters

A transmitter converts the raw sensor effect (resistance, millivolts, capacitance change) into a standardized output suitable for transmission over distance.

#### Functions

- Signal conditioning, amplification, and linearization
- Cold-junction compensation (thermocouples) and lead-wire compensation (RTDs)
- Range and span configuration
- Damping (output filtering)
- Diagnostics and failure signaling
- Digital communication (HART, fieldbus) for configuration and secondary variables

#### Wiring Types

| Type | Power | Signal | Notes |
| --- | --- | --- | --- |
| 2-wire loop-powered | Supplied through the signal pair | 4–20 mA | Most common. The PLC AI module or a separate supply provides loop power. |
| 3-wire | Separate power common | 4–20 mA or voltage | Shares a common between power and signal |
| 4-wire | Separate power pair | 4–20 mA or other | Used for devices with higher power needs, such as some analyzers |

#### Standard Analog Signal Comparison

| Signal | Advantages | Limitations |
| --- | --- | --- |
| 4–20 mA | Live zero (4 mA = 0%) detects wire break. Current signal is insensitive to cable resistance within limits. Suits long runs. | Needs loop power budget calculation |
| 0–10 V or 1–5 V | Simple, easy to measure | Voltage drop and noise pickup over distance. A broken wire can look like 0 V, which may also be a valid reading. |
| Digital (HART, fieldbus) | Multiple variables, remote diagnostics, high accuracy | Added engineering and configuration complexity |

A 250 Ω precision resistor converts 4–20 mA to 1–5 V by Ohm's law:

$$V = I \cdot R$$

At 4 mA, $V = 0.004 \times 250 = 1\ \text{V}$. At 20 mA, $V = 0.020 \times 250 = 5\ \text{V}$.

#### Fail-Safe Signaling

Many smart transmitters drive the output outside the normal range to signal an internal fault. The NAMUR NE43 recommendation uses roughly 3.6 mA or below, and 21 mA or above, for failure indication, with a valid measuring range of about 3.8 to 20.5 mA. The PLC program should detect these out-of-range values and treat the PV as bad quality rather than as a real measurement.

---

### Signal Transmission

Signal transmission carries the measurement from the field to the PLC and the command from the PLC back to the field. Quality of this path directly affects measurement and control quality.

- **Cable selection:** twisted, shielded pairs for analog signals reduce noise pickup.
- **Shielding and grounding:** shields are typically grounded at one end (the control system end) to avoid ground loops. The project standard governs.
- **Segregation:** analog signal cables should be routed away from power cables, VFD output cables, and contactor wiring.
- **Isolation:** galvanic isolators or isolated input modules prevent ground-loop currents and protect the PLC.
- **Intrinsic safety barriers:** needed for devices in hazardous areas.
- **Fieldbus and industrial Ethernet:** replace individual analog pairs with digital networks (such as PROFIBUS PA, FOUNDATION Fieldbus, or Ethernet-based IO) where a project's architecture calls for them.

---

### PLC Input Interface (Analog Input Module)

The AI module digitizes the incoming current or voltage with an **analog-to-digital converter (ADC)**.

#### Resolution

For an ADC with $n$ bits across a span $S$:

$$\text{resolution} = \frac{S}{2^n}$$

For a 12-bit converter across a 16 mA span (4–20 mA):

$$\frac{16\ \text{mA}}{4096} \approx 3.9\ \mu\text{A}$$

That is about 0.024% of span. Actual usable resolution depends on the module's effective bits, noise, and filtering, so the module datasheet governs.

#### Scaling Raw Counts to Engineering Units

$$EU = EU_{min} + \frac{raw - raw_{min}}{raw_{max} - raw_{min}}\left(EU_{max} - EU_{min}\right)$$

The values $raw_{min}$ and $raw_{max}$ are the counts at 4 mA and 20 mA. They differ by manufacturer, module model, and configuration. *Verify against the module manual.*

#### Other Input Considerations

| Feature | Purpose |
| --- | --- |
| Input filtering | Averages or low-pass filters the signal to reduce noise. It also adds lag. |
| Update rate | Time per channel per conversion. Multiplexed modules scan channels in sequence. |
| Range fault detection | Flags open wire, under-range, and over-range conditions |
| Channel isolation | Protects against ground loops and common-mode voltage |
| Thermocouple and RTD modules | Handle linearization and cold-junction compensation internally |

---

### Controller

The controller compares PV to SP and calculates an output that drives the error toward zero. In a PLC, the controller is a program element: a vendor PID instruction, a function block from a library, or custom logic.

Examples of vendor implementations include Rockwell's PIDE, Siemens PID_Compact, and CODESYS PID library blocks. Names, parameters, and algorithm details differ between vendors and versions.

#### PID Algorithm

The standard (ISA) form of the PID algorithm is:

$$u(t) = K_c\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\frac{de(t)}{dt}\right]$$

| Term | Parameter | Effect |
| --- | --- | --- |
| Proportional | Gain $K_c$ | Output proportional to current error. Higher gain gives faster response but less stability. |
| Integral | Integral time $T_i$ (seconds per repeat) | Removes steady-state offset by accumulating error over time. A smaller $T_i$ gives stronger integral action. |
| Derivative | Derivative time $T_d$ | Responds to the rate of change, adding damping. Amplifies noise. |

Some vendors use proportional band (%) instead of gain, repeats per minute instead of integral time, or a parallel form with independent gains. Always confirm the form in the vendor manual before entering tuning values.

#### Controller Modes

| Mode | Description |
| --- | --- |
| Manual | The operator sets the output directly. |
| Automatic | The PID algorithm computes the output from local SP. |
| Cascade | The SP comes from another (master) controller's output. |
| Remote or supervisory | The SP comes from a higher-level system. |

#### Controller Action

Controller action determines the sign of the response:

- **Reverse acting:** output *decreases* as PV *increases*. Typical for heating loops.
- **Direct acting:** output *increases* as PV *increases*. Typical for cooling loops and for level loops that control an outlet valve.

Naming conventions for "direct" and "reverse" differ between vendors, and the correct choice also depends on the valve's failure and action settings. Always confirm the action by testing in manual mode before enabling automatic control.

| Loop | Final element | Action needed (typical) |
| --- | --- | --- |
| Tank heating with steam valve (air-to-open) | Open valve raises temperature | Reverse acting |
| Cooling water valve (air-to-open) | Open valve lowers temperature | Direct acting |
| Level control by outlet valve (air-to-open) | Open valve lowers level | Direct acting |
| Level control by inlet valve (air-to-open) | Open valve raises level | Reverse acting |

#### Practical PID Features

- **Anti-windup:** stops the integral term from growing while the output is saturated at its limit.
- **Bumpless transfer:** adjusts internal states when switching between manual and automatic so the output does not jump.
- **Derivative on measurement:** avoids a large output spike when the setpoint changes.
- **Derivative filter:** limits high-frequency noise amplification.
- **Output limits and rate limits:** protect the final element and the process.
- **Deadband and gap action:** reduce actuator wear on noisy measurements (at the cost of precision).

#### PLC Execution Timing

The controller executes in the PLC scan. For discrete PID calculations, the sample time $T_s$ must match the actual execution period. Run PID blocks in a periodic (cyclic) task, or use a vendor block that measures its own execution interval, so that integral and derivative terms are correct.

```mermaid
flowchart LR
    A["Read inputs: AI module raw counts"] --> B["Scale to engineering units"]
    B --> C["Filter and validate PV"]
    C --> D["PID algorithm"]
    D --> E["Limit output and apply mode logic"]
    E --> F["Scale to AO counts"]
    F --> G["Write outputs: AO module"]
    G --> H["Communications and HMI update"]
    H --> A
```

**Rule of thumb:** a sample period of roughly one tenth or less of the dominant process time constant (or dead time, whichever is smaller) is commonly recommended. Flow loops often run at 0.1 to 1 s, and temperature loops at 1 to 5 s. These values are typical starting points and depend on the process.

#### Structured Text PID Example

The following IEC 61131-3 function block implements a PID with derivative on measurement, derivative filtering, conditional-integration anti-windup, direct/reverse action, and bumpless manual-to-auto tracking.

**Example**

```st
FUNCTION_BLOCK FB_PID
VAR_INPUT
    PV        : REAL;
    SP        : REAL;
    Kc        : REAL := 1.0;     // Controller gain
    Ti        : REAL := 30.0;    // Integral time, s (0 = integral disabled)
    Td        : REAL := 0.0;     // Derivative time, s
    N         : REAL := 10.0;    // Derivative filter factor (Tf = Td / N)
    OutMin    : REAL := 0.0;
    OutMax    : REAL := 100.0;
    DirectAct : BOOL := FALSE;   // FALSE = reverse acting (typical for heating)
    Auto      : BOOL := TRUE;
    ManOut    : REAL := 0.0;
    Ts        : REAL := 0.1;     // Must equal the real execution period, s
END_VAR
VAR_OUTPUT
    Out : REAL;
END_VAR
VAR
    e, pTerm, iTerm, dTerm, iNew, uTry, tf, sgn, pvPrev : REAL;
    first : BOOL := TRUE;
END_VAR

IF first THEN
    pvPrev := PV;
    first  := FALSE;
END_IF;

IF DirectAct THEN sgn := -1.0; ELSE sgn := 1.0; END_IF;

e     := sgn * (SP - PV);
pTerm := Kc * e;

// Derivative on measurement with first-order filter
IF Td > 0.0 AND N > 0.0 THEN
    tf    := Td / N;
    dTerm := (tf / (tf + Ts)) * dTerm
             - sgn * (Kc * Td / (tf + Ts)) * (PV - pvPrev);
ELSE
    dTerm := 0.0;
END_IF;
pvPrev := PV;

IF NOT Auto THEN
    // Manual: follow operator output, back-calculate integral for bumpless transfer
    Out   := LIMIT(OutMin, ManOut, OutMax);
    iTerm := Out - pTerm - dTerm;
ELSE
    // If Ti = 0 the integral term holds its last value and acts as a fixed bias
    IF Ti > 0.0 THEN
        iNew := iTerm + Kc * Ts / Ti * e;
    ELSE
        iNew := iTerm;
    END_IF;
    uTry := pTerm + iNew + dTerm;

    // Conditional integration (anti-windup): integrate only if the output is
    // within limits or the error is driving it back toward the limits
    IF (uTry >= OutMin AND uTry <= OutMax)
       OR (uTry > OutMax AND e < 0.0)
       OR (uTry < OutMin AND e > 0.0) THEN
        iTerm := iNew;
    END_IF;

    Out := LIMIT(OutMin, pTerm + iTerm + dTerm, OutMax);
END_IF;
END_FUNCTION_BLOCK
```

Typical use for a heating loop:

```st
TC101_PID(PV := TT101_Temp_C, SP := TC101_SP, Kc := 2.0, Ti := 30.0,
          Td := 0.0, DirectAct := FALSE, Auto := TC101_Auto,
          ManOut := TC101_ManOut, Ts := 1.0);   // Task period = 1 s
TV101_Cmd_Pct := TC101_PID.Out;
```

**Worked Calculation (PI, first two scans)**

Given: $K_c = 2$, $T_i = 30\ \text{s}$, $T_s = 1\ \text{s}$, integral term starts at 0, reverse acting. Scan 1 error is $e = 8$. Scan 2 error is $e = 7.5$.

Scan 1:

$$P = 2 \times 8 = 16$$



$$\Delta I = \frac{2 \times 1}{30} \times 8 = 0.533$$



$$u = 16 + 0.533 = 16.53\%$$

Scan 2:

$$P = 2 \times 7.5 = 15$$



$$I = 0.533 + \frac{2 \times 1}{30} \times 7.5 = 1.033$$



$$u = 15 + 1.033 = 16.03\%$$

**Output**

| Scan | Error | P term | I term | Output |
| --- | --- | --- | --- | --- |
| 1 | 8.0 | 16.00 | 0.533 | 16.53% |
| 2 | 7.5 | 15.00 | 1.033 | 16.03% |

---

### PLC Output Interface (Analog Output Module)

The AO module converts the controller's digital output into a 4–20 mA (or voltage) signal using a **digital-to-analog converter (DAC)**.

$$counts = counts_{min} + \frac{CV}{100}\left(counts_{max} - counts_{min}\right)$$

Points to check:

- **Output range:** confirm it is configured as 4–20 mA, not 0–20 mA or voltage.
- **Compliance voltage and maximum load:** the module can drive only a limited total loop resistance. Positioner input resistance plus cable resistance must remain within the module's limit.
- **Output on fault or program stop:** modules can be configured to hold the last value, go to a fixed value, or go to zero. This must match the process's safe state.
- **Wire-break detection:** some modules diagnose open output loops.

---

### Final Control Elements

The **final control element** converts the controller's command into a physical change in the manipulated variable. It is often the least linear and slowest component in the loop.

#### Types

| Element | Manipulated variable | Notes |
| --- | --- | --- |
| Control valve (globe, ball, butterfly, rotary) | Fluid flow | Most common final element |
| Variable frequency drive (VFD) | Motor speed, hence pump or fan flow | Energy efficient. Speed reference is 4–20 mA or a fieldbus value. |
| Damper or louver | Air flow | Often slow and nonlinear |
| SSR or SCR power controller | Electrical power to heaters | Fast, with time-proportional or phase-angle control |
| Metering pump | Dosing rate | Stroke length or speed control |

#### Control Valve Assembly

A control valve consists of the **valve body and trim**, the **actuator**, and usually a **positioner**.

| Part | Function |
| --- | --- |
| Body and trim | Creates a variable restriction. Trim shape sets the flow characteristic. |
| Actuator (pneumatic diaphragm, piston, electric, hydraulic) | Provides force to move the stem or shaft |
| Positioner | Compares commanded position to actual position and corrects the air supply to the actuator. Reduces the effect of friction (stiction) and supply pressure changes. |
| Accessories | Limit switches, solenoids, volume boosters, position transmitters |

#### Fail-Safe Action

When air or signal is lost, the valve moves to a defined position by spring action:

| Description | On loss of signal or air | Typical use |
| --- | --- | --- |
| Air-to-open (fail closed) | Valve closes | Fuel, steam to a process where a closed valve is safe |
| Air-to-close (fail open) | Valve opens | Cooling water, where an open valve is safe |
| Fail in last position | Valve holds | Special cases only |

The fail-safe choice is a process safety decision. It is recorded in the instrument index, the datasheet, and the loop diagram.

#### Valve Flow Characteristics

The **inherent characteristic** relates valve opening $x$ (0 to 1) to flow capacity at constant pressure drop.

| Characteristic | Relationship | Behavior |
| --- | --- | --- |
| Linear | $\dfrac{C_v}{C_{v,max}} = x$ | Equal change in flow for equal change in opening |
| Equal percentage | $\dfrac{C_v}{C_{v,max}} = R^{(x-1)}$ | Equal *percentage* change in flow per unit opening. $R$ is the rangeability. |
| Quick opening | Large flow at small opening | Used for on/off style service |

For equal percentage with $R = 50$ at 50% opening:

$$\frac{C_v}{C_{v,max}} = 50^{-0.5} \approx 0.141$$

So at half-open, the valve passes only about 14% of its maximum capacity.

The **installed characteristic** differs from the inherent one because the valve's pressure drop changes with flow as line losses vary. Equal-percentage trim is often chosen where the valve takes a small share of the system pressure drop, because the installed behavior then approaches linear.

#### Valve Sizing

For liquids under non-choked flow, the flow coefficient is:

$$C_v = Q\sqrt{\frac{SG}{\Delta P}}$$

where $Q$ is flow in US gpm, $SG$ is specific gravity, and $\Delta P$ is the pressure drop across the valve in psi.

**Example**

Water ($SG = 1.0$) at a maximum flow of 100 gpm with 25 psi available across the valve:

$$C_v = 100\sqrt{\frac{1.0}{25}} = 20$$

A valve is then selected with a rated $C_v$ comfortably above 20, so that it operates at a moderate opening at normal flow and has capacity margin at maximum flow. Typical practice avoids operating a control valve below roughly 10–20% or above roughly 80–90% of its travel, but the actual guidance depends on valve type and the project standard. Real sizing must also consider cavitation, flashing, noise, and choked flow using the manufacturer's sizing software and the applicable standard.

**Key Points**

- An oversized valve causes poor control. It operates near the closed position, where small stem movements cause large flow changes (high effective gain).
- Stiction (sticking friction) and backlash produce **limit cycles**: the valve sticks, the integral term winds up, and the valve then jumps. A positioner and well-maintained packing reduce this.
- Valve speed is part of the loop dynamics. Slow actuators add lag.

---

### Operator Interface and Alarms

The operator interface (HMI or SCADA) links people to the loop.

| Function | Typical implementation |
| --- | --- |
| Display PV, SP, and CV | Faceplate showing numeric values and bar graphs |
| Mode selection | Manual/auto/cascade buttons |
| Setpoint entry | Numeric entry with range limits |
| Alarms | High, high-high, low, low-low, deviation, rate-of-change, bad quality |
| Trending | Real-time and historical plots of PV, SP, and CV |
| Tuning access | Restricted parameter pages for engineers |

**Alarm good practice:**

- Use alarm deadbands and on-delay timers to avoid chattering.
- Alarm on *deviation* (PV differs from SP by more than a threshold) in addition to absolute limits.
- Alarm on bad signal quality so that a failed sensor is not silently used for control.

---

### Component Contributions to Loop Dynamics

Each component adds to the total gain and delay seen by the controller.

| Source | Contribution | Typical effect |
| --- | --- | --- |
| Sensor and thermowell | Lag | Slows temperature response |
| Transmitter damping | Lag | Reduces noise but slows the PV |
| AI module filter | Lag | Reduces noise but slows the PV |
| PLC scan and task period | Delay up to one period (on average about half the sample period for sampled data) | Matters for fast loops |
| AO update and positioner | Small lag | Usually small relative to process lag |
| Actuator stroking time | Lag | Can dominate fast flow and pressure loops |
| Process transport | Dead time | Hard to compensate and limits achievable performance |
| Valve and process nonlinearity | Gain varies with operating point | May require gain scheduling or different trim |

The controller sees only the *total* effect. Time spent reducing unnecessary lag in the measurement and final element (for example, a faster sensor, less damping, or a better positioner) often improves control more than tuning changes.

---

### Example Loops

#### Flow Loop (FIC-101)

| Item | Selection |
| --- | --- |
| Sensor and transmitter | Magnetic flow meter, 4–20 mA |
| AI module | 4–20 mA, filter set to a short time |
| Controller | PI, fast sample time, reverse or direct per valve action |
| Final element | Control valve with positioner |
| Notes | The process is fast, so stroking speed and measurement noise dominate. Derivative action is usually omitted. |

#### Level Loop (LIC-102)

| Item | Selection |
| --- | --- |
| Sensor and transmitter | Radar level transmitter, 4–20 mA HART |
| Controller | P or PI. Gentle tuning when surge capacity is wanted. |
| Final element | Outlet control valve or VFD-driven pump |
| Notes | The process is integrating. Tight tuning can pass flow disturbances downstream, so averaging level control is often preferred. |

#### Temperature Loop (TIC-103)

| Item | Selection |
| --- | --- |
| Sensor and transmitter | Pt100 RTD in thermowell with head-mounted transmitter |
| Controller | PID with moderate derivative and a filter |
| Final element | Steam control valve with positioner, or SCR for electric heating |
| Notes | The process has significant lag and dead time. Thermowell response and sensor position strongly affect achievable performance. |

---

### Extended Control Structures Built from the Same Components

| Structure | Description | Additional components |
| --- | --- | --- |
| Cascade | A master controller sets the SP of a faster slave controller. | A second measurement and controller in the inner loop |
| Feed-forward | Measures a disturbance and adjusts the output before the PV is affected. | Disturbance sensor and compensation logic |
| Ratio control | Maintains a ratio between two flows. | Wild-flow measurement and ratio multiplier |
| Split-range | One controller output drives two valves over different portions of its range. | Two final elements and range scaling |
| Override or selector | Selects between several controllers' outputs for constraint handling. | High/low selector logic |

---

### Diagnostics and Common Failure Modes

| Symptom | Possible component cause |
| --- | --- |
| PV frozen or reading constant | Sensor failure, transmitter fault, broken wire, module channel failure |
| PV noisy | Poor shielding, ground loop, wrong filter setting, process turbulence |
| PV reads wrong value | Incorrect range or scaling, calibration drift, wrong sensor type setting |
| Output at 100% or 0% and PV does not respond | Saturated valve, closed manual isolation valve, wrong controller action |
| Loop oscillates with steady amplitude | Gain too high, valve stiction or backlash, excessive dead time |
| Slow return to setpoint | Gain too low, integral too weak, valve undersized or sticking |
| Valve does not follow output | Positioner fault, air supply problem, mechanical binding |
| Output "jumps" on mode change | No bumpless transfer in the PID configuration |
| Loop acts opposite to expectation | Wrong direct/reverse setting, or valve action mismatch |

**Basic troubleshooting approach:**

1. Check the PV against an independent reading (local gauge or calibrator).
2. Put the controller in manual and step the output to observe the process response.
3. Confirm the valve or drive moves as commanded and in the correct direction.
4. Verify the scaling, ranges, and fail-safe settings against the loop documentation.
5. Only after the hardware and signals are verified, review the tuning.

---

### Common Mistakes

- Tuning around a hardware problem such as a stuck valve, an oversized valve, or an unstable measurement.
- Setting the wrong controller action (direct vs. reverse) for the valve's air-to-open or air-to-close configuration.
- Running the PID in a non-periodic task, so the effective sample time varies and the integral and derivative terms are wrong.
- Not handling bad PV quality, so the controller acts on a failed signal.
- Ignoring anti-windup, which causes large overshoot after saturation.
- Using derivative action on a noisy measurement without filtering.
- Not documenting the fail-safe position and scaling, which makes commissioning and maintenance error-prone.
- Mixing up vendor PID parameter forms (gain vs. proportional band, minutes vs. seconds).

---

**Conclusion**

A control loop works because each component does its part: the sensor and transmitter turn a physical variable into a signal, the PLC input module digitizes it, the controller computes a correction, the output module and final element turn that correction into physical action, and the process responds. Each stage contributes gain, lag, and possible failure modes. Understanding these components, and how they combine into the dynamics the controller sees, is the basis for specifying, commissioning, tuning, and troubleshooting PLC-based loops reliably.

**Related Topics**

- PID tuning methods (Ziegler–Nichols, Cohen–Coon, lambda tuning, auto-tuning)
- Process dynamics and modeling (step-response testing, FOPDT identification)
- Control valve sizing, trim selection, and installed characteristics
- Smart instrumentation, HART communication, and fieldbus devices
- Analog signal conditioning, scaling, and filtering in PLCs
- Cascade, feed-forward, ratio, and split-range control
- Anti-windup and bumpless transfer techniques
- Loop performance monitoring and valve stiction detection
- PLC scan cycle and periodic task design for control
- Alarm management and operator interface design
- Safety instrumented systems versus basic process control systems