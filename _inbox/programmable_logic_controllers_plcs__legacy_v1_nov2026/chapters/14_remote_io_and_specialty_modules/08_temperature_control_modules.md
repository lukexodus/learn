## Temperature Control Modules


### Overview

A **temperature control module** is a PLC technology module that measures temperature with a sensor (thermocouple, RTD, or thermistor), runs a closed-loop control algorithm (usually PID), and drives a heating or cooling output (a relay, solid-state relay, SCR power controller, or analog signal). It performs the measurement, linearization, cold-junction compensation, control calculation, and output timing in the module itself, at a fixed update rate independent of the PLC scan.

A plain analog input module plus PLC-side PID can also control temperature. Dedicated modules add specialized sensor inputs, built-in autotuning, time-proportioning outputs, alarm functions, and sensor diagnostics, and they keep controlling if the PLC stops, depending on configuration.

**Key Points**

- A temperature control module combines **sensor input conditioning**, a **PID controller**, and **output drivers** in one unit, typically with 2 to 8 loops per module.
- Thermocouples need **cold-junction compensation (CJC)**; RTDs need excitation current and lead-wire compensation (2-, 3-, or 4-wire).
- Heating loops usually use **time-proportioned** (slow PWM) outputs to switching devices, or phase-angle or burst-fire control with SCR power controllers.
- **Autotuning** estimates PID parameters from the process response, but results must be reviewed.
- **Sensor-break detection**, over-temperature alarms, and an independent hardware limit controller are essential for safety.
- Behavior, limits, parameter names, data formats, and terminology vary by vendor, firmware, and engineering-software version. Always verify against the device manual.

### Temperature Control Fundamentals

A thermal process has a heat source, a thermal mass, a sensor, and heat losses. Most are well approximated by a **first-order plus dead time (FOPDT)** model:

$$G(s) = \frac{K\,e^{-\theta s}}{\tau s + 1}$$

- $K$ is the process gain (°C of rise per % output).
- $\tau$ is the time constant (how fast the process responds).
- $\theta$ is the dead time (transport delay or sensor lag before any response appears).

The ratio $\theta / \tau$ indicates how hard the loop is to control. A larger ratio means more dead time relative to the process speed, so PID gains must be more conservative.

**Example**

An oven heated at 100% output rises 200 °C above ambient in steady state, so $K = 2.0\ \text{°C/\%}$. After a step in output, nothing is seen for 10 s ($\theta = 10$ s), and the temperature reaches 63% of its final rise after another 120 s ($\tau = 120$ s). The ratio is $\theta/\tau \approx 0.08$, which is easy to control.

(svg_diagram) Closed-loop temperature control structure:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 280" width="900" height="280" role="img">
<title>Temperature Control Loop (svg_diagram)</title>
<rect x="0" y="0" width="900" height="280" fill="#ffffff" />
<text x="450" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Temperature Control Loop (svg_diagram)</text>
<text x="40" y="128" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Setpoint</text>
<line x1="70" y1="135" x2="130" y2="135" stroke="#111111" stroke-width="2" />
<circle cx="145" cy="135" r="15" fill="#ffffff" stroke="#111111" stroke-width="2" />
<text x="145" y="140" font-family="Arial, sans-serif" font-size="16" text-anchor="middle" fill="#111111">+</text>
<line x1="160" y1="135" x2="210" y2="135" stroke="#111111" stroke-width="2" />
<rect x="210" y="105" width="130" height="60" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="275" y="131" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">PID controller</text>
<text x="275" y="149" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">in the module</text>
<line x1="340" y1="135" x2="390" y2="135" stroke="#111111" stroke-width="2" />
<rect x="390" y="105" width="130" height="60" rx="6" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="455" y="131" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Output driver</text>
<text x="455" y="149" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">SSR / SCR / analog</text>
<line x1="520" y1="135" x2="570" y2="135" stroke="#111111" stroke-width="2" />
<rect x="570" y="105" width="130" height="60" rx="6" fill="#fee2e2" stroke="#991b1b" stroke-width="2" />
<text x="635" y="131" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Heater and</text>
<text x="635" y="149" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">thermal process</text>
<line x1="700" y1="135" x2="760" y2="135" stroke="#111111" stroke-width="2" />
<text x="800" y="128" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Temperature</text>
<line x1="730" y1="135" x2="730" y2="220" stroke="#111111" stroke-width="2" />
<rect x="590" y="195" width="140" height="50" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="660" y="218" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Sensor input</text>
<text x="660" y="234" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">TC / RTD, CJC</text>
<line x1="590" y1="220" x2="145" y2="220" stroke="#111111" stroke-width="2" />
<line x1="145" y1="220" x2="145" y2="150" stroke="#111111" stroke-width="2" />
<text x="360" y="212" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Process value (PV)</text>
</svg>

### Temperature Sensors

#### Thermocouples (TC)

A thermocouple generates a small voltage (the Seebeck effect) from the temperature difference between the measuring junction and the reference (cold) junction. The module must know the cold-junction temperature to calculate the absolute temperature.

| Type | Typical range (approx.) | Notes |
| --- | --- | --- |
| J (iron/constantan) | -210 to 760 °C | Common, limited high-temperature life, iron oxidizes |
| K (chromel/alumel) | -270 to 1260 °C | General-purpose, most common |
| T (copper/constantan) | -270 to 370 °C | Good at low temperatures |
| E (chromel/constantan) | -270 to 870 °C | Highest output per degree among common types |
| N (nicrosil/nisil) | -270 to 1300 °C | Better stability than K at high temperature |
| R, S (platinum/rhodium) | -50 to 1600 °C | High temperature, low output, expensive |
| B (platinum/rhodium) | 0 to 1700 °C | Very high temperature, poor below about 50 °C |

Ranges vary by wire gauge and standard, so check the sensor data sheet and the module's supported types.

**Cold-junction compensation:** the module measures the temperature at its terminals (with an internal sensor) and adds the equivalent thermoelectric voltage:

$$V_{TC,total} = V_{measured} + V_{CJC}(T_{cj})$$

The temperature is then found from the thermocouple table or polynomial for that type. Errors occur when the terminal block is not at a uniform temperature, for example from nearby heat sources or drafts. Use the module's own terminal block, and avoid unnecessary connectors or non-thermocouple wire in the path.

**Example**

A type K thermocouple produces 8.138 mV when the measuring junction is at 200 °C and the reference junction is at 0 °C. If the cold junction is at 25 °C (about 1.000 mV for type K), the module measures roughly $8.138 - 1.000 = 7.138\ \text{mV}$ and adds back 1.000 mV to recover 8.138 mV, giving 200 °C. Values are approximate and come from the standard tables.

**Thermocouple wiring rules**

- Use matching **thermocouple extension or compensating cable** all the way to the module, because copper wire adds extra junctions and errors.
- Observe polarity (the red lead is usually negative in ANSI color coding, which differs from IEC color codes).
- Grounded, ungrounded, and exposed junction types differ in response speed and noise immunity. Ungrounded junctions are better when ground loops are a concern.

#### RTDs (Resistance Temperature Detectors)

An RTD is a precision resistor whose resistance changes nearly linearly with temperature. The common Pt100 has 100 Ω at 0 °C, and Pt1000 has 1000 Ω.

For platinum with the standard coefficient $\alpha = 0.00385\ \Omega/\Omega/°C$ and temperatures at or above 0 °C, the Callendar–Van Dusen equation is:

$$R(T) = R_0\left(1 + A\,T + B\,T^2\right)$$

with $A = 3.9083 \times 10^{-3}\ °C^{-1}$ and $B = -5.775 \times 10^{-7}\ °C^{-2}$ (IEC 60751). Below 0 °C an additional term applies.

**Example**

A Pt100 at 100 °C:

$$R = 100\left(1 + 3.9083\times10^{-3}\cdot100 - 5.775\times10^{-7}\cdot100^2\right) = 100\left(1 + 0.39083 - 0.005775\right) = 138.51\ \Omega$$

| Wiring | Lead-resistance handling | Use |
| --- | --- | --- |
| 2-wire | None; lead resistance adds directly to the reading | Short runs, low accuracy |
| 3-wire | Compensates when the two measuring leads have equal resistance | Standard industrial |
| 4-wire | Fully eliminates lead resistance | Highest accuracy, labs, calibration |

**Example: Lead Resistance Error**

Two-wire Pt100 with 2 Ω per lead, so 4 Ω total added. The sensitivity of a Pt100 near 0 °C is about $0.385\ \Omega/°C$.

$$\Delta T \approx \frac{4}{0.385} \approx 10.4\ °C$$

The reading is about 10 °C too high. With 3-wire connection and matched leads, this error is largely cancelled.

RTD excitation current is kept small (often about 0.1 to 1 mA) to limit **self-heating**, which raises the sensor temperature above the true value:

$$\Delta T_{self} = \frac{I^2 R}{\delta}$$

where $\delta$ is the dissipation constant (mW/°C) of the RTD in its environment.

#### Thermistors and Other Inputs

- **NTC thermistors** have a large, nonlinear negative resistance change, useful for narrow ranges. Modules supporting them need the curve parameters (for example Steinhart–Hart coefficients).
- **Linear analog inputs** (4–20 mA, 0–10 V) from temperature transmitters, pyrometers, or infrared sensors are handled as scaled analog inputs.
- **Digital sensors and IO-Link** temperature sensors send values over a network and bypass the module's analog front end.

### Temperature Control Module Architecture

| Block | Function |
| --- | --- |
| Sensor input channels | Multiplexed or dedicated inputs for TC, RTD, voltage, or current |
| CJC sensor and terminal block | Measures terminal temperature for thermocouple compensation |
| ADC | Typically 16 to 24 bit with a mains-frequency (50/60 Hz) rejection filter |
| Linearization | Converts the signal to temperature using stored tables or polynomials |
| PID controller engine | Computes the output, per loop, at a fixed sample time |
| Autotune function | Identifies the process and proposes PID parameters |
| Setpoint manager | Setpoint ramp, remote setpoint, and multiple setpoint memories |
| Output stage | Relay, SSR drive (DC pulse), analog voltage or current, or triac/SCR drive |
| Alarm manager | High, low, deviation, band, and rate-of-change alarms |
| Backplane or fieldbus interface | Process data and parameter access with the PLC |
| Non-volatile memory | Stores parameters and tuning |

Controller sample time is usually between 100 ms and 500 ms for thermal loops, because heating processes are slow. Faster sampling rarely improves control, but can add noise.

### Control Algorithms

#### PID Control

The parallel (ideal) PID form is:

$$u(t) = K_p\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\,\frac{de(t)}{dt}\right]$$

where $e = SP - PV$ is the error, $K_p$ is proportional gain, $T_i$ is integral time, and $T_d$ is derivative time. Many temperature controllers express proportional action as a **proportional band** in percent or engineering units:

$$PB\,[\%] = \frac{100}{K_p}$$

A smaller proportional band means higher gain. Controller parameter conventions vary (ISA, parallel, series, or vendor-specific), so entered values cannot be transferred between products without checking the algorithm form.

| Term | Effect | Too much |
| --- | --- | --- |
| Proportional | Responds to present error | Oscillation |
| Integral | Removes steady-state offset | Overshoot, windup, slow oscillation |
| Derivative | Anticipates change, adds damping | Noise amplification, output jitter |

**Practical notes for thermal loops**

- **Derivative on measurement** (not on error) avoids output spikes when the setpoint changes.
- **Anti-windup** limits the integral term while the output is saturated, which reduces overshoot after long heat-up periods.
- Thermal processes with large dead time may need smaller gain and longer integral time.
- Heating-only systems cannot actively cool, so overshoot decays only through natural heat loss. Tuning should avoid overshoot more strictly than a bidirectional loop.

#### On/Off and Hysteresis Control

An on/off controller switches the output when the temperature crosses the setpoint, with a **hysteresis** band to prevent rapid cycling:

- Output ON when $PV < SP - \frac{H}{2}$
- Output OFF when $PV > SP + \frac{H}{2}$

It is simple and suited to loose control, such as water baths and slow ovens, but it always cycles around the setpoint and wears mechanical contactors quickly.

**Example**

A setpoint of 60 °C and hysteresis of 2 °C gives ON below 59 °C and OFF above 61 °C. A heater that heats at 1 °C/min and cools at 0.5 °C/min cycles with a period of $\frac{2}{1} + \frac{2}{0.5} = 6\ \text{min}$, assuming no overshoot from thermal lag.

#### Heat/Cool and Split-Range Control

Systems with both heating and cooling (injection molding barrels, extruders, reactors) use **two outputs** with a deadband between them:

- The PID output in the range 0 to 100% drives heat, and 0 to -100% drives cool, or
- Separate heat and cool gains and cooling-medium nonlinearity compensation (for example for water-cooled extruder zones) are configured.

#### Cascade and Feedforward

- **Cascade control** uses an outer loop (product temperature) that sets the setpoint of an inner loop (jacket or heater temperature), which improves disturbance rejection in large thermal systems.
- **Feedforward** adds a correction from a measured disturbance such as flow or ambient temperature.

Many dedicated modules offer only single-loop PID with a remote setpoint input. More complex strategies are often done in the PLC using analog I/O.

#### Setpoint Ramp/Soak (Profile Control)

Many modules provide **ramp and soak** or **recipe profile** functions to move the setpoint through segments such as ramp to 150 °C over 30 min, hold for 60 min, ramp to 220 °C over 20 min, hold, then cool. The segment times and rates are used in heat treatment, curing, drying, and ceramics.

The ramp rate for a segment is:

$$r = \frac{SP_{end} - SP_{start}}{t_{seg}}$$

**Example**

From 25 °C to 150 °C in 30 min: $r = \frac{150 - 25}{30} = 4.17\ °C/\text{min}$. The oven must be able to deliver this rate, or the PV will lag the setpoint. A **guaranteed soak** or **ramp hold** option, if the module offers it, pauses the timer until the PV is within a band of the setpoint.

### Output Types and Power Control

| Output type | Description | Suitable for | Considerations |
| --- | --- | --- | --- |
| Mechanical relay | Electromechanical contact | Low-duty heating, contactors | Limited switching life; cycle time of 10 to 30 s or longer |
| SSR drive (voltage pulse) | DC pulse that drives an external solid-state relay | Resistive heaters | Short cycle times (about 0.1 to 2 s); SSR needs a heatsink |
| Integrated SSR or triac | Output switches AC directly (low current) | Small heaters | Current limited |
| Analog 4–20 mA or 0–10 V | Control signal to an SCR power controller or valve | Proportional power control, steam or gas valves | Needs a compatible power stage |
| Phase-angle SCR | Varies the conduction angle of each AC half-cycle | Smooth proportional control, infrared lamps, transformer loads | Harmonics, power factor effects |
| Zero-crossing burst-fire | Switches whole AC cycles on and off | Resistive heaters | Fast, with low electromagnetic interference, but flicker on weak supplies |
| Motorized valve (open/close or 3-point) | Raise/lower pulses | Steam, hot water, gas | Valve travel time must be configured |

#### Time-Proportioning Output

The output is a repeating cycle of period $T_c$ (cycle time). The output is ON for a fraction equal to the PID output:

$$t_{on} = T_c \cdot \frac{u}{100}, \qquad t_{off} = T_c - t_{on}$$

**Example**

Cycle time is 2 s and PID output is 35%:

- $t_{on} = 2 \cdot 0.35 = 0.70\ \text{s}$
- $t_{off} = 1.30\ \text{s}$

Shorter cycle times give smoother control but wear mechanical relays faster. The cycle time should be much shorter than the process time constant, as a rule of thumb at most about $\frac{\tau}{10}$ to $\frac{\tau}{20}$ [common practice].

#### Power and Sizing

The heater power needed to raise a mass of material by $\Delta T$ in time $t$, ignoring losses, is:

$$P = \frac{m\,c_p\,\Delta T}{t}$$

where $m$ is mass and $c_p$ is the specific heat capacity. Practical heaters need extra power to cover losses and a safety margin.

**Example**

Heat 50 kg of water ($c_p = 4186\ \text{J/(kg·K)}$) from 20 °C to 80 °C in 1 hour:

$$P = \frac{50 \cdot 4186 \cdot 60}{3600} \approx 3488\ \text{W} \approx 3.5\ \text{kW}$$

With a 25% allowance for losses, about 4.4 kW. The 25% allowance is illustrative, so real losses depend on insulation and surface area.

For single-phase heaters, the current is $I = \frac{P}{V}$. A 4.4 kW heater at 230 V draws about 19 A, which must be within the rating of the switching device and wiring.

### Autotuning

**Autotune** runs a test, commonly a **relay (on/off) feedback test**, in which the output switches between two levels and the process oscillates around the setpoint. The module measures the oscillation amplitude and period, then calculates PID parameters.

The ultimate gain and period from a relay test with output amplitude $d$ and oscillation amplitude $a$ are:

$$K_u = \frac{4d}{\pi a}, \qquad P_u = \text{oscillation period}$$

Tuning rules such as Ziegler–Nichols give (for PID):

$$K_p = 0.6\,K_u,\qquad T_i = 0.5\,P_u,\qquad T_d = 0.125\,P_u$$

**Example**

A relay test with an output swing of $d = 50\%$ produces temperature oscillations of amplitude $a = 4\ °C$ with period $P_u = 240\ \text{s}$.

- $K_u = \frac{4 \cdot 50}{\pi \cdot 4} \approx 15.9\ \%/°C$
- $K_p = 0.6 \cdot 15.9 \approx 9.5\ \%/°C$
- $T_i = 0.5 \cdot 240 = 120\ \text{s}$
- $T_d = 0.125 \cdot 240 = 30\ \text{s}$

Ziegler–Nichols settings are aggressive and often give overshoot, so many modules apply a more conservative variant. Check the result, and reduce gain or lengthen integral time if overshoot is unacceptable.

**Autotune cautions**

- Run it under typical process conditions (load, ambient, material), because the result is valid only near the tested operating point.
- Make sure the oscillation produced by the test is safe for the product and equipment.
- Autotune can fail when the process is already disturbed, has strong noise, or the setpoint is too close to ambient.
- Zone interaction in multi-zone systems may require tuning zones together, or one at a time with neighbors held at setpoint.
- Some modules offer **adaptive** or **self-tuning** modes whose behavior is vendor-specific.

### Alarms and Protection

| Alarm | Description |
| --- | --- |
| High / low absolute | PV above or below a fixed limit |
| Deviation | PV differs from the setpoint by more than a set amount |
| Band | PV outside a window around the setpoint |
| Rate of change | Temperature rising or falling too fast |
| Sensor break | Open or shorted sensor detected |
| Loop break (heater failure) | Output at 100% but PV not responding within a time |
| Heater current alarm | Heater current monitored by a current transformer (CT); detects partial or total heater failure or shorted SSR |

**Sensor failure behavior:** on sensor break, a thermocouple input can be configured to read upscale or downscale. For heating control, **upscale** burnout typically drives the controller to turn heating off, which is the safe direction. Confirm the setting for the actual application.

**Loop break detection** works by watching for the combination of a saturated output and a PV that does not move as expected:

$$\text{Loop break if } u \geq u_{max} \text{ and } |\Delta PV| < \Delta_{min} \text{ over } t_{LB}$$

The time $t_{LB}$ should exceed the normal dead time and response of the process.

#### Independent Over-Temperature Protection

The control module and PLC are not safety devices by default. Equipment that could overheat, ignite, or damage product needs an **independent high-limit controller** with its own sensor, set above the operating range, that opens a contactor in the heater supply. In many jurisdictions and standards (for example for industrial ovens and furnaces) such a limit device is mandatory [requirements depend on the standard and the application]. A failed SSR often fails shorted (on), so SSR-based heaters particularly need a series contactor or independent limit control.

### PLC Interface

#### Process Data

| Direction | Typical content |
| --- | --- |
| Inputs to PLC | PV (temperature), working setpoint, output percentage, alarm and status bits, sensor status, autotune status, heater current, CJC temperature, error codes |
| Outputs from PLC | Setpoint, auto/manual mode, manual output value, start autotune, alarm limits, PID parameters, enable/disable loop, ramp rate, profile start/stop |

Temperature values are commonly sent as 16-bit signed integers in tenths or hundredths of a degree, as scaled values, or in raw counts, depending on the module configuration. Check the scaling and the unit (°C, °F, K).

$$T_{°C} = \frac{T_{int}}{10^{d}}$$

where $d$ is the number of decimal places specified by the module.

**Parameter writes:** modules often store tuning and setpoints in non-volatile memory, which has a finite write endurance. Avoid writing parameters cyclically every scan, and write only on change [typical guidance; check the module specification].

#### Control Mode Handling

| Mode | Description |
| --- | --- |
| Auto | Module PID controls to the setpoint |
| Manual | The PLC or operator sets the output percentage directly |
| Off / standby | Output disabled |
| Autotune | Test running; outputs follow the tune sequence |
| Remote setpoint | Setpoint taken from the PLC process data instead of the local value |

**Bumpless transfer** from manual to auto lets the PID start from the current output without a jump. Not every module supports it, so check the behavior.

**Fail-safe behavior:** on loss of communication or CPU stop, the module can continue running with the last setpoint, switch to a stored safe setpoint, or turn the output off. For a heating process, turning the output off or lowering the setpoint is usually safe, but the decision must follow the risk assessment. Some processes (for example freezing protection or a melt that solidifies) have their own hazards when heat is removed.

**Example: Structured Text for Setpoint Management and Alarm Handling**

The function block below enforces setpoint limits, manages ramping in the PLC, and supervises PV validity. Variable names are illustrative. The source of the PV, status, and command bits depends on the platform and module.

```pascal
FUNCTION_BLOCK FB_TempZone
VAR_INPUT
    PV_x10        : INT;         // process value in 0.1 degC from module
    SensorFault   : BOOL;        // module sensor-break or out-of-range flag
    SP_Request    : REAL;        // requested setpoint in degC
    SP_Min        : REAL := 20.0;
    SP_Max        : REAL := 250.0;
    RampRate      : REAL := 2.0; // degC per minute; 0 = no ramp
    CycleTime     : REAL := 0.1; // seconds, call period of this block
    AlarmBand     : REAL := 10.0;// deviation alarm in degC
    AlarmDelay    : TIME := T#60S;
    Enable        : BOOL;
END_VAR
VAR_OUTPUT
    PV            : REAL;        // degC
    SP_Working    : REAL;        // setpoint sent to the module, degC
    SP_x10        : INT;         // setpoint scaled for the module
    DevAlarm      : BOOL;
    ZoneOK        : BOOL;
END_VAR
VAR
    SP_Limited    : REAL;
    Step          : REAL;
    tDev          : TON;
    Initialized   : BOOL;
END_VAR

PV := INT_TO_REAL(PV_x10) / 10.0;
ZoneOK := Enable AND NOT SensorFault;

// Clamp the requested setpoint to configured limits
SP_Limited := LIMIT(SP_Min, SP_Request, SP_Max);

// Initialize the working setpoint to the process value after start-up
IF NOT Initialized AND ZoneOK THEN
    SP_Working  := PV;
    Initialized := TRUE;
END_IF;

IF ZoneOK THEN
    IF RampRate > 0.0 THEN
        // degC per call = rate (degC/min) * period (s) / 60
        Step := RampRate * CycleTime / 60.0;
        IF SP_Working < SP_Limited - Step THEN
            SP_Working := SP_Working + Step;
        ELSIF SP_Working > SP_Limited + Step THEN
            SP_Working := SP_Working - Step;
        ELSE
            SP_Working := SP_Limited;
        END_IF;
    ELSE
        SP_Working := SP_Limited;
    END_IF;
ELSE
    Initialized := FALSE;    // re-initialize after a fault clears
END_IF;

SP_x10 := REAL_TO_INT(SP_Working * 10.0);

// Deviation alarm with delay, suppressed during a ramp
tDev(IN := ZoneOK AND (ABS(PV - SP_Working) > AlarmBand), PT := AlarmDelay);
DevAlarm := tDev.Q;
END_FUNCTION_BLOCK
```

The block must be called at a fixed period equal to `CycleTime` (for example from a periodic task) for the ramp rate to be correct. Real-to-integer conversion rounding and range checks, and the handling of a faulted sensor in the surrounding logic, depend on the platform.

### Multi-Zone Systems

Extruders, injection molding barrels, hot-runner molds, and ovens use many loops that share a thermal path. Typical considerations:

- **Zone interaction:** heat flows between neighboring zones, so tuning one zone changes its neighbors. Tune with adjacent zones at setpoint, or use a decoupled strategy.
- **Staggered start-up** (power sequencing) limits peak current by starting zones in groups:

$$I_{peak,start} = \sum_{i \in \text{group}} I_i$$

- **Zone grouping** and common setpoint recipes, with setpoint offsets per zone.
- **Power limiting** or load sharing so that the sum of simultaneous heater currents stays below the supply capacity.

**Example**

Twelve zones of 3 kW each at 400 V three-phase. Total connected load is $12 \cdot 3 = 36\ \text{kW}$. If the supply is limited to 20 kW, at most about six zones (18 kW) can be fully on at the same time. A power-sharing scheme staggers the time-proportioned outputs so the peak demand stays within the limit [the supply limit is an assumed value for illustration].

**Mold and hot-runner control:** these systems often include **soft-start** (a slow initial warm-up to drive out moisture from heater elements), **boost** (a temporary setpoint increase) and **standby** (a lower setpoint during idle periods). Availability and naming are vendor-specific.

### Commissioning Workflow

```mermaid
flowchart TD
    A["Define process, range, heating power, and safety requirements"] --> B["Select sensor type, module, and output device"]
    B --> C["Install sensors, wiring, and independent limit controller"]
    C --> D["Configure sensor type, range, CJC, units, and filter"]
    D --> E["Verify readings against a reference thermometer"]
    E --> F["Test sensor-break behavior and alarms"]
    F --> G["Test output device with heater at low power"]
    G --> H["Run autotune under typical load"]
    H --> I["Evaluate step response and adjust PID"]
    I --> J{"Overshoot and settling acceptable?"}
    J -- "No" --> K["Adjust gains, ramp, or output limits"]
    K --> I
    J -- "Yes" --> L["Test limit controller, comm loss, and power-cycle behavior"]
    L --> M["Document parameters and back up configuration"]
```

**Example: Sensor Verification**

1. Place the process sensor and a calibrated reference thermometer together in a stable heat source, for example a dry-block calibrator or stirred bath.
2. Compare the module reading at two or three points in the working range.
3. Record the offset and, if the difference exceeds the allowed error, apply the module's offset or two-point calibration function, or replace the sensor.
4. Disconnect the sensor to confirm the sensor-break alarm and the programmed output response, with the heater power safely isolated.

### Accuracy and Error Sources

| Source | Effect | Mitigation |
| --- | --- | --- |
| Sensor tolerance and drift | Reading offset | Select a suitable class, calibrate periodically |
| Cold-junction error (TC) | Offset that varies with the cabinet temperature | Use the module's terminal block, avoid heat sources and drafts |
| Lead-wire resistance (RTD) | Offset | 3-wire or 4-wire connection |
| Self-heating (RTD) | Reading too high | Low excitation current, adequate thermal contact |
| Wrong thermocouple type or extension wire | Large systematic error | Match sensor, cable, and module settings |
| Electrical noise | Jitter in the reading, unstable output | Shielded twisted pair, grounding, filtering, keep away from power wiring |
| Poor thermal contact or sensor location | Lag, wrong temperature | Correct immersion depth, thermal paste, close placement to the heater or the product |
| Sensor response time | Phase lag that reduces stability margin | Smaller or exposed sensor, thermowell design |
| Ground loops (grounded TC) | Offset, noise | Ungrounded junction, isolated input |
| Linearization or range limits | Error near range ends | Use the correct type and range settings |
| Calibration drift of the module | Slow offset change | Periodic calibration |

Sensor placement strongly affects control. A sensor far from the heater adds dead time, and a sensor too close to the heater reads a local peak instead of the process temperature.

### Diagnostics and Troubleshooting

Typical diagnostic conditions include sensor break, short circuit, over- and under-range, CJC fault, output fault, heater current fault, loop break, parameter error, and communication loss. Reporting uses status bits, alarm words, LEDs, and PLC diagnostic alarms.

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Temperature reads far too high or too low | Wrong sensor type setting, wrong units, wrong cable | Check the configured type, units, and wiring |
| Reading jumps or is noisy | Electrical noise, loose connection, poor shielding | Check the shield, routing, and terminals, and increase the input filter |
| Reading offset that varies with cabinet temperature | Cold-junction error, extension wire problem | Check the terminal block environment and wire type |
| Output stays at 100% and PV does not rise | Heater failure, open fuse or contactor, SSR failure, loop break, sensor misplaced | Check the heater current, supply, and device; verify the sensor location |
| Output at 0% but PV keeps rising | SSR shorted on, wrong control action (reverse/direct), sensor fault | Check the output device and the control direction |
| PV oscillates around the setpoint | Gains too high, cycle time too long, sensor lag, bad tuning | Re-tune, shorten the cycle time, check the sensor |
| Large overshoot after heat-up | Integral windup, aggressive tuning | Enable anti-windup, use a setpoint ramp, reduce the gain |
| Slow to reach the setpoint | Heater undersized, output limit too low, integral time too long | Check the power and output limits |
| Autotune fails or gives poor results | Disturbed process, noise, wrong test setpoint | Stabilize the process, retry at a suitable setpoint, tune manually |
| Setpoint reverts after power cycle | Parameters not stored in non-volatile memory, or the PLC rewrites the old value | Check the storage setting and the PLC's startup logic |
| Relay or contactor fails early | Cycle time too short for a mechanical device | Lengthen the cycle time or use an SSR |
| Zones in a multi-zone system fight each other | Thermal interaction, different tuning | Tune with neighbors at setpoint, and use consistent settings |

### Selection Checklist

- Sensor types and ranges supported, and the number of loops per module.
- Accuracy, resolution, update time, and mains-frequency rejection.
- CJC method and whether a dedicated terminal block is provided.
- Output types and ratings (relay, SSR drive, analog, current-limited triac), and compatibility with the heater and switching device.
- Heat/cool support, ramp/soak profiles, cascade, and remote setpoint.
- Autotune quality and adaptive options.
- Alarm functions, heater current monitoring, and loop-break detection.
- Interface to the PLC (backplane or fieldbus) and the quality of the function blocks and tools.
- Behavior on communication loss, and whether the module controls autonomously.
- Parameter storage and backup options.
- Environmental conditions, isolation, and hazardous-area approvals.
- Independent limit controller and safety standard requirements for the application.
- Vendor support and long-term availability.

### Best Practices

- Choose the sensor type for the temperature range, response time, and environment, and use the correct extension cable and polarity.
- Use 3- or 4-wire connection for RTDs, and a dedicated, undisturbed terminal block for thermocouples.
- Place the sensor where it represents the controlled temperature, with good thermal contact and minimal lag.
- Size heaters with a margin, and use switching devices whose type and cycle time suit the load.
- Use anti-windup, derivative on measurement, and a setpoint ramp to reduce overshoot.
- Run autotune under typical conditions, then verify the response with a step test and a trend recording.
- Configure sensor-break, loop-break, high-limit, and heater-current alarms, and test them.
- Install an independent over-temperature limit controller wherever the process can cause damage or hazard if control fails.
- Avoid writing parameters to the module every scan, and avoid fighting the module with PLC logic that changes setpoints or modes in conflicting ways.
- Define the fail-safe output and setpoint behavior for communication loss, CPU stop, and power loss.
- Calibrate sensors and verify the loop on a schedule suited to the process and quality requirements.
- Keep documented backups of module parameters, tuning values, and firmware versions.

**Conclusion**

Temperature control modules give a PLC dedicated sensor conditioning, closed-loop PID control, and heater output management with built-in autotuning, alarms, and diagnostics. Good results depend on choosing and wiring the right sensor, compensating for cold-junction and lead-wire effects, selecting a suitable output device and cycle time, tuning the loop for the actual process dynamics, protecting against sensor and heater failures, and providing an independent over-temperature safeguard. The PLC program should supply setpoints, modes, and supervision without interfering with the module's control loop.

**Related Topics**

- PID tuning methods for processes with dead time
- Thermocouple and RTD standards, tolerances, and calibration
- SCR power controllers, phase-angle, and burst-fire control
- Cascade, feedforward, and split-range temperature control
- Heat treatment, furnace, and oven control with safety standards
- Extruder, injection molding, and hot-runner multi-zone control
- Loop-break and heater-fault diagnostics with current transformers
- PLC-based PID function blocks and analog input scaling
- Temperature profile (recipe) management and data logging
- Independent limit controllers and safety interlocks for heating equipment