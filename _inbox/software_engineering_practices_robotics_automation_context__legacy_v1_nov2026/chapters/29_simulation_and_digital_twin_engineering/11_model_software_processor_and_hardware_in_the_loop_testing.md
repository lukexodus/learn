## Model, Software, Processor, and Hardware in the Loop Testing


X-in-the-loop (XiL) testing verifies a controller by closing the feedback loop around it with a simulated plant, so that the controller is exercised against dynamic behavior instead of static input vectors. The same controller is tested in progressively more realistic forms: as a **model** (MIL), as **production code on a host PC** (SIL), as **code on the target processor** (PIL), and as **the final hardware** connected to a real-time simulator through physical I/O (HIL). Each stage replaces one more simulated element with a real one, which exposes a different class of defects at a different cost. Together the stages form the core verification chain for control software in robots, drives, vehicles, and automation systems.

### Core Concepts

- **Unit under test (UUT / DUT)**: The controller in whatever form the current stage tests. It can be a model, compiled source, a binary on a target CPU, or a complete electronic control unit (ECU) or PLC.
- **Plant model**: A mathematical model of the controlled physical system (motor, joint, vehicle, process) and its sensors and actuators. It is closed in feedback with the UUT.
- **Closed-loop vs. open-loop testing**: In open-loop tests, recorded or scripted inputs drive the UUT and its outputs are checked. In closed-loop tests the plant model reacts to the UUT's outputs, so the UUT's own actions shape its next inputs.
- **Stimulus and scenario**: The reference commands, disturbances, parameter variations, and faults applied during a test.
- **Test oracle**: The rule that decides pass or fail. Examples are a requirement-derived assertion on a signal (settling time, overshoot, limit respected) or an equivalence criterion against a reference implementation.
- **Fidelity**: How closely the plant model reproduces the real system over the frequency and amplitude range that matters for the test.
- **Determinism**: The property that identical inputs, initial state, and configuration produce identical outputs. It underpins regression testing and is easy to achieve in MIL and SIL and harder in HIL.
- **Hard real time**: Every simulation step must complete before its deadline. A missed deadline invalidates a HIL test run.
- **Back-to-back (equivalence) testing**: Running identical stimuli through two representations of the same controller (for example model and generated code) and comparing outputs within a defined tolerance.
- **Fault insertion**: Deliberately injecting sensor, actuator, bus, or power faults to test diagnostic and safe-state behavior.
- **Test reuse across levels**: The practice of writing a scenario once and executing it on every XiL level through a common interface.

### Position in the Development Flow

```mermaid
flowchart TD
    REQ["Requirements and scenarios"] --> MODEL["Controller model and plant model"]
    MODEL --> MIL["MIL: model controller, model plant"]
    MIL --> CODE["Production code: hand-written or generated"]
    CODE --> SIL["SIL: code compiled for host, model plant"]
    SIL --> CROSS["Cross-compile for target processor"]
    CROSS --> PIL["PIL: code on target CPU or simulator, model plant on host"]
    PIL --> INTEG["Integrate on final hardware and drivers"]
    INTEG --> HIL["HIL: real hardware, real-time plant simulator"]
    HIL --> SYS["System tests: test bench, robot, vehicle, plant"]
    MIL -. "reference traces" .-> SIL
    SIL -. "back-to-back comparison" .-> PIL
    PIL -. "back-to-back comparison" .-> HIL
    HIL -. "failures feed back as new scenarios" .-> REQ
```

The principle behind this sequence is early detection: algorithm defects are cheapest to find in MIL, coding and numeric defects in SIL and PIL, and integration defects in HIL. Skipping a stage does not remove its defect class. It moves the discovery to a later and costlier stage.

(svg_diagram) The four XiL levels:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 300" width="940" height="300" role="img" fill="none" stroke="currentColor" stroke-width="1.5" font-family="sans-serif" font-size="13">
<title>X-in-the-Loop Levels (svg_diagram)</title>
<text x="20" y="26" fill="currentColor" stroke="none" font-size="15" font-weight="bold">X-in-the-Loop Levels (svg_diagram)</text>
<rect x="20" y="50" width="200" height="150" rx="5" />
<text x="90" y="76" fill="currentColor" stroke="none" font-weight="bold">MIL</text>
<text x="34" y="104" fill="currentColor" stroke="none" font-size="12">Controller: model</text>
<text x="34" y="126" fill="currentColor" stroke="none" font-size="12">Plant: model</text>
<text x="34" y="148" fill="currentColor" stroke="none" font-size="12">Time: simulated</text>
<text x="34" y="170" fill="currentColor" stroke="none" font-size="12">Checks: algorithm, logic</text>
<line x1="220" y1="125" x2="247" y2="125" marker-end="url(#arr5)" />
<rect x="250" y="50" width="200" height="150" rx="5" />
<text x="326" y="76" fill="currentColor" stroke="none" font-weight="bold">SIL</text>
<text x="264" y="104" fill="currentColor" stroke="none" font-size="12">Controller: code on host PC</text>
<text x="264" y="126" fill="currentColor" stroke="none" font-size="12">Plant: model</text>
<text x="264" y="148" fill="currentColor" stroke="none" font-size="12">Time: simulated</text>
<text x="264" y="170" fill="currentColor" stroke="none" font-size="12">Checks: code vs. model</text>
<line x1="450" y1="125" x2="477" y2="125" marker-end="url(#arr5)" />
<rect x="480" y="50" width="200" height="150" rx="5" />
<text x="556" y="76" fill="currentColor" stroke="none" font-weight="bold">PIL</text>
<text x="494" y="104" fill="currentColor" stroke="none" font-size="12">Controller: on target CPU</text>
<text x="494" y="126" fill="currentColor" stroke="none" font-size="12">Plant: model on host</text>
<text x="494" y="148" fill="currentColor" stroke="none" font-size="12">Time: lock-step</text>
<text x="494" y="170" fill="currentColor" stroke="none" font-size="12">Checks: arithmetic, timing</text>
<line x1="680" y1="125" x2="707" y2="125" marker-end="url(#arr5)" />
<rect x="710" y="50" width="210" height="150" rx="5" />
<text x="788" y="76" fill="currentColor" stroke="none" font-weight="bold">HIL</text>
<text x="724" y="104" fill="currentColor" stroke="none" font-size="12">Controller: real hardware</text>
<text x="724" y="126" fill="currentColor" stroke="none" font-size="12">Plant: real-time simulator</text>
<text x="724" y="148" fill="currentColor" stroke="none" font-size="12">Time: hard real time</text>
<text x="724" y="170" fill="currentColor" stroke="none" font-size="12">Checks: I/O, timing, faults</text>
<line x1="30" y1="235" x2="910" y2="235" marker-end="url(#arr5)" />
<text x="30" y="260" fill="currentColor" stroke="none" font-size="12">Faster, cheaper, easier to debug and parallelize</text>
<text x="560" y="260" fill="currentColor" stroke="none" font-size="12">More realistic, more costly, closer to the product</text>
</svg>

### Comparison of the Levels

| Aspect | MIL | SIL | PIL | HIL |
| --- | --- | --- | --- | --- |
| Controller form | Model (block diagram, state machine, script) | Production source compiled for the host | Production code on the target processor or an instruction-set simulator | Final hardware running the production software |
| Plant | Model | Model | Model on the host | Model on a real-time simulator with physical I/O |
| Time base | Simulated (often faster than real time) | Simulated | Lock-step, controlled by the host | Wall-clock, hard real time |
| Typical defects found | Wrong algorithm, requirement gaps, tuning errors, logic errors | Coding errors, data-type and scaling errors, code-generation issues | Target arithmetic differences, compiler effects, memory use, execution time | Driver and I/O errors, interrupt and timing problems, bus behavior, fault handling, integration errors |
| Speed and scale | Fastest, easily parallelized | Fast, easily parallelized | Slow, limited by the communication link | Real time only, limited by bench count |
| Cost and effort | Low | Low to moderate | Moderate | High |
| Not covered | Implementation effects | Target and I/O effects | I/O, peripherals, real-time interaction | Physical effects absent from the plant model (EMC, vibration, thermal, wiring) |

### Model in the Loop (MIL)

**Purpose.** Validate the control algorithm and its requirements before any code exists. The controller (a block diagram, state machine, script, or behavior tree) runs against a plant model in a single simulation.

**Typical setup.**

- A simulation environment (a block-diagram tool, a Modelica tool, a Python or C++ simulation, or a co-simulation master) hosts both models. Plant models from other tools can be packaged using the **Functional Mock-up Interface (FMI)**, a standard that exports a model as a ZIP archive (an FMU) with its own solver, which a master program steps through a small C API.
- The plant uses a variable-step or fixed-step solver chosen for accuracy. The controller runs at its design sample period with an explicit zero-order hold on its outputs.
- Test scenarios (step commands, ramps, disturbances, parameter sweeps, Monte Carlo draws) are scripted and executed in batch.

**What MIL is good at.**

- Verifying requirements such as rise time, overshoot, settling time, steady-state error, limit compliance, and mode-transition logic.
- Parameter sweeps and robustness analysis over plant uncertainty, because runs are cheap and parallel.
- Producing **reference traces** that later stages compare against.
- Checking model coverage (states, transitions, decisions) and finding dead logic.

**Limits.**

- Floating-point double precision hides finite-word-length effects.
- Idealized timing hides sample delay, jitter, and computation time unless they are modeled explicitly.
- MIL results are only as valid as the plant model. A controller that is correct against an inaccurate plant proves little.

**Practices.**

- Model the controller's real sample period, one-sample computation delay, sensor quantization, and actuator saturation and rate limits, even in MIL. This keeps later stage differences small.
- Keep the plant model at a fidelity appropriate to the test. A model that is too detailed slows regression, and one that is too coarse misses failure modes.
- Record the solver, step settings, parameter values, and random seeds with every result.

### Software in the Loop (SIL)

**Purpose.** Verify that the *implementation* matches the *design*. The production controller source (hand-written or generated from the model) is compiled for the development host and run against the same plant model used in MIL.

**What it adds over MIL.**

- Detects code-generation or translation errors, data-type and scaling mistakes, integer overflow, uninitialized variables, and incorrect handling of sample-time or mode logic.
- Enables **back-to-back testing**: the SIL output must match the MIL reference within a tolerance.
- Allows structural code coverage (statement, branch, and modified condition/decision coverage) to be measured on the real code.
- Allows dynamic analysis tools (sanitizers, static analyzers, memory checkers) to run in a convenient environment.

**Typical interface.** The controller is wrapped behind a small, platform-neutral step API, so the same source runs on the host and on the target:

```c
/* pi_ctrl.h */
#ifndef PI_CTRL_H
#define PI_CTRL_H

typedef struct { float kp, ki_ts, umax, integ; } PiState;

void  pi_init(PiState *s, float kp, float ki, float ts, float umax);
float pi_step(PiState *s, float ref, float meas);

#endif
```

```c
/* pi_ctrl.c */
#include "pi_ctrl.h"

void pi_init(PiState *s, float kp, float ki, float ts, float umax) {
    s->kp = kp; s->ki_ts = ki * ts; s->umax = umax; s->integ = 0.0f;
}

float pi_step(PiState *s, float ref, float meas) {
    const float e     = ref - meas;
    const float u     = s->kp * e + s->integ;
    const float u_sat = (u > s->umax) ? s->umax : (u < -s->umax) ? -s->umax : u;
    /* Conditional integration: do not integrate further into saturation */
    if (u == u_sat || e * u < 0.0f) s->integ += s->ki_ts * e;
    return u_sat;
}
```

A host-side adapter loads the compiled library and exposes it to the test harness:

```bash
gcc -shared -fPIC -O2 -Wall -Wextra -o libpi.so pi_ctrl.c
```

```python
import ctypes as C


class PiState(C.Structure):
    _fields_ = [("kp", C.c_float), ("ki_ts", C.c_float),
                ("umax", C.c_float), ("integ", C.c_float)]


class CPiAdapter:
    """Wraps the production C controller so it plugs into the same test harness as the model."""

    def __init__(self, kp, ki, ts, umax, lib_path="./libpi.so"):
        self.lib = C.CDLL(lib_path)
        self.lib.pi_init.argtypes = [C.POINTER(PiState), C.c_float, C.c_float,
                                     C.c_float, C.c_float]
        self.lib.pi_step.argtypes = [C.POINTER(PiState), C.c_float, C.c_float]
        self.lib.pi_step.restype = C.c_float
        self.state = PiState()
        self.lib.pi_init(C.byref(self.state), kp, ki, ts, umax)

    def update(self, r, y):
        return self.lib.pi_step(C.byref(self.state), r, y)
```

**SIL pitfalls.**

- Host and target differ in word size (`int`, `long`, pointer width), endianness, alignment, and floating-point behavior (for example extended-precision intermediates on some host configurations). A SIL pass does not prove the target behaves identically.
- Signed right shifts of negative integers are implementation-defined in C. Common compilers use arithmetic shifts, but a SIL result should not be assumed to carry over to every toolchain.
- Compiler flags used for SIL (debug, no optimization) differ from production flags, so optimization-dependent bugs may not appear.

### Processor in the Loop (PIL)

**Purpose.** Run the production binary on the actual target processor (or a faithful instruction-set simulator) while the plant model stays on the host. It isolates *processor and toolchain* effects from I/O and real-time effects.

**What it adds over SIL.**

- **Target arithmetic**: native word sizes, the target's floating-point unit (single vs. double precision, rounding, fused multiply-add behavior), fixed-point saturation instructions, and compiler optimization effects.
- **Memory**: actual code size, stack and heap usage, RAM and flash placement, alignment, and linker behavior.
- **Execution cost**: measured cycles per step, for profiling and for checking against the available time budget.
- **Toolchain faults**: miscompilation, undefined-behavior exposure under optimization, and incorrect library or startup configuration.

**Execution model.** PIL is normally **lock-step and not real time**. The host sends inputs for step $k$, the target computes and replies, and the host advances the plant. The communication channel (debug probe, semihosting, UART, USB, Ethernet) sets the throughput, and the target timers may run only in a slowed or on-demand mode. Therefore, PIL validates *what* the code computes and *how many cycles* it uses, not how it behaves under real interrupt timing.

Target-side harness (board-specific functions are placeholders that your HAL or debug-link library supplies):

```c
#include <stdint.h>
#include "pi_ctrl.h"

extern uint32_t cycle_counter(void);           /* e.g. a core cycle-count register */
extern int  link_read(void *buf, uint32_t n);  /* blocking read from host link     */
extern void link_write(const void *buf, uint32_t n);

typedef struct __attribute__((packed)) { uint32_t seq; float ref, meas; } Req;
typedef struct __attribute__((packed)) { uint32_t seq; float u; uint32_t cycles; } Rsp;

int main(void) {
    PiState s;
    pi_init(&s, 5.0f, 20.0f, 0.001f, 24.0f);
    Req rq; Rsp rp;
    for (;;) {
        link_read(&rq, sizeof rq);
        const uint32_t t0 = cycle_counter();
        const float u = pi_step(&s, rq.ref, rq.meas);
        const uint32_t t1 = cycle_counter();
        rp.seq = rq.seq; rp.u = u; rp.cycles = t1 - t0;   /* unsigned math handles wrap */
        link_write(&rp, sizeof rp);
    }
}
```

Host side exchange (the device path and baud rate depend on your board):

```python
import struct
import serial   # pyserial

port = serial.Serial("/dev/ttyACM0", 921600, timeout=1.0)


def target_step(seq, ref, meas):
    port.write(struct.pack("<Iff", seq, ref, meas))     # 12 bytes, no padding
    data = port.read(12)
    if len(data) != 12:
        raise TimeoutError("target did not answer")
    seq_r, u, cycles = struct.unpack("<IfI", data)
    if seq_r != seq:
        raise RuntimeError("out-of-sequence reply")
    return u, cycles
```

**Timing evidence from PIL.** The *observed* maximum cycle count is a lower bound on the worst-case execution time (WCET), not the WCET itself, because data-dependent paths and cache or pipeline states may not be exercised. Use measurement-based results with an explicit safety margin, or complement them with static WCET analysis where required. For a set of periodic tasks scheduled by rate-monotonic priorities, a sufficient (not necessary) schedulability test is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

where $C_i$ is the worst-case execution time and $T_i$ the period of task $i$. The bound tends to $\ln 2 \approx 0.693$ as $n$ grows. Exact response-time analysis is less conservative.

### Hardware in the Loop (HIL)

**Purpose.** Test the real controller hardware running the real software, in real time, against a simulated plant, with the controller's actual electrical interfaces. HIL finds the defects that no software-only stage can: driver errors, wrong pin or channel mapping, interrupt and DMA timing, ADC and PWM behavior, bus-communication problems, watchdog and reset behavior, and fault handling.

#### Architecture

```mermaid
flowchart LR
    HOST["Host PC: test automation, scenario control, logging"] <--> RTS["Real-time simulator: plant model, fixed-step solver, I/O scheduler"]
    RTS <--> IO["I/O boards: ADC, DAC, digital, PWM capture, encoder emulation, bus interfaces"]
    IO <--> COND["Signal conditioning and fault insertion unit"]
    COND <--> UUT["Controller under test: ECU, drive, or PLC"]
    UUT -. "optional" .-> LOAD["Load emulation or real actuator or sensor"]
    PSU["Power supply and breakout box"] --> UUT
    HOST -. "fault commands" .-> COND
```

| Component | Role |
| --- | --- |
| Host PC | Edits and compiles models, downloads them to the simulator, runs test scripts, collects results |
| Real-time simulator | Executes the plant model at a fixed step with deterministic timing. It is CPU-based (a real-time OS such as a PREEMPT_RT-patched Linux, an RTOS, or a proprietary one) or FPGA-based, or both |
| I/O boards | Convert between the model's signals and the controller's electrical signals |
| Signal conditioning | Scales voltages and currents, provides isolation, adds sensor-style loads and pull-ups |
| Fault insertion unit (FIU) | Switches signals to open, short to ground, short to supply, or to another line, to emulate wiring and sensor faults |
| Load and actuator emulation | Dummy loads, electronic loads, or the real actuator, for drivers and power stages |
| Breakout box and measurement | Gives access for scopes, loggers, and manual probing |

#### Interface Types

| Direction (from the controller) | Signal type | Typical simulator-side hardware |
| --- | --- | --- |
| Controller inputs | Analog sensors (voltage, current, resistance) | DAC channels, programmable resistors |
| Controller inputs | Encoders, resolvers, Hall sensors | Quadrature or sin/cos generators, FPGA timing |
| Controller inputs | Digital switches, interlocks | Digital outputs |
| Controller inputs | Bus messages (CAN, CAN FD, LIN, Ethernet, EtherCAT, serial) | Bus interface cards with restbus simulation |
| Controller outputs | PWM, enable, and gate signals | PWM capture or timing units, ideally FPGA-timestamped |
| Controller outputs | Analog and digital actuator commands | ADC channels, digital inputs |
| Controller outputs | Bus messages | Bus interface cards |

#### Real-Time Plant Model Requirements

- **Fixed-step solver** with a step $T_s$ chosen small enough for the fastest relevant dynamics. A common guideline is 10 to 20 steps per period of the fastest dynamic of interest [guideline, verify per application].
- **Bounded, deterministic execution**: no dynamic memory allocation, unbounded loops, file I/O, or blocking calls inside the step. Variable-step solvers and zero-crossing iteration are generally unsuitable.
- **Deadline condition**: the worst-case step time $C_{max}$ plus jitter $J$ must fit in the step period, with margin:

$$C_{max} + J \le T_s$$

- **Overrun policy**: Detect and count overruns. A run containing an overrun should be flagged invalid, because the controller saw a time-distorted plant.
- **Fast switching dynamics** (power converters with PWM) need either very small steps or FPGA execution with sub-step timing of the PWM edges, because a CPU step much longer than the switching period cannot resolve the edges.

Skeleton of a CPU-based fixed-step model loop on Linux with a real-time scheduling policy (the `io_*` and `plant_step` functions are placeholders for your I/O driver and model):

```cpp
#include <time.h>
#include <cstdint>

static inline int64_t now_ns() {
    timespec t; clock_gettime(CLOCK_MONOTONIC, &t);
    return int64_t(t.tv_sec) * 1000000000LL + t.tv_nsec;
}
static inline void add_ns(timespec &t, int64_t ns) {
    t.tv_nsec += ns;
    while (t.tv_nsec >= 1000000000L) { t.tv_nsec -= 1000000000L; ++t.tv_sec; }
}

void rt_model_loop(int64_t period_ns, double dt) {
    timespec next; clock_gettime(CLOCK_MONOTONIC, &next);
    uint64_t overruns = 0;
    for (;;) {
        add_ns(next, period_ns);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, nullptr);
        const int64_t t0 = now_ns();

        io_read(inputs);                // PWM duty, enables, bus messages from the controller
        plant_step(state, inputs, dt);  // fixed-step solver, bounded execution time
        io_write(outputs);              // DAC sensor values, encoder emulation, bus messages

        if (now_ns() - t0 > period_ns) ++overruns;   // log it and mark the run invalid
    }
}
```

Commercial and FPGA-based simulators use hardware-timed I/O instead of software sleeps, which gives much lower jitter. [Version-dependent] The achievable jitter on a general-purpose OS depends on kernel configuration, CPU isolation, and hardware, so measure it on the target system.

#### Timing Behavior

```mermaid
sequenceDiagram
    participant S as Real-time simulator
    participant U as Controller under test
    S->>S: Plant step k, compute sensor values
    S->>U: Update DAC and bus messages
    U->>U: ADC sample and conversion
    U->>U: Control computation in task or ISR
    U->>S: Update PWM or command output
    S->>S: Capture command at next step boundary
    S->>S: Plant step k+1 uses captured command
```

Every stage in this chain contributes latency that the real system does not have. The added delay $T_d$ erodes the loop's phase margin. For a loop with gain crossover frequency $\omega_c$ (rad/s):

$$\Delta\varphi \approx \omega_c\,T_d, \qquad T_{d,max} = \frac{PM}{\omega_c}$$

where $PM$ is the phase margin in radians and $T_{d,max}$ is the largest pure delay the loop tolerates before reaching instability (using the linear approximation and ignoring crossover shifts). A reasonable engineering goal is that HIL-introduced latency is small compared with $T_{d,max}$ and with the latency of the real system [guideline]. Contributions to $T_d$ typically include:

- DAC update and settling for emulated sensors.
- Controller ADC acquisition and conversion.
- Interrupt latency and the controller's computation.
- PWM or output update timing.
- Simulator capture of the controller output, which quantizes to the simulator step (up to one $T_s$ of extra delay for sampled outputs).

Compensation methods exist (for example predicting the plant state across the I/O delay, or timestamp-aligned capture on an FPGA), but they alter the plant signal and must be validated.

**Converter resolution.** An $N$-bit converter with full-scale range $V_{FS}$ has a least significant bit and quantization noise (RMS, for a uniform error) of:

$$\text{LSB} = \frac{V_{FS}}{2^N}, \qquad \sigma_q = \frac{\text{LSB}}{\sqrt{12}}$$

Choose simulator DAC and ADC resolution so that its quantization error is well below the controller's own ADC noise, or the HIL setup distorts the behavior under test.

#### Power Hardware in the Loop (PHIL)

When the device under test exchanges real power (a motor drive, an inverter, a battery charger), the simulator drives a **power amplifier or emulator** that reproduces the voltage or current of the simulated plant. The power interface adds dynamics of its own (bandwidth, delay, noise), and the closed loop through it can become unstable even when each side is stable alone. Interface algorithms (for example the ideal transformer method, with filtering or damping impedance) and a stability analysis of the coupled system are part of the design. Treat PHIL as a distinct engineering task with safety implications (energy levels, protections, emergency stops).

### Back-to-Back Test Comparison

For a reference trace $y_{ref}[k]$ (MIL) and a DUT trace $y_{dut}[k]$ (SIL, PIL, or HIL), a sample-wise criterion with absolute and relative tolerances is:

$$\left|y_{dut}[k] - y_{ref}[k]\right| \le \epsilon_{abs} + \epsilon_{rel}\,\left|y_{ref}[k]\right| \quad \forall k$$

Tolerances should come from analysis of the expected numerical differences (for example fixed-point resolution) and from requirement margins, not from tuning until the test passes. Sample-wise comparison breaks down when signals contain mode switches, thresholds, or time shifts, because a tiny numerical difference can move an event by one sample and produce a large pointwise error. For such signals, compare derived features (event times with a tolerance window, steady-state values, peak values) or use time-warped or temporal-logic comparisons.

### Worked Example: MIL, Fixed-Point Implementation, and HIL-like Effects

The following self-contained Python script builds one test harness and uses it for three purposes: a floating-point controller model (MIL reference), a Q16.16 fixed-point implementation (representing the finite-word-length effects that SIL or PIL would reveal), and a sweep of HIL-like impairments (loop latency and ADC quantization). The plant is a first-order speed process $\tau\,\dot{\omega} = K u - \omega$, with $K = 2$ rad/s per V and $\tau = 0.2$ s, plus a step load disturbance equivalent to 3 V at $t = 1$ s. The controller is a PI with output saturation and conditional-integration anti-windup, running at 1 kHz.

```python
import math
from collections import deque

TS = 1e-3                 # controller period (s)
DT = 1e-4                 # plant integration step (s)
SUB = round(TS / DT)      # plant steps per controller tick
KP, KI, UMAX = 5.0, 20.0, 24.0
REF = 4.0                 # speed reference (rad/s)


class Plant:
    """tau*dw/dt = K*u - w, exact zero-order-hold discretization."""

    def __init__(self, k=2.0, tau=0.2, dt=DT):
        self.a = math.exp(-dt / tau)
        self.b = k * (1.0 - self.a)
        self.w = 0.0

    def step(self, u):
        self.w = self.a * self.w + self.b * u
        return self.w


class FloatPI:
    """MIL reference: double-precision PI with conditional-integration anti-windup."""

    def __init__(self, kp, ki, ts, umax):
        self.kp, self.ki, self.ts, self.umax, self.i = kp, ki, ts, umax, 0.0

    def update(self, r, y):
        e = r - y
        u = self.kp * e + self.i
        sat = max(-self.umax, min(self.umax, u))
        if u == sat or e * u < 0:          # integrate unless pushing further into saturation
            self.i += self.ki * self.ts * e
        return sat


class FixedPI:
    """Fixed-point implementation in Q16.16 integers (same structure as FloatPI)."""
    FRAC = 16

    def __init__(self, kp, ki, ts, umax):
        s = 1 \<\< self.FRAC
        self.s = s
        self.kp_q = round(kp * s)
        self.kits_q = round(ki * ts * s)
        self.umax_q = round(umax * s)
        self.i_q = 0

    def update(self, r, y):
        e_q = round((r - y) * self.s)                      # measurement converted to Q16.16
        u_q = ((self.kp_q * e_q) \>\> self.FRAC) + self.i_q  # needs a 64-bit product on a 32-bit CPU
        sat_q = max(-self.umax_q, min(self.umax_q, u_q))
        if u_q == sat_q or e_q * u_q < 0:
            self.i_q += (self.kits_q * e_q) >> self.FRAC   # arithmetic shift: floors toward -inf
        return sat_q / self.s


def quantize(x, bits, full_scale=50.0):
    """Model an ADC over +/- full_scale; bits=None means ideal."""
    if bits is None:
        return x
    lsb = 2.0 * full_scale / (2 ** bits)
    return max(-full_scale, min(full_scale - lsb, round(x / lsb) * lsb))


def run(ctrl, ref=REF, t_end=2.0, delay=0, adc_bits=None, t_load=1.0, load_v=3.0):
    """Closed-loop run. delay = extra command latency in controller samples."""
    plant = Plant()
    pipe = deque([0.0] * delay)
    w, trace = 0.0, []
    for k in range(int(round(t_end / TS))):
        t = k * TS
        y = quantize(w, adc_bits)
        u = ctrl.update(ref, y)
        pipe.append(u)
        u_applied = pipe.popleft()                 # command from `delay` samples ago
        d = load_v if t >= t_load else 0.0         # load disturbance as a voltage equivalent
        for _ in range(SUB):
            w = plant.step(u_applied - d)
        trace.append((t, w, u))
    return trace


def metrics(trace, ref, t_load=1.0, band=0.02):
    pre = [(t, w) for t, w, _ in trace if t < t_load]
    overshoot = max(0.0, (max(w for _, w in pre) - ref) / ref * 100.0)
    outside = [t for t, w in pre if abs(w - ref) > band * ref]
    if not outside:
        settle = 0.0
    elif outside[-1] >= pre[-1][0]:
        settle = None                               # not settled before the load step
    else:
        settle = outside[-1] + TS
    dip = ref - min(w for t, w, _ in trace if t >= t_load)
    return {"overshoot": overshoot, "settle": settle, "dip": dip}


def back_to_back(ref_trace, dut_trace, abs_tol, rel_tol):
    """Worst-case error as a fraction of the allowed tolerance (>1 means a violation)."""
    worst = 0.0
    for (_, y_ref, _), (_, y_dut, _) in zip(ref_trace, dut_trace):
        allowed = abs_tol + rel_tol * abs(y_ref)
        worst = max(worst, abs(y_dut - y_ref) / allowed)
    return worst


if __name__ == "__main__":
    mil = run(FloatPI(KP, KI, TS, UMAX))
    fixed = run(FixedPI(KP, KI, TS, UMAX))
    ratio = back_to_back(mil, fixed, abs_tol=0.01, rel_tol=0.005)
    print(f"MIL vs fixed-point: worst error / tolerance = {ratio:.3f} "
          f"({'PASS' if ratio <= 1.0 else 'FAIL'})")

    print("\nHIL-like effects (12-bit ADC plus command latency)")
    print("delay_ms  overshoot_%  settle_s  load_dip_rad_s")
    for d in (0, 2, 5, 10, 20):
        m = metrics(run(FloatPI(KP, KI, TS, UMAX), delay=d, adc_bits=12), REF)
        settle = f"{m['settle']:.3f}" if m["settle"] is not None else "none"
        print(f"{d:8d}  {m['overshoot']:11.1f}  {settle:>8}  {m['dip']:14.3f}")
```

**Output**

Exact numbers depend on the platform's floating-point behavior, so run the script to see them. The expected qualitative behavior is:

- The first line reports a back-to-back ratio well below 1 and `PASS`. The differences come from coefficient rounding in Q16.16 and from floor-rounding in the right shifts, and they are small compared with the 0.01 rad/s absolute tolerance.
- The latency table shows the loop degrading monotonically as latency grows. With zero or a few milliseconds of delay the response is essentially the same as the ideal MIL response (the loop is overdamped with a large phase margin). At 20 ms the response shows clear overshoot and slower settling.
- This trend follows from the margin estimate. The loop's crossover is near $\omega_c \approx 50$ rad/s, so a 20 ms delay costs about $\omega_c T_d \approx 1$ rad (roughly 57 degrees) of phase margin out of about 90 degrees [Inference, from a linear approximation that ignores sample-and-hold, quantization, and saturation]. Delays approaching 30 ms would leave almost no margin.

**Lessons from the example.**

- The same stimulus, plant, and metrics were reused at every level, which is what makes the comparison meaningful.
- A Python integer emulation of fixed-point arithmetic does not overflow, whereas a 32-bit target can. In a real SIL or PIL stage, the compiled production code reveals overflow (here, the product `kp_q * e_q` needs a 64-bit intermediate on a 32-bit CPU).
- HIL-style impairments (latency, quantization) can change closed-loop behavior even when the controller logic is unchanged, so margins must be assessed against them.

### One Test Suite Across All Levels

Maintaining separate test sets per level causes drift and duplicated effort. A common bench interface lets the same scenarios run on MIL, SIL, PIL, and HIL:

```python
from abc import ABC, abstractmethod


class Bench(ABC):
    """Common interface so one test suite runs on MIL, SIL, PIL, or HIL."""

    @abstractmethod
    def reset(self) -> None: ...

    @abstractmethod
    def set_input(self, name: str, value: float) -> None: ...

    @abstractmethod
    def advance(self, seconds: float) -> None: ...      # simulated or wall-clock time

    @abstractmethod
    def read(self, name: str) -> float: ...

    @abstractmethod
    def inject_fault(self, name: str, kind: str, **params) -> None: ...

    @abstractmethod
    def shutdown(self) -> None: ...
```

```python
import pytest

# Per-level tolerances: later levels get looser limits where the physics or I/O require it
SETTLE_TOL = {"mil": 0.02, "sil": 0.02, "hil": 0.04}


@pytest.fixture(params=["mil", "sil", "hil"])
def bench(request):
    b = make_bench(request.param)      # factory returning the adapter for this level
    b.level = request.param
    b.reset()
    yield b
    b.shutdown()


def test_step_response_settles(bench):
    bench.set_input("speed_ref", 4.0)
    bench.advance(1.0)
    tol = SETTLE_TOL[bench.level] * 4.0
    assert abs(bench.read("speed") - 4.0) <= tol


def test_sensor_stuck_fault_limits_command(bench):
    # Example requirement: on a stuck-at-zero speed sensor the command must stay bounded
    bench.set_input("speed_ref", 4.0)
    bench.advance(0.5)
    bench.inject_fault("speed_sensor", "stuck_at", value=0.0)
    bench.advance(0.2)
    assert abs(bench.read("cmd_voltage")) <= 24.0
```

Here `make_bench` is project-specific. The MIL adapter wraps the model simulation, the SIL adapter wraps the compiled library, and the HIL adapter drives the simulator and the fault insertion unit through its API. Where a fault cannot be injected at a given level (a wiring short in MIL), the test is marked as not applicable there instead of silently skipped.

### Designing Effective Tests

1. **Derive tests from requirements.** Every requirement should map to at least one scenario with a measurable pass criterion, and every scenario should trace back to a requirement.
2. **Cover the operating envelope.** Include nominal operation, boundaries (saturation, minimum and maximum setpoints), start-up and shutdown, mode transitions, and plant parameter variation (inertia, friction, supply voltage, temperature effects).
3. **Include disturbances and noise.** Load steps, sensor noise, quantization, and measurement latency should be modeled, not left ideal.
4. **Inject faults deliberately.** Typical fault categories are sensor open, short, stuck, drift, and noise burst; actuator failure or saturation; bus message loss, delay, corruption, and bus-off; supply dips and resets; and out-of-range or NaN inputs.
5. **Test the safe state.** Verify that diagnostic detection times, reaction, and recovery meet their requirements.
6. **Use randomized and search-based scenarios in cheap levels.** MIL and SIL can run thousands of variations. Promote the interesting or failing ones to PIL and HIL.
7. **Automate and keep results reproducible.** Store the model version, code revision, compiler and flags, simulator configuration, scenario file, random seed, and raw traces with every result.
8. **Use structural coverage as a gap indicator.** Measure model coverage in MIL and code coverage in SIL or PIL. Uncovered logic means missing tests or dead code.
9. **Define tolerances with a rationale.** Document why each tolerance is acceptable (numerical analysis or requirement margin).

### Validity of the Plant Model

The credibility of every XiL result rests on the plant (and sensor and actuator) models:

- **Validate against measurements** from the real system, comparing step responses, frequency responses, and operating-point data. Quantify the error and keep it with the model.
- **Calibrate parameters** with system-identification methods, and record their uncertainty ranges so tests can sweep over them.
- **Match fidelity to the question.** A rigid-body joint model suffices for loop-tuning tests but not for resonance or backlash tests.
- **Beware of the optimistic plant.** A model without friction nonlinearity, backlash, saturation, delay, or noise can make a marginal controller look robust.
- **Track model changes** with version control, and re-run regression whenever the plant model changes.

### Robotics and Automation Contexts

| Context | MIL / SIL | PIL / HIL |
| --- | --- | --- |
| Joint servo drive | Cascaded-loop model with motor model. Controller source compiled on the host | Drive firmware on the real microcontroller. A simulator emulates motor currents, encoder signals, and the DC-bus voltage, with real-time FPGA models for the current loop |
| Mobile robot or manipulator software stack | ROS 2 nodes run against a physics simulator, using simulated time (`use_sim_time` with a `/clock` publisher) so runs are repeatable and can run faster than real time | Real motion controller or embedded computer connected to emulated sensors (encoders, IMU, lidar-like inputs) and actuator drivers |
| Flight controller | Autopilot firmware compiled for the host and connected to a flight simulator (software-in-the-loop modes exist in open-source autopilot projects such as PX4 and ArduPilot) | Autopilot hardware running its firmware, connected to a simulator that supplies sensor data (hardware-in-the-loop modes exist in the same projects) [Version-dependent] |
| Industrial automation (PLC) | Virtual PLC runtime and a plant model (virtual commissioning) | Real PLC connected to a simulated plant through a fieldbus or OPC UA, or through I/O simulation hardware |
| Battery or power electronics controller | Averaged converter model plus controller code | Real controller against a real-time converter model with fast FPGA I/O, or PHIL with a power amplifier |

### Standards and Process Context

Functional-safety and software standards such as ISO 26262 (road vehicles), IEC 61508 (general), and DO-178C (airborne software) reference model-based verification, equivalence testing between model and code, testing on the target environment, and structural coverage, with the exact requirements depending on the standard, edition, and safety integrity level. XiL results are typically used as part of the evidence package. Check the applicable standard and any tool-qualification requirements for the simulators, code generators, and test tools involved.

### Common Pitfalls

- **Treating MIL success as proof of implementation correctness.** Code, arithmetic, and timing effects only appear in later stages.
- **Comparing implementations with unrealistically tight or loose tolerances.** Too tight produces false failures from harmless rounding, and too loose hides real defects.
- **Pointwise comparison of signals with mode switches.** A one-sample event shift produces large errors. Compare event times or features instead.
- **Ignoring computation and I/O delay in MIL.** The controller then looks better than it will in hardware.
- **Host and target mismatch in SIL.** Different word sizes, endianness, compiler flags, and floating-point behavior make a SIL pass non-transferable. Cross-check with PIL.
- **Using PIL timing as real-time evidence.** Lock-step PIL measures cycles, but interrupts, bus load, and cache effects under real operation need HIL or target testing.
- **Treating the largest observed execution time as the WCET.** Add margin or use static analysis.
- **Simulator overruns hidden in the data.** An overrun alters the plant dynamics seen by the controller. Detect, log, and invalidate such runs.
- **Simulator step too large.** Fast dynamics (current loops, PWM edges) are not resolved, and the controller sees a distorted plant.
- **Added HIL latency not accounted for.** I/O latency shrinks phase margin and can destabilize loops that are stable on the real system, or mask problems if modeled too generously.
- **Unvalidated plant model.** A controller tuned to a wrong model passes every test and fails in the field.
- **Test drift between levels.** Separate test suites diverge. Use one scenario definition with per-level adapters.
- **Fault insertion that damages hardware.** Shorts and overvoltages must be applied through an FIU designed for the controller's electrical limits, with protections and interlocks.
- **No reproducibility data.** Without recorded versions, seeds, and configurations, a failure cannot be reproduced.
- **Overlooking what HIL cannot show.** EMC, thermal behavior, vibration, mechanical wear, and wiring-harness issues require other test methods.

### Selection Checklist

1. List the defect classes you want to find, and map each to the cheapest level that can expose it.
2. Define the plant model fidelity, validation evidence, and uncertainty ranges.
3. Define the controller interface so that one source runs in MIL, SIL, PIL, and HIL.
4. Write requirement-linked scenarios once, with pass criteria independent of the level.
5. Set back-to-back tolerances with a documented rationale, and decide how event-like signals are compared.
6. For PIL, define the measurement of cycles, stack, and memory, and the margin policy for WCET.
7. For HIL, define the simulator step size, I/O resolution, latency budget, overrun policy, and the fault insertion list.
8. Verify that HIL added latency is small relative to the loop's delay margin.
9. Automate execution, result storage, and reporting, and run the regression on every change.
10. Track coverage (requirements, model, code, scenario), and review uncovered items.
11. Record all versions, configurations, seeds, and raw traces for each result.
12. Review safety, electrical limits, and emergency stop provisions for any hardware or power-level testing.

**Key Points**

- MIL checks the design, SIL checks that the code matches the design, PIL checks the code on the real processor and toolchain, and HIL checks the real hardware, I/O, and timing in closed loop with a real-time plant simulation.
- Each level reveals defect classes the previous ones cannot, so the levels complement each other. The cheap levels should absorb most of the test volume, and HIL should focus on integration, timing, and fault behavior.
- Back-to-back testing against a reference trace, with justified tolerances, is the main tool for demonstrating equivalence across levels.
- In HIL, the simulator's fixed step, I/O resolution, and added latency are part of the loop. Check the latency against the delay margin using $\Delta\varphi \approx \omega_c T_d$, and invalidate runs with overruns.
- PIL execution time is measured. A measured maximum is evidence, not a WCET bound.
- Plant model validity limits the value of every level. Validate models, track their uncertainty, and keep them under version control.
- Reusing a single scenario suite through a common bench interface prevents drift and cuts effort.

**Related Topics**

- Control Loop Architecture and Cascaded Loops
- Discrete Time Controller Implementation
- Co-Simulation with FMI and FMU
- Scenario Description Languages (OpenSCENARIO, Scenic)
- Real-Time Linux (PREEMPT_RT) and RTOS Scheduling for Control
- Worst-Case Execution Time Analysis
- Fixed-Point Arithmetic and Q-Format Scaling
- Code Generation from Models and Equivalence Verification
- Fault Injection and Safety Verification
- Power Hardware-in-the-Loop Interface Stability
- Virtual Commissioning and PLC Simulation
- Structural Coverage and MC/DC
- System Identification and Plant Model Validation
- Rapid Control Prototyping