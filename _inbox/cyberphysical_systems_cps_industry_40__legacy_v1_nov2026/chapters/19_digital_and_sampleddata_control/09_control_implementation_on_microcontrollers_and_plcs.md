## Control Implementation on Microcontrollers and PLCs


### Overview

A **sampled-data (digital) controller** observes a continuous plant only at discrete instants $t_k = kT$, computes a control action using difference equations, and holds the result constant between updates with a zero-order hold (ZOH). Implementing such a controller on real hardware means turning a transfer function or state-space model into deterministic, bounded-time code that runs on one of two dominant platforms:

- **Microcontrollers (MCUs)**: bare-metal or RTOS firmware, typically in C/C++, with hardware timers triggering ADC conversions and PWM or DAC updates. Loop rates range from roughly 100 Hz (thermal, slow mechanical) to above 50 kHz (motor current loops, power converters).
- **Programmable Logic Controllers (PLCs)**: IEC 61131-3 runtime systems that execute a cyclic *scan* (read inputs, run logic, write outputs). Loop rates typically range from about 1 ms to 1 s (process control, motion axes, machine control).

In Cyber-Physical Systems (CPS) and Industry 4.0 architectures, MCUs generally sit at the device/drive level (smart sensors, actuators, drives), while PLCs and soft-PLCs sit at the control level and exchange data with supervisory, edge, and cloud layers via OPC UA, MQTT, or fieldbus/TSN networks.

### Core Concepts

#### Discretization Methods

A continuous controller $C(s)$ must be converted to a discrete $C(z)$. Common mappings:

| Method | Substitution | Properties |
| --- | --- | --- |
| Forward Euler | $s \approx \frac{z-1}{T}$ | Simple; can map stable poles to unstable ones if $T$ is large |
| Backward Euler | $s \approx \frac{z-1}{Tz}$ | Always stable for stable $C(s)$; adds numerical damping |
| Tustin (bilinear) | $s \approx \frac{2}{T}\,\frac{z-1}{z+1}$ | Preserves stability; frequency warping (pre-warping at a critical frequency is possible) |
| ZOH equivalent | $C(z)=(1-z^{-1})\,\mathcal{Z}\{C(s)/s\}$ | Exact for piecewise-constant inputs |
| Pole-zero matching | $z = e^{sT}$ | Good for low-order compensators |

**Sampling-rate rule of thumb** (a heuristic, not a guarantee): choose $T$ so that $\omega_c T \approx 0.15$ to $0.5$ where $\omega_c$ is the desired crossover frequency, or sample 10 to 20 times per closed-loop rise time. The ZOH plus computational delay introduces effective phase lag of roughly $\omega\,(T/2 + \tau_{c})$, where $\tau_{c}$ is the computation delay, so slower sampling directly erodes phase margin.

#### The Sampled-Data Timing Chain

Every iteration performs the same sequence: **sample → compute → actuate**. The time between the sampling instant and the actuator update is the *input-output latency*, and *jitter* is the variation of that latency or of the sampling instant itself.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 230" width="720" height="230" font-family="sans-serif" font-size="12">
<text x="360" y="20" text-anchor="middle" font-size="14" font-weight="bold">Sample-Compute-Actuate Timing (svg_diagram)</text>
<line x1="40" y1="170" x2="690" y2="170" stroke="#333" stroke-width="2" />
<polygon points="690,170 680,165 680,175" fill="#333" />
<text x="680" y="190" text-anchor="end">time</text>
<line x1="80" y1="50" x2="80" y2="175" stroke="#999" stroke-dasharray="4,3" />
<line x1="380" y1="50" x2="380" y2="175" stroke="#999" stroke-dasharray="4,3" />
<line x1="680" y1="50" x2="680" y2="175" stroke="#999" stroke-dasharray="4,3" />
<text x="80" y="190" text-anchor="middle">t = kT</text>
<text x="380" y="190" text-anchor="middle">t = (k+1)T</text>
<text x="660" y="205" text-anchor="end">t = (k+2)T</text>
<rect x="80" y="110" width="40" height="40" fill="#cfe8ff" stroke="#1f5fa8" />
<text x="100" y="134" text-anchor="middle">ADC</text>
<rect x="120" y="110" width="110" height="40" fill="#ffe9b3" stroke="#a87a1f" />
<text x="175" y="134" text-anchor="middle">compute u[k]</text>
<line x1="230" y1="100" x2="230" y2="150" stroke="#b00020" stroke-width="2" />
<text x="230" y="95" text-anchor="middle" fill="#b00020">u[k] written</text>
<path d="M 80 70 H 230" stroke="#b00020" fill="none" />
<text x="155" y="64" text-anchor="middle" fill="#b00020">latency</text>
<rect x="230" y="150" width="150" height="12" fill="#d9f2d9" stroke="#2f7d32" />
<text x="305" y="160" text-anchor="middle" font-size="10">u[k] held (ZOH)</text>
<rect x="380" y="110" width="40" height="40" fill="#cfe8ff" stroke="#1f5fa8" />
<text x="400" y="134" text-anchor="middle">ADC</text>
<rect x="420" y="110" width="110" height="40" fill="#ffe9b3" stroke="#a87a1f" />
<text x="475" y="134" text-anchor="middle">compute u[k+1]</text>
</svg>

### Digital PID Implementation

The continuous parallel-form PID is

$$u(t)=K_p\,e(t)+K_i\int_0^t e(\tau)\,d\tau+K_d\,\frac{de(t)}{dt}$$

with $K_i = K_p/T_i$ and $K_d = K_p T_d$ when expressed in the ideal (time-constant) form.

**Positional form** (computes the full output each step):

$$u_k = K_p e_k + K_i T \sum_{j=0}^{k} e_j + K_d\,\frac{e_k - e_{k-1}}{T}$$

**Velocity (incremental) form** (computes only the change; naturally resists windup and gives bumpless manual-to-auto transfer when the actuator integrates):

$$\Delta u_k = K_p\,(e_k - e_{k-1}) + K_i T\,e_k + \frac{K_d}{T}\,(e_k - 2e_{k-1} + e_{k-2}),\qquad u_k = u_{k-1} + \Delta u_k$$

**Filtered derivative on measurement** avoids derivative kick on setpoint steps and limits high-frequency noise gain. Discretizing $D(s) = -\frac{K_d\, s}{T_f s + 1}\,Y(s)$ with backward Euler gives

$$D_k = \frac{T_f}{T_f + T}\,D_{k-1} - \frac{K_d}{T_f + T}\,(y_k - y_{k-1})$$

A common choice is $T_f = T_d/N$ with $N$ between 5 and 20 (typical guidance; tune per application).

**Anti-windup by back-calculation**: when the actuator saturates, bleed the integrator using the difference between saturated and unsaturated output:

$$I_{k+1} = I_k + T\left[K_i\,e_k + \frac{1}{T_t}\,(u_{sat,k} - u_{unsat,k})\right]$$

The tracking time constant $T_t$ is often chosen near $T_i$ or $\sqrt{T_i T_d}$ (heuristic).

### Microcontroller Implementation

#### Architecture of a Timer-Driven Control Loop

The recommended pattern is hardware-triggered sampling: a timer generates the sampling tick, triggers the ADC in hardware (no software latency), and the end-of-conversion interrupt (or DMA complete) runs the control law, which then updates a PWM compare register or DAC.

```mermaid
flowchart TD
    A[Hardware timer overflow every Ts] --> B[Trigger ADC conversion in hardware]
    B --> C[ADC end-of-conversion interrupt]
    C --> D[Read sample and convert to engineering units]
    D --> E[Run control law: PID or state feedback]
    E --> F[Saturate and rate-limit output]
    F --> G[Write PWM compare register or DAC]
    G --> H[Update diagnostics: cycle time, overrun flag]
    H --> I[Return from ISR]
    I --> A
    J[Main loop or RTOS tasks] --> K[Communication, logging, parameter updates]
    K -. atomic parameter hand-off .-> E
```

#### Example: Floating-Point PID in a Timer ISR (C)

The following is illustrative; register and peripheral names are placeholders and differ across vendors and families.

```c
#include <stdint.h>

typedef struct {
    float kp, ki, kd;        /* ki = Kp/Ti, kd = Kp*Td                  */
    float Ts;                /* sample period [s], fixed by timer       */
    float tf;                /* derivative filter time constant [s]     */
    float u_min, u_max;      /* actuator limits                         */
    float kaw;               /* back-calculation gain = 1/Tt [1/s]      */
    float i_state, d_state, y_prev;
} pid_ctrl_t;

static inline float clampf(float x, float lo, float hi)
{
    return (x < lo) ? lo : (x > hi) ? hi : x;
}

float pid_update(pid_ctrl_t *c, float r, float y)
{
    float e = r - y;

    /* Proportional */
    float p = c->kp * e;

    /* Filtered derivative on measurement (backward Euler) */
    float d = (c->tf / (c->tf + c->Ts)) * c->d_state
            - (c->kd / (c->tf + c->Ts)) * (y - c->y_prev);

    /* Unsaturated and saturated outputs */
    float u_unsat = p + c->i_state + d;
    float u       = clampf(u_unsat, c->u_min, c->u_max);

    /* Integrator with back-calculation anti-windup */
    c->i_state += c->Ts * (c->ki * e + c->kaw * (u - u_unsat));

    c->d_state = d;
    c->y_prev  = y;
    return u;
}

/* Shared with the main loop; written there, read in the ISR */
static volatile float g_setpoint;
static pid_ctrl_t     g_pid = { .kp = 2.0f, .ki = 5.0f, .kd = 0.0f,
                                .Ts = 0.001f, .tf = 0.005f,
                                .u_min = 0.0f, .u_max = 1.0f, .kaw = 10.0f };

void ADC_EOC_IRQHandler(void)            /* hardware-triggered every 1 ms */
{
    DEBUG_PIN_HIGH();                    /* scope probe: measures ISR duration */
    float y = adc_counts_to_units(ADC_READ());
    float u = pid_update(&g_pid, g_setpoint, y);
    PWM_SET_COMPARE((uint16_t)(u * PWM_PERIOD_TICKS));
    DEBUG_PIN_LOW();
}
```

**Key Points**

- Keep the ISR short and free of blocking calls, dynamic allocation, and unbounded loops; push logging and communication to lower-priority contexts.
- Use a hardware timer for $T$; never derive it from a software delay or from measured loop time.
- On cores whose single-precision floats are read and written atomically (for example, 32-bit aligned loads), a single `volatile float` setpoint is usually safe. For multi-parameter updates (several gains together), use double buffering or briefly mask the interrupt so the ISR never sees a half-updated set.
- Whether floating-point is cheap depends on the device: parts with a hardware FPU execute single-precision operations in a few cycles, whereas parts without one emulate them in software at a much higher cost [Inference: exact cycle counts depend on the core, compiler, and optimization level].

#### Fixed-Point Arithmetic

On low-cost MCUs without an FPU, controllers are often implemented in fixed-point formats such as Q15 (1 sign bit, 15 fractional bits, range $[-1, 1)$) or Q16.16.

```c
#include <stdint.h>

static inline int16_t q15_sat(int32_t x)
{
    if (x >  32767) return  32767;
    if (x < -32768) return -32768;
    return (int16_t)x;
}

/* Rounded Q15 multiply with saturation */
static inline int16_t q15_mul(int16_t a, int16_t b)
{
    int32_t p = (int32_t)a * (int32_t)b;     /* Q30 intermediate        */
    return q15_sat((p + (1 \<\< 14)) \>\> 15);   /* round, shift back, clamp */
}

/* PI controller in Q15; gains must be pre-scaled to fit [-1,1) */
typedef struct { int16_t kp, ki_ts; int32_t acc; int16_t lo, hi; } pi_q15_t;

int16_t pi_q15_update(pi_q15_t *c, int16_t e)
{
    int32_t acc  = c->acc + (int32_t)q15_mul(c->ki_ts, e);
    int16_t u    = q15_sat((int32_t)q15_mul(c->kp, e) + acc);
    int16_t usat = (u > c->hi) ? c->hi : (u < c->lo) ? c->lo : u;
    if (u == usat) c->acc = acc;             /* conditional integration (clamping anti-windup) */
    return usat;
}
```

**Fixed-point design considerations:**

- **Scaling**: normalize signals to a known physical range so that the full integer range is used without overflow; document the Q-format of every variable.
- **Saturating arithmetic** prevents wrap-around, which would turn a large positive error into a large negative actuator command.
- **Coefficient quantization** can shift poles; high-order filters in direct form are especially sensitive, so use cascaded second-order sections or state-space/lattice forms.
- **Right-shifting negative signed integers** is implementation-defined in C, though common compilers perform an arithmetic shift; verify for the target toolchain.
- **Limit cycles and dead bands** can appear from rounding in the integrator; extra accumulator bits (for example, a 32-bit accumulator for a 16-bit signal) mitigate this.

#### State-Space Controller with Observer

For multivariable or model-based control, the discrete state feedback with a Luenberger observer is

$$\hat{x}_{k+1} = A\hat{x}_k + B u_k + L\,(y_k - C\hat{x}_k),\qquad u_k = -K\hat{x}_k + N r_k$$

To minimize input-output latency, compute $u_k$ from the *already-available* state estimate first, write it to the actuator, and only then update the estimate for the next step:

```c
/* n = 2 states, 1 input, 1 output (illustrative) */
float xh[2] = {0};
const float A[2][2] = {{0.99f, 0.01f},{0.0f, 0.98f}};
const float B[2]    = {0.0f, 0.01f};
const float C[2]    = {1.0f, 0.0f};
const float K[2]    = {4.0f, 1.5f};
const float L[2]    = {0.4f, 0.2f};
const float N       = 4.0f;

void control_step(float y, float r)
{
    float u = N * r - (K[0]*xh[0] + K[1]*xh[1]);  /* 1. compute output   */
    actuator_write(u);                             /* 2. actuate at once  */

    float innov = y - (C[0]*xh[0] + C[1]*xh[1]);   /* 3. then update model */
    float x0 = A[0][0]*xh[0] + A[0][1]*xh[1] + B[0]*u + L[0]*innov;
    float x1 = A[1][0]*xh[0] + A[1][1]*xh[1] + B[1]*u + L[1]*innov;
    xh[0] = x0;  xh[1] = x1;
}
```

#### Multi-Rate and Cascaded Loops

Real drives and motion systems nest loops at different rates, with each outer loop running slower than the loop it commands:

| Loop | Typical rate (indicative) | Notes |
| --- | --- | --- |
| Current/torque | 10 to 50 kHz | Synchronized with PWM carrier; hard real-time ISR |
| Velocity | 1 to 5 kHz | Often ISR-driven, derived from encoder |
| Position | 100 Hz to 2 kHz | ISR or high-priority RTOS task |
| Supervisory / setpoint generation | 1 to 100 Hz | RTOS task or PLC |

A rule of thumb is to keep each inner loop's bandwidth several times higher than the loop it serves (often 3 to 10 times; heuristic). Use integer divider ratios between rates so that tasks stay phase-aligned.

#### RTOS vs Bare-Metal

- **Bare-metal ISR + background loop**: simplest, lowest jitter, preferred for the fastest loops.
- **RTOS (e.g., FreeRTOS, Zephyr)**: use a periodic task released by a timer (`vTaskDelayUntil`-style absolute delays rather than relative delays to prevent drift), with the control task at the highest priority. Priority inversion on shared resources should be avoided with priority inheritance mutexes or lock-free exchange.
- Measure worst-case execution time (WCET) by instrumenting with a cycle counter or a GPIO pin; schedulability analysis (for example, rate-monotonic utilization bounds) gives a first estimate [Inference: bounds assume independent periodic tasks and ignore interrupt overhead unless modeled].

### PLC Implementation

#### The Scan Cycle and Its Implications

A classical PLC executes: **(1) read physical inputs into an input image → (2) execute the user program → (3) write the output image to physical outputs → (4) housekeeping and communication**. Consequently:

- Inputs are frozen for the duration of one scan, and outputs change only at the end, so a control calculation sees a consistent snapshot.
- **Scan time varies** with program branching and communication load, so a PID block cannot assume a constant $T$ if it runs in the free-running main cycle.
- Effective input-to-output latency can be up to about two scan times plus I/O module and fieldbus update times (worst case, depends on whether the I/O is updated synchronously with the task).

**Best practice:** run closed-loop control in a **cyclic (periodic) task** or interrupt with a fixed period rather than in the free-running main scan. Examples include cyclic interrupt organization blocks (OB30 to OB38 on Siemens S7), periodic tasks in Rockwell Studio 5000, and cyclic tasks with configurable priority and watchdog in CODESYS-based runtimes. Names, ranges, and minimum periods vary by vendor and firmware.

#### IEC 61131-3 Languages for Control

| Language | Typical Use in Control |
| --- | --- |
| Structured Text (ST) | Algorithms, PID, filters, state machines, math-heavy code |
| Function Block Diagram (FBD) | Signal-flow control strategies, vendor PID blocks |
| Ladder Diagram (LD) | Discrete interlocks, permissives, sequencing |
| Sequential Function Chart (SFC) | Batch and sequence control |
| Instruction List (IL) | Deprecated in the current edition of the standard |

#### Example: PID Function Block in Structured Text

```iecst
FUNCTION_BLOCK FB_PID
VAR_INPUT
    Enable      : BOOL;
    Manual      : BOOL;
    Setpoint    : REAL;
    ProcessVal  : REAL;
    ManualOut   : REAL;
    Kp          : REAL := 1.0;
    Ti          : REAL := 10.0;   (* integral time [s]; 0 disables I *)
    Td          : REAL := 0.0;    (* derivative time [s] *)
    N           : REAL := 10.0;   (* derivative filter ratio: Tf = Td/N *)
    Ts          : REAL := 0.010;  (* MUST equal the cyclic task period [s] *)
    OutMin      : REAL := 0.0;
    OutMax      : REAL := 100.0;
END_VAR
VAR_OUTPUT
    Out         : REAL;
    Saturated   : BOOL;
END_VAR
VAR
    iState  : REAL;
    dState  : REAL;
    yPrev   : REAL;
    e       : REAL;
    ki      : REAL;
    kd      : REAL;
    tf      : REAL;
    uUnsat  : REAL;
    kaw     : REAL;
END_VAR

IF Ts <= 0.0 THEN
    RETURN;   (* invalid configuration: hold last output *)
END_IF;

e := Setpoint - ProcessVal;

IF (NOT Enable) OR Manual THEN
    (* Bumpless transfer: pre-load states so auto output equals manual output *)
    Out    := LIMIT(OutMin, ManualOut, OutMax);
    dState := 0.0;
    iState := Out - Kp * e;
    yPrev  := ProcessVal;
    Saturated := FALSE;
ELSE
    IF Ti > 0.0 THEN ki := Kp / Ti; ELSE ki := 0.0; END_IF;
    kd := Kp * Td;
    tf := Td / N;
    IF Ti > 0.0 THEN kaw := 1.0 / Ti; ELSE kaw := 0.0; END_IF;

    (* Filtered derivative on measurement *)
    dState := (tf / (tf + Ts)) * dState
              - (kd / (tf + Ts)) * (ProcessVal - yPrev);

    uUnsat := Kp * e + iState + dState;
    Out    := LIMIT(OutMin, uUnsat, OutMax);
    Saturated := (Out <> uUnsat);

    (* Integrator with back-calculation anti-windup *)
    iState := iState + Ts * (ki * e + kaw * (Out - uUnsat));
    yPrev  := ProcessVal;
END_IF;
END_FUNCTION_BLOCK
```

**Usage notes**

- Set `Ts` to the exact cyclic task period; do not feed in a measured scan time unless the algorithm is explicitly designed for variable $T$.
- If $T_d = 0$, then $T_f = 0$ and the filter expression reduces to zero derivative contribution because $K_d = 0$; guard the denominator if $T_s$ could also be zero (handled above).
- Analog inputs arrive as raw integer counts and must be scaled to engineering units before reaching the controller (for example, many Siemens analog modules use a nominal range of 0 to 27648 counts; scaling ranges differ by manufacturer and module, so check the module data sheet). Typical helpers are `NORM_X` / `SCALE_X` or user-written linear scaling.

#### Vendor PID Blocks

Commercial platforms provide tested PID function blocks, for example `PID_Compact` (Siemens TIA Portal), `PIDE` (Rockwell Studio 5000), and PID blocks in the CODESYS Util library. These typically include:

- Automatic tuning (relay feedback or step-response based)
- Anti-windup, output limiting, setpoint ramping, and feedforward inputs
- Manual/auto modes with bumpless transfer
- Alarm limits and sensor-fault handling

Using vendor blocks reduces development and validation effort, whereas custom ST code is justified for non-standard structures (state feedback, model predictive control, adaptive schemes). Exact features and parameter semantics vary by block version.

#### Motion and High-Speed Control on PLCs

- Dedicated **motion axes** (PLCopen Motion Control function blocks such as `MC_MoveAbsolute`) delegate the fast position/velocity/current loops to the drive or a motion coprocessor, while the PLC supplies trajectories at the bus cycle rate.
- **Fieldbuses with isochronous modes** (EtherCAT distributed clocks, PROFINET IRT, Sercos, and TSN-based profiles) synchronize sampling and actuation instants across devices with sub-microsecond to microsecond-scale jitter, depending on the technology and configuration.
- Loops faster than the PLC task can sustain are better placed on drive firmware or technology modules.

### MCU vs PLC Comparison

| Aspect | Microcontroller | PLC |
| --- | --- | --- |
| Programming | C/C++, assembly, model-generated code | IEC 61131-3 (ST, FBD, LD, SFC) |
| Typical loop rates | 100 Hz to above 50 kHz | 1 ms to 1 s |
| Timing control | Hardware timers, direct register access | Cyclic tasks scheduled by the runtime |
| Jitter | Sub-microsecond to microseconds possible | Typically tens of microseconds to milliseconds |
| Cost and volume | Low unit cost; engineering effort in firmware | Higher unit cost; reduced commissioning effort |
| Robustness and certification | Developer-managed (e.g., IEC 61508 flow for safety) | Industrial-grade hardware, safety-rated variants |
| Maintainability | Needs firmware engineers | Technicians can monitor and modify online |
| Industry 4.0 connectivity | Via added stacks (MQTT, OPC UA embedded) | Often built-in (OPC UA server, web diagnostics) |

### Real-Time Behavior and Robustness

**Jitter, overruns, and latency**

- Detect overruns: if the control task is re-triggered before finishing, set a fault flag and apply a safe action rather than silently skipping.
- Log the maximum observed execution time. On PLCs, read the task's cycle-time diagnostics and compare against the configured watchdog.
- Account for the delay $\tau$ in the design model; a time delay contributes phase $-\omega\tau$ and reduces the phase margin by that amount at crossover.

**Sensor and actuator handling**

- **Oversampling and digital filtering** (for example, a moving average or first-order IIR) reduce quantization noise; the filter's delay becomes part of the loop.
- **Anti-aliasing**: place an analog low-pass filter before the ADC with a cutoff below $f_s/2$, since aliasing cannot be removed after sampling.
- **Rate limiting** on the output protects actuators and plants from step demands.
- **Plausibility checks** (range, rate-of-change, redundancy) detect broken wires and stuck sensors.

**Fault tolerance and safety**

- Use hardware watchdogs on MCUs and task watchdogs on PLCs; on expiry, drive outputs to a defined safe state.
- Provide manual override and defined fail-safe outputs (fail-open, fail-closed, or hold-last depending on process hazards).
- Safety functions (emergency stop, safe torque off, overspeed limits) belong in separately certified safety logic or hardware (for example, safety PLCs, safety-rated drives), not in the standard control loop. The relevant standards family includes IEC 61508 and IEC 61511 for functional safety, with applicability depending on the sector.
- Do not apply untested parameter changes to a running loop: validate ranges, ramp changes, and preserve bumpless behavior.

### Verification and Testing Workflow

1. **Model-in-the-loop (MIL)**: simulate the discretized controller against a plant model in a numerical environment, including delay, quantization, and saturation.
2. **Software-in-the-loop (SIL)**: compile the same C code or ST logic for the host and run it against the model; unit-test edge cases (saturation, zero error, sensor fault).
3. **Processor-in-the-loop (PIL)**: execute the controller on the target processor with the plant simulated off-board to check numerical behavior and execution time.
4. **Hardware-in-the-loop (HIL)**: connect real I/O to a real-time plant simulator to test timing, I/O scaling, fault injection, and fieldbus behavior.
5. **Commissioning**: step tests, trending of setpoint/PV/output, verification of limits, and documentation of final parameters.

**Example validation checks**

- Compare the step response of the implemented controller against the simulation; differences often point to wrong units, scaling, or a mismatched $T_s$.
- Verify that the measured period of the control task equals the configured $T_s$ (for example, using a scope on a GPIO pin or the PLC trace function).
- Inject saturation for several seconds, then release it; confirm there is no windup overshoot.

### Industry 4.0 and CPS Integration

- **Parameter and setpoint exchange**: expose gains, setpoints, and limits through OPC UA nodes or fieldbus process data, with write-validation and atomic updates so the loop never runs with an inconsistent parameter set.
- **Edge analytics**: stream controller signals (setpoint, PV, output, saturation flags, cycle-time statistics) to an edge node for condition monitoring, auto-tuning assistants, and performance assessment (for example, loop-oscillation or stiction detection).
- **Soft PLCs and virtualized control**: runtimes on industrial PCs or containers with real-time kernels run IEC 61131-3 or IEC 61499 logic; deterministic behavior depends on the real-time OS configuration, CPU isolation, and network (TSN) [Inference: achievable jitter varies significantly between platforms and must be measured].
- **Digital twins**: the same plant model used for MIL/SIL can be kept in sync with the physical asset to validate retuning or new firmware before deployment.
- **Cybersecurity**: authenticate and authorize parameter writes, sign firmware images, segment control networks, and follow IEC 62443-style practices; a control loop's integrity is a safety and security concern.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| PID in free-running PLC scan with fixed $T_s$ constant | Wrong gains in effect when scan time changes | Run in a cyclic task and set $T_s$ to its period |
| Derivative on error | Large output spike on setpoint steps | Use derivative on measurement |
| No anti-windup | Large overshoot after saturation | Back-calculation or conditional integration |
| Unfiltered derivative | Amplified quantization and sensor noise | Add filter with $T_f = T_d/N$ |
| ADC sampled by software timing | Jitter, aliasing | Hardware-triggered ADC and analog anti-aliasing filter |
| Integer overflow in fixed-point | Sign flip of output | Saturating arithmetic, wider accumulators |
| Long ISR with printf or blocking calls | Missed deadlines | Move non-real-time work to the main loop or low-priority task |
| Ignoring computational delay | Reduced phase margin vs design | Include delay in model; compute output first |
| Non-atomic parameter updates | Transient glitch in output | Double buffering or masked updates |
| Units mismatch (counts vs engineering units) | Wrong loop gain by orders of magnitude | Centralize scaling; unit-test conversions |

### Conclusion

Implementing control on microcontrollers and PLCs is the step where theoretically sound discrete designs meet real timing, arithmetic, and I/O constraints. MCUs offer tight, deterministic loops for fast dynamics, whereas PLCs offer a robust, maintainable framework for process and machine-level loops. In both cases the same principles hold: fix the sampling period in hardware or a periodic task, account for latency and quantization in the design, protect against saturation and faults, and verify with a staged MIL/SIL/PIL/HIL workflow. Exact behavior, timing figures, and block features depend on the specific hardware, firmware, and tool versions and should be confirmed on the target platform.

### Related Topics

- Discrete-time state-space design and observer tuning
- Digital filter design and implementation (IIR, FIR, notch filters)
- Real-time operating systems and schedulability analysis
- Field-Oriented Control (FOC) for motor drives
- PLCopen Motion Control and CNC/robot controllers
- IEC 61499 distributed function blocks
- Time-Sensitive Networking (TSN) and isochronous fieldbuses
- Networked control systems: delay, packet loss, and event-triggered control
- Automatic code generation from models for embedded targets
- Functional safety (IEC 61508) and safe control architectures
- OPC UA and MQTT for control-data exchange