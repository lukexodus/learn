## Electric Gripper Sizing Procedure


### Overview

Sizing an electric gripper means selecting a model and size whose capabilities cover the requirements of a specific part, motion profile, and environment, with documented margins. A gripper that is too small drops parts, deflects, overheats, or wears prematurely. A gripper that is too large adds tool mass, reduces robot payload and dynamics, costs more, and can damage delicate parts by exceeding the usable force range.

The procedure checks a set of independent criteria. The smallest gripper that passes **all** of them with margin is the candidate.

| Criterion | Question Answered |
| --- | --- |
| Grip force | Can the gripper hold the part against gravity, acceleration, and process forces without slipping or crushing it? |
| Stroke | Does the jaw travel cover part size variation plus approach clearance? |
| Finger geometry | Do finger length and offset keep the force and guide loads within ratings? |
| Moments and loads | Do static and dynamic forces and moments stay inside the guide and housing limits? |
| Speed and cycle time | Does the closing and opening time fit the takt time? |
| Thermal and electrical | Do RMS current, hold duty, and supply capacity stay within continuous limits? |
| Mass and integration | Do gripper, fingers, and part together stay within the robot payload and inertia limits? |
| Environment and safety | Do IP rating, temperature, cleanliness, and power-loss behavior fit the process? |

**Key Points**

- The core relationship for a friction grip is $F_{G} \ge \dfrac{S\,m\,(g+a)}{\mu}$, where $F_G$ is the total clamping force, $S$ the safety factor, $m$ the part mass, $a$ the worst-case acceleration, and $\mu$ the friction coefficient. The result is very sensitive to $\mu$.
- Always confirm whether a datasheet quotes grip force **per jaw** or as the **sum of all jaws**. Vendors differ, and mixing the two causes a 2× sizing error on a two-finger gripper.
- Stated grip force is valid only at a reference finger length and offset. Longer fingers reduce the usable force and the allowable loads.
- Many electric grippers estimate force from motor current. Verify critical forces with a load cell or force gauge.
- Thermal limits matter for electric grippers because holding force usually requires continuous motor current unless the mechanism is self-locking.
- Sizing for process holding is not a safety function. Safety-rated force or speed limiting requires separately certified components and risk assessment.

---

### Terminology

| Term | Definition |
| --- | --- |
| Grip force $F_G$ | Clamping force applied to the part. Vendors define it as the sum of jaw forces or per jaw, so check the datasheet |
| Normal force $F_N$ | Force perpendicular to the contact surface at one finger-part contact |
| Coefficient of friction $\mu$ | Ratio of the maximum friction force to the normal force at a contact |
| Safety factor $S$ | Multiplier applied to the required force to cover uncertainty, shock, and variation |
| Force fit (friction grip) | Part is retained only by friction from clamping force |
| Form fit (shape grip) | Part is retained by geometry (prisms, steps, pockets), with clamping force mainly for positioning and residual loads |
| Stroke | Travel of the jaws, specified per jaw or in total |
| Finger length $\ell$ | Distance from the jaw mounting reference to the point where force is applied to the part |
| Offset | Lateral distance from the jaw guide reference to the load point |
| Static load ratings | Maximum permissible force $F_z$ and moments $M_x$, $M_y$, $M_z$ on the jaw guide at rest or at low speed |
| Duty cycle (ED) | Ratio of on-time to total cycle time, usually in percent |
| $I_{rms}$ | Root-mean-square motor current over a cycle, used for thermal checks |
| Self-locking | A mechanism that holds position or force without motor current (for example, with a lead screw or wedge that does not back-drive) |
| Takt time | Time available per cycle in the production line |

---

### Sizing Inputs

#### Part and process data

| Input | Symbol | Notes |
| --- | --- | --- |
| Part mass | $m$ | Use maximum mass across all variants, including fluids or attachments |
| Center of gravity (CoG) offset | $e$ | Relative to the grip axis and finger contacts |
| Part size range | $D_{min}$, $D_{max}$ | Include tolerance and variant range |
| Grip type | external, internal | External closes on the outside, internal expands inside a bore |
| Surface material, finish, contamination |  | Oil, coolant, moisture, dust, and coatings change $\mu$ |
| Fragility limits | $p_{allow}$ | Allowable contact pressure or deformation |
| Process forces |  | Insertion, screwing, pressing, or machining forces acting through the part |

#### Motion data

| Input | Symbol | Notes |
| --- | --- | --- |
| Maximum robot acceleration at the tool | $a$ | Include deceleration during stops |
| Emergency-stop deceleration | $a_{stop}$ | Often higher than programmed motion |
| Orientation of the gripper |  | Grip axis relative to gravity (vertical, horizontal, inverted) |
| Cycle time or takt | $T_c$ | Includes grip, hold, release, and idle |
| Hold time | $t_{hold}$ | Time the motor must supply force |

#### Environment and system data

| Input | Notes |
| --- | --- |
| Ambient temperature range | Affects thermal derating and friction |
| IP rating and cleanliness | Coolant, washdown, cleanroom |
| Supply voltage and current limits | Peak current during closing |
| Interface | Mounting flange, fieldbus or IO-Link, tool changer |
| Robot payload, CoG, and inertia limits | Needed for tool mass budgeting |

#### Gripper datasheet parameters to extract

| Parameter | Why It Matters |
| --- | --- |
| Rated grip force (per jaw or total) | Primary capacity |
| Reference finger length and offset | Conditions under which force is valid |
| Force-versus-finger-length curve | Derating at the actual geometry |
| Controllable force range and resolution | Minimum force for fragile parts |
| Stroke per jaw | Compare with required stroke |
| Static ratings $F_z$, $M_x$, $M_y$, $M_z$ | Guide and housing limits |
| Maximum finger length and mass | Dynamic limits |
| Speed and closing or opening time | Cycle time estimate |
| Rated continuous and peak current, supply voltage | Thermal and power sizing |
| Duty cycle and thermal derating curve | Hold time capability |
| Self-locking or power-loss behavior | Drop risk on power failure |
| Recommended workpiece mass and its assumptions | Rule-of-thumb check; note the assumed $\mu$ and $S$ |
| Repeatability and positional accuracy | Process fit |
| Mass, IP rating, temperature range | Integration |

---

### Sizing Procedure Flow

```mermaid
flowchart TD
    A["Collect part, motion, and environment data"] --> B["Select gripping method: friction, form-fit, or combined"]
    B --> C["Define worst-case load cases"]
    C --> D["Compute required grip force with safety factor"]
    D --> E["Check part-side limits: pressure and deformation"]
    E --> F["Derive stroke from tolerance, clearance, and reserve"]
    F --> G["Select candidate gripper size"]
    G --> H["Apply finger length and offset derating"]
    H --> I{"Force, stroke, and moment checks pass?"}
    I -- No --> J["Increase friction, shorten fingers, use form-fit, or select larger size"]
    J --> D
    I -- Yes --> K["Check cycle time, thermal duty, and power"]
    K --> L{"Duty and cycle time OK?"}
    L -- No --> J
    L -- Yes --> M["Check tool mass and robot payload"]
    M --> N{"Payload OK?"}
    N -- No --> J
    N -- Yes --> O["Validate by test and document"]
```

---

### Step 1: Choose the Gripping Method and Configuration

| Decision | Options | Sizing Consequence |
| --- | --- | --- |
| Force fit vs. form fit | Flat or serrated pads (force fit); prisms, pockets, or shoulders (form fit) | Form fit can lower the required force substantially and reduces the sensitivity to $\mu$ |
| External vs. internal grip | Closing on outside faces or expanding in a bore | Internal grips often have shorter stroke and lower usable force at the bore wall |
| Number of fingers | 2-finger parallel, 3-finger centric, angular, adaptive | Centering behavior and load distribution differ |
| Self-locking | Yes or no | Determines hold-current thermal load and behavior on power loss |
| Orientation | Grip axis horizontal, vertical, tilted | Determines which load components are carried by friction vs. geometry |

Parallel grippers with symmetric jaws center the part on the gripper axis. Three-finger centric grippers center cylindrical parts well and distribute the load across three contacts. Angular grippers produce force through a lever, so their force at the finger tip depends on the distance from the pivot.

---

### Step 2: Establish Load Cases

The grip must withstand the worst combination of gravity and inertial loads in any direction of motion. The load vector on the part is:

$$\vec{F}_{load} = m\,(\vec{g} + \vec{a})$$

Typical worst-case combinations:

| Case | Condition | Load Magnitude |
| --- | --- | --- |
| Lifting upward | Robot accelerates the part upward | $m\,(g + a)$ |
| Stopping a downward move | Deceleration acts upward on the part | $m\,(g + a_{dec})$ |
| Horizontal acceleration | Gravity plus a horizontal inertial force | $m\sqrt{g^2 + a^2}$ |
| Rotation of the wrist | Tangential and centripetal components at the part CoG radius $r$ | $m\sqrt{(g)^2 + (\alpha r)^2 + (\omega^2 r)^2}$ (conservative vector bound) |
| Emergency stop | Short, high deceleration | Use $a_{stop}$ rather than the programmed acceleration |
| Process forces | Insertion, torque, press-fit, or screwdriving | Add to inertial loads in the unfavorable direction |

A simple and conservative design rule is to use the largest of these as $m\,(g+a)$ with $a$ equal to the largest expected acceleration magnitude in any direction. Refine only if the margin is tight.

---

### Step 3: Compute Required Grip Force

#### Friction grip (force fit)

Consider $N$ friction contacts (2 for a two-finger gripper), each with normal force $F_N$ and friction coefficient $\mu$. The retention condition against a load $F_{load}$ acting tangentially to the contact surfaces is:

$$N\,\mu\,F_N \ge S\,F_{load}$$

If the datasheet reports the **total** (sum) grip force $F_G = N\,F_N$, then:

$$F_{G} \ge \frac{S\,m\,(g+a)}{\mu}$$

If the datasheet reports the force **per jaw**, then $F_{G,jaw} = F_N$ and:

$$F_{G,jaw} \ge \frac{S\,m\,(g+a)}{N\,\mu}$$

The expression for the total force does not depend on $N$. A three-finger gripper does not reduce the required total force but distributes it over more contacts.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="100%" role="img" aria-label="Friction grip force balance">
<rect x="0" y="0" width="900" height="400" fill="#ffffff" />
<text x="450" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#263238">Two-Finger Friction Grip Force Balance (svg_diagram)</text>
<rect x="150" y="120" width="80" height="200" rx="4" fill="#cfd8dc" stroke="#455a64" stroke-width="2" />
<text x="190" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">Finger</text>
<rect x="370" y="120" width="80" height="200" rx="4" fill="#cfd8dc" stroke="#455a64" stroke-width="2" />
<text x="410" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">Finger</text>
<rect x="230" y="150" width="140" height="140" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="300" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#e65100">Part (m)</text>
<line x1="90" y1="220" x2="146" y2="220" stroke="#1565c0" stroke-width="3" marker-end="url(#aB)" />
<text x="92" y="208" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1565c0">F_N</text>
<line x1="510" y1="220" x2="454" y2="220" stroke="#1565c0" stroke-width="3" marker-end="url(#aB)" />
<text x="488" y="208" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1565c0">F_N</text>
<line x1="248" y1="262" x2="248" y2="172" stroke="#2e7d32" stroke-width="3" marker-end="url(#aG)" />
<text x="254" y="200" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#2e7d32">μF_N</text>
<line x1="352" y1="262" x2="352" y2="172" stroke="#2e7d32" stroke-width="3" marker-end="url(#aG)" />
<text x="346" y="200" text-anchor="end" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#2e7d32">μF_N</text>
<line x1="300" y1="228" x2="300" y2="350" stroke="#c62828" stroke-width="3" marker-end="url(#aR)" />
<text x="312" y="345" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#c62828">m(g + a)</text>
<rect x="560" y="80" width="320" height="250" rx="8" fill="#f5f5f5" stroke="#90a4ae" stroke-width="1.5" />
<text x="720" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#263238">Force Balance</text>
<text x="575" y="140" font-family="Arial, sans-serif" font-size="12" fill="#263238">Normal force per contact: F_N (blue)</text>
<text x="575" y="165" font-family="Arial, sans-serif" font-size="12" fill="#263238">Friction per contact: μ F_N (green)</text>
<text x="575" y="190" font-family="Arial, sans-serif" font-size="12" fill="#263238">Load: m (g + a) (red)</text>
<text x="575" y="225" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#263238">Retention: N · μ · F_N ≥ S · m (g + a)</text>
<text x="575" y="250" font-family="Arial, sans-serif" font-size="12" fill="#263238">Total clamp: F_G = N · F_N</text>
<text x="575" y="275" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#263238">F_G ≥ S · m (g + a) / μ</text>
<text x="575" y="305" font-family="Arial, sans-serif" font-size="11" fill="#455a64">N = number of friction contacts (2 here)</text>

<text x="300" y="385" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#455a64`">Gripper axis horizontal, load vertical (friction-critical orientation)</text>

</svg>

#### Friction coefficient guidance

The coefficient $\mu$ is the least certain input. The ranges below are illustrative design values for dry, clean contacts unless stated, and real surfaces must be tested.

| Contact Pair | Illustrative $\mu$ Range | Remarks |
| --- | --- | --- |
| Steel finger on oily or coolant-wet steel | 0.05 – 0.10 | Often the limiting case in machine tending |
| Steel finger on dry machined steel | 0.15 – 0.30 | Use the low end for design |
| Aluminum or plastic finger on dry steel | 0.15 – 0.30 | Plastic fingers also protect surfaces |
| Serrated or knurled steel on softer metal | 0.25 – 0.40 | Partly form fit, may mark the surface |
| Polyurethane or rubber pads on dry hard surfaces | 0.40 – 0.80 | Falls sharply with oil or dust |
| Rubber on oily surfaces | 0.10 – 0.30 | Verify by test |
| Silicone or foam on cardboard or plastic | 0.40 – 0.80 | Compliance also increases contact area |

**Measuring $\mu$ for a specific application:** clamp the part at a known set force, pull it out tangentially with a force gauge, and record the slip force $F_{slip}$. Then:

$$\mu = \frac{F_{slip}}{N\,F_N}$$

Repeat with representative contamination, finger wear, and temperature.

#### Safety factor guidance

| Condition | Typical $S$ (common practice, verify with vendor guidance) |
| --- | --- |
| Smooth, well-known motion, measured $\mu$, controlled environment | 1.5 – 2 |
| General robot handling, moderate uncertainty | 2 – 3 |
| Shocks, emergency-stop loads, uncertain or contaminated surfaces, long fingers | 3 – 4 or higher |

If the vendor publishes a "recommended workpiece mass", check its footnote. It is usually computed from an assumed $\mu$ and $S$, and it is valid only if the application matches those assumptions.

#### Form fit and V-prism contact

With a shape-matched finger, geometry carries the load components it supports and the clamp force only needs to resist the **unsupported** component:

$$F_{G} \ge \frac{S\,F_{unsupported}}{\mu}$$

For a cylinder held between two V-shaped prism jaws, where each face makes an angle $\alpha$ with the grip axis and the load acts along the cylinder axis, the effective friction coefficient increases:

$$\mu_{eff} = \frac{\mu}{\sin\alpha}$$

For a 90° included V ($\alpha = 45°$), $\mu_{eff} \approx 1.41\,\mu$. Normal forces and contact stresses on the part also increase, so the pressure check below applies. The expression assumes ideal line contact on both faces of both prisms, so treat it as an upper estimate.

#### Angular grippers

For an angular gripper with jaw torque $M_{jaw}$ and a contact point at effective lever distance $\ell_{eff}$ from the pivot:

$$F_{tip} = \frac{M_{jaw}}{\ell_{eff}}$$

Force falls as the contact moves away from the pivot. Use the vendor curve for the actual lever distance and jaw angle at contact.

#### Torque and tipping about the grip axis

If the CoG is offset by $e$ from the line joining the contact centers, the part tends to rotate about that line. For circular contact patches of radius $r_c$ with uniform pressure, each contact resists a torque of $\frac{2}{3}\mu F_N r_c$, so the check is:

$$S\,m\,(g+a)\,e \le N\,\frac{2}{3}\,\mu\,F_N\,r_c$$

[Inference] This assumes uniform pressure over a flat circular patch. Line or point contacts, such as a cylinder on a flat pad, offer very little resisting torque. Use wider contact pads, prismatic jaws, or form fit when the CoG offset is large.

#### Upper limits and allowed force window

Grip force must also be low enough to protect the part:

$$p = \frac{F_N}{A_c} \le p_{allow}$$

where $A_c$ is the contact area. Thin-walled tubes, castings, plastics, and surface-finished parts have limits on deformation, buckling, or marking. The set force must satisfy:

$$F_{G,req} \le F_{set} \le \min\left(F_{G,part,max},\ F_{G,gripper,rated}\right)$$

and must also lie inside the gripper's controllable force range, since many electric grippers have a minimum force below which control is poor or unavailable.

---

### Step 4: Apply Finger Geometry and Derating

#### Datasheet derating

Stated grip force corresponds to a reference finger length and offset. As the finger lengthens, the load moment on the guide grows, and vendors reduce the permitted force or the permitted load. Use the vendor curve or table:

$$F_{G,avail} = F_{G,rated}\cdot k_{\ell}\cdot k_{T}$$

where $k_{\ell}$ is the derating factor for finger length and offset, and $k_{T}$ is any temperature derating. The utilization is:

$$U_F = \frac{F_{G,req}}{F_{G,avail}}$$

and a design target of $U_F \le 0.8$ to $0.9$ is common practice when $S$ has already been applied to $F_{G,req}$.

#### Finger bending

A finger loaded at its tip behaves like a cantilever of length $\ell$:

$$\delta = \frac{F\,\ell^3}{3\,E\,I}, \qquad I = \frac{b\,h^3}{12}$$

where $b$ is the width, $h$ is the thickness in the bending direction, and $E$ is the elastic modulus (approximately 70 GPa for aluminum alloys and 200 GPa for steel).

**Example**

A finger of width $b = 20\ \text{mm}$ and thickness $h = 8\ \text{mm}$ in aluminum ($E = 70\,000\ \text{N/mm}^2$) carries $F = 59.2\ \text{N}$ at $\ell = 60\ \text{mm}$:

$$I = \frac{20 \times 8^3}{12} \approx 853\ \text{mm}^4$$



$$\delta = \frac{59.2 \times 60^3}{3 \times 70\,000 \times 853} \approx 0.07\ \text{mm}$$

**Output**

The tip deflection is about 0.07 mm, which is acceptable for most handling applications. Precision applications, long fingers, or thin sections require a more rigid finger.

#### Finger design rules

- Keep fingers as **short and light** as the process allows, because mass adds inertial load on the jaw guide and reduces robot payload.
- Use **aluminum** or engineering plastics for general handling and **steel** where stiffness or wear dominates.
- Place the contact point as close to the jaw guide reference as practical.
- Avoid asymmetric finger masses, because they add imbalance moments.
- Include finger mass in the moment and thermal checks, but not in the grip force requirement.

---

### Step 5: Select Stroke

For an external grip with symmetric jaws, the required stroke **per jaw** is derived from the part size range, an approach clearance $c$ per side to avoid collisions during the approach, and a reserve $e$ per side so that the gripper can still apply force at the smallest part:

$$s_{req} = \frac{D_{max} - D_{min}}{2} + c + e$$

The gripper's stroke per jaw must satisfy $s_{gripper} \ge s_{req}$.

| Quantity | Meaning |
| --- | --- |
| $D_{max}$, $D_{min}$ | Largest and smallest part dimension in the grip direction, including tolerance and variants |
| $c$ | Approach clearance per side, set by positioning accuracy and feeder variation |
| $e$ | Reserve or overtravel per side, which includes wear and calibration allowance |
| $s_{req}$ | Required stroke per jaw (halve the total stroke if the vendor quotes total) |

For internal grips, the same relationship applies with the jaws expanding in the bore, so $D$ then refers to the bore diameter range.

**Stroke considerations**

- A shorter stroke reduces closing time and is often available in smaller, lighter bodies.
- Programmable stroke in electric grippers allows one gripper to handle several part sizes, but force and time budgets must be checked at each size.
- If the stroke quoted is **total**, convert carefully. A 20 mm total stroke on a two-jaw gripper means 10 mm per jaw.
- Check the jaw position at which the stated force is available, because some designs limit force near the stroke ends.

---

### Step 6: Check Guide Loads and Moments

The jaw guide supports the weight of the part and fingers, inertial loads, and moments created by the lever arm to the load point. Vendors rate the guide with a maximum static force $F_z$ and moments $M_x$, $M_y$, $M_z$, defined about axes whose names and origins are product-specific.

For each load case, compute force and moment at the vendor's reference point:

$$M = F \cdot \ell_{arm}$$

where $\ell_{arm}$ is the distance from the vendor's reference point to the load point.

A common combined-load criterion, which many vendors use in some form, is:

$$\frac{F_z}{F_{z,max}} + \frac{M_x}{M_{x,max}} + \frac{M_y}{M_{y,max}} + \frac{M_z}{M_{z,max}} \le 1$$

Use the vendor's own formula where one is given. Some vendors specify reduced ratings for dynamic operation or restrict the combined loading differently.

| Load Source | Examples |
| --- | --- |
| Part weight and inertia | $m\,(g+a)$ at the part CoG |
| Finger mass | Finger CoG at its own lever arm |
| Grip-force reaction | Usually internal to the guide, but offset contact adds a moment |
| Process forces | Insertion, pressing, torque |
| Collision and impact | Treat as excluded from ratings; protect with collision sensors or compliance |

**Rules**

- Compute moments at the actual finger length, including any step or offset in the finger.
- Include both part and finger mass.
- Where payload orientation changes during the cycle, check all orientations.
- Do not exceed the stated maximum finger length or finger mass, even when the combined-load criterion is met.

---

### Step 7: Estimate Speed and Cycle Time

Closing time for a travel $s$ per jaw with maximum velocity $v$ and acceleration $a_g$ follows a trapezoidal or triangular profile.

If $s \ge v^2 / a_g$ (the velocity reaches $v$):

$$t_{motion} = \frac{s}{v} + \frac{v}{a_g}$$

Otherwise (triangular profile):

$$t_{motion} = 2\sqrt{\frac{s}{a_g}}$$

The total grip time adds the force build-up (current ramp and settling) $t_F$:

$$t_{close} = t_{motion} + t_F$$

[Inference] Real products often approach the part at a reduced speed before contact to limit impact, so the vendor's closing time for a stated stroke and force is the more reliable figure. Use the calculation only as a first estimate.

The gripper's time must fit the budget:

$$t_{close} + t_{hold,min} + t_{open} + t_{other} \le T_c$$

where $t_{hold,min}$ is the minimum hold time needed by the process.

---

### Step 8: Check Thermal Load, Duty Cycle, and Power

#### Hold current

In electric grippers without self-locking, holding force requires motor current. If the grip force constant (force per ampere) is approximately $k_F$ in the working range:

$$I_{hold} \approx \frac{F_{set}}{k_F}$$

[Inference] The force-current relationship is not strictly linear in all products, because friction, efficiency, and temperature affect it. Use the vendor's force-current data where available.

#### RMS current

For phases $j$ with currents $i_j$ and durations $t_j$ over a cycle of length $T_c = \sum t_j$:

$$I_{rms} = \sqrt{\frac{\sum_j i_j^2\,t_j}{T_c}}$$

The requirement is $I_{rms} \le I_{cont}\cdot k_T$, where $I_{cont}$ is the rated continuous current and $k_T$ is the temperature derating factor at the ambient temperature.

#### Thermal model

A first-order thermal model of the winding temperature $T$ is:

$$C_{th}\frac{dT}{dt} = i^2 R_w - \frac{T - T_a}{R_{th}}$$

with steady-state rise $T_\infty - T_a = R_{th}\,i^2 R_w$. Continuous holding at high force can drive the temperature toward the limit, and the thermal time constant $\tau = R_{th}\,C_{th}$ determines how long a high-force hold is tolerated.

#### Duty cycle

$$ED = \frac{t_{on}}{T_c}\times 100\%$$

Vendors often state the force limit as a function of ED, with higher force allowed only for short on-times.

#### Power and supply

$$P_{peak} = V\,I_{peak}$$

The supply must deliver peak current during closing, including inrush, without voltage dropping below the gripper's minimum operating voltage across the cable and connectors. When several grippers share a supply, check the simultaneous peak.

#### Behavior on power loss

| Mechanism | Behavior without power | Sizing Consequence |
| --- | --- | --- |
| Self-locking (non-back-drivable) | Retains position and substantial holding force | Hold current is not a thermal driver, but verify the holding force rating |
| Spring or brake assisted | Retains force depending on design | Verify retained force and release procedure |
| Back-drivable | Releases or loses force | Part may drop, so size or add features for the failure mode |

The behavior varies by product, so consult the datasheet.

---

### Step 9: Check Tool Mass and Robot Payload

The total mass carried by the robot flange is:

$$m_{tool} = m_{gripper} + m_{fingers} + m_{adapter} + m_{cable/dress} + m_{part}$$

Check against the robot's payload rating at the actual CoG position. The moment about the flange is:

$$M_{flange} = m_{tool}\,g\,\ell_{cg}$$

and the moment of inertia about a wrist axis is:

$$J_{tool} = J_{cg} + m_{tool}\,\ell_{cg}^2$$

Both must be within the robot's rated wrist moments and inertias. Robot payload ratings are usually given as a function of CoG distance, so use the manufacturer's load diagram.

**Rules**

- Include the heaviest part variant in the payload check.
- A heavier gripper reduces achievable acceleration, which feeds back into the load case through $a$. A lower $a$ may then allow a smaller gripper.
- Keep the CoG of gripper plus part close to the flange axis.

---

### Step 10: Select, Validate, and Document

1. List all candidate sizes that meet the force and stroke criteria.
2. Select the smallest that passes the moment, thermal, cycle time, and payload checks with margin.
3. Confirm environment compatibility (IP rating, temperature, cleanliness, chemical exposure).
4. Prototype the fingers and perform validation tests.
5. Record the sizing assumptions: $\mu$, $S$, $a$, finger length, set force, and verification results.

**Validation tests**

| Test | Purpose | Method |
| --- | --- | --- |
| Slip test | Verify $\mu$ and the real force margin | Pull the clamped part with a force gauge until it slips |
| Force verification | Check the real clamp force against the commanded value | Measure with a load cell or calibrated force sensor between the fingers |
| Dynamic hold test | Verify retention at worst-case acceleration | Run the robot program at maximum acceleration with the heaviest part, including emergency stops |
| Contamination test | Check performance with oil, coolant, or dust | Repeat slip test with representative contamination |
| Thermal soak test | Verify temperature at worst-case duty | Run at worst-case cycle and ambient temperature, log the housing and winding temperatures if available |
| Endurance test | Reveal wear and drift in force and stroke | Run a large number of cycles, compare force and position against the baseline |
| Power-loss test | Verify the failure behavior | Cut power while holding, with the part in a safe catch fixture |
| Part-variation test | Verify stroke and force window across tolerance | Run with smallest and largest parts |

---

### Worked Example

**Example**

A robot lifts a machined steel cylinder (mass 0.80 kg, diameter 40 ± 0.5 mm) from a horizontal conveyor fixture using an external two-finger parallel grip with flat steel pads on dry surfaces. The gripper axis is horizontal, so the full load is carried by friction. The worst-case acceleration is $5\ \text{m/s}^2$, and the conservative friction coefficient is $\mu = 0.20$, with $S = 2.0$. Approach clearance is 3 mm per side and reserve is 1 mm per side. Finger length to the part CoG is 60 mm, the combined finger mass is 0.24 kg with its CoG at 30 mm. Cycle time is 3.0 s with 1.8 s of hold, 0.6 s of motion, and 0.6 s of idle. The candidate gripper data below is **hypothetical** and for illustration only.

| Candidate Datasheet (hypothetical) | Value |
| --- | --- |
| Rated total grip force at reference finger length | 160 N |
| Derating at 60 mm finger length | 0.85 |
| Stroke per jaw | 6 mm |
| Max static $F_z$ | 300 N |
| Max static moment (each axis) | 6 N·m |
| Force constant $k_F$ | 120 N/A |
| Continuous current $I_{cont}$ | 1.2 A |
| Max velocity / acceleration (jaw) | 100 mm/s / 1000 mm/s² |
| Force build-up time | 0.05 s |

```python
import math

G = 9.81  # m/s^2

# ---------- Application inputs ----------
m_part = 0.80                    # kg
d_min, d_max = 39.5, 40.5        # mm, external grip
a_worst = 5.0                    # m/s^2, worst-case acceleration
mu, S, n_contacts = 0.20, 2.0, 2
clear, reserve = 3.0, 1.0        # mm per jaw
l_part, l_finger = 0.060, 0.030  # m, lever arms to the guide reference
m_fingers = 0.24                 # kg, total finger mass
travel = 4.0                     # mm per jaw, open position to contact

# ---------- Hypothetical gripper datasheet (illustrative only) ----------
F_rated, k_len = 160.0, 0.85     # N total at reference length, derating factor
stroke_jaw = 6.0                 # mm per jaw
Fz_max, M_max = 300.0, 6.0       # N, N*m
k_F = 120.0                      # N/A (approximation)
I_cont = 1.2                     # A continuous
v_max, a_max = 100.0, 1000.0     # mm/s, mm/s^2
t_force = 0.05                   # s

# 1) Grip force
f_load = m_part * (G + a_worst)
f_req = S * f_load / mu
f_avail = F_rated * k_len
util_force = f_req / f_avail

# 2) Stroke
s_req = (d_max - d_min) / 2 + clear + reserve

# 3) Guide load and moment
fz = (m_part + m_fingers) * (G + a_worst)
m_lat = m_part * a_worst * l_part + m_fingers * a_worst * l_finger
load_index = fz / Fz_max + m_lat / M_max

# 4) Closing time
if travel >= v_max**2 / a_max:
    t_motion = travel / v_max + v_max / a_max
else:
    t_motion = 2.0 * math.sqrt(travel / a_max)
t_close = t_motion + t_force

# 5) Thermal (RMS current over the cycle)
i_hold = f_req / k_F
phases = [(1.8, i_hold), (0.6, 0.5), (0.6, 0.1)]   # (seconds, amperes)
t_cycle = sum(t for t, _ in phases)
i_rms = math.sqrt(sum(t * i**2 for t, i in phases) / t_cycle)
util_i = i_rms / I_cont

print(f"Load force (worst case)    : {f_load:.2f} N")
print(f"Required total grip force  : {f_req:.1f} N  ({f_req / n_contacts:.1f} N per contact)")
print(f"Available derated force    : {f_avail:.1f} N  -> utilization {util_force:.1%}")
print(f"Required stroke per jaw    : {s_req:.1f} mm  (available {stroke_jaw:.1f} mm)")
print(f"Axial load Fz              : {fz:.1f} N")
print(f"Lateral moment             : {m_lat:.3f} N*m")
print(f"Combined load index        : {load_index:.3f}  (limit 1.0)")
print(f"Closing time               : {t_close:.3f} s")
print(f"Hold current               : {i_hold:.3f} A")
print(f"RMS current                : {i_rms:.3f} A  -> {util_i:.1%} of continuous rating")

checks = [util_force <= 1.0, stroke_jaw >= s_req, load_index <= 1.0, util_i <= 1.0]
print("All checks pass" if all(checks) else "At least one check fails")
```

**Output**

```text
Load force (worst case)    : 11.85 N
Required total grip force  : 118.5 N  (59.2 N per contact)
Available derated force    : 136.0 N  -> utilization 87.1%
Required stroke per jaw    : 4.5 mm  (available 6.0 mm)
Axial load Fz              : 15.4 N
Lateral moment             : 0.276 N*m
Combined load index        : 0.097  (limit 1.0)
Closing time               : 0.176 s
Hold current               : 0.987 A
RMS current                : 0.798 A  -> 66.5% of continuous rating
All checks pass
```

**Interpretation**

- Grip force is the governing criterion (87.1% utilization), while stroke, guide loads, and thermal checks have comfortable margins.
- The safety factor of 2 is already inside the 118.5 N requirement, so the remaining 13% is additional margin.
- The result is extremely sensitive to the friction coefficient, as the sensitivity table shows.

| $\mu$ | Required Total Force | Utilization vs. 136 N | Result |
| --- | --- | --- | --- |
| 0.10 (oily steel) | 237.0 N | 174.2% | Fails; needs a larger gripper, high-friction pads, or form fit |
| 0.15 | 158.0 N | 116.2% | Fails |
| 0.20 (design value) | 118.5 N | 87.1% | Passes |
| 0.30 | 79.0 N | 58.1% | Passes |
| 0.40 (polyurethane pads, dry) | 59.2 N | 43.6% | Passes comfortably |

If the part may arrive oily, the design must either use a form-fit finger, higher-friction pads verified under contamination, or a larger gripper. The numbers above are illustrative, and a real project must use the actual datasheet and measured friction.

---

### Sizing Worksheet Template

| Item | Value | Notes |
| --- | --- | --- |
| Part mass $m$ |  | Max variant |
| Part size range |  | $D_{min}$ to $D_{max}$ |
| Grip type |  | External or internal |
| Worst-case acceleration $a$ |  | Include stop deceleration |
| Friction coefficient $\mu$ |  | Measured or design value |
| Safety factor $S$ |  |  |
| Required total force $F_{G,req}$ |  | $S\,m\,(g+a)/\mu$ |
| Part force limit |  | Pressure or deformation |
| Required stroke per jaw |  | $(D_{max}-D_{min})/2 + c + e$ |
| Finger length and mass |  |  |
| Derated available force |  | From vendor curve |
| Force utilization |  | Target $\le$ 0.8 to 0.9 |
| Combined guide load index |  | Limit 1.0 |
| Closing time and cycle budget |  |  |
| $I_{rms}$ vs. continuous rating |  |  |
| Tool mass vs. robot payload |  |  |
| Environment, IP, power-loss behavior |  |  |
| Validation results |  | Slip test, dynamic test, thermal test |

---

### Common Pitfalls

- Mixing up **per-jaw** and **total** grip force in the datasheet, causing a 2× error.
- Using an optimistic friction coefficient, particularly for oily, wet, or coated parts.
- Sizing only for static weight and ignoring acceleration, emergency-stop deceleration, and process forces.
- Ignoring finger length derating, or using fingers longer than the maximum allowed.
- Neglecting the CoG offset, which can cause the part to rotate between the fingers.
- Forgetting finger mass in the moment and payload calculations.
- Using the datasheet "recommended workpiece mass" without checking the $\mu$ and $S$ assumptions behind it.
- Oversizing the gripper, which makes the tool heavy and can leave the minimum controllable force too high for delicate parts.
- Overlooking the thermal load of continuous holding in non-self-locking designs.
- Assuming that force estimated from motor current is accurate without verification against a load cell.
- Not testing behavior on power loss and emergency stop.
- Ignoring part tolerance variation, so the stroke or force window fails at the extremes.

---

### Standards and Safety Boundary

| Reference | Relevance |
| --- | --- |
| ISO 14539 | Vocabulary and presentation of characteristics for grasp-type grippers (verify current edition) |
| ISO 9409-1 | Mounting flange interface for industrial manipulating robots (verify current edition) |
| ISO 10218-1 and ISO 10218-2 | Robot and robot system safety requirements (verify current edition) |
| ISO/TS 15066 | Collaborative robot safety, including force and pressure limits for contact with people (verify current status) |
| ISO 13849-1, IEC 62061 | Safety-related control system design |

Gripper sizing for process holding does not create a safety function. A gripper's force limit, speed limit, or loss-of-power behavior counts as a safety measure only when it has been evaluated and validated as part of a risk assessment. Dropped parts, pinch and clamp hazards, and residual hazards after power loss must be considered at the application level. Sharp or heavy parts, collaborative operation, and overhead handling need explicit assessment.

---

**Conclusion**

Electric gripper sizing is a sequence of independent checks, with grip force, stroke, finger geometry, guide loads, cycle time, thermal duty, and robot payload all needing to pass with margin. The decisive inputs are the friction coefficient, the safety factor, and the worst-case acceleration. The friction coefficient in particular should be measured rather than assumed. Datasheet values must be read carefully, including whether force is per jaw or total, the reference finger length, and the conditions behind any recommended workpiece mass. Documenting the assumptions and confirming the result with slip, dynamic, thermal, and power-loss tests turns a calculation into a reliable specification. All numeric values in the worked example are illustrative and must be replaced by the actual product data and application measurements.

**Related Topics**

- Finger and jaw design: materials, pads, prisms, and quick-change systems
- Friction measurement and surface treatments for gripping
- Force calibration and verification of electric grippers with load cells
- Gripper diagnostics and condition data for monitoring grip quality
- Thermal modeling and duty-cycle derating of electric actuators
- Robot payload, inertia, and tool center point (TCP) configuration
- Form-fit and adaptive gripper design for variable parts
- Soft, compliant, and force-limited gripping for fragile objects
- Collaborative gripper safety and ISO/TS 15066 force limits
- Connector, cable, and IP rating selection for gripper installations