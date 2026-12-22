## Worm Drives and Self-Locking Behavior


### Role in End-Effector Design

A **worm drive** is a right-angle gear pair in which a threaded **worm** (a screw-like shaft) meshes with a **worm wheel** (a gear with helical-throated teeth). The worm drives the wheel. In electric end effectors it is used as a compact, high-ratio speed reducer between a small motor and the mechanism that does the work.

Typical uses in end-effector and tooling hardware:

- **Electric parallel and angular grippers**: a motor-mounted worm turns a wheel or gear segment that drives a rack, lever, or cam. The worm's self-locking behavior can hold the grip force with zero motor current and keep holding after a power loss.
- **Rotary wrists and tool-rotation axes**: high single-stage ratio (commonly 5:1 to 100:1) in a thin, right-angle package.
- **Multi-fingered and adaptive hands**: per-joint worm stages that keep a finger posture without continuous power.
- **Tool-changer and clamp actuators**: locking collars, cams, or latch rings turned through a worm stage so that the lock cannot be back-driven by load.
- **Jaw-position adjusters and format-change mechanisms**: low-duty axes where holding position matters more than speed.

The central design question is **reversibility**. Depending on the lead angle and friction, a worm drive may hold its load (self-locking) or allow the load to turn the worm (back-drivable). Self-locking is bought with low efficiency, heat, and wear, and it is less reliable than it appears. The rest of this topic covers how to analyze it, size around it, and avoid relying on it where it should not be relied on.

### Operating Principle and Architecture

#### Components

| Element | Function | Typical Form in End Effectors |
| --- | --- | --- |
| Worm | Input element with $z_1$ thread starts | Hardened, ground steel shaft; or machined integral with motor shaft |
| Worm wheel | Output element with $z_2$ teeth | Bronze, brass, or engineered plastic gear |
| Thrust bearings | Carry worm axial load | Angular-contact or tapered-roller bearings, bushings in small units |
| Housing | Fixes centre distance, holds lubricant | Aluminium or zinc die-cast, machined aluminium |
| Seal and lubricant | Reduce friction and wear | Grease (small units) or oil bath |

#### Worm Types

| Type | Description | Characteristics |
| --- | --- | --- |
| Cylindrical worm (single-enveloping) | Worm is a cylinder, wheel is throated to wrap it | Most common; flank forms include ZA (straight-sided axial profile), ZN, ZI (involute), ZK, and ZC |
| Globoid / double-enveloping | Both worm and wheel envelop each other | More teeth in contact, higher load capacity and efficiency, better lubricant film, tighter alignment tolerance, higher cost |
| Crossed-helical ("screw gear") pair | Two helical gears on crossed shafts | Point contact, low load, sometimes called "worm-like" in small grippers; not a true worm mesh |

The worm can be right-hand or left-hand. Handedness together with rotation direction sets the direction of the worm's axial thrust.

#### Power and Back-Drive Paths

```mermaid
flowchart LR
    M["Motor and encoder"] --> W["Worm"]
    W -->|"forward path, efficiency eta"| G["Worm wheel"]
    G --> O["Output: jaw, wrist, lock"]
    O -.->|"reverse path, efficiency eta prime (negative if self-locking)"| G
    G -.-> W
```

**Key Points**

- Forward (worm-driving) and reverse (wheel-driving) efficiencies are different quantities and are generally unequal.
- Self-locking is a property of the reverse path only.
- A single worm stage typically replaces two or three spur or planetary stages at the same ratio.

### Geometry and Kinematics

Let $z_1$ be the number of worm starts, $z_2$ the wheel tooth count, $m_x$ the axial module (mm), and $q$ the **diametral quotient**, $q = d_1/m_x$, where $d_1$ is the worm reference diameter.

**Ratio and lead**

$$i = \frac{z_2}{z_1} = \frac{n_1}{n_2}, \qquad L = \pi\, m_x\, z_1$$

**Lead angle** $\gamma$ (angle between the thread helix and the plane perpendicular to the worm axis):

$$\tan\gamma = \frac{L}{\pi\, d_1} = \frac{z_1\, m_x}{d_1} = \frac{z_1}{q}$$

**Reference diameters and centre distance** (no profile shift):

$$d_1 = q\, m_x, \qquad d_2 = z_2\, m_x, \qquad a = \frac{d_1 + d_2}{2} = \frac{m_x\,(q + z_2)}{2}$$

The wheel's rotation and speed follow from the ratio: $\theta_2 = \theta_1/i$ and $\omega_2 = \omega_1/i$. A rack or lever driven from the wheel adds its own conversion.

**Sliding velocity.** A worm mesh slides along the thread rather than rolling. At the reference circle:

$$v_s = \frac{v_1}{\cos\gamma}, \qquad v_1 = \frac{\pi\, d_1\, n_1}{60}$$

with $d_1$ in metres and $n_1$ in rpm, giving $v_s$ in m/s. Sliding velocity drives heat generation, wear mode, and the friction coefficient.

#### Effect of Starts on Lead Angle

For a module 1 mm worm with $q = 10$ ($d_1 = 10$ mm):

| Starts $z_1$ | $\tan\gamma$ | Lead Angle $\gamma$ | Ratio with $z_2 = 30$ |
| --- | --- | --- | --- |
| 1 | 0.1 | 5.71° | 30:1 |
| 2 | 0.2 | 11.31° | 15:1 |
| 3 | 0.3 | 16.70° | 10:1 |
| 4 | 0.4 | 21.80° | 7.5:1 |

More starts mean a larger lead angle, a lower ratio for the same wheel, higher efficiency, and loss of self-locking. A larger $q$ (thinner, longer-lead-angle-limited worm) lowers $\gamma$ but makes the worm shaft more flexible.

### Force Analysis

The worm-wheel contact transmits a single normal force that resolves into three orthogonal components on each member. The pair of components acts as an action-reaction couple:

- **Tangential force on the wheel** $F_{t2}$ equals the **axial force on the worm** $F_{a1}$.
- **Tangential force on the worm** $F_{t1}$ equals the **axial force on the wheel** $F_{a2}$.
- **Radial force** $F_r$ pushes the worm and wheel apart.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" role="img" aria-label="Worm Drive Force Components (svg_diagram)">
<title>Worm Drive Force Components (svg_diagram)</title>
<rect width="900" height="400" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#222222">Worm Drive Force Components (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="13" fill="#222222">
<rect x="30" y="100" width="70" height="60" fill="#cfd8dc" stroke="#455a64" />
<text x="65" y="135" text-anchor="middle">Motor</text>
<rect x="100" y="105" width="300" height="50" fill="#eceff1" stroke="#455a64" />
<line x1="120" y1="105" x2="132" y2="155" stroke="#455a64" />
<line x1="145" y1="105" x2="157" y2="155" stroke="#455a64" />
<line x1="170" y1="105" x2="182" y2="155" stroke="#455a64" />
<line x1="195" y1="105" x2="207" y2="155" stroke="#455a64" />
<line x1="220" y1="105" x2="232" y2="155" stroke="#455a64" />
<line x1="245" y1="105" x2="257" y2="155" stroke="#455a64" />
<line x1="270" y1="105" x2="282" y2="155" stroke="#455a64" />
<line x1="295" y1="105" x2="307" y2="155" stroke="#455a64" />
<line x1="320" y1="105" x2="332" y2="155" stroke="#455a64" />
<line x1="345" y1="105" x2="357" y2="155" stroke="#455a64" />
<line x1="370" y1="105" x2="382" y2="155" stroke="#455a64" />
<text x="250" y="92" text-anchor="middle">Worm (z1 starts, lead angle γ)</text>
<circle cx="250" cy="255" r="104" fill="none" stroke="#e65100" stroke-width="8" stroke-dasharray="8 6" />
<circle cx="250" cy="255" r="100" fill="#ffe0b2" stroke="#e65100" />
<circle cx="250" cy="255" r="18" fill="#ffffff" stroke="#455a64" />
<text x="250" y="300" text-anchor="middle">Worm wheel (z2 teeth)</text>
<circle cx="250" cy="155" r="4" fill="#222222" />
<line x1="262" y1="175" x2="342" y2="175" stroke="#c62828" stroke-width="2.5" marker-end="url(#wa)" />
<text x="348" y="179" fill="#c62828">Ft2 = Fa1</text>
<line x1="238" y1="172" x2="238" y2="215" stroke="#1565c0" stroke-width="2.5" marker-end="url(#wb)" />
<text x="222" y="205" text-anchor="end" fill="#1565c0">Fr</text>
<circle cx="170" cy="178" r="9" fill="#ffffff" stroke="#2e7d32" stroke-width="2" />
<line x1="164" y1="172" x2="176" y2="184" stroke="#2e7d32" stroke-width="2" />
<line x1="176" y1="172" x2="164" y2="184" stroke="#2e7d32" stroke-width="2" />
<text x="150" y="208" text-anchor="end" fill="#2e7d32">Ft1 = Fa2</text>
<text x="150" y="224" text-anchor="end" fill="#2e7d32">(normal to page)</text>
<text x="30" y="385" font-size="11" fill="#555555">Schematic only, not to scale</text>
<text x="500" y="70" font-size="15" font-weight="bold">Relations (worm driving)</text>
<text x="500" y="102">Ft2 = Fa1 = 2·T2 / d2</text>
<text x="500" y="130">Ft1 = Fa2 = Ft2 · tan(γ + ρ')</text>
<text x="500" y="158">Fr = Ft2 · tan(αn) / (cos γ − μ'·sin γ)</text>
<text x="500" y="186">tan γ = z1 / q = L / (π·d1)</text>
<text x="500" y="214">ρ' = arctan(μ / cos αn)</text>
<text x="500" y="242">Forward: η = tan γ / tan(γ + ρ')</text>
<text x="500" y="270">Reverse: η' = tan(γ − ρ') / tan γ</text>
<text x="500" y="298" font-weight="bold">Self-locking when γ ≤ ρ' (η' ≤ 0)</text>
</g>
</svg>

#### Force Equations

With normal pressure angle $\alpha_n$ (typically 20°), sliding friction coefficient $\mu$, effective friction coefficient $\mu' = \mu/\cos\alpha_n$, and **friction angle** $\rho' = \arctan\mu'$, for a worm driving the wheel:

$$F_{t2} = \frac{2\,T_2}{d_2} = F_{a1}$$



$$F_{t1} = F_{t2}\,\tan(\gamma + \rho') = F_{a2}$$



$$F_r = \frac{F_{t2}\,\tan\alpha_n}{\cos\gamma - \mu'\sin\gamma}$$

The worm torque is $T_1 = F_{t1}\,d_1/2$. Combining with $d_2/d_1 = i\tan\gamma$ gives:

$$T_2 = T_1\, i\, \eta, \qquad \eta = \frac{\tan\gamma}{\tan(\gamma + \rho')}$$

#### Bearing and Shaft Consequences

- The worm's axial force $F_{a1}$ equals the wheel's tangential force. It is large and must be carried by thrust-capable bearings at both ends of the worm, because the thrust reverses with rotation direction.
- Thrust-bearing friction adds loss and reduces net efficiency.
- Worm shaft bending under the combined radial and tangential loads affects mesh contact. A simply supported, midspan-loaded first estimate is:

$$\delta = \frac{F_{res}\,L_b^3}{48\,E\,I}, \qquad F_{res} = \sqrt{F_{t1}^2 + F_r^2}, \qquad I = \frac{\pi\, d_{f1}^4}{64}$$

where $L_b$ is the bearing span and $d_{f1}$ the worm root diameter. Load-capacity standards limit permissible deflection to a small fraction of the module (on the order of one hundredth of the module, standard-dependent).

### Efficiency

#### Forward and Reverse Mesh Efficiency

For a mesh friction angle $\rho'$, the theoretical efficiency (mesh losses only) is:

$$\eta = \frac{\tan\gamma}{\tan(\gamma + \rho')} = \frac{\tan\gamma\,(1 - \mu'\tan\gamma)}{\tan\gamma + \mu'}$$



$$\eta' = \frac{\tan(\gamma - \rho')}{\tan\gamma} = \frac{1 - \mu'/\tan\gamma}{1 + \mu'\tan\gamma}$$

$\eta$ applies when the worm drives the wheel, $\eta'$ when the wheel drives the worm. A negative $\eta'$ means the wheel cannot drive the worm, so the pair is self-locking.

The overall efficiency also includes bearing, seal, and lubricant-churning losses:

$$\eta_{total} = \eta_{mesh}\;\eta_{bearings}\;\eta_{seals}\;\eta_{churning}$$

**Behavior of the formulas.** Efficiency rises with lead angle and falls with friction. At low speed and at start-up the real efficiency is typically lower than the steady-state value because friction is higher before a lubricant film forms. Representative vendor values range from roughly 30–60% for single-start, high-ratio units to 80–90% for multi-start or double-enveloping designs [Inference: vendor- and size-dependent].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" role="img" aria-label="Mesh Efficiency vs Lead Angle (svg_diagram)">
<title>Mesh Efficiency vs Lead Angle at μ' = 0.08 (svg_diagram)</title>
<rect width="700" height="360" fill="#ffffff" />
<g font-family="Arial, sans-serif" font-size="12" fill="#222222">
<text x="350" y="22" text-anchor="middle" font-size="16" font-weight="bold">Mesh Efficiency vs Lead Angle at μ' = 0.08 (svg_diagram)</text>
<rect x="80" y="40" width="64" height="240" fill="#ffebee" />
<text x="112" y="58" text-anchor="middle" font-size="11" fill="#c62828">Locked</text>
<text x="112" y="72" text-anchor="middle" font-size="10" fill="#c62828">γ &lt; ρ'</text>
<line x1="80" y1="220" x2="500" y2="220" stroke="#e0e0e0" />
<line x1="80" y1="160" x2="500" y2="160" stroke="#e0e0e0" />
<line x1="80" y1="100" x2="500" y2="100" stroke="#e0e0e0" />
<line x1="80" y1="40" x2="500" y2="40" stroke="#e0e0e0" />
<line x1="80" y1="280" x2="500" y2="280" stroke="#222222" stroke-width="1.5" />
<line x1="80" y1="40" x2="80" y2="280" stroke="#222222" stroke-width="1.5" />
<line x1="144" y1="40" x2="144" y2="280" stroke="#c62828" stroke-dasharray="5 4" />
<text x="70" y="284" text-anchor="end">0</text>
<text x="70" y="224" text-anchor="end">25</text>
<text x="70" y="164" text-anchor="end">50</text>
<text x="70" y="104" text-anchor="end">75</text>
<text x="70" y="44" text-anchor="end">100</text>
<text x="80" y="298" text-anchor="middle">0</text>
<text x="150" y="298" text-anchor="middle">5</text>
<text x="220" y="298" text-anchor="middle">10</text>
<text x="290" y="298" text-anchor="middle">15</text>
<text x="360" y="298" text-anchor="middle">20</text>
<text x="430" y="298" text-anchor="middle">25</text>
<text x="500" y="298" text-anchor="middle">30</text>
<text x="290" y="320" text-anchor="middle">Lead angle γ (deg)</text>
<text x="26" y="160" text-anchor="middle" transform="rotate(-90 26 160)">Mesh efficiency (%)</text>
<polyline fill="none" stroke="#1565c0" stroke-width="2.5" points="80,280 94,237.0 108,207.3 122,185.4 136,168.6 150,155.4 164,144.9 192,128.8 220,117.3 290,99.0 360,89.0 430,82.7 500,78.9" />
<polyline fill="none" stroke="#c62828" stroke-width="2.5" stroke-dasharray="7 4" points="80,280 144,280 150,259.6 164,223.1 192,177.8 220,150.6 290,115.1 360,98.1 430,88.2 500,82.5" />
<line x1="300" y1="225" x2="330" y2="225" stroke="#1565c0" stroke-width="2.5" />
<text x="338" y="229">Forward (worm driving), η</text>
<line x1="300" y1="248" x2="330" y2="248" stroke="#c62828" stroke-width="2.5" stroke-dasharray="7 4" />
<text x="338" y="252">Reverse (wheel driving), η'</text>
<text x="500" y="340" text-anchor="end" font-size="11" fill="#555555">Mesh losses only; reverse efficiency plotted as 0 where self-locking</text>
</g>
</svg>

#### Tabulated Values (Mesh Only, $\mu' = 0.08$, so $\rho' \approx 4.57°$)

| Lead Angle $\gamma$ | Forward $\eta$ | Reverse $\eta'$ | Behavior |
| --- | --- | --- | --- |
| 2° | 30.3% | Negative | Self-locking |
| 4° | 46.4% | Negative | Self-locking, small margin |
| 5° | 51.9% | 8.5% | Marginal: holds only if static friction exceeds this value |
| 10° | 67.8% | 53.9% | Back-drivable |
| 20° | 79.6% | 75.8% | Back-drivable |

Values are computed from the formulas above and exclude bearing, seal, and churning losses.

**Key Points**

- Efficiency rises steeply from 0° to about 15° and flattens beyond roughly 20–25°, so very large lead angles buy little additional efficiency.
- Forward and reverse efficiencies converge as the lead angle grows.
- Efficiency and self-locking trade directly against each other, as the next section shows.

### Self-Locking Behavior

#### Definition and Condition

A worm drive is **self-locking** (also called irreversible or non-back-drivable) when torque applied to the wheel cannot turn the worm. The mechanism is a friction-wedge effect. It is the same physics as a block that stays put on an incline whose slope is below the friction angle (the angle of repose).

The condition is:

$$\gamma \le \rho' = \arctan\!\left(\frac{\mu}{\cos\alpha_n}\right) \quad\Longleftrightarrow\quad \tan\gamma \le \mu'$$

A lead screw (a threaded shaft and sliding nut) obeys the same inequality, with its own lead angle and thread-flank friction coefficient. In both devices, the helix acts as an inclined plane wrapped around a cylinder.

For the reverse efficiency, self-locking corresponds to $\eta' \le 0$. At the boundary $\gamma = \rho'$ the forward efficiency becomes:

$$\eta\big|_{\gamma=\rho'} = \frac{\tan\rho'}{\tan 2\rho'} = \frac{1 - \tan^2\rho'}{2} < 0.5$$

**A self-locking worm mesh therefore has a forward efficiency below 50%.** Roughly half of the input power or more becomes heat, and the lower the friction, the closer the boundary efficiency gets to 50% while the lock margin shrinks.

#### Static vs Dynamic Self-Locking

| Condition | Friction Used | Meaning |
| --- | --- | --- |
| Static self-locking | Static friction coefficient $\mu_s$ | Load at rest cannot start back-driving the worm |
| Dynamic self-locking | Sliding friction coefficient $\mu_d$ | A moving, back-driven pair decelerates to a stop by itself |
| Not self-locking (overhauling) | $\gamma > \rho'_s$ | Load can back-drive the worm |

Because $\mu_s$ is generally larger than $\mu_d$, a drive can be statically locked yet dynamically overhauling. Between the two friction angles lies an ambiguous zone, which is where marginal designs fail in service.

#### What Sets the Friction Coefficient

- **Material pair**: hardened-steel worm against bronze wheel is the traditional low-friction combination. Plastics, brass, and sintered wheels behave differently.
- **Lubricant**: polyglycol (PAG) synthetic oils give lower friction than mineral EP oils [vendor-dependent]. Greases in small gearboxes give higher and more variable friction.
- **Sliding velocity**: $\mu$ typically falls as sliding speed rises from zero (stick-slip and boundary lubrication at low speed, hydrodynamic film at higher speed).
- **Surface finish and run-in**: friction usually decreases as flanks wear in. A new gear that locks may stop locking after run-in. [Inference: magnitude depends on the specific materials and break-in history.]
- **Temperature and contamination**: viscosity and film strength change with temperature, and debris can raise friction.

Because $\mu$ varies over its life, the lock condition should be assessed over the whole expected range of $\mu$, not at one value.

**Critical friction.** For a given geometry, the pair locks only when $\mu > \mu_{crit} = \tan\gamma\,\cos\alpha_n$. Margin is the gap between the actual (lowest expected) $\mu$ and $\mu_{crit}$.

#### Rules of Thumb

A commonly quoted heuristic is that single-start worms with lead angles below about 5° tend to self-lock, while lead angles above roughly 10–15° are usually back-drivable, with a transitional band between [Inference: highly dependent on materials, lubrication, and finish]. A related heuristic is that single-start ratios of roughly 30:1 and higher often lock, while ratios of about 15:1 or lower rarely do. Neither replaces the calculation with measured or conservatively bounded friction data.

#### Why Self-Locking Is Not a Safety Brake

- **Vibration and shock** can transiently reduce effective friction, allowing a marginally locked drive to creep. Behavior varies with load and frequency.
- **Margin erodes** with run-in, lubricant change, temperature, and wear.
- **Backlash and elasticity** allow the load to move slightly before locking.
- **Overload from the output side** is borne entirely by wheel teeth and bearings, because the drive cannot reflect torque back to the motor.
- **Functional-safety classification**: safety-critical holding, especially where people or falling loads are involved, generally requires a validated safety function. Consult the applicable standards (for example ISO 13849 for safety-related control parts and ISO 10218 for industrial robots) rather than assuming a self-locking worm stage qualifies on its own.

#### Consequences for End-Effector Design

**Advantages of a self-locking stage**

- Zero-current holding of clamp force, with no heat in the motor.
- Retained grip after power loss, which helps prevent part drop.
- A smaller motor, because no brake or holding torque is needed in the motor sizing.

**Penalties**

- Forward efficiency below 50%, so the motor must be larger and the gearbox heats under continuous duty.
- **Release torque**: to unclamp a locked, loaded drive, the motor must supply an assisting torque on the worm. In terms of the clamping load torque $T_2$:

$$T_{1,release} = \frac{T_2\,\tan(\rho' - \gamma)}{i\,\tan\gamma}$$

This is zero if the drive does not lock, and it is generally smaller than the clamping torque.

- **Shock sensitivity**: when a tool or jaw strikes an obstacle, the energy goes straight into the gear teeth. Add a torque limiter, a compliant element, or force-limited control.
- **Stick-slip** and jerky motion at low speed, due to the strong difference between static and dynamic friction.

### Torque, Speed, and Inertia Sizing

**Torque and speed**

$$T_1 = \frac{T_2}{i\,\eta}, \qquad n_2 = \frac{n_1}{i}, \qquad P_{in} = \frac{T_2\,\omega_2}{\eta}$$

**Reflected inertia** (load inertia $J_{load}$ seen at the motor):

$$J_{refl} = \frac{J_{load}}{i^2}$$

The torque the motor needs to accelerate the load through the worm is $T_{acc} = J_{load}\,\alpha_2/(i\,\eta)$, plus the worm and motor rotor inertia accelerating at $\alpha_1 = i\,\alpha_2$.

**Heat**

$$P_{loss} = P_{in}\,(1 - \eta)$$

The steady-state temperature rise of the housing is approximately $P_{loss}/(k_h A_h)$, where $A_h$ is the housing surface area and $k_h$ is a combined convection and radiation coefficient (on the order of 10 W/(m²·K) for natural convection [Inference]). A self-locking stage dissipates more than 50% of its input power as heat, so the duty cycle matters. Grippers typically run short bursts, so thermal limits are usually met by the duty cycle rather than by continuous operation.

**Sizing sequence**

1. Fix output torque, speed, and holding requirement.
2. Choose $z_1$, $q$, and $z_2$ for the ratio, then compute $\gamma$.
3. Choose materials and lubricant, then bound $\mu$ across the operating range (low and high).
4. Check the lock or overhaul condition against that range, with margin.
5. Compute $\eta$, motor torque, speed, and power. Include start-up and low-speed efficiency penalties.
6. Check gear-tooth and bearing loads, thermal rating, and worm deflection.
7. Add a brake or other locking device if the lock margin cannot be guaranteed or the application is safety-relevant.

### Backlash and Positioning

Worm drives have output backlash from tooth clearance, axial play of the worm in its thrust bearings, and centre-distance tolerance. Because the worm axis is perpendicular to the wheel's rotation, axial play in the worm produces angular play at the wheel.

- Standard industrial worm gearboxes commonly show output backlash on the order of a few tenths of a degree to around a degree. Low-backlash and preloaded designs reach a few arcminutes [Inference: vendor- and size-dependent].
- **Adjustment methods**: dual-lead (split-lead) worms, whose flank leads differ on the two sides, let axial shifting of the worm adjust backlash without changing centre distance. Spring-loaded or split worms and adjustable centre distance are alternatives.
- **Double-enveloping** designs allow tight, adjustable backlash by axial wheel positioning.
- **Preload** reduces backlash but increases friction, heat, and wear.
- **Self-locking affects measurement**: with a motor-mounted encoder, backlash and compliance between motor and output are invisible. A direct output encoder (dual-loop control) is needed for accurate position and for detecting slip.

### Materials, Lubrication, and Manufacturing

| Element | Common Choices | Notes |
| --- | --- | --- |
| Worm | Case-hardened alloy steel (for example 16MnCr5 or 20MnCr5), about 58–62 HRC, ground and polished flanks | Hardness and surface finish set friction and wear |
| Wheel, industrial | Tin bronze (for example CuSn12), aluminium bronze, nickel-tin bronze | Soft, conformable, sacrificial: the wheel wears first by design |
| Wheel, light duty | POM, PA, PEEK, brass, sintered metal | Quiet and cheap, lower load and temperature limits |
| Lubricant, small units | Grease | Simple, sealed-for-life, higher friction |
| Lubricant, larger units | Mineral EP oil, PAG, PAO | PAG usually gives the lowest friction but can be incompatible with mineral oil, some seals, and paints |

**Lubricant cautions**

- Sulfur-active EP additives in some mineral oils can attack bronze wheels.
- Do not mix lubricant chemistries without confirming compatibility.
- Oil level and worm position (worm above or below the wheel) affect splash lubrication and churning loss.
- **Break-in**: new bronze gearing is usually run in at moderate load before full rating. Friction falls during this period, which can change the lock margin.

### Load Capacity and Failure Modes

Load capacity of cylindrical worm gears is evaluated per DIN 3996 and ISO/TR 14521, with geometry and terminology in DIN 3975 and tolerances in DIN 3974. AGMA publishes worm-gearing practice in its 6022 and 6034 series [verify current editions]. The governing criteria are wheel tooth-root bending, flank surface durability (pitting), wear, scuffing (adhesive failure), temperature, and worm shaft deflection.

| Symptom | Likely Cause | Typical Remedy |
| --- | --- | --- |
| Growing backlash | Wheel flank wear | Replace wheel, improve lubrication, reduce load or sliding speed |
| Load creeps when stationary | Marginal lock margin, vibration, friction reduced by run-in | Reduce lead angle, add a brake or positive lock, re-evaluate $\mu$ range |
| Overheating, lubricant breakdown | Low efficiency, high duty cycle, undersized unit | Larger or multi-start unit, lower duty, better lubricant, cooling |
| Pitting or micropitting on wheel | Overloaded flanks, poor lubricant film | Higher-capacity wheel material, correct viscosity, better contact pattern |
| Scuffing or smearing | Boundary lubrication, high temperature, wrong additives | Check lubricant, reduce sliding speed, improve surface finish |
| Broken wheel teeth | Shock from output side (collision, back-load) | Add torque limiter or compliance, size for peak load |
| Axial end-play, noisy worm | Thrust bearing wear or poor preload | Replace bearing, set correct preload |
| Misaligned contact pattern | Centre distance or wheel axial position error | Shim wheel, check contact with marking compound |
| Stick-slip, jerky motion | Static-to-dynamic friction drop at low speed | Raise speed, adjust lubricant, use closed-loop torque smoothing |
| Cannot release clamp | Locked drive with insufficient release torque | Size motor for $T_{1,release}$, provide controlled release profile |

### Worm Drives in End-Effector Architectures

| Architecture | How the Worm Is Used | Benefit | Watch For |
| --- | --- | --- | --- |
| Parallel gripper, worm → rack or pinion | Worm turns wheel/pinion; rack carries jaws | Compact, high ratio, holds grip unpowered | Backlash at jaw, low efficiency, no overload compliance |
| Parallel gripper, worm → lever or cam | Worm gear sector drives jaw linkage | Force amplification from linkage plus worm ratio | Nonlinear force-stroke curve |
| Rotary wrist or tool spindle positioner | Worm drives output ring or shaft | Right-angle, thin package, position holding | Low efficiency, heat at high duty, collision loading |
| Finger joint in multi-finger hand | One miniature worm per joint | Joint holds posture with no power | Backlash accumulation, no back-drive for compliance or tactile reflex |
| Tool-changer or clamp lock | Worm rotates locking cam or ring | Lock cannot be back-driven by process load | Needs defined release torque and a limit or position sensor |

**Self-locking comparison with a lead screw.** Both depend on $\gamma \le \rho'$. A worm drive turns the axis 90° and supplies large single-stage reduction. A lead screw converts rotation directly into linear motion. If the gripper's motion is already rotary at the output, a worm is natural. If a linear jaw stroke is wanted directly, a lead screw may be simpler.

#### Comparison with Other Reduction Stages

[Inference: ranges are representative heuristics, so verify against vendor data.]

| Attribute | Worm | Planetary | Harmonic | Spur Stage |
| --- | --- | --- | --- | --- |
| Ratio per stage | ~5–100:1 | ~3–10:1 | ~30–160:1 | ~1–6:1 |
| Output axis | Right angle | Coaxial | Coaxial | Parallel |
| Efficiency | ~30–90% (lead-angle dependent) | ~90–97% | ~65–90% | ~95–98% |
| Back-drivable | Often not | Yes | Partially at high ratio | Yes |
| Backlash | Moderate to low (preloaded) | Low to moderate | Near zero | Moderate |
| Noise | Low | Moderate | Low | Moderate |
| Typical end-effector role | Holding, locking, right-angle packaging | General motor gearhead | Precision joints | Simple ratios |

### Design Variants

- **Double-enveloping (globoid) worm**: higher load capacity and efficiency, adjustable backlash, tighter alignment tolerance.
- **Multi-start worm**: larger lead angle, higher efficiency, back-drivable, lower ratio.
- **Hollow-shaft worm gearbox**: output shaft passes through the wheel for pass-through cabling or tooling.
- **Worm plus planetary or spur pre-stage**: motor speed is reduced first, so the worm sees lower sliding velocity and runs cooler.
- **Worm with clutch or torque limiter**: a slip element protects the wheel from output-side shock.
- **Motor-integrated worm shaft**: the worm is machined on the motor shaft to reduce part count and eliminate a coupling.

### Control and Sensing Considerations

- **Asymmetric friction**: closing against load and opening with load differ in efficiency, and a locked drive has a pronounced breakaway torque. Use direction-dependent feedforward or torque limits.
- **Current-based force estimation** is approximate, because efficiency varies with speed, temperature, wear, and direction. Use a load cell or strain gauge when force must be accurate.
- **Stall and hard-stop homing**: detect the current rise or following error at a mechanical stop, with the current limit set so the wheel teeth and stop are not overstressed.
- **Position feedback**: motor-side encoders miss backlash and slip. Add an output encoder where positioning accuracy or lock verification matters.
- **Hold strategy**: after a self-locking stage reaches its clamp force, the controller can reduce or remove motor current. Verify with a position or force check that the load is actually holding.
- **Release sequencing**: command a defined release torque or position profile rather than a step, to avoid shock when the stored elastic energy lets go.
- **Brake coordination**: where a brake backs up the worm stage, engage it before removing motor torque and release it before commanding motion.

```mermaid
flowchart TD
    A["Need power-off or zero-current holding?"] -->|"No"| B["Choose lead angle for efficiency; back-drivable is acceptable"]
    A -->|"Yes"| C{"Safety-critical, vibration, or shock present?"}
    C -->|"Yes"| D["Add brake or validated positive lock; worm lock is secondary"]
    C -->|"No"| E{"Lead angle below friction angle across the full mu range with margin?"}
    E -->|"Yes"| F["Use self-locking worm stage; size motor for low efficiency and release torque"]
    E -->|"No"| G["Reduce lead angle, improve friction control, or add a brake"]
    F --> H["Add torque limiter or compliance for output-side shock"]
```

### Worked Calculation

The script evaluates a single-start worm ($m_x = 1$ mm, $q = 14$, $z_1 = 1$, $z_2 = 30$, $\alpha_n = 20°$), the sensitivity of its lock behavior to friction, and a design point at 0.60 N·m output torque and 1000 rpm worm speed. The numbers are illustrative, not manufacturer data.

```python
import math

def worm_geometry(m_x, q, z1, z2):
    d1, d2 = q * m_x, z2 * m_x
    gamma = math.atan2(z1, q)                      # tan(gamma) = z1 / q
    return d1, d2, math.pi * m_x * z1, gamma, (d1 + d2) / 2.0, z2 / z1

def friction_angle(mu, alpha_n_deg=20.0):
    return math.atan(mu / math.cos(math.radians(alpha_n_deg)))

def eta_forward(gamma, rho):
    return math.tan(gamma) / math.tan(gamma + rho)

def eta_reverse(gamma, rho):
    return math.tan(gamma - rho) / math.tan(gamma)   # negative => self-locking

def forces(T2_Nm, d2_m, gamma, rho, alpha_n_deg=20.0):
    mu_eff = math.tan(rho)
    Ft2 = 2.0 * T2_Nm / d2_m
    Ft1 = Ft2 * math.tan(gamma + rho)
    Fr = Ft2 * math.tan(math.radians(alpha_n_deg)) / (math.cos(gamma) - mu_eff * math.sin(gamma))
    return Ft2, Ft1, Fr

def release_torque(T2_Nm, i, gamma, rho):
    return T2_Nm * math.tan(rho - gamma) / (i * math.tan(gamma)) if rho > gamma else 0.0

def sliding_speed(d1_mm, rpm, gamma):
    return math.pi * (d1_mm / 1000.0) * rpm / 60.0 / math.cos(gamma)

m_x, q, z1, z2 = 1.0, 14, 1, 30
d1, d2, lead, gamma, a, i = worm_geometry(m_x, q, z1, z2)
print(f"Geometry : d1={d1:.1f} mm, d2={d2:.1f} mm, a={a:.1f} mm, i={i:.0f}:1, "
      f"lead={lead:.2f} mm/rev, gamma={math.degrees(gamma):.2f} deg")
mu_crit = math.tan(gamma) * math.cos(math.radians(20.0))
print(f"Critical friction for locking: mu > {mu_crit:.3f}")

for mu in (0.05, 0.08, 0.12):
    rho = friction_angle(mu)
    ef, er = eta_forward(gamma, rho), eta_reverse(gamma, rho)
    print(f"mu={mu:.2f} : rho'={math.degrees(rho):.2f} deg, eta_fwd={ef*100:.1f} %, "
          f"eta_rev={er*100:.1f} %, self-locking={gamma < rho}")

mu, T2, n_in, J_load = 0.08, 0.60, 1000.0, 1.5e-4
rho = friction_angle(mu)
eta = eta_forward(gamma, rho)
Ft2, Ft1, Fr = forces(T2, d2 / 1000.0, gamma, rho)
T1 = T2 / (i * eta)
w2 = (n_in / i) * 2.0 * math.pi / 60.0
P_out = T2 * w2
P_in = P_out / eta
T_rel = release_torque(T2, i, gamma, rho)
print(f"Design point (mu=0.08): T_in={T1*1000:.1f} mN*m, Ft2=Fa1={Ft2:.2f} N, "
      f"Ft1=Fa2={Ft1:.2f} N, Fr={Fr:.2f} N")
print(f"Power    : P_out={P_out:.2f} W, P_in={P_in:.2f} W, heat={P_in - P_out:.2f} W, "
      f"v_s={sliding_speed(d1, n_in, gamma):.2f} m/s")
print(f"Release  : assist torque at worm={T_rel*1000:.2f} mN*m ({T_rel/T1*100:.1f} % of clamping torque)")
print(f"Inertia  : J_refl={J_load / i**2:.2e} kg*m^2 (J_load={J_load:.1e})")
```

**Output**

```plaintext
Geometry : d1=14.0 mm, d2=30.0 mm, a=22.0 mm, i=30:1, lead=3.14 mm/rev, gamma=4.09 deg
Critical friction for locking: mu > 0.067
mu=0.05 : rho'=3.05 deg, eta_fwd=57.1 %, eta_rev=25.4 %, self-locking=False
mu=0.08 : rho'=4.87 deg, eta_fwd=45.3 %, eta_rev=-19.1 %, self-locking=True
mu=0.12 : rho'=7.28 deg, eta_fwd=35.5 %, eta_rev=-78.1 %, self-locking=True
Design point (mu=0.08): T_in=44.1 mN*m, Ft2=Fa1=40.00 N, Ft1=Fa2=6.30 N, Fr=14.69 N
Power    : P_out=2.09 W, P_in=4.62 W, heat=2.52 W, v_s=0.73 m/s
Release  : assist torque at worm=3.81 mN*m (8.6 % of clamping torque)
Inertia  : J_refl=1.67e-07 kg*m^2 (J_load=1.5e-04)
```

**Interpretation**

- With $\gamma = 4.09°$, locking occurs only when $\mu$ exceeds about 0.067. At $\mu = 0.05$ the drive overhauls (reverse efficiency is positive), at $\mu = 0.08$ it locks with under 1° of margin, and at $\mu = 0.12$ it locks firmly. A 30:1 single-start worm is not automatically self-locking.
- Locking is gained by sacrificing efficiency. Forward efficiency falls from 57% to 36% as $\mu$ rises, and at the locking boundary it stays below 50%.
- The motor sees about 44 mN·m to deliver 0.60 N·m, which is roughly a 13.6× torque multiplication rather than the ideal 30×.
- The axial thrust on the worm (40 N) equals the tangential force on the wheel. It exceeds the worm's tangential force by about 6×, so the thrust bearings dominate bearing selection.
- About 2.5 W of the 4.6 W input becomes heat. That is acceptable for a short grip cycle, but continuous duty would need a thermal check.
- Releasing the locked clamp needs a small assist torque (about 3.8 mN·m here), roughly 9% of the clamping torque.
- The load inertia reflected to the worm is reduced by $i^2 = 900$, which is helpful for motor tuning.
- This example has bounded friction values only. Real $\mu$ should be measured or taken from vendor data over the temperature and wear range, and the lock margin judged against the lowest expected value.

### Design Best Practices

- Choose the lead angle from the lock requirement and efficiency budget together. Check lock margin with the lowest realistic $\mu$, not a nominal one.
- If holding matters for safety or for vibration environments, add a brake or positive lock, and treat worm self-locking as a secondary measure.
- Provide a torque limiter or compliance on the output side where collisions or back-loading from the process are possible.
- Use thrust bearings suited to reversing axial load, and set their preload to remove end-play without excessive drag.
- Verify the contact pattern at assembly (marking compound) and control centre distance and wheel axial position.
- Select the lubricant for the wheel material, temperature range, and seal compatibility. Do not mix chemistries.
- Allow for run-in and re-verify lock behavior and backlash after break-in.
- Size the motor for the worst-case (lowest-efficiency) start-up condition and for release torque.
- Use an output encoder if position accuracy or holding verification matters.
- Validate on the real mechanism. Efficiency and lock behavior vary with load, speed, temperature, and wear, and vendor data may not match field conditions.

**Conclusion**

Worm drives give end effectors a compact right-angle, high-ratio reduction stage whose key feature is the ability to hold a load without motor power. Self-locking occurs when the lead angle is at or below the friction angle ($\gamma \le \rho'$), and it follows directly from the helix-and-friction geometry. It comes with forward efficiency below 50%, significant heat, high start-up friction, and a release torque. Because friction varies with materials, lubrication, sliding speed, temperature, wear, and vibration, the lock margin must be assessed across the full operating range, and a brake or positive lock should back up any safety-relevant holding function. With force analysis, correct bearings, lubricant selection, and torque-limited protection against output-side shock, a worm stage is a reliable, quiet, and economical actuation element for grippers, wrists, and locking mechanisms.

**Related Topics**

- Lead screws, ball screws, and rack and pinion drives
- Planetary, harmonic, and cycloidal gearheads for end effectors
- Spring-applied electromagnetic brakes and fail-safe holding
- Non-back-drivable devices: wrap-spring clutches, ratchets, and no-back mechanisms
- Torque limiters, slip clutches, and series-elastic compliance
- Motor selection and torque-speed matching (stepper, BLDC, servo)
- Gripper force control, current sensing, and load-cell feedback
- Backlash measurement and compensation, and dual-loop control
- Lubrication, sealing, and thermal management of small gearboxes
- Functional-safety design for gripper holding functions (ISO 13849, ISO 10218)