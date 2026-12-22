## Stepper and Servo Motors


### Introduction and Role in CPS and Industry 4.0

Stepper motors and servo motors are the two workhorse actuators for precise motion in Cyber-Physical Systems (CPS). Both position a load accurately, but they differ in how they achieve it.

- **Stepper motors** are multi-pole synchronous machines designed to move in discrete angular increments. Typically they run open loop: the controller counts step pulses and assumes the rotor followed each one.
- **Servo motors** are not a single motor type but a closed-loop system. A servo combines a motor (most often a permanent magnet synchronous or brushless DC machine), a feedback sensor (encoder or resolver), and a servo drive running cascaded current, velocity, and position control loops.

In Industry 4.0 plants, steppers appear in 3D printers, laboratory automation, small pick-and-place axes, camera and optical positioners, and valve actuators. Servos appear in robot joints, CNC feed axes, packaging and converting machines, semiconductor handling, and high-dynamic assembly. Both are increasingly networked: drives expose position, torque, temperature, and diagnostic data over industrial Ethernet for monitoring and analytics.

**Key Points**

- A stepper is a motor type. A servo is a closed-loop control architecture that can use several motor types.
- Open-loop steppers are economical and simple but can lose steps silently under overload.
- Servos deliver higher speed, higher dynamic torque, and verified position at the cost of drive complexity and tuning effort.
- Hybrid technologies (closed-loop steppers, integrated servo motors) occupy the middle ground.

```mermaid
flowchart TD
    A["Precision motion requirement"] --> B{"Feedback used?"}
    B -->|"Open loop, pulse counting"| C["Stepper motor and stepper driver"]
    B -->|"Closed loop"| D{"Motor and drive type"}
    D --> E["Servo: PMSM or BLDC with encoder"]
    D --> F["Closed-loop stepper: stepper with encoder"]
    D --> G["DC brushed servo"]
    C --> H["Position = step count x step angle"]
    E --> I["Cascaded current, velocity, position loops"]
    F --> J["Step-loss correction and current adaptation"]
    G --> I
```

---

### Stepper Motors

#### Operating Principle

A stepper motor has multiple stator phases (commonly two) and a rotor with many teeth or poles. Energizing the phases in sequence moves the stator field in discrete steps, and the rotor aligns with the field by minimizing magnetic reluctance or by attracting permanent-magnet poles. Each change of the energizing pattern moves the rotor by one **step angle**.

#### Types

| Type | Rotor | Characteristics | Typical Use |
| --- | --- | --- | --- |
| Variable reluctance (VR) | Toothed soft iron, no magnet | Low holding torque, no detent torque when unpowered, coarse or fine steps; now uncommon | Legacy instruments |
| Permanent magnet (PM, canstack) | Permanent magnet, claw-pole stator | Low cost, coarse step (often 7.5° to 15°), modest torque | Appliances, simple indexing |
| Hybrid stepping motor (HSM) | Permanent magnet with toothed rotor sections | Fine step (1.8° or 0.9° typical), high torque density, dominant industrial type | 3D printers, CNC, automation axes |

Hybrid steppers dominate industrial use, so the remainder of this section focuses on them.

#### Step Angle and Resolution

For a hybrid stepper with $N_r$ rotor teeth and $m$ phases, full-step operation gives:

$$\theta_{step} = \frac{360°}{N_r \cdot 2m} \quad (\text{for a two-phase hybrid, } m = 2)$$

A common two-phase hybrid has 50 rotor teeth:

$$\theta_{step} = \frac{360°}{50 \times 4} = 1.8°$$

That corresponds to 200 full steps per revolution. Positioning resolution is then set by step angle and microstepping factor:

$$\text{steps per revolution} = \frac{360°}{\theta_{step}} \times \mu$$

where $\mu$ is the microstepping divisor.

#### Winding Configurations

- **Unipolar:** center-tapped windings, current flows in one direction through each half. Simple drive, lower torque utilization of the copper.
- **Bipolar:** single winding per phase, current direction reversed by an H-bridge. Better torque per size, and standard in modern drivers.
- **Series versus parallel connection** of 8-lead motors: series gives higher inductance and torque at low speed, parallel gives lower inductance and better high-speed performance at a higher current requirement.

#### Drive Modes

| Mode | Description | Trade-off |
| --- | --- | --- |
| Wave drive | One phase at a time | Lowest torque, rarely used |
| Full step (two phases on) | Both phases energized each step | Highest torque per step, most resonance |
| Half step | Alternates one and two phases | Doubles resolution, slight torque variation |
| Microstepping | Phase currents follow sine and cosine profiles | Smoother motion, lower resonance, finer positioning |

In microstepping, the phase currents approximate:

$$i_A = I_{pk}\cos\theta_e \qquad i_B = I_{pk}\sin\theta_e$$

where $\theta_e$ is the electrical angle and increments in $1/\mu$ portions of a full step. Current quantization limits real resolution, and incremental torque per microstep falls with finer divisions, so very high microstepping factors improve smoothness more than absolute accuracy. Practical accuracy also depends on motor construction, detent torque, and load.

#### Torque Characteristics

**Holding torque** is the torque a powered motor resists at standstill. **Detent torque** is the residual torque from the permanent magnet in an unpowered motor. **Pull-in torque** is the maximum load torque under which the motor can start and stop synchronously at a given step rate without ramping. **Pull-out torque** is the maximum torque the motor can sustain while running at a given step rate, and it falls with speed.

The torque falls with speed mainly because winding inductance limits how fast current can rise in each phase. The electrical time constant is:

$$\tau_e = \frac{L}{R}$$

The back-EMF of the rotating motor also opposes the supply voltage and reduces current at higher speeds. Torque for a two-phase hybrid stepper at small displacement approximates:

$$T \approx T_h \sin\left(N_r\,\theta_{err}\right)$$

where $T_h$ is the holding torque, $N_r$ is the rotor tooth count, and $\theta_{err}$ is the mechanical angle error between the rotor and the commanded field position. Stable equilibrium exists at zero error, and the torque is maximum when the error equals one quarter of the tooth pitch, which equals one full step of the 1.8° motor (the electrical angle error is 90°). Loads exceeding $T_h$ therefore push the rotor over the peak and into the next equilibrium, and steps are lost.

#### Step Loss, Resonance, and Mitigation

- **Step loss:** occurs when load torque (including acceleration torque) exceeds available pull-out torque, or when acceleration is too aggressive. In an open-loop system, the controller has no way to detect it.
- **Mid-band resonance:** the rotor behaves as a mass on a magnetic spring. At certain step rates (commonly in the low to middle speed range, typically around a few hundred full steps per second, depending on motor and load), the oscillation can cause loss of torque or stall. Mitigations include microstepping, mechanical dampers, adjusting the drive current, and avoiding the resonant speed range through acceleration profiles.
- **Acceleration ramps:** trapezoidal or S-curve velocity profiles respect the available torque at each speed.

#### Driver Electronics

- **Chopper (constant current) drive:** a high supply voltage is applied and the current is regulated by PWM chopping around a current setpoint. This overcomes the $L/R$ limit and raises high-speed torque, compared with a simple resistor-limited voltage drive.
- **Decay modes:** slow, fast, and mixed decay control how current falls in the winding and affect ripple and high-speed accuracy.
- **Step/direction interface:** the typical control interface takes one pulse per (micro)step and a direction level. Pulse rate sets speed, and pulse count sets position.
- **Smart stepper drivers:** integrate features such as stall detection via back-EMF measurement, automatic current reduction at standstill, and silent operation modes. Availability varies with device and firmware.
- **Supply considerations:** the supply voltage should be well above the rated motor voltage for chopper drives. The driver current limit is set from motor nameplate current, and thermal limits apply.

**Key Points**

- Set the driver current from the motor rating and verify temperature. Running steppers hot is a common cause of premature failure and thermal drift.
- Reduce current at idle to cut heating, at the cost of reduced holding torque.
- Do not hot-plug motors to an energized driver. The resulting inductive voltage spikes can damage the output stage.

**Example**

A linear stage uses a 1.8° hybrid stepper with 16× microstepping driving a lead screw with a 5 mm lead.

- Steps per revolution: $200 \times 16 = 3200$
- Linear travel per microstep: $5\ \text{mm} / 3200 = 1.5625\ \mu\text{m}$
- Commanded speed of 50 mm/s: revolutions per second $= 50/5 = 10$ rev/s, so the step pulse rate is $10 \times 3200 = 32000$ pulses/s (32 kHz)
- Full-step rate equivalent: $10 \times 200 = 2000$ full steps per second (600 rpm)

**Output**

The controller must generate 32 kHz step pulses for 50 mm/s. At 600 rpm, many hybrid steppers have already lost a substantial fraction of their low-speed torque, so verifying the pull-out torque at that speed on the manufacturer's curve is required. The 1.5625 µm microstep is a command resolution. Actual positioning accuracy is typically far coarser because of motor step accuracy (commonly specified around ±5% of a full step), lead screw error, backlash, and compliance.

---

### Servo Motors and Servo Systems

#### What Constitutes a Servo System

A servo system is a closed-loop motion control arrangement that continuously compares a commanded quantity (position, velocity, or torque) with a measured value and corrects the difference. Its elements are:

1. **Motor:** most commonly a three-phase permanent magnet synchronous motor (PMSM) or brushless DC motor, occasionally a brushed DC or induction motor for specific applications.
2. **Feedback device:** encoder (incremental or absolute), resolver, or Hall sensors combined with encoder signals.
3. **Servo drive (amplifier):** power electronics with current, velocity, and position control loops.
4. **Motion controller or PLC:** generates trajectories and coordinates axes, often over a fieldbus.

#### Servo Motor Characteristics

- **High torque density and peak torque:** servo motors can deliver peak torque several times their continuous rating for short durations, enabling high acceleration.
- **Low rotor inertia options:** servo motors are available in low-, medium-, and high-inertia series to match load inertia.
- **Full torque at speed:** PMSM servos maintain torque up to rated speed, unlike steppers whose torque falls off rapidly.
- **Smooth torque:** sinusoidal commutation with field-oriented control provides low torque ripple.
- **Thermal rating:** continuous torque is limited by winding temperature. Peak torque is limited by the drive current rating and magnet demagnetization.

**Key Points**

- Servo systems verify position, so disturbances are corrected rather than accumulated.
- The servo is only as good as its feedback resolution, bandwidth, and mechanical stiffness.
- Drive tuning must be matched to the load inertia and mechanical resonances.

#### Electromechanical Model of the PMSM Servo Motor

In the rotor (d-q) reference frame, for a surface-mounted machine:

$$v_q = R\,i_q + L\frac{di_q}{dt} + \omega_e L\,i_d + \omega_e\lambda_m$$



$$v_d = R\,i_d + L\frac{di_d}{dt} - \omega_e L\,i_q$$



$$T_e = \frac{3}{2}\,p\,\lambda_m\,i_q$$



$$J\frac{d\omega_m}{dt} = T_e - B\,\omega_m - T_L$$

where $R$ is stator resistance, $L$ is the d-q inductance (equal in a surface-mounted machine), $\omega_e = p\,\omega_m$ is electrical speed, $\lambda_m$ is the permanent magnet flux linkage, $p$ is pole pairs, $J$ is total inertia, and $T_L$ is load torque. The direct-axis current $i_d$ is commonly held at zero for maximum torque per ampere below base speed.

The mechanical plant seen by the velocity loop is approximately a first-order system driven by torque when friction is small:

$$\frac{\Omega(s)}{T_e(s)} \approx \frac{1}{J s + B}$$

#### Cascaded Control Architecture

A typical servo drive nests three loops, with bandwidth separation of roughly a factor of 3 to 10 or more between successive loops:

1. **Current (torque) loop:** innermost, highest bandwidth (often in the kHz range), regulates $i_d$ and $i_q$ with PI controllers and protects the machine from overcurrent.
2. **Velocity loop:** middle, typically a PI controller, produces the $i_q$ (torque) reference.
3. **Position loop:** outermost, often a proportional controller with velocity and acceleration feedforward, produces the velocity reference.

The velocity loop is often PI, with the form:

$$C_v(s) = K_{pv}\left(1 + \frac{1}{T_{iv}\,s}\right)$$

and the position loop can be a simple proportional gain:

$$\omega_{ref} = K_{pp}\,(\theta_{ref} - \theta_{meas}) + \omega_{ff}$$

For a rigid load with a well-tuned inner loop, the closed-loop position response behaves approximately like a first-order lag with time constant $1/K_{pp}$. The **following error** during constant-velocity motion, in the absence of velocity feedforward, is approximately:

$$e_{ss} \approx \frac{\omega_{cmd}}{K_{pp}}$$

Velocity feedforward reduces this error, and acceleration feedforward reduces error during acceleration. Practical results depend on model accuracy and on the mechanical system.

```mermaid
flowchart LR
    A["Trajectory generator"] --> B["Position controller P plus feedforward"]
    B -->|"velocity reference"| C["Velocity controller PI"]
    C -->|"iq reference"| D["Current controllers id and iq"]
    D --> E["Inverse Park and PWM"]
    E --> F["Three-phase inverter"]
    F --> G["Servo motor"]
    G --> H["Encoder or resolver"]
    F --> I["Phase current sensing"]
    I --> D
    H -->|"position"| B
    H -->|"speed estimate"| C
    H -->|"electrical angle"| D
```

#### Feedback Devices

| Device | Principle | Characteristics |
| --- | --- | --- |
| Incremental optical encoder | Counts A/B quadrature pulses, index pulse for reference | High resolution, needs homing after power-up |
| Absolute encoder (single-turn or multi-turn) | Unique code per position | Retains position at power-up; multi-turn variants use batteries, gears, or energy-harvesting |
| Resolver | Rotary transformer with sine and cosine outputs | Very rugged, tolerant of heat, shock, and contamination; needs resolver-to-digital conversion |
| Magnetic encoder | Hall or magnetoresistive sensing of a magnet | Compact and robust, typically lower accuracy than optical |
| Hall sensors | Three coarse position signals | Commutation only, not precision positioning |
| Linear scales | Direct measurement at the load | Eliminates transmission errors in the loop; used in high-precision axes |

Quadrature decoding yields four counts per encoder line, so counts per revolution $= 4 \times$ lines per revolution. Digital serial protocols (such as EnDat, BiSS, and Hiperface) transmit absolute position with high resolution and diagnostics. Protocol availability depends on the drive vendor.

#### Tuning Procedure

A commonly used order is to tune from the inside out:

1. Verify motor parameters, feedback polarity, and commutation angle (encoder offset alignment for PMSM).
2. Set the current loop. Many drives calculate gains automatically from the motor resistance and inductance.
3. Estimate total inertia (auto-tune routines apply a torque profile and measure acceleration).
4. Tune the velocity loop. Increase proportional gain until the response is fast but not oscillatory, then add integral action.
5. Tune the position loop. Increase the proportional gain until overshoot or resonance appears, then back off.
6. Add feedforward and notch filters as needed for mechanical resonances.
7. Verify performance across the full load and speed range, including thermal conditions.

Increasing gains excites mechanical resonances in couplings, belts, and structures. **Notch filters** and **low-pass filters** in the torque command path attenuate these frequencies, at the cost of phase lag.

**Example**

A servo axis has a total inertia $J = 4\times10^{-4}\ \text{kg·m}^2$, torque constant $K_t = 0.6\ \text{N·m/A}$, and a move requires acceleration from rest to 3000 rpm in 50 ms with a constant acceleration profile, and negligible friction and load torque.

- Final speed: $\omega = 3000 \times 2\pi/60 = 314.16$ rad/s
- Acceleration: $\alpha = 314.16/0.05 = 6283$ rad/s²
- Required acceleration torque: $T = J\alpha = 4\times10^{-4} \times 6283 = 2.51$ N·m
- Required current: $I = T/K_t = 2.51/0.6 \approx 4.19$ A (this is a torque-producing ($q$-axis) current, and in the units appropriate to the torque constant definition used by the manufacturer)

**Output**

The motor and drive must supply about 2.5 N·m and 4.2 A of torque-producing current for the 50 ms acceleration. This is compared against the peak torque and peak current ratings, and the duty cycle is used to compute RMS torque against the continuous rating.

#### Inertia Matching

For a motor with rotor inertia $J_m$ driving a load of inertia $J_L$ through a transmission of ratio $N$ (motor turns per load turn), the reflected load inertia is:

$$J_{L,refl} = \frac{J_L}{N^2}$$

The ratio $J_{L,refl}/J_m$ affects controllability and responsiveness. A ratio near 1 maximizes power transfer for acceleration, but many applications operate acceptably at higher ratios (often several times, and for well-damped, stiff mechanisms even higher), with lower bandwidth and greater sensitivity to compliance. Recommended limits are vendor specific and depend on required dynamics.

The gear ratio that maximizes load acceleration for a given motor, with no load torque, is:

$$N_{opt} = \sqrt{\frac{J_L}{J_m}}$$

#### Mechanical Transmission Considerations

- **Backlash** in gearboxes introduces dead zones and limit cycles. Low-backlash planetary, harmonic (strain-wave), and cycloidal reducers are common in servo axes.
- **Compliance** (finite torsional stiffness) in couplings, shafts, and belts creates resonances. The resonant frequency is approximately $f = \frac{1}{2\pi}\sqrt{k/J_{eq}}$, where $k$ is the torsional stiffness and $J_{eq}$ is an equivalent inertia.
- **Direct drive** eliminates the transmission, at the cost of higher motor torque requirements.
- **Screw, belt, and rack-and-pinion** mechanisms convert rotation to linear motion, and each has a characteristic stiffness, backlash, and efficiency.

---

### Stepper versus Servo Comparison

| Criterion | Stepper (Open Loop) | Servo |
| --- | --- | --- |
| Control | Open loop, pulse counting | Closed loop, cascaded PID-type |
| Position verification | None (unless encoder added) | Continuous via feedback |
| Torque vs speed | High at low speed, falls rapidly | Near-constant up to rated speed |
| Typical speed range | Low to medium (commonly up to a few hundred to around 1000 rpm for useful torque) | Up to several thousand rpm |
| Peak torque | Limited to about holding torque | Several times continuous torque for short periods |
| Efficiency | Low (full current regardless of load in basic drives) | Higher (current follows load) |
| Heat at standstill | Significant at full holding current | Low when no torque needed |
| Vibration and noise | Resonance and audible noise possible | Smooth, quiet with good tuning |
| Tuning effort | Minimal | Requires tuning |
| Cost | Low | Higher |
| Failure behavior on overload | Step loss without warning | Following error fault or alarm |
| Typical applications | Low-cost positioning, fixed loads | High dynamics, varying loads |

Performance values are typical ranges and vary widely with motor size, drive, and application.

#### Closed-Loop Steppers

Closed-loop steppers add an encoder to a stepper motor and use the feedback in one of several ways:

- **Step-loss detection and correction:** the drive compares commanded and actual position and flags or corrects the error.
- **Current adaptation:** the drive reduces current when the load is light, which lowers heat and noise, and increases current when the load rises.
- **Field-oriented control of the stepper:** some drives apply servo-style FOC to the two-phase hybrid stepper, treating it as a high-pole-count synchronous machine, which improves torque utilization and smoothness.

These drives narrow the gap between open-loop steppers and servos for moderate-performance applications. Specific capabilities vary by manufacturer.

#### Selection Guidance

| Requirement | Suggested Direction |
| --- | --- |
| Low cost, light and predictable load, low speed | Open-loop stepper |
| Moderate cost, occasional overload possible | Closed-loop stepper |
| High speed, high dynamics, varying load | Servo |
| Continuous duty at high torque and speed | Servo |
| Need to confirm position for safety or quality | Servo or closed-loop stepper with feedback |
| Silent or vibration-sensitive application | Servo, or microstepped stepper with mechanical damping |

---

### Motion Profiles and Trajectory Planning

Both stepper and servo systems follow a trajectory generated by the motion controller. Common profile shapes:

- **Trapezoidal velocity profile:** constant acceleration, constant velocity, constant deceleration. Acceleration changes abruptly, so jerk is infinite at the profile corners.
- **S-curve profile:** limits jerk, which reduces vibration excitation and mechanical stress.
- **Polynomial and spline profiles:** smooth multi-axis paths (cubic, quintic).

For a symmetric trapezoidal move covering distance $D$ with maximum velocity $v_{max}$ and acceleration $a$, and assuming $v_{max}$ is reached:

$$t_a = \frac{v_{max}}{a} \qquad d_a = \frac{v_{max}^2}{2a} \qquad t_{cruise} = \frac{D - 2 d_a}{v_{max}} \qquad t_{total} = 2 t_a + t_{cruise}$$

If $D < 2 d_a$, the profile is triangular and the peak velocity is $\sqrt{a D}$.

**Example**

A stage must travel 100 mm with $v_{max} = 200$ mm/s and $a = 1000$ mm/s².

- $t_a = 200/1000 = 0.2$ s
- $d_a = 200^2/(2 \times 1000) = 20$ mm
- $t_{cruise} = (100 - 40)/200 = 0.3$ s
- $t_{total} = 0.4 + 0.3 = 0.7$ s

**Output**

The move takes 0.7 s, and the peak acceleration determines the torque demand. For a stepper, the required acceleration torque at the top speed must fit within the pull-out torque curve, which is why acceleration ramps are limited.

---

### Implementation Examples

#### Step Pulse Generation with a Trapezoidal Ramp (Python)

This script computes the step timing for a stepper move using a constant-acceleration ramp, and reports the start and cruise intervals.

```python
import math

def trapezoid_step_delays(total_steps, v_max, accel, v_start=0.0):
    """Return a list of inter-step delays (seconds) for a trapezoidal profile.

    total_steps: number of steps in the move
    v_max:       cruise speed in steps/s
    accel:       acceleration in steps/s^2
    v_start:     initial speed in steps/s (0 gives infinite first delay)
    """
    v_min = max(v_start, math.sqrt(2.0 * accel))  # avoid a zero-speed first step
    steps_to_cruise = int((v_max**2 - v_min**2) / (2.0 * accel))
    if 2 * steps_to_cruise > total_steps:
        steps_to_cruise = total_steps // 2        # triangular profile

    delays = []
    for n in range(total_steps):
        if n < steps_to_cruise:                     # accelerating
            v = math.sqrt(v_min**2 + 2.0 * accel * n)
        elif n >= total_steps - steps_to_cruise:   # decelerating
            k = total_steps - n - 1
            v = math.sqrt(v_min**2 + 2.0 * accel * k)
        else:                                       # cruising
            v = v_max
        v = min(v, v_max)
        delays.append(1.0 / v)
    return delays

delays = trapezoid_step_delays(total_steps=3200, v_max=16000, accel=80000)
print(f"Steps:               {len(delays)}")
print(f"First delay:         {delays[0] * 1e6:.1f} us")
print(f"Cruise delay:        {min(delays) * 1e6:.1f} us")
print(f"Approx. move time:   {sum(delays):.3f} s")
```

**Output**

The script prints the step count (3200), a first delay of a few hundred microseconds at the lowest speed, a cruise delay of 62.5 µs at 16 kHz, and an approximate move time. On a real microcontroller, timer hardware (compare-match or DMA-driven pulse trains) generates the pulses, since software delays cannot provide jitter-free timing at high rates.

#### Microstep Current Table Generation (Python)

```python
import math

def microstep_table(microsteps_per_step=16, i_peak=1.0):
    """Return (iA, iB) current pairs for one electrical cycle (4 full steps)."""
    total = 4 * microsteps_per_step
    table = []
    for k in range(total):
        theta = 2.0 * math.pi * k / total
        table.append((i_peak * math.cos(theta), i_peak * math.sin(theta)))
    return table

tbl = microstep_table(16, 1.0)
for k in (0, 16, 32, 48):
    a, b = tbl[k]
    print(f"index {k:>2}: iA = {a:+.3f}, iB = {b:+.3f}")
```

The table indexes one electrical cycle, where every $1/\mu$ of a full step advances the index by one. Real drivers implement this in hardware and quantize the currents with a DAC or PWM reference, and some use non-sinusoidal shaping to compensate for motor-specific torque nonlinearity.

#### Discrete PI Velocity Loop with Feedforward (C)

```c
typedef struct {
    float kp, ki;          /* velocity loop gains */
    float integ;           /* integrator state */
    float iq_max;          /* torque (current) limit */
    float kff_acc;         /* acceleration feedforward, J / Kt */
} vel_ctrl_t;

/* Called at the velocity loop rate (for example 4 kHz).
   Returns the iq reference in amperes. */
float velocity_step(vel_ctrl_t *c,
                    float w_ref, float w_meas, float a_ref, float dt)
{
    float err = w_ref - w_meas;
    float integ_candidate = c->integ + c->ki * err * dt;
    float u = c->kp * err + integ_candidate + c->kff_acc * a_ref;

    if (u > c->iq_max) {
        u = c->iq_max;                /* saturated: hold the integrator */
    } else if (u < -c->iq_max) {
        u = -c->iq_max;
    } else {
        c->integ = integ_candidate;
    }
    return u;
}
```

The acceleration feedforward gain is $J/K_t$ in matching units, which directly supplies the current needed to accelerate the inertia and leaves the feedback to correct disturbances and model error.

#### Quadrature Encoder Decoding (C)

```c
#include <stdint.h>

/* State-table decoder for A/B quadrature.
   Index = (prev_AB << 2) | curr_AB. Entries are -1, 0, or +1. */
static const int8_t QEM[16] = {
     0, +1, -1,  0,
    -1,  0,  0, +1,
    +1,  0,  0, -1,
     0, -1, +1,  0
};

typedef struct { uint8_t prev; int32_t count; } quad_t;

void quad_update(quad_t *q, uint8_t a, uint8_t b)
{
    uint8_t curr = (uint8_t)((a << 1) | b);
    q->count += QEM[(q->prev << 2) | curr];
    q->prev = curr;
}
```

Entries of zero cover both "no change" and invalid double-transitions, which indicate missed edges, so production code normally flags them. In practice, most microcontrollers provide a hardware quadrature decoder peripheral that is preferable to software decoding at high speeds.

---

### Protection, Safety, and Reliability

**Stepper-specific considerations**

- Overtemperature from sustained full current. Reduce standstill current and provide heat sinking.
- Stall and step loss: use stall detection, feedback, or conservative torque margins.
- Supply overvoltage from back-EMF during deceleration with some drivers.
- Connector and cable failures: a disconnected phase causes missed steps and abnormal noise.

**Servo-specific considerations**

- **Following error limit:** the drive or controller faults when the position error exceeds a threshold, protecting against runaway and collision.
- **Overcurrent and overload:** thermal models (I²t) limit peak and continuous current.
- **Regenerative energy:** fast deceleration returns energy to the DC bus, so a brake resistor or regenerative front end is required.
- **Holding brake:** vertical axes commonly use a spring-applied, electrically released brake to prevent falling when power is removed. Brakes are holding devices, and they should not be used for repeated dynamic braking because of wear.
- **Feedback loss:** loss or corruption of the encoder signal can cause uncontrolled motion, so drives monitor signal quality and fault on invalid feedback.

**Functional safety.** Servo drives commonly include Safe Torque Off (STO), and often Safe Stop 1 (SS1), Safely Limited Speed (SLS), and Safe Direction, as defined in IEC 61800-5-2. The required performance level or safety integrity level follows from a risk assessment per ISO 13849-1 or IEC 62061, and the achieved level depends on the complete safety function, not only the drive.

**Electrical installation.** Shielded motor and feedback cables, correct grounding, and separation of power and signal cabling reduce noise-related faults. Cable length limits depend on the drive and feedback interface.

---

### Industry 4.0 Integration

**Communication and profiles**

- Servo drives commonly use EtherCAT, PROFINET IRT, SERCOS III, Ethernet POWERLINK, or CANopen for deterministic motion control, and Modbus or EtherNet/IP in general automation.
- The **CiA 402** drive profile (used with CANopen and EtherCAT CoE) and **PROFIdrive** standardize operating modes such as Profile Position, Profile Velocity, Homing, and Cyclic Synchronous Position, Velocity, and Torque modes. In cyclic synchronous modes, a central controller closes the position loop at a fixed cycle time (for example 125 µs to 1 ms) and sends setpoints to the drives.
- **IO-Link** and integrated motor-driver packages (with step/direction or fieldbus interfaces) simplify decentralized small-axis installations.
- **Distributed clocks** (EtherCAT) and time-sensitive networking (TSN) align sampling and actuation across axes to sub-microsecond levels in suitable systems. Achievable synchronization depends on network design.
- **PLCopen Motion Control** function blocks (such as move-absolute, move-velocity, and gear-in) provide vendor-neutral programming abstractions.

**Condition monitoring and predictive maintenance**

- Current and torque trends at constant trajectory can indicate rising friction, bearing wear, or lubrication problems.
- Following-error statistics and vibration signatures can reveal backlash growth, loose couplings, and belt wear.
- Drive and motor temperature history supports derating and thermal-life estimates.
- Encoder diagnostics (signal amplitude, error counters) reveal contamination or degradation.
- Edge analytics preprocess high-rate data, and summary metrics go to MES or cloud platforms. Thresholds and model accuracy require tuning per application and may vary.

**Digital twin and commissioning.** The PMSM and inertia models above form the basis for a digital twin used to test motion profiles and tune controllers in simulation before deployment. Parameter identification from measured current and speed data keeps the twin aligned with the physical axis as it ages.

**Typical applications**

- Steppers: desktop 3D printers, laboratory pipetting and sample handling, microscopy stages, valve and damper positioning, printers and plotters, low-cost linear actuators.
- Servos: industrial robot joints and delta robots, CNC machine axes, packaging and labeling machines, pick-and-place, semiconductor wafer handling, web and converting lines, electronic gearing and cam applications.

---

### Troubleshooting Guide

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Stepper vibrates but does not rotate | Wrong coil pairing, open phase, or excessive start speed | Identify coil pairs by resistance, check wiring continuity, lower start speed |
| Stepper loses steps at speed | Insufficient pull-out torque, supply voltage too low, too-rapid acceleration | Check the torque-speed curve, raise supply voltage, lengthen ramp |
| Stepper stalls at a specific speed | Mid-band resonance | Change microstepping, add damping, shift the acceleration profile past the resonant speed |
| Stepper overheats | Current set too high, continuous holding current | Set current to rating, enable idle-current reduction |
| Stepper position drifts over time | Accumulated step loss or mechanical slip | Add a home switch or encoder, verify mechanical coupling |
| Servo oscillates or hums | Gains too high, resonance excited | Reduce velocity loop gain, apply a notch filter |
| Servo following error fault | Acceleration too high, torque limit, mechanical jam | Check trajectory demands, torque limit, and mechanics |
| Servo runs away at enable | Feedback polarity reversed or wrong commutation offset | Verify encoder direction and electrical angle alignment |
| Servo poor low-speed smoothness | Low encoder resolution, poor current loop tuning, cogging | Check feedback resolution, retune loops, consider a slotless motor |
| Servo drive overvoltage fault on deceleration | Regenerated energy raising the DC bus | Add a brake resistor, lengthen deceleration |
| Servo drive overtemperature | Duty cycle above continuous rating | Recompute RMS torque, check cooling and ambient temperature |
| Noisy position reading | Electromagnetic interference, cabling issues | Improve shielding and grounding, separate power and signal wiring |

---

### Conclusion

Stepper and servo motors both provide precise motion, but they sit at different points in the cost-performance spectrum. Steppers offer simple open-loop positioning with low cost and high torque at low speed, and they are most appropriate where loads are predictable and the speed range is modest. Servo systems close the loop with feedback and cascaded control, which gives high dynamic torque, full torque across a wide speed range, and verified position, in exchange for higher cost and commissioning effort. Closed-loop steppers and integrated servo motors bridge the two. In Industry 4.0 systems, both types are networked actuators that provide data for diagnostics, optimization, and predictive maintenance.

**Related Topics**

- Microstepping theory and torque linearity
- Closed-loop stepper control and stall detection methods
- Servo loop tuning (Ziegler-Nichols variants, loop shaping, notch filter design)
- Mechanical resonance analysis and vibration suppression
- Trajectory planning (S-curves, jerk limiting, input shaping)
- Multi-axis synchronization, electronic gearing, and camming
- Encoder technologies and serial protocols (EnDat, BiSS, Hiperface)
- Gearbox selection: harmonic, planetary, and cycloidal reducers
- EtherCAT, CiA 402, and PLCopen Motion Control
- Linear motors and direct-drive actuators
- Functional safety for motion (STO, SS1, SLS per IEC 61800-5-2)
- Predictive maintenance for motion axes