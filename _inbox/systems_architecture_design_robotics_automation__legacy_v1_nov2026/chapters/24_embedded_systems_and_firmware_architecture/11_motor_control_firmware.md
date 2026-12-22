## Motor Control Firmware


### Overview and Scope

Motor control firmware is the real-time software that turns a high-level motion command (position, velocity, or torque) into precisely timed switching signals for a power stage, closing control loops around measured current, rotor position, and speed. In robotics and automation it sits at the boundary between the digital control hierarchy (planners, fieldbus masters, ROS 2 nodes) and the physical actuator (joint drives, wheel hubs, grippers, conveyors, gimbals, AGV traction).

Motor control firmware is a hard real-time system. A missed or jittery current-loop deadline directly causes torque ripple, audible noise, loss of synchronism, or an overcurrent event that can destroy the inverter. Its design therefore centers on deterministic timing, tight peripheral coupling (PWM, ADC, timers, DMA), numerical discipline, and fault handling that is independent of software when possible.

**Key Points**

- Control loops are nested and run at different rates: current (fastest, typically 10-40 kHz), velocity (typically 1-5 kHz), position (typically 100 Hz-2 kHz).
- The innermost loop is synchronized to the PWM carrier through a hardware ADC trigger, so sampling happens at a known point in the switching cycle.
- Protection must have a hardware path (comparator to PWM break input) that does not depend on firmware executing.
- Peripheral names, trigger routing, and exact timing behavior differ across MCU families and silicon revisions. Always verify against the device reference manual and measure on the target.

### Firmware Architecture

A maintainable motor control stack separates concerns by timing domain and by hardware dependence.

| Layer | Responsibility | Typical timing domain |
| --- | --- | --- |
| Hardware | MCU, gate driver, inverter (MOSFET/IGBT), shunts or current sensors, encoder, DC-link | n/a |
| Low-level drivers | PWM, ADC, timers, encoder interface, comparators, DMA, GPIO | Configured once, serviced in ISR |
| Current control core | Clarke/Park, current PI, voltage limiting, modulation, PWM update | Every PWM period (25-100 µs) |
| Motion control | Profile generator, position and velocity loops, feedforward, filters | 0.1-1 ms |
| Supervisory | State machine, fault management, mode switching, calibration | 1-10 ms or event-driven |
| Communication and application | CAN/CANopen, EtherCAT, UART/Modbus, parameters, telemetry | Background, best effort |

```mermaid
flowchart TD
    subgraph APP["Application and Communication (background, ms)"]
        CMD["Fieldbus: CAN / EtherCAT / UART"]
        SUP["Supervisory State Machine"]
        TEL["Telemetry and Parameters"]
    end
    subgraph MOT["Motion Control (0.1 to 1 ms)"]
        PG["Profile Generator"]
        PL["Position Loop"]
        VL["Velocity Loop"]
    end
    subgraph CUR["Current Control ISR (25 to 100 us)"]
        ADCR["ADC Read and Scale"]
        CP["Clarke and Park"]
        CL["d/q PI Controllers"]
        IP["Inverse Park and SVM"]
        PWM["PWM Compare Update"]
    end
    subgraph HW["Hardware"]
        INV["Gate Driver and Inverter"]
        SNS["Shunts and Amplifiers"]
        ENC["Encoder / Hall / Resolver"]
        FLT["Comparator and Break Input"]
    end
    CMD --> SUP
    SUP --> PG
    PG --> PL
    PL --> VL
    VL --> CL
    SNS --> ADCR
    ADCR --> CP
    ENC --> CP
    CP --> CL
    CL --> IP
    IP --> PWM
    PWM --> INV
    INV --> SNS
    ENC --> VL
    SNS --> FLT
    FLT -. "hardware shutdown" .-> INV
    SUP --> TEL
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="900" height="340" role="img">
<title>Cascaded Motion and Field-Oriented Control Architecture (svg_diagram)</title>
<rect width="900" height="340" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111" font-family="sans-serif">Cascaded Motion and FOC Architecture (svg_diagram)</text>
<g font-family="sans-serif" font-size="11" fill="#111111" text-anchor="middle" stroke="#333333" stroke-width="1.2">
<rect x="10" y="70" width="100" height="50" rx="4" fill="#e8f0fe" />
<rect x="140" y="70" width="100" height="50" rx="4" fill="#e8f0fe" />
<rect x="270" y="70" width="100" height="50" rx="4" fill="#e8f0fe" />
<rect x="400" y="70" width="100" height="50" rx="4" fill="#fff4e0" />
<rect x="530" y="70" width="100" height="50" rx="4" fill="#fff4e0" />
<rect x="660" y="70" width="100" height="50" rx="4" fill="#fde8e8" />
<rect x="790" y="70" width="100" height="50" rx="4" fill="#e6f4ea" />
<rect x="530" y="210" width="100" height="50" rx="4" fill="#fff4e0" />
<rect x="660" y="210" width="100" height="50" rx="4" fill="#fde8e8" />
<rect x="790" y="210" width="100" height="50" rx="4" fill="#e6f4ea" />
</g>
<g font-family="sans-serif" font-size="11" fill="#111111" text-anchor="middle">
<text x="60" y="92">Profile</text><text x="60" y="108">Generator</text>
<text x="190" y="92">Position</text><text x="190" y="108">Loop (P)</text>
<text x="320" y="92">Velocity</text><text x="320" y="108">Loop (PI)</text>
<text x="450" y="92">Current Loops</text><text x="450" y="108">d/q PI</text>
<text x="580" y="92">Inv Park +</text><text x="580" y="108">SVM</text>
<text x="710" y="92">Inverter</text><text x="710" y="108">(PWM, dead-time)</text>
<text x="840" y="92">Motor +</text><text x="840" y="108">Load</text>
<text x="580" y="232">Clarke + Park</text><text x="580" y="248">(id, iq)</text>
<text x="710" y="232">Current Sense</text><text x="710" y="248">+ ADC</text>
<text x="840" y="232">Angle / Speed</text><text x="840" y="248">Estimator</text>
</g>
<g stroke="#333333" stroke-width="1.5" fill="none" marker-end="url(#arr)">
<line x1="110" y1="95" x2="140" y2="95" />
<line x1="240" y1="95" x2="270" y2="95" />
<line x1="370" y1="95" x2="400" y2="95" />
<line x1="500" y1="95" x2="530" y2="95" />
<line x1="630" y1="95" x2="660" y2="95" />
<line x1="760" y1="95" x2="790" y2="95" />
<line x1="710" y1="120" x2="710" y2="210" />
<line x1="840" y1="120" x2="840" y2="210" />
<line x1="660" y1="235" x2="630" y2="235" />
<path d="M530,235 L450,235 L450,122" />
</g>
<g stroke="#666666" stroke-width="1.5" fill="none" stroke-dasharray="5,4" marker-end="url(#arr)">
<path d="M840,260 L840,300 L320,300 L320,122" />
<path d="M580,300 L580,262" />
</g>
<g font-family="sans-serif" font-size="10" fill="#333333">
<text x="716" y="170">phase currents</text>
<text x="846" y="170">encoder / Hall</text>
<text x="450" y="322" text-anchor="middle">Dashed: thetam, omegam to velocity and position loops; thetae to Park and Inverse Park</text>
</g>
</svg>

### Motor Types and Control Strategy Selection

| Motor type | Common strategy | Typical feedback | Notes |
| --- | --- | --- | --- |
| Brushed DC | H-bridge PWM, current loop plus velocity loop | Shunt, tachometer or encoder | Simplest. Commutation is mechanical, so brush wear limits life. |
| BLDC (trapezoidal back-EMF) | Six-step commutation | 3 Hall sensors, or back-EMF zero crossing | Low compute cost. Torque ripple at commutation points. |
| PMSM / BLDC (sinusoidal back-EMF) | Field-oriented control (FOC) | Encoder, resolver, magnetic angle sensor, or observer | Smooth torque, standard for robot joints. |
| Induction motor | Indirect or direct FOC | Encoder or sensorless flux observer | Needs slip and rotor-flux estimation. |
| Stepper | Open-loop microstepping or closed-loop FOC | None, encoder, or driver-integrated load detection | Holds position without feedback if not overloaded. |
| Hobby/RC servo | 50 Hz PWM pulse width (about 1-2 ms) | Internal potentiometer | Position command only. |

For robot joints, PMSM with FOC is the dominant choice because current control gives direct torque control, enabling impedance control, force control, and gravity compensation.

### Real-Time Execution Model

#### Loop Hierarchy

| Loop | Typical rate | Typical bandwidth target |
| --- | --- | --- |
| Current (d/q) | 10-40 kHz (equal to or half of PWM frequency) | 500 Hz to a few kHz |
| Velocity | 1-5 kHz | 20-200 Hz |
| Position | 0.1-2 kHz | 5-50 Hz |

Rule of thumb: each outer loop bandwidth is roughly 5-10 times lower than the loop it wraps, so the inner loop can be treated as near-unity gain. These are design heuristics, not guarantees.

#### Timing Budget

The control ISR period equals the PWM period when the ADC is triggered once per period:

$$T_{ctrl} = \frac{1}{f_{PWM}}$$

CPU load of the ISR is:

$$\text{Load} = \frac{t_{exec}}{T_{ctrl}}$$

**Example**: $f_{PWM} = 20\,\text{kHz}$ gives $T_{ctrl} = 50\,\mu s$. On a 168 MHz Cortex-M4F, this is $168\times10^{6} \cdot 50\times10^{-6} = 8400$ cycles. A single-axis floating-point FOC ISR typically consumes on the order of a few thousand cycles including ADC handling and transforms [Inference]. Always measure on target by toggling a GPIO at ISR entry and exit and reading the pulse width on an oscilloscope.

#### Interrupt Priority Scheme

1. **Fault/break interrupt** (highest): hardware-triggered shutdown notification.
2. **Current loop ISR**: triggered by ADC end-of-conversion or the PWM update event.
3. **Velocity/position timer**: preferably decimated from the current ISR to avoid preemption jitter.
4. **Communication ISRs and DMA callbacks**: short, deferring work to the main loop.
5. **Background loop / RTOS tasks**: state machine, parameter handling, telemetry.

Design rule: the current loop ISR must be deterministic. No dynamic allocation, no blocking calls, no printf, no unbounded loops, and no calls into non-reentrant libraries.

#### PWM and ADC Timing Relationship

```plaintext
Center-aligned PWM carrier (up/down counter), one period = Tpwm

  ARR  ^    /\          /\
|   /  \        /  \
     0 +--/----\------/----\----> time
          ^    ^
       valley  peak
   ADC trigger (TRGO / SOC) is synchronized to the counter underflow or overflow.
   Sampling at the carrier midpoint of a symmetric triangular ripple returns the
   average phase current without needing analog filtering.
   For low-side shunts, sample while the low-side switches conduct; whether that is
   the peak or the valley depends on output polarity. Verify with a scope.
```

#### Decimation Pattern

To avoid nested interrupts, run slower loops inside the fast ISR using a counter:

```c
#define VEL_DECIM   10u   /* velocity loop every 10 current-loop ticks */
#define POS_DECIM   40u

static uint16_t vel_cnt, pos_cnt;

void current_isr_tail(void)
{
    if (++vel_cnt >= VEL_DECIM) { vel_cnt = 0; velocity_loop_run(); }
    if (++pos_cnt >= POS_DECIM) { pos_cnt = 0; position_loop_run(); }
}
```

The trade-off is a worst-case ISR execution time that includes the slow-loop work on decimation boundaries. Budget for the worst case, or spread the slower loops across different ticks.

### PWM Generation and Power Stage Interface

**Three-phase inverter configuration**: three half-bridges, each driven by a complementary PWM pair with hardware dead-time insertion.

**Key configuration items**

- **Center-aligned mode**: symmetric carrier gives lower harmonic distortion and a natural current sampling point.
- **Preload (shadow) registers**: new compare values take effect only at the next update event, preventing glitchy partial updates mid-period.
- **Dead-time**: delay between turning one switch off and the complementary one on, preventing shoot-through. Typical values range from a few hundred nanoseconds to a few microseconds depending on the switch and gate driver.
- **Break/trip input**: hardware path that forces outputs to a safe state on a fault signal, independent of the CPU.
- **Output polarity and idle states**: choose the safe state (typically all switches off) for when the motor-control peripheral is disabled or resets.
- **Bootstrap charging**: with bootstrap gate drivers, turn the low-side switches on briefly before starting so the high-side supply capacitors charge.

**Duty computation**: for a timer with auto-reload value $ARR$, compare value is:

$$CCR_x = d_x \cdot ARR,\quad d_x \in [0,1]$$

**Dead-time voltage error**: dead-time causes a current-direction-dependent voltage error, approximately:

$$\Delta V \approx \frac{t_{dead}}{T_{PWM}} V_{dc}\,\text{sign}(i)$$

This distorts currents near zero crossings. Dead-time compensation adds a correction of the same magnitude and sign opposite to the error, based on the measured or estimated current direction. Compensation near zero current needs hysteresis or smoothing to avoid chatter.

**Current ripple (approximation)**: for a single half-bridge leg driving an inductive load, the worst-case peak-to-peak ripple is approximately:

$$\Delta I_{pp} = \frac{V_{dc}}{4 L f_{sw}}$$

at duty $D=0.5$. Three-phase SVPWM ripple differs, so use this only for first-order sizing.

**Switching frequency trade-offs**: higher $f_{sw}$ reduces ripple and allows higher current-loop bandwidth, but increases switching losses, gate-driver heating, EMI, and ISR CPU load. Frequencies above the audible range (typically at least 16-20 kHz) avoid motor whine.

### Current Sensing and ADC Pipeline

#### Sensing Topologies

| Topology | Description | Trade-offs |
| --- | --- | --- |
| Three low-side shunts | One shunt per leg | Full phase current visibility, good for FOC |
| Two low-side shunts | Third phase from $i_a+i_b+i_c=0$ | Cheaper, common in FOC |
| Single DC-link shunt | Reconstruct phase currents from DC bus current at specific vectors | Cheapest, needs minimum vector durations and sample windowing, with measurement dead zones in some sectors |
| In-line sensing (Hall, fluxgate, isolated shunt amplifier) | Sensor in series with each phase | Sampling is possible at any time, more expensive |

#### Scaling

For an $N$-bit ADC with reference $V_{ref}$, amplifier gain $G$, and shunt resistance $R_{sh}$:

$$I = \left(ADC - ADC_{offset}\right) \cdot \frac{V_{ref}}{2^{N}} \cdot \frac{1}{G \cdot R_{sh}}$$

**Example**: 12-bit ADC, $V_{ref}=3.3\,V$, $G=20$, $R_{sh}=5\,m\Omega$. The sensitivity is $G\cdot R_{sh}=0.1\,V/A$. One LSB is $3.3/4096 = 0.806\,mV$, which is $8.06\,mA/LSB$. With a mid-rail bias, the usable range is about $\pm16.5\,A$.

#### Offset Calibration

At startup, with PWM outputs disabled (no current flowing), average a few hundred ADC samples per channel to estimate the zero-current offset. Reject the calibration if any offset falls outside a plausible window; this detects a broken amplifier or a shorted sense line.

```c
typedef struct { float off_a, off_b, off_c; } adc_cal_t;

bool calibrate_offsets(adc_cal_t *cal, uint32_t n)
{
    uint64_t sa = 0, sb = 0, sc = 0;
    for (uint32_t k = 0; k < n; ++k) {
        wait_adc_sample();                 /* synchronous sample, PWM disabled */
        sa += adc_raw_a(); sb += adc_raw_b(); sc += adc_raw_c();
    }
    cal->off_a = (float)sa / n; cal->off_b = (float)sb / n; cal->off_c = (float)sc / n;
    return in_window(cal->off_a) && in_window(cal->off_b) && in_window(cal->off_c);
}
```

#### Sampling Practicalities

- Use simultaneous sampling or tightly spaced injected conversions for phase currents. Skew between channels corrupts the $\alpha\beta$ vector.
- Account for amplifier settling and switching ringing: delay the sample after switch transitions, using a blanking window.
- Use DMA for multi-channel scans (bus voltage, temperature) at a lower priority than the current samples.
- Add anti-alias RC filtering sized so its delay does not erode current-loop phase margin.

### Rotor Position and Speed Feedback

#### Sensor Options

| Sensor | Resolution and traits | Firmware interface |
| --- | --- | --- |
| Hall sensors (3) | 6 states per electrical revolution (60° electrical resolution) | GPIO with interrupt or timer XOR input |
| Incremental quadrature encoder | Counts per revolution (CPR) × 4 edge counts | Timer in encoder mode, optional index (Z) pulse |
| Absolute magnetic encoder (SPI/SSI/BiSS-C) | Absolute angle, 12-19 bits typical | SPI/serial with latency compensation |
| Resolver | Analog, robust, needs excitation and resolver-to-digital conversion | RDC chip or software demodulation |
| Sin/cos encoder | Analog interpolation for high resolution | ADC plus arctangent |

#### Electrical Angle

$$\theta_e = p\,\theta_m + \theta_{offset}$$

where $p$ is pole pairs, $\theta_m$ is mechanical angle, and $\theta_{offset}$ aligns the sensor zero to the rotor magnetic axis (d-axis).

**Offset calibration procedure**

1. Apply a fixed d-axis current at electrical angle 0 through the open-loop (current vector) path.
2. Wait for the rotor to settle in alignment.
3. Record the sensor reading as $\theta_{offset}$.
4. Verify direction: drive a positive angular rotation and confirm the sensor increases. If not, invert the sensor sign.

#### Speed Estimation

For an encoder with $CPR_{x4}$ counts per revolution (after 4× decoding) and counter delta $\Delta N$ over sampling period $T_s$:

$$\omega_m = \frac{2\pi\,\Delta N}{CPR_{x4}\,T_s}$$

The speed resolution is $\frac{2\pi}{CPR_{x4}T_s}$, so low speeds quantize badly at fast sampling rates.

- **M method**: count pulses in a fixed window. This is good at high speed.
- **T method**: time the interval between pulses. This is good at low speed.
- **M/T method**: combines both and is the usual robust choice.
- **PLL / tracking observer**: smooths speed and interpolates angle between samples.

**Tracking PLL**

$$\varepsilon = \sin(\theta_{meas} - \hat\theta)\approx \theta_{meas}-\hat\theta,\quad \hat\omega = K_p\varepsilon + K_i\int\varepsilon\,dt,\quad \hat\theta = \int\hat\omega\,dt$$

```c
typedef struct { float theta, omega, integ, kp, ki; } pll_t;

static inline float wrap_pi(float x)
{
    while (x >  3.14159265f) x -= 6.28318531f;
    while (x < -3.14159265f) x += 6.28318531f;
    return x;
}

void pll_run(pll_t *p, float theta_meas, float ts)
{
    float err = wrap_pi(theta_meas - p->theta);
    p->integ += p->ki * err * ts;
    p->omega  = p->kp * err + p->integ;
    p->theta  = wrap_pi(p->theta + p->omega * ts);
}
```

### Coordinate Transforms and Motor Model

**Clarke transform** (amplitude-invariant, assuming $i_a+i_b+i_c=0$):

$$i_\alpha = i_a,\qquad i_\beta = \frac{i_a + 2 i_b}{\sqrt{3}}$$

**Park transform**:

$$i_d = i_\alpha\cos\theta_e + i_\beta\sin\theta_e,\qquad i_q = -i_\alpha\sin\theta_e + i_\beta\cos\theta_e$$

**Inverse Park transform**:

$$v_\alpha = v_d\cos\theta_e - v_q\sin\theta_e,\qquad v_\beta = v_d\sin\theta_e + v_q\cos\theta_e$$

**PMSM dq-frame voltage equations**:

$$v_d = R\,i_d + L_d\frac{di_d}{dt} - \omega_e L_q i_q$$



$$v_q = R\,i_q + L_q\frac{di_q}{dt} + \omega_e\left(L_d i_d + \lambda_{pm}\right)$$

**Torque** (amplitude-invariant transforms):

$$T_e = \frac{3}{2}\,p\left[\lambda_{pm}\,i_q + (L_d - L_q)\,i_d\,i_q\right]$$

For a surface-mounted PMSM ($L_d \approx L_q$), torque is proportional to $i_q$ alone, with torque constant $K_t = \frac{3}{2}p\lambda_{pm}$. Power-invariant transform conventions change the $\frac{3}{2}$ factor. Use one convention consistently across the whole code base.

```c
#include <stdint.h>
#include <stdbool.h>
#include <math.h>

typedef struct { float a, b, c; }       abc_t;
typedef struct { float alpha, beta; }   ab_t;
typedef struct { float d, q; }          dq_t;

static inline void clarke(const abc_t *i, ab_t *o)
{
    o->alpha = i->a;
    o->beta  = (i->a + 2.0f * i->b) * 0.57735026919f;   /* 1/sqrt(3) */
}

static inline void park(const ab_t *i, float s, float c, dq_t *o)
{
    o->d =  i->alpha * c + i->beta * s;
    o->q = -i->alpha * s + i->beta * c;
}

static inline void inv_park(const dq_t *v, float s, float c, ab_t *o)
{
    o->alpha = v->d * c - v->q * s;
    o->beta  = v->d * s + v->q * c;
}
```

### Field-Oriented Control

Field-oriented control (FOC) regulates the stator current vector in the rotor reference frame, so the flux-producing component ($i_d$) and torque-producing component ($i_q$) are controlled independently, like a separately excited DC machine.

#### Control Structure per PWM Period

1. Sample phase currents $i_a, i_b$ (and derive or sample $i_c$).
2. Compute or read the electrical angle $\theta_e$.
3. Clarke then Park to get $i_d, i_q$.
4. Run two PI controllers: $i_d \to v_d$ and $i_q \to v_q$.
5. Add decoupling feedforward terms (optional but valuable at speed).
6. Apply voltage-vector limiting based on available DC-link voltage.
7. Inverse Park to get $v_\alpha, v_\beta$.
8. Space vector modulation to compute three duty cycles.
9. Write duty cycles to PWM compare registers (shadow-loaded at the next update event).

#### Current Reference Strategy

- **Surface PMSM**: $i_d^* = 0$, $i_q^* = T^*/K_t$.
- **Interior PMSM (reluctance torque)**: use maximum torque per ampere (MTPA), typically a lookup table or analytic solution giving $i_d^*$ as a function of $i_q^*$.
- **Above base speed**: field weakening injects negative $i_d$ to reduce effective back-EMF, bounded by the current limit.
- **Current limit**: constrain the vector magnitude: $\sqrt{i_d^{*2}+i_q^{*2}} \le I_{max}$.

#### PI Tuning from Motor Parameters

With pole-zero cancellation (internal model control style), for desired current-loop bandwidth $\alpha_c$ in rad/s:

$$K_p = \alpha_c\,L,\qquad K_i = \alpha_c\,R$$

where $L$ is $L_d$ for the d-axis loop and $L_q$ for the q-axis loop. A common rule of thumb limits $\alpha_c$ to roughly $2\pi \cdot f_{s}/10$ to $2\pi \cdot f_{s}/20$, where $f_s$ is the current-loop sampling rate. This depends on computation and PWM delay.

#### Decoupling and Back-EMF Feedforward

$$v_d^{ff} = -\omega_e L_q i_q,\qquad v_q^{ff} = \omega_e\left(L_d i_d + \lambda_{pm}\right)$$

Adding these terms to the PI outputs lets the PI loops handle only the residual dynamics, noticeably improving high-speed current tracking.

#### Voltage Limiting

With SVPWM, the linear modulation range gives a maximum phase voltage amplitude of:

$$V_{max} = \frac{V_{dc}}{\sqrt{3}}$$

In practice, use a margin (for example 90-95%) for dead-time, minimum pulse widths, and shunt sampling windows. When the demanded vector exceeds the limit, scale it back and apply anti-windup to the integrators. One common choice is to prioritize $v_d$ and let $v_q$ take the remainder, so field control is preserved.

#### Delay Compensation

Computation delay plus PWM update delay shifts the applied voltage vector relative to the measured angle. A common compensation advances the angle used in the inverse Park transform by approximately 1.5 sample periods:

$$\theta_{out} = \theta_{meas} + 1.5\,\omega_e T_s$$

The exact delay depends on when the ADC triggers, how long the ISR runs, and when compare registers update. Characterize it on the target.

### Space Vector Modulation

The min-max (common-mode injection) method is mathematically equivalent to classical space vector PWM and is simple to implement without sector detection.

**Inverse Clarke** (amplitude-invariant):

$$v_a = v_\alpha,\qquad v_b = -\frac{1}{2}v_\alpha + \frac{\sqrt{3}}{2}v_\beta,\qquad v_c = -\frac{1}{2}v_\alpha - \frac{\sqrt{3}}{2}v_\beta$$

**Common-mode injection**:

$$v_{cm} = -\frac{v_{max}+v_{min}}{2},\qquad d_x = \frac{1}{2} + \frac{v_x + v_{cm}}{V_{dc}}$$

where $v_{max}$ and $v_{min}$ are the largest and smallest of the three phase voltages. Centering the three references this way extends the linear range from $V_{dc}/2$ (sinusoidal PWM) to $V_{dc}/\sqrt{3}$, about 15% more.

```c
static inline float clampf(float x, float lo, float hi)
{ return x < lo ? lo : (x > hi ? hi : x); }

void svm_minmax(const ab_t *v, float inv_vdc, float duty[3])
{
    const float k = 0.86602540378f;           /* sqrt(3)/2 */
    float va = v->alpha;
    float vb = -0.5f * v->alpha + k * v->beta;
    float vc = -0.5f * v->alpha - k * v->beta;

    float vmax = fmaxf(va, fmaxf(vb, vc));
    float vmin = fminf(va, fminf(vb, vc));
    float vcm  = -0.5f * (vmax + vmin);

    duty[0] = clampf(0.5f + (va + vcm) * inv_vdc, 0.0f, 1.0f);
    duty[1] = clampf(0.5f + (vb + vcm) * inv_vdc, 0.0f, 1.0f);
    duty[2] = clampf(0.5f + (vc + vcm) * inv_vdc, 0.0f, 1.0f);
}
```

**Bus voltage compensation**: use the measured $V_{dc}$ every cycle for $inv\_vdc$. DC-link ripple (for example from a single-phase rectified supply) otherwise modulates the output voltage.

### Six-Step Commutation

Six-step (trapezoidal) control energizes two of three phases at a time, with the rotor position known to 60° electrical resolution from Hall sensors. The six energization states are: A+B-, A+C-, B+C-, B+A-, C+A-, C+B- (where "X+" means high-side on, "Y-" means low-side on, and the third phase floats).

**Torque control**: regulate DC-link or phase current with a PI loop (single current measurement) and apply the result as PWM duty on the conducting pair.

```c
/* Illustrative table: index = (HC<<2)|(HB<<1)|HA.
   hi/lo are phase indices (0=A, 1=B, 2=C). The correct mapping depends on motor
   winding, sensor placement, and wiring. Derive it empirically for each motor. */
static const struct { int8_t hi, lo; } sixstep_cw[8] = {
    [0] = {-1,-1},  /* invalid: sensor fault */
    [1] = { 0, 1 }, /* A+ B- */
    [3] = { 0, 2 }, /* A+ C- */
    [2] = { 1, 2 }, /* B+ C- */
    [6] = { 1, 0 }, /* B+ A- */
    [4] = { 2, 0 }, /* C+ A- */
    [5] = { 2, 1 }, /* C+ B- */
    [7] = {-1,-1}   /* invalid: sensor fault */
};

void commutate(uint8_t hall, float duty)
{
    int8_t hi = sixstep_cw[hall & 7].hi;
    int8_t lo = sixstep_cw[hall & 7].lo;
    if (hi < 0) { pwm_all_off(); fault_raise(FAULT_HALL_INVALID); return; }
    pwm_set_phase_states(hi, lo, duty);   /* hi: PWM, lo: static on, other: Hi-Z */
}
```

Hall states 000 and 111 are electrically invalid for correctly wired 120°-spaced sensors, so treat them as faults (open wire, sensor power loss).

### Sensorless Control

#### Six-Step Back-EMF Zero Crossing

The floating (undriven) phase exposes the back-EMF. Detect its crossing of half the DC-link voltage (or the virtual neutral), then commutate approximately 30° electrical later. Practical details:

- Sample the floating phase during the PWM on-time (or use filtering) to avoid switching noise.
- Blank the detection window after each commutation to skip demagnetization spikes.
- Use an open-loop startup ramp because back-EMF is too small at standstill.

#### FOC Observers

For a surface PMSM in the stationary frame, the back-EMF can be reconstructed as:

$$\hat e_{\alpha\beta} = v_{\alpha\beta} - R\,i_{\alpha\beta} - L\frac{di_{\alpha\beta}}{dt}$$

With $e_\alpha = -\omega_e\lambda_{pm}\sin\theta_e$ and $e_\beta = \omega_e\lambda_{pm}\cos\theta_e$ (positive rotation), the angle follows from:

$$\hat\theta_e = \text{atan2}\left(-\hat e_\alpha,\ \hat e_\beta\right)$$

A PLL-based alternative uses the error signal:

$$\varepsilon = -\hat e_\alpha\cos\hat\theta - \hat e_\beta\sin\hat\theta = E\sin(\theta_e-\hat\theta)$$

and drives it to zero with a PI loop, producing smooth angle and speed estimates.

| Method | Speed range | Notes |
| --- | --- | --- |
| Back-EMF observer / PLL | Medium to high | Fails near standstill because $E=\omega_e\lambda_{pm}\to 0$ |
| Sliding mode observer | Medium to high | Robust to parameter error, can chatter |
| Flux observer | Medium to high | Sensitive to integrator drift and offsets |
| High-frequency injection (HFI) | Zero to low | Needs saliency, adds acoustic noise and compute |

#### Startup Sequence

1. **Align**: inject DC current at a known angle to pull the rotor to a known position.
2. **Open-loop I/F ramp**: command current at constant magnitude while ramping electrical frequency.
3. **Handover**: when observer output is consistent with the ramp angle and speed exceeds a threshold, switch the angle source to the observer.

Sensorless startup under load or with unknown inertia can fail, so robotics joints needing high torque at standstill generally use physical sensors.

### Velocity and Position Control Loops

#### Cascade Structure

$$\text{position error} \xrightarrow{P} \omega^* \xrightarrow{PI} i_q^* \xrightarrow{\text{current loop}} T_e$$

#### Discrete PI with Anti-Windup

$$u[k] = K_p\,e[k] + I[k],\qquad I[k] = I[k-1] + K_i T_s\,e[k]$$

```c
typedef struct {
    float kp, ki;
    float integ;
    float out_min, out_max;
} pi_t;

static inline float pi_run(pi_t *p, float ref, float fb, float ts)
{
    float err     = ref - fb;
    float u_unsat = p->kp * err + p->integ;
    float u       = clampf(u_unsat, p->out_min, p->out_max);

    bool sat_hi = u_unsat > p->out_max;
    bool sat_lo = u_unsat < p->out_min;

    /* Conditional integration (clamping anti-windup):
       integrate only when not saturated, or when the error pulls the output
       back toward the linear region. */
    if ((!sat_hi && !sat_lo) || (sat_hi && err < 0.0f) || (sat_lo && err > 0.0f))
        p->integ += p->ki * ts * err;

    return u;
}
```

Alternatives are back-calculation anti-windup (feed the saturation error back into the integrator) and integrator-state limiting. When a downstream block (such as the voltage-vector limiter) saturates, the PI loops should be informed so they can stop integrating.

#### Velocity Loop Tuning

Assuming the current loop is fast, the mechanical plant is approximately $\omega/i_q = K_t/(Js)$ (friction neglected). A common starting point is:

$$K_p = \frac{J\,\omega_{bw}}{K_t},\qquad K_i = K_p\,\frac{\omega_{bw}}{4}$$

with $\omega_{bw}$ the target velocity-loop bandwidth in rad/s. This is a heuristic placing the PI zero about a factor of four below crossover. Refine with measured step response.

#### Feedforward

- **Velocity feedforward**: add the profile velocity to the velocity loop reference path to reduce tracking lag.
- **Acceleration feedforward**: $i_q^{ff} = \dfrac{J\,\alpha_{ref}}{K_t}$, with $\alpha_{ref}$ the commanded acceleration.
- **Gravity or friction compensation**: add a model-based current offset in robot joints.

#### Filtering and Resonance

- Low-pass filter the speed estimate to limit noise amplification in the velocity PI.
- Use notch filters on the current or torque command for mechanical resonances such as a compliant coupling or gear backlash.
- Be careful with derivative action on position or velocity errors, which amplifies quantization noise. Prefer derivative on measurement with a filter.

### Motion Profile Generation

A profile generator turns a target into smooth position, velocity, and acceleration references.

**Trapezoidal velocity profile**

- Acceleration time: $t_a = v_{max}/a_{max}$.
- Distance covered during acceleration or deceleration: $d_a = \dfrac{v_{max}^2}{2a_{max}}$.
- If $d \ge v_{max}^2/a_{max}$, the move has a cruise phase and the total time is:

$$T = \frac{d}{v_{max}} + \frac{v_{max}}{a_{max}}$$

- If $d < v_{max}^2/a_{max}$, the profile is triangular and the peak velocity is $\sqrt{a_{max}\,d}$.

**S-curve (jerk-limited)** profiles use seven segments with bounded jerk, reducing mechanical excitation and gear stress at the cost of longer move time.

```c
typedef struct {
    float pos, vel;                 /* outputs */
    float target, vmax, amax;       /* configuration */
} prof_t;

/* Time-optimal bang-bang acceleration with velocity clamp. Run at a fixed rate.
   Acceleration is not jerk-limited. The snap tolerance must be tuned. */
void prof_step(prof_t *p, float ts)
{
    float dist   = p->target - p->pos;
    float s_stop = p->vel * fabsf(p->vel) / (2.0f * p->amax);  /* signed stopping distance */
    float rem    = dist - s_stop;
    float acc    = (rem > 0.0f) ? p->amax : ((rem < 0.0f) ? -p->amax : 0.0f);

    p->vel = clampf(p->vel + acc * ts, -p->vmax, p->vmax);
    p->pos += p->vel * ts;

    if (fabsf(p->target - p->pos) < 0.5f * p->amax * ts * ts + 1e-6f &&
        fabsf(p->vel) <= p->amax * ts) {
        p->pos = p->target;
        p->vel = 0.0f;
    }
}
```

For multi-axis robots, a trajectory planner (for example in a host controller) usually generates synchronized setpoints and the drive firmware interpolates them between fieldbus cycles (cyclic synchronous position mode).

### Stepper Control

#### Open-Loop Stepping

Step rate relates to speed as:

$$f_{step} = \frac{\text{RPM}\cdot N_{steps/rev}\cdot\mu}{60}$$

where $\mu$ is the microstep factor. Steppers lose torque as speed rises, so abrupt step-rate changes cause missed steps. Use acceleration ramps.

**Ramp generation (Austin / AVR446 style)**: timer reload value $c_n$ (in timer ticks) for step $n$ during acceleration:

$$c_n = c_{n-1} - \frac{2\,c_{n-1}}{4n+1}$$

with initial delay $c_0 \approx 0.676\,f_t\sqrt{2\alpha/a}$, where $f_t$ is timer frequency, $\alpha$ is step angle in radians, and $a$ is angular acceleration in rad/s². The approximation accumulates rounding error in integer math, so carry a remainder term for long ramps.

```c
typedef struct { uint32_t c; uint32_t n; uint32_t c_min; } ramp_t;

/* Called from the step-timer ISR to compute the next inter-step delay. */
void ramp_accel_step(ramp_t *r)
{
    r->c = r->c - (2u * r->c) / (4u * r->n + 1u);
    r->n++;
    if (r->c < r->c_min) r->c = r->c_min;  /* c_min = f_t / f_step_max */
}
```

#### Microstepping

Drive the two coil currents with sine and cosine references:

$$i_A = I\cos\theta,\qquad i_B = I\sin\theta$$

Integrated drivers with current chopping (for example common stepper driver ICs) handle the current regulation and expose step/direction inputs, so the MCU only generates pulses.

#### Closed-Loop Stepping

Add an encoder and run FOC on the stepper (a two-phase machine with many pole pairs). The drive then behaves like a servo with high holding torque, avoids missed steps, and can reduce current at light load. Some drivers offer back-EMF-based load or stall detection as a cheaper option.

### Brushed DC and Hobby Servo Control

**Brushed DC with H-bridge**: PWM duty sets average voltage, a direction pin or complementary mode sets polarity. Add a current-sense loop (limit or regulate torque), then a velocity loop on top. Back-EMF is approximately proportional to speed, so voltage mode with speed feedforward works well.

**Hobby servos**: a 50 Hz pulse train with a pulse width of about 1-2 ms encodes the position command, and the servo's internal loop does the rest. The MCU only needs a timer channel generating a stable pulse width.

### Supervisory State Machine

The state machine owns what the power stage is allowed to do. It should be explicit, table-driven or switch-based, and must be the only code that enables PWM outputs.

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> Calibration: peripherals ready
    Calibration --> Ready: offsets valid
    Calibration --> Fault: offsets out of range
    Ready --> Align: enable command
    Align --> Startup: rotor aligned (incremental or sensorless)
    Align --> Run: absolute sensor valid
    Startup --> Run: handover complete
    Run --> Stopping: disable command
    Stopping --> Ready: speed below threshold, outputs off
    Ready --> Fault: fault detected
    Align --> Fault: fault detected
    Startup --> Fault: fault detected
    Run --> Fault: fault detected
    Fault --> Ready: fault cleared and acknowledged
```

```c
typedef enum {
    ST_INIT, ST_CALIB, ST_READY, ST_ALIGN, ST_STARTUP, ST_RUN, ST_STOPPING, ST_FAULT
} mc_state_t;

typedef struct {
    mc_state_t state;
    uint32_t   fault_flags;
    bool       enable_cmd, fault_ack;
} mc_ctx_t;

void mc_state_step(mc_ctx_t *m)           /* called at 1 kHz from main/timer */
{
    if (m->fault_flags && m->state != ST_FAULT) {
        pwm_disable();                     /* idempotent, safe outputs */
        m->state = ST_FAULT;
    }
    switch (m->state) {
    case ST_INIT:     if (drivers_ready())          m->state = ST_CALIB; break;
    case ST_CALIB:    if (calibrate_ok())           m->state = ST_READY;
                      else                          m->fault_flags |= FAULT_CALIB; break;
    case ST_READY:    if (m->enable_cmd)            { pwm_enable(); m->state = ST_ALIGN; } break;
    case ST_ALIGN:    if (align_done())             m->state = ST_RUN; break;
    case ST_RUN:      if (!m->enable_cmd)           m->state = ST_STOPPING; break;
    case ST_STOPPING: if (speed_below_threshold())  { pwm_disable(); m->state = ST_READY; } break;
    case ST_FAULT:    if (m->fault_ack && fault_cause_cleared()) { m->fault_flags = 0; m->state = ST_READY; } break;
    default: break;
    }
}
```

Design rules: faults are latched until explicitly acknowledged, the fault cause is recorded as a bit mask for diagnostics, and re-enable requires a fresh command edge, not a level.

### Protection and Functional Safety

| Fault | Detection | Typical response |
| --- | --- | --- |
| Hardware overcurrent | Comparator on shunt amplifier output wired to PWM break input | Outputs forced off by hardware, latched, then reported to firmware |
| Software overcurrent | ISR compares measured phase currents to a threshold | Disable PWM, set fault flag |
| DC-link overvoltage | ADC bus voltage, or comparator | Stop regenerating, engage brake chopper, or trip |
| DC-link undervoltage | ADC bus voltage | Limit current or trip |
| Overtemperature | NTC or on-chip sensor via ADC | Derate current, then trip |
| Stall / blocked rotor | Current high and speed low for a sustained time | Reduce current, then trip |
| Sensor fault | Illegal Hall state, quadrature error, observer-vs-sensor mismatch | Trip or fall back to degraded mode |
| Communication loss | Heartbeat or watchdog on commands | Controlled stop to a safe state |
| CPU overrun | ISR execution exceeds the period (detect through a timer or a flag) | Trip |
| Firmware hang | Independent hardware watchdog (window watchdog preferred) | Reset to safe output state |

**Regenerative energy**: when decelerating or lowering a vertical load, the motor returns energy to the DC link. Without a regenerative supply or a brake resistor, bus voltage rises. A bus-voltage controller can reduce regenerative torque, or a brake chopper dumps energy into a resistor when the bus crosses a threshold.

**Safe Torque Off (STO)**: a dual-channel hardware path that removes gate-drive power or disables the driver enable lines so no torque-producing current can flow, independent of the MCU. Related safety functions (for example Safe Stop 1, Safely Limited Speed) are defined in IEC 61800-5-2. Applicable general standards include IEC 61508, ISO 13849-1, and IEC 62061. Safety certification involves hardware architecture, diagnostic coverage, development process, and verification evidence. It is not achieved by firmware alone.

**Output safe state**: configure the PWM peripheral so that on reset, break, or clock failure, all switches are off (high-impedance gate drive). Pull-down resistors on gate-driver enable pins protect against floating MCU pins during reset.

### Parameter Identification and Autotuning

Motor datasheet values are often missing, imprecise, or temperature-dependent, so many drives identify parameters at commissioning.

| Parameter | Method |
| --- | --- |
| Phase resistance $R$ | Apply a DC voltage on the d-axis (rotor locked or aligned) and compute $R = V/I$ in steady state |
| Inductance $L_d, L_q$ | Inject voltage steps or high-frequency pulses and use $L \approx V\,\Delta t/\Delta I$, with the rotor locked at known angles for each axis |
| Flux linkage $\lambda_{pm}$ | Spin at known speed and measure back-EMF: $\lambda_{pm} = E/\omega_e$ |
| Pole pairs $p$ | Rotate through one mechanical revolution and count electrical cycles |
| Inertia $J$ | Apply a known torque step and measure acceleration: $J \approx K_t\,i_q/\alpha$ (friction neglected) |
| Encoder offset and direction | Align procedure with fixed $i_d$ |

After identification, compute current-loop gains from $R$ and $L$, velocity-loop gains from $J$ and $K_t$, and store the results in nonvolatile memory with a checksum and version tag. Warn the operator before running identification, because it causes the shaft to move.

Resistance rises with winding temperature, so temperature compensation or periodic re-identification can improve accuracy.

### Numerical Representation and Performance Optimization

#### Float vs Fixed-Point

- MCUs with a single-precision FPU (Cortex-M4F/M7/M33, C2000 with FPU) can run FOC in float with straightforward code.
- MCUs without an FPU commonly use fixed-point formats such as Q15 or Q31 (CMSIS-DSP, vendor libraries).

```c
typedef int16_t q15_t;

static inline q15_t q15_mul(q15_t a, q15_t b)
{
    int32_t p = ((int32_t)a * (int32_t)b) >> 15;
    return (q15_t)(p > 32767 ? 32767 : (p < -32768 ? -32768 : p));  /* saturate */
}
```

The Q15 representation of a real value $x \in [-1,1)$ is $x_{Q15} = \text{round}(x\cdot 2^{15})$.

#### Per-Unit Scaling

Normalize signals by base values to keep fixed-point ranges predictable:

$$i_{pu} = \frac{i}{I_{base}},\qquad v_{pu} = \frac{v}{V_{base}}$$

Choose $I_{base}$ as the ADC full-scale current and $V_{base}$ as $V_{dc,max}/\sqrt{3}$.

#### Performance Techniques

- Replace `sinf`/`cosf` with lookup tables with interpolation, or hardware trigonometric accelerators (for example CORDIC blocks on some MCU families).
- Avoid divisions inside the ISR: precompute reciprocals (such as $1/V_{dc}$) outside, or update them at a lower rate.
- Place hot code and data in zero-wait-state memory (tightly coupled RAM or the CPU's fast SRAM) where available.
- Use compiler intrinsics and DSP instructions (saturating arithmetic, multiply-accumulate).
- Keep ISR-local data in registers or on the stack, with small structures passed by pointer.
- Check generated assembly and measure ISR time after each optimization. Compilers and architectures differ.

### Vendor Peripheral Mapping

| Function | STM32 (example family usage) | TI C2000 | Microchip dsPIC33 | NXP |
| --- | --- | --- | --- | --- |
| Complementary PWM with dead-time | Advanced-control timer (TIM1/TIM8) | ePWM | MCPWM / high-resolution PWM | FlexPWM / eFlexPWM |
| ADC trigger from PWM | Timer TRGO to ADC injected group | ePWM SOC to ADC | PWM trigger to ADC | XBAR plus ADC trigger |
| Hardware fault shutdown | Break input (BKIN) | Trip-Zone | Fault inputs | Fault inputs |
| Encoder interface | Timer in encoder mode | eQEP | QEI | ENC / quad decoder |
| Math acceleration | CORDIC and FMAC on some families | TMU, CLA on some devices | DSP engine | Varies by device |

Naming, capabilities, and register-level behavior vary by device and silicon revision. Consult the reference manual and the manufacturer's motor control library for validated configurations.

**Reference ecosystems**: vendor motor control SDKs and workbenches (ST Motor Control SDK, TI C2000 Motor Control SDK, Microchip motor control suites), and open-source projects such as SimpleFOC, VESC, and ODrive, which illustrate production-oriented firmware structures.

### Communication and System Integration

#### CANopen CiA 402 Drive Profile

CiA 402 standardizes drive behavior over CAN (CANopen) and EtherCAT (CoE). Common objects:

| Index | Object |
| --- | --- |
| 0x6040 | Controlword |
| 0x6041 | Statusword |
| 0x6060 | Modes of operation |
| 0x6061 | Modes of operation display |
| 0x6064 | Position actual value |
| 0x606C | Velocity actual value |
| 0x6071 | Target torque |
| 0x607A | Target position |
| 0x60FF | Target velocity |

The profile's drive state machine runs through: Switch on Disabled, Ready to Switch On, Switched On, Operation Enabled, Quick Stop Active, Fault Reaction Active, and Fault. The supervisory state machine in firmware maps to these states, so the master can enable and disable the power stage using only the controlword.

Cyclic modes (cyclic synchronous position, velocity, and torque) receive a new setpoint every fieldbus cycle. The drive interpolates between setpoints to run its internal loops at a higher rate. EtherCAT cycle times of 125 µs-1 ms are commonly used for multi-axis systems, with distributed clocks synchronizing axes.

#### Robotics Middleware

- **ros2_control**: a hardware interface exposes command interfaces (position, velocity, effort) and state interfaces to controllers. A driver or plugin maps these to fieldbus objects or a serial protocol.
- **micro-ROS** can run on MCUs for lightweight ROS 2 participation, typically in a lower-priority task so it cannot disturb the control ISR.
- Always treat the host link as unreliable: implement a command timeout (heartbeat) that drives the axis to a defined safe state.

#### Command Interface Design

- Validate every received setpoint (range, rate, NaN checks) before it reaches the control loops.
- Rate-limit setpoint changes to avoid torque steps.
- Provide a "disable" command path with higher priority than motion commands.

### Concurrency and Parameter Update Patterns

Control parameters (gains, limits) are read in the ISR and written by communication code. Unsynchronized multi-word updates can produce a mixed old/new set that destabilizes a loop.

**Double-buffer with commit flag**

```c
typedef struct { float kp_d, ki_d, kp_q, ki_q, i_max; } mc_params_t;

static mc_params_t params_a, params_b;
static volatile mc_params_t *active = &params_a;   /* read by ISR */
static mc_params_t *staging = &params_b;           /* written by background */
static volatile bool commit_pending;

/* Background task */
void params_update(const mc_params_t *np)
{
    *staging = *np;
    commit_pending = true;
}

/* In ISR, at the start of the period */
static inline void params_swap_if_pending(void)
{
    if (commit_pending) {
        mc_params_t *old = (mc_params_t *)active;
        active  = staging;
        staging = old;
        commit_pending = false;
    }
}
```

This is a single-writer, single-reader pattern. Check atomicity of pointer writes on the target architecture and use memory barriers where the compiler or CPU may reorder. Apply parameter changes only when it is safe, for example when the state machine is not in Run, or smooth gain changes to avoid torque steps.

**Telemetry ring buffer**: the ISR writes samples into a lock-free circular buffer, and a lower-priority task or DMA drains it. At 20 kHz, five 4-byte variables generate $5\cdot4\cdot20000 = 400{,}000$ bytes/s, about 3.2 Mbit/s. That exceeds a 115200-baud UART, so decimate, trigger-capture short bursts, or use a high-speed link.

### Telemetry, Tooling, and Verification

#### Development and Test Levels

- **Model-in-the-loop (MIL)**: simulate the plant and controller in a modeling environment.
- **Software-in-the-loop (SIL)**: compile the actual controller code on a host against a simulated plant. Unit-test transforms, PI limits, and state machines on the host.
- **Processor-in-the-loop (PIL)**: run the controller on target hardware against a simulated plant.
- **Hardware-in-the-loop (HIL)**: emulate the motor and power stage electrically for fault testing.
- **Dynamometer testing**: measure real torque, speed, and efficiency under load.

Model-based code generation toolchains can produce controller C code from models, but verify numerical types, timing, and generated-code size on target.

#### Instrumentation

- Toggle a GPIO at ISR entry and exit to measure execution time and jitter.
- Measure ADC trigger timing relative to the PWM carrier on a scope.
- Log $i_d$, $i_q$, $v_d$, $v_q$, $\theta_e$, $\omega$, $V_{dc}$, and the fault flags.
- Capture a short high-rate burst around a trigger (for example a fault) rather than streaming continuously.

#### Bring-Up Sequence

1. **Power stage without motor**: low DC-link voltage with a current-limited supply. Verify gate signals, dead-time, and complementary behavior on a scope.
2. **Sensing**: verify ADC offsets, scaling, and bus voltage reading with known loads.
3. **Open-loop voltage rotation**: spin the motor at low speed with a fixed voltage vector to verify phase order and direction.
4. **Position sensor**: verify direction, pole pair count, and offset.
5. **Current loop**: lock the rotor and step $i_q^*$ and $i_d^*$, then check step response and tune.
6. **Velocity loop**: closed-loop speed steps with unloaded then loaded motor.
7. **Position loop and profiles**.
8. **Fault injection**: trip overcurrent, undervoltage, sensor disconnect, and communication loss deliberately and confirm the outputs go to the safe state.
9. **Thermal and endurance testing**.

### Common Pitfalls

- **Wrong sampling instant**: sampling during switching transitions injects spikes and angle-dependent errors.
- **Skewed phase current sampling**: non-simultaneous conversions corrupt the current vector.
- **Missing offset calibration or drift**: DC offset in $i_a, i_b$ produces torque ripple at the electrical frequency.
- **Sign and direction errors**: inverted phase order, encoder direction, or angle offset can turn FOC into positive feedback. Validate with low current first.
- **Integrator windup** during voltage saturation or current limiting.
- **Ignoring delay**: uncompensated computation and PWM delay degrade high-speed current tracking and may destabilize the loop.
- **Blocking operations in the ISR**: logging, flash writes, and unbounded loops cause missed deadlines.
- **Unprotected shared data**: torn reads of multi-word parameters.
- **Single-point reliance on firmware for protection**: hardware overcurrent and watchdog paths are required.
- **Bus voltage ripple** not compensated in the modulator.
- **Floating gate driver inputs at reset**: can briefly turn on switches.
- **Thermal and parameter drift**: resistance, magnet flux, and inductance change with temperature and saturation.
- **Overloading the CPU with telemetry** at high rates.
- **Mixing transform conventions** (amplitude-invariant vs power-invariant) between torque equations, gains, and limits.

### Worked Example: Complete Current-Loop ISR

```c
#define TS               (1.0f / 20000.0f)
#define SQRT3_INV        0.57735026919f

typedef struct {
    /* calibration and scaling */
    float off_a, off_b, adc_to_amp;
    /* motor parameters */
    float ld, lq, lambda_pm;
    /* limits */
    float i_trip, mod_limit;          /* mod_limit e.g. 0.95 */
    /* measured */
    float vdc, omega_e;
    /* references */
    float id_ref, iq_ref;
    /* controllers */
    pi_t  pi_d, pi_q;
    uint16_t decim;
} foc_t;

extern foc_t g;

void current_loop_isr(void)           /* triggered by ADC end-of-conversion at PWM center */
{
    DEBUG_PIN_HIGH();
    params_swap_if_pending();

    /* 1. Sample and scale phase currents */
    float ia = ((int32_t)adc_raw_a() - g.off_a) * g.adc_to_amp;
    float ib = ((int32_t)adc_raw_b() - g.off_b) * g.adc_to_amp;
    abc_t i_abc = { ia, ib, -ia - ib };

    /* 2. Software overcurrent check (hardware break operates independently) */
    if (fabsf(i_abc.a) > g.i_trip || fabsf(i_abc.b) > g.i_trip || fabsf(i_abc.c) > g.i_trip) {
        pwm_disable();
        fault_raise(FAULT_OVERCURRENT);
        DEBUG_PIN_LOW();
        return;
    }

    /* 3. Angle at the sampling instant and compensated angle for the output */
    float theta_meas = sensor_theta_e();                         /* electrical angle */
    float theta_out  = wrap_pi(theta_meas + 1.5f * g.omega_e * TS);
    float sm, cm, so, co;
    sincosf(theta_meas, &sm, &cm);
    sincosf(theta_out,  &so, &co);

    /* 4. Transforms: measurement frame */
    ab_t i_ab; dq_t i_dq;
    clarke(&i_abc, &i_ab);
    park(&i_ab, sm, cm, &i_dq);

    /* 5. Current PI plus decoupling feedforward */
    float vd = pi_run(&g.pi_d, g.id_ref, i_dq.d, TS) - g.omega_e * g.lq * i_dq.q;
    float vq = pi_run(&g.pi_q, g.iq_ref, i_dq.q, TS)
             + g.omega_e * (g.ld * i_dq.d + g.lambda_pm);

    /* 6. Voltage vector limiting */
    float vmax  = g.vdc * SQRT3_INV * g.mod_limit;
    float vmag2 = vd * vd + vq * vq;
    if (vmag2 > vmax * vmax) {
        float k = vmax / sqrtf(vmag2);
        vd *= k; vq *= k;
        /* optionally notify PI blocks so integrators stop winding up */
    }

    /* 7. Inverse Park and modulation */
    dq_t v_dq = { vd, vq };
    ab_t v_ab;
    inv_park(&v_dq, so, co, &v_ab);

    float duty[3];
    svm_minmax(&v_ab, 1.0f / g.vdc, duty);
    pwm_set_duty(duty);               /* writes shadow compare registers */

    /* 8. Run slower loops by decimation */
    current_isr_tail();

    DEBUG_PIN_LOW();
}
```

This example assumes float arithmetic with a hardware FPU, a separately maintained electrical-speed estimate `omega_e`, and a `pwm_set_duty` that writes preloaded compare registers. Real implementations add bus-voltage filtering, temperature derating, state machine gating of the references, and telemetry capture.

### Conclusion

Motor control firmware combines control theory, power electronics, and embedded real-time engineering. A robust design synchronizes sampling to the PWM carrier, executes a deterministic current loop, nests slower velocity and position loops, protects the power stage with hardware-backed fault paths, and separates real-time control from background communication. The architecture patterns here (layered timing domains, an explicit supervisory state machine, double-buffered parameter updates, and staged bring-up) apply across MCU families and motor types, while peripheral details and timing numbers must be verified against the target hardware.

**Related Topics**

- Field weakening and MTPA strategies in detail
- Sliding mode, flux, and high-frequency injection observers
- Disturbance observers and repetitive control for torque ripple suppression
- Dead-time compensation and nonlinear inverter modeling
- Single-shunt current reconstruction algorithms
- EtherCAT slave stack integration and distributed clock synchronization
- CiA 402 drive profile implementation
- ros2_control hardware interface design for custom drives
- Functional safety implementation: STO, SS1, SLS, diagnostics, and certification
- Multi-axis synchronization and interleaved ADC scheduling on a single MCU
- Gear backlash, compliance, and joint-level impedance control
- Model-based design and automatic code generation for motor controllers
- Thermal modeling and current derating
- Bootloaders and safe firmware update for motor drives