## Real Time Coprocessors and Motion Controllers


### Definition and Motivation

A **real-time coprocessor** is a processing element dedicated to time-critical work that a general-purpose application processor cannot perform with bounded latency. Examples are a microcontroller (MCU) beside a Linux-class CPU, a Cortex-R core inside an SoC, a Programmable Real-Time Unit (PRU), or an FPGA logic block. A **motion controller** is the hardware and software that turns motion commands (trajectories, setpoints) into coordinated actuator signals (currents, voltages, step/direction pulses, fieldbus commands) by closing feedback loops around position, velocity, and torque.

A **hard real-time** system must never miss a deadline, because a late result is a wrong result and may be unsafe. A **soft real-time** system tolerates occasional misses with degraded quality. Application-class operating systems such as Linux are optimized for throughput, so cache misses, page faults, interrupt storms, scheduler preemption delays, and DRAM contention can add tens to hundreds of microseconds of jitter. A servo loop running at 10-20 kHz has a period of 50-100 µs, so this jitter is unacceptable. Offloading the loop to a coprocessor with deterministic execution solves the problem.

**Key Points**

- Determinism (bounded worst-case latency and low jitter) matters more than average speed for control loops.
- The coprocessor owns the fast, safety-relevant loops. The application processor owns planning, perception, networking, and user interfaces.
- The interface between the two (shared memory, mailboxes, fieldbus, or SPI/UART) is a design-critical boundary that must preserve timing and fail safely.

### Real-Time Fundamentals

#### Timing Terminology

| Term | Meaning |
| --- | --- |
| **Period ($T$)** | Interval between successive releases of a periodic task |
| **Deadline ($D$)** | Time by which a job must complete, relative to its release |
| **WCET ($C$)** | Worst-case execution time of a task |
| **Latency** | Delay from an event (e.g., interrupt) to the start of its response |
| **Jitter** | Variation in latency or period between iterations |
| **Response time ($R$)** | Time from release to completion, including preemption by higher-priority tasks |

#### Schedulability Analysis

For $n$ periodic tasks under **Rate-Monotonic Scheduling (RMS)** on one core, the Liu-Layland sufficient bound is:

$$U = \sum_{i=1}^{n}\frac{C_i}{T_i} \le n\left(2^{1/n}-1\right)$$

As $n \to \infty$, the bound approaches $\ln 2 \approx 0.693$. Exact **response-time analysis** iterates:

$$R_i^{(k+1)} = C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

until $R_i^{(k+1)} = R_i^{(k)}$. The task is schedulable if $R_i \le D_i$. Under **Earliest Deadline First (EDF)**, a set of independent tasks with $D_i = T_i$ on one core is schedulable if and only if $U \le 1$.

**Example**

Three tasks run on one Cortex-M core: a current loop ($C = 8$ µs, $T = 50$ µs), a velocity loop ($C = 20$ µs, $T = 500$ µs), and a communication task ($C = 200$ µs, $T = 2000$ µs).

$$U = \frac{8}{50} + \frac{20}{500} + \frac{200}{2000} = 0.16 + 0.04 + 0.10 = 0.30$$

Since $0.30 < 0.780$ (the bound for $n=3$), the set is schedulable under RMS. In practice, add interrupt entry/exit overhead, bus contention, and margin. WCET values on cores with caches and DMA are difficult to bound, so measurement-based figures need safety margins and may vary by silicon revision and memory configuration.

#### Sources of Jitter

- Interrupt latency and nested or masked interrupts
- Cache and branch-predictor state, and flash wait-states with instruction caches
- Shared bus or DRAM arbitration and DMA contention
- Clock domain crossings and PLL behavior
- RTOS tick granularity and critical sections
- Peripheral synchronization (e.g., ADC trigger alignment relative to PWM)

### Classes of Real-Time Coprocessors

| Class | Examples | Characteristics | Typical Use |
| --- | --- | --- | --- |
| **General-purpose MCU** | Arm Cortex-M4/M7/M33 (STM32, NXP i.MX RT, TI C2000-class control MCUs use their own C28x core) | Low interrupt latency, tightly coupled memory (TCM), rich motor-control peripherals | Servo drives, joint controllers, sensor hubs |
| **Real-time SoC core** | Cortex-R5F/R52 in Zynq UltraScale+, TI Sitara/TDA4, Renesas R-Car | Runs alongside application cores; lockstep option; shared SoC memory | Motion control inside a heterogeneous SoC |
| **Heterogeneous MCU inside an application SoC** | Cortex-M4/M7 in NXP i.MX 8/9, STM32MP1/MP2 | Boots separately; communicates via mailbox/RPMsg | Linux + RTOS split on one chip |
| **PRU / programmable I/O engines** | TI PRU-ICSS, RP2040/RP2350 PIO | Cycle-deterministic, single-cycle GPIO access, no cache | Custom protocols, encoder decoding, stepper pulse generation |
| **DSP** | TI C2000 (C28x), TI C6000-class | Fast MAC, trigonometric accelerators (e.g., TMU), tuned for control | High-performance servo and power electronics |
| **FPGA / SoC-FPGA fabric** | AMD Zynq, Intel Agilex SoC, Lattice | Cycle-exact parallel logic; custom PWM, encoder, and network cores | Multi-axis synchronous control, ultra-low-latency loops, EtherCAT slaves |
| **Safety MCU / safety island** | Lockstep Cortex-R, Infineon AURIX, TI Hercules | ECC, dual-core lockstep, built-in self-test | Safe torque off, monitoring, SIL/PL-rated functions |
| **Dedicated motion-control ASIC/IC** | Trinamic TMC series, dedicated stepper/servo controllers | Integrated ramp generators, current control, stall detection | Compact stepper/BLDC axes |

Specifications vary by device family and revision. Verify all figures against the vendor technical reference manual.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" role="img" aria-labelledby="t1">
<title id="t1">Application processor and real-time coprocessor motion control architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="380" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Motion Control Architecture (svg_diagram)</text>
<rect x="30" y="50" width="230" height="200" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="145" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Application Processor (Linux)</text>
<text x="145" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Perception, planning</text>
<text x="145" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Trajectory generation</text>
<text x="145" y="151" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">ROS 2 / networking</text>
<text x="145" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Soft real-time (1-100 Hz)</text>
<text x="145" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Non-deterministic</text>
<rect x="300" y="50" width="200" height="200" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="400" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Real-Time Coprocessor</text>
<text x="400" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Interpolator / servo loops</text>
<text x="400" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Velocity + position loops</text>
<text x="400" y="151" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Current loop (FOC)</text>
<text x="400" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Hard real-time (1-20 kHz)</text>
<text x="400" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Deterministic</text>
<rect x="540" y="50" width="230" height="200" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="655" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Power Stage and Plant</text>
<text x="655" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Gate drivers + inverter</text>
<text x="655" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Motor + load</text>
<text x="655" y="151" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Current sensors, encoder</text>
<text x="655" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Safe Torque Off (STO)</text>
<line x1="260" y1="130" x2="300" y2="130" stroke="#374151" stroke-width="2" />
<line x1="500" y1="130" x2="540" y2="130" stroke="#374151" stroke-width="2" />
<text x="280" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">mailbox</text>
<text x="520" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">PWM/ADC</text>
<rect x="300" y="285" width="200" height="60" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="400" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Safety Monitor</text>
<text x="400" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Watchdog, limits, E-stop</text>
<line x1="400" y1="250" x2="400" y2="285" stroke="#b91c1c" stroke-width="2" stroke-dasharray="5,4" />
<line x1="500" y1="315" x2="655" y2="315" stroke="#b91c1c" stroke-width="2" stroke-dasharray="5,4" />
<line x1="655" y1="315" x2="655" y2="250" stroke="#b91c1c" stroke-width="2" stroke-dasharray="5,4" />
</svg>

### The Cascaded Control Architecture

Servo drives conventionally nest loops of decreasing bandwidth. Each outer loop's output is the inner loop's reference, and each inner loop must be substantially faster than the one it feeds (a common rule of thumb is a factor of 5-10 in bandwidth).

```mermaid
flowchart LR
    TRAJ["Trajectory generator (1-10 kHz)"] --> POS["Position loop (1-4 kHz)"]
    POS --> VEL["Velocity loop (2-10 kHz)"]
    VEL --> CUR["Current / torque loop (10-40 kHz)"]
    CUR --> PWM["PWM + inverter"]
    PWM --> MOT["Motor"]
    MOT --> ENC["Encoder / resolver"]
    MOT --> ISENSE["Phase current sensing"]
    ENC --> POS
    ENC --> VEL
    ISENSE --> CUR
```

| Loop | Typical Rate | Sensor | Output | Notes |
| --- | --- | --- | --- | --- |
| Current/torque | 8-40 kHz (often equal to PWM frequency) | Phase shunts or Hall sensors via ADC | Voltage command (duty cycles) | Tightest timing; ADC sampling synchronized to PWM |
| Velocity | 1-10 kHz | Encoder (differentiated or observer-based) | Current (torque) reference | Filtering trades noise against phase lag |
| Position | 0.5-4 kHz | Encoder, resolver, or absolute sensor | Velocity reference (or feedforward-augmented) | Feedforward reduces tracking error |
| Trajectory | 0.5-10 kHz | None (setpoint generator) | Position/velocity/acceleration reference | Runs on the motion controller or a host |

Typical rates vary widely with drive class and application.

### Field-Oriented Control (FOC) for PMSM/BLDC Motors

FOC controls the torque-producing and flux-producing components of stator current independently by transforming three-phase quantities into a rotating reference frame.

**Clarke transform** (three-phase $a,b,c$ to stationary $\alpha,\beta$; amplitude-invariant form):

$$\begin{bmatrix} i_\alpha \\ i_\beta \end{bmatrix} = \begin{bmatrix} 1 & -\tfrac{1}{2} & -\tfrac{1}{2} \\ 0 & \tfrac{\sqrt{3}}{2} & -\tfrac{\sqrt{3}}{2} \end{bmatrix}\cdot\frac{2}{3}\begin{bmatrix} i_a \\ i_b \\ i_c \end{bmatrix}$$

**Park transform** (stationary to rotating $d,q$ frame at electrical angle $\theta_e$):

$$\begin{bmatrix} i_d \\ i_q \end{bmatrix} = \begin{bmatrix} \cos\theta_e & \sin\theta_e \\ -\sin\theta_e & \cos\theta_e \end{bmatrix}\begin{bmatrix} i_\alpha \\ i_\beta \end{bmatrix}$$

The electrical angle relates to the mechanical angle by $\theta_e = p\,\theta_m$, where $p$ is the number of pole pairs.

For a surface-mounted PMSM, electromagnetic torque is:

$$T_e = \tfrac{3}{2}\,p\,\lambda_{pm}\, i_q$$

where $\lambda_{pm}$ is the permanent-magnet flux linkage. For surface-mounted machines, $i_d$ is typically commanded to zero (below base speed), so torque is proportional to $i_q$. Interior-magnet machines add a reluctance torque term, and field weakening uses negative $i_d$ above base speed.

#### FOC Execution Sequence per PWM Period

1. PWM counter reaches a trigger point (typically the center of the low-side conduction window) and triggers **simultaneous ADC** sampling of phase currents.
2. ADC end-of-conversion raises the current-loop interrupt.
3. Read the encoder/observer angle and compensate for the delay until the next PWM update.
4. Apply Clarke and Park transforms.
5. Run PI regulators on $i_d$ and $i_q$, with decoupling and back-EMF feedforward as needed.
6. Apply the inverse Park transform, limit the voltage vector, and generate duty cycles (SVPWM or sinusoidal PWM with third-harmonic injection).
7. Write duty cycles to shadow registers so they update atomically at the next PWM reload.

The entire path must complete within a fraction of the PWM period. If the loop runs at 20 kHz (50 µs period) and the computation takes 10 µs, CPU utilization from this ISR alone is 20%.

#### Digital Control Delay and Bandwidth Limits

A digital current loop has computational delay (one sample of ADC-to-update latency) plus PWM zero-order-hold delay (half a sample), giving approximately $1.5\,T_s$ of total delay. This delay adds phase lag $\phi = \omega \cdot 1.5\,T_s$ at frequency $\omega$ and limits achievable bandwidth. A common design guideline sets the current-loop bandwidth to roughly 1/10 to 1/20 of the sampling frequency, though achievable values depend on the design.

**Example: PI current-loop tuning by pole-zero cancellation**

For a motor with phase resistance $R = 0.5\ \Omega$, inductance $L = 1\ \text{mH}$, and desired closed-loop bandwidth $\omega_c = 2\pi \times 2000\ \text{rad/s} \approx 12{,}566\ \text{rad/s}$:

$$K_p = \omega_c L = 12{,}566 \times 0.001 \approx 12.57\ \text{V/A}$$



$$K_i = \omega_c R = 12{,}566 \times 0.5 \approx 6{,}283\ \text{V/(A·s)}$$

This cancels the plant pole $R/L$ and yields a first-order closed-loop response with time constant $1/\omega_c$. Real designs must also account for the digital delay above, voltage saturation, and parameter variation with temperature and saturation.

### Discrete-Time PID Implementation

A robust discrete PID includes derivative filtering, output saturation, and anti-windup.

```c
#include <stdint.h>
#include <stdbool.h>

typedef struct {
    float kp, ki, kd;
    float ts;              // sample period [s]
    float alpha;           // derivative low-pass coefficient, 0..1 (1 = no filtering)
    float out_min, out_max;
    float integ;           // integrator state
    float d_state;         // filtered derivative state
    float prev_meas;       // previous measurement (derivative on measurement)
} pid_t;

// Derivative on measurement avoids "derivative kick" on setpoint steps.
// Conditional integration provides anti-windup.
float pid_step(pid_t *c, float setpoint, float meas)
{
    float err = setpoint - meas;

    float d_raw = -(meas - c->prev_meas) / c->ts;
    c->d_state += c->alpha * (d_raw - c->d_state);
    c->prev_meas = meas;

    float p = c->kp * err;
    float d = c->kd * c->d_state;

    float u_unsat = p + c->integ + d;
    float u = u_unsat;
    if (u > c->out_max) u = c->out_max;
    if (u < c->out_min) u = c->out_min;

    // Integrate only if not saturated, or if the error would pull it out of saturation
    bool saturated_hi = (u_unsat > c->out_max) && (err > 0.0f);
    bool saturated_lo = (u_unsat < c->out_min) && (err < 0.0f);
    if (!saturated_hi && !saturated_lo) {
        c->integ += c->ki * err * c->ts;
    }
    return u;
}
```

Fixed-point implementations (Q15/Q31) are common on MCUs without an FPU. Cortex-M4F/M7 and C2000 devices with hardware floating point commonly run single-precision loops directly.

### Trajectory Generation

The motion controller converts a target (e.g., "move 100 mm") into a time-parameterized reference $q(t)$, $\dot q(t)$, $\ddot q(t)$ that respects velocity, acceleration, and jerk limits.

| Profile | Continuity | Characteristics |
| --- | --- | --- |
| **Trapezoidal velocity** | Velocity continuous; acceleration discontinuous | Simple, fast; excites vibration due to acceleration steps |
| **S-curve (jerk-limited)** | Acceleration continuous | Smoother; reduces mechanical excitation; longer move time |
| **Polynomial (cubic/quintic)** | Up to acceleration continuous | Suited to waypoint interpolation |
| **Input shaping** | Modifies command spectrum | Suppresses residual vibration on flexible structures |

**Example: trapezoidal profile timing**

For a move of distance $D$ with maximum velocity $v_{max}$ and acceleration $a$, the acceleration time is $t_a = v_{max}/a$ and the distance covered during ramp-up and ramp-down is $v_{max}^2/a$. If $D \ge v_{max}^2/a$, the profile reaches cruise velocity and the total time is:

$$t_{total} = \frac{D}{v_{max}} + \frac{v_{max}}{a}$$

For $D = 0.5$ m, $v_{max} = 1$ m/s, $a = 4$ m/s²: ramp distance $= 1/4 = 0.25$ m $\le 0.5$ m, so the profile is a full trapezoid with $t_{total} = 0.5 + 0.25 = 0.75$ s. If $D < v_{max}^2/a$, the profile is triangular with peak velocity $\sqrt{D\,a}$ and total time $2\sqrt{D/a}$.

```c
// Trapezoidal position profile evaluated at time t (all units consistent)
typedef struct { float D, vmax, a, ta, tc, T; bool tri; float vpk; } trap_t;

void trap_init(trap_t *p, float D, float vmax, float a) {
    p->D = D; p->a = a;
    if (D >= vmax * vmax / a) {          // full trapezoid
        p->tri = false; p->vpk = vmax;
        p->ta = vmax / a;
        p->tc = (D - vmax * vmax / a) / vmax;
    } else {                             // triangular
        p->tri = true;  p->vpk = sqrtf(D * a);
        p->ta = p->vpk / a;
        p->tc = 0.0f;
    }
    p->T = 2.0f * p->ta + p->tc;
}

float trap_pos(const trap_t *p, float t) {
    if (t <= 0.0f) return 0.0f;
    if (t >= p->T) return p->D;
    if (t < p->ta)                       // accelerate
        return 0.5f * p->a * t * t;
    if (t < p->ta + p->tc)               // cruise
        return 0.5f * p->a * p->ta * p->ta + p->vpk * (t - p->ta);
    float td = p->T - t;                 // decelerate (time-reversed)
    return p->D - 0.5f * p->a * td * td;
}
```

### Multi-Axis Coordination

- **Point-to-point (PTP):** axes move independently. Synchronized PTP scales axis speeds so all arrive simultaneously.
- **Linear and circular interpolation:** the controller advances a path parameter $s(t)$ and computes each axis position from the geometry (Cartesian to joint-space via inverse kinematics for robots).
- **Electronic gearing and camming:** a follower axis position is a function of a leader axis position, $q_f = g\,q_l$ (gear) or $q_f = f(q_l)$ (cam).
- **Look-ahead:** the planner inspects upcoming segments to blend corners and limit velocity through curvature, as used in CNC controllers.
- **Distributed clocks:** in networked systems all drives latch or apply setpoints at the same synchronized instant, reducing inter-axis skew.

### Interfaces Between Application Processor and Coprocessor

| Mechanism | Latency/Determinism | Bandwidth | Notes |
| --- | --- | --- | --- |
| **Shared memory + mailbox/doorbell interrupt** | Low, bounded | High | Used inside SoCs (e.g., Zynq, i.MX, STM32MP); needs cache and memory-attribute care |
| **RPMsg / OpenAMP (virtio-based)** | Low-moderate | Moderate | Standard framework for Linux-to-RTOS messaging via remoteproc |
| **SPI** | Deterministic clocking, host-driven | Moderate | Common for external MCUs and drives |
| **UART / RS-485** | Simple, low rate | Low | Legacy and simple protocols |
| **CAN / CAN-FD** | Bounded, arbitration-based | Low-moderate | Joint drives, mobile-robot actuators |
| **USB** | Frame-scheduled but host-dependent jitter | High | Not suited to hard-real-time loops |
| **PCIe** | Low latency | High | Motion-control cards, FPGA accelerators |
| **Ethernet (EtherCAT, PROFINET IRT, TSN, Ethernet POWERLINK)** | Bounded cyclic | High | Industrial-grade synchronous motion networks |

#### Lock-Free Shared-Memory Exchange

A single-producer/single-consumer (SPSC) ring buffer avoids locks and priority inversion between a non-real-time producer (Linux trajectory streamer) and a real-time consumer (servo ISR).

```c
#include <stdatomic.h>
#include <stdint.h>

#define N 64  // power of two

typedef struct { float q, dq, ddq; uint32_t seq; } setpoint_t;

typedef struct {
    setpoint_t buf[N];
    _Atomic uint32_t head;   // written by producer
    _Atomic uint32_t tail;   // written by consumer
} spsc_t;

static inline bool spsc_push(spsc_t *r, const setpoint_t *s) {
    uint32_t h = atomic_load_explicit(&r->head, memory_order_relaxed);
    uint32_t t = atomic_load_explicit(&r->tail, memory_order_acquire);
    if (h - t == N) return false;                 // full
    r->buf[h & (N-1)] = *s;
    atomic_store_explicit(&r->head, h + 1, memory_order_release);
    return true;
}

static inline bool spsc_pop(spsc_t *r, setpoint_t *s) {
    uint32_t t = atomic_load_explicit(&r->tail, memory_order_relaxed);
    uint32_t h = atomic_load_explicit(&r->head, memory_order_acquire);
    if (t == h) return false;                     // empty
    *s = r->buf[t & (N-1)];
    atomic_store_explicit(&r->tail, t + 1, memory_order_release);
    return true;
}
```

When the two sides run on different cores with different cache or memory attributes (common in asymmetric multiprocessing), the shared region must be mapped non-cacheable or explicitly cache-maintained, and atomic semantics between heterogeneous cores are platform-dependent. Verify against the SoC reference manual.

**Key design rules for the boundary:**

- The real-time side must **never block** waiting on the non-real-time side. On underrun, it holds, extrapolates within limits, or ramps to a safe stop.
- Setpoints carry **sequence numbers and timestamps** so the coprocessor can detect stale, duplicated, or missing data.
- The coprocessor runs a **command-timeout watchdog**. If the host stops updating, the axis decelerates to a defined safe state.
- Commands are **validated and clamped** (position, velocity, acceleration, torque) on the coprocessor, independent of host correctness.

### Asymmetric Multiprocessing on a Linux SoC

Modern SoCs run Linux on Cortex-A cores and an RTOS or bare-metal firmware on Cortex-M/R cores. The Linux **remoteproc** framework loads and starts firmware on the coprocessor, and **RPMsg** provides message passing.

```bash
# Load and start firmware on a remote processor (paths and names are platform-specific)
echo motor_ctrl.elf | sudo tee /sys/class/remoteproc/remoteproc0/firmware
echo start | sudo tee /sys/class/remoteproc/remoteproc0/state

# Check state
cat /sys/class/remoteproc/remoteproc0/state

# Stop the coprocessor
echo stop | sudo tee /sys/class/remoteproc/remoteproc0/state
```

Device-tree reserved-memory regions define the shared memory and vring buffers:

```dts
reserved-memory {
    #address-cells = <1>;
    #size-cells = <1>;
    ranges;

    m4_reserved: m4@80000000 {
        compatible = "shared-dma-pool";
        reg = <0x80000000 0x1000000>;
        no-map;
    };
    vdev0vring0: vdev0vring0@80100000 { reg = <0x80100000 0x8000>; no-map; };
    vdev0buffer: vdev0buffer@80108000 { reg = <0x80108000 0x100000>; no-map; };
};
```

Addresses, node names, and compatible strings differ per SoC and BSP. Treat the snippet as a structural illustration.

### PRU and Programmable I/O Motion Generation

PRUs and PIO state machines execute instructions in a fixed number of cycles with no caches or interrupts required for timing. That makes them well suited to protocol timing and step generation.

**Example: stepper step-pulse timing budget**

To drive a stepper with 1/16 microstepping at 60 RPM using a 200 full-steps/rev motor, the step rate is:

$$f_{step} = \frac{60}{60}\ \text{rev/s} \times 200 \times 16 = 3200\ \text{steps/s}$$

The step interval is $1/3200 = 312.5$ µs. Many stepper drivers require pulse widths of roughly 1-2 µs, so timing is achievable even on modest MCUs. Reaching 500 kHz step rates requires hardware timers, DMA-driven pulse trains, or PRU/PIO engines. Software bit-banging from a preemptible OS cannot hold that timing.

Acceleration ramps for steppers commonly use the constant-acceleration interval recurrence (from the classic Austin/AVR446 approach), where each step delay is computed incrementally from the previous one, avoiding per-step square roots.

### FPGA-Based Motion Control

FPGA fabric implements PWM generators, dead-time insertion, encoder interfaces, current-loop datapaths, and industrial-network slave controllers as parallel hardware. Advantages:

- **Cycle-accurate determinism:** no OS, ISR entry, or cache effects.
- **Parallel axes:** adding an axis adds logic rather than CPU time, so loop rates for 8, 16, or more axes need not degrade.
- **Very low latency:** current loops with sub-microsecond compute latency are possible, which enables high switching frequencies (e.g., with SiC/GaN power stages) and high-bandwidth drives.
- **Custom interfaces:** BiSS-C, EnDat, SSI, and other encoder protocols, or custom fieldbus timing.

Trade-offs are longer development cycles, HDL or HLS expertise requirements, and verification effort. A common architecture places fast, fixed-structure loops (current control, PWM, encoder decoding) in fabric, while a soft or hard CPU handles velocity/position loops, configuration, and diagnostics.

### Peripheral Support for Motor Control

| Peripheral | Function | Design Considerations |
| --- | --- | --- |
| **Advanced PWM timer** | Complementary outputs, dead-time, center-aligned counting, shadow registers, break input | Hardware fault input must disable outputs without software involvement |
| **Simultaneous-sampling ADC** | Capture phase currents at the same instant | Trigger from PWM; sample away from switching edges |
| **Quadrature encoder interface (QEI)** | Hardware counting of A/B/index | Use hardware capture for velocity measurement; watch for glitches and noise |
| **Absolute encoder interfaces** | BiSS-C, SSI, EnDat | Fixed-latency protocol timing matters for loop delay |
| **Hall sensor interface** | Coarse commutation | Useful for startup and fallback |
| **Analog comparators / hardware overcurrent trip** | Nanosecond-to-microsecond protection | Independent of firmware |
| **Hardware math accelerators** | CORDIC, FPU, trig/filter units | Reduce Clarke/Park ISR time |
| **DMA** | Move ADC results and PWM updates without CPU cycles | Bounded contention with CPU on the bus |
| **Watchdog timers** | Detect firmware hangs | Windowed watchdogs detect too-early as well as too-late servicing |

### Industrial Motion Networks

| Network | Topology / Mechanism | Typical Cycle Time | Notes |
| --- | --- | --- | --- |
| **EtherCAT** | Master sends a frame that slaves process "on the fly" in hardware; distributed clocks | Commonly 100 µs to 1 ms, lower possible | Sub-microsecond synchronization via distributed clocks; CiA 402 drive profile widely used |
| **PROFINET IRT** | Scheduled isochronous real-time with hardware support | Typically sub-millisecond to a few ms | Common in Siemens ecosystems |
| **Ethernet POWERLINK** | Master-scheduled, time-slotted | Sub-millisecond to ms | Open standard |
| **TSN (IEEE 802.1Qbv, 802.1AS)** | Time-aware shaper, gPTP synchronization | Configurable | Converging standard ecosystem; interoperability profiles (e.g., OPC UA over TSN) are evolving |
| **CANopen / CANopen FD** | CAN arbitration, PDO/SDO | 1-10 ms typical | Common in mobile robots and joint modules |
| **SERCOS III** | Ethernet-based, cyclic | Sub-millisecond to ms | Motion-oriented |
| **Modbus, RS-485 fieldbuses** | Master-slave polling | 10 ms and up | Non-isochronous |

**CiA 402** defines a state machine (e.g., Switch On Disabled → Ready to Switch On → Switched On → Operation Enabled) and operation modes such as Cyclic Synchronous Position (CSP), Cyclic Synchronous Velocity (CSV), and Cyclic Synchronous Torque (CST). Under CSP, the master's motion planner computes a new position setpoint every network cycle, and the drive's internal loops track it. Under profile-position mode, the drive generates its own trajectory. The choice affects where determinism and interpolation responsibility reside.

**Example: EtherCAT bandwidth check**

For a 1 ms cycle with 8 drives, each exchanging 16 bytes out and 16 bytes in, plus protocol overhead, the process data is well under 1 kB per cycle. At 100 Mbit/s a full frame of about 1,500 bytes takes $1500 \times 8 / 10^8 = 120$ µs on the wire, so the cycle has ample margin. Actual frame time also includes per-slave forwarding delay (often on the order of hundreds of nanoseconds to a microsecond per node), so long chains add measurable latency.

### Software Architecture on the Coprocessor

#### Bare-Metal Super-Loop with ISRs

The current loop runs in a timer-triggered ISR, and lower-rate loops run from a scheduler tick or lower-priority ISRs. This approach has minimal overhead and is highly predictable, but is harder to scale.

#### RTOS-Based

Real-time operating systems (FreeRTOS, Zephyr, RTEMS, ThreadX, VxWorks, QNX) provide priority-based preemptive scheduling, queues, semaphores, and timers. Guidelines:

- Keep the hardest loop (current control) in an **ISR or highest-priority context** with no blocking calls.
- Use **priority inheritance mutexes** to bound priority inversion.
- Avoid dynamic memory allocation after initialization.
- Keep ISRs short and defer heavy work to tasks.
- Budget stack usage and measure with high-water marks.

#### Execution Structure Example

```c
// Highest priority: triggered by ADC end-of-conversion synchronized to PWM
void ADC_ISR(void) {
    uint32_t t0 = cycle_counter();
    read_currents();                 // shunt ADC results
    angle = read_angle_compensated();
    foc_current_step(&foc, iq_ref, id_ref, angle);
    write_pwm_shadow_registers();
    isr_cycles_max = max(isr_cycles_max, cycle_counter() - t0);  // WCET tracking
}

// Medium rate: 2 kHz timer ISR
void VEL_ISR(void) {
    iq_ref = pid_step(&vel_pid, vel_ref, vel_meas);
}

// Low rate: RTOS tasks for comms, diagnostics, and parameter handling
```

The ordering matters: the fastest loop must have the highest interrupt priority, and slower loops must not mask it for longer than the design margin.

### Safety Architecture

Motion controllers directly command energy into mechanical systems, so safety design is central. Applicable standards (verify current editions and applicability to your product):

- **IEC 61800-5-2:** functional safety of adjustable-speed electrical power drive systems (defines functions such as STO, SS1, SS2, SLS, SBC).
- **ISO 13849-1 / IEC 62061:** safety-related control system performance level (PL) and safety integrity level (SIL).
- **IEC 61508:** general functional safety.
- **ISO 10218 / ISO/TS 15066:** industrial and collaborative robot safety.

| Safety Function | Description |
| --- | --- |
| **Safe Torque Off (STO)** | Removes energy that can produce torque, typically by disabling the gate-drive supply or pulses through redundant hardware paths |
| **Safe Stop 1 (SS1)** | Controlled deceleration followed by STO |
| **Safe Stop 2 (SS2)** | Controlled deceleration, then safe operational stop with monitoring |
| **Safely Limited Speed (SLS)** | Speed monitoring against a limit |
| **Safe Limited Position (SLP)** | Position monitoring against a limit |
| **Safe Brake Control (SBC)** | Safe activation of a holding brake |

Common mechanisms:

- **Redundant, diverse channels** for STO (two independent paths, cross-monitored).
- **Hardware overcurrent and overvoltage trips** independent of firmware.
- **Dual-channel encoders or diverse position sensing** with plausibility checks.
- **Lockstep cores, ECC memory, and self-test** on the safety controller.
- **Heartbeat and command-timeout supervision** between host and coprocessor.
- **Separation of safety and non-safety software** with clear interfaces, so that the safety layer does not depend on the correctness of planning or perception software.

Certification depends on the complete system, its architecture, failure-rate data, diagnostic coverage, and process evidence. A certified component does not by itself certify the final machine.

### Sizing a Real-Time Coprocessor

**Example: CPU budget for a 6-axis controller on one MCU**

Assume a 20 kHz current loop for 6 motors on a 480 MHz Cortex-M7. Suppose each axis's FOC step takes 3.0 µs (about 1,440 cycles) including ADC read and PWM write, giving 18 µs total per 50 µs period.

$$U_{current} = \frac{6 \times 3.0\ \mu s}{50\ \mu s} = 0.36$$

Add 6 velocity loops at 5 kHz, each 2 µs: $U_{vel} = 6 \times 2 \times 5000 \times 10^{-6} = 0.06$. Add the position loop and trajectory interpolation at 1 kHz for 6 axes, 10 µs each: $U_{pos} = 6 \times 10 \times 1000 \times 10^{-6} = 0.06$. Total $U = 0.36 + 0.06 + 0.06 = 0.48$, leaving about half the core for communications, diagnostics, ISR overhead, and safety margin. If the design targets $U \le 0.6$ for headroom, this fits. The per-axis timing figures are illustrative and depend on code, compiler, memory placement, and cache behavior, so measure on target hardware.

Use TCM or on-chip SRAM for ISR code and data where possible, and mind flash wait states and instruction-cache misses when estimating WCET.

### Testing and Validation

- **Timing measurement:** toggle a GPIO at ISR entry and exit and measure with a logic analyzer or oscilloscope. Use cycle counters (e.g., the Cortex-M DWT cycle counter) to record execution time and maximum values.
- **Trace tools:** ETM/SWO trace, Segger SystemView, Tracealyzer, and `ftrace` (on Linux) to view scheduling behavior.
- **Loop performance:** step response, Bode plots (frequency-response measurement via injected sinusoids), and disturbance rejection tests.
- **Hardware-in-the-loop (HIL):** run the real firmware against a real-time plant model of the motor and inverter to test faults safely.
- **Fault injection:** encoder dropouts, ADC offset drift, communication loss, watchdog expiry, overcurrent events, and brownouts.
- **Long-duration soak tests:** worst-case latency emerges over hours, so record maximum ISR duration and jitter histograms rather than averages.
- **Thermal and EMI conditions:** switching noise, ground bounce, and temperature affect sensor quality and timing margins.

### Common Pitfalls

| Pitfall | Symptom | Mitigation |
| --- | --- | --- |
| ADC sampled at PWM switching edge | Noisy current measurements | Trigger ADC at center of the PWM period, add blanking, tune filtering |
| Missing anti-windup | Overshoot after saturation | Conditional integration or back-calculation |
| Derivative on noisy velocity/position | Audible noise, actuator chatter | Derivative filtering, observers, derivative on measurement |
| Loop-rate ratios too small | Interaction between nested loops, oscillation | Keep outer loop bandwidth well below inner loop bandwidth |
| Priority inversion or long critical sections | Sporadic missed deadlines | Priority inheritance, short critical sections, lock-free queues |
| Dynamic memory allocation in the control path | Unbounded latency, fragmentation | Static allocation at initialization |
| Shared-memory cache incoherency | Stale or torn data across cores | Non-cacheable mappings or explicit cache maintenance, sequence counters |
| Host stalls without watchdog handling | Runaway or uncontrolled motion | Command timeout with a defined safe-stop behavior |
| Encoder counter overflow or angle wrap errors | Position jumps | Use wide counters, unwrap angles explicitly |
| Overreliance on average execution time | Rare deadline violations | Design against measured WCET plus margin |
| Clock or timestamp mismatch across axes | Coordinated-motion error | Distributed clocks, single time base, synchronized latching |
| Unvalidated host commands | Unsafe setpoints reach actuators | Clamp and rate-limit on the coprocessor side |

### Design Methodology

1. **Define the loop budget:** required bandwidths, cycle rates, and worst-case latency from sensor to actuator.
2. **Choose the partition:** decide which loops live on the coprocessor, the drive, or the host, based on determinism and safety needs.
3. **Select the compute element:** MCU, DSP, SoC real-time core, PRU/PIO, or FPGA, based on axis count, loop rate, peripherals, and safety requirements.
4. **Design the interface contract:** message formats, rates, sequence numbers, timeouts, and fail-safe behavior.
5. **Model and simulate:** simulate the plant and controller, including delay, quantization, and saturation, before writing firmware.
6. **Implement and instrument early:** add timing counters and trace hooks from the beginning.
7. **Measure worst-case behavior** under full load, and add margin.
8. **Validate safety functions** through a documented process, including fault injection and independent review.

**Conclusion**

Real-time coprocessors and motion controllers isolate the timing-critical, safety-relevant portion of a robotic or automated system from the non-deterministic application processor. The core engineering activities are partitioning loops by their timing requirements, choosing an execution platform (MCU, real-time core, PRU, DSP, or FPGA) that provides bounded latency, designing a fail-safe and timestamped interface to the host, implementing cascaded control with careful attention to sampling, delay, and saturation, and validating worst-case timing and safety behavior on target hardware. Correctness in this domain is defined by deadlines met every time, so design, measurement, and verification all focus on the worst case rather than the average.

**Related Topics**

- Field-oriented control, sensorless observers, and field weakening
- Trajectory planning: jerk-limited profiles, input shaping, and time-optimal path parameterization
- EtherCAT master/slave design, distributed clocks, and CiA 402 drive profiles
- Time-Sensitive Networking (TSN) and gPTP time synchronization
- OpenAMP, RPMsg, and remoteproc for asymmetric multiprocessing
- Real-time Linux (PREEMPT_RT), SCHED_DEADLINE, and WCET analysis
- RTOS design for control: FreeRTOS, Zephyr, and priority inheritance
- FPGA/HLS motion-control IP: PWM, encoder interfaces, and current-loop datapaths
- Functional safety for drives: STO, SS1, SLS, and IEC 61800-5-2
- Encoder technologies and sensor fusion for servo feedback
- Hardware-in-the-loop testing for motor drives
- Micro-ROS and ros2_control hardware interfaces for real-time actuators