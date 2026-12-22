## Hardware in the Loop Test Benches


### Overview

A **Hardware-in-the-Loop (HIL)** test bench connects a real device under test (DUT), usually an embedded controller running production firmware, to a real-time simulation of everything the DUT would normally be wired to: motors, sensors, mechanical load, power electronics, other nodes on a bus, and the environment. The DUT cannot tell the simulated plant from the physical one, so the closed loop runs as it would in the field, without risking a robot arm, a mobile platform, or a production line.

HIL fills the gap between pure software testing and full system integration. Software-only tests cannot expose timing, interrupt, I/O, and electrical-interface defects. Full-system testing is slow, expensive, and unsafe for fault scenarios. A HIL bench makes dangerous, rare, or hard-to-reproduce conditions (encoder failure, motor stall, bus dropout, over-current) repeatable and automatable.

**Key Points**

- The DUT runs **real firmware on real hardware**. Only the environment is simulated.
- The simulator must meet **hard real-time deadlines**. A missed step invalidates the test.
- Test cases are scripted, automated, traceable to requirements, and run from CI.
- Fault injection (opening, shorting, or corrupting signals) is the main advantage over testing on the physical robot.
- Results are only as trustworthy as the **plant model fidelity** and the **bench's own timing and I/O accuracy**.

### Position in the X-in-the-Loop Spectrum

| Level | What is real | What is simulated | Typical purpose |
| --- | --- | --- | --- |
| Model-in-the-Loop (MIL) | Nothing (controller model) | Controller and plant models | Algorithm design |
| Software-in-the-Loop (SIL) | Compiled controller code on a host PC | Plant | Logic verification, fast regression |
| Processor-in-the-Loop (PIL) | Controller code on the target CPU or an emulator | Plant | Numerical and compiler/target behavior |
| **Hardware-in-the-Loop (HIL)** | Full controller hardware and firmware, with real I/O | Plant, sensors, loads, buses | Integration, timing, fault handling |
| Power HIL (PHIL) | Controller plus a real power stage or actuator path | Remaining plant, via a power amplifier | Power-level interaction effects |
| System / Vehicle-level | Whole robot or machine | Environment only | Acceptance, field validation |

Terminology varies between vendors and industries. Some call a simulation-driven bench with a non-real-time simulator "soft HIL". [Inference] This usage is common but not standardized.

### Bench Architecture

(Figure) The signal flow of a typical bench:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect width="760" height="300" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">HIL Bench Architecture (svg_diagram)</text>
<rect x="20" y="70" width="150" height="100" rx="6" fill="#eef3fb" stroke="#33557a" stroke-width="1.5" />
<text x="95" y="95" text-anchor="middle" font-weight="bold" fill="#111111">Test Host</text>
<text x="95" y="118" text-anchor="middle" fill="#111111">Test runner</text>
<text x="95" y="136" text-anchor="middle" fill="#111111">Scenarios</text>
<text x="95" y="154" text-anchor="middle" fill="#111111">Reports</text>
<rect x="220" y="70" width="150" height="100" rx="6" fill="#eef3fb" stroke="#33557a" stroke-width="1.5" />
<text x="295" y="95" text-anchor="middle" font-weight="bold" fill="#111111">Real-Time Simulator</text>
<text x="295" y="118" text-anchor="middle" fill="#111111">Plant model</text>
<text x="295" y="136" text-anchor="middle" fill="#111111">Fixed-step solver</text>
<text x="295" y="154" text-anchor="middle" fill="#111111">Sensor models</text>
<rect x="420" y="70" width="150" height="100" rx="6" fill="#eef3fb" stroke="#33557a" stroke-width="1.5" />
<text x="495" y="95" text-anchor="middle" font-weight="bold" fill="#111111">I/O + Fault Insertion</text>
<text x="495" y="118" text-anchor="middle" fill="#111111">ADC / DAC, DIO</text>
<text x="495" y="136" text-anchor="middle" fill="#111111">PWM capture, encoder</text>
<text x="495" y="154" text-anchor="middle" fill="#111111">CAN / EtherCAT</text>
<rect x="620" y="70" width="120" height="100" rx="6" fill="#fdf1e3" stroke="#a65e00" stroke-width="1.5" />
<text x="680" y="95" text-anchor="middle" font-weight="bold" fill="#111111">DUT</text>
<text x="680" y="118" text-anchor="middle" fill="#111111">Controller</text>
<text x="680" y="136" text-anchor="middle" fill="#111111">Production</text>
<text x="680" y="154" text-anchor="middle" fill="#111111">firmware</text>
<line x1="170" y1="105" x2="220" y2="105" stroke="#33557a" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="220" y1="135" x2="170" y2="135" stroke="#33557a" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="370" y1="105" x2="420" y2="105" stroke="#33557a" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="420" y1="135" x2="370" y2="135" stroke="#33557a" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="570" y1="105" x2="620" y2="105" stroke="#33557a" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="620" y1="135" x2="570" y2="135" stroke="#33557a" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="20" y="200" width="720" height="30" rx="4" fill="#f2f2f2" stroke="#777777" />
<text x="380" y="220" text-anchor="middle" fill="#111111">Shared time base and data capture: timestamped signals, logs, bus traces</text>
<rect x="20" y="248" width="380" height="30" rx="4" fill="#f2f2f2" stroke="#777777" />
<text x="210" y="268" text-anchor="middle" fill="#111111">Optional: power stage / real actuator (PHIL)</text>
<rect x="420" y="248" width="320" height="30" rx="4" fill="#fbeaea" stroke="#a63030" />
<text x="580" y="268" text-anchor="middle" fill="#111111">Safety: e-stop, interlocks, limits, watchdog</text>
</svg>

**Core components**

- **Real-time simulator:** A machine that executes the plant model at a fixed step with bounded jitter. It can be a Linux PC with a `PREEMPT_RT` kernel, an RTOS target (QNX, VxWorks, Xenomai-based Linux), a dedicated commercial platform (dSPACE, NI VeriStand, Speedgoat, OPAL-RT, Typhoon HIL), or an FPGA for microsecond-scale dynamics such as switching power electronics.
- **I/O interface layer:** Converts simulator variables into signals the DUT understands and the reverse: analog outputs for sensor voltages, digital I/O, PWM capture, encoder/resolver emulation, and bus nodes.
- **Signal conditioning:** Level shifting, scaling, isolation, and filtering so the simulator's I/O does not damage or distort the DUT's interfaces.
- **Fault Insertion Unit (FIU):** Relay or switch matrix that opens, shorts to ground, or shorts to supply any wire between the DUT and the simulated world.
- **Restbus simulation:** Emulates the other nodes on CAN, CAN FD, EtherCAT, or similar networks so the DUT sees a complete network.
- **Test host:** Runs the test runner, scenario definitions, the bench control API, and report generation.
- **Data capture:** Timestamped recording of inputs, outputs, and internal DUT signals (through a debug port or a diagnostic protocol).
- **Safety layer:** Emergency stop, interlocks, current and voltage limiting, and watchdogs that put the bench into a safe state.

### Closed-Loop Timing and Real-Time Constraints

A HIL bench is a **sampled-data closed loop** with the DUT on one side and the simulator on the other. Three timing properties dominate validity.

**1. Step deadline.** With fixed step $T_s$ and worst-case execution time $T_{exec,max}$ (model compute plus I/O transfer), the bench must satisfy:

$$T_{exec,max} \le T_s$$

Engineers usually keep utilization $U = T_{exec,max}/T_s$ well below 1, because margin absorbs load spikes. [Inference] A target of roughly 70% or less is a common practice, not a standard.

**2. Loop latency and phase margin.** Every delay in the loop (ADC conversion, DAC update, I/O driver, one-step simulator delay, bus transport) acts as a pure delay $e^{-s t_d}$. At the controller's gain crossover frequency $f_c$, this costs phase margin:

$$\Delta\phi_{deg} = 360 \cdot f_c \cdot t_d$$

For example, with $f_c = 200\ \text{Hz}$ and $t_d = 50\ \mu s$, $\Delta\phi = 3.6^\circ$. With $t_d = 500\ \mu s$, $\Delta\phi = 36^\circ$, enough to make a stable controller look unstable on the bench. The bench's own latency must be measured and kept small relative to the dynamics under test, or compensated in the model.

**3. Numerical stability of the solver.** For a plant mode with time constant $\tau$, explicit Euler integration is stable only if:

$$T_s < 2\tau$$

A practical choice is $T_s \le \tau/10$ for acceptable accuracy. Fast electrical dynamics (such as PWM-switched current) often force a smaller step than the mechanical dynamics need, which is why power-electronics HIL commonly moves to FPGA solvers. Stiff systems may need implicit or specialized fixed-step solvers.

**Key Points**

- Determinism matters more than raw speed. A stable 100 µs step with 2 µs jitter beats a 20 µs step that occasionally slips.
- Use a hardware timer, a synchronized clock (for example IEEE 1588 PTP), or an I/O-triggered tick to align the simulator and the DUT where phase relationships matter.
- Always log overruns. A run with a deadline miss should be flagged invalid rather than pass or fail.

### Plant Modeling for Robotics

The model must capture the dynamics the DUT's control law and diagnostics react to. For a servo joint, a common baseline combines an electrical and a mechanical equation:

$$L\frac{di}{dt} = v - Ri - k_e\omega$$



$$J\frac{d\omega}{dt} = k_t i - b\omega - \tau_L$$



$$\frac{d\theta}{dt} = \omega$$

where $v$ is applied voltage, $i$ is current, $\omega$ is angular velocity, $\theta$ is position, $L$ and $R$ are winding inductance and resistance, $k_e$ and $k_t$ are the back-EMF and torque constants, $J$ is inertia, $b$ is viscous friction, and $\tau_L$ is load torque.

A forward-Euler discretization at step $T_s$ gives the update the real-time target executes:

$$i_{k+1} = i_k + \frac{T_s}{L}\left(v_k - R\,i_k - k_e\,\omega_k\right)$$



$$\omega_{k+1} = \omega_k + \frac{T_s}{J}\left(k_t\,i_k - b\,\omega_k - \tau_{L,k}\right)$$



$$\theta_{k+1} = \theta_k + T_s\,\omega_k$$

Model **sensors** as well as the plant, because the DUT sees sensor outputs, not true states. An incremental encoder, for example, quantizes position:

$$N_{counts} = \left\lfloor \theta \cdot \frac{4 \cdot PPR}{2\pi} \right\rfloor$$

where $PPR$ is pulses per revolution and the factor 4 reflects quadrature decoding. Add noise, offset, bandwidth limits, and latency to sensor models where the real sensor has them.

**Fidelity guidance**

- Start with the lowest-fidelity model that exercises the controller's real behavior, then add effects (Coulomb friction, backlash, cogging torque, saturation, temperature dependence) as tests demand them.
- Parameterize models and keep parameters in versioned configuration files, not in the model binary.
- Validate models against measurements from the real hardware before trusting HIL results. [Inference] Model-to-hardware mismatch is a leading source of misleading HIL outcomes in practice.

### I/O Interfaces and Signal Conditioning

| Signal type | Example in robotics | Bench technique |
| --- | --- | --- |
| Analog sensor input to DUT | Current sense, potentiometer, torque sensor | DAC output with scaling and filtering |
| Analog output from DUT | Command voltage to a driver | ADC capture at simulator rate |
| PWM from DUT | Motor drive gate commands | Timer/FPGA capture of duty and frequency |
| Quadrature encoder | Joint position feedback | FPGA-generated A/B/Z waveforms |
| Resolver / SinCos | High-reliability position feedback | Emulated excitation response (sin/cos) |
| Digital I/O | Limit switches, brake release, enable lines | Isolated DIO channels |
| Fieldbus | CAN, CAN FD, EtherCAT, Modbus, serial | Restbus simulation or a real bus master/slave node |
| Robot middleware | ROS 2 topics and services | Simulator publishing sensor topics; DUT consuming them |

**ROS 2 note.** When the DUT is a compute board running ROS 2 nodes, a physics simulator (for example Gazebo) often replaces the plant. Such a bench is usually soft real-time unless the simulator and transport are specifically engineered for determinism. Simulation time (`use_sim_time`) must be handled consistently, and message latency and QoS settings affect results. Behavior varies by middleware vendor, DDS implementation, and system load.

### Fault Injection

Fault injection checks that the DUT's diagnostics, degradation logic, and safe-state transitions behave as specified.

| Fault class | Examples | Mechanism |
| --- | --- | --- |
| Wiring | Open circuit, short to ground, short to supply, cross-short | FIU relays or switch matrix |
| Sensor | Stuck-at value, offset, drift, noise burst, dropout | Model-level injection |
| Actuator | Phase loss, stalled rotor, reduced torque constant | Model parameter change |
| Power | Under-voltage, brown-out, supply ripple | Programmable power supply |
| Communication | Message loss, corrupted CRC, delayed frames, bus-off | Restbus simulation or bus error injector |
| Timing | Delayed or missed sensor updates | Delay line in the simulator |

Model-level injection is flexible and fast. Electrical injection through the FIU exercises the DUT's real input circuitry, so the two are complementary. Specify, for each fault, the expected DUT reaction and the maximum reaction time. Safety-related requirements often express this as a fault-handling time budget.

### Test Automation Software Architecture

Separate three layers: the **test cases** (what to verify), a **hardware abstraction layer** (how to talk to the bench), and the **bench drivers** (vendor-specific APIs). This keeps tests portable across benches and lets the same tests run on SIL as a fast pre-check.

```mermaid
flowchart TD
    A["Reserve bench"] --> B["Flash DUT firmware"]
    B --> C["Bench self-test"]
    C -->|pass| D["Load plant model and parameters"]
    C -->|fail| Z["Mark bench faulty and stop"]
    D --> E["Run scenario"]
    E --> F["Inject faults if specified"]
    F --> G["Capture signals and bus traces"]
    G --> H["Evaluate pass/fail criteria"]
    H --> I["Return to safe state"]
    I --> J{"More tests?"}
    J -->|yes| D
    J -->|no| K["Publish report and release bench"]
```

**Example**

The following Python sketch uses `pytest`. `connect_bench` and the bench methods are a hypothetical project-specific abstraction layer, not a vendor API. A real project would implement them on top of its simulator's SDK.

```python
import os
import numpy as np
import pytest


def step_metrics(t, y, target, band=0.02):
    """Compute step-response metrics for a position step."""
    t = np.asarray(t, dtype=float)
    y = np.asarray(y, dtype=float)
    span = target - y[0]
    norm = (y - y[0]) / span                      # 0 -> start, 1 -> target

    overshoot_pct = max(0.0, (norm.max() - 1.0) * 100.0)

    rise_time = np.nan
    if (norm >= 0.1).any() and (norm >= 0.9).any():
        rise_time = t[np.argmax(norm >= 0.9)] - t[np.argmax(norm >= 0.1)]

    outside = np.where(np.abs(norm - 1.0) > band)[0]
    if outside.size == 0:
        settling_time = 0.0
    elif outside[-1] == len(t) - 1:
        settling_time = np.inf                    # never settled in the window
    else:
        settling_time = t[outside[-1] + 1] - t[0]

    return {
        "overshoot_pct": overshoot_pct,
        "rise_time_s": rise_time,
        "settling_time_s": settling_time,
        "steady_state_error": abs(target - y[-1]),
    }


@pytest.fixture
def bench():
    b = connect_bench(os.environ["BENCH_URI"])    # hypothetical factory
    b.reset()
    yield b
    b.safe_state()                                 # always leave the bench safe
    b.close()


@pytest.mark.requirement("REQ-JOINT-012")          # custom marker; register in pytest.ini
def test_position_step_response(bench):
    bench.configure_plant(load_inertia_kgm2=0.02, friction_nm_s=0.01)
    bench.power_on_dut()
    bench.start_capture(["theta_rad", "i_phase_a", "dut_pwm_duty"], rate_hz=10_000)

    bench.set_signal("position_cmd_rad", 0.5)
    bench.wait(1.5)

    cap = bench.stop_capture()
    assert not bench.overruns(), "Simulator deadline overrun: result invalid"

    m = step_metrics(cap["t"], cap["theta_rad"], target=0.5)
    assert m["overshoot_pct"] <= 10.0
    assert m["settling_time_s"] <= 0.8
    assert m["steady_state_error"] <= 0.002


@pytest.mark.requirement("REQ-JOINT-031")
@pytest.mark.parametrize("fault", ["encoder_open", "encoder_stuck", "phase_a_short_gnd"])
def test_fault_triggers_safe_stop(bench, fault):
    bench.power_on_dut()
    bench.set_signal("position_cmd_rad", 0.3)
    bench.wait(0.5)

    t_inject = bench.inject_fault(fault)
    reached, t_reached = bench.wait_for_state("dut_state", "SAFE_STOP", timeout_s=0.2)

    assert reached, f"DUT did not reach SAFE_STOP after {fault}"
    assert (t_reached - t_inject) <= 0.050         # example reaction-time requirement
    assert abs(bench.get_signal("torque_nm")) < 0.05
```

**Output**

An illustrative (not measured) test run summary:

```plaintext
tests/hil/test_joint.py::test_position_step_response PASSED
tests/hil/test_joint.py::test_fault_triggers_safe_stop[encoder_open] PASSED
tests/hil/test_joint.py::test_fault_triggers_safe_stop[encoder_stuck] PASSED
tests/hil/test_joint.py::test_fault_triggers_safe_stop[phase_a_short_gnd] FAILED
  AssertionError: DUT did not reach SAFE_STOP after phase_a_short_gnd
```

### Continuous Integration

HIL benches are scarce shared resources, so CI must **serialize access**, **flash a known build**, and **preserve artifacts**. A self-hosted runner attached to the bench host is the usual pattern. The GitLab CI example below shows the shape; syntax details vary by CI system and version.

```yaml
stages: [build, sil, hil]

hil-regression:
  stage: hil
  tags: [hil-bench]            # selects the runner attached to the bench
  resource_group: hil-bench-01 # serializes jobs that use this bench
  timeout: 45m
  needs: [build-firmware, sil-tests]
  script:
    - python -m pip install -r requirements-test.txt
    - ./tools/flash_dut.sh build/firmware.elf
    - pytest tests/hil -m "not long" --junitxml=reports/hil.xml
  artifacts:
    when: always
    paths: [reports/, captures/]
    reports:
      junit: reports/hil.xml
```

**Practices**

- Run fast **SIL** tests first. Only builds that pass them consume bench time.
- Split suites by duration: a short smoke suite per commit, a long regression suite nightly.
- Record firmware hash, model version, parameter set, bench ID, and calibration date with every result.
- Treat a bench fault (self-test failure, E-stop, overrun) as an **infrastructure failure**, separate from a product test failure.

### Test Design and Pass/Fail Criteria

- **Requirement traceability:** Each test links to one or more requirement IDs, and every requirement has at least one test or a documented reason for none.
- **Quantitative criteria:** State tolerances explicitly (overshoot, settling time, current limit, reaction time). Avoid visual or subjective checks.
- **Scenario coverage:** Cover nominal operation, boundaries (maximum payload, minimum supply), degraded modes, and fault combinations.
- **Determinism:** Fix random seeds for noise models and log them so failures are reproducible.
- **Timing assertions:** Check not only values but when they occur: reaction latency, watchdog periods, and bus message cycle times.
- **Statistical tests:** Where noise or jitter makes single runs unreliable, repeat tests and assert on distributions rather than single samples.

### Bench Validation and Calibration

A bench is a measuring instrument and needs the same discipline.

- **Loop latency measurement:** Drive a known signal out, loop it back through the I/O path, and measure round-trip delay. Record the result and compare it with the budget derived from the phase-margin formula above.
- **I/O accuracy:** Periodically calibrate DAC and ADC channels with a reference meter.
- **Jitter and overrun statistics:** Monitor the simulator's step-time distribution during test runs.
- **Model correlation:** Compare bench responses to measurements from the physical system for a few reference maneuvers and keep the correlation report with the model.
- **Self-test at start of each session:** Loopback checks, FIU relay checks, supply checks, and a known-good DUT or simulated DUT response.

### Safety and Operation

- Wire an **E-stop** that removes power from any real actuator or power stage regardless of software state.
- Add **hardware interlocks** and limits (current, voltage, travel) independent of the simulator, because a model bug must never be able to damage hardware.
- Use a **watchdog**: if the test host or simulator stops responding, the bench goes to a defined safe state.
- Make fault-injection relays **fail-safe** (default to the connected, non-faulted state on power loss).
- Keep access control and logging: who ran what, on which firmware, with which parameters.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Overruns ignored | Silent invalid results | Fail runs on any overrun; log utilization |
| Unmeasured loop latency | False instability or false confidence | Measure and budget the latency |
| Overly ideal sensor models | Controller passes on the bench, fails in the field | Add noise, quantization, delay |
| Model tuned to pass tests | Circular validation | Correlate against independent measurements |
| Shared bench with no locking | Corrupted runs | Resource groups, reservation system |
| Flaky tests blamed on firmware | Wasted debugging | Separate infrastructure failures from product failures |
| FIU used without limits | Bench or DUT damage | Current/voltage limiting, interlocks |
| Treating HIL as a replacement for field tests | Missed real-world effects | Use HIL to complement physical testing |

**Conclusion**

HIL test benches let teams exercise real controller hardware and firmware against simulated robots, loads, sensors, and faults, which makes timing-sensitive and safety-relevant behavior testable early, repeatably, and automatically. A bench is trustworthy only when its real-time performance, I/O accuracy, and plant model are themselves validated. Combined with a layered test automation architecture and CI integration, it turns hardware integration testing into a routine regression activity.

**Related Topics**

- Software-in-the-Loop and Processor-in-the-Loop testing
- Power Hardware-in-the-Loop (PHIL) and controller hardware-in-the-loop (CHIL)
- Real-time operating systems and `PREEMPT_RT` configuration
- FPGA-based simulation for fast dynamics
- Plant model validation and parameter identification
- Fault injection and safety verification (fault-handling time budgets, diagnostic coverage)
- Restbus simulation for CAN, CAN FD, and EtherCAT
- Simulation-based testing for ROS 2 (Gazebo, Isaac Sim)
- Test requirements traceability and reporting
- CI/CD pipelines for embedded and robotic systems