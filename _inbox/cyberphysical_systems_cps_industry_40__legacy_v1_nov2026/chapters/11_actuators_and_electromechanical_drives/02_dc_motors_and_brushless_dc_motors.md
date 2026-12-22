## DC Motors and Brushless DC Motors


### Introduction and Role in CPS and Industry 4.0

DC motors convert electrical energy into rotational mechanical energy using a magnetic field interaction that produces torque proportional to current. Their speed and torque characteristics are easy to control, so they are a standard choice for actuation in Cyber-Physical Systems (CPS). Examples include robot joints, Automated Guided Vehicle (AGV) and Autonomous Mobile Robot (AMR) wheels, motorized conveyor rollers, pumps, fans, and precision positioning axes.

Two families dominate:

- **Brushed DC (BDC/PMDC) motors** use a mechanical commutator and carbon brushes to switch armature current.
- **Brushless DC (BLDC) motors** use a permanent-magnet rotor and a wound stator. Switching is done electronically by an inverter using rotor position information.

In Industry 4.0 settings, the motor is not an isolated component. It sits inside a networked drive, sensor, and analytics stack: the drive exposes current, speed, temperature, and fault data over industrial fieldbuses, and higher-level controllers and cloud or edge analytics consume that data.

**Key Points**

- Torque is proportional to current, and back-EMF is proportional to speed. Both brushed and brushless machines share this relation.
- The brushed motor commutates mechanically. The BLDC motor commutates electronically.
- BLDC motors trade higher drive complexity for higher efficiency, longer service life, better thermal behavior, and better suitability for automated, low-maintenance CPS deployments.
- The drive electronics, sensing, and control firmware are as important as the motor itself.

---

### Electromechanical Fundamentals

#### Lorentz Force and Back-EMF

A conductor of length $l$ carrying current $i$ in a magnetic flux density $B$ experiences a force:

$$F = B\,i\,l$$

The same conductor moving at velocity $v$ through the field generates a voltage (back-EMF):

$$e = B\,l\,v$$

Summed over all conductors and referred to the shaft, these give the two motor constants:

$$T_e = K_t\,i \qquad e = K_e\,\omega$$

where $T_e$ is electromagnetic torque (N·m), $i$ is current (A), $\omega$ is mechanical angular velocity (rad/s), $K_t$ is the torque constant (N·m/A), and $K_e$ is the back-EMF constant (V·s/rad). In consistent SI units, $K_t = K_e$. This equality follows from energy conservation: electrical power converted to mechanical power is $e\,i = T_e\,\omega$.

#### Energy Flow

$$P_{in} = V\,I \qquad P_{mech} = T\,\omega \qquad P_{loss} = I^2R + P_{friction} + P_{iron} + P_{brush}$$

The copper loss $I^2R$ grows with the square of torque, since current is proportional to torque. This is why continuous torque is limited by thermal capacity rather than by the magnetic circuit.

---

### Brushed DC Motor

#### Construction

- **Stator (field):** permanent magnets (PMDC) or field windings.
- **Rotor (armature):** laminated iron core with wound coils.
- **Commutator:** segmented copper cylinder on the shaft, electrically connected to armature coils.
- **Brushes:** carbon or graphite blocks pressed against the commutator. They carry current into the rotating armature and reverse coil current as segments pass under them.

The commutator keeps the armature field roughly 90 electrical degrees from the stator field, which maximizes torque per ampere.

#### Excitation Types

| Type | Field Source | Behavior | Typical Use |
| --- | --- | --- | --- |
| Permanent magnet (PMDC) | Magnets | Linear speed-torque line, simple control | Small actuators, servo motors, automotive accessories |
| Separately excited | Independent field supply | Independent control of flux and armature voltage; field weakening possible | Legacy rolling mills, large drives |
| Shunt | Field in parallel with armature | Nearly constant speed under load | Fans, machine tools (legacy) |
| Series | Field in series with armature | Very high starting torque; speed rises sharply at light load | Traction, starters |
| Compound | Both series and shunt | Between shunt and series behavior | Presses, hoists (legacy) |

**Key Points**

- A series motor at no load can accelerate to destructive speeds. Mechanical load must always be present.
- PMDC motors dominate modern small-scale automation due to their linear, predictable model.

#### Mathematical Model (PMDC)

Armature electrical equation:

$$V = R_a\,i_a + L_a\frac{di_a}{dt} + K_e\,\omega$$

Mechanical equation:

$$J\frac{d\omega}{dt} = K_t\,i_a - B\,\omega - T_L$$

where $J$ is total rotor and load inertia (kg·m²), $B$ is viscous friction (N·m·s/rad), and $T_L$ is load torque (N·m). Friction is simplified here. Real motors also have Coulomb (static) friction and brush friction that this model omits.

Taking the Laplace transform with $T_L = 0$ gives the voltage-to-speed transfer function:

$$\frac{\Omega(s)}{V(s)} = \frac{K_t}{(L_a s + R_a)(J s + B) + K_t K_e}$$

The characteristic polynomial is second order. For most small motors it has two real poles (overdamped).

#### Steady-State Characteristics

Setting derivatives to zero:

$$\omega = \frac{V}{K_e} - \frac{R_a}{K_e K_t}\,T$$

This is a straight line in the speed-torque plane:

- **No-load speed:** $\omega_0 = V/K_e$
- **Stall torque:** $T_s = K_t V / R_a$
- **Stall current:** $I_s = V/R_a$
- **Maximum mechanical power:** at $\omega_0/2$ and $T_s/2$, giving $P_{max} = \omega_0 T_s / 4$

Maximum power occurs at only 50% electrical efficiency (ignoring friction), so continuous operation is normally at much higher speed and lower torque.

#### Time Constants

$$\tau_e = \frac{L_a}{R_a} \qquad \tau_m \approx \frac{R_a J}{K_t K_e}$$

The electrical time constant $\tau_e$ is usually much shorter than the mechanical one $\tau_m$. When $L_a$ is not negligible, the actual dominant pole differs somewhat from $1/\tau_m$. The worked example later shows this.

#### Drive Electronics and Control

**H-bridge.** Four switches (MOSFETs) let the motor voltage be positive, negative, or zero, which gives four-quadrant operation: forward motoring, forward braking (regeneration), reverse motoring, and reverse braking.

**PWM voltage control.** A high-frequency switching signal with duty cycle $D$ sets average armature voltage:

- Sign-magnitude / unipolar PWM: $V_{avg} = D\,V_{bus}$ for one direction (direction set by bridge state)
- Lock-antiphase / bipolar PWM: $V_{avg} = (2D-1)\,V_{bus}$

**Current ripple.** For a chopper feeding an inductive load in continuous conduction and ignoring resistance:

$$\Delta I_{pp} \approx \frac{V_{bus}\,D\,(1-D)}{L_a\,f_{sw}}$$

Switching frequencies are commonly chosen in the 16–20 kHz range or higher, above the audible range. Actual choices depend on switch losses and motor inductance.

**Control structure.** A typical servo arrangement uses cascaded loops:

1. Inner current (torque) loop, fastest, limits current during startup and stall
2. Middle speed loop
3. Outer position loop, if required

**Speed control methods:**

- Armature voltage control (constant-torque region, below base speed)
- Field weakening (for wound-field machines, above base speed, reduced torque)

**Braking:**

- Dynamic braking: armature shorted or connected to a resistor
- Regenerative braking: energy returned to the DC bus (requires a bus that can absorb energy or a brake chopper)
- Plugging: reversing voltage (high current, use only with current limiting)

#### Limitations

- Brush and commutator wear limits life and requires maintenance.
- Sparking produces electromagnetic interference (EMI) and limits use in explosive atmospheres.
- Commutator mechanics limit maximum speed and current density.
- Heat is generated in the rotor, which is harder to cool than a stator.
- Brush friction and voltage drop reduce efficiency at low voltage.

---

### Brushless DC Motor

#### Construction and Topologies

- **Stator:** laminated core with three-phase windings, typically wye (star) connected.
- **Rotor:** permanent magnets (ferrite, or rare-earth materials such as NdFeB and SmCo for higher power density).
- **Position sensing:** Hall-effect sensors, optical or magnetic encoders, resolvers, or sensorless estimation.
- **Inner-rotor** designs have lower rotor inertia and better cooling, and suit servo applications. **Outer-rotor** designs have higher inertia and more torque at low speed, and are common in fans, gimbals, and drone motors.
- **Slotted stators** give higher torque density but produce cogging torque. **Slotless** stators give very smooth torque at lower torque density and are used in precision applications.

#### BLDC and PMSM

BLDC and Permanent Magnet Synchronous Motors (PMSM) are physically similar. The distinction is mainly the back-EMF shape and the intended drive method:

| Property | BLDC | PMSM |
| --- | --- | --- |
| Back-EMF shape | Trapezoidal | Sinusoidal |
| Typical drive | Six-step (trapezoidal) commutation | Field-Oriented Control (FOC) with sinusoidal currents |
| Torque ripple | Higher (commutation ripple) | Lower |
| Sensor requirement | Low-resolution (Hall) sufficient | Higher-resolution position preferred |
| Drive complexity | Lower | Higher |

In practice, terminology varies between vendors, and many "BLDC" motors are driven with FOC.

#### Electrical Model

Per-phase voltage equation (phase $x \in \{a,b,c\}$):

$$v_x = R\,i_x + L\frac{di_x}{dt} + e_x$$

The back-EMF magnitude is proportional to speed, and its waveform depends on rotor position:

$$e_x = K_e\,\omega\,f_x(\theta_e)$$

where $\theta_e = p\,\theta_m$ is the electrical angle, $p$ is the number of pole pairs, and $f_x$ is the normalized back-EMF shape (trapezoidal with values of $\pm1$ for BLDC).

Electromagnetic torque:

$$T_e = \frac{e_a i_a + e_b i_b + e_c i_c}{\omega}$$

Electrical and mechanical speeds are related by:

$$\omega_e = p\,\omega_m$$

The mechanical equation is identical to the brushed case:

$$J\frac{d\omega}{dt} = T_e - B\omega - T_L$$

#### Six-Step (Trapezoidal) Commutation

At any instant, two of the three phases conduct (one connected to the positive bus, one to the negative), and the third floats. The controller advances through six states per electrical revolution, one every 60 electrical degrees. This places the stator field about 90 electrical degrees ahead of the rotor field on average, which gives near-maximum torque per ampere.

A representative Hall-sensor-to-switching table (Hall sensors spaced 120 electrical degrees apart):

| Step | Hall (A B C) | High Phase (PWM) | Low Phase | Floating Phase |
| --- | --- | --- | --- | --- |
| 1 | 1 0 1 | A | B | C |
| 2 | 1 0 0 | A | C | B |
| 3 | 1 1 0 | B | C | A |
| 4 | 0 1 0 | B | A | C |
| 5 | 0 1 1 | C | A | B |
| 6 | 0 0 1 | C | B | A |

The codes 000 and 111 are invalid and indicate a sensor or wiring fault. The exact mapping depends on winding connections, sensor placement, and rotation direction, so it must be verified for each motor. Reversing direction is normally done by using the mirrored table.

Number of commutation events per mechanical revolution: $6p$.

**Torque ripple.** Phase current cannot change instantly because of winding inductance, and the back-EMF is never perfectly flat. Both effects cause torque ripple at six times the electrical frequency.

#### Sensored and Sensorless Operation

**Sensored (Hall).** Simple, works from standstill, and has a low firmware burden. The cost is extra wiring, connector reliability issues, and lower position resolution.

**Sensorless (back-EMF).** The floating phase voltage is monitored. Its zero crossing (relative to the virtual neutral) occurs 30 electrical degrees before the next commutation instant, so the controller waits 30 electrical degrees and then commutates. Characteristics:

- Needs sufficient speed to generate a measurable back-EMF, so it does not work at standstill or very low speed.
- Requires an open-loop alignment and ramp-up sequence at startup.
- Startup behavior can vary with load inertia and is a common source of commissioning problems.
- Eliminates sensors but places more burden on firmware tuning.

Sensorless FOC variants (observers such as sliding-mode or flux observers) extend operation to lower speeds. Performance near zero speed depends on machine saliency and the observer design.

#### Field-Oriented Control

FOC transforms three-phase stator currents into a rotating frame aligned with the rotor flux, where they become DC quantities that are simple to regulate.

**Clarke transform** (amplitude-invariant form), three-phase to stationary two-axis:

$$i_\alpha = i_a \qquad i_\beta = \frac{1}{\sqrt{3}}\left(i_a + 2 i_b\right)$$

**Park transform**, stationary to rotating frame:

$$i_d = i_\alpha\cos\theta_e + i_\beta\sin\theta_e$$



$$i_q = -i_\alpha\sin\theta_e + i_\beta\cos\theta_e$$

For a surface-mounted PMSM/BLDC (negligible saliency), torque is proportional to the quadrature current:

$$T_e = \frac{3}{2}\,p\,\lambda_m\,i_q$$

where $\lambda_m$ is the permanent magnet flux linkage. The direct-axis current $i_d$ is usually held at zero for maximum torque per ampere, and set negative for field weakening above base speed. Field weakening is limited by the available bus voltage and the inverter current rating.

The FOC structure: a speed PI controller outputs an $i_q$ reference, two current PI controllers regulate $i_d$ and $i_q$, and the resulting voltage commands are converted back to phase voltages through the inverse Park transform and Space Vector PWM (SVPWM).

```mermaid
flowchart LR
    A["Speed reference"] --> B["Speed PI controller"]
    B -->|"iq reference"| C["d-q current PI controllers"]
    C -->|"vd, vq"| D["Inverse Park transform"]
    D --> E["SVPWM generator"]
    E --> F["Three-phase inverter"]
    F --> G["BLDC or PMSM"]
    G --> H["Rotor position sensor"]
    F --> I["Phase current sensing"]
    I --> J["Clarke and Park transforms"]
    H --> J
    H --> K["Speed estimation"]
    J -->|"id, iq feedback"| C
    K -->|"speed feedback"| B
```

#### Interpreting Datasheet Parameters

- **$K_v$ (rpm/V):** no-load speed per volt. The back-EMF constant is $K_e = \dfrac{60}{2\pi K_v} \approx \dfrac{9.549}{K_v}$ V·s/rad.
- **$K_t$ (N·m/A):** numerically equal to $K_e$ in matched units (line-to-line convention). Vendors differ in whether they quote phase or line-to-line values, so check the definition before using the value in a model.
- **Continuous versus peak torque:** continuous torque is limited by winding temperature. Peak torque is limited by the drive current limit and magnet demagnetization risk.
- **Terminal resistance and inductance:** often specified line-to-line, which is twice the per-phase value for a wye-connected winding at DC (resistance) and approximately so for inductance.

---

### Drive Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 250" font-family="sans-serif" font-size="12">
<text x="10" y="16" fill="currentColor" font-weight="bold">Sensored BLDC Drive Architecture (svg_diagram)</text>
<rect x="340" y="28" width="130" height="34" rx="4" fill="none" stroke="#888" />
<text x="405" y="49" text-anchor="middle" fill="currentColor">DC Bus</text>
<rect x="20" y="90" width="130" height="60" rx="4" fill="none" stroke="#888" />
<text x="85" y="116" text-anchor="middle" fill="currentColor">MCU / DSP</text>
<text x="85" y="134" text-anchor="middle" fill="currentColor">Commutation + PWM</text>
<rect x="190" y="90" width="110" height="60" rx="4" fill="none" stroke="#888" />
<text x="245" y="125" text-anchor="middle" fill="currentColor">Gate Driver</text>
<rect x="340" y="90" width="130" height="60" rx="4" fill="none" stroke="#888" />
<text x="405" y="116" text-anchor="middle" fill="currentColor">3-Phase Inverter</text>
<text x="405" y="134" text-anchor="middle" fill="currentColor">(6 switches)</text>
<rect x="510" y="90" width="120" height="60" rx="4" fill="none" stroke="#888" />
<text x="570" y="125" text-anchor="middle" fill="currentColor">BLDC Motor</text>
<rect x="340" y="180" width="130" height="36" rx="4" fill="none" stroke="#888" />
<text x="405" y="203" text-anchor="middle" fill="currentColor">Current Sense</text>
<rect x="510" y="180" width="120" height="36" rx="4" fill="none" stroke="#888" />
<text x="570" y="203" text-anchor="middle" fill="currentColor">Hall / Encoder</text>
<line x1="150" y1="120" x2="190" y2="120" stroke="#888" marker-end="url(#arr)" />
<line x1="300" y1="120" x2="340" y2="120" stroke="#888" marker-end="url(#arr)" />
<line x1="470" y1="120" x2="510" y2="120" stroke="#888" marker-end="url(#arr)" />
<line x1="405" y1="62" x2="405" y2="90" stroke="#888" marker-end="url(#arr)" />
<line x1="405" y1="150" x2="405" y2="180" stroke="#888" marker-end="url(#arr)" />
<line x1="570" y1="150" x2="570" y2="180" stroke="#888" marker-end="url(#arr)" />
<polyline points="340,198 120,198 120,150" fill="none" stroke="#888" marker-end="url(#arr)" />
<polyline points="570,216 570,236 50,236 50,150" fill="none" stroke="#888" marker-end="url(#arr)" />
</svg>

**Drive power stage components:**

- **Inverter switches:** MOSFETs for low to medium voltage, IGBTs or SiC devices at higher voltage and power.
- **Gate drivers:** isolated or bootstrap high-side drivers with programmable dead time to prevent shoot-through (both switches in a leg conducting simultaneously).
- **Current sensing:** shunt resistors (low-side or inline) with amplifiers, or Hall-effect and fluxgate sensors for isolation.
- **DC bus capacitors:** absorb ripple current and regenerative energy.
- **Protection:** overcurrent, overvoltage, undervoltage lockout (UVLO), overtemperature, and stall or locked-rotor detection.

---

### Comparison of Brushed and Brushless Motors

| Criterion | Brushed DC | BLDC |
| --- | --- | --- |
| Commutation | Mechanical | Electronic |
| Maintenance | Brush replacement needed | Bearings mainly |
| Service life | Limited by brush wear | Typically longer; depends on bearings and duty cycle |
| Efficiency | Lower (brush drop, friction) | Generally higher; varies by design |
| Speed range | Limited by commutator | Higher |
| Heat dissipation | Rotor heat is harder to remove | Stator heat is easier to remove |
| EMI | Brush sparking | Switching noise from inverter only |
| Drive cost and complexity | Low | Higher |
| Control at low cost | Simple: DC supply or H-bridge | Requires inverter and commutation logic |
| Torque density | Moderate | Higher |
| Suitability for diagnostics | Limited | Rich (current, back-EMF, sensors) |

Efficiency and life claims depend strongly on motor size, design, duty cycle, and operating environment, and actual values may vary between products.

---

### Motor Sizing and Selection

#### Sizing Procedure

1. Define the load: required peak torque, continuous (RMS) torque, speed range, and load inertia.
2. Choose a gear ratio $N$, if any. The reflected load inertia is $J_L/N^2$ and reflected load torque is $T_L/N$.
3. For maximum acceleration with a given motor, the optimum inertia match is $N = \sqrt{J_L/J_m}$ (reflected load inertia equal to rotor inertia).
4. Compute the required motor torque, including acceleration: $T_{motor} = J_{total}\,\alpha + T_L/N$ (ignoring friction, which should be added in practice).
5. Verify the RMS torque against the motor continuous rating, the peak torque against the peak rating, and the speed against the no-load speed at the available bus voltage.
6. Check the thermal margin at the worst-case ambient temperature.
7. Verify that the drive current and voltage ratings cover the motor requirements with margin.

**Example**

A PMDC motor has these parameters: $R_a = 1.2\ \Omega$, $L_a = 2\ \text{mH}$, $K_t = K_e = 0.05\ \text{N·m/A}$, $J = 2\times10^{-5}\ \text{kg·m}^2$, $B = 10^{-5}\ \text{N·m·s/rad}$. It is supplied at 24 V.

- No-load speed (ignoring friction): $\omega_0 = 24/0.05 = 480$ rad/s, or about 4584 rpm.
- Stall current: $24/1.2 = 20$ A.
- Stall torque: $0.05 \times 20 = 1.0$ N·m.
- Maximum mechanical power: $480 \times 1.0 / 4 = 120$ W.
- Speed-torque slope: $R_a/(K_e K_t) = 1.2/0.0025 = 480$ rad/s per N·m.
- Electrical time constant: $\tau_e = 2\text{ mH}/1.2\ \Omega \approx 1.67$ ms.
- Approximate mechanical time constant: $\tau_m \approx (1.2)(2\times10^{-5})/0.0025 = 9.6$ ms.

At a load torque of 0.2 N·m (friction neglected):

- Speed: $480 - 480(0.2) = 384$ rad/s, or about 3667 rpm.
- Current: $0.2/0.05 = 4$ A.
- Mechanical power: $0.2 \times 384 = 76.8$ W.
- Electrical input power: $24 \times 4 = 96$ W.
- Copper loss: $4^2 \times 1.2 = 19.2$ W.
- Efficiency: $76.8/96 = 80\%$.

PWM current ripple at $D = 0.5$, $V_{bus} = 24$ V, $f_{sw} = 20$ kHz:

$$\Delta I_{pp} \approx \frac{24 \times 0.25}{0.002 \times 20000} = 0.15\ \text{A}$$

**Output**

The motor is operating at 80% electrical-to-mechanical efficiency at this load point, with low ripple current relative to the 4 A operating current.

---

### Implementation Examples

#### Simulation of a PMDC Step Response (Python)

This forward-Euler simulation applies a 24 V step to the model with no load torque.

```python
import numpy as np

# PMDC motor parameters
Ra = 1.2      # ohm
La = 2e-3     # H
Kt = 0.05     # N*m/A
Ke = 0.05     # V*s/rad
J  = 2e-5     # kg*m^2
B  = 1e-5     # N*m*s/rad
V  = 24.0     # V, step input
TL = 0.0      # N*m, load torque

dt = 1e-5     # s, integration step
t_end = 0.1   # s
n = int(t_end / dt)

i = 0.0       # armature current (A)
w = 0.0       # angular velocity (rad/s)

for k in range(n):
    di = (V - Ra * i - Ke * w) / La
    dw = (Kt * i - B * w - TL) / J
    i += di * dt
    w += dw * dt

print(f"Final speed:   {w:.1f} rad/s ({w * 60 / (2 * np.pi):.0f} rpm)")
print(f"Final current: {i:.4f} A")
```

**Output**

Analytically, the steady state is $\omega = K_t V/(R_a B + K_t K_e) \approx 477.7$ rad/s (about 4562 rpm) and $i = B\omega/K_t \approx 0.0955$ A. The numerical result should agree closely, with small differences depending on the step size.

The characteristic equation $L_a J s^2 + (R_a J + L_a B)s + (R_a B + K_t K_e) = 0$ has two real roots near $-135$ rad/s and $-466$ rad/s. The dominant time constant is therefore about 7.4 ms, somewhat faster than the 9.6 ms approximation, because the armature inductance is not negligible. The speed settles to within about 2% in roughly 30 ms.

#### Six-Step Commutation Lookup (C)

```c
#include <stdint.h>

typedef enum { PH_FLOAT = 0, PH_PWM_HIGH, PH_LOW } phase_state_t;
typedef struct { phase_state_t a, b, c; } commutation_t;

/* Index = (HallA << 2) | (HallB << 1) | HallC
   Mapping must be verified against the actual motor and sensor placement. */
static const commutation_t COMM_TABLE[8] = {
    [0] = { PH_FLOAT,    PH_FLOAT,    PH_FLOAT    }, /* invalid */
    [1] = { PH_FLOAT,    PH_LOW,      PH_PWM_HIGH }, /* 001: C+ B- */
    [2] = { PH_LOW,      PH_PWM_HIGH, PH_FLOAT    }, /* 010: B+ A- */
    [3] = { PH_LOW,      PH_FLOAT,    PH_PWM_HIGH }, /* 011: C+ A- */
    [4] = { PH_PWM_HIGH, PH_FLOAT,    PH_LOW      }, /* 100: A+ C- */
    [5] = { PH_PWM_HIGH, PH_LOW,      PH_FLOAT    }, /* 101: A+ B- */
    [6] = { PH_FLOAT,    PH_PWM_HIGH, PH_LOW      }, /* 110: B+ C- */
    [7] = { PH_FLOAT,    PH_FLOAT,    PH_FLOAT    }, /* invalid */
};

extern uint8_t read_hall(void);                        /* returns 3-bit Hall code */
extern void    set_phase(char ph, phase_state_t st);   /* hardware abstraction */
extern void    set_pwm_duty(float duty);               /* 0.0 to 1.0 */

/* Call from a Hall-edge interrupt and once at startup. */
void commutate(float duty)
{
    const commutation_t *c = &COMM_TABLE[read_hall() & 0x7];
    set_phase('A', c->a);
    set_phase('B', c->b);
    set_phase('C', c->c);
    set_pwm_duty(duty);
}
```

#### PI Controller with Anti-Windup (C)

```c
typedef struct {
    float kp, ki;
    float integ;
    float out_min, out_max;
} pi_t;

float pi_step(pi_t *p, float err, float dt)
{
    float integ_candidate = p->integ + p->ki * err * dt;
    float u = p->kp * err + integ_candidate;

    if (u > p->out_max)       u = p->out_max;        /* saturated: hold integrator */
    else if (u < p->out_min)  u = p->out_min;
    else                      p->integ = integ_candidate;

    return u;
}
```

This is conditional-integration anti-windup. It prevents the integrator from growing while the output is saturated, which matters in current and speed loops that hit their limits during acceleration.

---

### Protection, Thermal Behavior, and Reliability

**Electrical protection**

- Hardware overcurrent trip (comparator-based, faster than firmware) on the phase or bus current.
- DC bus overvoltage protection, since braking or rapid deceleration pumps energy back into the bus. A brake chopper with a resistor dissipates it.
- Undervoltage lockout to keep the gate drivers from operating the switches in a partially enhanced state.
- Dead time and shoot-through protection in every bridge leg.

**Uncontrolled generation.** If a BLDC drive stops switching while the rotor is still spinning fast, the back-EMF can exceed the DC bus voltage, and current flows through the body diodes into the bus. This can damage the bus, capacitors, or supply. The system design must consider this at high speed, for example with bus clamping or a controlled shutdown strategy.

**Thermal management**

- Winding temperature limits continuous current. A common model is a first-order thermal network: $T_{winding} = T_{ambient} + R_{th}\,I^2 R$.
- Resistance of copper rises with temperature (about 0.39% per °C near room temperature), which raises copper loss at a given current.
- Magnet strength falls with temperature, and excessive temperature or current can cause irreversible demagnetization. The limits depend on the magnet grade.

**Mechanical reliability**

- Bearings are the main wear element in BLDC motors, and their life depends on load, speed, temperature, and lubrication.
- In brushed motors, brush and commutator wear determines life, and carbon dust can contaminate the surroundings.

**Safety functions.** Drives used in safety-related CPS often provide Safe Torque Off (STO), which removes the ability of the drive to produce torque through a certified hardware path. Requirements are described in IEC 61800-5-2. Application risk assessment determines the required safety level.

---

### Industry 4.0 Integration

**Drive communication and profiles**

- CiA 402 is the CANopen device profile for drives and motion control. It is also commonly used over EtherCAT (CoE) and other networks.
- Typical operating modes include Profile Position, Profile Velocity, and the Cyclic Synchronous modes (position, velocity, torque), where a central controller closes outer loops at a fixed cycle time.
- Other fieldbuses in use include PROFINET, EtherNet/IP, Modbus, and IO-Link for smaller devices. Availability depends on the drive vendor.

**Data available from the drive**

- Phase current, bus voltage, speed, position, and torque estimates
- Drive and motor temperature
- Fault and warning codes, operating hours, and starts count

**Condition monitoring and predictive maintenance**

- Motor Current Signature Analysis (MCSA) and vibration analysis can reveal bearing wear, imbalance, and misalignment.
- Trends in current-per-torque, temperature rise, or friction estimates can indicate gradual degradation. Thresholds must be tuned per application and may vary.
- Edge devices can preprocess high-rate signals, and summary features can be forwarded to the cloud or a Manufacturing Execution System (MES).

**Digital twin.** The electrical and mechanical equations above form a practical basis for a motor model in a digital twin. Parameters such as $R_a$, $K_t$, $J$, and $B$ can be identified from measured data and recalibrated as the machine ages.

**Typical applications**

- AMR/AGV wheel and lift drives
- Robot joints and collaborative robot actuators
- Motorized roller conveyors and sortation
- Machine tool spindles and feed axes
- Pumps, fans, and compressors with variable speed
- Drone propulsion and gimbals

---

### Troubleshooting Guide

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Brushed motor: excessive sparking | Worn brushes, dirty commutator | Inspect brushes and commutator; check supply for spikes |
| Brushed motor: speed lower than expected | High load, worn brushes, low supply | Measure current and voltage; compare to the speed-torque line |
| BLDC: vibrates or jitters, no rotation | Wrong Hall-to-phase mapping or sensor fault | Verify Hall code sequence while turning the shaft by hand |
| BLDC: runs but draws high current for low torque | Commutation timing error | Check sensor alignment and commutation table |
| BLDC: sensorless start fails | Open-loop ramp too aggressive or too weak | Tune alignment time, ramp rate, and startup current |
| Drive trips on overvoltage during deceleration | Regenerated energy raising the bus | Add a brake chopper, reduce deceleration rate |
| Drive trips on overcurrent at startup | Current limit too high, short, or shoot-through | Check wiring and dead time, then reduce current limit |
| Motor overheats | Duty above continuous rating, poor cooling | Compute RMS torque and check against continuous rating |

---

### Conclusion

Brushed and brushless DC motors share the same electromechanical core: torque proportional to current and back-EMF proportional to speed. Brushed motors suit low-cost, low-complexity applications where maintenance is acceptable, and their control is simple because the commutator handles switching. BLDC motors move commutation into electronics, which gives better efficiency, service life, thermal behavior, and diagnostic access, at the price of a more capable drive. In CPS and Industry 4.0 systems, the BLDC drive, its sensing, its fieldbus interface, and its data stream become part of the larger automation architecture.

**Related Topics**

- Permanent Magnet Synchronous Motor (PMSM) modeling and control
- Space Vector PWM (SVPWM) and inverter modulation strategies
- Sensorless control observers (sliding-mode, flux, and high-frequency injection)
- Servo drives and cascaded position/velocity/current control tuning
- Stepper motors and hybrid stepper-servo drives
- Gearboxes, backlash, and transmission compliance
- Encoders and resolvers for motor position feedback
- Thermal modeling of windings and derating
- EtherCAT and CiA 402 drive profiles
- Functional safety for drives (STO, SS1, SLS per IEC 61800-5-2)
- Motor Current Signature Analysis and predictive maintenance
- Regenerative drives and DC bus energy management