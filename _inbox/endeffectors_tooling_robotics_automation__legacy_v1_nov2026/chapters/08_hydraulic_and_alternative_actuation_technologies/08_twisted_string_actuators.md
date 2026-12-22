## Twisted String Actuators

### Overview

A **twisted string actuator (TSA)** converts the rotation of a small, fast motor into linear contraction and pulling force. Two or more flexible strings run in parallel between a motor shaft and a load. When the motor spins, the strings twist around each other into a helix and shorten, pulling the load toward the motor. The twisted bundle acts as a **variable-ratio speed reducer** with no gears, screws, or hydraulics.

In end-effector design, TSAs are used mainly to replace the motor, gearbox, pulley and tendon chain in tendon-driven fingers, grippers, and wearable hand devices.

**Key Points**

- A TSA is a **unidirectional (pull-only)** actuator. It needs a spring, antagonist, or external load to extend again.
- Its transmission ratio is **nonlinear** and changes as the strings twist.
- It gives very high force-per-motor-torque at low twist and shrinking ratio at high twist.
- Its main limits are string wear, creep, friction losses, and the need for pretension.

### Prerequisite Concepts

These are the minimum ideas needed before the model makes sense.

1. **Helix**: a curve that winds around an axis at a constant radius and a constant angle to that axis. A coiled phone cord is a helix.
2. **Helix angle** $\alpha$: the angle between the string direction and the bundle axis. $\alpha = 0$ means a straight string.
3. **Power balance**: in a lossless transmission, input power equals output power: $\tau\,\dot{\theta} = F\,\dot{x}$, where $\tau$ is torque, $\dot\theta$ is angular speed, $F$ is force, and $\dot x$ is linear speed. A "reduction ratio" is just the ratio between the two sides.
4. **Hooke's law for strings**: stress $=E\cdot$ strain, so a string with modulus $E$ and cross-section $A$ has axial stiffness $EA/L$.
5. **Unrolling a cylinder**: a helix wrapped around a cylinder becomes a straight line when the cylinder surface is flattened. This turns the 3D geometry into a right triangle.

### Concrete Picture First

Hang a weight from two parallel shoelaces and twist their upper ends together. The laces wind around each other, the twisted section gets shorter, and the weight rises. The more you twist, the higher it goes, and the harder it gets to twist. A TSA does exactly this with a motor.

(svg_diagram) Geometry of a TSA:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" role="img" font-family="sans-serif" font-size="13">
<title>Twisted String Actuator Geometry (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold" fill="currentColor">Twisted String Actuator Geometry (svg_diagram)</text>
<polygon points="50,270 270,270 50,90" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M50 255 L65 255 L65 270" fill="none" stroke="currentColor" stroke-width="1" />
<text x="160" y="292" text-anchor="middle" fill="currentColor">r·θ (arc length per string, unrolled)</text>
<text x="38" y="185" text-anchor="end" fill="currentColor">p (twisted length)</text>
<text x="175" y="165" fill="currentColor">L (string length)</text>
<text x="62" y="125" fill="currentColor">α</text>
<rect x="430" y="45" width="80" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="470" y="68" text-anchor="middle" fill="currentColor">Motor</text>
<text x="525" y="68" fill="currentColor">θ</text>
<line x1="470" y1="81" x2="470" y2="95" stroke="currentColor" stroke-width="2" />
<path d="M470 95 C 440 115, 500 135, 470 155 C 440 175, 500 195, 470 215" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M470 95 C 500 115, 440 135, 470 155 C 500 175, 440 195, 470 215" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="440" y="215" width="60" height="26" fill="none" stroke="currentColor" stroke-width="2" />
<text x="470" y="233" text-anchor="middle" fill="currentColor">Load</text>
<line x1="425" y1="205" x2="425" y2="255" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<line x1="515" y1="205" x2="515" y2="255" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<text x="470" y="272" text-anchor="middle" fill="currentColor">non-rotating guide</text>
<line x1="548" y1="95" x2="548" y2="215" stroke="currentColor" stroke-width="1.5" />
<line x1="543" y1="95" x2="553" y2="95" stroke="currentColor" stroke-width="1.5" />
<line x1="543" y1="215" x2="553" y2="215" stroke="currentColor" stroke-width="1.5" />
<text x="558" y="160" fill="currentColor">p</text>
<line x1="590" y1="95" x2="590" y2="275" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<text x="598" y="190" fill="currentColor">L</text>
</svg>

### Kinematic Model

**Assumptions**

- Strings are inextensible and have negligible bending stiffness.
- Strings stay in contact and form ideal helices with radius $r$ (for two strings, $r$ equals the string radius).
- The load end does not rotate.

Unroll one helix turn onto a flat plane. It becomes a right triangle with these sides:

- hypotenuse $L$: the string length
- one leg $r\theta$: the arc length traveled around the axis for twist angle $\theta$
- other leg $p$: the remaining axial length of the twisted section

$$p(\theta) = \sqrt{L^2 - r^2\theta^2}$$

The contraction (linear displacement) is:

$$\Delta x(\theta) = L - \sqrt{L^2 - r^2\theta^2}$$

The helix angle satisfies:

$$\tan\alpha = \frac{r\theta}{p}$$

The model is valid for $r\theta < L$. As $\theta \to L/r$, $p \to 0$, which is physically unreachable because the strings overlap and coil onto themselves before that.

**Inverse kinematics** (the motor angle needed for a desired contraction):

$$\theta_d = \frac{1}{r}\sqrt{2L\,\Delta x - \Delta x^2}$$

**Small-twist approximation.** For $r\theta \ll L$:

$$\Delta x \approx \frac{r^2\theta^2}{2L}$$

Displacement grows with the **square** of the twist angle, so the actuator is very "slow" at the start, which means a very high force ratio.

### Transmission Ratio and Force Relation

Differentiate $p(\theta)$ to get the **transmission ratio** (Jacobian):

$$J(\theta) = \left|\frac{dp}{d\theta}\right| = \frac{r^2\theta}{\sqrt{L^2 - r^2\theta^2}} = \frac{r^2\theta}{p} = r\tan\alpha$$

Velocity: $\dot{x} = J(\theta)\,\dot\theta$.

From the lossless power balance $\tau\dot\theta = F\dot x$:

$$F = \frac{\tau}{J(\theta)} = \frac{\tau}{r\tan\alpha}$$

For $n$ strings each carrying tension $T$, the axial force is $F = nT\cos\alpha$, so:

$$T = \frac{F}{n\cos\alpha}$$

**Key Points**

- $J \to 0$ as $\theta \to 0$, so the ideal force gain is unbounded at zero twist. In practice friction, pretension, and string compliance dominate there, so the ideal model should not be trusted near $\theta = 0$.
- $J$ increases with twist, so the actuator gets faster but weaker per unit torque as it contracts.
- Per-string tension $T$ grows with $\alpha$ (since $\cos\alpha$ falls). Size strings for the worst-case tension, not just for $F$.
- For $n$ strings, the helix radius is $R = r_s/\sin(\pi/n)$ if strings of radius $r_s$ are packed in contact around a circle. For $n=2$ this gives $R = r_s$.

### Worked Example

**Example**

Given $L = 0.2$ m, $r = 0.5$ mm, $\tau = 10$ mN·m (lossless), and motor speed 6000 rpm.

```python
import numpy as np

L, r, tau = 0.200, 0.0005, 0.010      # m, m, N*m
w_motor = 6000 * 2*np.pi / 60          # rad/s

print("contraction  dx_mm  theta_rad  turns  J_1e-4_m/rad  F_N")
for c in [0.1, 0.2, 0.3, 0.4, 0.5]:
    p = L * (1 - c)
    dx = L - p
    theta = np.sqrt(L**2 - p**2) / r
    turns = theta / (2*np.pi)
    J = r**2 * theta / p
    F = tau / J
    print(f"{c*100:10.0f}%  {dx*1e3:6.1f}  {theta:9.1f}  {turns:5.2f}  {J*1e4:12.3f}  {F:5.2f}")

# Detail at 30 % contraction
c = 0.3
p = L*(1-c); theta = np.sqrt(L**2 - p**2)/r
J = r**2*theta/p
alpha = np.degrees(np.arctan(r*theta/p))
print(f"alpha = {alpha:.1f} deg, v_max = {J*w_motor:.2f} m/s")
```

**Output** (ideal, lossless model; computed by hand from the formulas above)

```text
contraction  dx_mm  theta_rad  turns  J_1e-4_m/rad  F_N
        10%    20.0      174.4  27.75         2.422  41.29
        20%    40.0      240.0  38.20         3.750  26.67
        30%    60.0      285.7  45.46         5.101  19.60
        40%    80.0      320.0  50.93         6.667  15.00
        50%   100.0      346.4  55.13         8.660  11.55
alpha = 45.6 deg, v_max = 0.32 m/s
```

The same motor torque gives 41 N at 10% contraction but about 12 N at 50%. The motor must also make tens of revolutions, so a multi-turn encoder or a homing routine is needed.

### Elastic (Extended) Model and Stiffness

Real strings stretch under tension. A first-order extension replaces $L$ by the loaded string length $L_s = L(1+\varepsilon)$, where $\varepsilon = T/(EA)$:

$$p = \sqrt{L_s^2 - r^2\theta^2}$$

At fixed twist $\theta$, a small change $dp$ in axial length changes the string length by $dL_s = \cos\alpha\,dp$. Neglecting the change of $\alpha$ itself (first-order approximation), the axial stiffness of the TSA is:

$$k \approx \frac{n\,E A\cos^2\alpha}{L}$$

**Key Points**

- Stiffness **falls** as twist increases (since $\cos^2\alpha$ falls).
- Two TSAs in an **antagonistic** pair can set both position and stiffness: equal pretension raises stiffness and shifts in twist change position. This is a variable-stiffness approach, shown in laboratory studies.
- [Inference] Because $k$ depends on $\alpha$, a fixed-gain controller will see changing plant dynamics across the stroke.

### Efficiency, Friction, and Hysteresis

Losses come from:

- string-on-string friction inside the twisted section
- friction in guides, bearings, and any conduit
- internal damping in the string (viscoelasticity)
- twist/untwist hysteresis, because the path on untwisting differs from the path on twisting

[Unverified] Reported efficiencies in the literature vary widely with string material, load, and twist level, so efficiency should be identified experimentally for each build rather than assumed.

Friction-aware force estimate from motor current:

$$F \approx \frac{\eta\,(k_t i - \tau_{f})}{r\tan\alpha}$$

where $k_t$ is the motor torque constant, $i$ the current, $\tau_f$ the motor-side friction torque, and $\eta$ an identified efficiency. This estimate degrades at low twist, so a load cell is recommended for accurate force control.

[Inference] Backdrivability depends on $\alpha$: a pulling load $F$ produces motor-side torque $F r \tan\alpha$, so a large $\alpha$ makes the actuator easier to backdrive, and a small $\alpha$ with friction can behave as self-locking.

### Design Components

| Component | Design notes |
| --- | --- |
| **Strings** | Typical candidates: UHMWPE (Dyneema/Spectra), aramid (Kevlar), Vectran, nylon, polyester, steel cable. [Unverified] UHMWPE is often chosen for high strength and low friction but is prone to creep; verify with the manufacturer's data. |
| **Motor** | Small, high-speed brushless or brushed DC with an encoder. Direct drive works because the TSA provides the reduction. |
| **Motor-end anchor** | Strings are clamped or knotted to the shaft or a short coupler so the shaft twists them directly. |
| **Load-end anchor** | Must prevent rotation (linear guide, slider, or constrained tendon end). A free swivel would let the strings spin without twisting. |
| **Return mechanism** | Return spring, antagonist TSA, or external load, since strings only pull. |
| **Sensing** | Motor multi-turn encoder (twist angle), load cell (tension), optional linear encoder (position). |
| **Pretension** | A small constant tension prevents slack and loop formation, especially near $\theta = 0$. |

### Failure Modes and Practical Limits

- **Overtwisting / supercoiling**: strings collapse into tangled loops when tension is too low or twist too high.
- **Fatigue and wear**: cyclic twisting abrades the strings, and end fixtures concentrate stress.
- **Creep**: permanent elongation under sustained tension changes the zero-twist length $L$, so periodic recalibration may be needed.
- **Thermal effects**: friction heats the bundle, and some polymers soften with heat. [Inference] High duty cycles at high loads are the most likely to cause this.
- **Model mismatch**: the ideal helix model assumes constant helix radius, but braided strings compress under tension, which reduces the effective $r$.
- **Limited stroke**: usable contraction is bounded by string overlap, commonly well below the geometric limit $p \to 0$.

### Control

The standard architecture uses an outer loop (position or force) and an inner loop (motor velocity/current), with the TSA kinematics as a feedforward map.

```mermaid
flowchart LR
    REF["Desired position or force"] --> CTRL["Controller with TSA model feedforward"]
    CTRL --> DRV["Motor driver"]
    DRV --> MOT["Motor"]
    MOT --> TSA["Twisted strings"]
    TSA --> LOAD["Load or tendon"]
    MOT -- "twist angle" --> ENC["Encoder"]
    LOAD -- "tension" --> LC["Load cell"]
    ENC --> CTRL
    LC --> CTRL
```

**Position control**

1. Compute $\theta_d = \frac{1}{r}\sqrt{2L\Delta x_d - \Delta x_d^2}$ as the feedforward target.
2. Add a feedback term on the measured position or twist angle (PID or similar).
3. Compensate hysteresis, for example with a friction or Prandtl–Ishlinskii-type model [Inference: one of several possible choices].

**Force/tension control**

- Use the load cell as the feedback, since the current-based estimate is unreliable at low twist.
- Gain-schedule on $\theta$ because the plant gain $1/J(\theta)$ changes strongly over the stroke.

**Stiffness/impedance control (antagonistic pair)**

- Command a common pretension for stiffness and a differential twist for position.

### Variants

- **Two-string TSA**: the baseline configuration.
- **Multi-string TSA** ($n \ge 3$): spreads the load across more strings, so each carries less tension.
- **Sheathed/conduit TSA**: the twisted section runs inside a flexible tube to allow remote actuation, but friction rises with bend angle.
- **Antagonistic TSA pair**: provides bidirectional motion and variable stiffness.
- **Thermal coiled-polymer muscles** are a *different* technology. They twist and coil a single polymer fiber and contract by heating, whereas a TSA is driven by a motor and does not rely on thermal actuation.

### Comparison with Other Actuation Options

| Property | TSA | Tendon + pulley + geared motor | Ball screw | Hydraulic cylinder | Pneumatic muscle |
| --- | --- | --- | --- | --- | --- |
| Moving parts | Strings, motor | Gearbox, pulleys, cable | Screw, nut | Pump, valves, piston | Bladder, valves |
| Transmission ratio | Variable, nonlinear | Fixed | Fixed | Fixed by area | Nonlinear |
| Backlash | Essentially none | Gear backlash | Some | None | None |
| Weight/compactness | Very light | Moderate | Heavy | Heavy with supply | Light, needs air |
| Stroke | Limited by twist | Wide | Wide | Wide | Limited (about 25% of length) |
| Bidirectional | No (needs return) | Usually via antagonist | Yes | Yes | No |
| Main drawback | Wear, nonlinearity | Complexity | Cost, size | Leakage, supply | Compressor, control |

[Unverified] The qualitative ratings above are generalizations; verify against specific products and datasheets.

### Applications in End-Effectors

- **Tendon-driven fingers**: a TSA can pull a finger tendon directly, letting the motor sit in the palm or forearm.
- **Underactuated grippers**: one TSA can drive a differential or whiffletree mechanism for adaptive grasping.
- **Wearable hand exoskeletons and gloves**: light, quiet, and compact, which suits body-worn devices.
- **Compact rotary-to-linear conversion** where space excludes lead screws.

[Unverified] Several research groups have built TSA-driven hand prototypes. Treat specific claims of performance in published systems as needing verification against the original papers.

### Design Procedure with Numbers

**Example**: a finger actuator needs 40 mm stroke and 30 N peak force.

1. **Choose contraction ratio**: 30% → $L = 0.040/0.3 = 0.1333$ m, so $p_{min} = 0.7L = 0.0933$ m.
2. **Choose string**: radius $r = 0.4$ mm.
3. **Twist angle at full stroke**: $r\theta = L\sqrt{1-0.49} = 0.0950$ m → $\theta = 237.5$ rad ≈ 37.8 turns.
4. **Transmission ratio at full stroke**: $J = r^2\theta/p = 4.07\times10^{-4}$ m/rad.
5. **Ideal motor torque**: $\tau = FJ = 12.2$ mN·m. With an assumed efficiency $\eta = 0.7$, $\tau \approx 17.5$ mN·m. [Inference: $\eta = 0.7$ is a planning assumption to be validated by measurement.]
6. **Speed**: a 0.5 s stroke needs about $237.5/0.5 = 475$ rad/s average, ≈ 4540 rpm.
7. **String tension**: $\tan\alpha = 1.018$, $\alpha \approx 45.5^\circ$, $\cos\alpha \approx 0.70$, so $T = 30/(2\times0.70) \approx 21.4$ N per string. Select strings with a rated breaking load well above this, applying a safety factor chosen for the application (for example ≥ 5 [Inference]), and check creep and fatigue limits with the manufacturer.
8. **Add** pretension, a return spring, a non-rotating load anchor, and a load cell if force feedback is needed.
9. **Identify** $L$, $r_{eff}$, and efficiency experimentally, then tune the controller.

### Conclusion

A twisted string actuator is a compact, lightweight, gearless way to turn fast motor rotation into strong linear pulling, using the geometry $p = \sqrt{L^2 - r^2\theta^2}$ and a force gain $F = \tau/(r\tan\alpha)$ that is highest at low twist. Its strengths are simplicity, high force-to-weight, and no backlash. Its limits are one-directional action, nonlinear and load-dependent behavior, and string wear, so a careful model, string selection, and experimental identification are essential for end-effector use.

### Related Topics

- Tendon-driven finger mechanisms and underactuated grippers
- Antagonistic variable-stiffness actuation
- String and cable materials: creep, fatigue, and abrasion testing
- Hysteresis modeling and compensation for string-based transmissions
- Series elastic actuators and tension sensing
- Shape-memory alloy and thermal coiled-polymer actuators
- Pneumatic artificial muscles and soft actuators
- Wearable hand exoskeleton actuation

**Note on sources:** the formulas above are standard results from the TSA literature (for example, work by Würtz, Palli, Melchiorri, Gaponov, Popov, Ryu and colleagues). I wrote them from memory, so [Unverified] check bibliographic details and any quantitative claims against the original papers.