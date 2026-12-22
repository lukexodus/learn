## Stepper Motors


### Overview

A **stepper motor** is a brushless synchronous electric motor that divides one full rotation into a fixed number of equal angular increments (steps). Each step is produced by switching the current in the stator windings. When used within its torque and speed limits, a stepper can be positioned **open-loop**: the controller counts commanded steps and assumes the shaft followed them, with no encoder or tachometer required.

In robotics and automation, steppers are popular for:

- 3D printers, CNC routers and laser cutters
- Pick-and-place heads and lab-automation gantries
- Camera sliders, pan-tilt heads, and small robot joints
- Valve, dispenser and syringe-pump positioning
- Low-cost linear axes (lead screw or belt driven)

**Key Points**

- Position is set by pulse count, speed by pulse rate, and direction by a logic level, which makes digital control simple.
- Full holding torque is available at zero speed, but only while the windings are energised.
- Torque falls with speed because winding inductance limits current rise time and back-EMF opposes the supply.
- Open-loop operation can silently lose steps if the load exceeds available torque.
- Resonance, heat and audible noise are the main practical drawbacks.

---

### Operating Principle

#### Electromagnetic Torque Production

A stepper rotor carries permanent magnets and/or toothed soft-iron poles. The stator carries coil windings. Energising a phase creates a magnetic field, and the rotor rotates to the position that minimises magnetic energy (maximum flux linkage or minimum reluctance). Changing which phase is energised moves that equilibrium position, and the rotor follows.

#### Step Angle and Rotor Teeth

For a hybrid stepper with $m$ phases and $N_r$ rotor teeth, the number of full steps per revolution is:

$$S = 2\,m\,N_r$$



$$\theta_s = \frac{360^\circ}{S}$$

For a standard 2-phase motor with 50 rotor teeth, $S = 2 \cdot 2 \cdot 50 = 200$ steps per revolution, so $\theta_s = 1.8^\circ$. A 5-phase, 50-tooth motor gives $S = 500$ and $\theta_s = 0.72^\circ$.

The **electrical angle** relates to the mechanical angle $\theta_m$ by:

$$\theta_e = N_r\,\theta_m$$

One full electrical cycle (360°) corresponds to 4 full steps on a 2-phase motor (7.2° mechanical for $N_r = 50$).

#### Motor Types

| Type | Rotor | Typical Step Angle | Torque Density | Common Use |
| --- | --- | --- | --- | --- |
| Variable Reluctance (VR) | Toothed soft iron, no magnet | 5°–15° | Low | Legacy, specialised |
| Permanent Magnet (PM, "can-stack") | Multipole permanent magnet | 7.5°–18° | Low–moderate | Low-cost appliances, small mechanisms |
| Hybrid (HB) | Axially magnetised magnet with two toothed caps | 0.9°–1.8° (0.72° for 5-phase) | High | Robotics, CNC, 3D printing, industrial automation |

Hybrid steppers dominate robotics and automation, so the remainder of this reference focuses on them.

---

### Hybrid Stepper Construction

A hybrid stepper combines features of VR and PM motors:

- **Stator:** laminated silicon-steel poles (typically 8 poles for 2-phase), each with small teeth, wound with copper coils.
- **Rotor:** an axially magnetised permanent magnet sandwiched between two toothed steel cups. The cups are offset by half a tooth pitch, so one cup acts as a north pole and the other as a south pole.
- **Air gap:** very small (on the order of 0.05–0.1 mm [Inference: typical range, varies by manufacturer]), which gives high torque but demands tight manufacturing tolerances.
- **Bearings:** ball bearings at both ends. Radial and axial load ratings in the datasheet limit direct belt tension and thrust loading.

#### NEMA Frame Sizes

Frame sizes follow NEMA face-plate designations, where the number is the face width in tenths of an inch.

| NEMA Size | Face (approx.) | Typical Holding Torque Range |
| --- | --- | --- |
| 8 | 20 mm | ~0.02–0.06 N·m |
| 11 | 28 mm | ~0.06–0.2 N·m |
| 14 | 35 mm | ~0.1–0.2 N·m |
| 17 | 42 mm | ~0.2–0.6 N·m |
| 23 | 57 mm | ~0.5–3 N·m |
| 34 | 86 mm | ~3–12 N·m |

Torque ranges are indicative and depend on stack length and winding. Always consult the specific datasheet.

---

### Winding Configurations

#### Bipolar and Unipolar

- **Bipolar:** each phase is a single coil, and current must reverse through it, so each phase requires an H-bridge. All of the copper is used at all times, giving the highest torque for a given frame. This is the dominant configuration with modern chopper drivers.
- **Unipolar:** each phase has a centre tap, so reversing the field is done by energising one half or the other. This needs simple low-side switching but uses only half the copper at once, giving roughly 70% of the torque of a bipolar connection of the same motor [Inference: commonly quoted ratio, depends on the motor].

#### Lead Count and Wiring

| Leads | Description | Use |
| --- | --- | --- |
| 4 | Two independent coils | Bipolar only |
| 6 | Two coils with centre taps | Unipolar, or bipolar (series using the full coil, or half-coil using one centre tap) |
| 8 | Four independent half-coils | Unipolar, bipolar series (high inductance, low current) or bipolar parallel (low inductance, high current) |

**Series vs. parallel (8-lead):**

- **Series:** inductance is four times that of the parallel connection. Rated current is lower, and it gives better low-speed torque but poorer high-speed torque.
- **Parallel:** low inductance and higher current, which gives better high-speed performance but needs a driver with higher current capacity.

---

### Excitation Modes

For a 2-phase bipolar motor, phases are labelled A and B. A "+" or "−" indicates current polarity and "0" indicates off.

#### Full-Step (Two Phases On)

| Step | A | B |
| --- | --- | --- |
| 1 | + | + |
| 2 | − | + |
| 3 | − | − |
| 4 | + | − |

This gives the highest torque per step, since both phases are energised. It has the strongest resonance tendency.

#### Wave Drive (One Phase On)

Sequence: A+, B+, A−, B−. Torque is about 70% of two-phase full stepping because only one winding conducts at a time. It is seldom used today.

#### Half-Step

Alternates between one and two phases energised, which doubles the step count.

| Step | A | B |
| --- | --- | --- |
| 1 | + | 0 |
| 2 | + | + |
| 3 | 0 | + |
| 4 | − | + |
| 5 | − | 0 |
| 6 | − | − |
| 7 | 0 | − |
| 8 | + | − |

Torque alternates between full and about 70% on successive steps unless the one-phase current is boosted. Many drivers do this compensation internally [verify per driver].

---

### Microstepping

Microstepping drives the two phases with sine and cosine current waveforms so that the rotor settles at positions between full-step locations:

$$I_A = I_{pk}\cos\phi, \qquad I_B = I_{pk}\sin\phi$$

where $\phi$ advances by $90^\circ/\mu$ per microstep for a microstep divisor $\mu$ (for example, $\mu = 16$). The vector magnitude $\sqrt{I_A^2 + I_B^2} = I_{pk}$ stays constant, so holding torque is ideally constant at all positions.

**Benefits**

- Smoother motion with reduced vibration and audible noise
- Lower mid-band resonance excitation
- Finer apparent resolution

**Limitations**

The torque available to hold a displacement of one microstep is only a fraction of the holding torque:

$$T_{\mu} \approx T_h \sin\!\left(\frac{90^\circ}{\mu}\right)$$

| $\mu$ | Torque per microstep offset (fraction of $T_h$) |
| --- | --- |
| 1 (full) | 1.000 |
| 8 | ≈ 0.195 |
| 16 | ≈ 0.098 |
| 64 | ≈ 0.025 |
| 256 | ≈ 0.006 |

At high divisors, friction or detent torque comparable to $T_\mu$ means the rotor does not actually move to each microstep. A high microstep count therefore gives smoothness rather than proportionally better **accuracy**. Typical datasheet full-step accuracy is on the order of ±5% of a step, non-cumulative, and microstep accuracy is typically worse than full-step accuracy [verify against the specific datasheet].

Many drivers (such as Trinamic devices) offer **interpolation**: the controller sends coarse steps (for example, 16 microsteps) and the driver interpolates to 256 microsteps internally, which reduces the required step-pulse rate while keeping smooth current waveforms.

---

### Torque Characteristics

#### Torque–Angle Relationship

For a hybrid stepper, the torque about equilibrium is approximately sinusoidal in electrical angle:

$$T(\theta_e) = -T_h \sin(\theta_e)$$

- Maximum torque occurs at $\theta_e = 90^\circ$, which is **one full step** of displacement (1.8° mechanical for a 200-step motor).
- If the load pushes the rotor beyond about one full step from the commanded position, torque reverses direction and the rotor may skip to another equilibrium (a lost step, or multiples of 4 full steps for a hard stall).
- Near equilibrium, the angular stiffness is approximately:

$$k \approx N_r\,T_h \quad [\text{N·m/rad}]$$

Under a static load torque $T_L < T_h$, the steady-state angular error is:

$$\Delta\theta_m = \frac{1}{N_r}\arcsin\!\left(\frac{T_L}{T_h}\right)$$

**Example**

A motor with $T_h = 0.5\ \text{N·m}$, $N_r = 50$, and a static load of $T_L = 0.1\ \text{N·m}$:

$$\Delta\theta_m = \frac{1}{50}\arcsin(0.2) = \frac{11.54^\circ}{50} \approx 0.23^\circ$$

**Output**

The shaft sits about 0.23° (roughly 13% of a full step) away from the commanded position under that load.

#### Torque Definitions

| Term | Meaning |
| --- | --- |
| Holding torque | Maximum static torque with rated current on both phases and no rotation |
| Detent torque | Residual torque from the permanent magnet with windings unpowered |
| Pull-in torque | Maximum load at which the motor can start and stop instantly (no ramp) at a given step rate |
| Pull-out torque | Maximum load at which a motor already running, with acceleration, stays synchronised at a given speed |
| Pull-in/pull-out curves | Plots of these torques versus speed |

#### Speed–Torque Curve

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect width="640" height="400" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Stepper Speed–Torque Characteristic (svg_diagram)</text>
<path d="M70,115 C190,115 260,135 340,200 S500,295 580,320 L580,330 L70,330 Z" fill="#cfe3f7" opacity="0.6" />
<path d="M70,140 C140,145 190,170 230,215 S300,290 320,325 L320,330 L70,330 Z" fill="#8fbbe8" opacity="0.7" />
<path d="M70,115 C190,115 260,135 340,200 S500,295 580,320" fill="none" stroke="#1f5fa8" stroke-width="2.5" />
<path d="M70,140 C140,145 190,170 230,215 S300,290 320,325" fill="none" stroke="#0b3a73" stroke-width="2.5" stroke-dasharray="6 3" />
<line x1="70" y1="330" x2="600" y2="330" stroke="#111111" stroke-width="2" />
<line x1="70" y1="330" x2="70" y2="50" stroke="#111111" stroke-width="2" />
<line x1="170" y1="60" x2="170" y2="330" stroke="#888888" stroke-width="1" stroke-dasharray="4 4" />
<text x="176" y="72" fill="#444444">Corner speed (current rise limited by L/R and supply voltage)</text>
<text x="78" y="104" fill="#111111">Holding torque</text>
<text x="400" y="190" fill="#1f5fa8" font-weight="bold">Pull-out curve (running, ramped)</text>
<text x="95" y="290" fill="#0b3a73" font-weight="bold">Start/stop region</text>
<text x="95" y="306" fill="#0b3a73">(pull-in, no ramp)</text>
<text x="345" y="305" fill="#1f5fa8">Slew region (needs ramping)</text>
<text x="66" y="346" text-anchor="end" fill="#111111">0</text>
<text x="335" y="362" text-anchor="middle" fill="#111111">Speed (rpm or steps/s)</text>
<text x="28" y="190" text-anchor="middle" fill="#111111" transform="rotate(-90 28 190)">Torque (N·m)</text>
<text x="320" y="388" text-anchor="middle" font-size="11" fill="#555555">Illustrative shape only; use the manufacturer curve at the actual supply voltage and drive current.</text>
</svg>

---

### Electrical Dynamics and Supply Voltage

Each phase behaves like an R–L circuit with a speed-dependent back-EMF source:

$$V = I R + L\frac{dI}{dt} + e_{bemf}, \qquad e_{bemf} = K_e\,\omega_m$$

The **electrical time constant** is $\tau = L/R$. With applied voltage $V$ and target current $I$, the time to reach that current (ignoring back-EMF) is:

$$t_{rise} = -\tau \ln\!\left(1 - \frac{I R}{V}\right)$$

**Example**

For a common NEMA 17-class motor (illustrative datasheet-style values: $I = 1.7\ \text{A}$, $R = 1.5\ \Omega$, $L = 2.8\ \text{mH}$), $\tau = 2.8\text{ mH} / 1.5\ \Omega \approx 1.87\ \text{ms}$.

| Supply Voltage | $t_{rise}$ to 1.7 A |
| --- | --- |
| 12 V | $-1.87\ \text{ms}\cdot\ln(1 - 0.2125) \approx 0.45\ \text{ms}$ |
| 24 V | $-1.87\ \text{ms}\cdot\ln(1 - 0.106) \approx 0.21\ \text{ms}$ |

**Output**

At 5000 full steps per second the step period is 0.2 ms. At 24 V the current nearly reaches its target within one step, but at 12 V it cannot, so torque collapses at that rate. This is why higher supply voltage extends the usable speed range.

A commonly cited vendor heuristic sets the supply voltage at roughly 20–32 times $\sqrt{L}$ with $L$ in mH [Inference: the constant varies by vendor and application], which for this motor suggests about 33–53 V. Always stay within the driver's maximum voltage rating, with margin for regeneration spikes.

**Back-EMF** rises linearly with speed and subtracts from the voltage available to drive current, which is the second major reason for torque roll-off.

---

### Resonance and Damping

Stepper rotors behave like a mass on a nonlinear torsional spring with very low natural damping, so they ring after each step.

**Typical symptoms**

- **Low-frequency resonance:** commonly in the range of tens of steps per second (a few revolutions per second at most), caused by the rotor oscillating around each step position.
- **Mid-band resonance:** a speed range where torque drops sharply, vibration and noise increase, and steps may be lost.
- **Anti-resonances in multi-axis rigs** from structural modes (frames, belts, couplings).

**Mitigation**

| Method | Notes |
| --- | --- |
| Microstepping | Reduces the excitation per step significantly |
| Acceleration through resonant bands | Avoid dwelling at resonant speeds |
| Mechanical dampers or inertial dampers | Attach a viscous or elastomeric damper to the rear shaft |
| Higher load inertia or friction | Adds damping, but reduces acceleration capability |
| Driver features | Chopper decay tuning, anti-resonance algorithms, or current-mode shaping |
| Closed-loop control | Active damping through position and velocity feedback |
| Soft couplings and belts | Reduce transmitted vibration, though they can introduce their own compliance modes |

---

### Drive Electronics

#### Chopper Current Control

Modern drivers regulate current rather than voltage:

1. An H-bridge per phase applies the full supply voltage to drive current quickly.
2. A sense resistor measures phase current.
3. When current reaches the target, the bridge switches off (chops) for a fixed off-time or until the next PWM cycle.
4. The cycle repeats at typically 20–50 kHz or higher, which allows operation at supply voltages far above the motor's rated voltage while holding rated current.

#### Decay Modes

| Mode | Behaviour | Trade-off |
| --- | --- | --- |
| Slow decay | Current recirculates through the bridge | Low ripple, but poor tracking of falling current, causing distortion in microstepping |
| Fast decay | Energy returned to the supply | Good tracking but higher ripple and audible noise |
| Mixed decay | Fast then slow within a cycle | Balanced, commonly used in microstepping |

#### Interface Signals

| Signal | Function |
| --- | --- |
| STEP | Each (typically rising) edge advances one (micro)step |
| DIR | Direction level, with setup and hold times relative to STEP |
| ENABLE | Enables or disables the output stage (polarity differs per driver, often active-low) |
| MS1–MS3 / CFG | Microstep selection |
| FAULT / DIAG | Over-temperature, over-current or stall indication |
| UART / SPI | Digital configuration on advanced drivers |

Minimum STEP pulse widths are typically on the order of 1–2 µs [verify in the driver datasheet].

#### Common Driver Families

| Driver | Supply Range (approx.) | Current (approx.) | Max Microsteps | Notable Features |
| --- | --- | --- | --- | --- |
| A4988 | 8–35 V | up to ~2 A with cooling | 16 | Simple, inexpensive, noisy |
| DRV8825 | 8.2–45 V | up to ~2.5 A peak with cooling | 32 | Higher voltage and resolution than A4988 |
| TMC2209 | 4.75–29 V | up to ~2 A RMS | 256 (interpolated) | UART, silent mode (StealthChop), sensorless stall detection (StallGuard) |
| TB6600-style modules | 9–42 V | up to ~4 A | 32 | Opto-isolated inputs, larger motors |
| Industrial (e.g., DM542 class) | 20–50 V DC | up to ~4 A | Configurable | Rugged, DIP-switch configuration |

These values vary by manufacturer, breakout board and revision. Verify against the exact datasheet.

#### Setting Motor Current

Drivers set the current limit through a reference voltage or digital registers. For the A4988 family the common relationship is:

$$I_{max} = \frac{V_{ref}}{8\,R_s}$$

where $R_s$ is the board's sense resistor value. The multiplier differs between drivers and board vendors, so confirm it against the specific board documentation. Configure the **RMS** current to a value below the motor's rated current to manage heat. Many drivers specify peak versus RMS differently.

#### Power Supply Practice

- Place a low-ESR bulk capacitor near the driver, because motor deceleration can push energy back onto the supply rail.
- Use a supply with sufficient current for peak, not just average, demand.
- Do not connect or disconnect motor wires while the driver is powered, since inductive spikes can destroy the output stage.
- Keep motor wiring twisted and short, with shielding on long runs to reduce EMI.
- Provide a common ground reference between controller and driver signals.

---

### Motion Profiling

Starting or stopping a stepper instantly at high rates exceeds pull-in torque, so motion is shaped by **acceleration profiles**.

#### Trapezoidal Profile

For constant acceleration $a$ (steps/s²) from rest, the time to reach step $n$ is:

$$t_n = \sqrt{\frac{2n}{a}}$$

The delay before step $n$ is $\Delta t_n = t_n - t_{n-1}$. The number of steps needed to reach maximum speed $v_{max}$ is:

$$n_{acc} = \frac{v_{max}^2}{2a}$$

If the move is shorter than $2\,n_{acc}$ steps, the profile becomes triangular and the peak speed is reduced.

#### S-Curve (Jerk-Limited) Profile

Limits jerk (the rate of change of acceleration) to reduce vibration, excitation of structural modes, and belt or coupling wind-up. This is preferred for delicate payloads or compliant transmissions, at the cost of slightly longer move times.

#### Example: Step-Delay Generation

```python
import math

def trapezoid_delays(total_steps: int, v_max: float, accel: float) -> list[float]:
    """Return per-step delays (seconds) for a trapezoidal profile.

    total_steps : number of (micro)steps in the move
    v_max       : cruise speed in steps/s
    accel       : acceleration in steps/s^2
    """
    if total_steps < 2:
        return [math.sqrt(2.0 / accel)] * total_steps

    n_acc = min(int(v_max ** 2 / (2.0 * accel)), total_steps // 2)
    n_acc = max(n_acc, 1)

    def t(n: int) -> float:
        return math.sqrt(2.0 * n / accel)

    acc = [t(n) - t(n - 1) for n in range(1, n_acc + 1)]
    v_peak = math.sqrt(2.0 * accel * n_acc)
    cruise = [1.0 / v_peak] * (total_steps - 2 * n_acc)
    dec = list(reversed(acc))
    return acc + cruise + dec


delays = trapezoid_delays(total_steps=3200, v_max=16000.0, accel=160000.0)
print(f"steps={len(delays)}  first={delays[0]*1e3:.3f} ms  "
      f"cruise={delays[1000]*1e6:.1f} us  total={sum(delays):.3f} s")
```

**Output**

```text
steps=3200  first=3.536 ms  cruise=62.5 us  total=0.300 s
```

This models one revolution at 16 microsteps (3200 steps), cruising at 5 rev/s with a 0.1 s ramp up and down.

On a microcontroller, these delays are typically loaded into a hardware timer or DMA-driven pulse generator rather than computed in a software loop, to avoid jitter.

---

### Closed-Loop and Servo-Stepper Approaches

Open-loop stepping cannot detect lost steps. Options for adding feedback:

| Approach | Description | Trade-offs |
| --- | --- | --- |
| Encoder verification | Incremental encoder compares actual versus commanded position and flags following error | Detects but may not correct; requires a recovery strategy |
| Closed-loop stepper drive | Drive uses encoder feedback to adjust phase angle and current (servo-stepper) | Higher cost, but efficient current use, less heat and no step loss within limits |
| Sensorless stall detection | Back-EMF or current-ripple analysis in the driver (for example, StallGuard) | No extra hardware, but usable only in limited speed ranges and needs tuning |
| Field-oriented control (FOC) | Treats the stepper as a 2-phase PMSM with torque-angle control | Near-servo performance, requires fast current loops and rotor-angle feedback |

Closed-loop systems also allow **current scaling** based on load, since the drive does not need to hold full current at standstill, which reduces heat.

---

### Sizing and Selection

#### Selection Workflow

```mermaid
flowchart TD
    A["Define motion requirements: stroke, speed, accel, payload"] --> B["Compute load torque and reflected inertia at motor shaft"]
    B --> C["Choose transmission ratio and type"]
    C --> D["Select candidate frame size and winding"]
    D --> E["Check speed-torque curve at supply voltage"]
    E -->|"Margin below 2x"| D
    E -->|"Margin 2x or more"| F["Check inertia ratio and resonance risk"]
    F --> G["Select driver: current, voltage, microstepping, features"]
    G --> H["Thermal and EMC validation"]
```

#### Torque Components

$$T_{required} = T_{friction} + T_{external} + (J_{rotor} + J_{load}')\,\alpha$$

where $\alpha$ is the angular acceleration of the motor shaft and $J_{load}'$ is the load inertia reflected to the motor shaft. A common practice is to apply a safety margin of about 2x between required torque and the pull-out torque at the target speed [Inference: a widely used rule of thumb, adjust per application].

#### Reflected Inertia

For a gear ratio $N$ (motor revolutions per load revolution):

$$J_{load}' = \frac{J_{load}}{N^2}$$

For a lead screw of lead $L$ (m/rev) moving mass $m$:

$$J_{load}' = m\left(\frac{L}{2\pi}\right)^2$$

An inertia ratio $J_{load}'/J_{rotor}$ of roughly 10:1 or below is a commonly recommended upper bound for open-loop stepper systems, and lower ratios tend to behave better [Inference: rule of thumb].

#### Linear Axis Conversions

| Transmission | Torque to Force | Resolution per Motor Revolution |
| --- | --- | --- |
| Lead screw (lead $L$, efficiency $\eta$) | $T = \dfrac{F L}{2\pi\eta}$ | $L$ |
| Belt and pulley (pitch radius $r$) | $T = F\,r$ | $2\pi r$ |
| Rack and pinion | $T = F\,r_{pinion}$ | $2\pi r_{pinion}$ |

---

### Worked Example

**Example**

A horizontal linear axis driven by a lead screw:

- Moving mass $m = 10\ \text{kg}$
- Friction coefficient $\mu = 0.1$
- Required acceleration $a = 2\ \text{m/s}^2$
- Maximum speed $v = 0.2\ \text{m/s}$
- Lead screw lead $L = 8\ \text{mm/rev}$, assumed efficiency $\eta = 0.8$
- Motor: NEMA 17, rotor inertia assumed $57\ \text{g·cm}^2$, 200 steps/rev, 16 microsteps

**1. Axial force**

$$F = m a + \mu m g = 10(2) + 0.1(10)(9.81) = 29.81\ \text{N}$$

**2. Screw torque**

$$T = \frac{F L}{2\pi\eta} = \frac{29.81 \times 0.008}{2\pi \times 0.8} \approx 0.0474\ \text{N·m}$$

**3. Rotor acceleration torque**

Angular acceleration: $\alpha = \dfrac{2\pi a}{L} = \dfrac{2\pi \times 2}{0.008} \approx 1571\ \text{rad/s}^2$. The rotor inertia is $57\ \text{g·cm}^2 = 5.7\times10^{-6}\ \text{kg·m}^2$, so:

$$T_{rotor} = 5.7\times10^{-6} \times 1571 \approx 0.0090\ \text{N·m}$$

(The linear mass acceleration torque is already contained in $F$.)

**4. Total with 2x margin**

$$T_{total} \approx 0.0474 + 0.0090 = 0.0564\ \text{N·m} \;\Rightarrow\; 2\times \approx 0.113\ \text{N·m}$$

**5. Speed and pulse rate**

$$n = \frac{v}{L} = \frac{0.2}{0.008} = 25\ \text{rev/s} = 1500\ \text{rpm}$$



$$f_{step} = 25 \times 200 \times 16 = 80\,000\ \text{microsteps/s}$$

**6. Inertia ratio**

$$J_{load}' = 10\left(\frac{0.008}{2\pi}\right)^2 \approx 1.62\times10^{-5}\ \text{kg·m}^2 \approx 162\ \text{g·cm}^2$$

The ratio is $162/57 \approx 2.8:1$, comfortably low.

**7. Resolution**

$$\frac{8\ \text{mm}}{200 \times 16} = 2.5\ \mu\text{m per microstep}, \qquad \frac{8\ \text{mm}}{200} = 40\ \mu\text{m per full step}$$

**Output**

| Quantity | Value |
| --- | --- |
| Required shaft torque (with 2x margin) | ≈ 0.11 N·m at 1500 rpm |
| Step rate | 80 kHz at 16 microsteps |
| Inertia ratio | ≈ 2.8:1 |
| Full-step resolution | 40 µm |

A small NEMA 17 at 24 V is likely marginal for 0.11 N·m at 1500 rpm [Inference: typical torque roll-off for this frame size]. Check the manufacturer's curve at the chosen supply voltage. Options include a higher bus voltage, a longer-stack or NEMA 23 motor, a lower-lead screw with lower speed, or a closed-loop drive.

---

### System Architecture

```mermaid
flowchart LR
    A["Motion planner / trajectory generator"] --> B["Step pulse generator (MCU timer, PIO or FPGA)"]
    B -->|"STEP / DIR / EN"| C["Stepper driver with chopper current control"]
    C -->|"Phase A and B currents"| D["Stepper motor"]
    D --> E["Transmission: lead screw, belt or gearbox"]
    E --> F["Load / end-effector"]
    G["Power supply and bulk capacitor"] --> C
    D -.->|"optional encoder or stall signal"| H["Feedback / monitoring"]
    H -.-> A
    I["Limit switch / home sensor"] --> A
```

In a robotics stack, a high-level planner (for example, a ROS 2 node or a g-code interpreter) produces trajectories, while a real-time microcontroller generates deterministic step pulses. The host typically does not toggle step pins directly, because OS scheduling jitter would cause missed or irregular steps. Common firmware and software stacks include GRBL, Klipper, Marlin, LinuxCNC, and custom microcontroller firmware connected through ros2_control hardware interfaces or micro-ROS.

---

### Implementation Example

A minimal Arduino-style sketch using the AccelStepper library to drive a STEP/DIR driver with acceleration:

```cpp
#include <AccelStepper.h>

constexpr uint8_t STEP_PIN = 3;
constexpr uint8_t DIR_PIN  = 4;
constexpr uint8_t EN_PIN   = 5;   // active-low on many drivers; verify

AccelStepper stepper(AccelStepper::DRIVER, STEP_PIN, DIR_PIN);

void setup() {
  pinMode(EN_PIN, OUTPUT);
  digitalWrite(EN_PIN, LOW);        // enable driver output stage

  stepper.setMaxSpeed(4000);        // steps per second
  stepper.setAcceleration(8000);    // steps per second^2
  stepper.moveTo(3200);             // one revolution at 16 microsteps
}

void loop() {
  if (stepper.distanceToGo() == 0) {
    stepper.moveTo(-stepper.currentPosition());  // reverse back and forth
  }
  stepper.run();                    // must be called as often as possible
}
```

Software step generation on small AVR-class boards is limited to a few kilohertz and shares CPU time with other tasks. Higher rates need hardware timers, DMA, or dedicated peripherals. Exact limits vary by MCU, clock and library version.

---

### Common Failure Modes

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Motor hums or vibrates but does not turn | Incorrect coil pairing, phase wiring error, or current too low | Verify coil pairs with a continuity test, check current setting |
| Lost steps at high speed | Torque roll-off, too-high acceleration, low supply voltage | Reduce acceleration, raise voltage, choose a lower-inductance winding |
| Lost steps near a particular speed | Mid-band resonance | Use microstepping, change speed range, add damper |
| Excessive heat | Current too high, full current at idle | Lower current, enable idle current reduction, add cooling |
| Driver shuts down intermittently | Thermal shutdown, over-current, or supply sag | Add heatsink or fan, check power rating |
| Random missed steps | Noise on STEP or DIR lines, short pulse widths, ground issues | Shorten or shield wires, check minimum pulse timing, improve grounding |
| Drift on a vertical axis when unpowered | No holding torque, only detent torque | Add a brake, counterbalance, or self-locking lead screw |
| Position error accumulating over time | Open-loop step loss, mechanical backlash | Add encoder feedback, homing routines, or reduce load |

Observed behaviour can vary with the specific motor, driver, firmware and mechanical system.

---

### Comparison With Alternatives

| Property | Stepper (Open-Loop) | Closed-Loop Stepper | BLDC / PMSM Servo | Brushed DC with Encoder |
| --- | --- | --- | --- | --- |
| Feedback required | No | Yes | Yes | Yes |
| Low-speed torque | High | High | High | Moderate |
| High-speed torque | Falls sharply | Better | Strong | Moderate |
| Efficiency | Low (full current at rest) | Moderate | High | Moderate |
| Cost | Lowest | Moderate | Highest | Low–moderate |
| Tuning effort | Low | Moderate | Higher | Moderate |
| Typical use | Light to medium loads, low-cost positioning | Precision axes needing step-loss protection | Dynamic, high-speed, high-duty robots | Simple actuators |

---

### Best Practices

- Choose the winding for the required speed: low inductance for high speed, high inductance for low speed and high torque.
- Run the supply voltage as high as the driver and insulation allow, and let chopper current regulation limit the current.
- Use acceleration profiles for every move, and avoid dwelling at resonant speeds.
- Home the axis at startup using limit switches, because open-loop steppers have no absolute position reference.
- Reduce current at standstill (idle current reduction) to limit heating, but keep enough holding torque for the application.
- Respect bearing load ratings: use a flexible coupling for lead screws and keep belt tension within limits.
- Allow for temperature: datasheet motors are commonly rated to run hot (case temperatures of 80 °C or more are often acceptable), but nearby plastics, bearings and electronics may not tolerate that [verify per motor and application].
- Do not hot-plug motors, and add transient protection and bulk capacitance on the supply.

---

**Key Points**

- Steps per revolution is $S = 2 m N_r$, so a standard hybrid motor has 200 steps (1.8°).
- Torque is approximately sinusoidal in rotor displacement, with the maximum at one full step offset and a stiffness of about $N_r T_h$.
- Speed performance is limited by the winding $L/R$ time constant and by back-EMF, so higher supply voltage and chopper drives extend speed range.
- Microstepping improves smoothness and reduces resonance, but does not proportionally improve accuracy because torque per microstep is small.
- Open-loop operation requires a torque margin (commonly around 2x) and acceleration ramps to avoid lost steps.
- Closed-loop or sensorless detection addresses the lack of feedback when reliability matters.

**Conclusion**

Stepper motors give robotics and automation designers a simple, low-cost, digitally controlled actuator with strong low-speed torque and good positioning repeatability. Their limits are torque loss at speed, resonance, heat and the absence of inherent feedback. Careful sizing against the speed–torque curve, an appropriate driver and supply voltage, shaped motion profiles, and optional closed-loop feedback allow steppers to be applied reliably across a wide range of axes and mechanisms.

**Related Topics**

- Hybrid stepper torque modelling and finite-element analysis
- Chopper drive design and current-sense circuits
- Field-oriented control for stepper and PMSM motors
- Sensorless stall detection and homing (StallGuard-style methods)
- S-curve and jerk-limited trajectory generation
- Real-time step pulse generation (timers, DMA, PIO, FPGA)
- Lead screws, ball screws, belts and gear reducers for linear and rotary axes
- Servo motors (BLDC/PMSM) and encoder feedback
- Motor and driver thermal modelling
- EMC and wiring practices for motor drives
- ros2_control hardware interfaces for stepper-driven joints