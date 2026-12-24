## Slip and Torque-Speed Curves

### Overview

Slip is the quantitative measure of relative speed between an induction motor's rotor and its stator's Rotating Magnetic Field, and it is the single variable that governs nearly all steady-state performance characteristics of an induction machine: torque, current, power factor, efficiency, and rotor frequency. The torque-speed (or torque-slip) curve is the primary graphical tool for characterizing motor behavior across its full operating range, from standstill to synchronous speed. This document derives the slip-torque relationship from the equivalent circuit, characterizes key curve regions, and covers the influence of rotor design and control on curve shape.

### Slip: Definition and Range

$$s = \frac{n_s - n_r}{n_s}$$

where $n_s = 120f/P$ is synchronous speed and $n_r$ is actual mechanical rotor speed.

**Key Points**

- $s = 1$ at standstill ($n_r = 0$): maximum relative motion, maximum induced rotor EMF and rotor frequency ($f_r = f$).
- $s = 0$ at synchronous speed ($n_r = n_s$): no relative motion, zero induced EMF, zero torque — an unreachable idealized limit for an induction motor under load.
- $s < 0$ (rotor driven faster than synchronous speed by an external prime mover): the machine operates as an **induction generator**, feeding power back into the supply.
- $s > 1$ (rotor driven backward relative to the field): **plugging** region, used for rapid braking, at the cost of very high current and heat dissipation.

Rotor-induced frequency scales directly with slip:

$$f_r = s \cdot f$$

### Torque as a Function of Slip: Derivation

From the per-phase equivalent circuit (stator resistance $R_1$, stator leakage reactance $X_1$, rotor resistance referred to stator $R_2'$, rotor leakage reactance referred to stator $X_2'$, supply phase voltage $V_1$), the referred rotor current is:

$$I_2' = \frac{V_1}{\sqrt{\left(R_1 + \dfrac{R_2'}{s}\right)^2 + (X_1+X_2')^2}}$$

Developed torque (from air-gap power divided by synchronous angular speed) is:

$$T = \frac{3}{\omega_s}\cdot I_2'^2 \cdot \frac{R_2'}{s} = \frac{3 V_1^2}{\omega_s}\cdot\frac{R_2'/s}{\left(R_1+\dfrac{R_2'}{s}\right)^2+(X_1+X_2')^2}$$

This single equation governs the entire torque-slip curve and is the analytical basis for every named region and limit described below.

### Key Regions of the Torque-Slip Curve

**Key Points**

- **Starting torque** ($s=1$): substituting $s=1$ into the torque equation gives the torque developed at standstill; magnitude depends strongly on $R_2'$ — higher rotor resistance shifts this value upward, as covered under the deep-bar and double-cage rotor discussion below.
- **Pull-up torque**: the local minimum torque occurring during acceleration between standstill and breakdown torque, typically the limiting design constraint for accelerating high-inertia loads through the initial speed range.
- **Breakdown (pull-out) torque** $T_{max}$: found by differentiating $T$ with respect to $s$ and setting the result to zero, yielding the slip at maximum torque:

$$s_{max} = \frac{R_2'}{\sqrt{R_1^2+(X_1+X_2')^2}}$$

Substituting back gives the maximum torque magnitude, notably **independent of $R_2'$**:

$$T_{max} = \frac{3V_1^2}{2\omega_s\left(R_1+\sqrt{R_1^2+(X_1+X_2')^2}\right)}$$

- This independence of $T_{max}$ from rotor resistance is a key design insight: changing $R_2'$ shifts *where* (at what slip) breakdown torque occurs, but not its magnitude — useful in high-resistance rotor designs intended to move breakdown torque closer to standstill for higher starting torque.
- **Rated (full-load) torque**: torque delivered at the manufacturer's rated slip, generally 1%–5% for standard NEMA Design B motors, corresponding to the normal, stable, efficient operating point.
- **Linear (low-slip) region**: for small $s$, the torque equation approximates to $T \approx \dfrac{3V_1^2 s}{\omega_s R_2'}$ — torque increases approximately linearly with slip near synchronous speed, the region in which the motor spends essentially all of its normal running life.

### Diagram: Torque-Slip Curve Regions

```mermaid
flowchart LR
    A["s = 1 (Standstill)<br/>Starting Torque"] --> B["Pull-up Torque<br/>(local minimum)"]
    B --> C["s = s_max<br/>Breakdown/Pull-out Torque<br/>(global maximum)"]
    C --> D["Rated Point<br/>s = 0.01-0.05<br/>Linear Region"]
    D --> E["s = 0 (Synchronous)<br/>Torque = 0"]
```

### Diagram: Torque vs. Slip and Speed (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 350">
<title>Induction Motor Torque-Slip Curve (svg_diagram)</title>
<line x1="60" y1="300" x2="470" y2="300" stroke="#333" stroke-width="2" />
<line x1="60" y1="300" x2="60" y2="30" stroke="#333" stroke-width="2" />
<text x="230" y="330" font-size="13" fill="#333">Slip (s): 1 -&gt; 0 / Speed: 0 -&gt; ns</text>
<text x="15" y="170" font-size="13" fill="#333" transform="rotate(-90 15 170)">Torque</text>
<path d="M 460 260 C 400 60, 340 40, 300 90 C 260 150, 200 220, 60 250" stroke="#c0392b" stroke-width="3" fill="none" />
<circle cx="460" cy="260" r="5" fill="#2980b9" />
<text x="420" y="285" font-size="11" fill="#2980b9">Starting (s=1)</text>
<circle cx="300" cy="90" r="5" fill="#27ae60" />
<text x="305" y="75" font-size="11" fill="#27ae60">Breakdown Torque</text>
<circle cx="400" cy="140" r="5" fill="#8e44ad" />
<text x="405" y="135" font-size="11" fill="#8e44ad">Pull-up Torque</text>
<circle cx="90" cy="242" r="5" fill="#e67e22" />
<text x="65" y="265" font-size="11" fill="#e67e22">Rated Point</text>
<circle cx="60" cy="250" r="4" fill="#333" />
<text x="30" y="245" font-size="11" fill="#333">s=0</text>
</svg>

### Effect of Rotor Resistance on Curve Shape

**Key Points**

- Increasing $R_2'$ shifts $s_{max}$ (per its formula above) to a higher slip value, moving breakdown torque closer to standstill — this raises starting torque at the cost of higher rated-slip operation (lower efficiency, since rotor copper loss $= s \cdot P_{ag}$ increases with rated slip) and reduced speed regulation.
- **Deep-bar rotors**: rotor bars are cut deep into the rotor core; at high slip frequency (near standstill, where $f_r \approx f$), skin effect confines current to the upper portion of the bar, raising effective resistance and improving starting torque, while at low slip frequency (near synchronous speed) skin effect diminishes and the full bar cross-section conducts, giving low effective resistance and good running efficiency — an inherent, frequency-dependent self-adjusting mechanism requiring no external switching.
- **Double-cage rotors**: two concentric sets of bars — an outer, high-resistance/low-reactance cage dominating at high slip (starting), and an inner, low-resistance/high-reactance cage dominating at low slip (running) — achieve a similar effect to deep-bar rotors through explicit dual conduction paths rather than continuous skin-effect variation.
- **Wound-rotor motors** achieve the same effect via externally switched resistance banks, offering a tunable, steppable version of the same principle, as introduced under Induction Motor Construction and Operation.

### NEMA Design Classes and Curve Shape

| NEMA Design | Starting Torque | Starting Current | Breakdown Torque | Slip at Rated Load | Typical Application |
| --- | --- | --- | --- | --- | --- |
| Design A | Normal | High | High | Low (<5%) | General purpose, low starting-torque loads |
| Design B | Normal | Normal (moderate) | Normal | Low (<5%) | Most common industrial default (pumps, fans) |
| Design C | High | Normal | Normal | Low-moderate | High-inertia/high-breakaway-torque starting loads |
| Design D | Very high | Low | N/A (torque rises monotonically to standstill) | High (5–13%+) | Punch presses, cranes, hoists — high slip tolerance |

### Effect of Supply Voltage on the Torque-Slip Curve

Because torque scales with $V_1^2$ in the derived equation, torque at any given slip is proportional to the square of applied voltage:

$$T \propto V_1^2$$

**Example**

If rated torque at 100% voltage is $T_0$, a voltage sag to 90% of rated value produces:

$$T = T_0 \times (0.9)^2 = 0.81\,T_0$$

An 11% voltage sag under this idealization yields a 19% torque reduction — this sensitivity is why voltage dips during motor starting (from inrush current-induced sag) can measurably impair starting torque margins, particularly relevant to Direct-On-Line starting as discussed under Induction Motor Construction and Operation.

### Effect of Frequency and V/f Control on the Curve Family

**Key Points**

- Changing supply frequency $f$ shifts synchronous speed $n_s$ proportionally, translating the entire torque-slip curve along the speed axis.
- Maintaining a constant $V/f$ ratio while varying frequency keeps air-gap flux density approximately constant, preserving breakdown torque magnitude across the operating speed range — the standard basis of scalar VFD control referenced under Induction Motor Construction and Operation.
- At very low frequencies, stator resistance $R_1$ becomes non-negligible relative to the (now small) reactance terms, degrading the constant-torque assumption unless voltage boost compensation is applied — a practical limitation of simple V/f control at low speed.

### Slip's Role in Losses and Efficiency

Rotor copper loss is directly proportional to slip and air-gap power (derived under Induction Motor Construction and Operation):

$$P_{rcl} = s \cdot P_{ag}$$

**Key Points**

- This relationship means operating at high slip is inherently inefficient: at $s=0.5$, fully half of the air-gap power is dissipated as rotor heat rather than converted to mechanical output.
- It directly explains why high-slip designs (NEMA Design D, high-resistance rotors) trade running efficiency for starting torque capability, and why sustained high-slip operation (e.g., a motor stalled or heavily overloaded near breakdown torque) causes rapid rotor overheating.

**Related Topics**

- Rotating Magnetic Field Fundamentals
- Induction Motor Construction and Operation
- NEMA Motor Design Classes and Selection Criteria
- Deep-Bar and Double-Cage Rotor Design
- Variable Frequency Drive V/f Control Curves
- Voltage Sag Effects on Motor Starting Torque
- Wound-Rotor External Resistance Speed Control