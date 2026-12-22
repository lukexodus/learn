## Process and Machine Simulation


### Overview

**Process simulation** is the creation of a software model of a physical or chemical process (for example tanks, heat exchangers, reactors, pipe networks, mixers, and batch units) so that its behavior over time can be computed and connected to a control system. **Machine simulation** does the same for discrete and motion-oriented equipment (for example conveyors, pick-and-place units, pneumatic cylinders, servo axes, robots, and packaging lines), often including geometry, kinematics, and product flow.

In a PLC engineering context, these models stand in for the plant. A **PLC simulator, emulator, or soft PLC** executes the control program, and the **plant model** supplies the sensor values and consumes the actuator commands that the real equipment would. Together they form a closed loop that can be exercised without physical hardware. Typical uses are:

- Debugging sequences, interlocks, and alarms before equipment is installed.
- Testing fault handling that would be dangerous or costly to provoke on real equipment.
- Tuning and checking control loops against representative dynamics.
- Training operators and maintenance staff.
- Checking cycle times, throughput, and bottlenecks of a machine or line.

The quality of every conclusion depends on the **fidelity** and **validity** of the plant model. A model that omits a dead time, a sticking valve, or a sensor delay can make flawed logic look correct.

**Key Points**

- A plant model is purpose-built. Decide what questions it must answer (sequence correctness, loop behavior, cycle time, collision avoidance) and model only what those questions need.
- Process models are dominated by **continuous dynamics** (differential equations, delays, nonlinearity). Machine models are dominated by **discrete events, motion profiles, and geometry**. Many real systems are **hybrid** and need both.
- Field-device behavior (valve stroke time, cylinder travel time, limit switches, sensor noise, drive response) usually matters as much as the main process equation, because the PLC interacts with devices, not with the abstract process.
- Numerical choices (integration method, step size, synchronization with the controller scan) can change results. An unstable or too-coarse step creates artifacts that look like control problems.
- Models must be **verified** (implemented correctly) and **validated** (adequate for the intended use). State the validity range alongside any test result.
- Simulation shows consistency of the control logic with the model. It does not replace Factory Acceptance Testing, Site Acceptance Testing, loop checks, or safety validation.
- Tool capabilities, licensing, APIs, and supported controllers vary by vendor and version, so confirm them in current documentation.

---

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Plant model** | The simulated process or machine, including field devices, that the controller commands. |
| **Process simulation** | Modeling of material, energy, and momentum behavior, typically continuous or batch. |
| **Machine simulation** | Modeling of mechanisms, motion, product handling, and discrete device behavior, often with 3D geometry. |
| **Mechatronic model** | A model combining mechanics, electrics, and sometimes control behavior of a machine. |
| **Digital twin** | A software representation of an asset kept consistent with the real system. Usage varies, and some "twins" are static or uncalibrated models. |
| **First-principles (white-box) model** | A model derived from physical laws such as mass, energy, and momentum balances. |
| **Empirical (black-box) model** | A model fitted to measured input-output data without physical structure. |
| **Grey-box model** | A physically structured model whose parameters are fitted to data. |
| **Lumped-parameter model** | A model treating spatially distributed quantities as uniform within a unit (for example a well-mixed tank). |
| **Distributed-parameter model** | A model resolving spatial variation (for example along a pipe or in a plate). |
| **Continuous-time simulation** | Simulation of variables that change smoothly, solved by numerical integration. |
| **Discrete-event simulation** | Simulation in which state changes at distinct events (part arrives, sensor trips). |
| **Hybrid simulation** | A combination of continuous dynamics and discrete events. |
| **FOPDT** | First-order plus dead time model: $G(s)=\dfrac{K\,e^{-\theta s}}{\tau s+1}$ with gain $K$, time constant $\tau$, and dead time $\theta$. |
| **Time constant ($\tau$)** | For a first-order system, the time to reach about 63.2 percent of a step change. |
| **Dead time (transport delay, $\theta$)** | A pure delay between an input change and any visible output response. |
| **Stiffness** | A property of equations whose dynamics span very different time scales, forcing small steps for explicit solvers. |
| **Scan cycle** | The repeating PLC sequence of reading inputs, executing the program, and writing outputs. |
| **Software-in-the-Loop (SIL)** | The real control program on a software controller connected to a plant model. |
| **Hardware-in-the-Loop (HIL)** | A real controller connected through real I/O hardware to a simulator that imitates the plant. |
| **Virtual commissioning** | Testing control logic against a digital model of the machine or plant before physical installation. |
| **Lockstep execution** | Advancing the controller and the model together in agreed increments, so runs are repeatable. |
| **FMI / FMU** | The Functional Mock-up Interface standard and the packaged model units (FMUs) it defines for exchanging models between tools. |
| **Co-simulation** | Running separate simulation tools together, exchanging data at defined communication steps. |
| **Fault injection** | Deliberately introducing failures (stuck valve, drifting sensor, jammed product) into the model. |
| **Verification** | Confirming that the model is implemented correctly and numerically sound. |
| **Validation** | Confirming that the model represents the real system well enough for its intended use. |

---

### Process Simulation vs. Machine Simulation

| Aspect | Process simulation | Machine simulation |
| --- | --- | --- |
| **Typical equipment** | Tanks, reactors, heat exchangers, pumps, valves, pipe networks, dryers | Conveyors, indexers, cylinders, servo axes, robots, packaging and assembly lines |
| **Dominant behavior** | Continuous dynamics: accumulation, heat transfer, flow, delays | Discrete events, motion profiles, geometry, part flow |
| **Governing equations** | Mass, energy, and momentum balances (ODEs/DAEs) | Rigid-body kinematics and dynamics, state machines, event logic |
| **Key difficulty** | Nonlinearity, dead time, operating-point dependence, coupling | Geometric accuracy, collisions, timing of mechanisms, product tracking |
| **Typical signals** | Analog (level, flow, temperature, pressure, analyzer values) | Mostly digital (photoeyes, limit switches, proximity sensors) plus drive and axis data |
| **Time scales** | Seconds to hours | Milliseconds to seconds |
| **Typical PLC test targets** | Sequences (ISA-88 style phases), PID loops, alarms, interlocks, start-up and shutdown | Sequences, cycle time, jam handling, homing, synchronization, safety interlocks |
| **Common tools** | Dynamic process simulators, Simulink, Modelica tools, signal-level simulators, custom code | 3D virtual commissioning tools, physics engines, discrete-event tools, signal-level simulators |
| **Typical validation data** | Plant step tests, historian data, datasheets | Cycle-time studies, CAD data, drive and motor data, video or measured motion |

Many projects need both. A bottling line combines machine behavior (conveyors, fillers, cappers) with process behavior (product temperature, tank levels, CIP circuits), and each part may use a different modeling technique connected through a shared signal interface.

---

### Simulation Architecture

A closed-loop simulation consists of the controller under test, an I/O interface, device models, the process or machine model, and a test or visualization layer that drives scenarios and records results.

```mermaid
flowchart LR
    subgraph CTRL["Controller Under Test"]
        P["PLC Program on Simulator / Emulator / Soft PLC"]
    end
    subgraph IOL["I/O Interface"]
        IO["Signal Mapping: Digital, Analog, Fieldbus Emulation, OPC UA, API"]
    end
    subgraph PLANT["Plant Model"]
        D["Device Models: valves, pumps, motors, drives, cylinders, sensors"]
        M["Process Model (ODEs) and / or Machine Model (kinematics, events)"]
        E["Disturbances and Environment: feed changes, ambient, product variation"]
    end
    subgraph TEST["Test and Visualization Layer"]
        T["Scenarios, Fault Injection, Assertions"]
        V["3D View / HMI / Trends"]
        L["Logs and Results"]
    end
    P <--> IO
    IO <--> D
    D <--> M
    E --> M
    T --> IO
    T --> E
    M --> V
    P --> L
    T --> L
```

#### Layered Model Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="100%" role="img" aria-labelledby="stack1">
<title id="stack1">Plant Model Layer Stack (svg_diagram)</title>
<rect x="0" y="0" width="900" height="360" fill="#ffffff" stroke="#cfd8e3" />
<text x="450" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Plant Model Layer Stack (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111" text-anchor="middle">
<rect x="150" y="55" width="600" height="55" rx="8" fill="#e8f0fe" stroke="#1971c2" />
<text x="450" y="78" font-weight="bold">1. Controller (PLC program under test)</text>
<text x="450" y="97">Reads inputs, executes logic, writes outputs each scan</text>
<rect x="150" y="125" width="600" height="55" rx="8" fill="#d3f9d8" stroke="#2b8a3e" />
<text x="450" y="148" font-weight="bold">2. I/O Interface</text>
<text x="450" y="167">Signal mapping, scaling, quality flags, communication emulation</text>
<rect x="150" y="195" width="600" height="55" rx="8" fill="#fff3bf" stroke="#e67700" />
<text x="450" y="218" font-weight="bold">3. Field Device Models</text>
<text x="450" y="237">Valve stroke, motor and drive response, cylinder travel, sensor noise and delay</text>
<rect x="150" y="265" width="600" height="55" rx="8" fill="#ffe3e3" stroke="#c92a2a" />
<text x="450" y="288" font-weight="bold">4. Process / Machine Model</text>
<text x="450" y="307">Mass and energy balances, kinematics, product flow, disturbances</text>
</g>
<g stroke="#495057" stroke-width="2" marker-end="url(#stk-arrow)">
<line x1="120" y1="85" x2="120" y2="290" />
</g>
<text x="108" y="190" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#444444">Commands</text>
<text x="108" y="206" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#444444">flow down</text>
<g stroke="#495057" stroke-width="2" marker-end="url(#stk-arrow)">
<line x1="780" y1="290" x2="780" y2="85" />
</g>
<text x="792" y="190" font-family="Arial, sans-serif" font-size="12" fill="#444444">Measurements</text>
<text x="792" y="206" font-family="Arial, sans-serif" font-size="12" fill="#444444">flow up</text>
<text x="450" y="347" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">Each layer can be replaced independently, for example real I/O for simulated I/O in HIL.</text>
</svg>

The separation matters. The controller should interact with the plant **only through the I/O interface**, so the same program can run against a simulated plant, a bench, or the real equipment.

---

### Model Fidelity Levels

| Level | Description | Typical use | Limitation |
| --- | --- | --- | --- |
| **Signal stubs** | Static or scripted input values with no feedback | Early syntax and branch checks | No closed-loop behavior |
| **Behavioral model** | Simple cause-and-effect with delays (valve opens, feedback appears after a delay) | Sequence and interlock verification | Does not represent process dynamics |
| **Reduced-order dynamic model** | Low-order ODEs or FOPDT approximations around an operating point | Loop behavior near that operating point, alarm tests | Invalid far from the fitted point |
| **First-principles dynamic model** | Balance equations with nonlinear device characteristics | Start-up, shutdown, and wide-range loop checks | Parameter and effort cost |
| **Rigorous dynamic process simulator** | Thermodynamics, multi-component, detailed unit models | Operator training and process design studies | High cost, specialist skills |
| **Kinematic 3D machine model** | Geometry and motion without full dynamics | Sequence, collision, and cycle-time checks | Limited force and torque realism |
| **Physics-based machine model** | Rigid-body dynamics, contacts, friction, drive models | Detailed commissioning of machines, jam and handling studies | Setup effort, computational load |
| **Calibrated digital twin** | Model tuned against measured plant data | Operations support and what-if analysis | Fidelity decays without recalibration |

A practical rule is to start with the lowest level that answers the question and move upward only when a test requires it.

---

### Process Simulation Fundamentals

#### Balance Equations

Most process models rest on conservation laws. For a well-mixed vessel, the general form is

$$\frac{d(\text{Accumulation})}{dt}=\text{In}-\text{Out}+\text{Generation}$$

applied to mass, component mass, and energy.

**Liquid level in an open tank** with cross-sectional area $A$, inflow $q_{in}$, and gravity-driven outflow through a fixed restriction:

$$A\,\frac{dh}{dt}=q_{in}-k\sqrt{h}$$

where $h$ is the level and $k$ is a restriction coefficient. At steady state ($dh/dt=0$):

$$h_{ss}=\left(\frac{q_{in}}{k}\right)^2$$

**Thermal mass with heat loss:**

$$m\,c_p\,\frac{dT}{dt}=Q_{in}-hA_s\left(T-T_{amb}\right)$$

where $m$ is mass, $c_p$ is specific heat, $Q_{in}$ is heater power, $h$ is the heat-transfer coefficient, $A_s$ is surface area, and $T_{amb}$ is ambient temperature.

#### Nonlinearity and Operating-Point Dependence

Linearizing the tank equation around a steady level $h_{ss}$ gives a first-order response with time constant

$$\tau=\frac{2A\sqrt{h_{ss}}}{k}$$

so the dynamics change with the operating point. For $A=2\ \text{m}^2$ and $k=0.1\ \text{m}^{2.5}/\text{s}$:

| Inflow $q_{in}$ (m³/s) | Steady level $h_{ss}$ (m) | Time constant $\tau$ (s) |
| --- | --- | --- |
| 0.05 | 0.25 | 20 |
| 0.20 | 4.0 | 80 |

Quadrupling the flow quadruples the time constant. A PID loop tuned at one operating point can behave sluggishly or oscillate at another. A simulation that uses a fixed linear model cannot reveal this, so wide-range tests need a nonlinear model.

#### FOPDT Approximation

Many industrial processes are well approximated near an operating point by

$$G(s)=\frac{K\,e^{-\theta s}}{\tau s+1}$$

with parameters obtained from a step test. The ratio $\theta/\tau$ indicates how difficult the loop is to control. Larger dead-time ratios are harder. FOPDT models are convenient for loop tuning studies and for quick behavioral plant stand-ins, within the range of the step test that produced them.

#### Transport Delay Implementation

A dead time $\theta$ is implemented with a buffer of

$$N=\mathrm{round}\!\left(\frac{\theta}{\Delta t}\right)$$

samples at model step $\Delta t$. The model output at step $k$ is the input from step $k-N$. If $\theta$ is not a multiple of $\Delta t$, interpolation or a smaller step is needed.

#### Valve and Flow Characteristics

Control valves are not linear. A typical flow relationship is

$$q=C_v\,f(x)\sqrt{\frac{\Delta P}{SG}}$$

where $C_v$ is the flow coefficient, $f(x)$ is the inherent characteristic as a function of stem position $x$ (linear, equal-percentage, or quick-opening), $\Delta P$ is the pressure drop, and $SG$ is specific gravity (unit conventions vary with the formulation). Installed characteristics also depend on how much of the total system pressure drop falls across the valve. Include the characteristic and the **stroke time** in the valve model, because both affect loop behavior.

#### Pumps, Pipes, and Networks

For fluid-handling projects, models range from simple fixed-flow stand-ins (pump running implies a defined flow) to pressure-flow network solvers. Choose network solvers when interlocks, dead-heading, cavitation protection, or flow splitting must be tested, and use simple models otherwise.

#### Batch and Sequence-Oriented Process Models

Batch processes (for example following ISA-88 phases) are driven by sequences: charge, heat, hold, cool, discharge. Models for these emphasize:

- Inventory tracking (how much material is in each vessel).
- Timed or condition-based state changes (temperature reached, level reached).
- Equipment availability and mode handling.
- Realistic durations, so that sequence timeouts can be tested.

---

### Numerical Integration and Time Stepping

#### Explicit Euler

For $\dot{x}=f(x,u)$, the explicit Euler method advances the state by

$$x_{k+1}=x_k+\Delta t\,f(x_k,u_k)$$

It is simple and common in lockstep PLC simulations, but it is only first-order accurate and has a limited stability region.

For the first-order system $\dot{x}=-x/\tau$, explicit Euler is stable only when

$$\left|1-\frac{\Delta t}{\tau}\right|<1\quad\Rightarrow\quad\Delta t<2\tau$$

#### Higher-Order Methods

The classical fourth-order Runge-Kutta method (RK4) is more accurate per step:

$$x_{k+1}=x_k+\frac{\Delta t}{6}\left(k_1+2k_2+2k_3+k_4\right)$$

with $k_1=f(x_k)$, $k_2=f\!\left(x_k+\tfrac{\Delta t}{2}k_1\right)$, $k_3=f\!\left(x_k+\tfrac{\Delta t}{2}k_2\right)$, and $k_4=f\!\left(x_k+\Delta t\,k_3\right)$ (inputs held constant over the step in the simple case). Implicit and variable-step solvers handle stiff systems better. Modeling tools typically provide several solvers, and fixed-step solvers are the usual choice when the model must advance in lockstep with a controller scan.

#### Choosing the Model Step

A common rule of thumb is

$$\Delta t_{model}\le\frac{\tau_{min}}{10}$$

where $\tau_{min}$ is the smallest time constant or fastest dynamic of interest. This is a guideline and not a guarantee, so confirm by halving the step and checking that the results do not change materially. Also relate the step to the controller:

- If the model step is much larger than the scan time, the controller sees values that change in jumps.
- If the model step equals the scan time (or an integer fraction of it), lockstep synchronization is simple and repeatable.
- Very small steps increase computing cost without adding useful information.

**Example**

The script below compares explicit Euler (step 1 s) with the exact response of a first-order process with gain $K=2$ and time constant $\tau=10$ s to a unit step. It then shows what happens when the step exceeds $2\tau$.

```python
import math

K, TAU, U = 2.0, 10.0, 1.0


def euler(dt, t_end):
    y = 0.0
    for _ in range(round(t_end / dt)):
        y += dt / TAU * (K * U - y)
    return y


def exact(t):
    return K * U * (1.0 - math.exp(-t / TAU))


print(" t[s]  Euler(dt=1)  Exact")
for t in (5, 10, 20, 30):
    print(f"{t:5d}  {euler(1.0, t):11.4f}  {exact(t):7.4f}")

print("Unstable step dt=25 s:")
y = 0.0
seq = [y]
for _ in range(4):
    y += 25.0 / TAU * (K * U - y)
    seq.append(y)
print([round(v, 3) for v in seq])
```

**Output**



```
 t[s]  Euler(dt=1)  Exact
    5       0.8190   0.7869
   10       1.3026   1.2642
   20       1.7568   1.7293
   30       1.9152   1.9004
Unstable step dt=25 s:
[0.0, 5.0, -2.5, 8.75, -8.125]
```

**Explanation**

- With $\Delta t=1$ s the Euler result slightly overshoots the exact response but converges to the correct final value of 2.0.
- With $\Delta t=25$ s, which exceeds $2\tau=20$ s, the numerical solution oscillates with growing amplitude even though the real process is perfectly stable. A control engineer who sees such behavior might wrongly blame the controller, which shows why numerical verification comes before logic debugging.

---

### Field Device Models

The PLC talks to devices, so device behavior often determines whether logic works. Typical device models:

| Device | Behavior to model | Common fault injections |
| --- | --- | --- |
| **On/off valve** | Travel time, open and closed limit feedback, command-feedback mismatch | Stuck open, stuck closed, feedback failure, slow travel |
| **Control valve** | Stroke time, rate limit, deadband, hysteresis, characteristic curve | Sticking (stiction), positioner failure, saturation |
| **Pump or fan** | Start delay, run feedback, speed ramp, flow versus speed | Trip, failure to start, overload, loss of prime |
| **Motor and drive** | Acceleration and deceleration ramps, current limit, torque response | Drive fault, overload, loss of enable |
| **Cylinder (pneumatic)** | Stroke time per direction, end-position switches | Stuck, slow, switch failure, air loss |
| **Level, pressure, flow, temperature transmitters** | Range, scaling, noise, filtering, response delay, quantization | Out of range, stuck value, drift, bad quality, wire break |
| **Discrete sensors (photoeye, proximity)** | Detection geometry and timing, debouncing, false triggers | Blocked, misaligned, intermittent |
| **Analyzers** | Sample delay, update interval | Stale data, failure |

#### Valve Position Dynamics

A rate-limited actuator can be modeled as

$$\dot{x}=\mathrm{clamp}\!\left(\frac{x_{cmd}-x}{T_{f}},\ -\frac{1}{T_{stroke}},\ +\frac{1}{T_{stroke}}\right)$$

where $x$ is the normalized position (0 to 1), $T_f$ is a response time constant, and $T_{stroke}$ is the full-stroke time. This captures both the lag and the speed limit.

```mermaid
stateDiagram-v2
    [*] --> Closed
    Closed --> Opening: Command open
    Opening --> Open: Travel complete (stroke time elapsed)
    Opening --> Closing: Command close
    Open --> Closing: Command close
    Closing --> Closed: Travel complete
    Closing --> Opening: Command open
    Opening --> Stuck: Fault injected
    Closing --> Stuck: Fault injected
    Stuck --> Closed: Fault cleared and homed
```

#### Sensor Models

A transmitter output can be modeled as

$$y_{meas}(t)=\mathrm{quantize}\Big(\mathrm{filter}\big(y_{true}(t-\theta_s)\big)+n(t)+b\Big)$$

with sensor delay $\theta_s$, first-order filtering, additive noise $n(t)$, bias or drift $b$, and quantization. For an analog-to-digital converter with $n_{bits}$ over a span, the resolution is

$$LSB=\frac{\text{span}}{2^{n_{bits}}}$$

For example, a 12-bit conversion over a 0 to 100 percent span has a resolution of about $100/4096\approx0.0244$ percent per count. Seed random noise generators so that test runs remain reproducible.

#### Example: Simulated Pneumatic Cylinder in IEC 61131-3 Structured Text

This block imitates a double-acting cylinder with a defined stroke time and end switches, and lets a test inject a stuck cylinder or a failed switch. Data types, timing sources, and `MIN` and `MAX` availability vary by platform.

```iecst
FUNCTION_BLOCK FB_SimCylinder
VAR_INPUT
    CmdExtend      : BOOL;          // valve command from the controller (TRUE = extend)
    CycleTimeMs    : REAL;          // elapsed time since the last execution, in ms
    StrokeTimeMs   : REAL := 800.0; // full-stroke travel time, in ms
    FaultStuck     : BOOL;          // injected fault: piston does not move
    FaultSwitchExt : BOOL;          // injected fault: extended end switch never signals
END_VAR
VAR_OUTPUT
    Position       : REAL := 0.0;   // 0.0 = retracted, 1.0 = extended
    SwRetracted    : BOOL := TRUE;
    SwExtended     : BOOL := FALSE;
END_VAR
VAR
    stepSize       : REAL;
END_VAR

IF StrokeTimeMs > 0.0 THEN
    stepSize := CycleTimeMs / StrokeTimeMs;
ELSE
    stepSize := 1.0;
END_IF

IF NOT FaultStuck THEN
    IF CmdExtend THEN
        Position := MIN(1.0, Position + stepSize);
    ELSE
        Position := MAX(0.0, Position - stepSize);
    END_IF
END_IF

SwRetracted := (Position <= 0.02);
SwExtended  := (Position >= 0.98) AND (NOT FaultSwitchExt);
```

With a 10 ms execution period and an 800 ms stroke, each execution advances the position by 0.0125, so the extended switch asserts after 79 executions (about 790 ms). Floating-point behavior may shift this by one execution on some platforms.

---

### Machine Simulation Fundamentals

#### Rigid-Body and Drive Dynamics

A rotating axis with inertia $J$, viscous friction $b$, motor torque $T_m$, and load torque $T_L$ obeys

$$J\,\dot{\omega}=T_m-b\,\omega-T_L$$

Through a gearbox with ratio $N$ (motor revolutions per load revolution), the load inertia seen by the motor is

$$J_{refl}=\frac{J_L}{N^2}$$

and the inertia ratio $J_L/(N^2J_m)$ is a common indicator of how difficult an axis is to control. High ratios usually need careful drive tuning, and the simulation should include the drive's current limit and speed ramp so the controller sees realistic response.

#### Trapezoidal Motion Profiles

Point-to-point motion with maximum velocity $v_{max}$ and constant acceleration $a$ has an acceleration phase, an optional constant-velocity phase, and a deceleration phase. The distance covered while accelerating to $v_{max}$ and decelerating back to rest is

$$d_{ramp}=\frac{v_{max}^2}{a}$$

If the move distance $d\ge d_{ramp}$, the profile is **trapezoidal** with total time

$$t_{total}=\frac{2v_{max}}{a}+\frac{d-d_{ramp}}{v_{max}}$$

Otherwise it is **triangular** with peak velocity and total time

$$v_{peak}=\sqrt{a\,d},\qquad t_{total}=\frac{2v_{peak}}{a}$$

**Example**

```python
import math


def move_time(d, vmax, a):
    d_ramp = vmax ** 2 / a                 # accel + decel distance at full speed
    if d >= d_ramp:                        # trapezoidal profile
        t_acc = vmax / a
        t_cruise = (d - d_ramp) / vmax
        return 2 * t_acc + t_cruise, vmax
    v_peak = math.sqrt(a * d)              # triangular profile
    return 2 * v_peak / a, v_peak


for d in (400, 100):
    t, v = move_time(d, 500.0, 2000.0)     # mm, mm/s, mm/s^2
    print(f"d={d} mm -> t={t:.3f} s, peak v={v:.1f} mm/s")
```

**Output**



```
d=400 mm -> t=1.050 s, peak v=500.0 mm/s
d=100 mm -> t=0.447 s, peak v=447.2 mm/s
```

Such calculations let a simulation predict axis timing before hardware exists. Real drives may apply jerk limits (S-curves), which lengthen the move slightly, so confirm the profile type against the actual drive or motion controller.

#### Discrete-Event Machine Behavior

Material-handling and packaging models track **entities** (products, containers, pallets) moving through stations. Typical elements:

- **Sources and sinks** that create and remove products at defined rates.
- **Conveyors** with speed, length, accumulation, and sensor positions.
- **Stations** with processing times and failure behavior.
- **Sensors** that trigger when an entity crosses a defined position (photoeye ray, proximity zone).
- **Actuators** (pushers, diverters, grippers) with travel times.
- **Buffers and queues** with capacity limits.

A conveyor sensor timing relationship is useful for checking logic. For a product of length $L_p$ moving at speed $v$ past a photoeye, the sensor is blocked for

$$t_{block}=\frac{L_p}{v}$$

so debounce filters in the PLC must be shorter than this time, or short products will be missed. A simulation with realistic product dimensions and belt speeds exposes such mismatches.

#### Cycle Time and Throughput

For a station with cycle time $t_c$ (seconds per part), the ideal throughput is

$$R=\frac{3600}{t_c}\ \text{parts per hour}$$

In a serial line, throughput is limited by the slowest station (the bottleneck), and buffers absorb short-term variation. Machine simulations can estimate whether the control logic and mechanism timing meet a target rate. Estimates depend on the accuracy of mechanism times, so treat them as indicative until validated against the real machine.

#### Geometry, Kinematics, and Collision Checking

3D virtual commissioning tools import CAD geometry and define joints, kinematics, sensors, and collision bodies. They can show whether a sequence causes a collision, whether a gripper reaches a pick position, or whether a safety zone is violated. Sensor models in 3D tools are often based on geometric intersection tests. Check how each tool detects collisions, and avoid trusting results for clearances smaller than the tool's geometric tolerance.

#### Physics Engines

Rigid-body physics engines add gravity, contact, and friction, which matter for part handling, jams, and tipping. They introduce additional tuning parameters (friction, restitution, solver iterations) and may behave differently from real products. Use them where contact behavior is part of the question, and otherwise prefer kinematic models for speed and determinism.

---

### Hybrid Systems: Combining Continuous and Discrete Behavior

Many plants mix both. Examples:

- A filler where discrete container movement triggers a continuous product flow and level change.
- A batch reactor whose sequence steps (discrete) start heating (continuous).
- A drive with continuous speed dynamics and discrete fault states.

Guidance for hybrid models:

- Keep discrete state in explicit state machines so transitions are testable.
- Detect events (a level crossing a threshold) at the step where they occur, and decide whether to interpolate the exact crossing time.
- Avoid chattering around thresholds by using hysteresis in the model where the real device has it.
- Reinitialize continuous states deliberately at discrete transitions, and document each reset.

---

### Connecting the Model to the Controller

#### Signal Interface Specification

Define the interface as a controlled document, derived from the project I/O list, so both the program and the model use the same names and scaling.

**Example**

```yaml
signals:
  - name: LT101_Level
    direction: model_to_plc
    datatype: INT           # raw analog counts
    scaling: {raw_min: 0, raw_max: 27648, eng_min: 0.0, eng_max: 5.0, unit: m}
    quality: supported      # bad-quality injection allowed
    model_source: Tank101.level
  - name: XV101_CmdOpen
    direction: plc_to_model
    datatype: BOOL
    model_sink: Valve101.cmd_open
  - name: XV101_FbOpen
    direction: model_to_plc
    datatype: BOOL
    model_source: Valve101.limit_open
    fault_injection: [stuck_false, stuck_true, delayed]
```

Raw counts and scaling ranges are platform-specific, so take them from your hardware configuration. Include units, ranges, and direction for every signal. A mismatch between the model interface and the real I/O list is a frequent source of late surprises, so check the two against each other automatically.

#### Synchronization Modes

| Mode | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Free-running** | Controller and model run on separate clocks and exchange data asynchronously | Closer to real-time behavior, good for demonstrations and training | Not repeatable, timing depends on host load |
| **Lockstep** | The harness advances the controller by one or more scans, then the model by the matching time | Repeatable, enables exact assertions and replay | Less realistic jitter behavior |
| **Scaled time** | Simulated time runs faster or slower than wall-clock time | Fast long-sequence testing | Requires the host to keep up, and the PLC runtime must support it |
| **Event-driven coupling** | The model steps only when the controller output changes or an event occurs | Efficient for discrete systems | Hard to combine with continuous dynamics |

For a time scale factor $S=\Delta t_{sim}/\Delta t_{wall}$, the host must complete one controller scan plus one model step within $T_{scan}/S$ of wall time to stay in step, so measure whether it actually does when using time scaling.

#### Co-Simulation with FMI

The **Functional Mock-up Interface (FMI)** standard packages a model as an FMU that exposes inputs, outputs, and parameters. A **master** algorithm advances several FMUs (and sometimes the controller) in communication steps of size $H$. Considerations:

- Data exchange only occurs at communication points, so coupling error grows with $H$, particularly for tightly coupled subsystems.
- Sequential (Gauss-Seidel style) and parallel (Jacobi style) stepping have different accuracy and parallelism properties.
- Choose $H$ no larger than the controller scan time when the model's outputs feed control decisions every scan.
- FMI versions (for example 2.0 and 3.0) differ in features, so check which versions each tool imports and exports.

#### Preserving Determinism

- Fix random seeds for noise and disturbances and log them.
- Use fixed-step solvers for lockstep tests.
- Capture initial conditions as named, version-controlled data sets.
- Record tool versions, model versions, and parameter files with every test run.
- Reset all states (model, controller retentive memory, device models) between scenarios.

---

### Model Development Workflow

```mermaid
flowchart TD
    A["Define intended use and questions to answer"] --> B["Choose fidelity level and tools"]
    B --> C["Collect source data: P&IDs, datasheets, CAD, I/O list, drive data"]
    C --> D["Define signal interface and model boundaries"]
    D --> E["Build device models and process / machine model"]
    E --> F["Verify: numerical checks, unit tests of model, step-size study"]
    F --> G["Calibrate parameters against available data"]
    G --> H["Validate against measured behavior within stated range"]
    H --> I{"Adequate for intended use?"}
    I -- "No" --> E
    I -- "Yes" --> J["Freeze and version model, document limits"]
    J --> K["Run control tests and virtual commissioning"]
    K --> L["Update model after FAT, SAT, and plant changes"]
```

#### Steps in Detail

1. **Define the intended use.** Write the questions the model must answer (for example "Does the fill sequence handle a stuck-open drain valve?"). This sets the required fidelity and the validity range.
2. **Gather data.** Use P&IDs, equipment datasheets, valve and pump curves, drive and motor parameters, CAD models, historian trends, and past commissioning records. Mark assumed values clearly.
3. **Fix the interface.** Agree on the signal list, naming, scaling, and update behavior before building, since the controller team and model team work in parallel.
4. **Build in layers.** Create device models first, then the process or machine model, then connect them. Test each layer alone.
5. **Verify the model.** Check mass and energy conservation, steady-state values against hand calculations, and sensitivity to step size.
6. **Calibrate.** Adjust uncertain parameters to match measured or specified behavior.
7. **Validate.** Compare model output to independent data and quantify the error.
8. **Document limits.** State the valid operating range, known simplifications, and untested behaviors.
9. **Control changes.** Keep models, parameter sets, and scenarios in version control, linked to the control software version they were tested with.
10. **Update with reality.** After FAT, SAT, and plant modifications, revise the model so it remains representative.

#### Model Validation Metrics

The root mean square error between measured values $y_i$ and model predictions $\hat{y}_i$ is

$$RMSE=\sqrt{\frac{1}{N}\sum_{i=1}^{N}\left(y_i-\hat{y}_i\right)^2}$$

A normalized fit percentage often used in system identification is

$$\text{Fit}=100\left(1-\frac{\lVert y-\hat{y}\rVert}{\lVert y-\bar{y}\rVert}\right)\%$$

where $\bar{y}$ is the mean of the measured data. Acceptable values depend on what the tests need to conclude. A level model for alarm testing may tolerate a larger error than a flow model used for loop tuning. Also validate qualitative behavior (direction of response, dead time, saturation) and not only a single error number.

---

### Calibration and Parameter Identification

| Method | Description | Notes |
| --- | --- | --- |
| **Datasheet values** | Use manufacturer parameters (valve $C_v$, motor inertia, pump curve) | Quick, but nominal and may not match installed conditions |
| **Step test** | Apply a step to an actuator and record the response to fit FOPDT parameters | Valid mainly near the tested operating point |
| **Historian data fitting** | Fit model parameters to recorded operating data | Requires informative data (enough excitation) |
| **Commissioning measurements** | Measure stroke times, ramp rates, and sensor delays directly | Often the most reliable for device models |
| **Expert estimation** | Use engineering judgment when data is missing | Document as an assumption, and test sensitivity to it |

**Sensitivity analysis** helps decide which uncertain parameters matter. Vary each parameter over a plausible range and observe the effect on the test outcome. If a control conclusion flips within the plausible range, treat the conclusion as unproven until the parameter is measured.

---

### Test Scenarios Using Process and Machine Models

| Category | Process examples | Machine examples |
| --- | --- | --- |
| **Nominal operation** | Normal start-up, production run, shutdown | Normal production cycle at rated speed |
| **Boundary conditions** | Minimum and maximum levels, flows, temperatures, recipe extremes | Smallest and largest products, minimum gaps, maximum speed |
| **Device faults** | Valve stuck, pump trip, transmitter failure or drift | Cylinder slow or stuck, sensor blocked, drive fault |
| **Mechanical or product faults** | Blocked line, loss of prime | Jam, missing or misaligned product, double feed |
| **Utility loss** | Loss of steam, cooling, or compressed air | Air loss during motion, power dip |
| **Mode transitions** | Manual to automatic, hold, abort, restart | Auto to manual, homing, recovery after stop |
| **Emergency behavior** | Safe-state sequences, trip response | Behavior after emergency stop and reset |
| **Disturbances** | Feed temperature or composition change | Product variation, speed changes upstream |
| **Long-run** | Extended batches, counter and timer rollover | Extended running to detect drift in product tracking |
| **Recovery** | Restart from partially completed batch | Resume with products already on the line |

Useful assertion styles include state checks at defined scans, bounded-time checks ("level exceeds the alarm limit and the alarm is active within a defined time"), and invariants checked every step (for example "two mutually exclusive valves are never open together").

**Example**

```python
def check_invariants(state: dict) -> list[str]:
    violations = []
    if state["fill_valve_open"] and state["drain_valve_open"]:
        violations.append("Fill and drain valves open together")
    if state["heater_on"] and state["tank_level"] < state["min_heater_level"]:
        violations.append("Heater on below minimum level")
    if state["conveyor_running"] and state["estop_active"]:
        violations.append("Conveyor running while emergency stop active")
    return violations
```

A harness calls this function after every step. Lockstep execution makes any violation reproducible.

---

### Virtual Commissioning

**Virtual commissioning** runs the real control program (on a simulator, emulator, or soft PLC) against a digital model of the machine or plant to find and fix problems before installation.

| Stage | Description | Typical model |
| --- | --- | --- |
| **Model-in-the-loop** | Controller logic as a model against a plant model in a modeling environment | Simulink or similar |
| **Software-in-the-loop** | Compiled PLC program on a software controller | Behavioral to physics-based |
| **Hardware-in-the-loop** | Real controller with simulated field I/O | Signal-level simulation hardware |
| **Operator-in-the-loop** | Operators or maintainers use the real HMI against the simulated plant | Full interface and dynamic model |

Benefits depend on the project: earlier detection of logic and interface errors, less on-site debugging, safer testing of crash and fault scenarios, and parallel software and hardware work. Reported time or cost savings vary widely, so measure them on your own projects instead of assuming a figure.

Limits to keep in mind:

- Only faults the model can express are found. Wiring errors, instrument calibration, mechanical misalignment, and real-world process variability still appear on site.
- Interface definitions must be stable. Changes to I/O assignments require updating both the model and the program.
- Models require effort, and over-detailed models can cost more than they save.

---

### Operator Training and HMI Validation

Plant models can drive an HMI or SCADA system without the real plant:

- **Operator training:** rehearse start-up, normal operation, and abnormal situations, including alarm floods and equipment failures.
- **Alarm rationalization:** exercise alarm settings and observe behavior during upsets.
- **HMI review:** check screen layouts, navigation, and information needs with operations staff.
- **Procedure validation:** walk through operating procedures against the simulation.

Dedicated **operator training simulators (OTS)** use high-fidelity dynamic models and often replicate the actual control system software. For simpler projects, a signal-level model connected to a soft controller and the real HMI can be enough. Check that update rates and communication behavior seen by the HMI are similar to the real system, otherwise operators may train on behavior that differs from the plant.

---

### Tool Landscape

The table is indicative and not exhaustive. Features, integrations, and licensing change between versions, so confirm in current vendor documentation.

| Category | Examples | Typical role |
| --- | --- | --- |
| **General modeling and simulation** | MATLAB/Simulink and Simscape, Modelica-based tools (OpenModelica, Dymola and others), Python with SciPy | Dynamic process and mechatronic models, FMU export, control design |
| **Dynamic process simulators** | Commercial packages from major process-software vendors (for example Aspen, AVEVA, Honeywell, and Kongsberg product lines) | Rigorous process dynamics and operator training [Unverified for specific product capabilities] |
| **Signal-level simulation** | Siemens SIMIT and similar platforms | Simulating field devices, drives, and signals against PLC logic |
| **3D machine and factory simulation** | Siemens NX Mechatronics Concept Designer and Process Simulate, Emulate3D, Visual Components, Factory I/O | Virtual commissioning, sequence and collision checks, training |
| **Physics and robotics engines** | Gazebo, PyBullet, and similar open-source engines; vendor robot simulators | Contact, grasping, and robot motion studies |
| **Discrete-event simulation** | AnyLogic and similar | Throughput, buffering, and logistics studies |
| **Controller simulators and soft PLCs** | Vendor simulators, TwinCAT, CODESYS runtimes, OpenPLC | Executing the control program under test |
| **Custom scripts** | Python, C#, or similar coupled through OPC UA, Modbus, or vendor APIs | Lightweight, automatable models for CI |

Selection questions to ask:

- Which controller platforms and protocols can the tool connect to, and at what fidelity?
- Does it support lockstep or scaled-time operation?
- Can it run headless and in parallel for automated pipelines?
- Can models be exchanged with other tools (FMI, standard CAD formats)?
- What do licensing terms allow (virtual machines, unattended use, concurrent instances)?
- Who will maintain the models over the life of the plant?

---

### Automation and Continuous Testing with Models

Plant models can serve in automated test pipelines:

- Start the soft controller and model from scripts, load the build artifact, run a scenario suite, and collect JUnit-style reports.
- Use lightweight behavioral models for fast per-commit tests and heavier physics or 3D models for nightly or release-level runs.
- Fail the pipeline if fewer scenarios than expected executed, so a silent runner failure cannot appear as a success.
- Store model versions alongside control software versions so that each result can be reproduced.
- Keep large 3D simulations out of the fast feedback path, because their startup and run times may discourage frequent use.

---

### Safety, Regulatory, and Quality Considerations

- **Functional safety.** Simulation can help review safety logic behavior, but it does not validate safety functions, certified hardware, or diagnostics. Verification and validation of safety-related systems follow the lifecycle required by the applicable standards (for example IEC 61508, IEC 61511, ISO 13849). Keep emergency stops and other hardwired safety measures out of any assumption that simulation has proven them.
- **Regulated industries.** Where simulation results contribute to validation evidence (for example GxP), the tools and models may need qualification proportionate to risk, and records must be controlled and traceable. Consult your quality unit on what evidence is acceptable.
- **Model credibility.** Treat the model like any engineering artifact: document its intended use, assumptions, validation status, and approved version.
- **Traceability.** Link scenarios and results to requirements, change requests, and the specific control software build.
- **Safe use of simulation features.** Keep simulation overrides out of production builds where possible, and never allow them on safety-related signals.

---

### Interpreting Results Responsibly

| Observation | Appropriate interpretation |
| --- | --- |
| All scenarios pass in simulation | The logic is consistent with the model and the scenarios tried. This is not proof of correct behavior in the plant. |
| A scenario fails | It may be a logic defect, a model defect, a numerical artifact, or a wrong expectation. Diagnose before changing logic. |
| A tuned loop performs well in simulation | It performs well on the model near the validated range. Retest on the real process and be ready to retune. |
| Cycle time meets the target | Mechanism times in the model met the target. Verify against measured drive and device times. |
| No collisions detected | No collisions occurred within the geometry tolerance and tested motions. |
| High scenario coverage | It reflects the scenarios written and not necessarily the real operating envelope. |

A useful habit is to attach a short **model limitations statement** to each test report listing the validity range, simplified or omitted behavior, assumed parameters, and what still needs verification on hardware and on site. A simple coverage indicator for device simulation is

$$\text{I/O simulation coverage}=\frac{N_{\text{simulated I/O points}}}{N_{\text{total I/O points}}}\times100\%$$

Coverage measures breadth of the interface, and does not indicate how accurate each simulated signal is.

---

### Common Pitfalls

- **Treating simulation success as plant readiness.** Hardware, wiring, calibration, and real process variability are not in the model.
- **Using an unvalidated model.** A wrong model can make a faulty program appear correct or a correct program appear faulty.
- **Ignoring dead time, stroke time, and sensor delay.** Controllers that work against instantaneous devices can oscillate on real ones.
- **Using a linear model for a nonlinear process** and tuning a loop that fails at other operating points.
- **Numerical artifacts mistaken for control problems**, such as instability from an oversized explicit step.
- **Unsynchronized coupling**, where free-running controller and model produce irreproducible results.
- **Modeling only nominal behavior.** Fault and disturbance scenarios provide much of the value.
- **Over-detailed models** that cost more than the problems they find.
- **Interface drift**, where model signals no longer match the current I/O list.
- **Hidden simulation switches** left active in production builds.
- **Neglecting initial conditions and restart behavior**, which are frequent sources of site problems.
- **Perfect sensors and actuators.** Noise, quantization, deadband, and stiction are what the controller will actually face.
- **Stale models** that are not updated after plant modifications, FAT, or SAT findings.
- **Relying on 3D visual plausibility** as evidence of correctness when the underlying timing or physics is unvalidated.
- **Forgetting environment resets** between scenarios, so state leaks from one test to the next.

---

**Conclusion**

Process and machine simulation gives PLC projects a way to exercise control logic against a software representation of the plant, finding sequence errors, interlock gaps, interface mismatches, and loop problems before equipment is available. Effective practice starts with a clear intended use, selects the lowest fidelity that can answer the question, includes realistic field-device behavior, uses numerically sound and synchronized time stepping, and validates the model against real data within a stated range. Process models stress continuous dynamics, nonlinearity, and dead time, while machine models stress motion, geometry, and discrete product flow, and hybrid plants need both. Results are evidence of consistency with the model and never a substitute for hardware testing, Factory and Site Acceptance Testing, or safety validation. Tool capabilities, licensing, and integration options vary by vendor and version, so verify them in current documentation and on your own test setup.

**Related Topics**

- PLC simulators, emulators, and soft PLC runtimes
- Virtual commissioning workflows and digital twins
- Hardware-in-the-loop test bench design
- Co-simulation with FMI and FMU-based model exchange
- Dynamic process modeling and system identification (step tests, FOPDT fitting)
- PID loop tuning and control performance assessment
- Motion control, servo tuning, and electronic cam profiles
- 3D kinematic and physics-based machine simulation
- Discrete-event simulation for throughput and bottleneck analysis
- Fault injection and robustness testing of control logic
- Operator training simulators and HMI/SCADA testing
- Model verification, validation, and accreditation practices
- Factory and Site Acceptance Testing strategies
- Functional safety verification and validation (IEC 61508, IEC 61511, ISO 13849)