## Torque, Speed, and Power Tradeoffs

### Overview

Torque, speed, and power are fundamentally linked physical quantities that define the operating envelope of any Autonomous Mobile Robot (AMR) actuator. Understanding their tradeoffs — governed by the underlying torque-speed curve, gearing, and power/thermal limits — is essential for selecting motors and gearboxes appropriately (as introduced earlier in this chapter) and for recognizing why an AMR cannot simultaneously achieve arbitrary combinations of speed, torque, and duration.

### The Fundamental Power Relationship

**Key Points**

- Mechanical power is the product of torque and angular velocity: $P = \tau \, \omega$ — for a fixed power capability, torque and speed trade off inversely: doubling available torque at constant power halves available speed, and vice versa.
- This relationship is why a single figure ("this motor has X watts of power") is insufficient to characterize an actuator's suitability for a task — the *distribution* of that power across the torque-speed operating range (governed by the torque-speed curve, introduced under motor selection) determines whether a given torque/speed combination is actually achievable.
- For translational (rather than rotational) motion, the analogous relationship is $P = F \, v$ (force × linear velocity) — directly relevant when relating wheel/drivetrain power to AMR forward force and speed via the wheel radius and any gear reduction.

### The Torque-Speed Curve Revisited

**Key Points**

- As introduced under motor selection, a DC-type motor's torque output decreases approximately linearly with speed, from a maximum (stall) torque at zero speed to zero torque at the motor's no-load speed.
- **Power is therefore zero at both extremes** of the torque-speed curve (zero speed → zero power despite maximum torque; zero torque at no-load speed → zero power despite maximum speed) and reaches a **maximum at the midpoint** of the curve (for an idealized linear torque-speed relationship, peak power occurs at exactly 50% of no-load speed and 50% of stall torque).
- This means the point of **maximum available power is not the same operating point as maximum torque or maximum speed** — a critical distinction for AMR applications requiring different figures of merit (e.g., maximum hill-climbing torque at low speed vs. maximum power for fastest possible acceleration through a working range).

### Power Curve Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Torque, Speed, and Power vs. Operating Point (svg_diagram)</text>
<line x1="80" y1="320" x2="620" y2="320" stroke="#333" stroke-width="2" />
<line x1="80" y1="320" x2="80" y2="60" stroke="#333" stroke-width="2" />
<text x="620" y="345" text-anchor="end" font-size="12">Speed</text>
<text x="55" y="70" font-size="12">Torque / Power</text>

<line x1="80" y1="90" x2="580" y2="300" stroke="#1f6feb" stroke-width="3" />
<text x="90" y="82" font-size="11" fill="#1f6feb">Torque (linear decrease)</text>

<path d="M80,300 Q 330,140 580,300" fill="none" stroke="#e05d44" stroke-width="3" />
<text x="420" y="150" font-size="11" fill="#e05d44">Power (peaks at midpoint)</text>

<line x1="330" y1="60" x2="330" y2="320" stroke="#999" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="330" y="335" text-anchor="middle" font-size="11">50% speed / 50% torque</text>
<circle cx="330" cy="188" r="5" fill="#e05d44" />
<text x="330" y="175" text-anchor="middle" font-size="11" fill="#e05d44">Peak power point</text>
</svg>

### Effect of Gearing on Torque-Speed-Power

**Key Points**

- Gearing (per the reduction relationships established under gearbox design) reshapes the *apparent* torque-speed curve seen at the output shaft: reduction ratio $N$ scales output torque up by $N$ (times gearbox efficiency $\eta$) while scaling output speed down by $1/N$ — but the *power* at the output is unchanged from motor-shaft power except for the efficiency loss ($P_{\text{out}} = \eta \, P_{\text{in}}$).
- This is the core insight underlying gearbox selection: **gearing does not create torque or speed capability from nothing** — it only trades one for the other (at a small efficiency cost), meaning the achievable output power envelope is fundamentally bounded by the motor's own power rating, not by gear ratio choice.
- Selecting a gear ratio is therefore equivalent to choosing *where along the motor's fixed power curve* the application will operate — a high ratio moves the effective operating point toward high-torque/low-speed, a low ratio toward low-torque/high-speed, but total available power at any given operating point remains capped by the motor's inherent power rating (minus losses).

### Continuous vs. Peak Power/Torque Ratings

**Key Points**

- **Continuous power/torque rating**: the sustained output achievable indefinitely without exceeding the motor's thermal limits (winding temperature rise from resistive/copper losses balanced against heat dissipation to the environment).
- **Peak power/torque rating**: a substantially higher, short-duration capability (often 3–10× continuous rating) achievable only briefly before thermal limits are exceeded — governed by the motor's **thermal time constant** (how quickly internal temperature rises under a given overload and how quickly it dissipates once the overload ends).
- AMR duty-cycle characterization is essential for correctly applying these ratings: an application with brief, infrequent high-torque demands (e.g., momentary obstacle traversal) can safely exploit peak ratings, while a continuously-loaded application (e.g., sustained uphill travel) must be sized to the continuous rating regardless of the motor's peak capability — sizing to peak ratings for a sustained-load application is a common and consequential design error leading to premature thermal failure.

### Thermal Limiting and Duty Cycle

A simplified thermal model treats the motor as a first-order thermal system, with temperature rise driven by resistive power dissipation $I^2 R$ and cooled proportionally to the temperature difference from ambient:

$$C_{\text{th}} \frac{dT}{dt} = I^2 R - \frac{T - T_{\text{amb}}}{R_{\text{th}}}$$

where $C_{\text{th}}$ is thermal capacitance, $R_{\text{th}}$ is thermal resistance to ambient, and $T_{\text{amb}}$ is ambient temperature.

**Key Points**

- For a repetitive intermittent duty cycle (a defined fraction of time at high load, the remainder at low/no load), the sustainable average current/torque over the cycle is bounded by the **RMS current** over the full cycle period relative to the continuous current rating, not the peak current alone — a duty cycle with brief very-high peaks and longer cooling periods can sustain a higher peak-to-continuous ratio than a duty cycle with the same peak sustained over a larger fraction of the cycle.
- This RMS-based sizing approach (commonly formalized via **duty-cycle-derated continuous torque calculations** in motor manufacturer datasheets) is the standard method for correctly sizing a motor for cyclic AMR loads (e.g., repeated acceleration/deceleration cycles in stop-and-go warehouse operation) rather than sizing to either the peak or a naive time-averaged value alone.

### Worked Example: Selecting Operating Point on the Torque-Speed Curve

**Example**

Given: a motor with stall torque $\tau_{\text{stall}} = 2.0\ \text{N·m}$ and no-load speed $\omega_{\text{no-load}} = 400\ \text{rad/s}$, modeled with an idealized linear torque-speed relationship. Required operating point: continuous torque $\tau_{\text{req}} = 0.6\ \text{N·m}$.

Linear torque-speed relationship: $\tau(\omega) = \tau_{\text{stall}}\left(1 - \dfrac{\omega}{\omega_{\text{no-load}}}\right)$

Solving for speed at the required torque:

$$0.6 = 2.0\left(1 - \frac{\omega}{400}\right) \implies 1 - \frac{\omega}{400} = 0.3 \implies \omega = 0.7 \times 400 = 280\ \text{rad/s}$$

Resulting power at this operating point:

$$P = \tau \, \omega = 0.6 \times 280 = 168\ \text{W}$$

Maximum available power (at the 50%/50% midpoint, for comparison):

$$P_{\max} = \tau_{\text{stall}}/2 \times \omega_{\text{no-load}}/2 = 1.0 \times 200 = 200\ \text{W}$$

**Output**

At the required operating point, the motor delivers 168 W — approximately 84% of its theoretical maximum power capability of 200 W — indicating this operating point sits reasonably close to (though not exactly at) the motor's peak-power region, a generally favorable sizing outcome balancing torque margin against efficient use of the motor's available power capacity.

### Tradeoff Decision Flow

```mermaid
flowchart TD
    A[Application requirement: torque, speed, duty cycle] --> B{Duty cycle type}
    B -->|Continuous/sustained load| C[Size to continuous torque/power rating]
    B -->|Intermittent/brief peaks| D[Size using RMS-equivalent torque over duty cycle]
    C --> E[Select gear ratio to place operating point on torque-speed curve]
    D --> E
    E --> F{Operating point near peak power region?}
    F -->|Yes| G[Efficient power utilization - proceed]
    F -->|No, far from peak power| H[Reconsider motor size, gear ratio, or KV rating]
    H --> E
    G --> I[Verify thermal margin under actual duty cycle]
```

### Comparison: Optimizing for Different Objectives

| Design objective | Favored operating region | Practical implication |
| --- | --- | --- |
| Maximum hill-climbing / obstacle traversal torque | Low speed, near-stall torque | Higher gear ratio, accept lower top speed |
| Maximum top speed | Near no-load speed, low torque | Lower gear ratio, accept reduced torque margin |
| Maximum acceleration / fastest point-to-point motion | Near peak-power midpoint | Gear ratio chosen to place cruise operating point near 50% of curve |
| Maximum efficiency at a fixed cruise speed | Wherever motor efficiency (not power) peaks — often *not* at peak-power point | May require a different, often higher, gear ratio than the peak-power choice, trading some power headroom for reduced current draw and heat at the actual sustained operating point |

### Practical Implementation Notes

**Key Points**

- **Efficiency and power are not maximized at the same operating point** — motor efficiency (mechanical power out / electrical power in) typically peaks at a different torque-speed combination than raw power output, since efficiency also depends on the ratio of useful mechanical power to resistive/core losses, which does not scale identically with the linear torque-speed relationship. AMR designs prioritizing battery life (e.g., long-duration fleet operation) may therefore deliberately select a gear ratio favoring efficiency over peak power delivery.
- [Inference] The exact location and sharpness of the efficiency-optimal operating point relative to the peak-power point is motor-design-specific (varying with winding resistance, core losses, and magnetic design) rather than a fixed universal offset applicable to all motor types.
- Torque-speed-power tradeoffs discussed here apply identically whether analyzing a drive-wheel motor (established via the rigid-body dynamics torque requirements earlier in this chapter) or a manipulator joint actuator, making this framework a general tool applicable across all actuated degrees of freedom on an AMR platform.

**Related Topics**

- Motor types and selection criteria
- DC motor modeling and control
- Gearbox and transmission design
- Rigid body dynamics for mobile robots
- Thermal management for continuous-duty drivetrains
- Battery and power electronics sizing for AMR drivetrains