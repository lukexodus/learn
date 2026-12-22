## Lead Screws, Ball Screws, and Rack and Pinion Drives


### Role in End-Effector Design

Electric end effectors (parallel and centering grippers, screwdriving heads, dispensing and press-fit tools, Z-compensators, tool-changer locking mechanisms) are driven by rotary motors: stepper, brushless DC, brushed DC, or servo. Most useful end-effector motions are linear, such as jaw stroke, tool plunge, or clamp travel. A **rotary-to-linear transmission** therefore sits between the motor and the load. Three families dominate:

- **Lead screws** (also called power screws or sliding screws): a threaded shaft and a nut in sliding thread contact.
- **Ball screws**: a threaded shaft and a nut with recirculating rolling balls in the thread grooves.
- **Rack and pinion drives**: a toothed gear (pinion) meshing with a straight toothed bar (rack).

The choice among them sets the achievable force, speed, stiffness, positioning accuracy, backlash, holding behaviour on power loss, size, noise, and cost.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="900" height="340" role="img" aria-label="Rotary-to-Linear Drive Mechanisms (svg_diagram)">
<title>Rotary-to-Linear Drive Mechanisms (svg_diagram)</title>
<rect width="900" height="340" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#222222">Rotary-to-Linear Drive Mechanisms (svg_diagram)</text>
<line x1="305" y1="50" x2="305" y2="320" stroke="#cfd8dc" />
<line x1="605" y1="50" x2="605" y2="320" stroke="#cfd8dc" />
<g transform="translate(20,50)" font-family="Arial, sans-serif" font-size="13" fill="#222222">
<rect x="0" y="70" width="50" height="60" fill="#cfd8dc" stroke="#455a64" />
<text x="25" y="104" text-anchor="middle">Motor</text>
<rect x="50" y="88" width="200" height="24" fill="#eceff1" stroke="#455a64" />
<line x1="60" y1="88" x2="68" y2="112" stroke="#455a64" />
<line x1="74" y1="88" x2="82" y2="112" stroke="#455a64" />
<line x1="88" y1="88" x2="96" y2="112" stroke="#455a64" />
<line x1="102" y1="88" x2="110" y2="112" stroke="#455a64" />
<line x1="116" y1="88" x2="124" y2="112" stroke="#455a64" />
<line x1="130" y1="88" x2="138" y2="112" stroke="#455a64" />
<line x1="144" y1="88" x2="152" y2="112" stroke="#455a64" />
<line x1="158" y1="88" x2="166" y2="112" stroke="#455a64" />
<line x1="172" y1="88" x2="180" y2="112" stroke="#455a64" />
<line x1="186" y1="88" x2="194" y2="112" stroke="#455a64" />
<line x1="200" y1="88" x2="208" y2="112" stroke="#455a64" />
<line x1="214" y1="88" x2="222" y2="112" stroke="#455a64" />
<line x1="228" y1="88" x2="236" y2="112" stroke="#455a64" />
<rect x="120" y="72" width="44" height="56" fill="#ffcc80" stroke="#e65100" />
<text x="142" y="64" text-anchor="middle">Nut</text>
<line x1="100" y1="150" x2="190" y2="150" stroke="#1565c0" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="145" y="168" text-anchor="middle">linear travel</text>
<text x="125" y="200" text-anchor="middle" font-weight="bold" font-size="15">Lead Screw</text>
<text x="125" y="220" text-anchor="middle">Sliding thread contact</text>
<text x="125" y="238" text-anchor="middle">Efficiency about 20-60 %</text>
<text x="125" y="256" text-anchor="middle">Often self-locking</text>
</g>
<g transform="translate(320,50)" font-family="Arial, sans-serif" font-size="13" fill="#222222">
<rect x="0" y="70" width="50" height="60" fill="#cfd8dc" stroke="#455a64" />
<text x="25" y="104" text-anchor="middle">Motor</text>
<rect x="50" y="88" width="200" height="24" fill="#eceff1" stroke="#455a64" />
<line x1="60" y1="88" x2="68" y2="112" stroke="#455a64" />
<line x1="74" y1="88" x2="82" y2="112" stroke="#455a64" />
<line x1="88" y1="88" x2="96" y2="112" stroke="#455a64" />
<line x1="102" y1="88" x2="110" y2="112" stroke="#455a64" />
<line x1="172" y1="88" x2="180" y2="112" stroke="#455a64" />
<line x1="186" y1="88" x2="194" y2="112" stroke="#455a64" />
<line x1="200" y1="88" x2="208" y2="112" stroke="#455a64" />
<line x1="214" y1="88" x2="222" y2="112" stroke="#455a64" />
<line x1="228" y1="88" x2="236" y2="112" stroke="#455a64" />
<rect x="120" y="72" width="44" height="56" fill="#ffcc80" stroke="#e65100" />
<circle cx="128" cy="88" r="4" fill="#607d8b" />
<circle cx="142" cy="88" r="4" fill="#607d8b" />
<circle cx="156" cy="88" r="4" fill="#607d8b" />
<circle cx="128" cy="112" r="4" fill="#607d8b" />
<circle cx="142" cy="112" r="4" fill="#607d8b" />
<circle cx="156" cy="112" r="4" fill="#607d8b" />
<path d="M128,72 C128,50 156,50 156,72" fill="none" stroke="#e65100" stroke-width="2" />
<text x="142" y="40" text-anchor="middle">Ball nut with return path</text>
<line x1="100" y1="150" x2="190" y2="150" stroke="#1565c0" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="145" y="168" text-anchor="middle">linear travel</text>
<text x="125" y="200" text-anchor="middle" font-weight="bold" font-size="15">Ball Screw</text>
<text x="125" y="220" text-anchor="middle">Rolling contact via recirculating balls</text>
<text x="125" y="238" text-anchor="middle">Efficiency about 90-96 %</text>
<text x="125" y="256" text-anchor="middle">Back-drivable, stiff, precise</text>
</g>
<g transform="translate(620,50)" font-family="Arial, sans-serif" font-size="13" fill="#222222">
<circle cx="100" cy="90" r="34" fill="#eceff1" stroke="#455a64" />
<circle cx="100" cy="90" r="38" fill="none" stroke="#455a64" stroke-width="8" stroke-dasharray="9.95 9.95" />
<text x="100" y="94" text-anchor="middle">Pinion</text>
<path d="M 100 38 A 52 52 0 0 1 152 90" fill="none" stroke="#1565c0" stroke-width="2" marker-end="url(#arr)" />
<text x="156" y="52" text-anchor="start">T, theta</text>
<line x1="20" y1="136" x2="180" y2="136" stroke="#e65100" stroke-width="8" stroke-dasharray="9.95 9.95" />
<rect x="20" y="140" width="160" height="20" fill="#ffcc80" stroke="#e65100" />
<text x="100" y="154" text-anchor="middle">Rack</text>
<line x1="40" y1="180" x2="160" y2="180" stroke="#1565c0" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="100" y="198" text-anchor="middle">linear travel</text>
<text x="100" y="228" text-anchor="middle" font-weight="bold" font-size="15">Rack and Pinion</text>
<text x="100" y="248" text-anchor="middle">Gear-tooth mesh, long stroke</text>
<text x="100" y="266" text-anchor="middle">Efficiency about 90-98 %</text>
<text x="100" y="284" text-anchor="middle">Back-drivable, backlash control needed</text>
</g>
</svg>

```mermaid
flowchart LR
    M["Motor and Encoder"] --> G["Gearhead (optional)"]
    G --> C["Coupling"]
    C --> S["Screw or Pinion"]
    S --> N["Nut or Rack"]
    N --> J["Carriage with Jaw or Tool"]
    J --> W["Workpiece"]
```

### Core Kinematics and Statics

#### Lead, Pitch, and Starts

For a screw, **pitch** $p$ is the axial distance between adjacent thread crests. **Lead** $L$ is the axial distance travelled per one revolution. For a screw with $n_s$ thread starts:

$$L = n_s \, p$$

Linear position, velocity, and ideal force follow from the motor angle $\theta$ (rad), angular speed $\omega$ (rad/s), and torque $T$:

$$x = \frac{L\,\theta}{2\pi}, \qquad v = \frac{L\,\omega}{2\pi}$$



$$F = \frac{2\pi\,\eta\,T}{L}$$

where $\eta$ is the transmission efficiency. The required motor speed is $n = 60\,v/L$ in rpm when $v$ and $L$ share length units per second and per revolution. A larger lead gives more speed per revolution but lower force per unit torque.

A rack and pinion is the same relationship with an "effective lead" equal to one pinion circumference:

$$L_{eff} = \pi\, m\, z = \pi\, d$$

where $m$ is the module (mm), $z$ the pinion tooth count, and $d = m z$ the pitch diameter.

#### Helix Angle, Efficiency, and Self-Locking (Sliding Screws)

With mean thread diameter $d_m$, the **helix angle** $\lambda$ is:

$$\tan\lambda = \frac{L}{\pi\, d_m}$$

For a thread with flank half-angle $\alpha$ (15° for ISO trapezoidal, 14.5° for Acme), the effective friction coefficient is $\mu' = \mu/\cos\alpha$. Ignoring collar friction, the driving efficiency is:

$$\eta = \frac{\tan\lambda\,(1 - \mu'\tan\lambda)}{\tan\lambda + \mu'}$$

When the load drives the screw (back-driving), the efficiency is:

$$\eta' = \frac{1 - \mu'/\tan\lambda}{1 + \mu'\tan\lambda}$$

A negative $\eta'$ means the screw cannot be back-driven. The screw is **self-locking** when $\tan\lambda < \mu'$. Self-locking screws necessarily have efficiency below about 50%, and the cutoff drops further as friction grows.

#### Torque Budget

The motor must supply steady load torque, friction, and acceleration torque:

$$T_{motor} = \frac{F\,L}{2\pi\,\eta} + T_{bearing} + T_{preload} + J_{total}\,\alpha_{acc}$$

with the reflected inertia of a translating mass $m$ given by:

$$J_{load} = m\left(\frac{L}{2\pi}\right)^2$$

and $J_{total}$ including the motor rotor, coupling, screw, and reflected load. For duty cycles, the root-mean-square torque $T_{rms} = \sqrt{\sum T_i^2 t_i / \sum t_i}$ must stay below the motor's continuous rating. The peak torque must stay below its peak rating at the operating speed.

**Key Points**

- Lead is the single most important selection parameter. It trades speed, force per unit torque, resolution per step, and reflected inertia.
- Reflected load inertia scales with $L^2$. Halving the lead cuts it by 4×.
- Efficiency is not the same in both directions. Self-locking depends on back-drive efficiency, not forward efficiency.

### Lead Screws

#### Construction and Thread Forms

A lead screw has a rolled, whirled, cut, or ground threaded shaft and a nut that slides along the thread flanks. Force is transmitted by sliding contact over the whole engaged thread surface.

| Thread Form | Included Flank Angle | Standard | Characteristics |
| --- | --- | --- | --- |
| Trapezoidal (Tr) | 30° | ISO 2901–2904, DIN 103 | Most common metric form; tolerant of wear and manufacturing variation |
| Acme | 29° | ASME B1.5 | Common inch form; stub Acme variants for shorter engagement |
| Square | ~0° | Non-standardised | Highest sliding efficiency, harder to manufacture, no wear compensation |
| Buttress | Asymmetric | Various | Optimised for high load in one direction (presses, clamps) |

The metric designation $Tr\,D \times L\,P\,p$ gives major diameter, lead, and pitch. For example, Tr10×4P2 is a 10 mm major diameter, 4 mm lead, 2 mm pitch (two-start) screw. High-lead multi-start screws trade self-locking for speed and efficiency.

#### Nut Materials

| Nut Material | Typical Behaviour | Typical Use in End Effectors |
| --- | --- | --- |
| Bronze (e.g., aluminium bronze or phosphor bronze) | Good load and heat capacity, needs lubrication, $\mu$ roughly 0.08–0.20 when lubricated | Higher-load clamps, press tools |
| Acetal (POM) | Low cost, self-lubricating, quiet | Light-duty grippers |
| PTFE-filled and engineered polymers (e.g., PEEK or iglide-type compounds) | Dry running, low friction, low noise, lower load and temperature limits | Clean, lubricant-free or food-grade environments |
| Steel on steel | High wear and galling risk | Avoid except with hardened, lubricated, heavy-duty designs |

Friction coefficients are material-pair, finish, speed, and temperature dependent. Always use the manufacturer's data for sizing.

#### Wear and the PV Limit

Sliding wear is governed by contact pressure $P$ and sliding velocity $V$. Manufacturers publish a maximum $PV$ product per nut material. The thread contact pressure is approximately:

$$P = \frac{F}{\pi\, d_m\, h\, Z}$$

with $h$ the thread engagement height and $Z = L_{nut}/p$ the number of engaged turns. The sliding velocity at the mean diameter is $V \approx \pi\, d_m\, n/60$ (with consistent units). Exceeding the material's $PV$ limit causes rapid wear, softening, or melting of polymer nuts. Duty cycle matters because heat is generated continuously during motion.

#### Backlash and Anti-Backlash Nuts

**Backlash** is the axial free play between nut and screw when the load direction reverses. It causes position error and reduced repeatability, particularly for open-loop or motor-side-encoder control. Common countermeasures:

- Spring-loaded split nuts with axial preload.
- Radially compensating polymer nuts with a spring or flexible fingers.
- Dual-nut designs with a spacer or adjustment screw.

Preload removes play but raises drag torque and wear rate, so preload should be only as large as needed.

#### Typical Characteristics

- Efficiency is roughly 20–60%, depending on lead, material, and lubrication.
- Self-locking is common for single-start, small-lead screws. This gives power-off grip retention in many grippers.
- Operation is quiet and smooth, and the design is compact and cheap.
- Wear is progressive, so backlash grows over life.
- Lead accuracy of rolled screws is moderate and is rarely the dominant error in grippers.
- Duty cycle and sustained speed are limited by sliding heat generation.

**Example**: Effect of lead on a Tr10 screw with $d_m = 9$ mm, $\mu = 0.15$ (so $\mu' \approx 0.155$), under a 200 N axial load and a 600 rpm motor:

| Lead (mm) | Helix Angle | Efficiency | Torque for 200 N | Speed at 600 rpm | Self-Locking? |
| --- | --- | --- | --- | --- | --- |
| 2 (1-start) | 4.05° | 31.0% | 0.206 N·m | 20 mm/s | Yes |
| 4 (2-start) | 8.05° | 46.6% | 0.273 N·m | 40 mm/s | Marginal ($\tan\lambda \approx 0.141$ vs $\mu' \approx 0.155$) |
| 8 (4-start) | 15.77° | 61.7% | 0.413 N·m | 80 mm/s | No |

Doubling the lead doubles speed but raises torque, and removes self-locking once $\tan\lambda$ exceeds $\mu'$. Values are computed from the formulas above with collar friction omitted.

### Ball Screws

#### Construction

A ball screw replaces sliding contact with **rolling contact**. Hardened steel balls circulate in helical grooves (raceways) between the screw and a ball nut. A recirculation path returns balls from the end of the loaded circuit back to its start so the nut can travel unlimited stroke.

- **Recirculation styles**: internal return (deflector or bridge, compact), external tube, and end-cap return.
- **Groove profiles**: circular arc (two-point contact, lower friction) and Gothic arch (four-point contact, better backlash and preload control, higher friction).
- **Manufacturing**: ground screws (precision, positioning grade) and rolled screws (transport grade, cheaper, lower lead accuracy).
- **Designation**: a "1605" screw is 16 mm nominal diameter with 5 mm lead.

Ball screws are available in miniature sizes (a few millimetres in diameter) for gripper-scale actuators and in large sizes for tool-carrying Z axes.

#### Efficiency and Back-Driving

Rolling contact gives an effective friction coefficient of roughly 0.003–0.01 and a forward efficiency of roughly 90–96%. Reverse efficiency is similar, so a ball screw **cannot self-lock**. Vertical axes and any end effector that must hold a load on power loss need a **brake** (motor brake, or a spring-applied, power-off holding brake) or an additional locking element.

Holding torque against a static load is approximately $T_{hold} = F\,L\,\eta'/(2\pi)$.

#### Preload

**Preload** is an internal axial force that removes play and raises stiffness. It is typically achieved by:

- Oversized balls in a single nut (low cost, moderate preload).
- Double nuts separated by a spacer or shim.
- Offset-lead (lead-shift) single or double nut designs.
- Spring preload (lower stiffness, accommodates thermal growth).

Preload is commonly kept at or below roughly 10% of the dynamic load rating (manufacturer-dependent). It adds drag torque approximated by:

$$T_{p} \approx \frac{K_p\,F_p\,L}{2\pi}$$

where $F_p$ is the preload force and $K_p$ is a vendor-specific coefficient (commonly around 0.05). Higher preload increases stiffness but shortens life and raises heat.

#### Accuracy Grades

Ball screw lead accuracy is graded under ISO 3408 and JIS B1192. Representative travel variation per 300 mm (approximate values):

| Grade (JIS) | Type | Approx. Error per 300 mm |
| --- | --- | --- |
| C0 | Ground, ultra-precision | ~3.5 µm |
| C1 | Ground | ~5 µm |
| C3 | Ground, precision | ~8 µm |
| C5 | Ground | ~18 µm |
| C7 | Rolled (transport) | ~50 µm |

Grade selection should reflect required positioning accuracy and whether closed-loop correction (encoder, linear scale, or calibration) is available.

#### Life Rating

Under ISO 14728-1, the **dynamic load rating** $C_a$ is the constant axial load at which 90% of a group of identical screws survive $10^6$ revolutions. Basic life in revolutions is:

$$L_{10} = \left(\frac{C_a}{f_w\,F_m}\right)^3 \times 10^6$$

where $f_w$ is a load-condition factor (approximately 1.0–1.2 for smooth operation, rising with shock and vibration). For varying loads, the equivalent mean load is:

$$F_m = \left(\frac{\sum F_i^3\, n_i\, t_i}{\sum n_i\, t_i}\right)^{1/3}$$

Life in travel distance is $L_{10}\cdot L$, and in hours is $L_{10}/(60\,n)$. Static loads are checked against the **static load rating** $C_{0a}$ to avoid brinelling (permanent raceway deformation).

#### Speed, Critical Speed, and Buckling

Three limits govern a ball screw:

1. **Critical speed** (whirling): the rotational speed at which the screw's first bending mode resonates. A practical formula, with the root diameter $d_r$ and the unsupported length $L_c$ in mm, is:

$$n_c = \alpha \cdot 10^7 \cdot \frac{d_r}{L_c^2} \cdot S_f$$

with $S_f \approx 0.8$ and $\alpha$ depending on end support: 3.4 (fixed–free), 9.7 (simple–simple), 15.1 (fixed–simple), 21.9 (fixed–fixed).

2. **DN value**: the product of nominal diameter (mm) and rotational speed (rpm). Typical vendor limits are around 70,000 for standard nuts, with high-speed designs rated higher. This limit is set by ball-to-ball impact and recirculation capacity.
3. **Buckling** (compressive axial load):

$$P_{cr} = \eta_b\,\frac{\pi^2 E I}{L_c^2}, \qquad I = \frac{\pi\, d_r^4}{64}$$

with $\eta_b$ = 0.25 (fixed–free), 1.0 (simple–simple), 2.0 (fixed–simple), 4.0 (fixed–fixed) and a safety factor typically at least 2.

#### Stiffness and Thermal Growth

Axial system stiffness is the series combination of components:

$$\frac{1}{K_{total}} = \frac{1}{K_{screw}} + \frac{1}{K_{nut}} + \frac{1}{K_{bearing}} + \frac{1}{K_{housing}}$$

The shaft contribution is approximately $K_{screw} = \pi\, d_r^2 E / (4\,L_s)$, where $L_s$ is the shaft length between the nut and the fixed support. Stiffness is lowest when the nut is farthest from the fixed end.

Steel screws expand with temperature at $\Delta L = \alpha_T\,L\,\Delta T$, with $\alpha_T \approx 11.5 \times 10^{-6}$ per °C. A 400 mm steel screw warming by 10 °C grows about 46 µm. Fixed–fixed arrangements need pre-tension to avoid thermal buckling or overload.

#### Typical Characteristics

- High efficiency, low heat generation, and continuous-duty capability.
- High stiffness, excellent repeatability, and low or zero backlash when preloaded.
- No self-locking, which usually requires a brake.
- Sensitivity to contamination (chips, dust, adhesive) and to lubrication starvation.
- Higher cost than lead screws.
- Susceptible to false brinelling and ball skidding in very short-stroke, high-acceleration oscillation.

### Rack and Pinion Drives

#### Geometry and Kinematics

A **pinion** (spur or helical gear) rolls along a **rack** (a gear of infinite pitch radius). Key geometric relationships:

- Circular pitch: $p_c = \pi\, m$
- Pinion pitch diameter: $d = m\, z$
- Linear travel per pinion revolution: $\pi\, m\, z$
- Tangential force at the mesh: $F_t = 2T/d = 2T/(m\,z)$

Standard parameters are a 20° pressure angle and a metric module. A full-depth 20° pinion needs about 17 teeth to avoid undercut without profile shift. Smaller tooth counts require profile-shifted designs.

**Helical racks** run more quietly and smoothly and carry more load, but produce an axial thrust on the pinion shaft $F_a = F_t \tan\beta$ (with helix angle $\beta$), which must be absorbed by pinion bearings.

#### Tooth Strength Check

A first-pass check uses the Lewis bending relation:

$$\sigma = \frac{F_t}{b\,m\,Y}$$

where $b$ is the face width and $Y$ the Lewis form factor (about 0.32 for a 20-tooth, 20° pinion). Multiply the nominal tangential force by application and dynamic factors, then compare against the material's allowable bending stress. Detailed designs should use ISO 6336 or AGMA methods, including contact (pitting) stress.

#### Backlash Control

Gear meshes need some backlash to avoid binding. Backlash is removed or controlled by:

- **Split (scissor) pinions**: two half-pinions spring-loaded in opposite rotational directions.
- **Dual pinions with bias torque**: two pinions on separate motors (or one motor plus a preloaded gear train) pushing in opposite directions, as in master/slave electronic preload.
- **Adjustable centre distance** with tapered or helical racks.
- **Closed-loop correction**: a linear encoder at the load.

#### Typical Characteristics

- Efficiency about 90–98% for lubricated, well-aligned meshes.
- Back-drivable (not self-locking), so a brake or a self-locking gearhead stage may be required.
- Long or unlimited stroke by butting rack segments.
- High speed capability. Effective "lead" (the pinion circumference) is large, so moderate motor speeds produce fast linear motion.
- High reflected inertia, since $J_{load} = m (d/2)^2$.
- Moderate positioning accuracy, governed by rack quality grade (ISO 1328 families) and backlash control.
- Lower stiffness than a preloaded ball screw, because of tooth compliance and pinion shaft deflection.

#### Rack and Pinion in Grippers

A common electric parallel gripper uses **one pinion between two opposed racks**. Each rack carries one jaw. Rotating the pinion by $\theta$ moves each jaw by $r\theta$ (with $r = d/2$), so the total opening change is $2r\theta$. With pinion torque $T$ and efficiency $\eta$, the force on each jaw is:

$$F_{jaw} = \frac{\eta\, T}{d}$$

Gears give synchronous, symmetric jaw motion without a second leadscrew thread, but backlash adds jaw-position uncertainty that must be controlled for precise grip force or centring.

### Mounting and Support Configurations

#### Drive Arrangements

| Arrangement | Description | Typical Use |
| --- | --- | --- |
| Rotating screw, translating nut | Motor spins the screw, nut is restrained against rotation and carries the load | Most grippers, tool Z axes |
| Rotating nut, fixed screw | Nut is spun by a motor (often hollow-shaft) and travels along a fixed screw | Compact in-line actuators |
| Nut-in-rotor (integrated linear actuator) | Nut is built into a hollow rotor; the screw translates | Compact stepper-based linear actuators (captive, non-captive, and external-linear variants) |
| Dual-hand (left/right) screw | One shaft with opposing threads drives two nuts symmetrically | Centring grippers |

Translating nuts need **anti-rotation** from linear guides or rails, not from the screw. Mount the nut with a floating or compliant connection to avoid side-load and binding caused by misalignment.

#### Screw End Support (Ball and Lead Screws)

- **Fixed–free**: motor-end bearing pair only, cantilevered. Simplest and common for short-stroke end effectors. Lowest critical speed and buckling resistance.
- **Fixed–simple**: paired angular-contact bearings at the fixed end and a single radial bearing at the other. Standard for longer or faster screws.
- **Fixed–fixed**: highest critical speed and stiffness. Needs tensioning or thermal compensation.

Angular-contact bearings with a contact angle of 60° and a preloaded duplex arrangement are commonly used at the fixed end for axial rigidity. Flexible or bellows couplings between motor and screw isolate small misalignment.

**Example**: Three ways to build a one-motor centring gripper:

| Concept | Mechanism | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Left/right thread screw | One screw, two nuts on opposite-hand threads | Compact, self-locking possible, no gears | Needs matched thread halves; backlash on both sides |
| Rack and pinion | Pinion between two racks | Fast, symmetric, back-drivable | Backlash, gear noise, no self-lock |
| Screw with linkage or wedge | Screw drives a wedge or toggle linkage | High force multiplication, small stroke | Non-linear force-stroke curve |

### Comparison

Ranges are representative engineering heuristics [Inference]. Verify against vendor datasheets, as values vary strongly with size, grade, and lubrication.

| Attribute | Lead Screw | Ball Screw | Rack and Pinion |
| --- | --- | --- | --- |
| Efficiency | ~20–60% | ~90–96% | ~90–98% |
| Self-locking | Often (low lead) | No | No |
| Backlash | Moderate, grows with wear; anti-backlash nut available | Near zero when preloaded | Moderate, needs mitigation |
| Positioning precision | Fair to good | Very good (ground, preloaded) | Fair to good |
| Stiffness | Moderate | High | Moderate |
| Load capacity | Moderate | High | Moderate to high (face width, module) |
| Speed capability | Low to moderate (heat, PV limit) | High (limited by critical speed and DN) | High |
| Stroke length | Short to medium | Short to long (critical speed limits) | Long or unlimited |
| Reflected inertia | Low | Low | Higher |
| Noise | Low | Moderate | Moderate to high |
| Contamination tolerance | Good | Poor without sealing | Moderate |
| Cost | Low | High | Low to moderate |

### Sizing and Selection Workflow

1. Define stroke, peak and holding force, speed profile, accuracy, duty cycle, mounting orientation, environment, and power-off behaviour.
2. Choose the lead (or pinion diameter) to meet speed with a motor operating in its efficient speed range: $L = 60\,v/n$.
3. Compute the load torque from $F\,L/(2\pi\eta)$. Add bearing, seal, and preload drag.
4. Compute total inertia and acceleration torque. Keep the load-to-motor inertia ratio within the motor or driver recommendation, commonly in the range of a few to about ten to one for servo systems (vendor-dependent).
5. Compare peak and RMS torque against the motor's torque-speed curve with a safety margin.
6. Check screw-specific limits: PV (lead screws), life, critical speed, DN, and buckling (ball screws), and tooth strength (rack and pinion).
7. Check stiffness against the allowable position error under load.
8. Plan holding, brake, and safety behaviour on power loss.

```mermaid
flowchart TD
    A["Define stroke, force, speed, precision, duty cycle"] --> B{"Hold load with power off?"}
    B -- Yes --> C{"Modest load and speed, cost sensitive?"}
    C -- Yes --> LS["Lead screw (self-locking)"]
    C -- No --> BSB["Ball screw plus brake"]
    B -- No --> D{"Long stroke or high speed needed?"}
    D -- Yes --> RP["Rack and pinion"]
    D -- No --> E{"High precision, stiffness, or duty cycle?"}
    E -- Yes --> BS["Preloaded ball screw"]
    E -- No --> LS2["Lead screw with anti-backlash nut"]
```

### Worked Calculation

The following Python script implements the key sizing relations. The numbers are illustrative, not manufacturer data.

```python
import math

def lead_screw(F_N, lead_mm, dm_mm, mu, half_angle_deg=15.0):
    """Sliding screw: helix angle, efficiency, drive torque, self-locking check."""
    mu_eff = mu / math.cos(math.radians(half_angle_deg))
    tan_lam = lead_mm / (math.pi * dm_mm)
    eta = tan_lam * (1 - mu_eff * tan_lam) / (tan_lam + mu_eff)
    torque_Nm = F_N * lead_mm / (2 * math.pi * eta) / 1000.0
    return math.degrees(math.atan(tan_lam)), eta, torque_Nm, tan_lam < mu_eff

def ball_screw_torque(F_N, lead_mm, eta=0.90):
    return F_N * lead_mm / (2 * math.pi * eta) / 1000.0

def ball_screw_life(Ca_N, Fm_N, fw, lead_mm, rpm):
    rev = (Ca_N / (fw * Fm_N)) ** 3 * 1e6
    return rev, rev * lead_mm / 1e6, rev / (rpm * 60.0)   # rev, km, hours

ALPHA  = {"fixed-free": 3.4, "simple-simple": 9.7, "fixed-simple": 15.1, "fixed-fixed": 21.9}
BUCKLE = {"fixed-free": 0.25, "simple-simple": 1.0, "fixed-simple": 2.0, "fixed-fixed": 4.0}

def critical_speed_rpm(dr_mm, L_mm, mount, safety=0.8):
    return safety * ALPHA[mount] * 1e7 * dr_mm / L_mm**2

def buckling_load_N(dr_mm, L_mm, mount, E_MPa=206e3):
    I = math.pi * dr_mm**4 / 64.0
    return BUCKLE[mount] * math.pi**2 * E_MPa * I / L_mm**2

def rack_pinion(module_mm, z, torque_Nm, eta=0.95):
    d = module_mm * z
    travel = math.pi * d
    F_single = eta * 2 * torque_Nm * 1000.0 / d
    F_opposed = F_single / 2.0
    return d, travel, F_single, F_opposed

def reflected_inertia(mass_kg, effective_lead_mm):
    return mass_kg * (effective_lead_mm / 1000.0 / (2 * math.pi)) ** 2

lam, eta, T, locks = lead_screw(200, 2.0, 9.0, 0.15)
print(f"Tr10x2 lead screw : helix {lam:.2f} deg, efficiency {eta*100:.1f} %, torque {T:.3f} N*m, self-locking {locks}")
print(f"Ball screw (0.90) : torque {ball_screw_torque(200, 2.0):.3f} N*m")
rev, km, hrs = ball_screw_life(6000, 1500, 1.2, 5.0, 500)
print(f"1605-class life   : {rev/1e6:.2f}e6 rev, {km:.1f} km, {hrs:.1f} h")
nc = critical_speed_rpm(13.0, 400, "fixed-simple")
print(f"Critical speed    : {nc:.0f} rpm (SF 0.8), DN-limited speed {70000/16:.0f} rpm")
print(f"Buckling load     : {buckling_load_N(13.0, 400, 'fixed-simple')/1000:.1f} kN")
d, trav, Fs, Fo = rack_pinion(1.0, 20, 0.5)
print(f"Rack and pinion   : d {d:.1f} mm, travel {trav:.2f} mm/rev, single rack {Fs:.2f} N, opposed {Fo:.2f} N/jaw")
print(f"Jaw rotation for 20 mm/jaw: {math.degrees(20/(d/2)):.1f} deg")
print(f"Reflected inertia : screw {reflected_inertia(2, 5):.2e}, rack {reflected_inertia(2, trav):.2e} kg*m^2")
```

**Output**

```plaintext
Tr10x2 lead screw : helix 4.05 deg, efficiency 31.0 %, torque 0.206 N*m, self-locking True
Ball screw (0.90) : torque 0.071 N*m
1605-class life   : 37.04e6 rev, 185.2 km, 1234.6 h
Critical speed    : 9815 rpm (SF 0.8), DN-limited speed 4375 rpm
Buckling load     : 35.6 kN
Rack and pinion   : d 20.0 mm, travel 62.83 mm/rev, single rack 47.50 N, opposed 23.75 N/jaw
Jaw rotation for 20 mm/jaw: 114.6 deg
Reflected inertia : screw 1.27e-06, rack 2.00e-04 kg*m^2
```

**Interpretation**

- The Tr10×2 screw needs about 0.21 N·m for 200 N, nearly three times the ball screw's 0.07 N·m, but it self-locks and holds the grip when power is removed.
- For the 16 mm ball screw, the DN limit (about 4,375 rpm) is far more restrictive than critical speed (about 9,800 rpm), so the DN limit governs.
- The rack and pinion's effective lead (62.8 mm/rev) makes its reflected inertia about 158 times that of the 5 mm lead screw for the same 2 kg moving mass. This matters for acceleration torque and servo tuning.

### Control and Sensing Considerations

- **Force from motor current**: $F \approx 2\pi\,\eta\,K_t\,I/L$ (with $K_t$ the motor torque constant and $I$ the current). Lead screw efficiency varies with speed, temperature, wear, lubrication, and direction, so current-based force estimation is approximate. Use a load cell or strain-gauge sensing when force must be accurate.
- **Hard-stop homing**: drive slowly into a mechanical stop and detect a current or following-error threshold. Limit the current so the screw, nut, and stop are not overstressed.
- **Backlash compensation**: approach target positions from a consistent direction, or use a linear scale or load-side encoder (dual-loop control).
- **Stepper-driven screws**: stepper resonance and lost steps can cause positioning errors. Microstepping and closed-loop stepper drives mitigate this.
- **Power-loss behaviour**: self-locking lead screws retain grip. Ball screws and racks need brakes, or fail-safe mechanisms such as a spring-applied holding brake. For vertical axes and personnel-safety functions, do not rely on friction alone. Follow applicable machine and robot safety standards (for example ISO 10218 for industrial robots, and ISO/TS 15066 for collaborative gripping force limits).
- **Soft-landing and force limiting**: collaborative and delicate-part grippers need limited force and speed. The low effective inertia of small-lead screws helps.

### Lubrication, Contamination, and Environment

- **Lead screws**: light grease or oil for bronze nuts. Polymer nuts often run dry or with minimal specified lubricant. Over-lubrication can attract debris.
- **Ball screws**: lithium-soap grease or oil, with periodic relubrication per the manufacturer. Use wipers, seals, or bellows in dusty or chip-laden environments.
- **Rack and pinion**: grease or oil on the mesh. Enclose or shield from debris where possible.
- **Cleanroom and vacuum**: use low-outgassing lubricants (for example PFPE-based greases) or dry-lubricated components. Evaluate particle generation.
- **Food and medical**: use compliant lubricants and washdown-rated materials.
- **Temperature**: polymer nuts and greases have limited temperature ranges. Thermal growth of steel screws affects preload and accuracy.

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Typical Remedy |
| --- | --- | --- |
| Growing backlash (lead screw) | Thread or nut wear | Replace nut, use wear-compensating nut, reduce PV |
| Nut overheating or melting | PV limit exceeded, no lubrication | Lower speed or duty cycle, larger lead or diameter, better material |
| Binding or stalling | Misalignment, side load, over-preload | Add floating coupling or nut mount, use guides, reduce preload |
| Screw whip or vibration at speed | Operating near critical speed | Reduce speed, shorten unsupported length, change end supports |
| Ball screw noise, rough running | Contamination, lubrication loss, damaged returns | Clean, relubricate, replace nut, add seals |
| Raceway indentation (brinelling) | Shock or overload | Limit peak load, add soft stops |
| Load drifts or drops at power-off | Back-drivable drive, no brake | Add brake, use self-locking stage |
| Position error after reversal | Backlash or compliance | Preload, one-direction approach, dual-loop control |
| Tooth wear or pitting (rack) | Overload, poor lubrication, misalignment | Larger module or face width, hardened teeth, correct alignment |
| Lost steps (stepper drive) | Torque margin too low, resonance | Larger motor or lead change, closed-loop drive |

### Design Best Practices

- Select lead from speed and torque limits first, then verify resolution and inertia.
- Keep the load and screw axis well supported with linear guides. Screws should carry axial load, not bending or side loads.
- Use a floating or flexure connection between nut and carriage to tolerate misalignment.
- Choose self-locking only if the design truly needs power-off holding, and verify that vibration does not back-drive a marginal lead.
- Do not exceed critical speed, DN, or buckling margins. Apply safety factors.
- Specify preload and backlash requirements explicitly. Preload adds friction and heat.
- Plan lubrication, sealing, and maintenance intervals during design.
- Account for thermal growth in long or precise screws.
- Validate force and holding behaviour on the real mechanism. Vendor efficiency data may differ from field conditions, so behaviour may vary.

**Conclusion**

Lead screws, ball screws, and rack and pinion drives convert rotary motor output into linear end-effector motion, each with a distinct trade profile. Lead screws are compact, quiet, inexpensive, and often self-locking, which suits grippers that must hold on power loss. Ball screws offer high efficiency, stiffness, and precision for demanding tools and continuous duty, at higher cost and with a need for brakes and clean operation. Rack and pinion drives offer long stroke and high speed with simple geometry, but require backlash management and attention to reflected inertia. Sound selection rests on matching lead or effective lead to the speed and torque budget, verifying life, critical speed, and strength limits, and planning for backlash, holding behaviour, and environment.

**Related Topics**

- Planetary roller screws and inverted roller screws
- Belt-and-pulley and cable drives for end effectors
- Linear motors and voice-coil actuators
- Gearheads: planetary, harmonic, and worm stages for motor-to-screw coupling
- Motor selection: stepper, BLDC, and servo torque-speed matching
- Linear guides, cross-roller bearings, and anti-rotation design
- Gripper force control, current sensing, and load-cell integration
- Brakes, fail-safe holding, and back-drive protection
- Wedge, toggle, and cam mechanisms for force amplification
- Lubrication and sealing for cleanroom, vacuum, and washdown environments