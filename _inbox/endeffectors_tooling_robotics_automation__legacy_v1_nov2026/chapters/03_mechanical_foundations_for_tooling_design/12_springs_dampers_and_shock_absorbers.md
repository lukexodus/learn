## Springs, Dampers, and Shock Absorbers


Springs, dampers, and shock absorbers are the compliance and energy-management elements of an end-effector. A spring stores and returns mechanical energy, producing a force that depends on displacement. A damper (dashpot) dissipates energy, producing a force that depends on velocity. A shock absorber is a damper (or energy-absorbing device) designed to stop a moving mass over a controlled stroke, limiting peak force and rebound. In tooling, these elements provide gripper return and preload, vacuum cup standoff and compliance, pad pressure, tool-changer locking force, breakaway and collision protection, floating compliance units, vibration isolation for sensors, and soft landing of moving jaws, slides, and rotary stages. The right selection decides grip force consistency, impact loading on guides and gears, noise, cycle time, and tool life.

**Key Points**

- A spring is defined by its stiffness (rate) $k = dF/dx$, preload, travel, and fatigue life. A damper is defined by its damping coefficient $c$ (or a force–velocity curve) and stroke. A shock absorber is defined by its effective weight (mass), impact velocity, energy per cycle, and stroke.
- Mass, spring, and damper together form a second-order system. The natural frequency $\omega_n = \sqrt{k/m}$ and damping ratio $\zeta = c/(2\sqrt{km})$ predict settling, overshoot, and isolation behavior.
- Stopping a moving mass requires dissipating its kinetic energy over the available stroke. A shorter stroke produces a higher peak force, and a constant-force (linear-deceleration) profile gives the lowest peak force for a given stroke.
- Springs relax, fatigue, and change rate with temperature. Shock absorbers have energy and cycle-rate limits, and fluid-based types are temperature-sensitive.
- Numeric values and formulas in this reference are representative. Confirm against the supplier's data for the exact product, and validate by test, since behavior varies with temperature, wear, mounting, and duty cycle.

---

### 1. Roles in End-Effectors

| Application | Element | Function |
| --- | --- | --- |
| Gripper jaw return or fail-safe close | Compression or extension spring, spring-return piston | Return the jaw to a defined position, retain a part on loss of air or power |
| Fail-safe grip force (spring-clamp) | Preloaded spring stack | Maintain grip without power |
| Vacuum cup standoff and compliance | Spring plunger, bellows cup, spring-loaded cup holder | Absorb height error, ensure seal contact, limit contact force |
| Pad or pin pressure equalization | Spring plungers, spring-loaded fingers | Even contact on uneven surfaces |
| Tool-changer coupling | Locking springs, detent springs | Retain lock if pressure drops, set coupling preload |
| Floating or compliance plate | Centering springs, elastomer mounts | Return to center after displacement |
| Collision protection (breakaway) | Preloaded spring or magnet with sensing | Yield above a set force or moment, then reset |
| Soft stop for moving jaws, slides, rotary actuators | Shock absorber, elastomer bumper, cushion | Decelerate the mass smoothly, limit impact |
| Sensor and camera mounting | Elastomer isolators, wire-rope isolators | Reduce vibration transmission |
| Weight balancing (vertical axes) | Constant-force or gas spring | Offset gravity load |
| Quick-release pin and ball lock | Small compression spring | Retain locking balls or detents |
| Retention of loose hardware | Wave spring, Belleville washer | Maintain preload in a bolted joint |

---

### 2. Fundamentals: The Mass–Spring–Damper System

#### 2.1 Governing Equation

For a mass $m$ supported by a spring of rate $k$ and a viscous damper of coefficient $c$, with external force $F(t)$:

$$m\ddot{x} + c\dot{x} + kx = F(t)$$

| Quantity | Definition |
| --- | --- |
| Natural frequency | $\omega_n = \sqrt{k/m}$ (rad/s), $f_n = \omega_n/2\pi$ |
| Critical damping | $c_c = 2\sqrt{km}$ |
| Damping ratio | $\zeta = c/c_c$ |
| Damped natural frequency | $\omega_d = \omega_n\sqrt{1-\zeta^2}$ (for $\zeta < 1$) |
| Logarithmic decrement | $\delta = \ln(x_1/x_2) = \dfrac{2\pi\zeta}{\sqrt{1-\zeta^2}}$ |

#### 2.2 Response Regimes

| Regime | $\zeta$ | Behavior | Typical Use |
| --- | --- | --- | --- |
| Undamped | 0 | Sustained oscillation | Not desirable |
| Underdamped | $< 1$ | Oscillation with decaying amplitude, fastest rise | Light damping in isolation |
| Critically damped | $= 1$ | Fastest return without overshoot | Return mechanisms, soft stops |
| Overdamped | $> 1$ | Slow return, no overshoot | Slow, controlled motion |

For an underdamped step response, the percent overshoot is:

$$\text{OS}\% = 100\,\exp\!\left(\frac{-\pi\zeta}{\sqrt{1-\zeta^2}}\right)$$

and the approximate 2% settling time is $t_s \approx 4/(\zeta\omega_n)$.

**Example**

A 0.5 kg floating tool plate is centered by springs with a combined rate $k = 5{,}000$ N/m. Then:

$$\omega_n = \sqrt{\frac{5000}{0.5}} = 100\ \text{rad/s}, \qquad f_n = 15.9\ \text{Hz}$$

With a damper giving $\zeta = 0.3$, the overshoot is $100\exp(-0.3\pi/\sqrt{0.91}) \approx 37\%$, and the settling time is about $4/(0.3\times100) = 0.13$ s. If the robot moves at a frequency near 16 Hz, the plate would resonate, so the design should keep the excitation well away from $f_n$, or increase damping.

#### 2.3 Vibration Isolation (Transmissibility)

For base excitation (or force transmitted to the base), the transmissibility of a single-degree-of-freedom system with viscous damping is:

$$T = \sqrt{\frac{1 + (2\zeta r)^2}{(1 - r^2)^2 + (2\zeta r)^2}}, \qquad r = \frac{\omega}{\omega_n}$$

- For $r < \sqrt{2}$, $T > 1$ (amplification, with a peak near $r = 1$).
- For $r > \sqrt{2}$, $T < 1$ (isolation). More damping reduces the resonance peak but increases transmission above $\sqrt{2}\,\omega_n$.

The static deflection under weight is $\delta_{st} = mg/k$, and $f_n \approx 15.76/\sqrt{\delta_{st}\,[\text{mm}]}$ Hz [Approximate form of $f_n = (1/2\pi)\sqrt{g/\delta_{st}}$]. An isolator for a sensor must therefore be soft enough to put $f_n$ well below the disturbance frequency, which conflicts with the stiffness needed to hold position accurately. Isolation is often unsuitable for a tool that must hold TCP accuracy, so it is reserved for sensors and cameras.

#### 2.4 Types of Damping

| Type | Force Model | Where It Appears |
| --- | --- | --- |
| Viscous | $F = c\,v$ | Fluid dashpots, laminar orifice flow |
| Quadratic (orifice) | $F = c_2\,v^{2}$ (sign-preserving) | Hydraulic shock absorbers with fixed orifices, turbulent flow |
| Coulomb (dry friction) | $F = \mu N\,\text{sgn}(v)$ | Sliding joints, friction dampers, plain bearings |
| Hysteretic (structural, material) | Loss factor $\eta$ | Elastomers, polymers, bolted joints |
| Eddy-current (magnetic) | Proportional to velocity | Non-contact dampers [Approximate] |
| Air damping (squeeze film, pneumatic cushion) | Pressure-dependent | Pneumatic cylinder end cushions |

Equivalent viscous damping for a quadratic or friction damper is used to estimate $\zeta$ in a linearized analysis. Real behavior can differ, so test.

---

### 3. Springs

#### 3.1 Spring Types

| Type | Loading | Typical Rate Range | Notes |
| --- | --- | --- | --- |
| Helical compression | Axial compression | Wide | Most common, buckles if slender and unguided |
| Helical extension | Axial tension | Wide | Initial tension, hook failure points |
| Helical torsion | Moment (rotation) | Wide | Pivot return, angular gripper jaws |
| Wave spring | Axial compression | Medium–high | Short height for a given load, flat wire |
| Belleville (disc) spring | Axial compression | High, can be nonlinear | High load in a small space, stackable in series or parallel |
| Leaf and cantilever spring | Bending | Low–medium | Compact flat designs |
| Flat spring or spring strip | Bending | Low | Detents, contact springs |
| Constant-force spring | Coiled strip, roughly constant force | ≈0 slope over the working range | Counterbalance, cable retraction |
| Gas spring | Pressurized gas | Low rate with high preload force | Counterbalance, adjustable force |
| Elastomer spring (polyurethane or rubber) | Compression, shear | Nonlinear, damped | Bumpers, mounts |
| Die spring (rectangular wire) | Heavy-duty compression | Very high | Press tooling and heavy compliance |
| Spring plunger | Spring with a nose and a body | Light–medium | Detent, indexing, pad compliance |
| Flexure | Elastic beam bending | Designed | Frictionless, no hysteresis in a single-piece design |

#### 3.2 Helical Compression and Extension Spring Design

For a round-wire helical spring of wire diameter $d$, mean coil diameter $D$, and $N_a$ active coils, with shear modulus $G$:

$$k = \frac{G\,d^{4}}{8\,D^{3}\,N_a}$$

Spring index, and the shear stress with the Wahl correction factor $K_w$:

$$C = \frac{D}{d}, \qquad K_w = \frac{4C - 1}{4C - 4} + \frac{0.615}{C}, \qquad \tau = K_w\,\frac{8\,F\,D}{\pi\,d^{3}}$$

Typical shear modulus values [Approximate]: music wire and carbon steel about 79–80 GPa, stainless steel (302/304) about 69–70 GPa, chrome silicon about 79 GPa, phosphor bronze about 41 GPa, beryllium copper about 45–48 GPa.

A spring index of about 4 to 12 is generally recommended for manufacturability. Low indices raise stress and are hard to coil. High indices tangle easily and are less stable.

The stored energy for a linear spring, and the force and rate in combination:

$$E = \tfrac{1}{2}\,k\,x^{2} = \tfrac{1}{2}F x$$

| Combination | Equivalent Rate |
| --- | --- |
| Springs in parallel (same deflection) | $k_{eq} = k_1 + k_2 + \cdots$ |
| Springs in series (same force) | $\dfrac{1}{k_{eq}} = \dfrac{1}{k_1} + \dfrac{1}{k_2} + \cdots$ |
| Nested (concentric) springs | Parallel, with opposite winding directions to avoid interlocking |

**Example**

Design check for a pad-return compression spring in a vacuum-cup holder. Music wire $d = 1.0$ mm, mean diameter $D = 8.0$ mm, $N_a = 6$ active coils, $G = 79$ GPa. The working deflection is 10 mm.

$$k = \frac{79{,}000\times1.0^{4}}{8\times8.0^{3}\times6} = \frac{79{,}000}{24{,}576} = 3.21\ \text{N/mm}$$

At a compression of 10 mm: $F = 32.1$ N.

$$C = 8, \qquad K_w = \frac{31}{28} + \frac{0.615}{8} = 1.107 + 0.077 = 1.184$$



$$\tau = 1.184\times\frac{8\times32.1\times8.0}{\pi\times1.0^{3}} = 1.184\times654 = 774\ \text{MPa}$$

For music wire in the range of about 1.0 mm diameter, the tensile strength is on the order of 2,200–2,300 MPa [Approximate], so the allowable shear for a static (set-removed) design is about 45% of that (roughly 1,000 MPa). For a cyclic design, fatigue limits are much lower. A stress of 774 MPa is acceptable for static use but may be high for millions of cycles, so shot-peened wire, a larger wire size, or fewer deflection cycles should be considered.

**Geometry limits for compression springs:**

- **Solid height:** $H_s = N_t\,d$, where $N_t$ is the total number of coils. The working stroke must stay clear of solid height, typically with at least 10–15% margin on the spring's travel [Approximate].
- **Buckling:** Slender springs buckle. The risk grows when the free length divided by the mean diameter exceeds about 4, unless the spring is guided in a bore or on a rod. Guides add friction.
- **End conditions:** Closed and ground ends give better seating and squareness. The number of active coils is lower than the total coils by about 2 for closed-and-ground ends.
- **Clearance:** The spring's outer diameter grows when compressed, and its inner diameter shrinks, so allow clearance in the bore and over the rod.

**Extension springs:** Initial tension $F_0$ holds the coils together, and the load–deflection relation is $F = F_0 + kx$. Hook transitions are the usual failure location, so specify hook radius and avoid sharp bends.

**Torsion springs:** The angular rate is:

$$k_\theta = \frac{E\,d^{4}}{10.8\,D\,N_a}\ \text{(N·mm/turn, for round wire)}$$

with a conversion to per-radian or per-degree units according to the unit system used, where $E$ is Young's modulus. Use the formula with a consistent unit system and verify with supplier data. The spring should wind in the direction that closes the coils, and it should be supported on a rod with clearance.

#### 3.3 Fatigue and Stress Relaxation

- **Fatigue:** Spring life under cyclic loads depends on stress range, mean stress, wire surface quality, and shot peening. The Goodman or Gerber approach, with data for the specific wire, is used. For millions of cycles, design stresses are a fraction of the static allowable [Approximate].
- **Set (permanent deformation) and relaxation:** Springs lose force under constant load and temperature through stress relaxation. Pre-setting (compressing solid, or past the working range, at manufacture) reduces subsequent loss in service. Higher temperatures accelerate relaxation. For critical grip-force springs, specify relaxation limits and plan periodic replacement.
- **Temperature:** The modulus of steel decreases slowly as temperature increases, so the rate decreases a little (on the order of 2–4% per 100 K for common spring steels [Approximate]). Special alloys (for example, Inconel or Elgiloy-type) are used at higher temperatures. Corrosion adds stress concentrations and lowers fatigue life.
- **Hydrogen embrittlement:** High-strength spring steel with electroplating needs a bake or an alternative coating.

#### 3.4 Belleville (Disc) Springs

A disc spring gives a high force in a small axial space and can produce a non-linear or even quasi-constant (flat) load-deflection curve at the right ratio of free cone height $h_0$ to thickness $t$.

| Configuration | Effect |
| --- | --- |
| Stacked in parallel (same direction) | Force multiplies, deflection unchanged, higher friction |
| Stacked in series (alternating) | Deflection multiplies, force unchanged |
| Mixed (series of parallel groups) | Tunable force and deflection |

The characteristic is non-linear, so the rate is not a single number. Standard references (DIN 2092, DIN EN 16983, and supplier catalogs) give the load–deflection curves and limits. In a bolted joint, Belleville washers reduce the effective stiffness of the bolt and help maintain preload through embedding and thermal changes. Friction between stacked discs and on the guide pin causes hysteresis, so use a lubricated and hardened guide rod.

#### 3.5 Constant-Force and Gas Springs

- **Constant-force springs** (a pre-stressed strip that coils on a drum) give nearly constant tension over a long travel, making them suited to counterbalancing a tool weight or a retractable cable.
- **Gas springs** use compressed nitrogen. The force is $F = p\,A_{rod}$ (rod area times gas pressure), and it rises slowly with stroke because the gas volume is compressed. They have an adjustable force through the fill pressure, have a low rate relative to the preload force, and have built-in damping of a sort from the piston orifice (which also governs extension speed). Temperature affects the force, in an approximately proportional way to absolute temperature, since the gas obeys $p/T$ = constant for a fixed volume [Approximate]. Mounting orientation matters for some types, and the force is reduced at low temperatures.

#### 3.6 Elastomer Springs and Bumpers

Elastomers (polyurethane, natural rubber, silicone, nitrile) are compact, quiet, and damped, but nonlinear, with creep, hysteresis, and temperature-dependent stiffness.

| Property | Behavior |
| --- | --- |
| Stiffness | Depends on hardness (Shore A or D), shape factor $S$ (loaded area / free bulge area), and strain rate |
| Compression modulus (approximate) | $E_c \approx E_0\,(1 + 2S^{2})$ for a bonded elastomer pad [Approximate], with $E_0$ the low-strain modulus |
| Damping (loss factor) | Material-dependent. Often 0.1–0.5 for common elastomers, higher for dedicated damping compounds [Approximate] |
| Compression set | Permanent deformation after long compression, higher at high temperature |
| Temperature | Hardens in cold, softens in heat. Silicone has the widest range, and polyurethane has a narrower usable range |

Elastomer buffers are cheap and compact soft stops, but they are less energy-efficient than a purpose-built hydraulic shock absorber and their stopping force rises steeply as they bottom out, so the peak force is higher.

#### 3.7 Flexures as Springs

A flexure is a monolithic elastic hinge or beam. For a simple cantilever beam of width $b$, thickness $h$, and length $L$, with end force $F$:

$$k = \frac{3EI}{L^{3}} = \frac{E\,b\,h^{3}}{4L^{3}}$$

Flexures have no friction, no backlash, and no wear, and they give a predictable rate, but their travel is small, and they have parasitic (arc) motion and a stress-limited stroke. They are used in precision compliance and in small grippers.

---

### 4. Dampers

#### 4.1 Viscous (Fluid) Dashpots

A viscous dashpot forces fluid through a gap or orifice, generating a force proportional to velocity in the laminar regime. For a piston of diameter $D_p$ in a cylinder with a radial clearance $g$ and length $l$, with oil of dynamic viscosity $\mu_f$, the damping coefficient from Poiseuille-type annular flow is approximately [Approximate]:

$$c \approx \frac{3\pi\,\mu_f\,l\,D_p^{3}}{4\,g^{3}} \cdot \frac{1}{D_p}\ \text{(form varies with geometry; use supplier data)}$$

The important trend is that $c$ depends strongly on the clearance (to the inverse cube) and on the fluid viscosity, so small changes in temperature, which change viscosity, change the damping substantially. In practice use supplier force–velocity curves.

#### 4.2 Orifice (Quadratic) Damping

For a hydraulic damper where fluid passes through an orifice of area $A_o$ with discharge coefficient $C_d$ and fluid density $\rho$, the pressure drop is:

$$\Delta p = \frac{\rho}{2}\left(\frac{A_p\,v}{C_d\,A_o}\right)^{2}$$

and the damper force is:

$$F = \Delta p\,A_p = \frac{\rho\,A_p^{3}}{2\,C_d^{2}A_o^{2}}\,v^{2}$$

where $A_p$ is the piston area. Force proportional to $v^{2}$ means high force at high speed (good for stopping fast impacts) and little force at low speed. A single fixed orifice is therefore not ideal for stopping an impact over a stroke (Section 5).

#### 4.3 Pneumatic Dampers and Cylinder Cushioning

- **End-of-stroke air cushioning** in pneumatic cylinders traps air in a chamber near the end of the stroke and exhausts it through an adjustable needle valve. The trapped air compresses and damps the final part of the stroke. The cushion's length is short, typically 10–30 mm for common ISO cylinders [Approximate], and it must be adjusted for the load and speed. Excess load or speed means the piston hits the end cap despite the cushion.
- **Adjustable air dashpots** and **speed controllers** (flow-control valves) control gripper jaw speed. Meter-out control is generally preferred for cylinders, since it keeps back pressure on the piston and gives smoother, more consistent motion than meter-in [Approximate general practice].
- Compressibility makes air a poor choice for precise force-controlled motion, but it offers cheap, clean, fast, and light damping.

#### 4.4 Magnetic and Other Dampers

- **Eddy-current dampers** produce a force proportional to velocity without contact or wear, but they are bulky and weak at low speed, and they work only with a conductive moving member.
- **Friction dampers** use Coulomb friction, which dissipates energy independently of speed, and tend to cause stick–slip.
- **Viscoelastic layers (constrained-layer damping)** add damping to plates and fingers, to reduce the ringing of lightweight booms and long fingers.
- **Tuned mass dampers** attach a small mass–spring–damper system tuned near a structural resonance to reduce vibration of a specific mode. This is used on long, lightweight tool booms where a single mode dominates [Inference on the benefit for a particular tool].

#### 4.5 Smart Dampers

Magnetorheological (MR) and electrorheological fluids change viscosity under a magnetic or electric field, giving a controllable damping force. Their use in end-effectors is niche because of cost and complexity [Unverified for specific current products].

---

### 5. Shock Absorbers and Energy Absorption

#### 5.1 Why Stopping Requires a Shock Absorber

A moving mass $m$ with velocity $v$ carries kinetic energy $E_k = \tfrac{1}{2}mv^{2}$. If an external drive force $F_d$ continues to act over the stopping stroke $s$, it adds work $F_d s$. The total energy to absorb per cycle is:

$$E_{tot} = \tfrac{1}{2}m\,v^{2} + F_d\,s$$

(plus $m g s$ if moving vertically downward).

For a stop over a stroke $s$ with uniform deceleration $a$, the average force and the peak force are:

$$a = \frac{v^{2}}{2s}, \qquad F_{avg} = m\,a = \frac{m\,v^{2}}{2s}$$

An ideal, constant-force absorber has an efficiency of 100% (a rectangular force–stroke curve), giving the minimum possible peak force $F_{avg}$. Other devices have a peak force higher than the average:

| Device | Force–Stroke Profile | Typical Peak/Average Ratio [Approximate] |
| --- | --- | --- |
| Ideal constant-force absorber | Rectangular | 1.0 |
| Multi-orifice hydraulic shock absorber (profiled) | Near-flat | 1.1–1.5 |
| Single-orifice hydraulic damper | Peak at the start (force $\propto v^{2}$) | Around 2 (for a pure quadratic) |
| Linear spring (energy stored, not dissipated) | Triangular (rising) | 2.0, plus rebound |
| Elastomer bumper | Steeply rising | 2.5 or more, depending on shape |
| Rigid stop | Very short stroke | Very high |

**Why a spring alone is not a shock absorber:** A spring stops the mass but stores the energy and returns it as rebound. The peak force is $F_{max} = \sqrt{2E k}$ for stored energy $E$, and the mass bounces back at nearly the same speed. A damper element is required to dissipate the energy.

#### 5.2 Hydraulic Shock Absorber Operation

A hydraulic shock absorber (often called an industrial shock absorber) has a piston rod that pushes oil through a series of orifices along the cylinder wall. As the piston advances, the covered orifices progressively close, so the flow area shrinks as the velocity falls. This produces nearly constant resistance force across the stroke. A gas or elastomer accumulator takes up the displaced rod volume and returns the rod after the stroke. Adjustable types have a ring that covers some orifices to set the damping for different loads.

| Parameter | Meaning |
| --- | --- |
| Stroke $s$ | Usable travel of the rod |
| Max energy per cycle $E_{1}$ | Energy the unit can absorb in one stroke |
| Max energy per hour $E_{3}$ | Thermal limit from the cycle rate |
| Effective weight $m_e$ | Equivalent mass accounting for the drive force |
| Impact velocity range | Velocity limits |
| Return time and return force | Rebound and reset behavior |
| Maximum side load angle | Misalignment tolerance (commonly a few degrees) [Approximate] |
| Operating temperature | Seal and fluid limits |

Practical points:

- **Energy per cycle** and **energy per hour** both have limits. The per-hour limit relates to heat dissipation, since $E_{tot}\times$ cycles per hour gives heat power.
- A shock absorber should be mounted so the load strikes it **in line** with the rod, ideally with a stop collar or a mechanical hard stop to take over at the end of the stroke without hitting the absorber's internal bottom stop.
- If the load strikes at speeds above the rated maximum, the shock absorber can be overloaded in force even if the energy is within its rating. The rated velocity range matters.
- Fixed (non-adjustable) models are specified for a given range of effective weight and velocity. Adjustable models can be tuned, but they need a trial adjustment.
- Self-compensating types adjust the flow automatically to the load.

#### 5.3 Effective Weight

The effective weight (or effective mass) is the equivalent mass that has the same kinetic energy and force as the real system including a drive force. For a mass moving with a constant drive force:

$$m_e = \frac{2\,E_{tot}}{v^{2}}$$

A rotary load (for example, a swinging gripper arm) is converted to the equivalent linear mass at the point of impact. For a rotating inertia $I$ with angular speed $\omega$, and impact at radius $r$:

$$m_{e,rot} = \frac{I}{r^{2}}, \qquad v = \omega\,r$$

If the absorber contacts the arm at an angle, the effective stroke and the effective velocity must be adjusted for the geometry.

**Example: Stopping a Gripper Slide**

A pneumatic slide carrying a gripper and a part moves with a mass of $m = 4.0$ kg at an impact speed of $v = 0.8$ m/s. The cylinder pushes with a force of $F_d = 120$ N through the stopping stroke. A shock absorber with a stroke of $s = 12$ mm is planned.

Kinetic energy:

$$E_k = \tfrac{1}{2}(4.0)(0.8)^{2} = 1.28\ \text{J}$$

Drive work over the stroke:

$$W_d = 120\times0.012 = 1.44\ \text{J}$$

Total energy to absorb:

$$E_{tot} = 1.28 + 1.44 = 2.72\ \text{J}$$

Required average force for a near-constant-force absorber:

$$F_{avg} = \frac{E_{tot}}{s} = \frac{2.72}{0.012} = 227\ \text{N}$$

The average deceleration of the mass (net of the drive force) is $(227 - 120)/4.0 \approx 27\ \text{m/s}^2$, about 2.7 g. At a cycle rate of 40 cycles per minute, the energy per hour is $2.72\times40\times60 = 6{,}528$ J/h. The selected unit needs an energy per cycle rating comfortably above 2.72 J, an hourly rating above about 6.5 kJ/h with margin, and an effective weight and velocity within range. Compare this with a hard stop: with an effective stopping distance of about 0.5 mm (compliance of the stop and structure), the average force would be about $2.72/0.0005 = 5.4$ kN, which is more than 20 times higher.

#### 5.4 Elastomer and Spring Bumpers (Comparison)

**Example**

The same 1.28 J of kinetic energy absorbed by a linear spring over a stroke $s$: $\tfrac{1}{2}k s^{2} = 1.28$, so for $s = 10$ mm, $k = 25.6$ N/mm and the peak force is $k s = 256$ N. This is comparable to the average force in the hydraulic example, but the spring returns most of the energy, so the slide rebounds at nearly its original speed (reduced by friction), which causes bounce, noise, and settling time. If rebound has to be avoided, add a damper or use a hydraulic absorber.

| Device | Pros | Cons |
| --- | --- | --- |
| Hydraulic shock absorber | Low peak force, little rebound, high energy per volume | Cost, size, temperature and cycle-rate limits, needs mounting alignment |
| Pneumatic cylinder cushion | Integrated, adjustable | Short stroke, limited energy, needs adjustment |
| Elastomer bumper | Cheap, compact, quiet | High peak force, returns energy, limited life, temperature sensitivity |
| Spring plus damper | Return function and damping | More parts, complexity |
| Rigid stop | Simple, precise position | Highest shock, noise, wear |
| Electronic deceleration profile (servo) | Zero hardware, flexible | Needs controller capability, does not protect against failure |

A servo or electric actuator can decelerate under software control, but a mechanical stop and absorber is still needed for fault and power-loss cases.

---

### 6. Applications in End-Effectors

#### 6.1 Spring-Loaded Gripper Grip Force

In a spring-return or spring-clamp pneumatic gripper, a preloaded spring provides a base force $F_{s}$ and the air pressure adds or subtracts:

$$F_{grip} = F_{s}(x) \pm p\,A_{piston}\,\eta$$

where $\eta$ is the mechanical efficiency of the transmission (wedge, lever, or cam) that converts piston force to jaw force. In a normally closed, spring-clamped gripper, air opens the jaws against the spring, and spring force sets the safe holding force when air is lost. The holding force must be sized for the part weight, the acceleration, and the friction at the pads:

$$F_{grip,required} \ge \frac{m\,(g + a)}{\mu\,n_f}\cdot SF$$

where $\mu$ is the pad–part friction coefficient, $n_f$ the number of friction contact faces, and $SF$ a safety factor (a typical range is 1.5 to 2 or more, depending on the process [Approximate]).

**Key Points**

- The spring force varies across the jaw stroke ($F = F_0 + kx$), so the grip force on a large part differs from that on a small one. A low spring rate relative to the preload gives more uniform force.
- Spring relaxation reduces holding force over life, so size with margin and replace on schedule.

#### 6.2 Vacuum Cup Compliance

A spring plunger, or a bellows cup, lets the cup meet the part at the right height without crushing it. The contact force on touchdown and the vacuum force have to be balanced.

- The spring must have enough stroke to cover the height uncertainty (from part tolerance, robot positioning error, and conveyor variation) and a rate low enough that the contact force at the maximum compression stays under the limit for the part.
- The spring should be strong enough to extend the cup again after release, and to resist the cup being pushed in by the vacuum itself. The vacuum force on the cup acts to pull the cup toward the part, but a spring-loaded plunger with a vacuum passage through it has an additional atmospheric pressure force on the plunger cross-section that adds to the net force; verify the net force and retraction behavior for your design [Inference].

**Example**

A suction cup holder has a height uncertainty of ±3 mm, so the total travel is 6 mm plus 2 mm margin = 8 mm. The contact force target is at most 8 N at the maximum compression, with a preload of 2 N. The spring rate is $k = (8 - 2)/8 = 0.75$ N/mm. The spring in Section 3.2 would be re-sized to this rate by changing wire diameter, coil diameter, or active coils.

#### 6.3 Compliance Units and Collision Protection

A floating or breakaway unit uses springs (or magnets, or detent balls) to hold the tool rigid up to a preload threshold, and then to allow displacement beyond it. The trip force is set by the preload, and the unit signals the controller on displacement. Parameters include axial, lateral, and moment trip thresholds. The compliance adds deflection under process loads, and it needs a reset mechanism. A tool with a heavy payload moves slightly on its compliance under acceleration, so the threshold must exceed the maximum inertial load during normal operation.

#### 6.4 Tool-Changer Spring Safety Features

Pneumatic tool changers commonly use a spring (or mechanical latch) to keep the locking mechanism engaged if air pressure is lost, so the tool does not drop. This is a safety function, and the spring's force, relaxation, and corrosion resistance should be specified and inspected. A spring-based fail-safe element is part of the overall safety design, which needs its own risk assessment.

#### 6.5 Counterbalance and Weight Compensation

A constant-force spring or gas spring can offset the weight of a heavy tool on a vertical axis or manual lift-assist, reducing the load on the drive and the energy needed. In a robot-mounted tool, a counterbalance changes the effective payload dynamics, but the mass is still present for the robot's inertial load.

#### 6.6 Isolation of Sensors and Electronics

Elastomer mounts or wire-rope isolators can protect cameras, encoders, and force-torque sensors from high-frequency vibration or shock. The design must keep the isolator's natural frequency below the disturbance and above the motion bandwidth of the tool, and it needs a calibrated relationship between the sensor and the tool frame if the sensor measures position (isolation adds compliance and relative motion).

---

### 7. Selection and Design Workflow

```mermaid
flowchart TD
    A["Define the function: return, preload, compliance, isolation, or energy absorption"] --> B["Define loads, masses, velocities, strokes, cycle rate, and environment"]
    B --> C{"Energy to be dissipated?"}
    C -- "Yes" --> D["Compute total energy per cycle and per hour; choose stroke and absorber type"]
    C -- "No" --> E["Compute required force, rate, and travel"]
    D --> F["Check peak force, rebound, rating limits, and mounting alignment"]
    E --> G["Size spring: rate, stress, fatigue, buckling, solid height"]
    G --> H["Check dynamics: natural frequency, damping ratio, resonance with robot motion"]
    F --> H
    H --> I{"Meets function, life, and safety requirements?"}
    I -- "No" --> J["Change spring rate, damping, stroke, material, or device type"]
    J --> B
    I -- "Yes" --> K["Specify tolerances, preload, adjustment, inspection, and replacement interval"]
    K --> L["Validate by test: force-displacement, impact, temperature, and life"]
```

#### 7.1 Selection Matrix

| Requirement | Suggested Element |
| --- | --- |
| Jaw return, light force, short travel | Helical compression spring or spring plunger |
| Compact high force, short travel | Belleville stack, wave spring, or die spring |
| Fail-safe grip with power loss | Preloaded spring in a spring-clamp gripper |
| Constant force across long travel | Constant-force spring, gas spring |
| Stopping a moving slide or arm softly | Hydraulic shock absorber with a mechanical stop |
| Short, low-energy soft stop | Elastomer bumper, air cushion |
| Rebound avoidance | Hydraulic absorber, viscous damper, damped elastomer |
| Isolation from vibration | Elastomer or wire-rope isolator, with a tuned $f_n$ |
| Frictionless precision compliance | Flexure |
| Preload retention in a bolted joint | Belleville washer, wave washer |
| Washdown or chemical exposure | Stainless spring, sealed absorber, polymer-compatible elastomer |
| High temperature | Heat-resistant alloy spring (for example, Inconel or Elgiloy-type), high-temperature elastomer such as FKM or silicone with a check of the damping |

---

### 8. Environmental and Reliability Considerations

| Factor | Effect | Mitigation |
| --- | --- | --- |
| Temperature | Spring modulus, elastomer stiffness, and fluid viscosity change; seals harden or soften | Select materials for the range, verify damper performance at extremes |
| Corrosion | Fatigue crack initiation, spring breakage | Stainless or coated springs, protective covers |
| Contamination | Dirt in the sliding parts of dampers, clogged orifices | Rod wipers and bellows boots |
| Fatigue | Spring breakage after cycles | Lower stress range, shot peening, replacement schedule |
| Relaxation and creep | Lost force over time | Pre-setting, margin, inspection |
| Wear | Friction at guides and spring ends | Hardened guides, lubrication, end-grinding |
| Hydraulic leakage | Loss of damping | Inspection, replacement at end of life |
| Overload and misalignment | Seal damage, rod bending | Stop collars, alignment, side-load limits |
| Safety | Stored energy in compressed springs | Captive spring design, guarded assemblies, procedures for disassembly |

**Safety note:** A compressed spring stores energy that is released rapidly if the retaining element fails or is removed. Strongly preloaded springs (tool-changer lock springs, spring-clamp grippers, die springs) should be disassembled using fixtures or procedures specified by the manufacturer. Gas springs and shock absorbers are pressurized and should not be opened or heated.

---

### 9. Calculation Script

```python
import math

def spring_rate(G, d, D, Na):
    """Helical compression/extension spring rate (N/mm for MPa, mm inputs)."""
    return G * d**4 / (8.0 * D**3 * Na)

def wahl_factor(C):
    return (4*C - 1) / (4*C - 4) + 0.615 / C

def spring_shear_stress(F, d, D):
    C = D / d
    return wahl_factor(C) * 8.0 * F * D / (math.pi * d**3)

def natural_freq_hz(k_N_per_m, m_kg):
    return math.sqrt(k_N_per_m / m_kg) / (2 * math.pi)

def damping_ratio(c, k, m):
    return c / (2.0 * math.sqrt(k * m))

def overshoot_percent(zeta):
    if zeta >= 1:
        return 0.0
    return 100.0 * math.exp(-math.pi * zeta / math.sqrt(1 - zeta**2))

def transmissibility(r, zeta):
    num = 1 + (2*zeta*r)**2
    den = (1 - r**2)**2 + (2*zeta*r)**2
    return math.sqrt(num / den)

def stop_energy(m, v, Fd, s):
    return 0.5 * m * v**2 + Fd * s

# Spring example (music wire)
k = spring_rate(79000.0, 1.0, 8.0, 6)
F = k * 10.0
tau = spring_shear_stress(F, 1.0, 8.0)
print(f"Spring rate = {k:.2f} N/mm, force at 10 mm = {F:.1f} N, shear stress = {tau:.0f} MPa")

# Floating plate dynamics
fn = natural_freq_hz(5000.0, 0.5)
print(f"Natural frequency = {fn:.1f} Hz, overshoot at zeta=0.3 = {overshoot_percent(0.3):.0f} %")

# Transmissibility at r = 3, zeta = 0.1
print(f"Transmissibility (r=3, zeta=0.1) = {transmissibility(3.0, 0.1):.3f}")

# Shock absorber sizing
E_tot = stop_energy(4.0, 0.8, 120.0, 0.012)
F_avg = E_tot / 0.012
e_hour = E_tot * 40 * 60
print(f"Energy per cycle = {E_tot:.2f} J, avg stopping force = {F_avg:.0f} N, energy per hour = {e_hour:.0f} J/h")

# Same energy against a 0.5 mm effective rigid stop
print(f"Rigid stop average force = {E_tot/0.0005/1000:.1f} kN")

# Linear spring absorbing 1.28 J over 10 mm
k_sp = 2 * 1.28 / 0.010**2 / 1000.0   # N/mm
print(f"Spring rate to absorb 1.28 J in 10 mm = {k_sp:.1f} N/mm, peak force = {k_sp*10:.0f} N")
```

**Output**

```plaintext
Spring rate = 3.21 N/mm, force at 10 mm = 32.1 N, shear stress = 774 MPa
Natural frequency = 15.9 Hz, overshoot at zeta=0.3 = 37 %
Transmissibility (r=3, zeta=0.1) = 0.143
Energy per cycle = 2.72 J, avg stopping force = 227 N, energy per hour = 6528 J/h
Rigid stop average force = 5.4 kN
Spring rate to absorb 1.28 J in 10 mm = 25.6 N/mm, peak force = 256 N
```

These are first-order calculations. Real springs and absorbers should be sized with supplier ratings, and the results validated by force–displacement and impact testing.

---

### 10. Testing and Validation

| Test | Purpose | Notes |
| --- | --- | --- |
| Force–displacement (load–deflection) curve | Verify spring rate, preload, and hysteresis | Use a calibrated load cell and fixtures, test at working temperature |
| Free-length and set check | Detect relaxation or permanent set | Measure after cycling and temperature exposure |
| Fatigue cycling | Verify life | Accelerated cycling at the real stress range, with monitoring of force loss |
| Impact test with accelerometer or load cell | Measure peak force, stroke use, rebound | Test at maximum speed and mass, and at the extremes of temperature |
| Cycle-rate and thermal test | Check absorber heat limits | Monitor body temperature under the real duty cycle |
| Frequency response (sine sweep, impact hammer) | Identify natural frequency and damping | Compare to the model |
| Environmental testing | Temperature, corrosion, washdown | Check damper behavior at hot and cold limits |
| Grip force and holding test | Verify holding force against the part weight and acceleration | Test with the real part and pads, including power-loss conditions |

---

### 11. Design Guidelines and Common Mistakes

**Design guidelines**

- Specify spring rate, preload, and working stroke together, and avoid operating within about 10–15% of solid height or full travel.
- Guide long or slender compression springs, and allow for friction and diameter change in the guide.
- Size the stopping stroke by energy, not by force alone: $F_{avg} = E_{tot}/s$, and allow for the drive force during the stop.
- Use a hydraulic shock absorber with a mechanical stop for fast, heavy impacts, and an elastomer bumper only for small energies.
- Check both the energy per cycle and the energy per hour (thermal rating).
- Mount a shock absorber in line with the motion, with a stop collar to protect the internal end of stroke.
- Keep the natural frequency of floating or isolated elements away from robot motion frequencies and process vibrations.
- Add damping to compliant elements to prevent ringing, particularly for floating plates and long lightweight fingers.
- Plan for relaxation and fatigue by specifying replacement intervals for grip-critical springs.
- For safety functions that depend on a spring (fail-safe grip, tool-changer lock), include inspection and a documented risk assessment.
- Validate by test, because rates, damping, and rebound change with temperature, wear, and installation.

**Common mistakes**

- Treating a spring as a shock absorber. A spring returns the energy and causes rebound.
- Selecting a shock absorber by the energy per cycle alone and ignoring the velocity range, the effective weight, or the thermal (per hour) limit.
- Forgetting the drive force (air cylinder or motor) in the energy to absorb.
- Compressing a spring close to solid height, or using a high spring index without guiding.
- Ignoring spring relaxation in a grip-critical spring, causing a slow drop in holding force.
- Over-tightening the end-cushion needle valve or making it too loose, so that the piston bottoms out or the stroke is too slow.
- Side-loading a shock absorber or loading it off-axis beyond the rated angle.
- Using elastomer bumpers across a wide temperature range without checking hardness changes.
- Placing the resonance of a floating or isolated element close to the excitation frequency.
- Interlocking nested springs wound in the same direction.
- Disassembling a preloaded spring assembly without fixtures or guards.

---

**Conclusion**

Springs, dampers, and shock absorbers shape how an end-effector responds to loads, motion, and impacts. Springs set force, return, and compliance through their rate $k$, preload, and stress limits, but they store energy and return it. Dampers dissipate energy and control oscillation through the damping ratio $\zeta$, and shock absorbers stop moving masses with the lowest peak force when they provide an approximately constant resistance across the stroke, per $F_{avg} = E_{tot}/s$. A sound design identifies the function first, computes the energy, force, and dynamic response (natural frequency, damping ratio, transmissibility), selects the element type that matches the stroke, cycle rate, and environment, and then accounts for fatigue, relaxation, temperature, and installation. Because behavior in real devices varies with supplier design, temperature, wear, and mounting, the numerical values here should be replaced with manufacturer data and confirmed by force–displacement, impact, and life testing.

**Related Topics**

- Fastener preload, Belleville washers, and thread locking
- Bearings, bushings, guides, and linear motion elements
- Gripper kinematics and force transmission (wedge, toggle, lever, cam)
- Pneumatic actuators, cylinder cushioning, and flow control
- Vacuum cups, bellows, and compliance in suction gripping
- Compliance devices, remote center compliance, and collision protection
- Vibration analysis, modal testing, and tuned mass dampers for long tool booms
- Elastomer and polymer material selection for bumpers and pads
- Thermal effects on springs, seals, and damper fluids
- Fatigue design of springs and shot peening
- Constant-force mechanisms and counterbalance design
- Safety design for stored-energy and fail-safe tooling functions