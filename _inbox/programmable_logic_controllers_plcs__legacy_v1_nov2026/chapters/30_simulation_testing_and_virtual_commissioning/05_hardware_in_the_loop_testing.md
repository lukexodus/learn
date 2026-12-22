## Hardware in the Loop Testing


### Overview

**Hardware in the Loop (HiL) testing** connects the real PLC hardware (CPU, I/O modules, communication modules, and often the real HMI) to a simulated plant. The PLC runs its production program and production hardware configuration, but its field-side signals come from a real-time simulator, an I/O simulator, or a fieldbus emulator instead of from real sensors, actuators, and drives.

The PLC cannot tell whether its inputs come from a machine or from a simulator, provided the signal types, levels, timing, and protocols are reproduced faithfully. This makes HiL the verification step that sits between pure software simulation and the real machine.

**Key Points**

- HiL tests the **real controller hardware**, real firmware, real task configuration, and real communication stack against a **simulated plant**.
- It verifies what Software in the Loop (SiL) testing cannot: authentic scan time, task and interrupt behavior, fieldbus configuration, hardware configuration, I/O module behavior, and real HMI connectivity.
- It does not verify field wiring, real device parameterization, mechanical behavior, sensor installation, or final safety function validation on the real machine.
- Result quality depends on **plant-model fidelity**, **signal-interface fidelity**, and **timing synchronization** between the PLC and the simulator.
- HiL is more expensive to set up than SiL, so it is usually reserved for validation steps where hardware realism matters, and SiL regression suites are reused on it.

### Terminology

| Term | Meaning |
| --- | --- |
| Device under test (DUT) | The PLC hardware plus its loaded program and configuration |
| HiL simulator | A computing platform that runs the plant model and exchanges signals with the DUT |
| Signal conditioning | Circuits that adapt simulator signal levels to the PLC's I/O characteristics (voltage level, current loop, isolation) |
| Fieldbus emulator | A device or software that behaves like remote I/O, drives, or sensors on a fieldbus such as PROFINET, EtherCAT, or EtherNet/IP |
| Breakout box / patch panel | A wiring interface that allows signals to be connected, interrupted, or faulted between DUT and simulator |
| Real-time simulation | Model execution with a guaranteed fixed step time, where each step finishes within its deadline |
| Fault insertion unit (FIU) | Hardware that deliberately creates electrical faults such as open circuit, short circuit, or cross-connection on signal lines |
| Restbus simulation | Emulation of the other nodes of a network so the DUT sees a complete bus. The term originates from automotive practice and applies to industrial networks as well |
| I/O image | The memory area holding the process input values latched at scan start and output values written at scan end |

### Position in the X-in-the-Loop Family

| Mode | Control side | Plant side | Typical purpose |
| --- | --- | --- | --- |
| Model in the Loop (MiL) | Control model | Simulated | Concept validation |
| Software in the Loop (SiL) | PLC code on a soft PLC or virtual controller | Simulated | Logic verification and regression |
| **Hardware in the Loop (HiL)** | **Real PLC hardware and configuration** | **Simulated, via real I/O or a fieldbus emulator** | **Real timing, hardware configuration, communication, HMI integration** |
| Reality in the loop (hybrid) | Real PLC | Mix of real devices (e.g., real drive or robot) and simulated ones | Critical devices with real behavior |
| Site testing | Real PLC | Real machine | Wiring, calibration, tuning, safety validation, acceptance |

### What HiL Can and Cannot Verify

| Aspect | Verified by HiL? | Remarks |
| --- | --- | --- |
| Control logic and sequences | Yes | Same as SiL, with the real CPU |
| Scan time, task load, watchdog margins | Yes | Real CPU timing, but only with a realistic program and communication load |
| Task priorities, interrupts, cyclic OB/task behavior | Yes | Real scheduler |
| Memory usage and retentive data behavior | Yes | Real CPU limits |
| Hardware configuration (module types, addresses, parameters) | Yes | Only if the real modules are used or faithfully emulated |
| Fieldbus configuration and device naming | Largely | Depends on how completely the simulator emulates the real devices |
| Communication behavior (PLC-to-PLC, PLC-to-HMI, OPC UA, MES) | Largely | Real stack, network load realism depends on the setup |
| Analog scaling and I/O module behavior | Yes, if real I/O modules are wired to the simulator | Accuracy limited by simulator output and measurement hardware |
| Technology objects (motion, PID, counters) | Partly | Real PLC functions, but plant dynamics depend on model fidelity |
| Safety program logic | Partly | Logic can be exercised, but validation of safety functions with real devices remains mandatory |
| Field wiring and terminal assignment | No | Requires loop checks on site |
| Real device parameters (drives, sensors) | Only for real devices included in the loop | Otherwise emulated |
| Mechanical effects, product behavior, wear | No | Not represented in the model unless explicitly modeled |
| EMC, grounding, power quality | No | Physical effects |

### Architecture of a HiL Test Bench

A HiL bench has these layers:

1. **DUT**: PLC CPU, I/O modules (or remote I/O), communication modules, power supply, and optionally the real HMI panel.
2. **Interface layer**: the connection between DUT and simulator. It can be hardwired I/O, a fieldbus connection, or a mix.
3. **HiL simulator**: real-time plant model and device models.
4. **Test automation layer**: sequencing, stimuli, fault insertion, assertions, logging.
5. **Supervision and reporting**: result storage, traceability, and traces.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 470" width="820" height="470" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="820" height="470" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Hardware in the Loop Test Bench (svg_diagram)</text>
<rect x="20" y="50" width="780" height="76" rx="6" fill="#fdf3e3" stroke="#a76a12" stroke-width="1.5" />
<text x="410" y="72" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Test Automation and Supervision (PC)</text>
<text x="410" y="94" text-anchor="middle" fill="#1a1a1a">Test sequencer | Fault insertion control | Assertions | Data logging | Reports</text>
<text x="410" y="112" text-anchor="middle" fill="#1a1a1a">Traceability to requirements</text>
<rect x="20" y="190" width="300" height="130" rx="6" fill="#fdecec" stroke="#a33a3a" stroke-width="1.5" />
<text x="170" y="212" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Device Under Test (real hardware)</text>
<text x="170" y="236" text-anchor="middle" fill="#1a1a1a">PLC CPU and production program</text>
<text x="170" y="256" text-anchor="middle" fill="#1a1a1a">I/O modules, communication modules</text>
<text x="170" y="276" text-anchor="middle" fill="#1a1a1a">Real HMI panel (optional)</text>
<text x="170" y="296" text-anchor="middle" fill="#1a1a1a">Real hardware configuration</text>
<rect x="500" y="190" width="300" height="130" rx="6" fill="#e8f4ea" stroke="#2f6b3a" stroke-width="1.5" />
<text x="650" y="212" text-anchor="middle" font-weight="bold" fill="#1a1a1a">HiL Simulator (real-time)</text>
<text x="650" y="236" text-anchor="middle" fill="#1a1a1a">Plant and process models</text>
<text x="650" y="256" text-anchor="middle" fill="#1a1a1a">Sensor, actuator, drive models</text>
<text x="650" y="276" text-anchor="middle" fill="#1a1a1a">Fixed step time, deadline monitoring</text>
<text x="650" y="296" text-anchor="middle" fill="#1a1a1a">Fieldbus / I/O emulation</text>
<rect x="340" y="212" width="140" height="86" rx="6" fill="#f3eefa" stroke="#5a3d82" stroke-width="1.5" />
<text x="410" y="234" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Interface</text>
<text x="410" y="254" text-anchor="middle" fill="#1a1a1a">Signal conditioning</text>
<text x="410" y="272" text-anchor="middle" fill="#1a1a1a">Fault insertion</text>
<text x="410" y="290" text-anchor="middle" fill="#1a1a1a">Breakout panel</text>
<line x1="320" y1="255" x2="338" y2="255" stroke="#37506b" stroke-width="1.5" marker-start="url(#hil_arr)" marker-end="url(#hil_arr)" />
<line x1="482" y1="255" x2="498" y2="255" stroke="#37506b" stroke-width="1.5" marker-start="url(#hil_arr)" marker-end="url(#hil_arr)" />
<text x="410" y="186" text-anchor="middle" font-size="11" fill="#1a1a1a">Digital / analog I/O and fieldbus</text>
<line x1="170" y1="126" x2="170" y2="190" stroke="#37506b" stroke-width="1.5" marker-start="url(#hil_arr)" marker-end="url(#hil_arr)" />
<text x="180" y="162" font-size="11" fill="#1a1a1a">download / monitor / force</text>
<line x1="650" y1="126" x2="650" y2="190" stroke="#37506b" stroke-width="1.5" marker-start="url(#hil_arr)" marker-end="url(#hil_arr)" />
<text x="660" y="162" font-size="11" fill="#1a1a1a">scenario / model faults</text>
<line x1="410" y1="126" x2="410" y2="212" stroke="#37506b" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#hil_arr)" />
<text x="418" y="150" font-size="11" fill="#1a1a1a">electrical fault control</text>
<rect x="20" y="360" width="360" height="84" rx="6" fill="#eef3f8" stroke="#37506b" stroke-width="1.5" />
<text x="200" y="384" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Engineering and Network Tools</text>
<text x="200" y="406" text-anchor="middle" fill="#1a1a1a">PLC engineering software, HMI runtime</text>
<text x="200" y="426" text-anchor="middle" fill="#1a1a1a">OPC UA clients, network analyzer</text>
<line x1="170" y1="320" x2="170" y2="360" stroke="#37506b" stroke-width="1.5" marker-start="url(#hil_arr)" marker-end="url(#hil_arr)" />
<rect x="440" y="360" width="360" height="84" rx="6" fill="#ffffff" stroke="#555555" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="620" y="384" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Real Machine (later, on site)</text>
<text x="620" y="406" text-anchor="middle" fill="#1a1a1a">Same program and configuration deployed</text>
<text x="620" y="426" text-anchor="middle" fill="#1a1a1a">Wiring, tuning, safety validation remain</text>
<line x1="380" y1="402" x2="438" y2="402" stroke="#555555" stroke-width="1.2" stroke-dasharray="4 3" marker-end="url(#hil_arr)" />
</svg>

### Interface Options Between PLC and Simulator

The choice of interface determines what the bench can verify and how much it costs.

| Interface type | Description | Verifies | Limitations |
| --- | --- | --- | --- |
| Hardwired discrete I/O | Simulator digital outputs wired to PLC digital input modules, and PLC outputs read by simulator inputs | Real I/O modules, channel mapping, input filters, module diagnostics | Many channels needed, wiring effort, limited to the signal count of the bench |
| Hardwired analog I/O | Simulator analog outputs to PLC analog input modules (0–10 V, 4–20 mA, RTD/TC emulation), and PLC analog outputs measured by the simulator | Scaling, range checks, wire-break detection, module diagnostics | Accuracy, resolution, and bandwidth are limited by simulator hardware. Thermocouple and RTD emulation need special equipment |
| High-speed signals | Encoder (A/B/Z), pulse trains, PWM emulation | Counter and positioning functions | Needs simulator hardware with sufficient timing resolution |
| Fieldbus emulation | Simulator acts as remote I/O, drives, or sensors on PROFINET, EtherCAT, EtherNet/IP, Modbus TCP, or similar | Hardware configuration, device naming, cyclic data layout, diagnostics, watchdogs | Emulator fidelity differs by product. Device-specific acyclic services and diagnostics are often incompletely emulated |
| Real devices in the loop | Real drives, remote I/O, or HMI connected, while the rest is simulated | Real device behavior, parameters, device diagnostics | Cost, space, and electrical or mechanical safety of the devices |
| Network gateway (OPC UA, Modbus TCP) to the model | Tags exchanged via a protocol | Communication layer to supervisory systems | Higher latency and jitter than direct I/O |

**Selection guidance**

- Use **hardwired I/O** when the I/O modules, their diagnostics, and signal levels are part of the verification scope.
- Use **fieldbus emulation** when the I/O is distributed and the hardware configuration is the focus.
- Use **real devices** only where their behavior is critical (for example, a complex drive with an integrated safety function).

### Timing and Synchronization

#### Why Timing Matters

The PLC works in a scan cycle with input latching and output update. The simulator has its own step time. Together they form a sampled loop whose behavior depends on the time relations between PLC scan, fieldbus update, and model step.

#### Loop Delay Model

The effective input-to-output delay seen from the plant is the sum of all delays in the loop:

$$T_{loop} \approx T_{in\_filter} + T_{bus} + T_{scan} + T_{out\_update} + T_{sim\_step}$$

where $T_{in\_filter}$ is the input filter or module delay, $T_{bus}$ the fieldbus update time, $T_{scan}$ the PLC cycle time, $T_{out\_update}$ the output module or bus update delay, and $T_{sim\_step}$ the simulator step time.

Worst-case response of an output to a changed input, assuming asynchronous update of all stages, is roughly

$$t_{resp,max} \approx 2\,T_{scan} + 2\,T_{bus} + T_{in\_filter} + T_{out\_update} + T_{sim\_step}$$

The multiplication factors reflect that an event can arrive just after the input image was latched, and the update cycles of bus and simulator are not aligned with the scan. [Inference: exact relationships depend on the PLC family, the bus mode (isochronous or free-running), and whether the output update is synchronized to the task.]

#### Sampling Constraint for Short Signals

A detector pulse of width $t_{det}$ must be observable by every stage. With a safety factor $k$ (commonly 2 or higher, [Inference: choose per risk tolerance]):

$$t_{det} \ge k\,\max\!\big(T_{scan},\,T_{bus},\,T_{sim\_step}\big)$$

For a sensor zone of length $L_s$ passed at speed $v$, $t_{det} = L_s / v$. For $L_s = 0.02\,\text{m}$ and $v = 1\,\text{m/s}$, $t_{det} = 20\,\text{ms}$. With $k = 4$ the slowest stage must update at 5 ms or faster. Otherwise the model must widen the zone, reduce the speed, or use dedicated high-speed inputs or interrupt-driven tasks.

#### Simulation Step Selection

The plant model must be integrated with a step small enough to resolve its fastest dynamics. As a rule of thumb for fixed-step solvers, the step is a fraction of the smallest relevant time constant $\tau_{min}$:

$$T_{sim\_step} \le \frac{\tau_{min}}{10}$$

[Inference: the factor 10 is a common engineering practice rather than a standard, and depends on the solver and accuracy requirements.]

For a first-order element discretized with forward Euler

$$y_{k+1} = y_k + \frac{\Delta t}{\tau}\,\big(K\,u_k - y_k\big)$$

stability requires $\Delta t < 2\tau$. In practice $\Delta t \ll \tau$ is used for accuracy.

#### Real-Time Deadline Monitoring

A real-time model must complete each step within its period. The step utilization is

$$U = \frac{T_{exec}}{T_{sim\_step}}$$

where $T_{exec}$ is the execution time of one model step. Keep $U$ well below 1 (a common design margin is under 0.7 or lower, [Inference: margin choice is project-specific]). Count and log **overruns**. A test run that contains overruns should be treated as invalid for timing-related conclusions.

#### Synchronization Options

| Option | Description | Remarks |
| --- | --- | --- |
| Free-running | PLC and simulator run on their own clocks | Simple. Jitter and aliasing must be tolerated, and tests need tolerance bands |
| Cycle-synchronous via fieldbus | Simulator acts as a bus device and exchanges data in the bus cycle (for example, isochronous modes where available) | Better determinism. Requires support by PLC and emulator |
| Clock-synchronized | Time sources are aligned, for example with IEEE 1588 (PTP) | Useful for multi-node benches. Support depends on products |
| Triggered execution | An output or interrupt from the PLC triggers the simulator step | Rare in PLC benches. Requires dedicated hardware |

HiL benches normally run in **real time** (time scale of 1). Time scaling, which is practical in SiL, is generally not possible because the PLC hardware timers, bus cycles, and field devices run on real clocks.

```mermaid
sequenceDiagram
    participant PLC as PLC CPU (real)
    participant IOM as I/O modules or bus
    participant SIM as HiL simulator (real-time)
    participant TST as Test automation
    TST->>SIM: Load scenario, set fault parameters
    loop Every simulator step
        SIM->>IOM: Drive simulated sensor signals
        IOM->>PLC: Input image (latched at scan start)
        PLC->>PLC: Execute program for one scan
        PLC->>IOM: Output image (written at scan end)
        IOM->>SIM: Measured actuator commands
        SIM->>SIM: Integrate plant model by one step
    end
    TST->>PLC: Read variables, diagnostics (monitor)
    TST->>TST: Evaluate assertions, store results
```

### Plant Model Requirements

| Model element | Typical content | Fidelity driver |
| --- | --- | --- |
| Sensors | Boolean zones with delay and hysteresis, analog sensors with noise, offset, and range limits | Debounce, filter, and plausibility logic in the PLC |
| Actuators | Valves with travel time, cylinders with speed and end stops, motors with start-up and run feedback | Supervision timers and feedback logic |
| Drives | Speed ramps, torque limits, status and fault bits, bus telegrams | Drive interface and fault handling |
| Mechanics | Kinematics, collisions, mass and friction | Handling and positioning sequences |
| Process | Mass and energy balances, flows, pressures, temperatures | Control loops and batch phases |
| Network participants | Remote I/O, drives, other PLCs, gateways | Hardware configuration and communication tests |

**Tank mass balance** (a common process building block) with cross-section $A$, inflow $Q_{in}$, and outflow $Q_{out}$:

$$A\,\frac{dh}{dt} = Q_{in} - Q_{out} \quad\Rightarrow\quad h_{k+1} = h_k + \frac{\Delta t}{A}\,\big(Q_{in,k} - Q_{out,k}\big)$$

**Thermal first-order model** of a heated zone with gain $K$ (in degrees per percent power) and time constant $\tau$:

$$T_{k+1} = T_k + \frac{\Delta t}{\tau}\Big(T_{amb} + K\,P_k - T_k\Big)$$

where $P_k$ is the heater power command in percent and $T_{amb}$ is the ambient temperature.

Models must reproduce the **signal-level reality** of the real devices: NC versus NO polarity, PNP versus NPN type, 4–20 mA scaling, and the raw integer representation the PLC would read. Mistakes here are a common reason for results that pass on the bench but fail on site.

### Analog Signal Handling

For a 4–20 mA input module with raw range $[N_{min}, N_{max}]$ (for example, 0 to 27648 on many PLC analog modules, where the nominal range maps to 4–20 mA), the raw value for a current $I$ is

$$N = N_{min} + \frac{I - 4\,\text{mA}}{16\,\text{mA}}\,\big(N_{max,nom} - N_{min}\big)$$

where $N_{max,nom}$ is the raw value at 20 mA. The engineering value for a transmitter spanning $[X_{lo}, X_{hi}]$ is

$$X = X_{lo} + \frac{I - 4\,\text{mA}}{16\,\text{mA}}\,\big(X_{hi} - X_{lo}\big)$$

Raw ranges and over-range behavior differ between vendors and module types, so check the module documentation.

**Resolution and quantization error.** A simulator output with $b$ bits over a full-scale range $FS$ has a resolution of

$$\Delta = \frac{FS}{2^b - 1}$$

For a 16-bit output at 24 mA full scale, $\Delta \approx 0.37\,\mu\text{A}$. This is normally far below the PLC module's own resolution, but cheaper simulator outputs (for example, 12-bit) may introduce visible steps in a control loop. [Inference: the impact depends on the control loop sensitivity.]

**Wire-break and over-range tests.** Set simulated currents below 4 mA (for example, 1 mA or 0 mA, depending on the module's wire-break threshold) and above 20 mA to verify that the PLC's diagnostics and substitute-value logic respond as designed.

### Fault Insertion

Fault insertion verifies detection, containment, and recovery. Two layers exist:

| Layer | Methods | Examples |
| --- | --- | --- |
| Model-level (logical) faults | Parameters in the plant model | Sensor stuck, valve stuck, delayed feedback, drifting analog value, drive fault bit, product jam |
| Electrical faults | Fault insertion unit, relays, or switchable breakout | Open circuit, short to 0 V, short to 24 V, cross-connection between channels, module removal |
| Communication faults | Emulator or network tools | Device disappears, packet loss, delayed packets, duplicated device name, bus cable break |
| Power faults | Controlled power switching | Brownout, power loss to a rack, restart of the PLC while the plant model continues |

Evaluate each fault for three outcomes:

1. **Detected**: an alarm, diagnostic, or fault state results within the specified time.
2. **Contained**: outputs go to a safe state, with no hazardous combination.
3. **Recoverable**: a defined reset or restart path returns the system to a known state.

Electrical fault insertion on a bench that contains real power devices must be performed under a documented risk assessment and by trained personnel. Fault conditions can damage modules.

### Safety Considerations for the Bench

- **No real actuators** are connected to the PLC outputs during pure HiL testing, or they are separated by an interlocked disconnect.
- **Isolate the networks**: the bench network must not be connected to production networks. Check IP addresses and device names to avoid name or address collisions with real equipment.
- **Verify the download target** before every download. Downloading test configuration to a PLC in operation can have severe consequences.
- **Fail-safe by design**: a bench power loss or model failure must not generate hazardous states at connected real devices.
- **Mains and 24 V wiring** must follow the same electrical safety practices as a control panel.
- **Safety functions** can be exercised on the bench (for example, logic and response to simulated safety inputs), but their validation per the applicable machine safety standards must take place on the real machine with real devices. Support for simulating safety I/O differs by product.

### Workflow

```mermaid
flowchart TD
    A["Define scope: what hardware and what behavior must be verified"] --> B["Select interface: hardwired I/O, fieldbus emulation, real devices"]
    B --> C["Design the bench: I/O count, signal conditioning, networks, safety"]
    C --> D["Build and parameterize the plant model"]
    D --> E["Map signals from the I/O list and check point by point"]
    E --> F["Validate the bench: loopback test and model plausibility"]
    F --> G{"Bench credible?"}
    G -- "No" --> D
    G -- "Yes" --> H["Download production program and hardware configuration"]
    H --> I["Run functional, timing, communication, and fault tests"]
    I --> J{"All tests passed?"}
    J -- "No" --> K["Analyze: PLC logic, configuration, model, or test"]
    K --> I
    J -- "Yes" --> L["Archive baseline, results, and bench configuration"]
    L --> M["Transfer to site: wiring, calibration, tuning, safety validation"]
```

**Step-by-step procedure**

1. **Define scope and acceptance criteria.** Decide which hardware elements and behaviors are in scope (for example, scan time under load, hardware configuration, fieldbus startup, alarm timing).
2. **Select the interface strategy.** Hardwire only what must be hardwired.
3. **Prepare the bench.** Mount the PLC and modules, wire the interface, and set up power, networks, and safety measures.
4. **Build the plant model** and generate the signal mapping from the I/O list (single source of truth).
5. **Perform a loopback check.** Drive each simulator output in turn and verify that the correct PLC input channel responds. Do the reverse for PLC outputs. This catches mapping and polarity errors early.
6. **Validate the bench and the model** against reference data (for example, known stroke times, expected process gains).
7. **Download the production project**, including hardware configuration and network parameters.
8. **Run test cases** derived from requirements and hazard analysis, including timing, communication, restart, and fault tests.
9. **Record data** with timestamps for PLC variables, simulated signals, and diagnostics.
10. **Fix, re-download, and regress.** Re-run the suite after every program or configuration change.
11. **Freeze and archive** the baseline: program, configuration, model, mapping, scripts, results, and tool versions.
12. **Hand over to site commissioning** with a list of covered and uncovered items.

### Test Categories Specific to HiL

| Category | Purpose | Examples |
| --- | --- | --- |
| Scan time and load | Measure real cycle time and headroom | Maximum scan time under worst-case scenario (all axes active, alarm flood, recipe download) |
| Watchdog and task overrun | Verify behavior when limits are approached | Artificially increase load and confirm the response without relying on a real fault |
| Start-up and restart | Verify cold start, warm start, power-up, and retentive data | Power cycle during each machine state, restart with plant model in mid-process |
| Hardware configuration | Verify module addressing, parameters, and device names | Download to a clean CPU, check that all modules and devices come online |
| Fieldbus behavior | Verify device failure, recovery, and diagnostics | Remove a remote I/O device and confirm alarm, substitute values, and automatic re-integration |
| I/O module behavior | Verify scaling, filters, wire-break, and diagnostics | Analog under-range and over-range, channel faults |
| HMI and SCADA integration | Verify screens, alarms, recipes, and user rights with the real HMI | Alarm acknowledgment, recipe transfer, communication loss indication |
| Communication to other systems | Verify OPC UA, MES, and PLC-to-PLC links | Reconnect behavior, data quality flags |
| Closed-loop control | Evaluate controller response against a process model | Step response, disturbance rejection, limit behavior (with a validated model) |
| Interlock and sequence | Same logic checks as in SiL, now on the real CPU | Permissives, mode changes, simultaneous commands |
| Endurance | Detect memory growth and sporadic faults | Several hours or days of repeated production cycles. Duration is project-specific |

### Metrics from the Bench

**Scan-time statistics** collected from the CPU diagnostics or from a trace:

$$\bar{T}_{scan} = \frac{1}{N}\sum_{i=1}^{N} T_{scan,i}$$



$$\sigma_{scan} = \sqrt{\frac{1}{N-1}\sum_{i=1}^{N}\big(T_{scan,i} - \bar{T}_{scan}\big)^2}$$

Track the **maximum** as well as the mean. Real-time behavior is governed by worst cases, not averages. Document the load scenario in which the maximum was observed.

**Scan-time margin** relative to the configured limit (task cycle time or watchdog time $T_{wd}$):

$$M = 1 - \frac{T_{scan,max}}{T_{wd}}$$

A larger $M$ gives more tolerance for additional code, communication load, and variants. The required margin is project-specific. [Inference: practical design margins of 30–50% or more are common in industry practice, but no universal value applies.]

**Model validation error** against measurements:

$$e_{rel} = \frac{\lvert y_{sim} - y_{real} \rvert}{y_{real}} \times 100\%$$



$$\text{RMSE} = \sqrt{\frac{1}{N}\sum_{i=1}^{N}\big(y_{sim,i} - y_{meas,i}\big)^2}$$

**Test effectiveness** of the HiL phase:

$$DDP_{HiL} = \frac{N_{HiL}}{N_{HiL} + N_{site}} \times 100\%$$

where $N_{HiL}$ is the number of defects found on the HiL bench that SiL did not find, and $N_{site}$ the number found afterward on site.

### Example 1: Loopback Check and Mapping Verification

Before any functional test, verify the signal path point by point. The procedure below uses an automated check where the simulator exposes a scripting interface and the PLC variables can be read. The adapter classes are placeholders for the vendor-specific APIs of the simulator and the PLC. Names and signatures are illustrative.

```python
"""loopback_check.py - verify simulator-to-PLC signal mapping on a HiL bench (illustrative)."""
import csv
import time

SETTLE_S = 0.25   # Must exceed (filter + bus + scan + simulator step) by a margin


def run_loopback(sim, plc, io_list_csv):
    """
    sim : adapter with set_output(channel, value) and get_input(channel)
    plc : adapter with read(tag) and write(tag, value)
    io_list_csv columns: signal, direction, sim_channel, plc_tag, type
    direction: 'to_plc' (simulator drives PLC input) or 'from_plc' (PLC drives simulator input)
    """
    results = []
    with open(io_list_csv, newline="") as f:
        rows = list(csv.DictReader(f))

    for row in rows:
        name, direction = row["signal"], row["direction"]
        ch, tag = row["sim_channel"], row["plc_tag"]
        if row["type"] != "BOOL":
            continue                       # Analog signals use a separate range check

        ok = True
        for state in (True, False):
            if direction == "to_plc":
                sim.set_output(ch, state)
                time.sleep(SETTLE_S)
                ok &= (bool(plc.read(tag)) == state)
            else:
                plc.write(tag, state)      # Requires a defined, safe test mode in the DUT
                time.sleep(SETTLE_S)
                ok &= (bool(sim.get_input(ch)) == state)

        results.append((name, "PASS" if ok else "FAIL"))

    return results
```

**Notes**

- Only one signal at a time is toggled, so a crossed wire shows up as another signal responding. An improved version also checks that **all other** signals remain unchanged.
- Writing PLC outputs from a script requires a safe test mode inside the DUT (for example, an override layer that is part of the bench-specific configuration and is absent from the production build). Do not use forcing on the production program unless the project procedure allows it.
- The settle time follows the timing bound derived earlier. Longer values are acceptable here because the check is not time-critical.

**Output**

Illustrative result structure (exact output depends on the project):

| Signal | Direction | Result |
| --- | --- | --- |
| S101_PartPresent | to_plc | PASS |
| S102_CylExtended | to_plc | PASS |
| Y201_CylExtend | from_plc | PASS |
| Y202_CylRetract | from_plc | FAIL (channel crossed with Y203) |

### Example 2: Real-Time Plant Model on the PLC Side (Structured Text Reference Model)

Some benches use a **second, dedicated PLC or a PC-based controller** as the plant simulator. The model below is a deterministic Structured Text model of a pneumatic cylinder and an analog tank level that can run on the simulator PLC at a fixed cycle. Syntax details such as timer types and parameter passing may vary between vendors.

```pascal
FUNCTION_BLOCK FB_SimCylinder
VAR_INPUT
    xExtendCmd    : BOOL;
    xRetractCmd   : BOOL;
    rTravelTimeS  : REAL := 0.4;    // Full stroke time
    rCycleTimeS   : REAL;           // Must equal the task cycle time of the simulator PLC
    xFaultStuck   : BOOL;           // Fault injection: cylinder does not move
    xFaultExtDead : BOOL;           // Fault injection: end sensor does not switch
END_VAR
VAR_OUTPUT
    xRetracted : BOOL := TRUE;
    xExtended  : BOOL;
    rPos       : REAL := 0.0;       // 0.0 retracted .. 1.0 extended
END_VAR
VAR
    rStep : REAL;
END_VAR

rStep := rCycleTimeS / rTravelTimeS;

IF NOT xFaultStuck THEN
    IF xExtendCmd AND NOT xRetractCmd THEN
        rPos := rPos + rStep;
    ELSIF xRetractCmd AND NOT xExtendCmd THEN
        rPos := rPos - rStep;
    END_IF;
END_IF;

rPos := LIMIT(0.0, rPos, 1.0);

xRetracted := rPos <= 0.02;
xExtended  := (rPos >= 0.98) AND NOT xFaultExtDead;
```

```pascal
FUNCTION_BLOCK FB_SimTankAnalog
VAR_INPUT
    rInflowPct   : REAL;            // 0..100 % from the DUT analog output (already converted by the interface)
    xDrainOpen   : BOOL;
    rAreaM2      : REAL := 2.0;
    rQinMaxM3s   : REAL := 0.004;
    rQoutM3s     : REAL := 0.0015;
    rCycleTimeS  : REAL;
    rSpanM       : REAL := 3.0;     // Transmitter span in meters
END_VAR
VAR_OUTPUT
    rLevelM  : REAL := 0.5;
    iRawLvl  : INT;                 // Raw value for the analog output channel
    rCurr_mA : REAL;                // Simulated loop current
END_VAR
VAR
    rQin  : REAL;
    rQout : REAL;
END_VAR

rQin  := LIMIT(0.0, rInflowPct, 100.0) / 100.0 * rQinMaxM3s;
rQout := SEL(xDrainOpen, 0.0, rQoutM3s);

rLevelM := rLevelM + rCycleTimeS / rAreaM2 * (rQin - rQout);
rLevelM := LIMIT(0.0, rLevelM, rSpanM);

// 4..20 mA transmitter over 0..rSpanM, raw range 0..27648 for 4..20 mA (module-dependent)
rCurr_mA := 4.0 + 16.0 * rLevelM / rSpanM;
iRawLvl  := REAL_TO_INT(27648.0 * (rCurr_mA - 4.0) / 16.0);
```

**Design considerations**

- The simulator PLC should run these blocks in a **cyclic task with a fixed period** and a task cycle time that is small relative to the model's fastest dynamics.
- The raw value scaling must reproduce the I/O module's real behavior, including the range limits and the behavior beyond nominal range.
- Do not mix model code and production code in one project. Keep the DUT and the simulator as separate projects on separate controllers.

### Example 3: Timing Verification Test of the DUT

**Goal:** Verify that the measured response time of a safety-relevant (non-safety-rated) shutdown path, from the simulated detection of a level high-high condition to the closing command of the inlet valve, stays below 200 ms in every one of 100 repetitions.

**Procedure**

1. Configure the simulator to raise the `LevelHH` input at a defined instant, and capture the time stamp $t_0$ from the simulator clock.
2. Configure the simulator to monitor the digital output `ValveIn_Open` and record the time stamp $t_1$ when it falls.
3. Compute the response time $t_{resp} = t_1 - t_0$ for each of the $N = 100$ runs.
4. Repeat while the PLC is under its maximum communication and alarm load.
5. Evaluate maximum, mean, and standard deviation. Compare with the 200 ms limit.

For the test to be valid, the **measurement resolution** must be at least ten times finer than the limit. With a 200 ms limit, the simulator time stamp resolution should be about 20 ms or better, and a 1 ms resolution is preferable. The upper bound on the measured response includes the simulator step:

$$t_{resp,measured} \le t_{resp,PLC} + T_{sim\_step}$$

so the pass criterion should account for the simulator step.

**Output**

Illustrative result for 100 runs (values shown for the structure of the result, not measured data):

| Load case | Mean | Max | Std. deviation | Limit | Verdict |
| --- | --- | --- | --- | --- | --- |
| Idle | Value | Value | Value | 200 ms | Pass if max ≤ limit |
| Maximum load | Value | Value | Value | 200 ms | Pass if max ≤ limit |

The result is meaningful only if the load case is representative of the worst case in operation. Statistical sampling does not prove an absolute upper bound. [Inference: a worst-case analysis of the program structure and task configuration complements measured values for any timing-critical function.]

### Reuse of SiL Assets

HiL benefits from the investment in SiL.

| Asset | Reuse in HiL | Adaptation |
| --- | --- | --- |
| Test case definitions | Directly reusable | Requirements and expected results remain the same |
| Test scripts | Mostly reusable | Replace the virtual controller adapter with the bench adapter (simulator I/O, fieldbus emulator, or real I/O) |
| Plant model | Reusable if the model can run in real time | Re-check step size, execution time, and signal-level scaling |
| Pass/fail tolerances | Must be reviewed | Real timing introduces jitter and delays that SiL stepping did not have |
| Fault catalogue | Reusable and extendable | Add electrical, hardware, and communication faults |

A single **test abstraction layer** with interchangeable back ends (virtual controller, HiL bench) preserves this reuse and keeps the test logic independent from the environment.

### Test Environment Management

| Topic | Guidance |
| --- | --- |
| Known initial state | Define a reset method (program reset input, warm restart, fresh download) and apply it before every test |
| Test isolation | A test must not depend on leftover state from earlier tests |
| Configuration management | Archive PLC project, hardware configuration, firmware versions, model, mapping, scripts, and bench wiring documentation together |
| Firmware alignment | Use the same firmware versions as the production machine. Differences can change timing or function behavior |
| Calibration of bench instruments | Document and periodically check the simulator's analog accuracy and timing |
| Bench availability | Plan access, because a single bench is a shared resource. Remote access with strict access control raises utilization |
| Documentation | Keep wiring diagrams and mapping tables for the bench itself current |
| Cybersecurity | The bench holds machine logic and configuration. Protect it per the organization's policy, for example the IEC 62443 series |

### Cost and Planning Considerations

| Factor | Consideration |
| --- | --- |
| Bench build effort | Mounting, wiring, interface design, and bench validation take significant engineering time, especially for hardwired designs |
| Signal count | Cost grows with the number of simulated channels. Simulating only functionally relevant signals reduces the effort |
| Reuse across projects | Standardized benches for a controller family and standardized device libraries spread the cost |
| Model effort | Modeling effort is often larger than the bench hardware cost for complex processes |
| Maintenance | Models and bench configuration must follow design changes, otherwise the bench loses validity |
| Decision basis | HiL is most justified for complex, high-risk, repetitive, or long-lifecycle systems, and less so for small, one-off machines where SiL plus site commissioning is sufficient. [Inference: this depends on the project's cost of failure and schedule constraints.] |

A simple decision indicator compares expected avoided on-site cost with bench cost:

$$ROI_{HiL} = \frac{S - C}{C}$$

where $S$ is the total savings (fewer on-site hours, avoided damage, earlier production start) and $C$ the total bench cost (hardware, licenses, modeling, validation, operation).

### Standards and Reference Frameworks

| Standard / guideline | Relevance to HiL testing |
| --- | --- |
| IEC 61131-3 | PLC programming languages used in the DUT and in simulator-side models |
| IEC 61131-10 (PLCopen XML) | Tool-independent exchange of PLC projects |
| IEC 62541 (OPC UA) | Coupling of supervisory tools and test automation |
| IEC 61158 and IEC 61784 | Industrial communication profiles (fieldbus families) |
| IEEE 1588 | Precision time synchronization for networked test benches |
| IEC 61508-3 | Software verification expectations in functional safety |
| IEC 61511 | Process industry safety instrumented systems |
| ISO 13849-1/-2 and IEC 62061 | Machinery safety control systems and validation of safety functions |
| ISO/IEC/IEEE 29119 | General software testing concepts and documentation |
| GAMP 5 and related guidance | Validation of automated systems in regulated industries |
| IEC 62443 series | Industrial cybersecurity |
| VDI 3693 | German guideline series on virtual commissioning, including model types and test practice |

Acceptance of HiL results as formal verification evidence depends on the applicable standard, the integrity level, and the assessor. [Inference: coordinate with the safety assessor before using HiL results in compliance arguments.] Standard editions change, so confirm current versions.

### Best Practices

- **Define the verification objective first.** Choose hardwired I/O, fieldbus emulation, or real devices based on what must be proven.
- **Use the real production configuration**, including firmware version, hardware configuration, task settings, and network parameters.
- **Generate signal mappings from the I/O list** and run a systematic loopback test before functional tests.
- **Reproduce signal-level behavior**: polarity, scaling, delays, and filter effects.
- **Keep the plant model real-time capable** with measured step utilization, and log overruns.
- **Test under worst-case load**, not only in idle conditions.
- **Include electrical, communication, and restart faults** in addition to logical faults.
- **Separate bench-specific code** from the production program, and verify with a project comparison before any deployment.
- **Version-control everything**: program, configuration, models, mappings, scripts, results, bench wiring, and tool versions.
- **Reuse SiL test cases** through an abstraction layer that supports multiple back ends.
- **Document limitations** and communicate clearly what remains for site commissioning.
- **Keep the bench alive**, updating it with as-built data and later modifications so it stays a trustworthy tool.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Wrong signal polarity or scaling in the simulator | Pass on bench, fail on site | Loopback tests, verification against device datasheets |
| Simulator step too slow for fast signals | Missed pulses and false failures | Apply the sampling constraint with a safety factor, use dedicated hardware where needed |
| Unmonitored model overruns | Incorrect timing results | Deadline monitoring, discard runs with overruns |
| Different firmware or configuration than production | Results not transferable | Align versions and configuration baselines |
| Idle-load timing measurements | Optimistic scan-time conclusions | Test under worst-case communication and process load |
| Overly idealized models | Missed defects related to delay, noise, or hysteresis | Add realistic delays, filters, and noise where logic depends on them |
| Incomplete device emulation | Unrealistic diagnostics and start-up behavior | Document emulator limits, include real devices where critical |
| Bench-specific code in the production program | Unexpected behavior in operation | Keep bench logic in a separate system, compare projects before download |
| Accidental connection to production network | Address or name conflicts, unintended downloads | Network isolation, target verification |
| Treating bench-based safety tests as validation | Non-compliance, hazards | Validate safety functions on the real machine |
| No model maintenance after design changes | Bench loses validity | Change management, periodic revalidation |
| Order-dependent tests | Intermittent failures | Reset to a known state before each test |

### From HiL to Site Commissioning

| Verified on the HiL bench | Remaining on site |
| --- | --- |
| Logic, sequences, interlocks, alarms on real CPU | Point-to-point wiring and loop checks |
| Scan time, task load, and restart behavior | Device parameterization and calibration |
| Hardware configuration and fieldbus start-up | Mechanical adjustment and sensor positioning |
| HMI and SCADA integration | Control loop tuning on the real process |
| Fault handling under simulated failures | Safety function validation with real devices |
| Regression baseline with traceable results | Endurance, throughput, and performance runs |

**Transfer practice**

1. Release a tagged baseline of the PLC project and hardware configuration from version control.
2. Compare the project to be downloaded with the baseline to confirm that no bench-specific elements are included.
3. Hand over the HiL report, including the list of stubs, emulations, and known model limits, so site testing targets what the bench could not prove.
4. Feed as-built parameters and site changes back into the master project and the plant model.

**Conclusion**

Hardware in the Loop testing places the real PLC hardware, firmware, configuration, and communication stack against a simulated plant. It closes the gap between purely software-based testing and the real machine by verifying real scan timing, task behavior, hardware configuration, fieldbus start-up, I/O module behavior, and HMI integration under repeatable and safe conditions. Its value depends on a well-chosen interface strategy, a real-time-capable and validated plant model, correct signal-level behavior, controlled timing, and systematic fault insertion. The remaining uncertainties (wiring, device parameters, mechanical behavior, and safety function validation) must be addressed on site, and the HiL report should state them explicitly.

**Related Topics**

- Software in the Loop testing and virtual controllers
- Digital twins and plant model fidelity levels
- Real-time simulation platforms and fixed-step solvers
- Fieldbus emulation (PROFINET, EtherCAT, EtherNet/IP) and device simulation
- Signal conditioning and fault insertion hardware
- Virtual commissioning and delta commissioning
- Scan time analysis, task configuration, and watchdog design
- Test automation frameworks and abstraction layers for PLC testing
- OPC UA for test and supervision coupling
- Site Acceptance Testing and loop checks
- Functional safety verification and validation
- Bench cybersecurity and access control