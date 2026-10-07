## Bolted Connection Design and Preload Calculations


### Overview

A **bolted connection** clamps two or more parts together using fasteners that are tightened to a controlled tension called **preload** (also called clamp load or initial tension). In robot-to-tool interfaces, bolted joints connect the robot flange to an adapter plate, the adapter plate to a tool changer or end-effector, and sensors or collision devices into the stack.

The central idea of joint design is that **preload, not the bolt's shear strength, carries the load**. A properly preloaded joint behaves as a rigid clamped assembly: external loads are transmitted between the members by friction on the clamped faces, and the bolt sees only a small fraction of the external tensile load. A joint that loses preload behaves very differently: the bolt takes the full cyclic load, fatigue accelerates, and the joint can slip, fret, or loosen.

Robot tool joints are demanding because they see:

- **Cyclic loading** from acceleration, deceleration, and payload inertia
- **Bending moments** from offset centers of gravity
- **Torque** about the flange axis
- **Shock and collision loads**
- **Vibration** from processes such as machining, welding, and grinding

Numerical values in this material (nut factors, friction coefficients, safety factors, torque values) are typical starting points, not universal requirements. [Unverified] Confirm every value against the fastener supplier's data, the robot or tool manufacturer's manual, and a recognized design method such as VDI 2230 before releasing a design.

**Key Points**

- Preload is the single most important variable in a bolted joint.
- Tightening torque is an indirect and imprecise way to set preload; scatter of $\pm 25\%$ or more is common with torque control. [Unverified] The exact scatter depends on the method and conditions.
- Joint stiffness ratio determines how much of an external load reaches the bolt.
- Slip resistance, fatigue life, and bearing stress must each be checked; passing one does not guarantee the others.

### Joint Anatomy and Terminology

```mermaid
flowchart TD
    A[Bolt or screw<br/>tension member] --> B[Clamped members<br/>compression zone]
    C[Nut or tapped thread<br/>engagement] --> B
    D[Washer<br/>load distribution] --> B
    E[Tightening<br/>applies preload F_p] --> A
    A -->|stretches by delta_b| F[Bolt elongation]
    B -->|compresses by delta_m| G[Member compression]
    F --> H[Clamp force = preload]
    G --> H
```

| Term | Meaning |
| --- | --- |
| Preload $F_p$ (or $F_i$) | Tension in the bolt after tightening, before external load |
| Clamp force | Compressive force in the clamped members (equals preload when unloaded) |
| Proof load | Maximum tensile load a bolt can carry without permanent set (a defined fraction of yield) |
| Stress area $A_t$ | Effective tensile area of the threaded portion |
| Grip length $L_g$ | Total thickness of the clamped members (plus washers) |
| Joint stiffness $k_m$ | Stiffness of the clamped members in compression |
| Bolt stiffness $k_b$ | Stiffness of the bolt in tension |
| Joint constant $C$ | Fraction of external load carried by the bolt |

### Fastener Selection

#### Property Classes

Metric fasteners are designated by a property class (ISO 898-1 for carbon and alloy steel). The class number encodes strength:

- The first number, multiplied by 100, gives the nominal tensile strength in MPa.
- The second number, as a decimal fraction, gives the yield-to-tensile ratio.

| Property Class | Nominal Tensile Strength (MPa) | Nominal Yield Strength (MPa) | Typical Use |
| --- | --- | --- | --- |
| 8.8 | ~800 | ~640 | General-purpose structural joints |
| 10.9 | ~1000 | ~900 | Higher-load joints |
| 12.9 | ~1200 | ~1080 | High-load, compact socket head cap screws |

[Unverified] Values are nominal and vary by size range and edition of the standard; confirm against ISO 898-1 for the specific fastener.

Socket head cap screws (SHCS) are the dominant choice for robot tooling because they fit into counterbores, allow compact bolt patterns, and are commonly available in class 12.9. Note that class 12.9 fasteners have lower ductility and can be more sensitive to hydrogen embrittlement and stress concentration than class 8.8 or 10.9. [Inference] For fatigue-critical applications, an appropriately rolled-thread class 10.9 or 12.9 fastener from a quality supplier is often preferred, but the choice should be verified for the specific application.

#### Thread Geometry and Stress Area

The tensile stress area of a metric thread is:

$$A_t = \frac{\pi}{4}\left(d - 0.9382\,P\right)^2$$

where $d$ is the nominal (major) diameter and $P$ is the thread pitch.

**Example**

Compute the stress area of an M6 × 1.0 coarse thread.

$$A_t = \frac{\pi}{4}\left(6 - 0.9382 \times 1.0\right)^2 = \frac{\pi}{4}\left(5.0618\right)^2 \approx 20.12 \text{ mm}^2$$

**Output**

$$A_t \approx 20.1 \text{ mm}^2$$

This matches the widely tabulated value for M6 coarse thread (about 20.1 mm²).

| Size | Pitch $P$ (mm) | Stress Area $A_t$ (mm², approx.) |
| --- | --- | --- |
| M4 | 0.7 | 8.78 |
| M5 | 0.8 | 14.2 |
| M6 | 1.0 | 20.1 |
| M8 | 1.25 | 36.6 |
| M10 | 1.5 | 58.0 |
| M12 | 1.75 | 84.3 |

### Preload Selection

#### Target Preload

A common design practice sets the preload to a fraction of the bolt's **proof load** $F_{\text{proof}}$:

$$F_{\text{proof}} = S_p \, A_t$$

where $S_p$ is the proof strength (a fraction of yield strength, tabulated for each property class).

$$F_p = \alpha \, S_p \, A_t$$

where $\alpha$ is the utilization factor. Typical guidance:

| Joint Type | Typical $\alpha$ |
| --- | --- |
| Permanent (non-reused) | 0.90 |
| Reusable / removable | 0.75 |

[Inference] These are commonly quoted values in fastener design references (for example, Shigley's treatment of bolted joints). Some methods, notably VDI 2230, use utilization of the minimum yield strength and account for torsion in the tightening state, so the numbers are not interchangeable across methods.

**Example**

Compute a reusable-joint preload for an M6 class 10.9 screw. Assume $S_p = 830$ MPa (illustrative proof strength; confirm against the class table) and $\alpha = 0.75$.

$$F_p = 0.75 \times 830 \times 20.1 \approx 12{,}510 \text{ N}$$

**Output**

$$F_p \approx 12.5 \text{ kN}$$

### Tightening Torque and Preload

The most common way to achieve preload is to apply a measured tightening torque. The short-form relationship is:

$$T = K \, d \, F_p$$

where $T$ is the tightening torque, $K$ is the **nut factor** (torque coefficient), $d$ is the nominal diameter, and $F_p$ is the resulting preload.

#### Nut Factor

$K$ lumps together thread friction, under-head friction, and thread geometry. Indicative values:

| Condition | Approximate $K$ |
| --- | --- |
| Dry, plain steel | 0.20 to 0.30 |
| Lightly oiled | 0.15 to 0.20 |
| Molybdenum disulfide or heavy lubricant | 0.10 to 0.15 |
| Zinc plated, dry | 0.17 to 0.25 |

[Unverified] These are typical literature ranges; actual $K$ varies with coating, lubrication, surface finish, and repeated tightening. Use supplier data or test if precision matters.

#### Detailed Torque Model

A more physical model separates thread torque and under-head friction torque:

$$T = F_p\left[\frac{P}{2\pi} + \frac{\mu_t \, d_2}{2\cos\alpha_t} + \mu_h \, r_h\right]$$

where:

- $P$ is the thread pitch
- $\mu_t$ is the thread friction coefficient
- $d_2$ is the pitch diameter of the thread
- $\alpha_t$ is the thread half-angle (30° for ISO metric threads)
- $\mu_h$ is the friction coefficient under the head or nut
- $r_h$ is the effective radius of the head-bearing contact

The three terms respectively represent the torque needed to stretch the bolt (about 10% of the total), overcome thread friction (about 40%), and overcome under-head friction (about 50%). [Unverified] These percentages are commonly cited approximations and vary with friction values and geometry.

Since roughly 90% of the applied torque is spent on friction, any variation in friction changes the achieved preload substantially. This is the main reason torque control is imprecise.

**Example**

Compute the tightening torque for an M6 screw to reach $F_p = 12.5$ kN with $K = 0.20$.

$$T = K \, d \, F_p = 0.20 \times 0.006 \times 12{,}500 = 15.0 \text{ N·m}$$

**Output**

$$T \approx 15 \text{ N·m}$$

With $K = 0.15$ (lightly oiled), the same torque yields a higher preload:

$$F_p = \frac{T}{K \, d} = \frac{15.0}{0.15 \times 0.006} \approx 16{,}700 \text{ N}$$

This is about 33% higher than intended and may exceed proof load for a class 8.8 screw. The example shows why lubrication state must be controlled and specified.

#### Preload Scatter

Tightening methods differ in accuracy. The ratio of maximum to minimum preload is often expressed as the **tightening factor** $\alpha_A$ (VDI 2230 terminology):

$$\alpha_A = \frac{F_{p,\max}}{F_{p,\min}}$$

| Tightening Method | Approximate $\alpha_A$ | Notes |
| --- | --- | --- |
| Impact wrench, no control | 2.5 to 4 | Highly variable |
| Torque wrench (click type), typical | 1.4 to 1.6 | Common in tooling assembly |
| Precision torque control with lubricated threads | 1.2 to 1.4 | Requires controlled friction |
| Angle-controlled tightening | 1.2 to 1.4 | Reduces sensitivity to friction |
| Yield-controlled tightening | 1.1 to 1.2 | Requires specialized equipment |
| Direct tension indication or ultrasonic elongation | 1.05 to 1.15 | Highest accuracy |

[Unverified] Values are indicative; consult VDI 2230 for the authoritative table and conditions.

Design must ensure that the **minimum** preload meets the slip and separation requirement, while the **maximum** preload stays below the bolt's limit and does not crush the members.

**Example**

A design needs $F_{p,\min} = 8$ kN using a torque wrench with $\alpha_A = 1.5$:

$$F_{p,\max} = \alpha_A \, F_{p,\min} = 1.5 \times 8 = 12 \text{ kN}$$

The bolt must withstand 12 kN without exceeding its allowable limit, so an M6 class 10.9 screw (proof about 16.7 kN using $S_p = 830$ MPa and $A_t = 20.1$ mm²) is acceptable with margin.

**Output**

$$F_{p,\max} = 12 \text{ kN}, \quad F_{\text{proof}} \approx 16.7 \text{ kN}$$

### Joint Stiffness and Load Sharing

When an external tensile load $P$ is applied to a preloaded joint, the load is shared between the bolt and the clamped members according to their relative stiffness.

#### Bolt Stiffness

For a bolt of unthreaded length $l_d$ and threaded length $l_t$ within the grip:

$$k_b = \frac{A_d \, A_t \, E_b}{A_d \, l_t + A_t \, l_d}$$

where $A_d$ is the shank cross-sectional area, $A_t$ the stress area, and $E_b$ the bolt's Young's modulus (about 205 GPa for steel).

For a screw that is threaded through most of the grip, this reduces to approximately:

$$k_b \approx \frac{A_t \, E_b}{L_g}$$

#### Member Stiffness

The clamped members are compressed in a conical (frustum) stress zone that spreads from under the head. A widely used approximation (Shigley) for a single member of thickness $t$ using a 30° half-angle frustum is:

$$k_m = \frac{0.5774\,\pi\,E_m\,d}{\ln\left[\dfrac{(1.155\,t + D - d)(D + d)}{(1.155\,t + D + d)(D - d)}\right]}$$

where $D$ is the effective washer or head diameter, $d$ the bolt diameter, and $E_m$ the member's Young's modulus. Stacked members of different materials are treated as springs in series.

For quick estimates, $k_m$ is typically two to five times $k_b$ for common joints. [Inference] This ratio depends on geometry and materials; aluminum members are less stiff than steel, raising the share of load on the bolt.

#### Joint Constant

$$C = \frac{k_b}{k_b + k_m}$$

The bolt tension and member clamp force under external load $P$ are:

$$F_b = F_p + C \, P$$



$$F_m = F_p - (1 - C) \, P$$

The **separation load** (the external load at which clamp force falls to zero) is:

$$P_0 = \frac{F_p}{1 - C}$$

A stiff joint (small $C$) sends most of the external load into reduced clamp force rather than added bolt tension, which is beneficial for fatigue.

**Example**

Given $k_b = 300$ MN/m and $k_m = 900$ MN/m, preload $F_p = 12$ kN, and external tensile load $P = 6$ kN per bolt:

$$C = \frac{300}{300 + 900} = 0.25$$



$$F_b = 12 + 0.25 \times 6 = 13.5 \text{ kN}$$



$$F_m = 12 - 0.75 \times 6 = 7.5 \text{ kN}$$



$$P_0 = \frac{12}{0.75} = 16 \text{ kN}$$

**Output**

| Quantity | Value |
| --- | --- |
| Joint constant $C$ | 0.25 |
| Bolt load under $P$ | 13.5 kN |
| Remaining clamp force | 7.5 kN |
| Separation load $P_0$ | 16 kN |

The bolt sees only 1.5 kN of the 6 kN external load, while the clamp force absorbs the remaining 4.5 kN as reduced compression.

### Load Cases in Robot Tool Joints

#### Axial (Tensile) and Moment Loads

An axial force $F_z$ and a bending moment $M_b$ on a circular bolt pattern (radius $R$, $n$ equally spaced bolts) produce a worst-bolt external tension of approximately:

$$P_{\max} \approx \frac{F_z}{n} + \frac{2\,M_b}{n\,R}$$

This assumes a rigid flange that pivots about its centerline, and it is conservative for the tension side. In practice the neutral axis shifts toward the compressed edge as the joint opens, so more detailed analysis is needed for high-moment cases. [Unverified] The simplified equation is a screening estimate, not a substitute for VDI 2230 or FEA.

#### Torque About the Flange Axis

Torque is carried by friction on the clamped faces and by locating pins as a backup. The friction torque capacity is:

$$M_{z,\text{cap}} = \mu_s \, F_{\text{clamp,total}} \, r_{\text{eff}}$$

where $\mu_s$ is the static friction coefficient between the mating faces, $F_{\text{clamp,total}}$ is the total clamp force (after accounting for any reduction from external tension), and $r_{\text{eff}}$ is the effective friction radius, approximately half the pitch circle diameter for a bolt circle.

If external axial tension or moment reduces the clamp force, the torque capacity reduces accordingly. A safe design applies the required safety factor $S_f$:

$$M_{z,\text{cap}} \ge S_f \, M_{z,\text{applied}}$$

**Example: Slip resistance check**

A 4-bolt M6 flange on a 50 mm PCD. Minimum preload $F_{p,\min} = 8$ kN per bolt, external tension $P = 0.3$ kN per bolt from gravity and moment, joint constant $C = 0.25$, $\mu_s = 0.15$ (illustrative, dry aluminum on steel; confirm by test), applied torque $M_z = 25$ N·m, required $S_f = 2$.

Remaining clamp per bolt:

$$F_m = F_{p,\min} - (1 - C)\,P = 8000 - 0.75 \times 300 = 7775 \text{ N}$$

Total clamp:

$$F_{\text{clamp,total}} = 4 \times 7775 = 31{,}100 \text{ N}$$

Friction torque capacity ($r_{\text{eff}} = 0.025$ m):

$$M_{z,\text{cap}} = 0.15 \times 31{,}100 \times 0.025 \approx 116.6 \text{ N·m}$$

Safety factor achieved:

$$S = \frac{116.6}{25} \approx 4.7$$

**Output**

| Quantity | Value |
| --- | --- |
| Remaining clamp per bolt | ≈ 7.78 kN |
| Friction torque capacity | ≈ 117 N·m |
| Safety factor vs. slip | ≈ 4.7 (exceeds required 2) |

The joint passes this slip check with margin under the stated assumptions. Actual friction coefficients vary widely with surface condition, so [Speculation] real capacity under oily or coated surfaces may be lower.

#### Transverse (Shear) Loads

For a transverse force $F_s$, slip resistance requires:

$$\mu_s \, F_{\text{clamp,total}} \ge S_f \, F_s$$

Locating pins and shoulder bolts can carry shear as a backup, but the primary design intent for preloaded joints is slip prevention.

### Bolt Stress Checks

#### Tensile Stress in Service

$$\sigma_b = \frac{F_b}{A_t}$$

For static loading, require $\sigma_b$ to remain below the allowable fraction of yield or proof strength.

#### Combined Tension and Torsion During Tightening

While tightening, the bolt sees torsion from the thread torque in addition to tension. The equivalent (von Mises) stress is:

$$\sigma_{\text{eq}} = \sqrt{\sigma^2 + 3\,\tau^2}$$

where $\sigma = F_p / A_t$ and $\tau$ is the torsional shear stress from thread torque. After tightening, some torsion relaxes, so the in-service stress is lower than the tightening peak. VDI 2230 accounts for this with a reduction factor. [Unverified] The relaxation fraction varies and should be taken from the method used.

#### Fatigue

Cyclic external loads cause an alternating bolt stress:

$$\sigma_a = \frac{C\,(P_{\max} - P_{\min})}{2\,A_t}$$



$$\sigma_m = \frac{F_p}{A_t} + \frac{C\,(P_{\max} + P_{\min})}{2\,A_t}$$

A typical fatigue check compares $\sigma_a$ against an endurance limit adjusted for mean stress (for example, using a Goodman-type or Gerber-type relation). Rolled threads made before heat treatment have higher fatigue strength than cut threads. [Unverified] Endurance data for threaded fasteners varies widely; use supplier or standard data such as values in VDI 2230.

Two principles improve fatigue life:

- **Higher preload** (within limits) keeps clamp force present and reduces the alternating share carried by the bolt.
- **Lower joint constant $C$** (stiffer members relative to the bolt, or a more compliant bolt) reduces the alternating load transmitted to the bolt.

**Example**

For the earlier joint ($C = 0.25$, $A_t = 20.1$ mm²), external load cycling between 0 and 6 kN:

$$\sigma_a = \frac{0.25 \times (6000 - 0)}{2 \times 20.1} = \frac{1500}{40.2} \approx 37.3 \text{ MPa}$$

**Output**

$$\sigma_a \approx 37 \text{ MPa}$$

This is small compared with typical endurance limits of high-strength bolts, which shows how preload protects the bolt from most of the cyclic load. If preload were lost, the bolt would see the entire 6 kN cycle and the alternating stress would be four times larger.

### Bearing Stress and Embedding

#### Bearing (Contact) Pressure

The pressure under the head or washer must not exceed the compressive limit of the clamped material, especially for aluminum:

$$p = \frac{F_p}{A_{\text{bearing}}}$$

where $A_{\text{bearing}}$ is the annular contact area under the head, $\pi/4\,(D_w^2 - D_h^2)$, with $D_w$ the head or washer outer diameter and $D_h$ the hole diameter.

**Example**

M6 socket head cap screw. Assumed head diameter $D_w = 10$ mm, clearance hole $D_h = 6.6$ mm, preload 12 kN, on 6061-T6 aluminum.

$$A_{\text{bearing}} = \frac{\pi}{4}\left(10^2 - 6.6^2\right) = \frac{\pi}{4}(100 - 43.56) \approx 44.3 \text{ mm}^2$$



$$p = \frac{12{,}000}{44.3} \approx 271 \text{ MPa}$$

**Output**

$$p \approx 271 \text{ MPa}$$

[Unverified] This value is compared against the material's allowable bearing stress. Aluminum 6061-T6 has a yield strength around 240 to 275 MPa, so 271 MPa is at or above its yield range. A hardened washer, larger washer, or steel insert is therefore advisable to prevent embedding and preload loss.

#### Embedding (Settlement)

After tightening, microscopic surface asperities flatten under load, causing a small loss of preload called **embedding relaxation**. Typical embedding is on the order of a few micrometers per interface, but the resulting preload loss is proportionally larger for short grip lengths and stiff joints. Each interface adds loss (thread flanks, head-to-plate, plate-to-plate). [Unverified] Typical embedding values in VDI 2230 depend on surface roughness and load type; confirm from the standard.

The preload loss from embedding is approximately:

$$\Delta F_p = f_Z \cdot \frac{k_b \, k_m}{k_b + k_m}$$

where $f_Z$ is the total embedding (plastic deformation) in length units.

**Example**

Embedding $f_Z = 6\ \mu\text{m}$ ($6 \times 10^{-6}$ m), $k_b = 300$ MN/m, $k_m = 900$ MN/m (values in N/m: $3 \times 10^8$ and $9 \times 10^8$):

$$\frac{k_b\,k_m}{k_b + k_m} = \frac{3\times10^8 \times 9\times10^8}{1.2\times10^9} = 2.25 \times 10^8 \text{ N/m}$$



$$\Delta F_p = 6\times10^{-6} \times 2.25\times10^8 = 1350 \text{ N}$$

**Output**

$$\Delta F_p \approx 1.35 \text{ kN}$$

This is about 11% of a 12 kN preload, which is why a joint may be re-torqued once after initial run-in.

### Thermal Effects

When the bolt and clamped members have different coefficients of thermal expansion (for example, steel bolts in an aluminum plate), a temperature change alters preload. The change in preload from a temperature swing $\Delta T$ is approximately:

$$\Delta F = \frac{(\alpha_m - \alpha_b)\,\Delta T\,L_g}{\dfrac{1}{k_b} + \dfrac{1}{k_m}}$$

where $\alpha_m$ and $\alpha_b$ are the thermal expansion coefficients of the members and bolt. If the members expand more than the bolt (aluminum members, steel bolt) and temperature rises, preload increases; on cooling, preload falls.

**Example**

Aluminum members ($\alpha_m = 23.6\times10^{-6}$ /K) with a steel bolt ($\alpha_b = 12\times10^{-6}$ /K), grip length $L_g = 20$ mm, $\Delta T = +40$ K, $k_b = 300$ MN/m, $k_m = 900$ MN/m:

$$\Delta L_{\text{diff}} = (23.6 - 12)\times10^{-6} \times 40 \times 0.020 = 9.28\times10^{-6} \text{ m}$$



$$\Delta F = \frac{9.28\times10^{-6}}{\frac{1}{3\times10^8} + \frac{1}{9\times10^8}} = \frac{9.28\times10^{-6}}{4.44\times10^{-9}} \approx 2090 \text{ N}$$

**Output**

$$\Delta F \approx +2.1 \text{ kN (preload increase for +40 K)}$$

Cooling by the same amount reduces preload by a similar amount, which could jeopardize slip resistance in cold environments.

### Preventing Loosening

Loosening arises from **self-loosening** (transverse vibration causing micro-slip) and **preload loss** (embedding, relaxation, creep). Countermeasures, ranked by effectiveness (generally):

1. **Adequate preload and stiff joint design**: the primary defense. A well-preloaded joint that does not slip does not self-loosen.
2. **Thread-locking adhesives** (anaerobic compounds): fill thread clearance and resist rotation. Follow the cure time and temperature limits. Confirm compatibility with the torque specification because lubricating properties change $K$.
3. **Prevailing-torque fasteners** (nylon insert, deformed thread): provide running friction that resists back-off.
4. **Wedge-locking washers** (paired cam washers): resist loosening by making the joint gain tension on rotation. [Unverified] Effectiveness of various washer types is debated; verify with the application's vibration profile.
5. **Mechanical locking** (safety wire, tab washers, castle nuts with cotter pins): positive prevention, not always practical in robotics.
6. **Witness marks (torque stripe)**: do not prevent loosening but make it visible during inspection.

Split lock washers and simple flat washers alone are generally not considered effective loosening preventers. [Inference] This reflects common guidance in fastener engineering literature but should be confirmed for the specific application.

### Threaded Hole Design in Tool Plates

- **Thread engagement length** should be at least about 1.0 to 1.5 times the bolt diameter in steel, and longer (often 1.5 to 2.0 times) in aluminum, so that the thread strips after the bolt yields rather than before. [Inference] These are common design rules of thumb; verify using thread-stripping calculations.
- **Threaded inserts** (helical coils or solid inserts) are recommended in aluminum plates that see repeated assembly, and they reduce thread wear and stripping.
- **Blind hole depth**: leave room for chips and bolt runout to avoid bottoming out before the head seats.
- **Edge distance**: keep hole centers at least about 1.5 to 2.0 bolt diameters from the plate edge to avoid tear-out. [Inference] Verify per material.
- **Counterbore depth**: provide enough for the head to sit below the mating face where interference is a risk, and enough bearing area for the head to seat flat on a machined surface.

### Bolt Pattern Layout for Robot Tool Joints

```mermaid
flowchart TD
    A[Define loads<br/>Fz, Fxy, Mb, Mz, cycles] --> B[Choose pattern<br/>PCD, bolt count, size]
    B --> C[Select fastener<br/>size and property class]
    C --> D[Set preload target<br/>from proof load and tightening method]
    D --> E[Check separation and slip<br/>using minimum preload]
    E --> F[Check bolt stress and fatigue<br/>using maximum preload]
    F --> G[Check bearing and thread stripping]
    G --> H{All checks pass?}
    H -- No --> B
    H -- Yes --> I[Specify torque, lubrication,<br/>sequence, and locking method]
```

Layout principles:

- Distribute bolts **symmetrically on the pitch circle**, and use as large a PCD as practical, since bending capacity scales with the lever arm $R$.
- Prefer **more, smaller bolts** for even clamping and moment resistance over fewer, larger bolts, subject to space constraints.
- Keep the bolt pattern **consistent with the robot flange standard** so that adapter plates mate to the robot's fixed threaded holes.
- Do not let bolt holes intersect dowel holes, pass-through bores, or thin webs.

### Assembly Procedure

1. **Verify parts**: confirm the fastener grade, length, and count. Check thread condition.
2. **Clean** threads and bearing surfaces. Contamination changes friction and thus preload.
3. **Apply the specified lubricant or thread-locker** consistently. The specified torque assumes a specific friction state.
4. **Engage locating features** (pilot and dowel) and ensure the mounting face is seated.
5. **Hand-start all fasteners** to avoid cross-threading.
6. **Tighten in a star (cross) pattern** in stages, for example 30%, 60%, and 100% of the final torque, so the plate seats evenly.
7. **Perform a final pass** at full torque in circular order to equalize.
8. **Apply witness marks** across the fastener and plate.
9. **Re-check torque** after an initial run-in period if the design calls for it, since embedding causes initial relaxation.
10. **Record** the torque value, tool calibration date, and operator for traceability.

**Key Points**

- Use a **calibrated torque wrench** and follow the manufacturer's torque specification for the robot-side threaded holes.
- Do not exceed the robot manufacturer's specified fastener length. Over-long bolts can bottom out or damage the wrist.
- Do not reuse single-use locking fasteners or fasteners that have been tightened into yield.

### Worked Design Example

**Requirement**: Bolt an adapter plate to an `ISO 9409-1-50-4-M6` flange. The tool mass is 6 kg with a combined CoG 0.15 m from the flange face. Peak flange-frame loads for design (inertial plus gravity, assumed for illustration): axial tension $F_z = 200$ N, transverse force $F_s = 300$ N, bending moment $M_b = 30$ N·m, and torque $M_z = 20$ N·m. Required safety factor against slip: $S_f = 2$. Fasteners: M6 class 12.9 SHCS, dry, torque wrench ($\alpha_A = 1.6$).

**Step 1: Bolt data.**

$A_t = 20.1$ mm², $n = 4$, $R = 0.025$ m. Using $S_p = 970$ MPa for class 12.9 (illustrative; confirm against the standard), proof load:

$$F_{\text{proof}} = 970 \times 20.1 \approx 19{,}500 \text{ N}$$

**Step 2: Design preload (reusable joint, $\alpha = 0.75$).**

Target maximum preload:

$$F_{p,\max} \approx 0.75 \times 19{,}500 = 14{,}600 \text{ N}$$

Minimum preload with $\alpha_A = 1.6$:

$$F_{p,\min} = \frac{14{,}600}{1.6} \approx 9{,}130 \text{ N}$$

**Step 3: Tightening torque (nut factor $K = 0.20$, dry).**

Torque aimed at the mean preload (about 11.9 kN):

$$T = 0.20 \times 0.006 \times 11{,}900 \approx 14.3 \text{ N·m}$$

**Step 4: Worst-bolt external tension.**

$$P_{\max} \approx \frac{200}{4} + \frac{2 \times 30}{4 \times 0.025} = 50 + 600 = 650 \text{ N}$$

**Step 5: Remaining clamp force** (with $C = 0.25$, minimum preload):

$$F_m = 9130 - 0.75 \times 650 \approx 8{,}640 \text{ N}$$

The joint stays closed because $F_m > 0$, and the separation load $P_0 = 9130 / 0.75 \approx 12{,}200$ N far exceeds 650 N.

**Step 6: Slip check** (total clamp, $\mu_s = 0.15$).

Total clamp (conservatively, taking the reduced clamp on every bolt):

$$F_{\text{clamp,total}} = 4 \times 8640 = 34{,}560 \text{ N}$$

Transverse slip requirement:

$$\mu_s F_{\text{clamp,total}} = 0.15 \times 34{,}560 = 5{,}184 \text{ N} \ge 2 \times 300 = 600 \text{ N} \quad \checkmark$$

Combined torque and transverse slip. The friction resultant load must cover both the transverse force and the torque. A conservative check treats the torque as an equivalent tangential force at the bolt circle: $F_t = M_z / r_{\text{eff}} = 20 / 0.025 = 800$ N. The vector sum with the transverse force (worst-case aligned) is 1,100 N:

$$2 \times 1{,}100 = 2{,}200 \text{ N} \le 5{,}184 \text{ N} \quad \checkmark$$

**Step 7: Bolt stress.**

Maximum bolt force under load:

$$F_{b,\max} = F_{p,\max} + C\,P_{\max} = 14{,}600 + 0.25 \times 650 \approx 14{,}760 \text{ N}$$



$$\sigma_b = \frac{14{,}760}{20.1} \approx 734 \text{ MPa}$$

This is below the assumed proof strength of 970 MPa. [Unverified] Combined tension and torsion during tightening will raise the peak equivalent stress and must be checked using the method's torsion factor.

**Step 8: Bearing stress on aluminum** (head diameter 10 mm, hole 6.6 mm, area 44.3 mm²):

$$p = \frac{14{,}600}{44.3} \approx 330 \text{ MPa}$$

This exceeds the yield range of 6061-T6 aluminum, so use hardened washers or steel inserts under the head, or choose a higher-strength or steel adapter plate.

**Output**

| Check | Result | Status |
| --- | --- | --- |
| Tightening torque (target) | ≈ 14.3 N·m | Specify with dry, cleaned threads |
| Separation | $P_{\max} = 650$ N vs. $P_0 \approx 12{,}200$ N | Pass |
| Slip (transverse plus torque, $S_f = 2$) | Capacity 5.2 kN vs. required 2.2 kN | Pass |
| Bolt static stress | ≈ 734 MPa vs. 970 MPa proof | Pass, verify tightening torsion |
| Bearing on aluminum | ≈ 330 MPa, above yield range | Fail as drawn; add washers or inserts |
| Fatigue | Not evaluated here | Required for cyclic duty |

The exercise shows how one check (bearing) can fail even when the others pass, so all checks must be evaluated. [Inference] For a 4-bolt M6 joint at 14.6 kN, some robot manufacturers specify lower torque values and lower-strength or specific fasteners for their flanges; always use the robot manual's specification for the robot-side fasteners.

### Calculation Script

**Example: Bolted joint checker (Python)**

```python
import math

def stress_area_metric(d, pitch):
    """Tensile stress area of an ISO metric thread (mm^2)."""
    return math.pi / 4.0 * (d - 0.9382 * pitch) ** 2

def preload_from_torque(T_nm, d_m, K):
    """Preload (N) from tightening torque using T = K*d*F."""
    return T_nm / (K * d_m)

def joint_constant(kb, km):
    return kb / (kb + km)

def bolt_and_clamp_forces(Fp, C, P):
    Fb = Fp + C * P
    Fm = Fp - (1.0 - C) * P
    return Fb, Fm

def worst_bolt_tension(Fz, Mb, n, R):
    """Simplified worst-bolt external tension for a circular pattern."""
    return Fz / n + 2.0 * Mb / (n * R)

def slip_safety_factor(mu, Fm_per_bolt, n, F_required):
    return mu * Fm_per_bolt * n / F_required

# --- Inputs (illustrative) ---
d = 6.0            # mm
pitch = 1.0        # mm
Sp = 970.0         # MPa, illustrative proof strength (class 12.9)
alpha = 0.75       # reusable joint utilization
alphaA = 1.6       # tightening factor
K = 0.20
n, R = 4, 0.025    # bolts, bolt circle radius (m)
kb, km = 300e6, 900e6  # N/m
mu = 0.15
Fz, Fs, Mb, Mz = 200.0, 300.0, 30.0, 20.0

At = stress_area_metric(d, pitch)
F_proof = Sp * At
Fp_max = alpha * F_proof
Fp_min = Fp_max / alphaA
Fp_mean = 0.5 * (Fp_max + Fp_min)
T = K * (d / 1000.0) * Fp_mean

C = joint_constant(kb, km)
P = worst_bolt_tension(Fz, Mb, n, R)
Fb, Fm = bolt_and_clamp_forces(Fp_min, C, P)

F_t = Mz / R                 # tangential force equivalent of torque
F_req = Fs + F_t             # conservative aligned worst case
S_slip = slip_safety_factor(mu, Fm, n, F_req)

print(f"At = {At:.2f} mm^2")
print(f"Proof load = {F_proof:.0f} N")
print(f"Fp_max = {Fp_max:.0f} N, Fp_min = {Fp_min:.0f} N")
print(f"Target torque = {T:.1f} N*m")
print(f"C = {C:.2f}, P_max = {P:.0f} N")
print(f"Bolt load (max preload case) = {Fp_max + C*P:.0f} N")
print(f"Clamp per bolt (min preload case) = {Fm:.0f} N")
print(f"Slip safety factor = {S_slip:.2f}")
```

**Output**

Running the script with the inputs above prints values consistent with the hand calculation (stress area about 20.1 mm², target torque about 14 N·m, joint constant 0.25, worst-bolt tension 650 N, slip safety factor above 2). [Unverified] Small differences from the hand-rounded numbers appear because the script does not round intermediate values, so run it to obtain the exact printed figures.

### Common Failure Modes

| Failure Mode | Typical Cause | Mitigation |
| --- | --- | --- |
| Bolt loosening | Insufficient preload, vibration, embedding, no locking | Correct torque, re-torque after run-in, thread-locker |
| Bolt fatigue fracture | Low preload with cyclic loading, high $C$, stress concentration | Raise preload, stiffen joint, use rolled threads, larger fillet |
| Thread stripping | Short engagement, soft plate material | Longer engagement, inserts |
| Head embedding or plate crushing | Bearing stress above material limit | Hardened washers, larger heads, steel inserts |
| Joint slip and fretting | Low clamp force, low friction, overload | Higher preload, better surface, added dowels |
| Over-tightening (bolt yield) | Torque scatter, low friction, wrong lubricant assumption | Control lubrication, use torque-plus-angle |
| Galling | Stainless-on-stainless threads | Anti-seize, different materials |
| Hydrogen embrittlement | High-strength fasteners with plating or corrosive exposure | Proper coating process, suitable class |
| Corrosion | Dissimilar metals, moisture | Coatings, isolation, compatible materials |

**Conclusion**

Bolted connection design centers on controlling preload and understanding how it interacts with joint stiffness, external loads, and friction. The core calculations are the stress area and proof load, the preload target from a utilization factor, the torque-to-preload relationship through the nut factor, the load-sharing constant $C$, the separation and slip checks using minimum preload, and the stress, fatigue, and bearing checks using maximum preload. Because torque control is inherently scattered, robust designs specify lubrication state, tightening sequence, and verification, and they treat method-specific design procedures such as VDI 2230 as the authority for critical joints.

**Related Topics**

- VDI 2230 systematic calculation of highly stressed bolted joints
- Thread-locking methods and anti-loosening devices
- Torque-angle and yield-controlled tightening
- Threaded inserts and thread stripping analysis
- Fatigue analysis of threaded fasteners (Goodman and Gerber relations)
- Friction coefficients and surface treatments for clamped joints
- Locating pins, dowels, and repeatable mounting
- ISO 9409-1 mounting flange standards
- Adapter plate design and alignment features
- Finite element modeling of bolted joints