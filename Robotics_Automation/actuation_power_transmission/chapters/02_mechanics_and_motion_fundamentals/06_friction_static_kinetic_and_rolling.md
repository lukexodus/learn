## Friction: Static, Kinetic, and Rolling


### Overview

Friction is the resistive force that opposes relative motion or the tendency toward relative motion between two contacting surfaces. In actuation and power transmission systems, friction is simultaneously a design challenge (a loss mechanism reducing efficiency, generating heat, and complicating precise control) and a design necessity (enabling traction in belt drives, clamping in brakes, and self-locking in worm gears). Understanding the distinct behaviors of static, kinetic, and rolling friction is essential for accurate actuator sizing and transmission efficiency prediction.

### Static Friction

**Static friction** is the resistive force that prevents relative sliding between two surfaces in contact while they remain stationary relative to each other, up to a maximum threshold value. Static friction is a reactive force — it adjusts in magnitude (from zero up to its maximum) to exactly balance any applied force, as long as that applied force does not exceed the maximum static friction capacity:

$$F_{s} \leq \mu_s N$$

where $\mu_s$ is the coefficient of static friction and $N$ is the normal force pressing the surfaces together. Once an applied force exceeds $\mu_s N$, the surfaces begin to slide, and the friction regime transitions to kinetic friction. This threshold behavior is directly relevant to actuator sizing for breakaway conditions — the force/torque required to initiate motion from rest is typically governed by static friction and is often higher than the force required to sustain motion once moving.

### Kinetic (Dynamic/Sliding) Friction

**Kinetic friction** is the resistive force acting between two surfaces already in relative sliding motion, given by:

$$F_k = \mu_k N$$

where $\mu_k$ is the coefficient of kinetic friction. In most material pairings, $\mu_k < \mu_s$, meaning less force is required to sustain sliding motion than to initiate it — the physical basis for the commonly observed "breakaway" or "stiction" effect where a system requires a torque/force spike to start moving, followed by a drop in required force once motion begins.

```mermaid
flowchart TD
    A[Applied Force Increases] --> B{Force > mu_s * N?}
    B -->|No| C["Static Friction<br/>F_s = Applied Force<br/>(body remains stationary)"]
    B -->|Yes| D["Motion Begins<br/>Transition to Kinetic Friction"]
    D --> E["Kinetic Friction<br/>F_k = mu_k * N<br/>(typically less than mu_s * N)"]
```

### Rolling Friction

**Rolling friction** (rolling resistance) is the resistive force opposing the motion of a body rolling over a surface, arising primarily from deformation of the contacting surfaces (not from sliding, as in static/kinetic friction) as the rolling body's contact patch continuously compresses and relaxes material ahead of and behind the contact point. Rolling friction is characterized by a rolling resistance coefficient $\mu_r$ (dimensionally distinct from sliding friction coefficients, sometimes expressed as a dimensionless coefficient or as an effective distance):

$$F_r = \mu_r N$$

Rolling friction coefficients are typically one to two orders of magnitude smaller than kinetic sliding friction coefficients for comparable material pairs, which is the fundamental reason rolling-element bearings (ball and roller bearings) are used throughout actuation and transmission systems in preference to plain sliding bearings wherever feasible — substantially reducing friction losses and heat generation at rotating interfaces.

### Coefficient of Friction: Typical Values

[Inference] The following values represent commonly cited general engineering reference ranges; actual friction coefficients depend strongly on surface finish, contamination, lubrication state, temperature, and specific material composition, and should be verified against material-specific test data for precision applications.

| Material Pair | Approximate $\mu_s$ | Approximate $\mu_k$ |
| --- | --- | --- |
| Steel on steel (dry) | 0.5–0.8 | 0.4–0.6 |
| Steel on steel (lubricated) | 0.05–0.15 | 0.03–0.1 |
| Rubber on dry concrete | 0.6–1.0 | 0.5–0.8 |
| PTFE (Teflon) on steel | 0.04–0.1 | 0.04 |
| Bronze on steel (lubricated) | 0.1–0.2 | 0.08–0.15 |

### Friction's Role Across Actuation and Transmission Domains

- **Bearings**: rolling-element bearings minimize friction losses at rotating shaft supports; plain (sliding/journal) bearings rely on kinetic and boundary/hydrodynamic lubrication friction regimes, often with higher losses but lower cost and simpler construction.
- **Gear meshes**: sliding friction occurs at gear tooth contact (particularly pronounced in worm gears due to their high sliding-to-rolling contact ratio), directly explaining why worm gear stages exhibit substantially lower efficiency than spur or helical gear stages.
- **Belt drives**: friction (traction) between belt and pulley is the mechanism by which power is transmitted in conventional V-belt and flat-belt drives; insufficient friction capacity relative to transmitted torque causes belt slip, while synchronous (toothed) belts instead rely on positive tooth engagement rather than friction alone.
- **Brakes and clutches**: intentionally exploit high-friction material pairings (friction linings against steel or cast iron) to convert kinetic energy to heat for stopping or engaging power transmission.
- **Self-locking mechanisms**: worm gears and low-lead-angle screws exploit the relationship between friction angle and thread/tooth lead angle — when the friction angle exceeds the lead angle, the mechanism cannot be backdriven by force applied at the output, a direct application of static friction theory.
- **Linear guides and slides**: friction in linear bearing systems (ball/roller linear guides vs. plain bushings) directly affects required actuator force and achievable positioning precision, particularly at low velocities where stiction effects are most pronounced.

### Friction Angle and Self-Locking Condition

The **friction angle** ($\phi$) relates the coefficient of friction to a geometric threshold angle:

$$\phi = \arctan(\mu_s)$$

For a screw thread or worm gear, self-locking occurs when the thread/tooth lead angle $\lambda$ is less than the friction angle:

$$\lambda < \phi \implies \text{self-locking}$$

This relationship formalizes the design principle referenced throughout power transmission and Newton's-first-law discussions: self-locking transmission elements are deliberately designed with a lead angle below the friction angle for the relevant material pairing, trading transmission efficiency for the ability to hold position without continuous actuator power.

### System-Level Framing

**Key Points**

- Static friction is a reactive, threshold-limited force (up to $\mu_s N$), while kinetic friction is a fixed-magnitude force ($\mu_k N$) once sliding begins, with $\mu_s$ typically exceeding $\mu_k$ — the physical basis for the breakaway torque/force spike observed when initiating motion from rest.
- Rolling friction coefficients are substantially lower than sliding friction coefficients for comparable materials, explaining the widespread preference for rolling-element bearings and ball/roller screws over plain sliding contacts in precision and efficiency-sensitive actuation applications.
- Self-locking transmission behavior (in worm gears and low-lead screws) is a direct, quantifiable consequence of the relationship between friction angle and thread/tooth lead angle, not simply a qualitative design choice.
- Friction plays both a beneficial role (traction in belts, engagement in brakes/clutches, self-locking) and a detrimental role (efficiency loss, heat generation, control nonlinearity) depending on where in the system it occurs, making friction management a central and domain-spanning consideration in actuation system design.
- Actuator sizing must account for static (breakaway) friction separately from kinetic (running) friction, since the peak torque/force required to initiate motion from rest can exceed the torque/force required to sustain motion, particularly in systems with significant stiction.

### Illustrative Example

A linear slide with a 20 kg load uses a plain sliding bearing with $\mu_s = 0.3$ and $\mu_k = 0.2$ against a steel rail, oriented horizontally (normal force approximately equal to weight).

Normal force: $N = mg = 20 \times 9.81 = 196.2$ N

Breakaway (static) force required to initiate motion:

$$F_{breakaway} = \mu_s N = 0.3 \times 196.2 \approx 58.9\ \text{N}$$

Force required to sustain motion once sliding:

$$F_{running} = \mu_k N = 0.2 \times 196.2 \approx 39.2\ \text{N}$$

The actuator must be sized for at least the 58.9 N breakaway condition, roughly 50% higher than the 39.2 N running condition — a margin that would be entirely missed if only kinetic friction were considered during sizing. [Inference] If this slide were redesigned using rolling-element linear guides instead of a plain sliding bearing, both the static and kinetic friction forces would typically drop substantially (often by an order of magnitude or more), though the exact reduction depends on the specific linear guide product and preload configuration.

**Related Topics**

- Self-Locking Condition and Friction Angle Calculation
- Rolling-Element Bearings vs. Plain Sliding Bearings
- Stiction and Breakaway Torque in Actuator Sizing
- Belt Drive Traction and Slip Analysis
- Worm Gear Efficiency and Sliding Contact Losses
- Brake and Clutch Friction Material Selection
- Lubrication Regimes: Boundary, Mixed, and Hydrodynamic