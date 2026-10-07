## Hardware-in-the-Loop Testing


### Overview

**Hardware-in-the-Loop (HIL) testing** connects real hardware (a controller, computer, sensor, drive, or safety device) to a real-time simulation of everything else. The hardware under test (HUT) behaves as if it were installed in a real robot, because the simulator supplies the electrical signals, messages, and timing that the missing parts of the system would produce. For Autonomous Mobile Robots (AMRs), HIL sits between pure software testing and full-robot field testing.

The testing spectrum, from least to most real:

| Level | Real Elements | Simulated Elements | Typical Purpose |
| --- | --- | --- | --- |
| Model-in-the-Loop (MIL) | Nothing | Controller model and plant model | Algorithm design |
| Software-in-the-Loop (SIL) | Production software compiled for a host PC | Plant, sensors, environment | Logic verification, CI regression |
| Processor-in-the-Loop (PIL) | Production code on the target processor | Plant, sensors, environment | Compiler, numeric, and timing checks on target |
| **Hardware-in-the-Loop (HIL)** | Target hardware, its I/O, firmware, and buses | Plant dynamics, sensors, environment, other devices | Integration and fault testing of real hardware without the full robot |
| Robot-in-the-Loop / Vehicle-in-the-Loop | Complete robot, often on a stand or in a test area | Environment, obstacles, other robots | System-level validation with controlled scenarios |
| Field testing | Everything | Nothing | Final validation |

Reasons to use HIL for AMRs:

- **Safety:** inject faults and dangerous scenarios (obstacle appearing at close range, sensor failure, motor overcurrent) without risk to people or equipment.
- **Repeatability:** replay the same scenario bit-for-bit as often as needed.
- **Coverage:** exercise rare or destructive conditions that are impractical in the field.
- **Early integration:** test firmware and electronics before the mechanical platform exists or while it is unavailable.
- **Automation:** run overnight regression campaigns without an operator.
- **Cost:** avoid wear and damage of real robots and facilities for repetitive tests.

Limits of HIL: the result is only as valid as the simulation models, and some effects (real wheel-floor interaction, real sensor physics, wireless interference) are hard to reproduce faithfully. HIL complements, and does not replace, field validation.

### HIL Architecture

A HIL bench has four main parts:

1. **Hardware under test (HUT):** the real component, such as the main computer, motor controller, safety controller, battery management system (BMS), or a complete electronic control stack.
2. **Real-time simulator:** executes plant and environment models deterministically at a fixed step.
3. **Signal and bus interface (I/O layer):** converts simulated quantities to the electrical or protocol form the HUT expects, and reads the HUT's outputs back.
4. **Test automation and supervision:** scenario management, fault injection, data logging, pass/fail evaluation, and reporting.

```mermaid
flowchart LR
    subgraph Host[Host / Test Automation]
        SCN[Scenario and fault definitions]
        LOG[Logging and pass/fail evaluation]
    end
    subgraph RT[Real-Time Simulator]
        PLANT[Robot dynamics model]
        SENS[Sensor models: LiDAR, IMU, encoders]
        ENV[Environment and obstacles]
    end
    subgraph IO[I/O and Bus Interface]
        AIO[Analog / digital I/O]
        BUS[CAN / EtherCAT / Ethernet]
        POW[Power stage emulation]
    end
    HUT[Hardware Under Test: controller / drive / computer]
    SCN --> RT
    RT --> IO
    IO --> HUT
    HUT --> IO
    IO --> RT
    RT --> LOG
    HUT --> LOG
```

#### Closed-Loop Data Flow

Each simulation step $k$ of duration $\Delta t$ performs:

1. Read HUT outputs (motor commands, torque or velocity setpoints, digital outputs).
2. Advance the plant and sensor models: $x_{k+1} = f(x_k, u_k)$, $y_{k} = h(x_k) + n_k$.
3. Write simulated sensor signals to the HUT interface (encoder pulses, IMU messages, analog voltages, bus frames).
4. Log signals and evaluate assertions.

The step must complete within $\Delta t$ every time. A missed deadline (an **overrun**) invalidates the test at that instant.

### Types of HIL Setups for AMRs

| Setup | HUT | Simulated Elements | Typical Findings |
| --- | --- | --- | --- |
| Motor-controller HIL | Drive/motor controller and firmware | Motor and load model, encoder, battery, wheel dynamics | Current-limit behavior, torque control, fault reaction |
| Navigation-computer HIL | Main onboard computer running the production navigation stack | LiDAR, camera, IMU, odometry, chassis dynamics, environment | Timing, driver integration, resource usage, behavior under sensor faults |
| Safety-controller HIL | Safety PLC or safety MCU | Safety scanner outputs, e-stop chain, bumper, motor STO feedback | Stop reaction time, fault handling, safe-state entry |
| BMS / charging HIL | Battery management system, charger interface | Cell voltages, temperatures, current, charger handshake | Protection thresholds, charge profile compliance, contactor logic |
| Sensor HIL | A real sensor (e.g., LiDAR, camera) | Stimulus generated for the sensor (target simulators, display or optical stimulation) | Sensor response, calibration checks |
| Communication / fleet HIL | Onboard communication stack | Fleet manager, network conditions, other robots | Latency and loss tolerance, reconnect behavior |
| Full-electronics HIL | Complete electronic stack on a bench harness | Chassis, environment, and all sensors | End-to-end integration before mechanical assembly |
| Robot-on-stand | Complete robot with wheels lifted or on rollers | Environment via injected sensor data or virtual obstacles | Whole-system behavior with real drives |

### Simulation Models

The fidelity required depends on what the test aims to prove. Higher fidelity costs modeling effort and computing power.

#### Chassis and Motion Model

A differential-drive kinematic model:

$$\dot{x} = v\cos\theta, \qquad \dot{y} = v\sin\theta, \qquad \dot{\theta} = \omega$$



$$v = \frac{r}{2}(\omega_R + \omega_L), \qquad \omega = \frac{r}{b}(\omega_R - \omega_L)$$

where $r$ is wheel radius, $b$ is track width, and $\omega_L, \omega_R$ are wheel angular speeds. For torque-level HIL, add dynamics:

$$M\dot{v} = \frac{F_L + F_R}{1} - F_{drag} - F_{slope}, \qquad I_z\dot{\omega} = \frac{b}{2}(F_R - F_L) - \tau_{fric}$$

Add wheel slip, load changes (payload mass), floor friction, and slopes when they matter to the requirement under test.

#### Motor and Drive Model

A brushed-DC equivalent for a wheel drive:

$$L\frac{di}{dt} = V - Ri - K_e\omega_m, \qquad J\frac{d\omega_m}{dt} = K_t i - B\omega_m - \tau_{load}$$

Three-phase permanent-magnet drives use a d-q model. Power-stage HIL requires fast update rates because current loops run at kilohertz rates, often demanding FPGA-based simulation with microsecond-scale steps.

#### Sensor Models

| Sensor | Model Elements |
| --- | --- |
| Wheel encoder | Quadrature pulse generation from wheel angle, resolution, index pulse, missed or spurious pulses |
| IMU | Gyro and accelerometer with bias, scale error, noise density, random walk, temperature drift |
| 2D/3D LiDAR | Ray casting against the virtual environment, range noise, dropout, reflectivity effects, scan timing |
| Camera | Rendered images with lens model, exposure, noise, motion blur |
| Ultrasonic/ToF | Beam pattern, range noise, multipath |
| Bumper / safety inputs | Digital states with debounce and fault modes |
| Battery | Open-circuit voltage curve, internal resistance, temperature, aging |

Noise is commonly modeled as $y = h(x) + b + n$, where $b$ is a slowly varying bias and $n \sim \mathcal{N}(0,\sigma^2)$. Seed random generators and log the seed to keep runs reproducible.

#### Environment Model

Virtual maps with static and dynamic obstacles, people, other robots, doors, and floor properties. Scenario definitions specify initial conditions, triggers, and expected outcomes.

### Real-Time Simulation Platforms

| Category | Examples (Verify Current Products) | Strengths | Trade-offs |
| --- | --- | --- | --- |
| Commercial HIL systems | dSPACE, Speedgoat (MATLAB/Simulink Real-Time), OPAL-RT, NI (VeriStand/PXI), Typhoon HIL | Deterministic timing, broad I/O, vendor support, FPGA options | Cost, vendor lock-in |
| Real-time Linux PC | PREEMPT_RT kernel with custom I/O cards | Low cost, flexible, familiar tooling | Determinism requires tuning and validation |
| Embedded boards / MCUs | Microcontroller or SoC-FPGA as a plant emulator | Cheap, small, good for a single subsystem | Limited model complexity |
| Game-engine or robotics simulators with hardware bridge | Gazebo, Isaac Sim, Webots, Unity/Unreal (non-real-time by default) | Rich sensor and environment simulation | Timing not deterministic without care; latency between sim and HUT |

Product names, features, and licensing change over time, so confirm specifications with the vendor.

#### Real-Time Requirements

The simulator step must satisfy

$$t_{compute} + t_{I/O} \le \Delta t \quad \text{at every step, worst case}$$

- Choose $\Delta t$ from the fastest dynamics that the HUT observes. A current loop at 20 kHz needs a step around or below 50 microseconds, while a navigation stack consuming 20 Hz LiDAR needs a much slower simulation step for the environment, with sensors emulated at their own rates.
- **Multi-rate simulation:** run fast subsystems (motor and power electronics) on an FPGA or dedicated core, and slow subsystems (environment, ray casting) on a CPU at a lower rate.
- Monitor **overruns** and **jitter**. Any overrun should flag the test result as invalid or suspect.
- Numerical solver choice matters: fixed-step solvers (for example, forward Euler or fixed-step Runge-Kutta) are used in real-time. Stiff models such as power electronics may need smaller steps or specialized solvers.

### Interfaces to the Hardware Under Test

#### Signal Types and Emulation

| Interface | HIL Approach |
| --- | --- |
| Digital I/O (bumpers, e-stop, enable lines) | Digital I/O cards, relay or solid-state switching with fault injection (stuck high/low, intermittent) |
| Analog sensors (0-10 V, 4-20 mA) | DAC outputs with conditioning; ADC to observe HUT analog outputs |
| Quadrature encoders | Pulse generators (often FPGA) producing A/B/Z with configurable frequency and faults |
| PWM and motor phase signals | High-speed capture and power-stage emulation, or a real motor on a dynamometer |
| CAN / CAN FD | CAN interface cards emulating nodes (BMS, drives, IO modules); error frame injection |
| EtherCAT / industrial Ethernet | Emulated slave or master devices |
| Serial (UART, RS-485) | Protocol emulators for legacy sensors |
| Ethernet sensors (LiDAR, cameras) | Software that outputs sensor-format packets (vendor protocol) or streams images to the HUT |
| Time synchronization | PTP/NTP or hardware trigger lines to align sensor timestamps |

#### Power-Level vs. Signal-Level HIL

- **Signal-level HIL:** exchanges low-power signals only. Safer and simpler. The HUT's power stage is absent or bypassed, so motor currents come from the model.
- **Power-HIL:** includes real power flow, using a programmable power supply or load, or a dynamometer with a real motor. It captures real electrical and thermal effects but increases cost and hazard, and it needs strict electrical safety controls.

#### Sensor Injection Approaches

For perception hardware, there are several fidelity levels:

1. **Data-level injection:** send synthetic sensor data in the sensor's protocol to the compute unit. The sensor itself is not tested.
2. **Driver-level injection:** replace the driver layer with a simulated publisher. Tests algorithms only.
3. **Physical stimulation:** present the real sensor with a stimulus (a target board, a display in front of a camera, a moving target rig). Tests the sensor but is limited in realism and reproducibility.

Choose according to the component under test, and state clearly what the test does and does not cover.

### Test Design

#### Requirements-Driven Tests

Each HIL test derives from a requirement and has:

- **Identifier and traceability link** to the requirement or hazard.
- **Preconditions:** initial state, configuration, firmware version.
- **Stimulus:** scenario and injected faults.
- **Expected result:** measurable pass/fail criteria with tolerances.
- **Postconditions:** system returns to a known state.

#### Test Categories

| Category | Examples |
| --- | --- |
| Functional | Velocity tracking within tolerance; docking sequence completes; task state machine transitions |
| Performance and timing | Control loop deadlines; command-to-motion latency; end-to-end perception-to-stop latency |
| Fault injection | Sensor dropout, stuck encoder, CAN bus-off, overcurrent, undervoltage, overtemperature |
| Safety reaction | Time from protective-field intrusion to safe torque off; e-stop behavior; watchdog expiry |
| Boundary and stress | Max payload, max speed, extreme slopes, sensor saturation, battery at low SoC |
| Robustness | Noisy signals, timing jitter, message loss and reordering |
| Startup and shutdown | Power-up sequencing, brown-out recovery, unexpected power loss |
| Endurance | Long-duration runs to expose leaks, drift, thermal issues |
| Regression | Full suite on every firmware or software release |

#### Example: Stop-Reaction Time

Requirement (illustrative): the robot must reach zero commanded velocity within a specified time after a safety scanner protective field is violated.

Measurement:

$$t_{stop} = t_{cmd\_zero} - t_{intrusion}$$

where $t_{intrusion}$ is the instant the simulator asserts the scanner output and $t_{cmd\_zero}$ is when the HUT's velocity command reaches zero (or the STO signal asserts). Repeat many times (for example, hundreds of trials with randomized timing relative to the control cycle), and evaluate the **worst case**, not the mean. The pass criterion is $\max_i t_{stop,i} \le t_{limit}$. Actual limits must be derived from the safety analysis for the specific robot and standard, and never from an example.

#### Fault Injection Catalog (Illustrative)

| Fault | Injection Method | Expected Reaction |
| --- | --- | --- |
| Encoder signal loss | Stop pulse output | Fault flagged, motion stopped or degraded per design |
| LiDAR data stops | Halt packet stream | Localization degraded alert, safe stop within defined time |
| CAN bus-off on drive | Force bus errors | Safe state, fault reported |
| Battery undervoltage | Ramp simulated cell voltage down | Warning, then controlled shutdown |
| Motor overcurrent | Increase simulated load torque | Current limit or trip |
| Watchdog timeout | Stop heartbeat from computer | Drive commands zero |
| Timestamp jump | Inject a clock discontinuity | Filters reject or resync without a crash |
| Corrupted message | Bit-flip or checksum error | Message rejected, counters increment |

### Test Automation

Treat HIL as software-defined and scriptable.

```mermaid
flowchart TD
    A[Firmware / software build artifact] --> B[Flash HUT and configure bench]
    B --> C[Load scenario]
    C --> D[Run simulation and inject faults]
    D --> E[Record signals with timestamps]
    E --> F[Evaluate assertions]
    F --> G{All pass?}
    G -- Yes --> H[Archive results and report]
    G -- No --> I[Save failure data, notify, block release]
    H --> J[Reset bench to safe state]
    I --> J
```

#### Example: HIL Test in Python (pytest style)

The bench API below is a hypothetical abstraction. Real systems expose vendor-specific APIs, so adapt it accordingly.

```python
import pytest
import numpy as np
from hil_bench import Bench   # hypothetical wrapper around the simulator and I/O


@pytest.fixture(scope="module")
def bench():
    b = Bench.connect("hil-rack-01")
    b.flash_firmware("build/drive_fw_v1.4.2.bin")
    yield b
    b.safe_shutdown()           # always leave the bench in a safe state


@pytest.fixture(autouse=True)
def reset(bench):
    bench.load_scenario("empty_corridor")
    bench.reset_models(seed=1234)   # deterministic noise
    yield
    bench.stop_simulation()


def test_velocity_tracking_step_response(bench):
    bench.start_simulation()
    bench.send_velocity_command(v=0.8, omega=0.0)
    log = bench.record(duration_s=5.0, signals=["v_meas", "v_cmd"])

    assert not bench.overruns(), "simulator missed real-time deadlines"

    t, v = log["t"], log["v_meas"]
    settle_idx = np.argmax(np.abs(v - 0.8) < 0.04)      # within 5 percent
    assert t[settle_idx] < 1.5                          # settling-time requirement
    assert np.max(v) < 0.8 * 1.10                       # overshoot limit


@pytest.mark.parametrize("trial", range(200))
def test_protective_field_stop_time(bench, trial):
    rng = np.random.default_rng(trial)
    bench.start_simulation()
    bench.send_velocity_command(v=1.0, omega=0.0)
    bench.wait(2.0 + rng.uniform(0.0, 0.05))            # randomize phase vs. control cycle
    t0 = bench.assert_scanner_protective_field()
    t1 = bench.wait_for(lambda s: s["sto_active"], timeout=1.0)
    assert t1 is not None
    assert (t1 - t0) <= 0.150                           # illustrative limit only
```

Practices:

- **Reset state** between tests, including HUT power cycling when needed to remove hidden state.
- **Version everything:** firmware, model, scenario, and bench configuration are recorded with each result.
- **Randomize and repeat** timing-sensitive tests, since a single pass can hide phase-dependent defects.
- **Log synchronized data** with a common time base (hardware timestamps where possible).
- **Detect invalid runs:** overruns, lost communication with the HUT, or model divergence.
- **Integrate with CI:** trigger HIL suites from build pipelines, with scheduling for bench availability and nightly full runs.

### Timing and Latency Analysis

End-to-end latency from a simulated stimulus to the HUT's response:

$$L = L_{model} + L_{I/O} + L_{HUT} + L_{readback}$$

Simulator and interface latency ($L_{model} + L_{I/O} + L_{readback}$) must be characterized and subtracted or bounded, so it is not attributed to the HUT. Determine it with **loopback tests**: connect a simulator output directly to a simulator input and measure the round trip.

Sampling and quantization effects: measurement resolution is limited to the simulation step, so a step of $\Delta t$ gives a timing uncertainty of up to $\pm\Delta t$. Use hardware-timed capture or finer-grained timestamping for tight timing measurements.

For statistical timing claims, collect enough samples to characterize the tail. Report percentiles and the maximum observed, and state the number of trials.

### Model Validation and Fidelity

A HIL result is meaningful only if the models are credible for the tested behavior.

- **Verification:** the model implements its specification correctly (unit tests of the model, comparison with analytical solutions).
- **Validation:** the model matches reality within stated tolerances, using data measured on the real robot (step responses, coast-down tests, encoder and IMU noise characterization, LiDAR range statistics).
- **Sensitivity analysis:** vary uncertain parameters (friction, payload mass, sensor noise) and check whether conclusions change.
- **Domain coverage:** define the operating envelope in which the model is trusted, and avoid using results outside it.
- **Correlation testing:** run the same scenario on the real robot and on HIL, then compare key metrics.

A simple fidelity metric compares measured and simulated trajectories, for example the root-mean-square error:

$$\text{RMSE} = \sqrt{\frac{1}{N}\sum_{k=1}^{N}(y_k^{real} - y_k^{sim})^2}$$

Acceptable error thresholds depend on the test purpose and must be justified. [Inference] Fidelity requirements are usually strictest for the quantities that the pass/fail criteria depend on, and looser elsewhere.

**Model-based test blind spots:** if the same assumptions are used to write both the controller and the plant model, tests can pass while the real system fails. Have independent parties or independent data sources build or check the models where possible.

### Safety and Functional Safety Context

- **Verification evidence:** HIL provides evidence for safety requirements, particularly for fault reaction and timing. Standards for AMRs and industrial trucks (for example ISO 3691-4) and for safety-related control systems (ISO 13849, IEC 61508) describe verification and validation expectations. Applicability depends on the product and market, so confirm with the applicable standards and a compliance authority.
- **Fault injection is central:** systematic injection of single faults, and where required combinations, supports diagnostic coverage and safe-state arguments.
- **Traceability:** link each safety requirement to HIL tests and results.
- **Test tool confidence:** in regulated contexts, the credibility and qualification of the HIL tools and models may need justification.
- **Bench safety:** power-level HIL involves hazardous energy. Use interlocks, emergency stops, guarded enclosures, current-limited supplies, and lockout procedures. Personnel need training for high-voltage and rotating equipment work.
- **HUT protection:** fault injection can damage hardware. Use protective limits on injected voltages and currents.

HIL evidence supports but does not replace hazard analysis, physical testing of safety functions on the real robot, and formal certification processes.

### Integration with Other Test Levels

| Aspect | SIL / Simulation | HIL | Field |
| --- | --- | --- | --- |
| Speed | Faster than or near real time; scalable in parallel | Real time only | Real time |
| Cost per run | Low | Medium | High |
| Real hardware timing and drivers | Not captured | Captured | Captured |
| Reproducibility | Excellent | Excellent | Poor |
| Physical realism | Model-dependent | Model-dependent for plant, real for HUT | Full |
| Fault injection safety | Excellent | Good | Poor |
| Parallelization | Many instances | Limited by bench count | Limited by robot count |

**Strategy:** run most scenarios in SIL for breadth, run a curated subset on HIL for timing, hardware, and fault behavior, and reserve field tests for final validation and model correlation. Reuse scenario definitions across levels, so a scenario written once executes in SIL, HIL, and (where possible) field tests.

### Bench Design and Operations

#### Bench Components

- Rack or enclosure with the real-time simulator, I/O chassis, and breakout connections.
- Harness identical or equivalent to the robot's connectors, including realistic cable lengths where signal integrity matters.
- Programmable power supplies for battery emulation with current limits.
- Instrumentation: oscilloscope, logic analyzer, CAN analyzer, and power analyzer for independent measurement.
- Safety features: emergency stop, interlocks, guarded areas, and fault-current protection.
- Remote control and monitoring for unattended runs.

#### Operational Practices

- **Bench configuration control:** wiring, firmware, and model versions are under change control, with a bench-health check before each campaign (loopback tests, calibration verification).
- **Calibration:** periodically verify analog channels, timing references, and current sensors.
- **Fixture-induced artifacts:** long cables, ground loops, and interface latency can cause failures that do not occur on the robot. Investigate mismatches between bench and robot behavior.
- **Sharing and scheduling:** a reservation system avoids conflicts between teams.
- **Data management:** store raw logs, test metadata, and reports with retention rules and searchable identifiers.

### Cost, Effort, and Scoping

HIL setups vary from a small bench (an MCU board with a few emulated signals) to a full rack with FPGA-based power emulation. Scope by risk:

1. Identify the requirements that are hardest or most dangerous to verify in the field (safety reactions, fault handling, timing).
2. Choose the lowest fidelity that yields valid evidence for each.
3. Start with signal-level HIL for the highest-risk subsystem, and extend later.
4. Prefer reusing existing simulation assets (for example, sensor and environment models from simulation tests) to reduce modeling cost.

Return on investment increases with the number of firmware or software releases, hardware variants, and safety-relevant functions, since the bench is reused across all of them.

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Unvalidated models | False confidence, or false failures | Correlate with real-robot data and document the valid envelope |
| Simulator overruns unnoticed | Invalid results | Monitor overruns, fail runs that have them |
| Ignoring interface latency | HUT blamed for bench delays | Loopback-characterize and subtract or bound |
| Testing only nominal cases | Missed fault behavior | Maintain a fault-injection catalog tied to hazards |
| Single-shot timing tests | Phase-dependent defects missed | Randomized repeated trials, worst-case evaluation |
| Bench state leaking between tests | Non-reproducible outcomes | Reset models, power-cycle the HUT, seed RNGs |
| Unbounded injected faults | Damage to the HUT | Hardware limits and protective circuitry |
| Bench differs from the robot | Results do not transfer | Use representative harnesses, firmware, and configuration |
| No traceability | Weak certification evidence | Link tests to requirements and hazards |
| Manual, non-repeatable procedures | Slow and error-prone | Script everything and integrate with CI |
| Over-reliance on HIL | Missed real-world effects | Combine with field tests and model correlation |

### Diagram: HIL Bench Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 360" width="680" height="360" font-family="sans-serif" font-size="12">
<title>HIL bench overview (svg_diagram)</title>
<rect x="0" y="0" width="680" height="360" fill="#ffffff" stroke="#cccccc" />
<text x="340" y="24" text-anchor="middle" font-weight="bold">Hardware-in-the-Loop Bench Overview (svg_diagram)</text>

<rect x="30" y="50" width="170" height="90" fill="#e8f1fa" stroke="#1f77b4" />
<text x="115" y="72" text-anchor="middle" font-weight="bold">Test Host</text>
<text x="115" y="94" text-anchor="middle">Scenarios, fault scripts</text>
<text x="115" y="112" text-anchor="middle">Logging, pass/fail</text>
<text x="115" y="130" text-anchor="middle">CI integration</text>

<rect x="255" y="50" width="170" height="90" fill="#eaf6ea" stroke="#2ca02c" />
<text x="340" y="72" text-anchor="middle" font-weight="bold">Real-Time Simulator</text>
<text x="340" y="94" text-anchor="middle">Chassis and motor models</text>
<text x="340" y="112" text-anchor="middle">Sensor and environment</text>
<text x="340" y="130" text-anchor="middle">Fixed-step execution</text>

<rect x="255" y="180" width="170" height="70" fill="#f3e8fa" stroke="#9467bd" />
<text x="340" y="202" text-anchor="middle" font-weight="bold">I/O and Bus Interface</text>
<text x="340" y="222" text-anchor="middle">Digital/analog, encoder, CAN</text>
<text x="340" y="240" text-anchor="middle">Fault injection switches</text>

<rect x="480" y="160" width="170" height="110" fill="#fff4e5" stroke="#ff7f0e" stroke-width="2" />
<text x="565" y="182" text-anchor="middle" font-weight="bold">Hardware Under Test</text>
<text x="565" y="206" text-anchor="middle">Controller / drive /</text>
<text x="565" y="224" text-anchor="middle">safety unit / computer</text>
<text x="565" y="248" text-anchor="middle">Production firmware</text>

<rect x="30" y="200" width="170" height="70" fill="#fdeaea" stroke="#d62728" />
<text x="115" y="222" text-anchor="middle" font-weight="bold">Power and Safety</text>
<text x="115" y="242" text-anchor="middle">Programmable supply, E-stop,</text>
<text x="115" y="258" text-anchor="middle">interlocks, current limits</text>

<rect x="255" y="290" width="170" height="50" fill="#f5f5f5" stroke="#666666" />
<text x="340" y="312" text-anchor="middle" font-weight="bold">Independent Instruments</text>
<text x="340" y="330" text-anchor="middle">Scope, CAN analyzer</text>

<line x1="200" y1="95" x2="255" y2="95" stroke="#333333" />
<line x1="340" y1="140" x2="340" y2="180" stroke="#333333" />
<line x1="425" y1="215" x2="480" y2="215" stroke="#333333" />
<line x1="480" y1="230" x2="425" y2="230" stroke="#333333" />
<line x1="200" y1="235" x2="255" y2="235" stroke="#d62728" stroke-dasharray="4,3" />
<line x1="340" y1="250" x2="340" y2="290" stroke="#333333" stroke-dasharray="4,3" />
</svg>

### Key Points

- HIL runs real hardware against a real-time simulation of the rest of the robot, which enables safe, repeatable, automated testing, including fault injection.
- Choose the fidelity and interface level (signal-level, power-level, sensor stimulation) that gives valid evidence for the specific requirement, and state what each test covers.
- Real-time determinism is essential: monitor overruns, characterize interface latency with loopback tests, and evaluate worst-case timing over many randomized trials.
- Model validity limits result validity, so validate models against real-robot data and document the envelope in which they are trusted.
- Derive tests from requirements and hazards, keep traceability, and script everything for CI integration.
- Use HIL together with SIL for breadth and field testing for final validation and model correlation.
- Bench safety, hardware protection during fault injection, and configuration control are part of the design, not afterthoughts.
- Tools, standards, and hardware capabilities vary by vendor and version, so verify against current documentation and the applicable standards.

### Conclusion

Hardware-in-the-loop testing closes the gap between software-only simulation and full-robot field testing. By pairing production hardware and firmware with deterministic simulated plants, sensors, and environments, it makes it possible to verify timing, driver integration, and fault reactions safely and repeatably, and to run them automatically on every release. Its value depends on disciplined engineering: validated models, characterized bench latency, requirements-driven test design with worst-case timing analysis, controlled bench configuration, and clear statements about what each test does and does not cover. Positioned within a layered strategy alongside SIL, integration, and field testing, HIL substantially reduces integration risk and produces the traceable evidence needed for safety-related AMR development.

### Related Topics

- Software-in-the-loop and simulation-based scenario testing (Gazebo, Isaac Sim, Webots)
- Real-time Linux (PREEMPT_RT) and FPGA-based simulation
- Fault injection methodologies and diagnostic coverage
- Functional-safety verification (ISO 13849, IEC 61508, ISO 3691-4)
- Sensor modeling and validation (LiDAR, IMU, camera noise characterization)
- Motor and power-electronics modeling for drive controllers
- BMS and charger HIL testing
- Test automation frameworks and CI integration for hardware benches
- Model validation, correlation, and uncertainty quantification
- Robot-in-the-loop and dynamometer testing