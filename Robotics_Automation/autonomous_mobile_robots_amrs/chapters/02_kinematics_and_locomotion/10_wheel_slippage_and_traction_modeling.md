## Wheel Slippage and Traction Modeling


### Overview

Wheel slippage occurs whenever the actual relative velocity between a wheel's contact patch and the ground deviates from the idealized "pure rolling without slipping" assumption underlying the kinematic models covered elsewhere in this chapter. Traction modeling quantifies the forces available at the wheel-ground interface under slip conditions, which is essential for Autonomous Mobile Robot (AMR) control, odometry correction, and safe operation on varied surfaces.

### Types of Slip

**Key Points**

- **Longitudinal slip**: mismatch between the wheel's rotational surface speed and the vehicle's actual translational speed along the direction of travel — occurs during acceleration (wheel spins faster than ground speed, "slip") or braking (wheel rotates slower than ground speed, "skid").
- **Lateral slip (side-slip)**: sideways sliding of the contact patch relative to the direction the wheel is pointed, occurring during turns, especially at higher speeds or with high cornering force demand — the source of the **slip angle** in vehicle dynamics models.
- **Skid-steering scrub**: a distinct, geometrically-forced form of slip present in differential-drive and tracked skid-steer systems even during nominally "ideal" turning, since a fixed (non-steerable) wheel/track cannot align with the instantaneous turning radius (already introduced in this chapter's tracked/hybrid locomotion coverage).

### Longitudinal Slip Ratio

The standard quantity for characterizing longitudinal slip is the **slip ratio** $\lambda$, comparing wheel surface speed $\omega r$ (angular velocity × effective rolling radius) to vehicle ground speed $v$:

**During driving/acceleration** (wheel surface speed exceeds ground speed):

$$\lambda = \frac{\omega r - v}{\omega r}, \quad \omega r > v$$

**During braking** (ground speed exceeds wheel surface speed):

$$\lambda = \frac{\omega r - v}{v}, \quad v > \omega r$$

**Key Points**

- $\lambda = 0$ corresponds to pure rolling (no slip); $\lambda = 1$ under driving corresponds to full wheel spin with zero vehicle motion (wheelspin); $\lambda = -1$ under braking corresponds to a fully locked, skidding wheel.
- Slip ratio is unitless and dimensionless by construction, making it directly comparable across different wheel sizes, vehicle masses, and speeds — this is why it (rather than raw slip velocity) is the standard variable in most traction/friction models.

### The Slip–Friction (Tire) Curve

**Key Points**

- Available longitudinal traction force is **not** a simple linear or constant function of slip ratio — it follows a characteristic curve: force rises approximately linearly with slip ratio at small $\lambda$ (elastic micro-slip regime, where the tire/wheel material deforms locally without gross sliding), reaches a **peak** at some optimal slip ratio $\lambda^*$ (commonly in the range of roughly 0.1–0.2 for pneumatic tires, though this value is surface- and wheel-material dependent), and then **decreases** for larger slip ratios as the contact patch transitions to gross sliding (kinetic friction regime, generally lower than the peak static/combined friction available near $\lambda^*$).
- This non-monotonic curve is the fundamental reason **traction control** and **anti-lock braking (ABS)**-style algorithms exist: the goal is to regulate slip ratio toward $\lambda^*$ (maximizing available force) rather than allowing full lockup/spinning, which would place the wheel in the lower-traction sliding regime.
- [Inference] The precise shape and peak location of this curve is highly dependent on wheel/tire material, surface material, surface contamination (water, oil, dust), and normal load — commonly fitted using empirical models (e.g., the **Pacejka "Magic Formula"** tire model) rather than derived from first principles alone.

### Pacejka Magic Formula (Simplified Form)

A widely used empirical model for the longitudinal force–slip relationship:

$$F_x(\lambda) = D \sin\left(C \arctan\left(B\lambda - E(B\lambda - \arctan(B\lambda))\right)\right)$$

where $B$ (stiffness factor), $C$ (shape factor), $D$ (peak force value), and $E$ (curvature factor) are empirically fitted coefficients specific to a given wheel/surface combination.

**Key Points**

- While originally developed for pneumatic automotive tires, simplified or re-parameterized variants of this general S-shaped curve form are commonly adapted for AMR wheel/caster traction modeling in simulation and control design, particularly for AMRs operating at higher speed or under heavy acceleration/deceleration demands.
- For most low-speed, hard-flooring indoor AMR applications, the operating slip ratios remain small and well within the linear (elastic) region of the curve, making a simplified linear friction model often adequate; the full nonlinear curve becomes more relevant for outdoor, high-speed, or loose-surface AMR operation.

### Coulomb Friction and the Friction Ellipse

**Key Points**

- The simplest traction bound comes from Coulomb friction: maximum available force is bounded by $F_{\max} = \mu N$, where $\mu$ is the coefficient of friction and $N$ is the normal (vertical) load at the contact patch.
- When both longitudinal ($F_x$) and lateral ($F_y$) forces are demanded simultaneously (e.g., accelerating while turning), the combined force is bounded not by two independent limits but by a **friction ellipse** (or friction circle, in the isotropic case):

$$\left(\frac{F_x}{\mu_x N}\right)^2 + \left(\frac{F_y}{\mu_y N}\right)^2 \le 1$$

- This is a critical practical consideration for AMR motion planning: an AMR cannot simultaneously demand maximum braking force and maximum turning force — the combined vector must remain within the friction ellipse, or the wheel will slip in an uncontrolled direction. Trajectory optimizers for higher-speed AMRs (e.g., outdoor delivery robots) increasingly incorporate this constraint explicitly rather than treating longitudinal and lateral force limits independently.

### System Diagram: Slip Ratio vs. Traction Force Curve

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Longitudinal Slip–Traction Curve (svg_diagram)</text>

<line x1="80" y1="330" x2="620" y2="330" stroke="#333" stroke-width="2" />
<line x1="80" y1="330" x2="80" y2="60" stroke="#333" stroke-width="2" />
<text x="620" y="355" text-anchor="end" font-size="12">Slip ratio λ</text>
<text x="55" y="70" font-size="12">Force</text>


<path d="M80,330 C 150,250 220,90 300,80 C 380,75 450,130 550,220 C 580,250 600,270 620,290" fill="none" stroke="`#1f6feb`" stroke-width="3" />


<circle cx="300" cy="80" r="5" fill="#e05d44" />
<line x1="300" y1="80" x2="300" y2="330" stroke="#e05d44" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="300" y="345" text-anchor="middle" font-size="11" fill="#e05d44">λ* (peak traction)</text>

<text x="180" y="200" font-size="11" fill="#555">Elastic / micro-slip</text>

<text x="180" y="215" font-size="11" fill="#555">(linear region)</text>

<text x="480" y="180" font-size="11" fill="#555">Gross sliding</text>

<text x="480" y="195" font-size="11" fill="#555">(reduced traction)</text>

</svg>

### Effects of Slip on Odometry and Control

**Key Points**

- Wheel encoder-based odometry assumes pure rolling (zero slip); any slippage directly introduces **odometry error** that accumulates over time (dead-reckoning drift), since the integrated wheel rotation over-reports (during wheelspin) or under-reports (during skidding) actual traveled distance.
- This is a primary motivation for **sensor fusion** in AMR localization stacks: combining wheel odometry with IMU data, LiDAR scan-matching, or visual odometry to detect and correct for slip-induced drift, since slip events are often difficult to detect from wheel encoder data alone (a spinning wheel and a correctly-rolling wheel can report identical encoder readings).
- **Slip detection** approaches include comparing wheel-odometry-predicted velocity against IMU-measured acceleration/velocity, cross-checking left/right or front/rear wheel speed consistency (for multi-wheel platforms) against the expected kinematic model, and, in more advanced implementations, dedicated force/torque sensing or motor current monitoring to infer unexpectedly low resistance (indicative of spinning) or unexpectedly high resistance (indicative of a stall/obstruction).

### Worked Example: Slip Ratio Calculation

**Example**

Given: a wheel with effective rolling radius $r = 0.075\ \text{m}$ spinning at $\omega = 12\ \text{rad/s}$ (giving wheel surface speed $\omega r = 0.9\ \text{m/s}$), while the AMR's actual measured ground speed (via independent sensing, e.g., visual odometry) is $v = 0.7\ \text{m/s}$.

Since $\omega r > v$, this is the driving/acceleration case:

$$\lambda = \frac{\omega r - v}{\omega r} = \frac{0.9 - 0.7}{0.9} = \frac{0.2}{0.9} \approx 0.222$$

**Output**

A slip ratio of approximately 0.222 indicates the wheel is operating past the typical peak-traction region for many wheel/floor combinations (often around $\lambda^* \approx 0.1$–$0.15$) — suggesting the AMR's drive controller is commanding more wheel speed than the surface can convert to forward motion without excess slip, a candidate trigger for a traction-control algorithm to reduce commanded wheel torque/speed back toward the peak-traction region.

### Traction Control Loop

```mermaid
flowchart TD
    A[Wheel encoder: measure omega] --> B[Compute wheel surface speed: omega times r]
    C[Independent ground speed estimate: IMU, visual odometry, or fused estimate] --> D[Compute slip ratio lambda]
    B --> D
    D --> E{Lambda near or past peak lambda star?}
    E -->|Within safe margin| F[Continue current torque/speed command]
    E -->|Excessive slip detected| G[Reduce commanded torque or speed]
    G --> H[Re-evaluate slip ratio next control cycle]
    F --> H
    H --> A
```

### Surface and Environmental Factors

**Key Points**

- Available traction (both peak force magnitude and the slip ratio at which peak occurs) varies substantially with floor material (concrete, tile, epoxy coating, carpet), contamination (dust, moisture, oil residue), and wheel material (rubber compound hardness, polyurethane, hard plastic/nylon casters).
- AMR fleets operating across mixed or variable flooring conditions (e.g., warehouse-to-outdoor-yard transitions) benefit from **adaptive traction models** that estimate the effective friction coefficient online (rather than relying on a single fixed design-time value), since a traction controller tuned for one surface can perform poorly (either overly conservative or unsafely aggressive) on another.
- [Inference] Precise real-time friction coefficient estimation onboard a commercial AMR is generally approached via indirect inference (comparing commanded vs. achieved motion) rather than direct physical sensing, since dedicated friction sensors are uncommon in typical AMR hardware configurations.

### Comparison: Slip Considerations Across Drive Types

| Drive type | Primary slip concern | Typical mitigation |
| --- | --- | --- |
| Differential drive | Longitudinal slip during accel/decel; minimal turning scrub | Slip ratio monitoring, IMU-fused odometry |
| Ackermann | Lateral slip angle at speed; longitudinal slip under braking | Friction ellipse-aware trajectory limits, ABS-style braking control |
| Mecanum/omni | Roller-induced slip inherent to design (structural, not incidental) | Reduced reliance on wheel odometry; fusion-heavy localization |
| Tracked (skid-steer) | Large forced scrub slip during any turn | Empirically-tuned turning models; fusion-heavy localization |

**Related Topics**

- Differential drive kinematics
- Tracked and hybrid locomotion systems
- Sensor fusion for odometry correction (IMU, visual odometry, LiDAR scan-matching)
- Pacejka tire model and empirical friction curve fitting
- Traction control and anti-lock braking algorithm design
- Friction coefficient estimation methods for mobile robots