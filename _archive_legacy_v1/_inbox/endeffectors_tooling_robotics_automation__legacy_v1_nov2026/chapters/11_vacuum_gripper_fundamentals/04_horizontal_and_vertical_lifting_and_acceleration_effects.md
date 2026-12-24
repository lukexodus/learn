## Horizontal and Vertical Lifting and Acceleration Effects

### Overview

A vacuum gripper does not hold a load against a fixed "weight." It holds against the *apparent* load, the combination of gravity, robot-induced accelerations, and the geometry of how the load hangs from the cups. Two factors dominate sizing:

1. **Orientation of the suction surface.** This determines whether the load tries to pull the cup straight off the surface (tension) or slide along it (shear).
2. **Acceleration during handling.** Starts, stops, rotations, and emergency stops multiply the effective load.

**Key Points**

- Vacuum cups resist **normal (tension) loads** with vacuum force and **tangential (shear) loads** only through friction. Friction is a fraction ($\mu$, typically 0.1 to 0.5) of the available normal force, so shear loading is far more demanding.
- Vendor documentation uses "horizontal" and "vertical" to describe the **orientation of the suction surface**, not the direction of robot motion. Always check the definition a given datasheet uses.
- Accelerations in the plane of the suction surface are amplified by $1/\mu$. Horizontal accelerations during transport of a load hanging from top-mounted cups are often the hidden cause of slip.
- Offset center of gravity (CG) creates moments that peel the outer cups, even when the total force budget looks adequate.
- Behavior varies with cup geometry, material, surface condition, and vacuum source. All coefficients and factors below are design starting points that should be validated by testing.

### Terminology and Orientation Conventions

| Term | Suction surface orientation | Load path | Dominant loading on cups |
| --- | --- | --- | --- |
| Horizontal suction surface ("horizontal lifting") | Surface is horizontal; cups on top, load hangs below | Weight acts perpendicular to the surface | Tension (pull-off) |
| Vertical suction surface ("vertical lifting") | Surface is vertical; cups on a side face | Weight acts parallel to the surface | Shear (friction-limited) |
| Inclined suction surface | Surface at angle $\theta$ to the horizontal | Weight splits into normal and tangential components | Combined |

**Sign and symbol conventions used below**

| Symbol | Meaning | Unit |
| --- | --- | --- |
| $m$ | Load mass | kg |
| $g$ | Gravitational acceleration, 9.81 | m/s² |
| $a_v$ | Vertical acceleration, positive upward | m/s² |
| $a_h$ | Horizontal acceleration magnitude (general) | m/s² |
| $a_t$ | Acceleration component in the plane of the suction surface | m/s² |
| $a_n$ | Acceleration component that pulls the load away from the cups | m/s² |
| $\mu$ | Static friction coefficient between cup lip and load | none |
| $S$ | Safety factor | none |
| $\Delta P$ | Gauge vacuum differential, $P_{atm}-P_{cup}$ | Pa |
| $A$ | Effective sealed area of a cup | m² |
| $\eta$ | Derating factor for real-world effects | none |

### Core Physics Refresher

A vacuum cup holds a load because atmospheric pressure presses the load against the cup. The theoretical holding force of one cup is the pressure differential times the effective sealed area:

$$F_{theory} = \Delta P \cdot A = \Delta P \cdot \frac{\pi d^2}{4}$$

The usable force is lower because of lip deformation, leakage, surface roughness, and cup flexing:

$$F_{cup} = \eta \, F_{theory}$$

[Inference] A derating factor $\eta$ of roughly 0.7 to 0.9 is commonly used for smooth, non-porous loads. The correct value depends on cup type and surface, so prefer manufacturer-rated holding forces and verify them by pull testing.

**Theoretical holding force per cup at $\Delta P = 60\ \text{kPa}$ (before derating)**

| Effective diameter $d$ (mm) | Area $A$ (m²) | $F_{theory}$ (N) |
| --- | --- | --- |
| 20 | $3.14\times10^{-4}$ | 18.9 |
| 30 | $7.07\times10^{-4}$ | 42.4 |
| 40 | $1.257\times10^{-3}$ | 75.4 |
| 50 | $1.963\times10^{-3}$ | 117.8 |
| 63 | $3.117\times10^{-3}$ | 187.0 |
| 80 | $5.027\times10^{-3}$ | 301.6 |
| 100 | $7.854\times10^{-3}$ | 471.2 |

The effective sealing diameter is smaller than the nominal outer diameter of the cup. Use datasheet values where available.

**Friction at the cup lip.** The vacuum force pushes the load against the cup. When the load also pulls away from the cup (weight in tension), the contact force at the lip is reduced:

$$N_{contact} = F_{vac} - F_{n}$$

where $F_n$ is the load component pulling the load away from the cup. Shear capacity is $\mu N_{contact}$. This relationship drives every formula below.

[Unverified] Gauge vacuum is relative to local atmospheric pressure. At high altitude, $P_{atm}$ is lower, so the maximum achievable $\Delta P$ drops and so does the available force.

### Load Case 1: Horizontal Suction Surface (Tension Loading)

Cups sit on the top face of the load. Weight pulls the load straight away from the cups.

**Vertical acceleration only.** The vacuum force must carry the weight plus the vertical inertial load:

$$F_{vac,req} = S \cdot m \cdot (g + a_v)$$

**With horizontal acceleration $a_h$.** The load needs friction at the lip to resist the inertial shear $m a_h$. The available contact force is $F_{vac} - m(g+a_v)$, so:

$$\mu \left[F_{vac} - m(g+a_v)\right] \ge m\,a_h$$



$$F_{vac,req} = S \cdot m \left[(g + a_v) + \frac{a_h}{\mu}\right]$$

The horizontal acceleration term is divided by $\mu$. With $\mu = 0.5$, each 1 m/s² of horizontal acceleration costs as much vacuum force as 2 m/s² of vertical acceleration.

**Practical consequences**

- A top-mounted gripper that is "strong enough to lift" the part can still lose it on a fast lateral move.
- The cups must be strong enough in tension *and* retain sufficient residual contact force to generate friction.
- Vendor guidance commonly says that without lateral acceleration, a horizontal-surface lift needs the least margin of all load cases.

### Load Case 2: Vertical Suction Surface (Shear Loading)

Cups sit on a vertical face. The full vacuum force is available as normal force, but weight acts only through friction.

**Vertical acceleration only:**

$$\mu F_{vac} \ge m (g + a_v)$$



$$F_{vac,req} = S \cdot \frac{m (g + a_v)}{\mu}$$

**General case with in-plane horizontal acceleration $a_t$ and an acceleration component $a_n$ that pulls the load away from the cups:**

$$F_{vac,req} = S \left[ \frac{m \sqrt{(g + a_v)^2 + a_t^2}}{\mu} + m\,a_n \right]$$

The shear force vector combines vertical and in-plane horizontal components. If the horizontal acceleration pushes the load *into* the cups, ignoring it ($a_n = 0$) is conservative.

**Comparison of the two load cases for a static load**

| Quantity | Horizontal surface | Vertical surface |
| --- | --- | --- |
| Required $F_{vac}$ (static, $S=1$) | $m g$ | $m g/\mu$ |
| Ratio at $\mu = 0.5$ | 1× | 2× |
| Ratio at $\mu = 0.2$ | 1× | 5× |
| Ratio at $\mu = 0.1$ | 1× | 10× |

(svg_diagram) of the two orientations follows.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 280" width="720" height="280" role="img" font-family="sans-serif" font-size="13">
<title>Horizontal and vertical suction surface loading (svg_diagram)</title>
<text x="180" y="20" text-anchor="middle" fill="currentColor" font-weight="bold">Horizontal suction surface (svg_diagram)</text>
<rect x="100" y="34" width="160" height="16" fill="none" stroke="currentColor" stroke-width="2" />
<polygon points="160,50 200,50 212,72 148,72" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="100" y="72" width="160" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="180" y="108" text-anchor="middle" fill="currentColor">Load m</text>
<line x1="180" y1="132" x2="180" y2="190" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="192" y="170" fill="currentColor">m(g+a)</text>
<line x1="290" y1="110" x2="290" y2="70" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="270" y="130" fill="currentColor">F_vac</text>
<text x="180" y="220" text-anchor="middle" fill="currentColor">Tension loading</text>
<text x="180" y="240" text-anchor="middle" fill="currentColor">F_vac ≥ S·m(g+a)</text>
<text x="540" y="20" text-anchor="middle" fill="currentColor" font-weight="bold">Vertical suction surface (svg_diagram)</text>
<rect x="440" y="34" width="16" height="160" fill="none" stroke="currentColor" stroke-width="2" />
<polygon points="456,90 456,130 478,144 478,76" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="478" y="34" width="120" height="160" fill="none" stroke="currentColor" stroke-width="2" />
<text x="538" y="118" text-anchor="middle" fill="currentColor">Load m</text>
<line x1="538" y1="140" x2="538" y2="210" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="550" y="190" fill="currentColor">m(g+a)</text>
<line x1="420" y1="150" x2="420" y2="70" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="360" y="112" fill="currentColor">friction μ·F_vac</text>
<text x="540" y="236" text-anchor="middle" fill="currentColor">Shear loading</text>
<text x="540" y="256" text-anchor="middle" fill="currentColor">F_vac ≥ S·m(g+a)/μ</text>
</svg>

### Inclined Suction Surfaces and the General Vector Method

For a suction surface at angle $\theta$ to the horizontal ($0^\circ \le \theta \le 90^\circ$, load hanging on the lower or side face), the apparent weight splits into:

$$F_n = m (g + a_v)\cos\theta \qquad F_t = m (g + a_v)\sin\theta$$

Requiring $\mu(F_{vac} - F_n) \ge F_t$ gives:

$$F_{vac,req} = S \cdot m (g + a_v)\left(\cos\theta + \frac{\sin\theta}{\mu}\right)$$

At $\theta = 0^\circ$ this reduces to the horizontal-surface case, and at $\theta = 90^\circ$ to the vertical-surface case.

**Generalized procedure for any motion**

1. Compute the force the gripper must apply to the load: $\vec{F}_{req} = m(\vec{a} - \vec{g})$, where $\vec{g}$ points downward.
2. Resolve $\vec{F}_{req}$ into a component $F_n$ pulling the load away from the cups (tension positive) and a tangential component $F_t$ in the cup plane.
3. Check $F_{vac} \ge S\left(F_n + F_t/\mu\right)$ for $F_n \ge 0$.
4. Repeat for each phase of the motion profile (acceleration, constant velocity, deceleration, emergency stop) and each axis combination.

This is conservative when the load can rely on additional restraints (side stops, form fit), and exact only for ideal Coulomb friction. Real cup lips also resist lateral motion through elastic deformation, which is difficult to quantify. [Inference] Treat this as a design margin, not a prediction.

### Acceleration Sources in Robot Cells

**Linear acceleration from motion profiles.** For a trapezoidal profile:

$$a = \frac{\Delta v}{t_{acc}}$$

Accelerating from rest to $1.5\ \text{m/s}$ in $0.15\ \text{s}$ gives $a = 10\ \text{m/s}^2$, roughly $1\,g$. For S-curve (jerk-limited) profiles, use the *peak* acceleration from controller trajectory data, not the average.

**Rotational motion.** A load at radius $r$ from the rotation axis experiences:

$$a_c = \omega^2 r \quad \text{(centripetal)} \qquad a_{tan} = \alpha r \quad \text{(tangential)}$$

At $r = 0.8\ \text{m}$ and $\omega = 3\ \text{rad/s}$, $a_c = 7.2\ \text{m/s}^2$. These components point in different directions in the cup plane and can pull the load off the cups depending on gripper orientation.

**Typical contributors**

| Source | Effect on cups |
| --- | --- |
| Lift start/stop | Adds to $a_v$; peak tension on horizontal surfaces |
| Lateral transfer | $a_h$ in cup plane (horizontal surface) or normal/in-plane (vertical surface) |
| Wrist rotation | Tangential and centripetal accelerations at the load CG; torsional load on cups |
| Emergency stop or protective stop | Often the highest deceleration; brake-limited stops can exceed programmed values |
| Collision or part contact | Short impulsive loads outside the planned profile |

[Inference] Maximum accelerations vary widely by robot type, from a few m/s² for large articulated arms to values well above $50\ \text{m/s}^2$ for high-speed delta or gantry systems. Use the actual trajectory data of the application.

Peak accelerations on different axes do not necessarily coincide. Combining them in the worst case is conservative. Measuring combined acceleration at the tool center point with an accelerometer allows a tighter design.

### Moments, Peel, and Load Swing

Total force is not the only constraint. An offset CG creates a moment that loads cups unequally.

**Vertical suction surface with CG offset $L$ from the cup plane.** The weight creates a moment about the cup plane:

$$M = m (g + a_v)\, L$$

For two cups separated by distance $d$ along the vertical direction, the couple produces an extra tension on the upper cup (and extra compression on the lower):

$$T = \frac{M}{d}$$

This peel tension at the upper cup also reduces its contact force, and therefore its friction.

**Horizontal suction surface with lateral acceleration.** The inertial force $m a_h$ acts at the CG, which sits distance $h$ below the cup plane. The resulting moment is:

$$M = m\,a_h\,h \qquad \Delta F = \frac{m\,a_h\,h}{d}$$

where $d$ is the cup spacing along the acceleration direction. The trailing cup sees $+\Delta F$ tension while the leading cup is relieved. Tall loads and wide cup spacing change this result, so spacing and CG height matter as much as cup size.

**Rotation about the cup axis.** Eccentric tangential accelerations or wrist rotation create a torque about the cup. A single central cup resists torsion only through lip friction and may rotate. [Inference] The torque capacity of one cup is of order $\mu N R$ (with $R$ the contact radius and a form factor below 1), so use two or more cups, anti-rotation features, or form-fit locators on loads with significant rotational loading.

**Pendulum swing.** A load hanging from compliant cups behaves like a pendulum or inverted-spring system. Bellows cups, soft tubing, and tall compliant cup stacks lower the swing frequency and can amplify load oscillation near motion stop points. This can cause repeated peeling at the outer cups.

### Cup Selection Effects

| Cup type | Lateral stiffness | Strength under shear/acceleration | Typical use |
| --- | --- | --- | --- |
| Flat cups | High | Best | Flat, rigid loads; fast moves |
| Flat cups with ribbed/structured lips | High | Good to best (higher effective friction) | Smooth loads under high acceleration |
| Bellows cups (1.5 folds and similar) | Low | Reduced; tilting and swinging | Height compensation, uneven or sloped surfaces |
| Foam cups | Moderate | Depends on surface | Porous or rough loads; require flow reserve |
| Oval or special cups | High along long axis | Good along stiff direction | Long, narrow parts |

**Lip material and friction.** Material choice (NBR, silicone, polyurethane, etc.) affects both $\mu$ and wear. Soft lips deform and grip better on smooth surfaces but may deform under shear and leak.

**Typical design friction coefficients**

| Condition | Typical design $\mu$ |
| --- | --- |
| Dry, smooth metal, glass, or plastic | ≈ 0.5 |
| Dry cardboard or rough wood | ≈ 0.5 (with greater uncertainty) |
| Wet surface | ≈ 0.2 to 0.3 |
| Oily surface | ≈ 0.1 |

These are commonly quoted vendor-style design values, not guaranteed properties. [Inference] Actual friction depends on cup compound, wear state, surface finish, temperature, and contamination, so validate by testing with real parts.

### Vacuum System Dynamics

**Vacuum build-up time.** Holding force exists only after the cup reaches its design vacuum. A simplified isothermal evacuation model gives:

$$t \approx \frac{V}{Q_{eff}} \ln\!\left(\frac{P_{atm}}{P_{abs}}\right)$$

with $V$ the total evacuated volume (cup plus tubing), $Q_{eff}$ the effective volumetric flow rate, and $P_{abs}$ the target absolute pressure. For a target of $-60\ \text{kPa}$ gauge, $P_{abs} \approx 41.3\ \text{kPa}$ and $\ln(101.3/41.3) \approx 0.90$. For $V = 0.2\ \text{L}$ and $Q_{eff} = 40\ \text{L/min}$ the estimate is about $0.27\ \text{s}$. [Inference] Real ejector or pump flow falls as vacuum deepens, so actual times are longer. Measure them on the real system.

**Practical consequences**

- Do not begin lifting until a vacuum switch or pressure sensor confirms that the vacuum exceeds a threshold *above* the calculated required level, with hysteresis to avoid chatter.
- Leakage from motion (cup lip tilt, lip lift-off during swing, porous loads) draws down vacuum. The pump or ejector capacity must exceed worst-case dynamic leakage.
- Check valves, vacuum reservoirs, and dual circuits improve resilience against partial leaks or supply loss.
- Long or narrow tubing adds flow resistance and delays, which reduces vacuum available at the cup during transients.

### Safety Factors

Common vendor practice, not a universal rule:

| Situation | Typical safety factor $S$ |
| --- | --- |
| Horizontal suction surface, smooth, well-characterized load | ≥ 1.5 |
| Rough, porous, or uncertain surface; critical process | ≥ 2.0 |
| Vertical suction surface (shear-loaded) | ≥ 2.0 |
| Load drop could endanger people or equipment | Higher, per applicable standards |

[Unverified] Overhead or human-environment lifting with vacuum devices is regulated by standards (for example, EN 13155 and the ASME B30.20 family for below-the-hook lifters). Consult the standards that apply to your jurisdiction and application. Machinery risk assessment, not this document, determines the final margin.

The safety factor does not replace honest friction and acceleration inputs. Doubling $S$ cannot compensate for assuming $\mu = 0.5$ when the real surface is oily.

### Worked Examples

**Example 1: Horizontal suction surface with lateral acceleration**

Given: $m = 10\ \text{kg}$, 4 cups of $d = 50\ \text{mm}$, $\Delta P = 60\ \text{kPa}$, $\eta = 0.85$, $a_v = 3\ \text{m/s}^2$, $a_h = 4\ \text{m/s}^2$, $\mu = 0.5$, $S = 2$.

Required vacuum force:

$$F_{vac,req} = 2 \cdot 10 \left[(9.81 + 3) + \frac{4}{0.5}\right] = 20 \cdot 20.81 = 416.2\ \text{N}$$

Available force with 50 mm cups: $4 \times 117.8 \times 0.85 = 400.5\ \text{N}$.

**Output**

- Capacity $400.5\ \text{N} < 416.2\ \text{N}$ required, so the design **fails**, even though the static weight is only $98\ \text{N}$.
- Without lateral acceleration ($a_h = 0$) the requirement would be $256.2\ \text{N}$ and the design would pass. The lateral term contributes about 62% of the total demand.
- Switching to 63 mm cups gives $4 \times 187.0 \times 0.85 = 635.9\ \text{N} \ge 416.2\ \text{N}$, so the design **passes**. Reducing $a_h$ in the motion profile is an alternative.

**Example 2: Vertical suction surface and friction sensitivity**

Given: $m = 5\ \text{kg}$, 50 mm cups, $\Delta P = 60\ \text{kPa}$, $\eta = 0.85$ (so $100.1\ \text{N}$ per cup), $a_v = 2\ \text{m/s}^2$, $a_n = 1.5\ \text{m/s}^2$ pulling away from the cups, $S = 2$.

Dry surface, $\mu = 0.5$:

$$F_{vac,req} = 2\left[\frac{5 \cdot 11.81}{0.5} + 5 \cdot 1.5\right] = 2\,(118.1 + 7.5) = 251.2\ \text{N}$$

Two cups provide $200.3\ \text{N}$ (fail). Three cups provide $300.4\ \text{N}$ (pass).

Oily surface, $\mu = 0.1$:

$$F_{vac,req} = 2\left[\frac{5 \cdot 11.81}{0.1} + 7.5\right] = 2\,(590.5 + 7.5) = 1196\ \text{N}$$

**Output**

- The requirement rises about 4.8× when friction drops from 0.5 to 0.1.
- That corresponds to $1196/100.1 \approx 11.95$, so **12 cups** of the same size. In practice this signals that vacuum alone is inappropriate and mechanical support or a different strategy is needed.

**Example 3: Peel from an offset center of gravity**

Given: vertical suction surface, two 50 mm cups stacked vertically with spacing $d = 0.2\ \text{m}$, $m = 5\ \text{kg}$, $a_v = 2\ \text{m/s}^2$, CG offset $L = 0.15\ \text{m}$, $\mu = 0.5$, $S = 2$, per-cup capacity $100.1\ \text{N}$.

Moment and peel tension:

$$M = 5 \cdot 11.81 \cdot 0.15 = 8.86\ \text{N·m} \qquad T = \frac{M}{d} = 44.3\ \text{N}$$

Shear per cup is $\tau = 59.05/2 = 29.5\ \text{N}$. Conservative upper-cup check (each cup treated independently):

$$F_{cup,req} = S\left(T + \frac{\tau}{\mu}\right) = 2\,(44.3 + 59.05) = 206.7\ \text{N}$$

**Output**

- $206.7\ \text{N} > 100.1\ \text{N}$, so the upper cup **fails** by the conservative check, although the total force budget (2 × 100.1 = 200 N against a 118 N static shear demand) looked adequate.
- Using 80 mm cups gives $0.85 \times 301.6 = 256.4\ \text{N} \ge 206.7\ \text{N}$, which **passes**. Increasing $d$ (since $T \propto 1/d$) or reducing $L$ also helps.
- [Inference] The lower cup is compressed and has more friction, so a stiff real system may shift shear toward it. This check is therefore conservative, but real load sharing depends on cup and structure stiffness.

### Design Procedure

```mermaid
flowchart TD
    A["Define load: mass, CG, surface, contamination"] --> B["Select suction surface orientation or angle theta"]
    B --> C["Collect motion data: peak accelerations, E-stop decel, rotation"]
    C --> D["Estimate friction coefficient mu for worst surface condition"]
    D --> E["Resolve loads into normal Fn and tangential Ft"]
    E --> F["Compute required vacuum force with safety factor S"]
    F --> G["Add peel and moment checks per cup"]
    G --> H{"Capacity per cup with derating eta sufficient?"}
    H -- "No" --> I["Increase cup size or count, widen spacing, add stops, reduce acceleration"]
    I --> E
    H -- "Yes" --> J["Check vacuum build-up time and leakage margin"]
    J --> K["Set vacuum switch threshold and motion enable logic"]
    K --> L["Validate by pull test and worst-case motion test"]
```

### Mitigation Strategies

- **Reduce acceleration while carrying a load.** Use payload-aware motion profiles with lower acceleration limits during transport than during empty return moves.
- **Choose the orientation wisely.** Mount cups on top of the load where possible. If side-mounting is unavoidable, use more cups and higher-friction cup lips.
- **Add mechanical restraint.** Side stops, locators, or forks carry shear and inertial loads so that vacuum only needs to handle tension.
- **Center the cups about the CG** and maximize spacing to cut peel tension ($T = M/d$).
- **Use stiffer cups** (flat or structured-lip) for high-dynamic applications; reserve bellows cups for compensation of height or tilt.
- **Raise the vacuum level or add cups** only after verifying that flow capacity supports the added leakage and evacuation volume.
- **Improve surface conditions.** Clean oily parts or use cups made for wet or oily surfaces. Friction dominates the vertical-surface case.
- **Add redundancy.** Use vacuum monitoring, check valves, reservoirs, and separate circuits to cover supply loss or localized leaks.

### Verification and Testing

1. **Static pull-off test** at the working vacuum using a force gauge, repeated on the real parts and surfaces.
2. **Static slip test** (shear) on the intended contact surface, with representative contamination.
3. **Dynamic test** at progressively higher accelerations, ideally with an accelerometer on the tool, while logging vacuum level.
4. **Worst-case events**: emergency stop at full speed with maximum payload, loss of supply pressure, and part-in-collision scenarios.
5. **Wear check**: repeat tests with worn cups, since lip degradation lowers both seal and friction.

Behavior on the real system may vary with temperature, supply pressure variation, cup aging, and part variation, so retest after any change in part, cup, or motion profile.

### Common Failure Modes

| Failure mode | Typical cause | Detection or prevention |
| --- | --- | --- |
| Lateral slip during transfer | $a_h/\mu$ term underestimated; contaminated surface | Increase $\mu$ or cup count; add stops; lower $a_h$ |
| Peeling of outer cup | Offset CG or tall load; low spacing | Increase $d$; recenter cups; stiffer cups |
| Drop at start of lift | Vacuum not yet at threshold | Gate motion on vacuum confirmation |
| Gradual vacuum decay in motion | Leakage from tilting lips or porous load | Larger pump or ejector flow; foam cups |
| Part rotation about a single cup | Torque from eccentric load | Two or more cups; anti-rotation features |
| Drop during emergency stop | Design based only on programmed acceleration | Include stop decelerations in the load case |
| Oscillation at stop | Compliant cups or tubing | Stiffer cups; motion profile with smooth deceleration |

**Conclusion**

Sizing a vacuum gripper for lifting means evaluating the *dynamic* load, not the weight. Horizontal suction surfaces are loaded mainly in tension, which vacuum force resists directly, while vertical surfaces are loaded in shear, which only friction resists and which therefore demands roughly $1/\mu$ times more vacuum force. Accelerations scale the load, and their in-plane components are further amplified by $1/\mu$. Offset CGs add peel moments that can fail individual cups even when total force is sufficient. A sound design resolves loads into normal and tangential components, applies realistic friction and derating values, checks per-cup peel, confirms vacuum response time, and validates the result with dynamic testing.

**Related Topics**

- Friction coefficients and cup lip materials for vacuum cups
- Vacuum cup selection: flat, bellows, foam, and oval cups
- Vacuum generation: ejectors versus pumps, flow rate, and evacuation time
- Leakage and porous-surface handling with high-flow vacuum
- Multi-cup layout optimization and center-of-gravity compensation
- Payload-dependent motion planning and jerk-limited trajectories
- Vacuum monitoring, switches, and safe-state logic
- Mechanical assist features: stops, locators, and secondary retention
- Safety standards and risk assessment for vacuum lifting devices
- Dynamic testing methods and accelerometer-based validation