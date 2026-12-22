## Wedge hook, toggle lever, cam, and scotch yoke mechanisms


Mechanical grippers rarely connect the actuator (a pneumatic piston, an electric motor, a hydraulic cylinder) directly to the jaws. A **motion-conversion mechanism** sits between them. It converts the actuator's motion into synchronized jaw motion, multiplies force, and often provides self-locking or holding behavior. Four kinematic families dominate parallel and angular grippers:

- **Wedge hook**: an inclined slot or hook profile converts piston axial motion into lateral jaw motion.
- **Toggle lever**: a knee-joint linkage gives very high force near its dead-center position.
- **Cam**: a profiled surface or groove gives a designer-defined stroke-versus-force characteristic.
- **Scotch yoke**: a crank pin in a slot converts rotation into pure harmonic linear motion.

### Force-Transmission Fundamentals

#### Principle of Virtual Work

Ignoring friction and elasticity, input power equals output power. For an actuator force $F_a$ moving $\delta x_a$ and $n$ jaws each producing force $F_j$ over displacement $\delta x_j$, with mechanism efficiency $\eta$:

$$n\,F_j\,\delta x_j = \eta\,F_a\,\delta x_a
\quad\Rightarrow\quad
F_j = \eta\,\frac{F_a}{n}\,\frac{dx_a}{dx_j}$$

For a rotary input with torque $T$ and input angle $\theta$:

$$F_j = \eta\,\frac{T}{n}\,\frac{d\theta}{dx_j}$$

The derivative $dx_a/dx_j$ (or $d\theta/dx_j$) is the **transmission ratio**. It shows the core trade-off: every mechanism that multiplies force does so by reducing jaw stroke relative to input stroke. The four mechanisms differ in how that ratio varies over the stroke.

#### Friction Angle

For Coulomb friction with coefficient $\mu$, the friction angle is:

$$\varphi = \arctan\mu$$

Sliding contact reaction forces tilt from the surface normal by $\varphi$. This is the basis for the efficiency and self-locking expressions below.

#### Requirement: Friction-Grip Force

For a two-jaw parallel gripper holding a part by friction (force-fit), the grip force required per jaw is:

$$F_g = \frac{m\,(g+a)\,S}{\mu\,n_c}$$

where $m$ is the part mass, $a$ the peak acceleration along the load direction, $S$ the safety factor, $\mu$ the jaw-to-part friction coefficient, and $n_c$ the number of contact surfaces (2 for a two-jaw gripper).

**Key Points**

- Force multiplication and stroke reduction are inseparable. High-ratio mechanisms yield short jaw strokes per unit of input motion.
- A constant ratio (wedge) gives constant force across the stroke. A variable ratio (toggle, cam, scotch yoke) gives force that depends on jaw position.
- Self-locking (holding force without actuator power) is determined by the friction angle relative to the mechanism's pressure or wedge angle.
- Real force output is reduced by friction, clearance, and elasticity. Behavior varies with lubrication, wear, temperature, and manufacturing tolerance.

```mermaid
flowchart LR
    A["Actuator: piston, motor, or other source"] --> B["Motion-conversion mechanism"]
    B --> C["Jaw guide and slide"]
    C --> D["Finger and part contact"]
    B -.-> E["Transmission ratio sets force vs. stroke"]
    E -.-> D
```

### Wedge Hook Mechanism

#### Operating Principle

A **wedge hook** drive uses a wedge plate (or a piston carrying inclined hook-shaped slots). Each jaw carries a pin, slide block, or T-nut that rides in an inclined slot. When the piston moves axially, the slot's incline forces each jaw to move laterally along its guide.

The "hook" distinguishes it from a plain wedge. The slot profile (T-slot, dovetail, or enclosed groove) captures the jaw's follower on both flanks, so the mechanism is **form-closed**. The wedge pushes the jaw to close and pulls it to open, and no return spring is required.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 320" width="520" height="320" role="img" font-family="sans-serif" font-size="12">
<title>Wedge hook gripper schematic (svg_diagram)</title>
<text x="260" y="16" text-anchor="middle" font-weight="bold" fill="currentColor">Wedge hook gripper (svg_diagram)</text>
<rect x="250" y="30" width="20" height="30" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<rect x="205" y="60" width="110" height="140" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<line x1="258" y1="85" x2="216" y2="190" stroke="currentColor" stroke-width="6" stroke-opacity="0.35" stroke-linecap="round" />
<line x1="262" y1="85" x2="304" y2="190" stroke="currentColor" stroke-width="6" stroke-opacity="0.35" stroke-linecap="round" />
<line x1="258" y1="85" x2="258" y2="190" stroke="currentColor" stroke-dasharray="3 3" />
<text x="246" y="125" fill="currentColor">α</text>
<line x1="220" y1="180" x2="220" y2="200" stroke="currentColor" stroke-width="2" />
<line x1="300" y1="180" x2="300" y2="200" stroke="currentColor" stroke-width="2" />
<circle cx="220" cy="180" r="6" fill="currentColor" />
<circle cx="300" cy="180" r="6" fill="currentColor" />
<rect x="140" y="200" width="100" height="32" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<rect x="280" y="200" width="100" height="32" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<rect x="140" y="232" width="20" height="50" fill="currentColor" fill-opacity="0.25" stroke="currentColor" />
<rect x="360" y="232" width="20" height="50" fill="currentColor" fill-opacity="0.25" stroke="currentColor" />
<rect x="200" y="244" width="120" height="38" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<text x="260" y="268" text-anchor="middle" fill="currentColor">part</text>
<text x="190" y="220" text-anchor="middle" fill="currentColor">jaw 1</text>
<text x="345" y="220" text-anchor="middle" fill="currentColor">jaw 2</text>
<line x1="300" y1="28" x2="300" y2="56" stroke="currentColor" stroke-width="2" marker-end="url(#ah1)" />
<text x="312" y="46" fill="currentColor">F_p</text>
<line x1="105" y1="216" x2="135" y2="216" stroke="currentColor" stroke-width="2" marker-end="url(#ah1)" />
<line x1="415" y1="216" x2="385" y2="216" stroke="currentColor" stroke-width="2" marker-end="url(#ah1)" />
<text x="118" y="208" text-anchor="middle" fill="currentColor">F_j</text>
<text x="400" y="208" text-anchor="middle" fill="currentColor">F_j</text>
<text x="325" y="100" fill="currentColor">wedge plate with</text>
<text x="325" y="114" fill="currentColor">inclined hook slots</text>
<text x="260" y="308" text-anchor="middle" fill="currentColor">s_j = s_p tan α | F_j = F_p / (n tan(α + φ))</text>
</svg>

#### Kinematics

Let $\alpha$ be the angle between the slot centerline and the piston axis, $s_p$ the piston displacement, and $s_j$ the lateral displacement of one jaw:

$$s_j = s_p\tan\alpha
\qquad
v_j = v_p\tan\alpha$$

Because $\tan\alpha$ is constant for a straight slot, the transmission ratio is constant. The jaw force is therefore constant across the stroke, independent of part size within the gripping range.

#### Force Analysis

Neglecting friction, with $n$ jaws sharing the piston force $F_p$:

$$F_j = \frac{F_p}{n\tan\alpha}$$

With friction at the slot surface (friction angle $\varphi$), the reaction tilts by $\varphi$ and the slot-friction-limited force becomes:

$$F_j = \frac{F_p}{n\tan(\alpha+\varphi)}$$

The wedge efficiency from slot friction alone is:

$$\eta_w = \frac{\tan\alpha}{\tan(\alpha+\varphi)}$$

Friction in the jaw guides reduces output further. Practical combined efficiencies are commonly in the range of roughly 0.6 to 0.9 [Inference: this depends on lubrication, surface finish, and load, and should be verified for a specific design].

#### Back-Driving and Self-Locking

If the jaw force tries to drive the wedge backward (for example, a part pushing the jaws open), friction reverses direction and the required piston force is:

$$F_p = n\,F_j\tan(\alpha-\varphi)$$

The mechanism is **self-locking** when $\alpha\le\varphi$, because no jaw load can back-drive the piston. For steel-on-steel with $\mu\approx0.1$, $\varphi\approx5.7^\circ$, so practical gripper angles (commonly 10° to 30° [Inference: typical design practice]) are **not** self-locking. Holding after air loss must come from a spring, a mechanical lock, or a very shallow angle.

**Force and stroke ratio for ideal wedge geometry ($n=2$, $\mu=0$)**

| $\alpha$ | $\tan\alpha$ (jaw stroke per piston stroke) | $F_j/F_p$ |
| --- | --- | --- |
| 10° | 0.176 | 2.84 |
| 15° | 0.268 | 1.87 |
| 20° | 0.364 | 1.37 |
| 30° | 0.577 | 0.87 |
| 45° | 1.000 | 0.50 |

#### Design Considerations

- **Angle selection**: A small $\alpha$ gives high force but a short jaw stroke. A large $\alpha$ gives a longer stroke, lower force, and a higher risk of the jaw guide binding.
- **Moment capacity**: Finger loads create a tilting moment on the jaw guide. Wedge hook grippers usually use long, wide flat or T-slot guides, which gives high stiffness and moment capacity. The guide, not the wedge, normally limits the permissible finger length and load.
- **Contact surfaces**: The slot and follower are line or surface contacts. Hardened and ground tool steel (often 58 to 62 HRC), nitriding, or low-friction coatings are typical choices.
- **Backlash**: Slot-to-follower clearance affects jaw repeatability and centering. Closer fits improve repeatability but increase friction and sensitivity to contamination.

**Example**

A pneumatic parallel gripper has a 32 mm piston bore, 0.6 MPa supply pressure, $n=2$ jaws, slot angle $\alpha=20^\circ$, and $\mu=0.1$ ($\varphi=5.71^\circ$).

1. Piston force: $F_p = 0.6\times\frac{\pi}{4}\times32^2 \approx 482.5\ \text{N}$
2. Ideal jaw force: $F_j = \frac{482.5}{2\tan20^\circ} \approx 663\ \text{N}$
3. With slot friction: $F_j = \frac{482.5}{2\tan25.71^\circ} \approx 501\ \text{N}$ per jaw
4. Slot efficiency: $\eta_w = 0.364/0.4815 \approx 0.76$
5. For a 20 mm piston stroke, each jaw moves $20\tan20^\circ \approx 7.28\ \text{mm}$, so the total opening is about 14.6 mm.

**Advantages**: constant force over the stroke, compact form, high moment capacity, positive (form-closed) open and close, good centering.

**Limitations**: short jaw stroke per piston stroke, sliding wear in the slots, sensitivity to contamination, and no self-locking at practical angles.

#### Angular Gripper Variant

In angular (pivoting-jaw) grippers, the piston carries a cross-pin that rides in an inclined or straight slot cut in a pivoting jaw lever. The slot geometry sets the jaw angle as a function of piston position. This variant is related to the scotch yoke geometry described below.

### Toggle Lever Mechanism

#### Operating Principle

A **toggle lever** (knee-joint) mechanism consists of two links pinned at a common knee. The actuator pushes the knee perpendicular to the line connecting the two outer ends. As the links approach collinearity (the dead-center position), the output force rises toward very large values while the output displacement per unit of input shrinks to zero.

In a typical external-grip layout, one end of each toggle is pinned to the gripper frame at an anchor point on the outer side. The other end is pinned to the jaw slider. The actuator drives the knee toward the line between the anchor and the jaw, so the links straighten and the jaw moves inward toward the part. Maximum force occurs at the end of the closing stroke, which is where grip force is needed.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 240" width="520" height="240" role="img" font-family="sans-serif" font-size="12">
<title>Toggle lever gripper schematic (svg_diagram)</title>
<text x="260" y="16" text-anchor="middle" font-weight="bold" fill="currentColor">Toggle lever gripper (svg_diagram)</text>
<rect x="20" y="95" width="20" height="70" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<line x1="40" y1="130" x2="330" y2="130" stroke="currentColor" stroke-dasharray="4 3" />
<line x1="50" y1="130" x2="154" y2="81" stroke="currentColor" stroke-width="4" />
<line x1="154" y1="81" x2="258" y2="130" stroke="currentColor" stroke-width="4" />
<rect x="248" y="114" width="72" height="32" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<rect x="332" y="105" width="56" height="50" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<rect x="388" y="85" width="18" height="90" fill="currentColor" fill-opacity="0.25" stroke="currentColor" />
<circle cx="50" cy="130" r="6" fill="currentColor" />
<circle cx="154" cy="81" r="6" fill="currentColor" />
<circle cx="258" cy="130" r="6" fill="currentColor" />
<line x1="154" y1="30" x2="154" y2="70" stroke="currentColor" stroke-width="2" marker-end="url(#ah2)" />
<text x="166" y="52" fill="currentColor">P</text>
<text x="140" y="72" text-anchor="end" fill="currentColor">B (knee)</text>
<path d="M 80 130 A 30 30 0 0 0 77.2 117.3" fill="none" stroke="currentColor" />
<text x="90" y="124" fill="currentColor">β</text>
<line x1="300" y1="100" x2="328" y2="100" stroke="currentColor" stroke-width="2" marker-end="url(#ah2)" />
<text x="314" y="94" text-anchor="middle" fill="currentColor">Q</text>
<text x="50" y="185" text-anchor="middle" fill="currentColor">A (fixed pivot)</text>
<text x="270" y="168" text-anchor="middle" fill="currentColor">C (jaw pin)</text>
<text x="360" y="195" text-anchor="middle" fill="currentColor">part</text>
<text x="260" y="228" text-anchor="middle" fill="currentColor">Q = P / (2 tan β); link length L each; jaw reaches the part as β → 0</text>
</svg>

#### Force Analysis

Let each link have length $L$ and make angle $\beta$ with the line of jaw motion. The knee force $P$ acts perpendicular to that line. Resolving forces at the knee gives the link force $F_L$:

$$P = 2F_L\sin\beta
\quad\Rightarrow\quad
F_L = \frac{P}{2\sin\beta}$$

The component along the jaw axis is the output force:

$$Q = F_L\cos\beta = \frac{P}{2\tan\beta}$$

The same result follows from virtual work. With knee height $y=L\sin\beta$ and jaw-axis extent $x=L\cos\beta$ per link, $P\,\delta y = 2Q\,|\delta x|$ gives $Q=P/(2\tan\beta)$.

**Jaw position:** with the anchor on the outside, the distance from anchor to jaw pin is $s=2L\cos\beta$. The jaw displacement between an open angle $\beta_o$ and a grip angle $\beta_g$ is:

$$\Delta s = 2L\left(\cos\beta_g-\cos\beta_o\right)$$

**Force multiplication versus toggle angle:**

| $\beta$ | $Q/P = 1/(2\tan\beta)$ |
| --- | --- |
| 30° | 0.87 |
| 20° | 1.37 |
| 15° | 1.87 |
| 10° | 2.84 |
| 5° | 5.72 |
| 3° | 9.54 |
| 1° | 28.6 |

#### Pin Friction

Friction in the pivots reduces the effective multiplication. Using the friction-circle concept, each pin of radius $r_p$ with coefficient $\mu_p$ shifts the line of action of the link force by approximately $\rho=\mu_p r_p$. A first-order correction treats this as an increase in the effective toggle angle:

$$\delta \approx \frac{2\mu_p r_p}{L}
\qquad
Q \approx \frac{P}{2\tan(\beta+\delta)}$$

This is an approximation. The real correction depends on the sign of the offsets at each pin, pin clearances, and link bending.

#### Sensitivity, Stiffness, and Locking

- **Sensitivity to part size**: Because $Q\propto 1/\tan\beta$, a small change in part size near dead center changes $\beta$ and therefore the grip force substantially. Toggle grippers suit consistent part dimensions, or require a compliance element (spring-loaded fingers, flexure, or a force-limited link).
- **Finite real force**: The theoretical force tends to infinity at $\beta\to0$. In hardware, elasticity of links, pins, and housing, plus pin clearance, limits the achievable force. The limit is design-specific.
- **Over-center locking**: If the knee is allowed to pass slightly past the dead-center line and rest against a hard stop, any load on the jaw pushes the knee further against the stop. The jaw is then held with no actuator force. This is the main reason toggles are used in power-loss-safe gripping and clamping. The release stroke must overcome the stop, so release force and pin friction need to be sized accordingly.
- **Speed**: Jaw speed is $v_j = v_p\,\tan\beta$-proportional, so it falls toward zero near dead center, which gives a soft approach.

**Example**

A toggle gripper has link length $L=30$ mm, pin radius $r_p=2$ mm, $\mu_p=0.1$, knee force $P=400$ N per toggle, and grip angle $\beta=10^\circ$.

1. Ideal: $Q = \frac{400}{2\tan10^\circ} \approx 1134\ \text{N}$
2. Friction correction: $\delta = \frac{2(0.1)(2)}{30} = 0.0133\ \text{rad} \approx 0.76^\circ$
3. With friction: $Q \approx \frac{400}{2\tan10.76^\circ} \approx 1052\ \text{N}$

**Advantages**: very high force from a small actuator, soft approach, over-center holding.

**Limitations**: highly non-uniform force across the stroke, short high-force window, sensitivity to part tolerance, pin wear and clearance effects.

#### Angular Gripper Variant

In angular grippers, a piston-and-link toggle drives each pivoting jaw lever. The piston pushes a link pinned to a jaw arm. The torque on the jaw is the link force times its perpendicular lever arm about the jaw pivot, so torque rises as the link approaches alignment with the jaw arm.

### Cam Mechanisms

#### Operating Principle

A **cam** converts the actuator's motion into jaw motion through a precisely shaped contact surface. In grippers, the actuator is usually a rotary electric motor (often through a gear reducer) or a rotary pneumatic actuator, although a **linear (wedge) cam** driven by a piston is also common.

Common gripper cam forms:

| Cam form | Description | Typical use |
| --- | --- | --- |
| Disc (plate) cam, roller follower | Rotating profiled disc, follower pushed by a spring | Compact electric grippers, clamping |
| Groove (face) cam | Follower pin captured in a groove, positive drive both ways | Grippers needing positive open and close |
| Barrel (cylindrical) cam | Groove cut around a cylinder, follower moves axially | Multi-finger or axial-stroke designs |
| Linear (slider) cam | Inclined or curved surface on a sliding block | Piston-driven jaws (related to the wedge hook) |
| Eccentric cam | Circular disc with offset axis | Simple clamping, over-center holding |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 260" width="520" height="260" role="img" font-family="sans-serif" font-size="12">
<title>Disc cam gripper schematic (svg_diagram)</title>
<text x="260" y="16" text-anchor="middle" font-weight="bold" fill="currentColor">Disc cam with roller follower (svg_diagram)</text>
<path d="M 90 130 C 90 100, 120 90, 150 95 C 175 100, 195 118, 190 135 C 185 160, 150 175, 120 168 C 100 163, 90 150, 90 130 Z" fill="currentColor" fill-opacity="0.1" stroke="currentColor" stroke-width="2" />
<circle cx="130" cy="130" r="3" fill="currentColor" />
<text x="130" y="195" text-anchor="middle" fill="currentColor">cam axis</text>
<circle cx="202" cy="135" r="12" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="214" y1="135" x2="270" y2="135" stroke="currentColor" stroke-width="3" />
<rect x="270" y="115" width="50" height="40" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<rect x="320" y="100" width="20" height="70" fill="currentColor" fill-opacity="0.25" stroke="currentColor" />
<rect x="355" y="110" width="50" height="50" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<rect x="405" y="95" width="20" height="80" fill="currentColor" fill-opacity="0.25" stroke="currentColor" />
<text x="380" y="190" text-anchor="middle" fill="currentColor">part</text>
<text x="295" y="105" text-anchor="middle" fill="currentColor">jaw</text>
<text x="214" y="108" text-anchor="middle" fill="currentColor">roller follower</text>
<path d="M 95 215 A 55 55 0 0 0 165 215" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#ah3)" />
<text x="130" y="238" text-anchor="middle" fill="currentColor">T, ω</text>
<text x="260" y="256" text-anchor="middle" fill="currentColor">F_f = η T / (ds/dθ); tan ψ = (ds/dθ) / (R_p + s)</text>
</svg>

#### Kinematics and Pressure Angle

Let $s(\theta)$ be the follower (jaw) displacement as a function of cam angle $\theta$. For a translating roller follower with zero offset and prime-circle radius $R_p$, the **pressure angle** $\psi$ (the angle between the contact normal and the follower's motion direction) is:

$$\tan\psi = \frac{ds/d\theta}{R_p+s}$$

A common guideline for translating followers is to keep $\psi \le 30^\circ$ to limit side load on the follower guide and avoid jamming. Larger values are tolerated for oscillating followers, but the limit depends on bearing quality and lubrication.

#### Force Transmission

With cam torque $T$, the tangential force at the prime circle is $F_t = T/(R_p+s)$. Neglecting friction, the follower (jaw) force is:

$$F_f = \frac{F_t}{\tan\psi} = \frac{T}{ds/d\theta}$$

This equals the virtual-work result and shows the key idea: **jaw force is inversely proportional to the local slope of the cam profile.** With friction angle $\varphi_c$ at the contact (small for a rolling roller, larger for a sliding flat or pin), the expression becomes:

$$F_f = \frac{F_t}{\tan(\psi+\varphi_c)}$$

and an overall efficiency $\eta$ captures the combined losses:

$$F_f = \eta\,\frac{T}{ds/d\theta}$$

#### Profile Design Strategy for Grippers

A gripper cam is usually designed in segments:

1. **Approach segment**: steep slope (large $ds/d\theta$), giving fast jaw motion at low force.
2. **Grip (force) segment**: shallow slope (small $ds/d\theta$), giving high force from a small motor torque.
3. **Dwell (hold) segment**: a circular arc concentric with the cam axis ($ds/d\theta=0$). The contact normal passes through the cam axis, so the follower load produces no back-torque on the cam. The jaw is held without motor torque, which provides a form of self-locking.

For smooth transitions between segments, standard motion laws can be used. The cycloidal rise over a rotation $\Theta$ and total lift $h$ is:

$$s(\theta)=h\left[\frac{\theta}{\Theta}-\frac{1}{2\pi}\sin\!\left(\frac{2\pi\theta}{\Theta}\right)\right]$$



$$\frac{ds}{d\theta}=\frac{h}{\Theta}\left[1-\cos\!\left(\frac{2\pi\theta}{\Theta}\right)\right]$$

The cycloidal law has zero slope at both ends (and therefore zero velocity and acceleration), which gives smooth starts and stops. Constant-slope (Archimedean spiral) segments give constant force and speed but require blended transitions to avoid acceleration spikes.

#### Eccentric Cam Locking

An eccentric circular cam of radius $R$ with offset $e$ is self-locking approximately when $e \le R\sin\varphi$ (about $\mu R$ for small $\varphi$). This is the basis of many simple clamp levers. The true behavior depends on pivot friction and contact geometry.

#### Contact Stress

The cam-roller contact is a line contact. The peak Hertz pressure is:

$$p_{\max}=\sqrt{\frac{F'\,E^{*}}{\pi R^{*}}}
\qquad
\frac{1}{E^{*}}=\frac{1-\nu_1^2}{E_1}+\frac{1-\nu_2^2}{E_2}
\qquad
\frac{1}{R^{*}}=\frac{1}{R_1}+\frac{1}{R_2}$$

where $F'$ is the normal force per unit contact length and $R_1$, $R_2$ are the local radii of curvature of the cam and roller. The high-force, shallow-slope zone concentrates load on a small cam arc, so that zone usually governs wear. Cams are commonly case-hardened or through-hardened steel with ground, polished profiles. Allowable contact pressure depends on material, hardness, and lubrication, and should be taken from the material supplier or a recognized standard.

**Example**

An electric gripper uses a cam with prime radius $R_p=20$ mm, motor torque at the cam $T=0.8$ N·m (800 N·mm), and overall efficiency $\eta=0.85$.

- Approach segment: slope 6 mm/rad over 60° (1.047 rad), giving a stroke of about 6.28 mm. Force $=0.85\times800/6\approx113\ \text{N}$. Initial pressure angle $\psi=\arctan(6/20)\approx16.7^\circ$.
- Grip segment: slope 0.8 mm/rad over 25° (0.436 rad), giving a stroke of about 0.35 mm. Force $=0.85\times800/0.8=850\ \text{N}$. Pressure angle $\psi=\arctan(0.8/26.28)\approx1.7^\circ$.
- The same 0.8 N·m produces about 7.5 times more jaw force in the grip segment, at the price of a tiny stroke.

**Advantages**: a freely designed force-versus-stroke characteristic, high force from small motors, dwell-based holding, compact and precise.

**Limitations**: high contact stress, manufacturing cost of the profile, a fixed stroke law (changing it means changing the cam), and sensitivity to wear in the high-force zone.

#### Angular Gripper Variant

A cam can drive an oscillating follower (a pivoting jaw lever). The relationship is then torque-based: jaw torque equals cam torque divided by the ratio $d\theta_{\text{cam}}/d\theta_{\text{jaw}}$ (times efficiency). The same slope-versus-force logic applies.

### Scotch Yoke Mechanism

#### Operating Principle

A **scotch yoke** converts rotation to linear motion. A crank pin of radius $r$ rotates about the crank axis and slides inside a straight slot in the yoke. The slot is perpendicular to the direction of yoke travel. The yoke is constrained by a guide to move only along that direction. The result is pure simple harmonic motion without the connecting-rod angularity of a slider-crank.

In a parallel gripper, a rotating disc carries two diametrically opposed pins. Each pin engages a slot in its own jaw, so the jaws move symmetrically in opposite directions.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 260" width="520" height="260" role="img" font-family="sans-serif" font-size="12">
<title>Scotch yoke parallel gripper schematic (svg_diagram)</title>
<text x="260" y="16" text-anchor="middle" font-weight="bold" fill="currentColor">Scotch yoke parallel gripper (svg_diagram)</text>
<rect x="250" y="55" width="130" height="47" fill="currentColor" fill-opacity="0.12" stroke="currentColor" />
<rect x="360" y="55" width="20" height="145" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<rect x="140" y="118" width="130" height="47" fill="currentColor" fill-opacity="0.12" stroke="currentColor" />
<rect x="140" y="118" width="20" height="82" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<rect x="266" y="60" width="10" height="42" fill="currentColor" fill-opacity="0.3" />
<rect x="244" y="118" width="10" height="42" fill="currentColor" fill-opacity="0.3" />
<circle cx="260" cy="110" r="24" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="2" />
<line x1="271.3" y1="98.7" x2="248.7" y2="121.3" stroke="currentColor" stroke-dasharray="3 2" />
<circle cx="271.3" cy="98.7" r="4" fill="currentColor" />
<circle cx="248.7" cy="121.3" r="4" fill="currentColor" />
<circle cx="260" cy="110" r="2" fill="currentColor" />
<rect x="200" y="170" width="120" height="30" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<text x="260" y="190" text-anchor="middle" fill="currentColor">part</text>
<line x1="420" y1="78" x2="392" y2="78" stroke="currentColor" stroke-width="2" marker-end="url(#ah4)" />
<line x1="100" y1="141" x2="130" y2="141" stroke="currentColor" stroke-width="2" marker-end="url(#ah4)" />
<text x="430" y="82" fill="currentColor">jaw 2</text>
<text x="70" y="145" fill="currentColor">jaw 1</text>
<text x="260" y="222" text-anchor="middle" fill="currentColor">crank disc with two opposed pins (T, ω)</text>
<text x="260" y="244" text-anchor="middle" fill="currentColor">x = ± r sin θ; F = T / (r (cos θ + μ sin θ))</text>
</svg>

#### Kinematics

For crank radius $r$ and crank angle $\theta$ (measured so that $\theta=0$ is mid-stroke), the yoke position, velocity, and acceleration are:

$$x = r\sin\theta
\qquad
\dot{x}=r\omega\cos\theta
\qquad
\ddot{x}=-r\omega^{2}\sin\theta$$

The stroke is $2r$ per yoke. In the opposed-pin parallel arrangement, jaw positions are $x_{1,2}=x_0\pm r\sin\theta$, so the total opening change is $4r$ for full travel.

#### Force Analysis

Neglecting friction, virtual work gives:

$$F = \frac{T}{r\cos\theta}$$

Force rises toward infinity as $\theta\to90^\circ$, which is the end of the stroke where the crank pin is at maximum extension and the slot normal is aligned with the yoke direction. This is a dead-center effect similar to a toggle, but with sinusoidal rather than hyperbolic character.

**With sliding friction** between pin (or slider block) and slot, the friction force along the slot adds a torque term and the result becomes:

$$F = \frac{T}{r\left(\cos\theta+\mu\sin\theta\right)}$$

At $\theta=90^\circ$ the force is bounded: $F_{\max}=T/(\mu r)$. The friction coefficient $\mu$ here applies to sliding at the pin-slot interface. A roller or needle bearing on the pin reduces the effective $\mu$ dramatically. Crank-bearing friction and guide friction are additional losses not included above.

#### Back-Driving and Self-Locking

When the load tries to rotate the crank backward, friction reverses direction. The torque required at the crank is $F\,r(\cos\theta-\mu\sin\theta)$. This reaches zero at:

$$\tan\theta=\frac{1}{\mu}
\quad\Rightarrow\quad
\theta=90^\circ-\varphi$$

Beyond that angle, the mechanism cannot be back-driven by the jaw load: it is self-locking near the end of travel. For $\mu=0.1$ this threshold is about 84.3°. Practical self-locking depends on actual friction, which varies with lubrication and wear, and it should be verified by test.

#### Linear Piston Variant for Angular Grippers

In many pneumatic angular grippers, a piston carries a cross-pin that engages a slot in a pivoting jaw. Let the pin travel along a line at perpendicular distance $d$ from the jaw pivot, and let $\phi$ be the angle between the slot and the perpendicular to the piston axis. The relationships (frictionless) are:

$$x_p = d\tan\phi
\qquad
T_j = \frac{F_p\,d}{\cos^{2}\phi}$$

The jaw torque rises with jaw angle. The fingertip force at lever length $L_f$ from the pivot is $F_t \approx T_j/L_f$, assuming force perpendicular to the finger.

**Example (parallel scotch yoke)**

A motor-driven disc with torque at the crank $T=1.2$ N·m (1200 N·mm), $r=5$ mm, and $\mu=0.1$ at the pin-slot interface:

| $\theta$ | Ideal $F$ (N) | With friction $F$ (N) |
| --- | --- | --- |
| 0° | 240 | 240 |
| 30° | 277 | 262 |
| 60° | 480 | 409 |
| 80° | 1382 | 882 |

At $\theta=80^\circ$ the yoke has moved $5\sin80^\circ\approx4.92$ mm from mid-stroke. Friction cuts the force there by about 36% relative to the ideal.

**Example (angular piston variant)**

A piston with 300 N total force acts through a cross-pin shared by two jaws (150 N each), $d=10$ mm, and finger length $L_f=40$ mm. At $\phi=0^\circ$, $T_j=1.5$ N·m and $F_t\approx37.5$ N. At $\phi=20^\circ$, $T_j=1.5/\cos^2 20^\circ\approx1.70$ N·m and $F_t\approx42.5$ N.

**Advantages**: smooth, purely harmonic motion, symmetric jaw motion from one rotating element, compact, rising force near end of stroke, good for motor drives.

**Limitations**: sliding contact and wear in the slot, backlash, side load on the guide, force that varies strongly with position, high contact stress at the pin-slot interface at high force.

### Comparative Analysis

| Property | Wedge hook | Toggle lever | Cam | Scotch yoke |
| --- | --- | --- | --- | --- |
| Input | Linear (piston) | Linear (piston) | Rotary or linear | Rotary (or piston in angular variant) |
| Ideal force law | $F_p/(n\tan\alpha)$ | $P/(2\tan\beta)$ | $T/(ds/d\theta)$ | $T/(r\cos\theta)$ |
| Force vs. stroke | Constant | Rises sharply near dead center | Designer-defined | Rises toward end of stroke |
| Jaw speed vs. input | Constant ratio | Falls to zero near dead center | Designer-defined | Sinusoidal |
| Self-locking | Only if $\alpha\le\varphi$ | Yes, with over-center stop | Yes, on concentric dwell | Near end of stroke if $\theta\ge90^\circ-\varphi$ |
| Tolerance to part-size variation | High | Low | Medium (profile-dependent) | Medium |
| Moment capacity | High (long guides) | Depends on guide design | Depends on guide design | Depends on guide design |
| Main wear zone | Slot surfaces | Pins | Cam-roller contact | Pin-slot interface |
| Typical context | Pneumatic parallel grippers | High-force compact grippers, clamps | Electric grippers, clamps | Motor-driven parallel and angular grippers |

### Selection and Design Workflow

```mermaid
flowchart TD
    S["Define payload, grip force, stroke, cycle time, power-loss behavior"] --> Q1{"Actuator type?"}
    Q1 -->|"Pneumatic linear"| Q2{"Constant force over a range of part sizes?"}
    Q2 -->|"Yes"| W["Wedge hook"]
    Q2 -->|"No, fixed part size and maximum force"| T["Toggle lever"]
    Q1 -->|"Rotary motor"| Q3{"Need tailored force profile or dwell holding?"}
    Q3 -->|"Yes"| C["Cam"]
    Q3 -->|"No, symmetric harmonic motion"| Y["Scotch yoke"]
    W --> V["Size guides for finger moment and verify force with friction"]
    T --> V
    C --> V
    Y --> V
    V --> P["Prototype, measure force vs. stroke, iterate"]
```

**Procedure:**

1. **Compute required grip force** per jaw using $F_g=\frac{m(g+a)S}{\mu n_c}$. For example, $m=1.5$ kg, $a=5\ \text{m/s}^2$, $S=2$, $\mu=0.3$, $n_c=2$ gives $F_g\approx74$ N per jaw.
2. **Define stroke and part-size range.** A wide range of part sizes favors constant-force mechanisms (wedge hook). A single fixed size favors toggle or cam.
3. **Choose the actuator and holding requirement.** If the gripper must hold on power or air loss, prefer over-center toggle, cam dwell, or a spring-assisted wedge.
4. **Pick geometry** (angle $\alpha$, $\beta$, cam profile, crank radius $r$) so the force with friction exceeds $F_g$ at the worst-case position.
5. **Check guide moment capacity** against the finger length and payload inertia.
6. **Check contact stress** at the slot, pin, roller, or cam, and select material and treatment.
7. **Verify experimentally** (see Testing and Verification).

### Python Force Calculator

**Example**

```python
import math

def wedge_force(F_p, alpha_deg, mu, n=2):
    a = math.radians(alpha_deg)
    phi = math.atan(mu)
    ideal = F_p / (n * math.tan(a))
    real = F_p / (n * math.tan(a + phi))
    return ideal, real

def toggle_force(P, beta_deg, L, r_pin, mu):
    b = math.radians(beta_deg)
    delta = 2 * mu * r_pin / L            # first-order friction-circle correction (rad)
    return P / (2 * math.tan(b)), P / (2 * math.tan(b + delta))

def cam_force(T_Nmm, slope_mm_per_rad, eta):
    return eta * T_Nmm / slope_mm_per_rad

def pressure_angle_deg(slope, R_prime, s):
    return math.degrees(math.atan(slope / (R_prime + s)))

def scotch_force(T_Nmm, r, theta_deg, mu):
    th = math.radians(theta_deg)
    return T_Nmm / (r * (math.cos(th) + mu * math.sin(th)))

def angular_yoke_tip_force(F_p_per_jaw, d, phi_deg, L_f):
    c = math.cos(math.radians(phi_deg))
    return F_p_per_jaw * d / (c * c) / L_f

def required_grip_force(m, a, S, mu, n_contacts=2):
    return m * (9.81 + a) * S / (mu * n_contacts)

if __name__ == "__main__":
    F_p = 0.6 * math.pi / 4 * 32**2
    ideal, real = wedge_force(F_p, 20, 0.1)
    stroke = 20 * math.tan(math.radians(20))
    print(f"WEDGE  F_p={F_p:.1f} N ideal={ideal:.1f} N friction={real:.1f} N stroke/jaw={stroke:.2f} mm")

    ideal, real = toggle_force(400, 10, 30, 2, 0.1)
    print(f"TOGGLE ideal={ideal:.1f} N friction={real:.1f} N")

    print(f"CAM    approach={cam_force(800, 6, 0.85):.1f} N grip={cam_force(800, 0.8, 0.85):.1f} N")
    print(f"CAM    psi_start={pressure_angle_deg(6, 20, 0):.2f} deg psi_grip={pressure_angle_deg(0.8, 20, 6.28):.2f} deg")

    for th in (0, 30, 60, 80):
        print(f"YOKE   theta={th:2d} ideal={scotch_force(1200, 5, th, 0):.1f} N friction={scotch_force(1200, 5, th, 0.1):.1f} N")

    print(f"ANGULAR tip phi=0: {angular_yoke_tip_force(150, 10, 0, 40):.1f} N  phi=20: {angular_yoke_tip_force(150, 10, 20, 40):.1f} N")
    print(f"GRIP required per jaw: {required_grip_force(1.5, 5, 2, 0.3):.1f} N")
```

**Output**

Expected values, rounded (minor differences are possible depending on floating-point formatting):

```text
WEDGE  F_p=482.5 N ideal=662.9 N friction=501.1 N stroke/jaw=7.28 mm
TOGGLE ideal=1134.3 N friction=1052.0 N
CAM    approach=113.3 N grip=850.0 N
CAM    psi_start=16.70 deg psi_grip=1.74 deg
YOKE   theta= 0 ideal=240.0 N friction=240.0 N
YOKE   theta=30 ideal=277.1 N friction=262.0 N
YOKE   theta=60 ideal=480.0 N friction=409.1 N
YOKE   theta=80 ideal=1382.1 N friction=881.9 N
ANGULAR tip phi=0: 37.5 N  phi=20: 42.5 N
GRIP required per jaw: 74.1 N
```

### Materials, Lubrication, and Manufacturing

- **Sliding surfaces (wedge slots, scotch yoke slots, guides)**: hardened and ground tool or bearing steel (commonly 58 to 62 HRC), nitrided or coated surfaces. Typical surface finishes are fine ground or lapped. Dry-film or grease lubrication is usual. Actual hardness and finish requirements are design-specific.
- **Pins and pivots (toggle)**: hardened, ground pins with bronze, polymer, or needle-bearing bushings. Friction circle radius scales with pin radius, so small pins improve efficiency but raise bearing stress.
- **Cams and rollers**: case-hardened or through-hardened steel, ground and polished profiles, rollers on needle bearings to minimize friction.
- **Housings**: aluminum alloys (anodized) for light weight, steel where stiffness or wear demands it.
- **Sealing and contamination**: wedge slots and scotch yoke slots are sensitive to chips and dust. Wipers, bellows, or sealed housings are used in dirty environments.
- **Lubrication intervals**: determined by the manufacturer's data. Dry-running or under-lubricated slots wear quickly and raise friction, which lowers grip force over time.

### Common Failure Modes and Mitigation

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Loss of grip force over time | Wear of slot, pin, or cam surface; lost lubrication | Hardened surfaces, lubrication schedule, force monitoring |
| Jaw binding or stick-slip | Excessive wedge or pressure angle, misalignment, contamination | Limit angles, adequate guide length, wipers |
| Jaw play and poor repeatability | Slot or pin clearance, worn guides | Tighter fits, preload, replace worn parts |
| Part slip at power loss | No self-locking mechanism | Over-center stop, cam dwell, spring-assisted designs |
| Excessive force on soft parts (toggle) | Strong force sensitivity near dead center | Compliant fingers, force-limiting spring, position control |
| Pin or link failure (toggle) | High force near dead center with pin overload | Check pin shear and bearing stress at maximum force |
| Contact fatigue (cam, yoke) | High Hertz stress in grip zone | Larger roller radius, harder material, lower force |
| Guide overload | Long fingers, high payload inertia | Size to rated moment, shorten fingers |

### Testing and Verification

1. **Static force versus stroke**: measure grip force with a calibrated load cell between the jaws, and plot it against jaw position at several supply pressures or motor currents. This exposes friction, hysteresis, and deviation from the ideal formulas.
2. **Open and close comparison**: force in the closing direction versus the back-driving direction shows whether self-locking occurs.
3. **Repeatability**: repeated grips on a reference part, measuring jaw position at contact.
4. **Holding test on power loss**: remove the actuator drive and measure the holding force and creep over time.
5. **Endurance**: cycle at rated load while monitoring force, backlash, and temperature rise.
6. **Standards and documentation**: gripper characteristics for robot object handling are described in ISO 14539, and robot safety requirements in ISO 10218-1 and -2. Verify the current editions and any regional requirements for a given application.

**Conclusion**

Wedge hook, toggle lever, cam, and scotch yoke mechanisms all trade stroke for force, and they differ in how the trade varies with position. The wedge hook gives constant force and high moment capacity, which suits pneumatic parallel grippers handling varied part sizes. The toggle lever gives very high force near dead center and over-center holding, which suits fixed-size parts and power-loss safety. The cam gives a designer-defined force-versus-stroke profile and dwell-based holding, which suits electric grippers. The scotch yoke gives smooth, symmetric harmonic motion from a rotary source, with force rising toward the end of travel. Choosing among them requires evaluating the required grip force with friction, the stroke and part-size range, the holding behavior on power loss, and the wear and guide-moment limits of each design.

**Related Topics**

- Rack-and-pinion and lever-based jaw drives
- Wedge and cam self-locking analysis and friction measurement
- Guide systems for gripper jaws (linear guides, T-slot, dovetail, cross-roller)
- Finger design, jaw compliance, and force-limiting elements
- Pneumatic actuator sizing and air-consumption calculation for grippers
- Electric gripper motor and gearbox selection
- Contact stress, fatigue, and surface treatments for hardened mechanism parts
- Grip force sensing and monitoring
- Gripper selection standards and characterization (ISO 14539)