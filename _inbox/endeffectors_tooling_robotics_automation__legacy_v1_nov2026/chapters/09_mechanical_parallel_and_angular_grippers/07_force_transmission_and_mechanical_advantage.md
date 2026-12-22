## Force transmission and mechanical advantage


A mechanical gripper is a force-conversion device. It takes the output of an actuator (a pneumatic piston, an electric motor with gearbox, a hydraulic cylinder or a spring) and turns it into a normal force at the finger pads. The mechanism between actuator and fingers sets how much force is available, how far and how fast the jaws travel, whether the gripper holds without power, and how sensitive the grip is to friction, wear and tolerances.

This reference covers the energy-based definition of mechanical advantage, the efficiency and friction losses that reduce it, and the mechanical advantage of the main jaw drives. It also covers variable-ratio singularities, finger and guide effects, dynamic transmission, a sizing workflow, a Python calculator and verification methods.

Unit convention used below: forces in N, lengths in mm, torques in N·mm, pressures in MPa. Because $1\ \text{MPa}\times1\ \text{mm}^2=1\ \text{N}$, pressure times area in these units gives newtons directly.

### Core Concepts

#### Mechanical Advantage, Velocity Ratio, and Stroke Ratio

Let $q$ be the actuator coordinate (a piston displacement or a rotation angle) and $x_j$ the displacement of one jaw. The **kinematic Jacobian** of the drive is:

$$J=\frac{dx_j}{dq}$$

$J$ is the jaw displacement per unit actuator displacement, and it is the single quantity that governs speed, stroke, force and stiffness. If $Q$ is the generalized actuator force (a force for linear $q$, a torque for rotary $q$), $n$ jaws share the load, and $\eta$ is the overall efficiency, virtual work gives:

$$n\,F_j\,\delta x_j=\eta\,Q\,\delta q$$



$$F_j=\frac{\eta\,Q}{n\,J}
\qquad
v_j=J\,\dot q$$

The **force mechanical advantage** per jaw is therefore $MA_F=\eta/(nJ)$. For a single output path, $MA_F\times(\text{stroke ratio})=\eta$, so **force gain is stroke loss**. A mechanism cannot multiply force and stroke at the same time.

| Quantity | Relation to $J$ (ideal) |
| --- | --- |
| Jaw force | $F_j\propto 1/J$ |
| Jaw stroke and speed | $\propto J$ |
| Actuator stiffness seen at the jaw | $k_j=k_a/J^2$ |
| Actuator mass seen at the jaw | $m_a/J^2$ |
| Jaw mass seen at the actuator | $m_j\,J^2$ |

For a mechanism with constant $J$ (rack and pinion, lead screw, straight wedge) the force is constant over the stroke. For a variable-$J$ mechanism (toggle, cam, scotch yoke, slider-crank) the force depends on jaw position.

#### Force Conventions in Catalogs and Calculations

- **Per-jaw versus total.** A parallel gripper with two jaws produces equal and opposite contact forces on the part by static equilibrium, so the part sees $F_j$ at each pad. Some manufacturers quote the sum of both jaws, others the force per jaw. Read the definition before sizing.
- **Reference conditions.** Catalog values are tied to a supply pressure (or motor current), a finger length or offset, and sometimes a jaw position. Force at other conditions must be re-derived (see the finger length section below).
- **Imbalance.** If a part is gripped off-center against a rigid synchronizing element, the pad forces remain equal in static balance. The imbalance is carried by the gripper body and synchronizer, which raises internal loads.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 210" width="520" height="210" role="img" font-family="sans-serif" font-size="12">
<title>Force and power flow through a gripper drive train (svg_diagram)</title>
<text x="260" y="18" text-anchor="middle" font-weight="bold" fill="currentColor">Force and power flow through a gripper drive train (svg_diagram)</text>
<rect x="10" y="40" width="100" height="60" fill="currentColor" fill-opacity="0.1" stroke="currentColor" />
<rect x="140" y="40" width="100" height="60" fill="currentColor" fill-opacity="0.1" stroke="currentColor" />
<rect x="270" y="40" width="100" height="60" fill="currentColor" fill-opacity="0.1" stroke="currentColor" />
<rect x="400" y="40" width="100" height="60" fill="currentColor" fill-opacity="0.1" stroke="currentColor" />
<text x="60" y="66" text-anchor="middle" fill="currentColor">Supply</text>
<text x="60" y="84" text-anchor="middle" font-size="11" fill="currentColor">p or V, I</text>
<text x="190" y="66" text-anchor="middle" fill="currentColor">Actuator</text>
<text x="190" y="84" text-anchor="middle" font-size="11" fill="currentColor">Q, dq/dt</text>
<text x="320" y="66" text-anchor="middle" fill="currentColor">Mechanism</text>
<text x="320" y="84" text-anchor="middle" font-size="11" fill="currentColor">J = dx_j/dq</text>
<text x="450" y="66" text-anchor="middle" fill="currentColor">Jaws and part</text>
<text x="450" y="84" text-anchor="middle" font-size="11" fill="currentColor">F_j, v_j</text>
<line x1="110" y1="70" x2="138" y2="70" stroke="currentColor" stroke-width="2" marker-end="url(#fa1)" />
<line x1="240" y1="70" x2="268" y2="70" stroke="currentColor" stroke-width="2" marker-end="url(#fa1)" />
<line x1="370" y1="70" x2="398" y2="70" stroke="currentColor" stroke-width="2" marker-end="url(#fa1)" />
<text x="190" y="120" text-anchor="middle" font-size="11" fill="currentColor">η_a</text>
<text x="190" y="134" text-anchor="middle" font-size="11" fill="currentColor">(seals, gearbox)</text>
<text x="320" y="120" text-anchor="middle" font-size="11" fill="currentColor">η_m</text>
<text x="320" y="134" text-anchor="middle" font-size="11" fill="currentColor">(slots, pins, teeth)</text>
<text x="450" y="120" text-anchor="middle" font-size="11" fill="currentColor">η_g</text>
<text x="450" y="134" text-anchor="middle" font-size="11" fill="currentColor">(guides, fingers)</text>
<text x="260" y="170" text-anchor="middle" fill="currentColor">η_total = η_a · η_m · η_g</text>
<text x="260" y="192" text-anchor="middle" fill="currentColor">F_j = η_total · Q / (n · J), v_j = J · dq/dt</text>
</svg>

**Key Points**

- Force mechanical advantage is the inverse of the transmission ratio $J$. The efficiency $\eta$ scales the force down.
- Every element downstream of the multiplication stage carries the amplified force. Every element upstream carries only the actuator force.
- Real gripper force is always lower than the ideal value because of seal, tooth, pin, slot and guide friction. Efficiency must be measured, not assumed.

### Efficiency, Friction, and Self-Locking

#### Efficiency Chain

For stages in series, the efficiencies multiply:

$$\eta_{total}=\prod_i\eta_i$$

Typical ranges below are order-of-magnitude values [Inference: they depend on lubrication, surface finish, load, speed, temperature and wear, and must be confirmed for a specific design].

| Element | Typical efficiency range |
| --- | --- |
| Pneumatic piston seals | 0.90 to 0.98 |
| Spur gear mesh | 0.94 to 0.99 per mesh |
| Planetary gearbox | 0.90 to 0.97 per stage |
| Worm gear | 0.40 to 0.80 (strongly lead-dependent) |
| Trapezoidal lead screw | 0.20 to 0.50 |
| Ball screw | 0.85 to 0.95 |
| Wedge slot | 0.60 to 0.90 |
| Pinned toggle linkage | 0.85 to 0.95 |
| Profile-rail guide | 0.90 to 0.98 |
| Plain sliding guide | 0.80 to 0.95 |

#### Friction Angle and Wedge-Type Efficiency

For Coulomb friction with coefficient $\mu$, the **friction angle** is $\varphi=\arctan\mu$. A sliding contact reaction tilts from the surface normal by $\varphi$. For any inclined-plane type drive (a wedge slot at angle $\alpha$ to the piston axis, or a screw thread with lead angle $\lambda$), the forward efficiency is:

$$\eta=\frac{\tan\alpha}{\tan(\alpha+\varphi)}$$

with $\lambda$ in place of $\alpha$ for screws. Expanded for a screw with $\tan\lambda=l/(\pi d_m)$ (lead $l$, mean thread diameter $d_m$) and effective friction $\mu'$:

$$\eta_{screw}=\frac{\tan\lambda\,\left(1-\mu'\tan\lambda\right)}{\tan\lambda+\mu'}
\qquad
\mu'=\frac{\mu}{\cos\beta_t}$$

where $\beta_t$ is the thread flank half-angle (15° for ISO metric trapezoidal threads, 0° for square threads).

#### Back-Driving and Self-Locking

The drive can be back-driven (jaw force pushing the actuator backward) unless friction prevents it. For the friction-angle model, the drive is **self-locking** when:

$$\alpha\le\varphi\quad(\text{or }\lambda\le\varphi')$$

At the locking limit the forward efficiency equals $(1-\mu^2)/2$, so as a rule of thumb **a friction-angle-type drive self-locks only when its forward efficiency is below about 0.5**. Locking therefore costs efficiency, and a locking lead screw needs more actuator torque for the same grip force. Vibration can defeat marginal locking, so designs close to the limit should not rely on it for safety [Inference: marginal locking behavior depends on vibration, lubrication and wear].

Rack-and-pinion stages, rolling-element screws, and typical slot angles of 10° to 30° (which exceed the friction angle for steel on steel) are generally **not** self-locking. Holding after power loss then needs a spring, a brake, a worm stage, a locking screw or an over-center linkage stop.

### Actuator Force Sources

#### Pneumatic Actuators

The piston force depends on supply pressure $p$, effective area $A$ and seal efficiency $\eta_s$:

$$F_p=\eta_s\,p\,A
\qquad
A_{ext}=\frac{\pi}{4}D^2
\qquad
A_{ret}=\frac{\pi}{4}\left(D^2-d^2\right)$$

where $D$ is the bore and $d$ the rod diameter (if a rod is present on that side). Notes:

- Piston force, and hence grip force, scales linearly with pressure above a small threshold set by seal breakaway. Grippers have a specified minimum and maximum operating pressure.
- For a single-acting, spring-return gripper, $F_{net}=\eta_s\,pA-F_{spring}(x)$, and the spring force varies with stroke.
- For a spring-closed (normally closed, fail-safe) gripper, the grip force at the contact position comes from the spring alone: $F_j=\eta\,F_{spring}/(nJ)$.
- Conversion: $1\ \text{MPa}=10\ \text{bar}\approx145\ \text{psi}$.

#### Electric Actuators

The motor torque is $T_m=k_t\,I$, with torque constant $k_t$ and current $I$. With a gearbox of ratio $i$ and efficiency $\eta_g$:

$$T_{out}=i\,\eta_g\,k_t\,I$$

- Grip force is set by **current limiting**, which makes force programmable. The limit must stay at or below the continuous (thermal) stall torque if the gripper holds a part for long periods.
- The reduction ratio $i$ multiplies torque and divides speed, and it also reflects motor rotor inertia to the output as $J_{rotor}\,i^2$.
- Holding force at zero current requires a non-back-drivable stage (worm, locking screw) or a brake.

#### Hydraulic Actuators

Hydraulic grippers use the same $F=pA$ relation at much higher pressures (commonly several MPa to tens of MPa [Inference]), so they give very high force from a small bore. They are used for heavy-duty tooling, with the added cost of a power unit, leakage control and contamination management.

### Mechanical Advantage of Common Drive Mechanisms

The table gives ideal force per jaw. Multiply by $\eta$ for real force. Each mechanism is restated briefly so the table is self-contained.

| Mechanism | Brief refresher | Ideal force per jaw | Behavior of the ratio |
| --- | --- | --- | --- |
| Direct piston | Each jaw is its own piston | $pA$ | $J=1$, no multiplication |
| Wedge hook | An inclined slot at angle $\alpha$ to the piston axis converts piston stroke to jaw stroke | $\dfrac{F_p}{n\tan\alpha}$ | Constant ($J=\tan\alpha$) |
| Toggle lever | Two links near collinearity at angle $\beta$ to the output line | $\dfrac{P}{2\tan\beta}$ (per toggle, knee force $P$) | Rises toward infinity at dead center |
| Scotch yoke | A crank pin of radius $r$ slides in a slot, giving $x=r\sin\theta$ | $\dfrac{T}{n\,r\cos\theta}$ | Rises toward the end of travel |
| Cam | A profile $s(\theta)$ drives a follower | $\dfrac{T}{n\,ds/d\theta}$ | Set by the profile slope |
| Rack and pinion | A pinion of pitch radius $r_p$ drives $n$ racks | $\dfrac{T}{n\,r_p}$ | Constant ($J=r_p$) |
| Opposed-thread lead screw | Left and right threads of lead $l$ move two nuts oppositely | $\dfrac{2\pi\,T}{n\,l}$ | Constant ($J=l/2\pi$) |
| Lever or gear-sector finger | Jaw torque $T_j$ acts through a finger of length $L$ | $\dfrac{T_j}{L}$ | Constant for fixed contact distance |
| Slider-crank finger | A piston pin drives a link of length $l_c$ to a lever pin at radius $r$ | Torque $T_j=F_p\,r\,\dfrac{\sin(\theta+\psi)}{\cos\psi}$ | Varies with transmission angle |

Apply $\eta$ to each row for the real value. For the slider-crank row, $\theta$ is the lever angle from the piston axis and $\psi$ is the link angle given by $\sin\psi=(r/l_c)\sin\theta$.

#### Opposed-Thread Lead Screw Derivation

A screw of lead $l$ turning by $\delta\theta$ moves each nut by $\delta x=l\,\delta\theta/2\pi$. Two nuts (one per jaw) give $T\,\delta\theta\,\eta=2F_j\,\delta x$, therefore:

$$F_j=\frac{\pi\,\eta\,T}{l}$$

Each jaw moves $l$ per screw revolution, and the opening changes by $2l$ per revolution. A smaller lead gives more force and slower travel, and it also reduces efficiency while improving the chance of self-locking.

#### Gear Reduction Followed by a Pinion

Series stages multiply. For a motor torque $T_m$, gearbox ratio $i$ and efficiency $\eta_g$, and a pinion of pitch radius $r_p$ driving two racks with efficiency $\eta_{rp}$:

$$F_j=\frac{\eta_{rp}\,\eta_g\,i\,T_m}{2\,r_p}$$

#### Lever Fingers and Contact Distance

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 250" width="520" height="250" role="img" font-family="sans-serif" font-size="12">
<title>Lever finger force geometry (svg_diagram)</title>
<text x="260" y="18" text-anchor="middle" font-weight="bold" fill="currentColor">Lever finger force geometry (svg_diagram)</text>
<polygon points="100,137 88,158 112,158" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<rect x="100" y="122" width="220" height="16" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<circle cx="100" cy="130" r="6" fill="currentColor" />
<rect x="240" y="70" width="60" height="52" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<text x="318" y="100" fill="currentColor">part</text>
<line x1="270" y1="122" x2="270" y2="80" stroke="currentColor" stroke-width="2" marker-end="url(#fa2)" />
<text x="278" y="92" fill="currentColor">F_c</text>
<path d="M 138.6 119.6 A 40 40 0 0 0 100 90" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#fa2)" />
<text x="76" y="92" fill="currentColor">T_j</text>
<line x1="100" y1="160" x2="100" y2="212" stroke="currentColor" stroke-dasharray="2 2" />
<line x1="270" y1="138" x2="270" y2="182" stroke="currentColor" stroke-dasharray="2 2" />
<line x1="320" y1="138" x2="320" y2="212" stroke="currentColor" stroke-dasharray="2 2" />
<line x1="102" y1="176" x2="268" y2="176" stroke="currentColor" stroke-width="1.5" marker-start="url(#fa2)" marker-end="url(#fa2)" />
<text x="185" y="170" text-anchor="middle" fill="currentColor">L_c</text>
<line x1="102" y1="206" x2="318" y2="206" stroke="currentColor" stroke-width="1.5" marker-start="url(#fa2)" marker-end="url(#fa2)" />
<text x="210" y="200" text-anchor="middle" fill="currentColor">L_f</text>
<text x="260" y="236" text-anchor="middle" fill="currentColor">F_c = η T_j / L_c and F_c(L) = F_ref · L_ref / L</text>
</svg>

For an angular (pivoting) finger, the pad force is the jaw torque divided by the distance from the pivot to the contact point:

$$F_c=\frac{\eta\,T_j}{L_c}$$

Gripping near the pivot gives higher force and slower pad motion. Gripping at the fingertip gives lower force and faster motion. Because torque is the limited quantity, catalog angular-gripper force values apply at a reference distance, and the force at another contact distance $L$ scales as:

$$F_c(L)=F_{ref}\,\frac{L_{ref}}{L}$$

For parallel grippers whose jaws slide on guides, the pad force at the jaw does not depend on finger length until the guide moment limit is reached (see the guide moment section).

### Variable Mechanical Advantage and Singularities

Toggle, scotch yoke and cam drives have a $J$ that approaches zero at a **dead-center** configuration, where the ideal force tends to infinity. This is useful for high force at the end of the closing stroke and for over-center holding, but it makes grip force very sensitive to geometry there.

Let $\delta$ be the angle between the drive and its dead-center configuration (the toggle angle $\beta$ for a toggle, or $90^\circ-\theta$ for a scotch yoke with crank angle $\theta$ from mid-stroke). The ideal gains are:

$$G_{toggle}=\frac{1}{2\tan\delta}
\qquad
G_{yoke}=\frac{1}{\sin\delta}\ \ (\text{force}\times r/T)$$

The logarithmic derivatives give the relative force change for a small angle error $d\delta$:

$$\frac{dF}{F}\approx-\frac{d\delta}{\sin\delta\,\cos\delta}\ \ (\text{toggle})
\qquad
\frac{dF}{F}\approx-\cot\delta\;d\delta\ \ (\text{yoke})$$

| $\delta$ | Toggle gain $1/(2\tan\delta)$ | Yoke gain $1/\sin\delta$ | Toggle force change per 0.1° error | Yoke force change per 0.1° error |
| --- | --- | --- | --- | --- |
| 30° | 0.866 | 2.000 | 0.40% | 0.30% |
| 20° | 1.374 | 2.924 | 0.54% | 0.48% |
| 10° | 2.836 | 5.759 | 1.02% | 0.99% |
| 5° | 5.715 | 11.474 | 2.01% | 2.0% |
| 3° | 9.540 | 19.107 | 3.34% | 3.33% |
| 2° | 14.318 | 28.654 | 5.00% | 5.0% |

**Practical consequences**

- Real force does not reach the ideal values near dead center. Elasticity of links, pins and housing, plus pin clearance, limit it, and the limit is design-specific.
- Part-size tolerance translates directly into grip-force scatter near dead center. Compliant fingers, spring-loaded pads or force-limiting links absorb it.
- Linkage drives usually keep a **transmission angle** (the angle between coupler and output link) between roughly 40° and 140° over the driven range [Inference: common design guidance]. Locking designs deliberately violate this at the end of travel and rely on a hard stop.

### Load Paths and Internal Force Amplification

Each element must be sized for the force it carries, and in a multiplying drive that is often not the actuator force.

- **Wedge hook**: the slot reaction is $R=F_p/\big(n\sin(\alpha+\varphi)\big)$ and the jaw guide carries the axial component. Slot contact stress and guide moment capacity usually govern.
- **Toggle lever**: each link carries $F_L=P/(2\sin\beta)$, which is approximately the amplified output force $Q$. Pins, links and anchors need to be rated for $Q$, not for the actuator force.
- **Rack and pinion**: tooth load equals the jaw force (tangential), plus a radial component $F_t\tan\alpha_n$ that loads the guides and shaft bearing when the part is off-center.
- **Cam**: the normal force at the cam-roller contact is higher than the follower force by $1/\cos\psi$, where $\psi$ is the pressure angle, and the shallow-slope grip zone concentrates this on a small cam arc.
- **Lead screw**: the axial thrust equals the nut force, so the thrust bearing and the nut thread carry the full jaw force.

### Grip Force Requirements

#### Friction Grip (Force Closure)

For a part held by friction between two jaws with $n_c$ contact surfaces, the required grip force per jaw is:

$$F_g=\frac{m\,a_{eff}\,S}{\mu\,n_c}
\qquad
a_{eff}=\left|\vec g+\vec a\right|$$

where $m$ is part mass, $a_{eff}$ the resultant of gravity and peak acceleration acting along the contact surfaces, $S$ a safety factor and $\mu$ the pad-to-part friction coefficient. When gravity and acceleration act in the same direction, $a_{eff}=g+a$. This simple form assumes the resultant load is tangential to the pads.

Typical design values (conservative, to be confirmed by test) [Inference]:

| Contact pair | Design friction coefficient |
| --- | --- |
| Steel finger on oily steel part | 0.10 |
| Steel on dry steel | 0.15 to 0.25 |
| Serrated or knurled steel on metal | 0.3 to 0.5 |
| Polyurethane pad on metal | 0.4 to 0.6 |
| Rubber or silicone pad | 0.5 to 1.0 |

Safety factors of about 2 are common for stable, well-characterized handling, with 3 or more for high acceleration, shock, uncertain friction or hazardous parts [Inference: typical practice].

#### Form Grip (Form Closure)

When the part sits in a pocket or V-jaw that blocks motion geometrically, friction is not the main load carrier. The grip force is then set by the load components acting along the jaw closing axis and by the need to keep the part seated under inertial loads. Compute it from those force components with a safety factor rather than from the friction formula above.

#### Contact Pressure

Check the pad pressure against the part's allowable surface pressure:

$$p_c=\frac{F_g}{A_{pad}}\le p_{allow}$$

Soft, thin-walled or finished parts often govern the permissible grip force rather than the gripper capacity.

#### Working Back to the Actuator

Once the required jaw force is known, the required actuator force or torque is:

$$Q_{req}=\frac{n\,F_g\,J}{\eta}$$

This must be available at the **lowest operating pressure or current** and at the **worst-case jaw position**, with the worst-case (highest) friction.

### Finger Length, Offset, and Guide Moments

For sliding-jaw (parallel) grippers, the grip force acts on the pad at a height $e$ above the guide centerline. This produces a moment on the jaw guide of about $M=F_g\,e$ in addition to payload moments. Guide ratings are given as maximum force and moment values, and combined loading is commonly checked with a linear interaction formula:

$$\frac{F_z}{F_{z,rated}}+\frac{M_x}{M_{x,rated}}+\frac{M_y}{M_{y,rated}}+\frac{M_z}{M_{z,rated}}\le1$$

Use the exact formula and static or dynamic ratings given by the manufacturer, because details differ by guide type [Inference: the linear interaction check is common practice].

**Jamming of a drive in a guide.** When a drive force acts at offset $e$ from a guide of effective length $L_g$ with friction coefficient $\mu_g$, the two guide reactions are $N=Pe/L_g$ and the total friction force is $2\mu_gPe/L_g$. The drive jams when this friction equals the drive force:

$$\frac{e}{L_g}\ge\frac{1}{2\mu_g}$$

Designs should keep $e/L_g$ well below this value. For $\mu_g=0.15$ the limit is 3.33.

### Dynamic Force Transmission

#### Reflected Mass and Stiffness

Through a mechanism with Jacobian $J$, an actuator mass $m_a$ appears at the jaw as $m_a/J^2$, and the jaw mass $m_j$ appears at the actuator as $m_jJ^2$. Low-$J$ mechanisms (high force gain) reflect actuator mass to the jaw as a large effective mass, which increases impact force at contact.

#### Impact Estimate

For a jaw approaching the part at speed $v$ with effective mass $M_c$ per contact and contact stiffness $k_c$, an undamped energy balance $\tfrac12M_cv^2=\tfrac12F^2/k_c$ gives:

$$F_{peak}\approx v\sqrt{M_c\,k_c}$$

This is a first-order estimate. Real peak force depends on damping, controller bandwidth, pad compliance and part stiffness.

#### Energy Check

Output work cannot exceed input work: $n\,F_j\,s_j\le\eta\,F_p\,s_p$. This is a useful sanity check on any calculation. Compare computed jaw work with actuator work, and the ratio should equal the mechanism efficiency.

**Example**

A pneumatic wedge-hook gripper has a 25 mm bore, 0.6 MPa supply, seal efficiency 0.95, slot angle $\alpha=20^\circ$, slot friction $\mu=0.08$ ($\varphi=4.57^\circ$), guide efficiency 0.95, and two jaws. It must hold a 1 kg part with $a=5\ \text{m/s}^2$, $S=2$, $\mu=0.3$ and two contact surfaces.

1. Piston area: $A=\frac{\pi}{4}(25)^2=490.9\ \text{mm}^2$. Ideal piston force: $0.6\times490.9=294.5$ N. With seal efficiency: $279.8$ N.
2. Ideal jaw force without any losses: $294.5/(2\tan20^\circ)=404.6$ N.
3. Jaw force with slot friction: $279.8/\big(2\tan24.57^\circ\big)=305.9$ N.
4. With guide efficiency: $305.9\times0.95=290.6$ N per jaw.
5. Required grip force: $F_g=1\times(9.81+5)\times2/(0.3\times2)=49.4$ N per jaw.
6. Margin: $290.6/49.4=5.89$. Because force is proportional to pressure, the minimum pressure is about $0.6/5.89=0.102$ MPa, before applying any supplier minimum-pressure limit.
7. Energy check for an 8 mm piston stroke: input work $279.8\times8=2.238$ J, jaw stroke $8\tan20^\circ=2.91$ mm, output work $2\times305.9\times2.91\times10^{-3}=1.782$ J. The ratio $0.796$ matches the wedge efficiency $\tan20^\circ/\tan24.57^\circ=0.796$.

**Example (impact)**

With jaw mass 0.05 kg, piston mass 0.08 kg, $J=\tan20^\circ$ and two jaws, the effective mass per contact is $M_c=0.05+0.08/(2\tan^220^\circ)=0.352$ kg. For $v=0.1\ \text{m/s}$ and $k_c=2\times10^5\ \text{N/m}$, $F_{peak}\approx0.1\sqrt{0.352\times2\times10^5}=26.5$ N, which adds to the static grip force during the contact transient.

### End-to-End Sizing Workflow

```mermaid
flowchart TD
    A["Part mass, orientation, acceleration, friction coefficient"] --> B["Required grip force per jaw F_g"]
    B --> C["Apply safety factor S and derate for finger length and offset"]
    C --> D["Select mechanism: J, efficiency, locking behavior"]
    D --> E["Required actuator force or torque Q = n F_g J / eta"]
    E --> F{"Actuator supplies Q at minimum pressure or current?"}
    F -->|"No"| D
    F -->|"Yes"| G["Check guide moments, tooth and pin stress, contact pressure"]
    G --> H{"All limits satisfied?"}
    H -->|"No"| C
    H -->|"Yes"| I["Verify by load-cell measurement"]
```

**Procedure**

1. Compute $F_g$ from the load case (friction grip or form grip) and apply $S$.
2. Evaluate the contact pressure against the part's allowable.
3. Choose the mechanism from the stroke range, the part-size variation, the holding requirement and the available actuator.
4. Compute the real jaw force at the worst-case jaw position and the lowest supply, using measured or conservative efficiency.
5. Check that the drive does not operate near an unintended singularity, and that grip-force scatter from part tolerance is acceptable.
6. Check guide moments (combined loading), jamming ratio, and the stress in every element that carries the amplified force.
7. Verify by testing (see below).

### Python Force-Chain Calculator

**Example**

```python
import math

G = 9.81  # m/s^2

def piston_force(p_mpa, bore, rod=0.0, retract=False, eta=1.0, spring=0.0):
    """Force in N: pressure in MPa times area in mm^2."""
    area = math.pi / 4 * (bore**2 - (rod**2 if retract else 0.0))
    return eta * p_mpa * area - spring

def required_grip_force(m, accel, S, mu, n_c=2):
    return m * (G + accel) * S / (mu * n_c)

def wedge_force(F_p, alpha_deg, mu, n=2):
    a = math.radians(alpha_deg)
    phi = math.atan(mu)
    return F_p / (n * math.tan(a)), F_p / (n * math.tan(a + phi))

def rack_pinion_force(T, r_p, eta, n=2):
    return eta * T / (n * r_p)

def screw_efficiency(lead, d_mean, mu, half_angle_deg=0.0):
    mu_eff = mu / math.cos(math.radians(half_angle_deg))
    tl = lead / (math.pi * d_mean)
    eta = tl * (1 - mu_eff * tl) / (tl + mu_eff)
    lam = math.degrees(math.atan(tl))
    phi = math.degrees(math.atan(mu_eff))
    return eta, lam, phi, lam <= phi

def opposed_screw_force(T, lead, eta, n=2):
    return 2 * math.pi * eta * T / (n * lead)

def toggle_gain(delta_deg):
    return 1 / (2 * math.tan(math.radians(delta_deg)))

def yoke_gain(delta_deg):
    return 1 / math.sin(math.radians(delta_deg))

def force_at_finger_length(F_ref, L_ref, L):
    return F_ref * L_ref / L

def combined_load_ratio(loads, rated):
    return sum(abs(loads[k]) / rated[k] for k in loads)

def jam_ratio_limit(mu):
    return 1 / (2 * mu)

def impact_peak_force(v, m_eff, k):
    return v * math.sqrt(m_eff * k)

if __name__ == "__main__":
    # 1. Pneumatic wedge-hook gripper
    F_p_ideal = piston_force(0.6, 25)
    F_p = piston_force(0.6, 25, eta=0.95)
    F_ideal_total = F_p_ideal / (2 * math.tan(math.radians(20)))
    _, real = wedge_force(F_p, 20, 0.08)
    F_j = real * 0.95
    F_req = required_grip_force(1.0, 5.0, 2.0, 0.3)
    margin = F_j / F_req
    print(f"PNEU   F_p(ideal)={F_p_ideal:.1f} N  F_p(with seal 0.95)={F_p:.1f} N")
    print(f"WEDGE  ideal={F_ideal_total:.1f} N  with losses={F_j:.1f} N per jaw")
    print(f"REQ    F_g={F_req:.1f} N  margin={margin:.2f}  p_min={0.6 / margin:.3f} MPa")

    s_p = 8.0
    s_j = s_p * math.tan(math.radians(20))
    W_in = F_p * s_p / 1000
    W_out = 2 * real * s_j / 1000
    print(f"ENERGY W_in={W_in:.3f} J  W_out={W_out:.3f} J  ratio={W_out / W_in:.3f}")

    # 2. Electric gripper with gearbox and rack and pinion
    T_out = 60 * 16 * 0.8
    F_rp = rack_pinion_force(T_out, 6, 0.95)
    print(f"ELEC   T_out={T_out:.1f} N.mm  rack-pinion F_j={F_rp:.1f} N")

    # 3. Same output torque on an opposed-thread lead screw
    for lead in (4.0, 2.0):
        eta, lam, phi, lock = screw_efficiency(lead, 8.0, 0.15, 15.0)
        F = opposed_screw_force(T_out, lead, eta)
        print(f"SCREW  lead={lead:.0f} mm  eta={eta:.3f}  lambda={lam:.2f} deg  "
              f"phi'={phi:.2f} deg  self-locking={lock}  F_j={F:.1f} N")

    # 4. Singular drives
    for d in (30, 20, 10, 5, 3):
        print(f"GAIN   delta={d} deg  toggle={toggle_gain(d):.3f}  yoke={yoke_gain(d):.3f}")

    # 5. Finger length derating, guide check, jam limit, impact
    print(f"DERATE F(60 mm)={force_at_finger_length(120, 40, 60):.1f} N")
    loads = {"Fz": 1.2 * G, "Mx": 1.2 * G * 0.06, "My": 200 * 0.025}
    rated = {"Fz": 500, "Mx": 10, "My": 12}
    print(f"GUIDE  combined ratio={combined_load_ratio(loads, rated):.3f}")
    print(f"JAM    e/L limit={jam_ratio_limit(0.15):.2f}")
    M_c = 0.05 + 0.08 / (2 * math.tan(math.radians(20)) ** 2)
    print(f"IMPACT F_peak={impact_peak_force(0.1, M_c, 2e5):.1f} N")
```

**Output**

Expected values, rounded (minor formatting differences are possible):

```text
PNEU   F_p(ideal)=294.5 N  F_p(with seal 0.95)=279.8 N
WEDGE  ideal=404.6 N  with losses=290.6 N per jaw
REQ    F_g=49.4 N  margin=5.89  p_min=0.102 MPa
ENERGY W_in=2.238 J  W_out=1.782 J  ratio=0.796
ELEC   T_out=768.0 N.mm  rack-pinion F_j=60.8 N
SCREW  lead=4 mm  eta=0.494  lambda=9.04 deg  phi'=8.83 deg  self-locking=False  F_j=297.8 N
SCREW  lead=2 mm  eta=0.335  lambda=4.55 deg  phi'=8.83 deg  self-locking=True  F_j=403.7 N
GAIN   delta=30 deg  toggle=0.866  yoke=2.000
GAIN   delta=20 deg  toggle=1.374  yoke=2.924
GAIN   delta=10 deg  toggle=2.836  yoke=5.759
GAIN   delta=5 deg  toggle=5.715  yoke=11.474
GAIN   delta=3 deg  toggle=9.540  yoke=19.107
DERATE F(60 mm)=80.0 N
GUIDE  combined ratio=0.511
JAM    e/L limit=3.33
IMPACT F_peak=26.5 N
```

The two screw rows show the trade-off directly: halving the lead raises jaw force by about 36% for the same torque (the force doubles ideally but efficiency falls), halves jaw speed, and moves the drive from marginal to reliable self-locking.

### Measurement and Verification

1. **Force versus pressure or current.** Place a calibrated load cell between the jaws (or on an instrumented part) and record grip force over the pressure or current range. The slope gives the real force gain and reveals the seal breakaway threshold.
2. **Force versus jaw position.** Repeat at several jaw positions. Constant-ratio drives should be flat, and variable-ratio drives should follow their predicted curve. Deviations show friction, hysteresis and elasticity.
3. **Closing versus opening.** Compare force in both directions to extract efficiency and to test back-driving behavior.
4. **Finger-length effect.** Measure force at the specified reference distance and at the working distance, and compare against the derating relation.
5. **Holding test.** Remove actuator power and measure the holding force and its creep over time.
6. **Endurance.** Cycle at rated load while monitoring force, backlash, temperature and wear. Efficiency typically changes as surfaces wear.
7. **Standards.** ISO 14539 covers the characterization of grasp-type grippers for robotic object handling. For collaborative applications, contact force and pressure limits are given in ISO/TS 15066, whose content has been incorporated into recent ISO 10218 revisions [Unverified: verify the current editions and which limits apply]. Safety-related grip force limits and power-loss behavior should be assessed with a risk assessment for the specific application.

### Common Failure Modes and Mitigation

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Insufficient grip force | Friction ignored, low pressure or current limit, efficiency overestimated | Size with measured $\eta$ at minimum supply and worst-case position |
| Force varies with part size | Drive operating near dead center | Compliant fingers, force limiter, force-controlled operation |
| Part slips on power loss | Drive is back-drivable | Spring-closed design, brake, locking screw or over-center stop |
| Part slips under acceleration | Wrong $\mu$, force closure assumed with oil or contamination | Use higher-friction pads, form-fit jaws, larger safety factor |
| Excess force on delicate part | Force too high, impact transient | Lower pressure or current limit, soft pads, speed reduction near contact |
| Guide wear or jamming | Moment overload, large offset, long fingers | Shorten fingers, check combined loading and the $e/L_g$ ratio |
| Pin or link failure | Components sized for actuator force instead of amplified force | Size each element for the force it carries |
| Screw or gear damage | Shock loads at stroke end or impact | End-of-travel damping, speed profiles, check thrust and tooth stress |
| Force loss over time | Seal wear, lubrication loss, slot or pin wear | Lubrication schedule, wear monitoring, periodic force verification |

**Conclusion**

Force transmission in mechanical grippers is governed by the Jacobian $J=dx_j/dq$ of the drive and by its efficiency, giving $F_j=\eta Q/(nJ)$. Force gain always costs stroke and speed. Constant-ratio drives (wedge hook, rack and pinion, lead screw) give predictable force and a wide tolerance to part size. Variable-ratio drives (toggle, scotch yoke, cam, slider-crank) give high force and holding behavior at dead-center configurations, at the price of strong sensitivity to geometry and tolerances there. Real force is reduced by seal, slot, tooth, pin and guide friction, and self-locking requires efficiency below about 0.5. Sound sizing therefore starts from the required grip force for the load case and works back through the efficiency chain, with each element checked for the force it actually carries. It then confirms the result by load-cell measurement across supply, position, finger length and direction.

**Related Topics**

- Wedge hook, toggle lever, cam and scotch yoke mechanism design
- Rack and pinion and linkage gripper kinematics, including four-bar synthesis
- Lead screw, ball screw and worm drives for non-back-drivable electric grippers
- Friction coefficients, pad materials and surface treatments for finger contacts
- Finger design, compliance and force-limiting elements
- Jaw guide systems and moment capacity
- Pneumatic gripper sizing, air consumption and force control
- Electric gripper motor sizing, current limiting and force control
- Grip force sensing, calibration and monitoring
- Collaborative gripper safety, force and pressure limits