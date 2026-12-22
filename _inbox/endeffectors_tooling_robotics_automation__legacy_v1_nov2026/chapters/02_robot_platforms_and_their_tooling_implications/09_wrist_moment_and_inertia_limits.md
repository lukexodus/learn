## Wrist Moment and Inertia Limits

### Overview

A robot's **wrist** is the group of last axes (typically J4, J5, and J6 on a 6-axis articulated arm) that orient the end effector. Because the tool hangs beyond these axes, each wrist axis has two separate load limits:

- **Allowable load moment** (N·m): the maximum static gravity torque the wrist axis may carry, $M = m\,g\,L$.
- **Allowable load inertia** (kg·m²): the maximum rotational inertia of everything beyond the axis, which governs how quickly the axis can accelerate the load.

A *payload rating* is the headline mass the robot can carry, measured at a reference center of gravity (CoG). The *flange* is the mechanical interface where the tool bolts on, commonly dimensioned per ISO 9409-1. A tool that passes the payload mass check can still exceed a wrist moment or inertia limit, because moment grows linearly with lever arm and inertia grows with its square.

**Key Points**

- Wrist moment and inertia limits are published **per axis** and are independent of the mass rating. All three must be satisfied.
- Moment scales as $m\,L$ and inertia as $m\,L^2$, so long or offset tools usually hit the inertia limit first.
- The wrist axes sit **behind** the flange plane, so the true lever arm is longer than the flange-to-CoG distance.
- Exceeding the moment limit mostly threatens structural and bearing life. Exceeding the inertia limit mostly degrades dynamic performance and servo stability.
- Reference conventions (about the wrist axis, flange, or CoG) and units differ between vendors. Always confirm them before comparing your numbers with a data sheet.
- Controller payload data (mass, CoG, inertia) must match the real tool for gravity compensation, path accuracy, and collision detection to behave correctly.

### Terminology

| Term | Meaning |
| --- | --- |
| **Wrist center** | The point where the wrist axes intersect (for a spherical wrist). Moment arms for J4 and J5 are measured from here. |
| **Flange offset $d$** | Distance from the wrist center back to the flange plane. Often on the order of 80 to 150 mm, depending on the model. |
| **Load CoG** | Composite center of mass of everything beyond the flange, in flange coordinates $(x,y,z)$. |
| **Static load moment** | Gravity torque about a wrist axis, $M = m\,g\,L_\perp$. |
| **Load inertia** | Resistance to angular acceleration about a wrist axis, in kg·m². |
| **Product of inertia** | Off-diagonal tensor terms ($I_{xy}$, $I_{xz}$, $I_{yz}$) that describe asymmetry and produce unbalance effects when the load spins. |
| **Derating** | Lowering acceleration, speed, or allowed mass because a load or posture is outside the reference case. |

### Wrist Architecture and Load Paths

| Platform | Wrist axes that carry tool loads | What typically limits the tool |
| --- | --- | --- |
| **6-axis articulated** | J4 (forearm roll), J5 (wrist bend), J6 (flange roll) | J5 moment and inertia for long tools. J6 inertia for tools with large lateral offset. |
| **Collaborative robot** | Wrist joints with joint torque sensing | Published payload versus CoG offset, with controller payload settings feeding force estimation. Moment and inertia tables may not be published. |
| **SCARA** | Rotation of the vertical spline axis (J4) and the Z-axis | Inertia about the vertical axis, often with acceleration derating tables. Eccentric load moment on the spline. |
| **Delta / parallel** | Optional rotation axis through a central telescopic shaft | Inertia about the rotation axis and shaft bending from offset loads. |
| **Cartesian / gantry with wrist** | A/B/C rotary axes, plus carriage moments $M_x$, $M_y$, $M_z$ | Rotary axis inertia and carriage overturning moments. |
| **Mobile manipulator** | Arm wrist as above | Wrist limits as above, plus platform tip-over limits that depend on arm extension. |

### Physical Origin of the Limits

| Limit | What it protects | Consequence of exceeding it |
| --- | --- | --- |
| **Static moment** | Wrist reducer and output bearings (allowable moment, tilting capacity), housing structure | Accelerated bearing and gear wear, fretting, loss of accuracy, structural damage. |
| **Inertia** | Servo response and motor torque margin for acceleration and deceleration | Overload alarms, reduced acceleration, vibration, overshoot, longer cycle time. |
| **Combined (gravity + dynamic)** | Peak motor and reducer torque, thermal limits | Overheating, protective stops, shortened service life. |
| **Resonance margin** | Servo stability | Lower first natural frequency and ringing, since $f_n = \frac{1}{2\pi}\sqrt{k/J}$ falls as inertia $J$ rises. |

Exact limit mechanisms are manufacturer-specific, so use the table as a general model.

### Static Moment Limit

#### Principle

Gravity acts at the composite CoG. The worst-case static moment about a wrist axis occurs when that axis is horizontal and the CoG lever arm is horizontal. The lever arm $L_\perp$ is the perpendicular distance from the axis to the CoG:

$$M = m\,g\,L_\perp$$

For an axis through point $\vec{p}$ with unit direction $\hat{u}$, and composite CoG $\vec{c}$:

$$\vec{r} = \vec{c} - \vec{p}, \qquad \vec{r}_\perp = \vec{r} - (\vec{r}\cdot\hat{u})\,\hat{u}, \qquad L_\perp = \lVert \vec{r}_\perp \rVert$$

The composite mass and CoG of $n$ components:

$$m = \sum_{i=1}^{n} m_i, \qquad \vec{c} = \frac{\sum_i m_i\,\vec{r}_i}{m}$$

#### Geometry of the Worst Case

The following illustration shows the case for J5 with the tool axis horizontal, where J4 and J6 are collinear.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="Arial, Helvetica, sans-serif">
<rect width="640" height="300" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Worst-Case Static Moment About J5 (svg_diagram)</text>
<line x1="20" y1="140" x2="540" y2="140" stroke="#777777" stroke-width="1.2" stroke-dasharray="8,3,2,3" />
<rect x="40" y="125" width="170" height="30" fill="#cfcfcf" stroke="#444444" stroke-width="1.5" />
<text x="125" y="144" text-anchor="middle" font-size="10" fill="#111111">Forearm</text>
<circle cx="230" cy="140" r="26" fill="#e3e3e3" stroke="#444444" stroke-width="1.5" />
<circle cx="230" cy="140" r="9" fill="#ffffff" stroke="#111111" stroke-width="2" />
<circle cx="230" cy="140" r="3" fill="#111111" />
<line x1="230" y1="76" x2="230" y2="113" stroke="#777777" stroke-width="1" />
<text x="230" y="70" text-anchor="middle" font-size="11" fill="#111111">Wrist center / J5 axis (perpendicular to page)</text>
<line x1="310" y1="108" x2="310" y2="172" stroke="#111111" stroke-width="3" />
<line x1="310" y1="172" x2="310" y2="238" stroke="#777777" stroke-width="1" stroke-dasharray="3,3" />
<text x="310" y="252" text-anchor="middle" font-size="11" fill="#111111">Flange plane (z = 0)</text>
<rect x="310" y="126" width="24" height="28" fill="#e8d9b5" stroke="#444444" stroke-width="1.5" />
<rect x="334" y="116" width="76" height="48" fill="#b9d3ee" stroke="#444444" stroke-width="1.5" />
<text x="372" y="144" text-anchor="middle" font-size="10" fill="#111111">Gripper</text>
<rect x="410" y="119" width="52" height="6" fill="#9db7d1" stroke="#444444" stroke-width="1" />
<rect x="410" y="155" width="52" height="6" fill="#9db7d1" stroke="#444444" stroke-width="1" />
<rect x="456" y="128" width="24" height="24" fill="#e6b0a0" stroke="#444444" stroke-width="1.5" />
<text x="468" y="112" text-anchor="middle" font-size="10" fill="#111111">Part</text>
<line x1="230" y1="105" x2="310" y2="105" stroke="#2a4f9a" stroke-width="1.5" />
<line x1="230" y1="99" x2="230" y2="111" stroke="#2a4f9a" stroke-width="1.5" />
<line x1="310" y1="99" x2="310" y2="111" stroke="#2a4f9a" stroke-width="1.5" />
<text x="270" y="97" text-anchor="middle" font-size="11" fill="#2a4f9a">d = 100 mm (assumed)</text>
<line x1="230" y1="140" x2="230" y2="185" stroke="#2a7a2a" stroke-width="1" stroke-dasharray="4,3" />
<line x1="230" y1="185" x2="426" y2="185" stroke="#2a7a2a" stroke-width="1.5" />
<line x1="230" y1="179" x2="230" y2="191" stroke="#2a7a2a" stroke-width="1.5" />
<line x1="426" y1="179" x2="426" y2="191" stroke="#2a7a2a" stroke-width="1.5" />
<text x="328" y="177" text-anchor="middle" font-size="11" fill="#2a7a2a">L = 245 mm (lever arm to CoG)</text>
<circle cx="426" cy="140" r="6" fill="#c02020" stroke="#ffffff" stroke-width="1.5" />
<line x1="428" y1="134" x2="440" y2="106" stroke="#c02020" stroke-width="1" />
<text x="442" y="102" font-size="11" fill="#c02020">Composite CoG</text>
<line x1="426" y1="147" x2="426" y2="208" stroke="#c02020" stroke-width="2" />
<polygon points="420,206 432,206 426,218" fill="#c02020" />
<text x="436" y="216" font-size="11" fill="#c02020">m·g</text>
<text x="40" y="205" font-size="11" fill="#555555">J4 / J6 axis (collinear at J5 = 0°)</text>
<text x="320" y="280" text-anchor="middle" font-size="12" fill="#111111">Worst-case static moment about J5: M = m·g·L</text>
<text x="320" y="294" text-anchor="middle" font-size="10" fill="#555555">Illustrative geometry, drawn at about 0.8 px per mm. Not vendor data.</text>
</svg>

**Key observation:** the lever arm is measured from the **wrist center**, not the flange. The flange offset $d$ adds to the flange-to-CoG distance $z_{cg}$:

$$L_{J5} \approx \sqrt{x_{cg}^2 + (z_{cg} + d)^2}$$

#### J6 Moment

About the flange roll axis (J6), the gravity moment arises only from lateral CoG offset (when the tool axis is horizontal):

$$M_6 = m\,g\,\sqrt{x_{cg}^2 + y_{cg}^2}$$

J6 moment limits are therefore rarely an issue for symmetric tools and become relevant for tools with a strongly offset CoG, such as side-mounted grippers or dual-gripper heads.

### Inertia Limit

#### Principle

The inertia of a rigid body about an axis through point $\vec{p}$ with direction $\hat{u}$ follows from the inertia tensor about $\vec{p}$:

$$I_u = \hat{u}^{T}\,\mathbf{I}_p\,\hat{u}$$

For a point-mass model of $n$ components, with $\vec{r}_i$ measured from $\vec{p}$:

$$\mathbf{I}_p = \sum_{i=1}^{n} m_i\left(\lVert\vec{r}_i\rVert^{2}\,\mathbf{E} - \vec{r}_i\,\vec{r}_i^{T}\right)$$

where $\mathbf{E}$ is the identity matrix. Real components also have their own inertia about their own CoG, which should be added from CAD data.

The **parallel-axis theorem** transfers inertia from the composite CoG to a wrist axis a perpendicular distance $L_\perp$ away:

$$I_{axis} = I_{cg} + m\,L_\perp^{2}$$

For tools hanging far from the wrist, the transfer term $m\,L_\perp^2$ dominates. The worked example below shows it supplying about 94 percent of the J5 inertia.

#### Product of Inertia and Unbalance

When a load with a non-zero product of inertia rotates about an axis (for example J6 spinning at angular speed $\omega$), it produces a rotating bearing load. For a CoG offset $r_{cg\perp}$ from the rotation axis, the lateral force is:

$$F = m\,\omega^{2}\,r_{cg\perp}$$

For example, a 6.45 kg tool with a 13.2 mm lateral CoG offset spinning at $\omega = 2\pi$ rad/s (one revolution per second) gives about 3.4 N. This is small at that speed, but it scales with $\omega^2$ and is a reason to keep the CoG close to the J6 axis on fast-spinning tools.

### Why Inertia Scales Faster Than Moment

Consider a point mass $m$ at distance $L$ from the J5 axis:

$$M = m\,g\,L \quad (\text{linear in } L), \qquad J = m\,L^{2} \quad (\text{quadratic in } L)$$

For a 5 kg point mass against illustrative limits of 20 N·m and 0.45 kg·m²:

| $L$ (mm) | $M$ (N·m) | $J$ (kg·m²) | % of moment limit | % of inertia limit |
| --- | --- | --- | --- | --- |
| 100 | 4.91 | 0.05 | 24.5 | 11.1 |
| 200 | 9.81 | 0.20 | 49.1 | 44.4 |
| 300 | 14.72 | 0.45 | 73.6 | 100.0 |
| 400 | 19.62 | 0.80 | 98.1 | 177.8 |
| 500 | 24.53 | 1.25 | 122.6 | 277.8 |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" font-family="Arial, Helvetica, sans-serif">
<rect width="640" height="400" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Limit Utilization vs. Tool Length (svg_diagram)</text>
<rect x="70" y="40" width="500" height="130" fill="#fbe9e9" />
<g stroke="#dddddd" stroke-width="1">
<line x1="70" y1="235" x2="570" y2="235" />
<line x1="70" y1="105" x2="570" y2="105" />
<line x1="170" y1="40" x2="170" y2="300" />
<line x1="270" y1="40" x2="270" y2="300" />
<line x1="370" y1="40" x2="370" y2="300" />
<line x1="470" y1="40" x2="470" y2="300" />
<line x1="570" y1="40" x2="570" y2="300" />
</g>
<line x1="70" y1="170" x2="570" y2="170" stroke="#a02020" stroke-width="1.5" stroke-dasharray="6,4" />
<polyline points="70,300 570,140.6" fill="none" stroke="#2a4f9a" stroke-width="3" />
<polyline points="70,300 170,285.6 270,242.2 320,209.7 370,170 420,123.1 470,68.9 494.3,40" fill="none" stroke="#c02020" stroke-width="3" />
<line x1="70" y1="300" x2="570" y2="300" stroke="#111111" stroke-width="2" />
<line x1="70" y1="40" x2="70" y2="300" stroke="#111111" stroke-width="2" />
<g font-size="11" fill="#111111" text-anchor="middle">
<text x="70" y="316">0</text>
<text x="170" y="316">100</text>
<text x="270" y="316">200</text>
<text x="370" y="316">300</text>
<text x="470" y="316">400</text>
<text x="570" y="316">500</text>
</g>
<g font-size="11" fill="#111111" text-anchor="end">
<text x="63" y="304">0</text>
<text x="63" y="239">50</text>
<text x="63" y="174">100</text>
<text x="63" y="109">150</text>
<text x="63" y="44">200</text>
</g>
<text x="320" y="340" text-anchor="middle" font-size="12" fill="#111111">Distance of 5 kg point mass from J5 axis, L (mm)</text>
<text x="20" y="170" text-anchor="middle" font-size="12" fill="#111111" transform="rotate(-90 20 170)">Utilization of limit (%)</text>
<line x1="85" y1="58" x2="115" y2="58" stroke="#2a4f9a" stroke-width="3" />
<text x="122" y="62" font-size="11" fill="#111111">Moment M = m·g·L (linear)</text>
<line x1="85" y1="78" x2="115" y2="78" stroke="#c02020" stroke-width="3" />
<text x="122" y="82" font-size="11" fill="#111111">Inertia J = m·L² (quadratic)</text>
<text x="566" y="56" text-anchor="end" font-size="11" fill="#a02020">Above 100% of limit</text>
<circle cx="370" cy="170" r="5" fill="#c02020" stroke="#ffffff" stroke-width="1.5" />
<text x="362" y="158" text-anchor="end" font-size="11" fill="#111111">Inertia reaches 100% at 300 mm</text>
<circle cx="477.7" cy="170" r="5" fill="#2a4f9a" stroke="#ffffff" stroke-width="1.5" />
<line x1="480" y1="175" x2="500" y2="196" stroke="#2a4f9a" stroke-width="1" />
<text x="568" y="208" text-anchor="end" font-size="11" fill="#111111">Moment reaches</text>
<text x="568" y="222" text-anchor="end" font-size="11" fill="#111111">100% at about 408 mm</text>
<circle cx="290.7" cy="229.9" r="5" fill="#555555" stroke="#ffffff" stroke-width="1.5" />
<line x1="290.7" y1="235" x2="300" y2="248" stroke="#555555" stroke-width="1" />
<text x="302" y="260" font-size="11" fill="#111111">Crossover at about 221 mm</text>
<text x="320" y="372" text-anchor="middle" font-size="10" fill="#555555">Illustrative limits: M = 20 N·m, J = 0.45 kg·m². Not vendor data.</text>
</svg>

Below the crossover (about 221 mm in this example), the moment limit is closer to being reached. Above it, inertia dominates. Because the quadratic curve rises steeply, doubling the effective tool length quadruples the inertia but only doubles the moment.

### Dynamic Loading and Derating

Total demand at a wrist joint is the sum of gravity and inertial torque:

$$\tau_{joint} \approx M_g + I_{total}\,\alpha + \tau_{f}$$

where $M_g$ is gravity torque, $\alpha$ is angular acceleration, and $\tau_f$ is friction. The maximum achievable acceleration is:

$$\alpha_{max} \approx \frac{\tau_{avail} - M_g - \tau_f}{I_{arm,eff} + I_{load}}$$

Here $I_{arm,eff}$ is the effective inertia of the moving wrist parts and $I_{load}$ is the tool inertia. Reducing either the gravity moment or the inertia raises the achievable acceleration.

**Illustrative derating example** (torque and arm inertia values are assumed, not vendor data): take $\tau_{avail} = 35$ N·m, $I_{arm,eff} = 0.10$ kg·m², friction neglected.

| Tool | $M_g$ (N·m) | $I_{load}$ (kg·m²) | $\alpha_{max}$ (rad/s²) |
| --- | --- | --- | --- |
| Original tool from the worked example below | 15.5 | 0.414 | $\frac{35-15.5}{0.10+0.414} \approx 38$ |
| Optimized tool from the worked example below | 14.1 | 0.340 | $\frac{35-14.1}{0.10+0.340} \approx 48$ |

A reduction of roughly 18 percent in load inertia (together with a modest moment reduction) yields about 25 percent higher achievable acceleration in this model. [Inference: real controllers use detailed dynamic models and per-axis limits, so treat this as a sensitivity illustration, not a prediction.]

**Resonance effect:** the first torsional natural frequency scales as $f_n \propto J^{-1/2}$. Cutting inertia by about 18 percent raises $f_n$ by roughly 10 percent, since $\sqrt{0.414/0.340} \approx 1.10$. [Inference: the actual stiffness of the wrist and reducer is model-specific.]

### Reading Data Sheets

#### Conventions to Confirm

| Item | Question to answer |
| --- | --- |
| **Reference point** | Is inertia stated about the wrist axis, the flange, or the load CoG? |
| **Moment definition** | Is the moment limit for gravity alone, or does it include a dynamic allowance? |
| **Axis naming** | Which physical rotation is J4, J5, J6 on this model? Axes can be named A4/A5/A6, B/C, or T. |
| **Flange offset** | Is the distance from the wrist center to the flange given? Does the published load diagram already include it? |
| **Which mass is counted** | Are limits stated for the total beyond the flange, or only for the workpiece? |
| **Posture dependence** | Are there separate limits for different mounting orientations or reach? |
| **Acceleration assumption** | At what speed or acceleration setting are the limits valid? |

#### Unit Conversions

| Quantity | Conversion |
| --- | --- |
| Torque / moment | 1 kgf·m = 9.80665 N·m. 1 lbf·ft ≈ 1.3558 N·m. 1 N·m ≈ 8.851 lbf·in. |
| Inertia | 1 lb·in² ≈ 2.926 × 10⁻⁴ kg·m². |
| Gravitational-unit inertia | 1 kgf·cm·s² ≈ 0.0981 kg·m². Some controllers and data sheets use this unit. |
| Flywheel effect | $J = GD^2/4$ when $GD^2$ is expressed in kg·m² (mass basis). Confirm the unit basis, since gravitational-unit tables differ by a factor of $g$. |

### Typical Magnitudes

The ranges below are **indicative only**. [Inference: compiled as order-of-magnitude values for common payload classes; real limits vary with vendor and model, so always use the data sheet.]

| Payload class | J4/J5 moment (N·m) | J6 moment (N·m) | J4/J5 inertia (kg·m²) | J6 inertia (kg·m²) |
| --- | --- | --- | --- | --- |
| 5 to 7 kg | about 10 to 17 | about 3 to 9 | about 0.15 to 0.5 | about 0.03 to 0.15 |
| 10 kg | about 20 to 30 | about 10 to 12 | about 0.4 to 0.7 | about 0.1 to 0.2 |
| 20 kg | about 40 to 50 | about 20 to 25 | about 1.0 to 1.5 | about 0.3 to 0.5 |

A common pattern is that J6 limits are roughly 40 to 50 percent of the J4/J5 moment limits and about 25 to 35 percent of the J4/J5 inertia limits. [Inference: this pattern is observed across typical product ranges but is not universal.]

### Checking a Tool Against Wrist Limits

```mermaid
flowchart TD
    A["Collect component masses, CoG positions and own inertias"] --> B["Compute composite mass and CoG in flange frame"]
    B --> C["Locate wrist center: flange offset d behind flange plane"]
    C --> D["Compute lever arm L-perp for J4, J5, J6"]
    D --> E["Static moments: M = m*g*L-perp per axis"]
    D --> F["Inertia per axis: parallel-axis transfer plus own inertia"]
    E --> G{"Each M within limit with margin?"}
    F --> H{"Each I within limit with margin?"}
    G -- No --> M["Mitigate: shorten, lighten, offset, counterbalance, change robot"]
    H -- No --> M
    G -- Yes --> I["Add process forces and dynamic torque estimate"]
    H -- Yes --> I
    I --> J{"Combined demand acceptable at target acceleration?"}
    J -- No --> M
    J -- Yes --> K["Enter mass, CoG, inertia in controller: empty and loaded sets"]
    K --> L["Verify by weighing, identification routine and test motions"]
    M --> A
```

### Worked Example: Validating a Multi-Component Tool

#### Scenario

A 10 kg-class robot (illustrative limits, not any specific product) carries a gripper with a side-mounted camera, holding a 2.5 kg workpiece.

**Assumed robot limits (illustrative)**

| Limit | Value |
| --- | --- |
| Rated payload | 10.0 kg |
| Allowable moment, J4 and J5 | 20 N·m |
| Allowable moment, J6 | 8 N·m |
| Allowable inertia, J4 and J5 | 0.45 kg·m² |
| Allowable inertia, J6 | 0.10 kg·m² |
| Wrist center behind flange | 100 mm (assumed) |
| Design margin | 80 percent of each limit (common practice, not a standard requirement) |

**Tool components** (flange frame, $z$ along the tool axis, J4 axis along $x$, J5 axis along $y$)

| Item | Mass (kg) | $x$ (mm) | $y$ (mm) | $z$ (mm) |
| --- | --- | --- | --- | --- |
| Adapter and changer | 0.80 | 0 | 0 | 30 |
| Gripper body | 2.40 | 0 | 0 | 120 |
| Fingers (pair) | 0.30 | 0 | 0 | 190 |
| Camera and bracket | 0.45 | 0 | 90 | 90 |
| Workpiece | 2.50 | 30 | 0 | 210 |

#### Hand Calculation

Total mass and composite CoG:

$$m = 0.80 + 2.40 + 0.30 + 0.45 + 2.50 = 6.45\ \text{kg}$$



$$x_{cg} = \frac{2.50(30)}{6.45} \approx 11.6\ \text{mm}, \quad y_{cg} = \frac{0.45(90)}{6.45} \approx 6.3\ \text{mm}, \quad z_{cg} = \frac{934.5}{6.45} \approx 144.9\ \text{mm}$$

Static moments, using $m\,g = 6.45 \times 9.81 = 63.27$ N:

$$L_{J5} = \sqrt{11.6^2 + 244.9^2} \approx 245.2\ \text{mm}, \quad M_5 \approx 63.27 \times 0.2452 \approx 15.51\ \text{N·m}$$



$$M_4 \approx 15.50\ \text{N·m}, \qquad M_6 = 63.27 \times 0.01322 \approx 0.84\ \text{N·m}$$

Inertia about J5 (point-mass model):

$$I_5 = \sum m_i\left[x_i^2 + (z_i + 0.100)^2\right] \approx 0.4137\ \text{kg·m}^2$$

Cross-check with the parallel-axis theorem: the tensor about the CoG gives $I_{yy,cg} \approx 0.0260$ kg·m², and the transfer term is $m\,L_{J5}^2 = 6.45 \times 0.2452^2 \approx 0.3877$ kg·m². Their sum is $0.4137$ kg·m², so the transfer term supplies about 94 percent of the inertia.

#### Python Verification Script

The script uses a general axis formulation and a point-mass model. Component self-inertias from CAD should be added for a real design.

```python
import numpy as np

G = 9.81
D_WRIST = 0.100  # wrist center (J4/J5 intersection) to flange plane, m (assumed)

# Illustrative limits for a 10 kg-class robot (not vendor data)
LIMITS = {"mass": 10.0, "M4": 20.0, "M5": 20.0, "M6": 8.0,
          "I4": 0.45, "I5": 0.45, "I6": 0.10}

# name, mass (kg), CoG in flange frame (m); z points along the tool axis away from the flange
PARTS = [
    ("Adapter + changer", 0.80, np.array([0.000, 0.000, 0.030])),
    ("Gripper body",      2.40, np.array([0.000, 0.000, 0.120])),
    ("Fingers",           0.30, np.array([0.000, 0.000, 0.190])),
    ("Camera + bracket",  0.45, np.array([0.000, 0.090, 0.090])),
    ("Workpiece",         2.50, np.array([0.030, 0.000, 0.210])),
]

WRIST_CENTER = np.array([0.0, 0.0, -D_WRIST])
AXES = {  # axis: (point on axis, unit direction) in the flange frame
    "4": (WRIST_CENTER, np.array([1.0, 0.0, 0.0])),
    "5": (WRIST_CENTER, np.array([0.0, 1.0, 0.0])),
    "6": (np.zeros(3),  np.array([0.0, 0.0, 1.0])),
}

def composite(parts):
    m = sum(p[1] for p in parts)
    c = sum(p[1] * p[2] for p in parts) / m
    return m, c

def inertia_tensor(parts, about):
    """Point-mass inertia tensor about a point."""
    I = np.zeros((3, 3))
    for _, mi, ri in parts:
        r = ri - about
        I += mi * (np.dot(r, r) * np.eye(3) - np.outer(r, r))
    return I

def axis_inertia(parts, point, u):
    return float(u @ inertia_tensor(parts, point) @ u)

def axis_moment(m, c, point, u):
    """Worst-case static moment: axis horizontal, lever arm horizontal."""
    r = c - point
    r_perp = r - np.dot(r, u) * u
    return m * G * np.linalg.norm(r_perp)

def status(pct):
    return "PASS" if pct <= 80 else ("CAUTION" if pct <= 100 else "FAIL")

m, c = composite(PARTS)
I_cg = inertia_tensor(PARTS, c)

print(f"Total mass     : {m:.3f} kg ({100*m/LIMITS['mass']:.1f} % of {LIMITS['mass']} kg)")
print(f"Composite CoG  : x={c[0]*1e3:.2f} mm, y={c[1]*1e3:.2f} mm, z={c[2]*1e3:.2f} mm")
print(f"Tensor at CoG  : Ixx={I_cg[0,0]:.4f} Iyy={I_cg[1,1]:.4f} Izz={I_cg[2,2]:.4f} "
      f"Ixy={I_cg[0,1]:.4f} Ixz={I_cg[0,2]:.4f} Iyz={I_cg[1,2]:.4f} (kg*m^2)")

for ax, (pt, u) in AXES.items():
    M = axis_moment(m, c, pt, u)
    J = axis_inertia(PARTS, pt, u)
    pm = 100 * M / LIMITS["M" + ax]
    pj = 100 * J / LIMITS["I" + ax]
    nd = 4 if ax == "6" else 3
    print(f"J{ax}: moment {M:6.2f} N*m ({pm:5.1f} % of {LIMITS['M'+ax]:.1f}) {status(pm):<7} | "
          f"inertia {J:.{nd}f} kg*m^2 ({pj:5.1f} % of {LIMITS['I'+ax]:.2f}) {status(pj)}")
```

**Output**

Values are rounded. Exact formatting depends on the Python and NumPy version.



```
Total mass     : 6.450 kg (64.5 % of 10.0 kg)
Composite CoG  : x=11.63 mm, y=6.28 mm, z=144.88 mm
Tensor at CoG  : Ixx=0.0280 Iyy=0.0260 Izz=0.0048 Ixy=0.0005 Ixz=-0.0049 Iyz=0.0022 (kg*m^2)
J4: moment  15.50 N*m ( 77.5 % of 20.0) PASS    | inertia 0.415 kg*m^2 ( 92.2 % of 0.45) CAUTION
J5: moment  15.51 N*m ( 77.6 % of 20.0) PASS    | inertia 0.414 kg*m^2 ( 91.9 % of 0.45) CAUTION
J6: moment   0.84 N*m ( 10.5 % of 8.0) PASS    | inertia 0.0059 kg*m^2 (  5.9 % of 0.10) PASS
```

The off-diagonal terms follow the tensor convention $I_{xz} = -\sum m\,x\,z$, so their signs depend on the chosen axes and are not directly comparable between software packages.

#### Interpretation

- The **mass check passes** at about 65 percent of rated payload.
- The **moments pass** at about 78 percent on J4 and J5 and about 10 percent on J6.
- The **inertia checks on J4 and J5 are in the caution band** (about 92 percent), above the assumed 80 percent design margin but below the hard limit. The inertia limit, not mass or moment, is the binding constraint.
- **Dynamic check:** at a wrist acceleration of $\alpha = 8$ rad/s², the inertial torque is about $0.4137 \times 8 \approx 3.3$ N·m. Added to 15.5 N·m of gravity torque, the demand is roughly 18.8 N·m against a 20 N·m moment allowance. [Inference: gravity and inertial peaks do not always coincide, and manufacturer dynamic models differ, so this is a screening estimate only.]

#### Mitigation Option

Shorten the tool and move the camera closer to the wrist:

| Change | Original (mm) | Revised (mm) |
| --- | --- | --- |
| Gripper body $z$ | 120 | 100 |
| Fingers $z$ | 190 | 160 |
| Workpiece $z$ | 210 | 180 |
| Camera $(y, z)$ | (90, 90) | (70, 60) |

Recomputing with the same masses gives $I_5 \approx I_4 \approx 0.340$ kg·m² (about 75 percent of the limit) and $M_5 \approx 14.1$ N·m (about 70 percent of the limit). Both fall inside the assumed 80 percent margin without changing the robot or reducing the part mass.

### Process Forces and Combined Loads

Static payload limits do not account for forces generated by the process itself. Screwdriving, deburring, drilling, press-fitting, and contact tasks add moments at the wrist. A conservative combined check adds them to the gravity moment:

$$M_{total} = m\,g\,L_\perp + F_{p}\,l_{p}$$

where $F_p$ is the process force and $l_p$ is its lever arm about the axis. For J6, a reaction torque $T_s$ (for example from a screwdriver) adds directly:

$$M_{6,total} = m\,g\,r_{cg\perp} + T_s$$

Manufacturers commonly publish separate flange force and torque limits for processes. Check the combined load against these, not only against the payload moment tables. Summing the terms is conservative, since the peak directions do not always align.

### Entering Inertia in the Controller

Controllers use payload data for gravity compensation, trajectory planning, vibration control, and collision detection. Typical fields are mass, CoG offset, and inertia. Syntax varies by vendor and software version, so verify against the manufacturer's manual.

Universal Robots URScript, mass in kg and CoG in meters relative to the tool flange. Some software versions provide an additional inertia argument, so check the script manual for your version:

```python
set_payload(6.45, [0.0116, 0.0063, 0.1449])
```

ABB RAPID `loaddata`, with mass (kg), CoG (mm), axes-of-moment orientation as a quaternion, and inertias about the CoG (kg·m²). The example below uses an identity orientation and the diagonal terms only. This neglects the products of inertia (here $I_{xz} \approx -0.0049$ kg·m², roughly 17 percent of $I_{xx}$), so rotate to principal axes for exact data:



```
PERS loaddata ld_tool_loaded := [6.45,[11.6,6.3,144.9],[1,0,0,0],0.028,0.026,0.0048];
```

FANUC, KUKA, and Yaskawa use payload schedules or load-data structures with mass, CoG, and inertia fields. Some controllers use gravitational units such as kgf·cm·s² for inertia, so convert units before entering values.

**Practical rules**

- Create separate payload sets for the tool empty and the tool loaded, and switch them in the program when the part is grasped or released.
- Update payload data whenever the tooling changes.
- Use the controller's payload identification routine, if available, to cross-check calculated values.
- Do not round data up "to be safe" without checking the effect. Overstated payload can degrade collision sensitivity and path accuracy as much as understated payload.

### Verifying the Numbers

| Method | What it gives | Notes |
| --- | --- | --- |
| **CAD mass properties** | Mass, CoG, inertia tensor | Requires accurate material densities and complete modeling of hardware, fittings, and cables. |
| **Weighing** | Total mass | Use a scale for the empty and loaded tool. |
| **CoG balancing** | CoG location | Balance the tool on a knife edge or measure reaction forces with load cells. |
| **Torsional pendulum** | Inertia about a chosen axis | $J = \dfrac{\kappa\,T^2}{4\pi^2}$, where $\kappa$ is the torsion constant of the suspension and $T$ is the measured oscillation period. |
| **Controller identification** | Effective mass, CoG, and sometimes inertia | Cross-check against CAD values. Results depend on the controller's algorithm. |
| **Test motions** | Observed torque, current, and alarm behavior | Check axis current or load indicators during worst-case motions. |

### Design Strategies to Stay Within Limits

- **Shorten the lever arm.** Because inertia scales with the square of distance, compact tools give the largest improvement.
- **Move mass toward the wrist axes.** Place valves, regulators, vacuum generators, and cameras on the forearm or arm (using arm load ratings where available), or remote them entirely.
- **Lighten far-from-axis components.** Use composite or hollow structures, topology optimization, and lightweight finger designs.
- **Balance with care.** A counterweight on the opposite side lowers static moment but adds mass and, typically, inertia. Check both limits after balancing.
- **Reduce lateral offset for J6.** Keep the composite CoG close to the flange axis, especially for tools that spin quickly.
- **Use angled or offset tool geometry** to place the TCP where needed without extending the tool along the lever arm.
- **Reduce acceleration only where needed.** Many controllers allow different acceleration and payload settings for heavy and light phases of the cycle.
- **Choose the next robot size** when margins on several limits are marginal.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Measuring lever arm from the flange instead of the wrist center | Underestimated moment and inertia. |
| Checking mass but not wrist inertia | Overload alarms or forced speed reduction despite a passing mass check. |
| Mixing inertia reference conventions (CoG, flange, wrist axis) | Wrong comparison against the data sheet. |
| Ignoring the transfer term $m\,L^2$ and using only CAD inertia about the tool CoG | Large underestimate of axis inertia. |
| Forgetting cables, hoses, and dress packs | Extra loads and unmodeled mass. |
| Using one payload set for both empty and loaded states | Errors during part transfer, especially with heavy parts. |
| Ignoring process forces | Combined wrist loads exceed limits even when the static payload passes. |
| Entering controller inertia in the wrong units | Incorrect dynamic compensation and derating. |
| Assuming collaborative robot limits are the same as industrial ones | Safety function behavior and performance may not match expectations. |

### Best-Practice Checklist

- Build a mass, CoG, and inertia budget early in tool design and update it with each revision.
- Compute lever arms from the **wrist center**, using the flange offset from the data sheet.
- Check moment and inertia for **each wrist axis** (J4, J5, J6), not just the mass.
- Keep margin on each limit (for example, 20 to 30 percent). [Common practice, not a standard requirement.]
- Add process forces and a dynamic torque estimate to the static check.
- Confirm the data sheet's reference point, axis naming, and units.
- Verify the final tool by weighing it and, where possible, measuring CoG and inertia.
- Record the validated payload data in the tool documentation and enter it in the controller.
- Re-validate whenever the tool, part, or cycle time changes.

**Conclusion**

Wrist moment and inertia limits translate a robot's headline payload into per-axis constraints on how far and how heavily the end effector may extend from the wrist. Moment is linear in lever arm and inertia is quadratic, so compact, lightweight, well-centered tooling is far easier to run at high acceleration than a tool of equal mass that extends far from the wrist. A sound design computes composite mass, CoG, and per-axis inertia, measures lever arms from the wrist center, checks the result against every published limit with margin, and enters accurate payload data in the controller.

**Related Topics**

- Payload ratings and load diagrams
- Tool Center Point (TCP) definition and calibration
- Payload identification and controller calibration routines
- Lightweight end-effector design (composites, topology optimization, vacuum tooling)
- Tool changer moment and force capacity
- Cable management and dress-pack design for wrist-mounted tooling
- Force/torque sensing and load compensation
- Servo tuning, resonance, and acceleration derating
- Collaborative robot payload settings and force-limiting behavior
- SCARA and delta robot inertia derating