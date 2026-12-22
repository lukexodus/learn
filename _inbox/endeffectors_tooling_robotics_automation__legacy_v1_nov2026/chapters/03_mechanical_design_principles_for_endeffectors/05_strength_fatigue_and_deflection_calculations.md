## Strength, Fatigue, and Deflection Calculations


### Purpose and Scope

An end-effector (gripper, vacuum tool, welding torch holder, screwdriving spindle, tool changer, or custom fixture) is a structure that is repeatedly accelerated, loaded, and unloaded at the tip of a robot arm. Three calculations decide whether it survives and performs:

- **Strength:** the peak stress in any section must stay below the material's yield or ultimate limit with an adequate safety factor.
- **Fatigue:** repeated stress cycles, which are inherent in pick-and-place duty, can crack parts at stresses far below yield.
- **Deflection (stiffness):** elastic deformation of fingers, plates, and mounts degrades positioning accuracy, grip force, and dynamic response.

Weight is a competing constraint. Every kilogram of tooling subtracts from the robot's rated payload and raises the inertial loads the tool must carry. Good end-effector design therefore means the lightest structure that satisfies all three checks.

**Key Points**

- Deflection or stiffness often governs before strength does, especially in lightweight aluminum, polymer, and composite tooling.
- Fatigue often governs over static strength because end-effectors commonly see $10^7$ to $10^8$ load cycles in their service life.
- Inertial (acceleration) loads usually exceed the static weight of the payload and must be included in every load case.
- Stress concentrations at fillets, holes, threads, and clamp edges are the typical crack initiation sites.
- All calculations below use a consistent unit set: N, mm, MPa ($1\ \text{MPa}=1\ \text{N/mm}^2$), and GPa converted to MPa where needed.

### Design Workflow

```mermaid
flowchart TD
    A[Define duty cycle and load cases] --> B[Compute static, inertial, and process loads]
    B --> C[Select material and cross-section]
    C --> D[Static strength check]
    D --> E[Deflection and stiffness check]
    E --> F[Natural frequency check]
    F --> G[Fatigue check]
    G --> H{All margins met?}
    H -- No --> C
    H -- Yes --> I[Validate with FEA and physical test]
    I --> J[Document assumptions and safety factors]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img">
<rect width="640" height="300" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Cantilever Gripper Finger: Load and Deflection (svg_diagram)</text>
<rect x="40" y="90" width="20" height="120" fill="#999999" stroke="#444444" />
<line x1="40" y1="105" x2="28" y2="117" stroke="#444444" />
<line x1="40" y1="130" x2="28" y2="142" stroke="#444444" />
<line x1="40" y1="155" x2="28" y2="167" stroke="#444444" />
<line x1="40" y1="180" x2="28" y2="192" stroke="#444444" />
<rect x="60" y="140" width="440" height="20" fill="none" stroke="#888888" stroke-dasharray="6,4" />
<path d="M60,150 C250,150 400,170 500,215" fill="none" stroke="#1f77b4" stroke-width="4" />
<line x1="500" y1="115" x2="500" y2="208" stroke="#c0392b" stroke-width="3" marker-end="url(#arrowhead)" />
<text x="512" y="125" font-family="Arial, sans-serif" font-size="13" fill="#c0392b">P (grip force at pad)</text>
<line x1="540" y1="150" x2="540" y2="215" stroke="#333333" />
<line x1="534" y1="150" x2="546" y2="150" stroke="#333333" />
<line x1="534" y1="215" x2="546" y2="215" stroke="#333333" />
<text x="552" y="187" font-family="Arial, sans-serif" font-size="13" fill="#333333">δ tip</text>
<line x1="60" y1="262" x2="500" y2="262" stroke="#333333" />
<line x1="60" y1="256" x2="60" y2="268" stroke="#333333" />
<line x1="500" y1="256" x2="500" y2="268" stroke="#333333" />
<text x="280" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#333333">L (finger length)</text>
<text x="70" y="82" font-family="Arial, sans-serif" font-size="13" fill="#333333">Root: M = P·L, σ max = K t · M·c / I</text>
<text x="300" y="132" font-family="Arial, sans-serif" font-size="12" fill="#888888">undeformed (dashed)</text>
<text x="300" y="196" font-family="Arial, sans-serif" font-size="12" fill="#1f77b4">deformed shape</text>
</svg>

### Load Identification

#### Load Sources

| Load source | Typical cause | Typical effect on structure |
| --- | --- | --- |
| Payload weight | Gravity on carried part | Bending moment and shear at flange and fingers |
| Inertial load | Robot acceleration/deceleration | Multiplies effective weight; direction changes through the path |
| Grip reaction | Actuator force on part | Bending in fingers, preload in guides, stress in jaw body |
| Process force | Screwdriving torque, press-fit, deburring, welding cable drag | Torsion, axial thrust, moments |
| Impact/collision | Mis-pick, crash into fixture | Short-duration overload; can exceed 10× static load |
| Environmental | Thermal expansion, vacuum, vibration | Secondary stresses, resonance |

#### Inertial Loading

For a payload of mass $m$ under a peak acceleration $a$ (the worst-case vector sum of the robot's linear acceleration and gravity), the equivalent force is:

$$F = m\,(g + a)$$

where $g = 9.81\ \text{m/s}^2$. The moment produced at the tool flange by a center of gravity (CG) offset $L$ from the flange is:

$$M = F\,L = m\,(g+a)\,L$$

Rotational acceleration $\alpha$ adds an inertial torque $T = J\alpha$ where $J$ is the mass moment of inertia of the tooling plus payload about the rotation axis. The robot manufacturer's payload specification (mass, CG offset, and inertia limits) must be satisfied independently of the structural checks here.

#### Friction (Force-Fit) Grip Force

For a gripper holding a part by friction with $n$ contact pads, friction coefficient $\mu$, and safety factor $S$, the required normal force per contact is:

$$F_g = \frac{S\,m\,(g+a)}{\mu\,n}$$

Form-fit (shape-matched) grips reduce the required normal force because the part geometry resists motion directly. Typical friction coefficients vary widely with pad material and surface condition (polyurethane on dry steel is often quoted around 0.3 to 0.6 and oily surfaces much lower), so verify with tests on the actual part.

#### Vacuum Holding Force

The theoretical holding force of a vacuum cup of area $A$ at differential pressure $\Delta P$ is:

$$F_h = \Delta P \, A$$

For a cup pulling the part in tension (cup on top of a lifted part), require $F_h \ge S\,m\,(g+a)$. For a cup on a vertical surface (friction-limited), require $\mu F_h \ge S\,m\,(g+a)$. Safety factors for vacuum handling are commonly higher for the friction-limited case, and vendors publish required values [Inference: typical ranges of roughly 1.5 to 2 for tension-type holds and 2 to 4 for friction-type holds; use the vendor's stated factor].

#### Impact Loads

For a mass falling or moving through height $h$ onto a structure with static deflection $\delta_{st}$ under the mass's weight, the dynamic deflection (and force and stress) is amplified by:

$$n_{dyn} = 1 + \sqrt{1 + \frac{2h}{\delta_{st}}}$$

A suddenly applied load with $h = 0$ gives $n_{dyn} = 2$. Collision protection devices (breakaway or overload couplings) should trip below the load that would damage the tool or the robot flange.

### Materials and Allowables

**Typical room-temperature handbook values** (vary with temper, product form, and supplier; verify against certified material data):

| Material | $E$ (GPa) | $S_y$ (MPa) | $S_{ut}$ (MPa) | Density (kg/m³) | Notes |
| --- | --- | --- | --- | --- | --- |
| Aluminum 6061-T6 | 68.9 | 276 | 310 | 2700 | Common for plates and brackets; fatigue strength about 96.5 MPa at $5\times10^8$ cycles |
| Aluminum 7075-T6 | 71.7 | 503 | 572 | 2810 | High strength for fingers; fatigue strength about 159 MPa at $5\times10^8$ cycles; notch-sensitive |
| Steel 1045 cold-drawn | 205 | 530 | 630 | 7850 | Shafts, pins |
| Stainless 304 annealed | 193 | 215 | 505 | 8000 | Washdown and food environments |
| Titanium Ti-6Al-4V annealed | 113.8 | 880 | 950 | 4430 | High specific strength; cost and machining difficulty |
| CFRP laminate | Layup-dependent | Brittle (no yield) | Layup-dependent | about 1500 to 1600 | Excellent stiffness-to-weight; use laminate test data |
| PA12 (SLS printed) | about 1.7 | Not well defined | about 48 | about 930 to 1010 | Time-dependent behavior (creep, relaxation); anisotropic |

Aluminum alloys have no true fatigue endurance limit, so a fatigue strength at a stated cycle count (commonly $5\times10^8$) is used instead.

### Static Strength Calculations

#### Section Properties

| Section | Second moment $I$ | Section modulus $S = I/c$ | Polar moment $J$ |
| --- | --- | --- | --- |
| Rectangle ($b$ wide, $h$ deep) | $\dfrac{b h^3}{12}$ | $\dfrac{b h^2}{6}$ | Use tables or FEA |
| Solid circle (diameter $d$) | $\dfrac{\pi d^4}{64}$ | $\dfrac{\pi d^3}{32}$ | $\dfrac{\pi d^4}{32}$ |
| Hollow tube (outer $D$, inner $d$) | $\dfrac{\pi (D^4-d^4)}{64}$ | $\dfrac{\pi (D^4-d^4)}{32D}$ | $\dfrac{\pi (D^4-d^4)}{32}$ |

Because bending stiffness scales with depth cubed, doubling the depth of a finger in the bending plane raises its stiffness eightfold for a 2× mass increase (when width is held constant). Hollow tubes and ribbed or pocketed webs therefore give the best stiffness-to-weight ratio.

#### Basic Stress Formulas

$$\sigma_{axial} = \frac{F}{A} \qquad \sigma_{bend} = \frac{M\,c}{I} = \frac{M}{S} \qquad \tau_{torsion} = \frac{T\,r}{J}$$

Transverse shear: $\tau_{max} = \dfrac{3V}{2A}$ for a rectangle and $\dfrac{4V}{3A}$ for a solid circle, where $V$ is the shear force. Shear is usually small compared with bending in slender fingers but matters in short, stubby jaws, pins, and clevis lugs.

Pin shear: average $\tau = F/A_{pin}$ for single shear and $F/(2A_{pin})$ for double shear. Bearing (crushing) stress on a pin hole: $\sigma_b = F/(d\,t)$.

#### Combined Stress and Safety Factor

For ductile metals under combined normal stress $\sigma$ and shear stress $\tau$, the distortion-energy (von Mises) equivalent stress is:

$$\sigma_{vm} = \sqrt{\sigma^2 + 3\tau^2}$$

and the static safety factor against yielding is:

$$n_y = \frac{S_y}{\sigma_{vm}}$$

For brittle materials (cast iron, ceramics, CFRP), use ultimate strength with an appropriate failure criterion (maximum normal stress, Mohr–Coulomb, or laminate criteria such as Tsai–Wu).

#### Stress Concentrations

Geometric discontinuities raise local stress above the nominal value:

$$\sigma_{max} = K_t\,\sigma_{nom}$$

Approximate theoretical factors: a small circular hole in a wide plate under tension gives $K_t \approx 3$; shoulder fillets give $K_t \approx 1.5$ to $3$ depending on the ratio of fillet radius to thickness. Increasing fillet radii at finger roots and avoiding sharp internal corners is among the most effective low-cost improvements. For ductile materials under static load, $K_t$ is often neglected because local yielding redistributes stress, but it must always be applied for fatigue (as the fatigue notch factor $K_f$ described later) and for brittle materials.

#### Contact Stress

For a sphere or rounded tooth of effective radius $R$ pressed on a flat with force $F$, the Hertz peak contact pressure is:

$$p_{max} = \left(\frac{6\,F\,E^{*2}}{\pi^3 R^2}\right)^{1/3}, \qquad \frac{1}{E^*} = \frac{1-\nu_1^2}{E_1} + \frac{1-\nu_2^2}{E_2}$$

This governs wear and denting at hard-point contacts such as locating pins, serrated jaw teeth, and ball-lock tool changer balls.

#### Bolted Joints at the Tool Flange

For a preloaded bolt with cross-sectional stress area $A_t$ and proof strength $S_p$:

- Proof load: $F_p = A_t S_p$.
- Recommended preload: $F_i \approx 0.75\,F_p$ (reusable joints) to $0.90\,F_p$ (permanent joints).
- Tightening torque: $T \approx K\,F_i\,d$, with nut factor $K \approx 0.2$ for typical dry or lightly lubricated threads (varies considerably with lubrication and finish).
- Joint stiffness constant: $C = \dfrac{k_b}{k_b+k_m}$, where $k_b$ is bolt stiffness and $k_m$ is clamped-member stiffness. Typical values for $C$ lie between about 0.1 and 0.3.
- Bolt load under external tension $P$: $F_b = F_i + C\,P$.
- Joint load: $F_m = F_i - (1-C)\,P$, and separation begins when $P = F_i/(1-C)$.

For a bolt group resisting a moment $M$ about a centroid, the tensile force in the most distant bolt (rigid-flange approximation, preload-dominated joint) is:

$$P_{max} = \frac{M\,r_{max}}{\sum r_i^2}$$

Transverse (shear) loads should be carried by friction from the clamping force or by dowel pins, not by bolt threads. Standard robot tool flanges (such as ISO 9409-1 patterns) specify bolt size and pitch-circle diameter, and the permissible static moments are defined by the robot and flange manufacturer.

### Deflection and Stiffness Calculations

#### Beam Deflection Formulas

Let $E$ = elastic modulus, $I$ = second moment of area, $L$ = length.

| Case | Max deflection $\delta_{max}$ | Max slope $\theta_{max}$ | Max moment |
| --- | --- | --- | --- |
| Cantilever, end load $P$ | $\dfrac{P L^3}{3EI}$ | $\dfrac{P L^2}{2EI}$ | $P L$ |
| Cantilever, uniform load $w$ (force per length) | $\dfrac{w L^4}{8EI}$ | $\dfrac{w L^3}{6EI}$ | $\dfrac{w L^2}{2}$ |
| Cantilever, end moment $M_0$ | $\dfrac{M_0 L^2}{2EI}$ | $\dfrac{M_0 L}{EI}$ | $M_0$ |
| Simply supported, center load $P$ | $\dfrac{P L^3}{48EI}$ | $\dfrac{P L^2}{16EI}$ | $\dfrac{P L}{4}$ |
| Simply supported, uniform load $w$ | $\dfrac{5 w L^4}{384EI}$ | $\dfrac{w L^3}{24EI}$ | $\dfrac{w L^2}{8}$ |
| Fixed–fixed, center load $P$ | $\dfrac{P L^3}{192EI}$ | 0 at ends | $\dfrac{P L}{8}$ |
| Fixed–fixed, uniform load $w$ | $\dfrac{w L^4}{384EI}$ | 0 at ends | $\dfrac{w L^2}{12}$ |

Superposition applies for linear elastic behavior: compute each load separately and add. For stepped or complex shapes, use Castigliano's theorem, moment-area methods, or finite element analysis (FEA). The formulas assume slender beams (Euler–Bernoulli); for short, deep beams (length-to-depth below roughly 8 to 10), shear deflection adds materially and Timoshenko beam theory or FEA is preferred.

#### Axial, Torsional, and Thermal Deflection

$$\delta_{axial} = \frac{F\,L}{A\,E} \qquad \phi_{twist} = \frac{T\,L}{G\,J} \qquad \delta_{thermal} = \alpha\,\Delta T\,L$$

where $G$ is the shear modulus and $\alpha$ the coefficient of thermal expansion. Thermal growth matters for welding and hot-part handling tools and for mixed-material assemblies (aluminum on steel).

#### Series Stiffness (Compliance Chain)

An end-effector is a chain of elastic elements (flange, adapter plate, gripper body, guide play, finger, pad). For elements in series, compliances add:

$$\frac{1}{k_{total}} = \sum_i \frac{1}{k_i}$$

The most compliant element dominates, so stiffening already-stiff parts yields little benefit. Identify the weakest link first.

#### Tool-Center-Point Error from Angular Deflection

Angular deflection $\theta$ at an intermediate joint or interface is amplified by the distance to the tool center point (TCP):

$$\delta_{TCP} \approx \theta\,L_{TCP}$$

Small compliance at a mounting interface or gripper guide therefore produces a much larger error at a long finger tip. Where positional accuracy matters, minimize overhang length.

#### Gripper Guide Load Ratings

Parallel and angular grippers specify maximum permissible static forces and moments on their jaw guides. A common combined-load check has the form:

$$\frac{F_z}{F_{z,max}} + \frac{M_x}{M_{x,max}} + \frac{M_y}{M_{y,max}} + \frac{M_z}{M_{z,max}} \le 1$$

The exact form, the axes, and the finger-length derating of grip force vary by manufacturer; use the datasheet's definition.

#### Natural Frequency

A cantilevered finger or tool with a tip mass $M_t$ and beam mass $m_b$ behaves approximately as a single-degree-of-freedom oscillator:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k}{m_{eff}}}, \qquad k = \frac{3EI}{L^3}, \qquad m_{eff} = M_t + \frac{33}{140}\,m_b$$

Low natural frequency causes residual vibration after rapid moves, which lengthens settling time and cycle time. A common rule of thumb is to keep the first natural frequency several times above the dominant frequency content of the robot's motion profile [Inference: a factor of roughly 3 to 5 is frequently used, but the adequate margin depends on the robot controller and path planning].

### Fatigue Calculations

#### Cycle Counting

Estimate the lifetime cycle count $N$ from the duty cycle. For a 3 s cycle time, 20 h/day, 330 days/year, over 10 years:

$$N = \frac{3600}{3}\times 20 \times 330 \times 10 \approx 7.9\times 10^{7}\ \text{cycles}$$

Count each stress reversal. A single pick-and-place can include an open–close grip cycle, an acceleration–deceleration cycle, and a payload on–off cycle, each with a different stress range. For irregular loading histories, use rainflow cycle counting (for example, as described in ASTM E1049) to extract equivalent cycles.

#### Stress-Life Method

The stress-life approach compares the alternating stress amplitude $\sigma_a$ to the fatigue strength of the component. For steels, the endurance limit of a small polished rotating-beam specimen is estimated as:

$$S_e' \approx 0.5\,S_{ut} \quad (S_{ut} \le 1400\ \text{MPa}), \qquad S_e' \approx 700\ \text{MPa} \quad (S_{ut} > 1400\ \text{MPa})$$

For aluminum, titanium, and polymers, use published fatigue strength at a stated life, or test data.

The corrected endurance limit for the actual part uses Marin modification factors:

$$S_e = k_a\,k_b\,k_c\,k_d\,k_e\,k_f\,S_e'$$

| Factor | Meaning | Typical values |
| --- | --- | --- |
| $k_a$ | Surface finish | $k_a = a\,S_{ut}^{\,b}$ with $S_{ut}$ in MPa: ground $a=1.58,\ b=-0.085$; machined/cold-drawn $a=4.51,\ b=-0.265$; hot-rolled $a=57.7,\ b=-0.718$; as-forged $a=272,\ b=-0.995$ (steel correlations) |
| $k_b$ | Size | $1.24\,d_e^{-0.107}$ for $2.79 \le d_e \le 51$ mm; $1.51\,d_e^{-0.157}$ for $51 < d_e \le 254$ mm. For rectangular non-rotating sections, $d_e = 0.808\sqrt{h\,b}$ |
| $k_c$ | Load type | Bending 1; axial 0.85; torsion 0.59 |
| $k_d$ | Temperature | 1 at room temperature; reduce at elevated temperature |
| $k_e$ | Reliability | 50%: 1.000; 90%: 0.897; 95%: 0.868; 99%: 0.814; 99.9%: 0.753; 99.99%: 0.702 |
| $k_f$ | Miscellaneous (corrosion, residual stress, coatings) | Application-specific, often 1 absent data |

#### Fatigue Notch Factor

The effective stress concentration in fatigue is lower than the theoretical $K_t$ because of notch sensitivity $q$:

$$K_f = 1 + q\,(K_t - 1), \qquad q = \frac{1}{1+\sqrt{a_N}/\sqrt{r}}$$

where $r$ is the notch radius in mm and $\sqrt{a_N}$ is the Neuber constant. For steels in bending or axial loading, a commonly used fit with $S_{ut}$ in MPa is $\sqrt{a_N} = 0.246 - 3.08\times10^{-3}S_{ut} + 1.51\times10^{-5}S_{ut}^2 - 2.67\times10^{-8}S_{ut}^3$ (in $\sqrt{\text{mm}}$). Notch sensitivity data for aluminum, titanium, and printed materials should come from literature or testing.

#### Mean Stress Correction

Pick-and-place loading rarely reverses fully; it typically cycles between zero and a peak (a mean stress equal to the amplitude). Define $\sigma_a = (\sigma_{max}-\sigma_{min})/2$ and $\sigma_m = (\sigma_{max}+\sigma_{min})/2$. Common failure criteria for ductile metals:

| Criterion | Safety factor $n_f$ | Character |
| --- | --- | --- |
| Modified Goodman | $\dfrac{1}{n_f} = \dfrac{\sigma_a}{S_e} + \dfrac{\sigma_m}{S_{ut}}$ | Conservative; widely used for design |
| Soderberg | $\dfrac{1}{n_f} = \dfrac{\sigma_a}{S_e} + \dfrac{\sigma_m}{S_y}$ | Most conservative |
| Gerber | $n_f\dfrac{\sigma_a}{S_e} + \left(n_f\dfrac{\sigma_m}{S_{ut}}\right)^2 = 1$ | Fits ductile test data on average; less conservative |

A first-cycle yield check ($\sigma_{max} < S_y$ with a safety factor, using the Langer line) should accompany any fatigue criterion.

For combined loading, form equivalent von Mises alternating and mean stresses with the fatigue notch factors applied to each component:

$$\sigma_a' = \sqrt{(K_f\sigma_{a})^2 + 3(K_{fs}\tau_{a})^2}, \qquad \sigma_m' = \sqrt{(K_f\sigma_{m})^2 + 3(K_{fs}\tau_{m})^2}$$

Then evaluate the chosen mean-stress criterion with $\sigma_a'$ and $\sigma_m'$.

#### Finite Life and Variable Amplitude

For finite life between roughly $10^3$ and $10^6$ cycles, the S–N curve is approximated by Basquin's relation:

$$S_f = a_B\,N^{b_B}, \qquad a_B = \frac{(f\,S_{ut})^2}{S_e}, \qquad b_B = -\frac{1}{3}\log_{10}\!\left(\frac{f\,S_{ut}}{S_e}\right)$$

where $f$ is the fraction of $S_{ut}$ that the fatigue strength reaches at $10^3$ cycles (roughly 0.77 to 0.9 for steels). Solving for life: $N = (\sigma_a/a_B)^{1/b_B}$.

For multiple stress levels, Palmgren–Miner linear damage accumulation gives:

$$D = \sum_i \frac{n_i}{N_i}$$

where $n_i$ is the applied cycles at stress level $i$ and $N_i$ is the cycles to failure at that level. Failure is predicted near $D = 1$. Because real damage accumulation depends on load sequence and has considerable scatter, many design practices use a reduced critical damage sum; the value should follow the governing standard or internal design rules.

#### Fatigue of Fasteners

Bolt fatigue is driven by the alternating portion of the bolt load, which is a small fraction $C$ of the external load variation when the joint is properly preloaded. For an external load cycling between 0 and $P_{max}$:

$$\sigma_a = \frac{C\,P_{max}}{2A_t}, \qquad \sigma_i = \frac{F_i}{A_t}, \qquad \sigma_m = \sigma_a + \sigma_i$$

With a Goodman line passing through the bolt endurance limit and anchored at preload stress, the fatigue safety factor is:

$$n_f = \frac{S_e\,(S_{ut}-\sigma_i)}{S_{ut}\,\sigma_a + S_e\,(\sigma_m - \sigma_i)}$$

Typical fully corrected endurance limits for rolled-thread ISO metric bolts (sizes M5 to M36) are approximately 129 MPa for class 8.8, 162 MPa for class 10.9, and 190 MPa for class 12.9. Typical $S_{ut}$ values for these classes are about 830, 1040, and 1220 MPa, with proof strengths of about 600, 830, and 970 MPa (representative values for small to medium sizes; verify against the fastener standard). Insufficient preload is the main cause of bolt fatigue failure in tooling joints, since it lets the bolt carry the full alternating load.

#### Material and Process Considerations

- **Aluminum:** No endurance limit; design to the fatigue strength at the target life ($5\times10^8$ cycles is a common reference). Surface treatments such as hard anodizing can reduce fatigue strength because of the brittle oxide layer [Inference: the magnitude of the reduction depends on alloy, coating thickness, and process].
- **Additively manufactured metals:** As-built surface roughness, internal porosity, anisotropy, and residual stress can substantially reduce fatigue performance relative to wrought material. Machining critical surfaces, heat treatment or hot isostatic pressing, and coupon testing are commonly needed [Inference: the size of the knockdown is process- and machine-specific].
- **Polymers (including printed plastics):** Strength and stiffness are time-, temperature-, and humidity-dependent. Creep (increasing strain under constant stress) and stress relaxation (decaying stress under constant strain) can loosen press fits and reduce clamp forces over time. Use time-dependent modulus data and keep working stresses a small fraction of short-term strength; test the actual printed orientation.
- **Composites:** Fatigue behavior is dominated by delamination and matrix cracking and is highly layup-dependent. Use laminate-level test data and design against interlaminar stress at bonded inserts and bolt holes.
- **Compliant (flexure) fingers:** Design so that peak flexure stress, including notch effects, stays below the fatigue strength at the required cycle count, because these hinges flex every cycle.

### Safety Factors

Safety factors cover uncertainty in loads, material properties, manufacturing, and analysis. The ranges below are common engineering practice rather than regulatory limits [Inference]:

| Situation | Typical factor |
| --- | --- |
| Static, ductile metal, well-known loads | 1.5 to 2 on yield |
| Static, uncertain loads or consequences of failure high | 2 to 3 on yield |
| Brittle material or composite | 2 to 4 or more on ultimate/first-ply failure |
| Infinite-life fatigue (Goodman) | 1.5 to 2.5 |
| Gripper holding force (friction or vacuum) | Per vendor/application; often 2 or more |
| Overhead lifting or personnel-safety-critical | Governed by applicable machinery and lifting standards, usually considerably higher |

Safety-related requirements for robot end-effectors, including retaining the load on loss of power or air pressure and hazards from sharp or moving tool parts, are addressed in robot safety standards such as ISO 10218 and, for collaborative applications, ISO/TS 15066. Always check the current edition applicable to your jurisdiction.

### Worked Calculations

**Example: Parallel Gripper Finger (Strength, Deflection, Fatigue)**

Design data:

- Payload mass $m = 2\ \text{kg}$, peak acceleration $a = 5\ \text{m/s}^2$.
- Two fingers, one friction pad each ($n=2$), $\mu = 0.3$, safety factor $S = 2$.
- Finger: 7075-T6 ($E = 71{,}700$ MPa, $S_y = 503$ MPa, $S_{ut} = 572$ MPa, fatigue strength about 159 MPa at $5\times10^8$ cycles), cantilever length $L = 60$ mm, thickness in the closing direction $h = 8$ mm, width $b = 15$ mm.
- Root fillet with assumed $K_t = 2.0$ and $K_f = 1.8$ [Inference: $K_f$ is an assumed value for illustration; derive from notch geometry and test data in practice].

Step 1: Required grip force per finger.

$$F_g = \frac{2 \times 2 \times (9.81+5)}{0.3 \times 2} = \frac{59.24}{0.6} \approx 98.7\ \text{N}$$

Step 2: Section properties and nominal root stress.

$$I = \frac{15 \times 8^3}{12} = 640\ \text{mm}^4, \qquad c = 4\ \text{mm}$$



$$M = 98.7 \times 60 = 5924\ \text{N·mm}, \qquad \sigma_1 = \frac{5924 \times 4}{640} \approx 37.0\ \text{MPa}$$

The payload's friction load per finger ($m(g+a)/2 = 14.81$ N) bends the finger in the perpendicular plane, where $I' = 8 \times 15^3/12 = 2250\ \text{mm}^4$ and $c' = 7.5$ mm:

$$\sigma_2 = \frac{14.81 \times 60 \times 7.5}{2250} \approx 2.96\ \text{MPa}$$

Both stresses act in the finger's axial direction and add at the critical corner: $\sigma_{nom} \approx 40.0$ MPa. Transverse shear is small (about 1.2 MPa), so $\sigma_{vm} \approx \sigma_{nom}$.

Step 3: Static strength with the stress concentration applied conservatively.

$$\sigma_{max} = 2.0 \times 40.0 = 80\ \text{MPa}, \qquad n_y = \frac{503}{80} \approx 6.3$$

(With $K_f = 1.8$ in the output below, the value is 7.0; the more conservative $K_t$ gives 6.3.) Static strength is not critical.

Step 4: Tip deflection and slope.

$$\delta = \frac{98.7 \times 60^3}{3 \times 71{,}700 \times 640} \approx 0.155\ \text{mm}, \qquad \theta = \frac{98.7 \times 60^2}{2 \times 71{,}700 \times 640} \approx 0.00387\ \text{rad} \approx 0.22^\circ$$

Each finger loses about 0.155 mm of closing stroke, and the pad tilts by 0.22°. Whether this is acceptable depends on the part tolerance and pad compliance.

Step 5: Fatigue (the load cycles from 0 to peak each pick, so $R = 0$).

$$\sigma_a = \sigma_m = \frac{K_f\,\sigma_{nom}}{2} = \frac{1.8 \times 40.0}{2} \approx 36.0\ \text{MPa}$$

Marin factors: $k_a = 0.8$ (machined finish; assumed for aluminum [Inference]), $d_e = 0.808\sqrt{8 \times 15} = 8.85$ mm giving $k_b = 1.24 \times 8.85^{-0.107} \approx 0.982$, $k_c = 1$ (bending), $k_d = 1$, $k_e = 0.814$ (99% reliability):

$$S_e = 159 \times 0.8 \times 0.982 \times 1 \times 1 \times 0.814 \approx 101.7\ \text{MPa}$$

Goodman:

$$\frac{1}{n_f} = \frac{36.0}{101.7} + \frac{36.0}{572} \approx 0.417 \quad\Rightarrow\quad n_f \approx 2.4$$

The finger is adequate for roughly $8\times10^7$ cycles at 99% reliability under these assumptions. Since the static margin is large, the finger could be lightened (a shallower section, pockets, or a hollow profile) until deflection or fatigue becomes the limit.

**Example: Tool Flange Bolt Group**

Design data: 5 kg tool with a CG 150 mm from the flange face, peak acceleration $20\ \text{m/s}^2$, four class 8.8 M6 bolts ($A_t = 20.1\ \text{mm}^2$, $S_p = 600$ MPa, $S_{ut} = 830$ MPa, $S_e = 129$ MPa) on a 50 mm pitch circle, joint constant $C = 0.2$ (assumed), nut factor $K = 0.2$, preload at 75% of proof.

$$M = 5 \times (9.81+20) \times 0.15 \approx 22.36\ \text{N·m}$$

Treating the moment as resisted by the two bolts on the loaded axis at $r = 25$ mm (the other two lie on the neutral axis):

$$P_{max} = \frac{22{,}357 \times 25}{2 \times 25^2} \approx 447\ \text{N per bolt}$$

Preload and torque:

$$F_i = 0.75 \times 600 \times 20.1 = 9045\ \text{N}, \qquad T = 0.2 \times 9045 \times 6 \approx 10{,}850\ \text{N·mm} \approx 10.9\ \text{N·m}$$

Checks:

$$n_{sep} = \frac{F_i}{P_{max}(1-C)} = \frac{9045}{447 \times 0.8} \approx 25.3$$



$$n_{proof} = \frac{A_t S_p - F_i}{C\,P_{max}} = \frac{3015}{89.4} \approx 33.7$$



$$\sigma_a = \frac{0.2 \times 447}{2 \times 20.1} \approx 2.23\ \text{MPa}, \qquad \sigma_i = \frac{9045}{20.1} = 450\ \text{MPa}$$



$$n_f = \frac{129\,(830-450)}{830 \times 2.23 + 129 \times 2.23} \approx 23$$

The joint has ample margin under this load. Check the transverse force (about 149 N plus any process torque) against frictional capacity or add dowel pins, and verify against the robot manufacturer's flange moment rating.

### Python Reference Implementation

The code below is an illustrative calculator for the worked examples. Results depend on the inputs and assumptions entered, so verify against independent calculations before relying on them for design.

```python
import math

G = 9.81  # m/s^2

# ---------- Section properties (mm units) ----------
def rect_I(b, h):
    """Second moment of area of a rectangle; h is the depth in the bending direction."""
    return b * h**3 / 12.0

def tube_I(D, d):
    return math.pi * (D**4 - d**4) / 64.0

# ---------- Loads ----------
def required_grip_force(m, a, mu, n_contacts, S):
    """Normal force per contact (N) for a friction grip."""
    return S * m * (G + a) / (mu * n_contacts)

# ---------- Beams ----------
def cantilever_tip(P, L, E, I):
    delta = P * L**3 / (3.0 * E * I)
    theta = P * L**2 / (2.0 * E * I)
    return delta, theta

def bending_stress(M, I, c):
    return M * c / I

def von_mises(sigma, tau=0.0):
    return math.sqrt(sigma**2 + 3.0 * tau**2)

# ---------- Fatigue ----------
def equivalent_diameter_rect(b, h):
    return 0.808 * math.sqrt(b * h)

def size_factor_mm(d_e):
    if 2.79 <= d_e <= 51:
        return 1.24 * d_e ** -0.107
    if 51 < d_e <= 254:
        return 1.51 * d_e ** -0.157
    raise ValueError("Equivalent diameter outside tabulated range")

def goodman_nf(sig_a, sig_m, Se, Sut):
    return 1.0 / (sig_a / Se + sig_m / Sut)

# ---------- Bolted joint ----------
def bolt_check(P_max, At, Sp, Sut, Se, d, C=0.2, K=0.2, preload_frac=0.75):
    Fi = preload_frac * Sp * At
    sig_i = Fi / At
    sig_a = C * P_max / (2.0 * At)
    n_f = Se * (Sut - sig_i) / (sig_a * (Sut + Se))   # sigma_m - sigma_i = sigma_a
    n_sep = Fi / (P_max * (1.0 - C))
    n_proof = (Sp * At - Fi) / (C * P_max)
    torque_Nm = K * Fi * d / 1000.0
    return Fi, torque_Nm, sig_a, n_f, n_sep, n_proof

if __name__ == "__main__":
    # --- Gripper finger example (N, mm, MPa) ---
    F = required_grip_force(m=2.0, a=5.0, mu=0.3, n_contacts=2, S=2.0)
    b, h, L, E = 15.0, 8.0, 60.0, 71700.0
    I1, I2 = rect_I(b, h), rect_I(h, b)
    sig = bending_stress(F * L, I1, h / 2) + \
          bending_stress(2.0 * (G + 5.0) / 2 * L, I2, b / 2)
    delta, theta = cantilever_tip(F, L, E, I1)
    Kf, Sy, Sut = 1.8, 503.0, 572.0
    d_e = equivalent_diameter_rect(b, h)
    Se = 159.0 * 0.8 * size_factor_mm(d_e) * 1.0 * 1.0 * 0.814
    sig_a = sig_m = Kf * sig / 2.0
    print(f"Grip force per finger : {F:.2f} N")
    print(f"Nominal root stress   : {sig:.2f} MPa")
    print(f"Tip deflection        : {delta:.3f} mm")
    print(f"Tip slope             : {math.degrees(theta):.3f} deg")
    print(f"Static n_y (Kf)       : {Sy / (Kf * sig):.2f}")
    print(f"Corrected Se          : {Se:.1f} MPa")
    print(f"Goodman n_f           : {goodman_nf(sig_a, sig_m, Se, Sut):.2f}")

    # --- Flange bolt example ---
    M = 5.0 * (G + 20.0) * 0.15              # N*m
    P_max = (M * 1000.0) * 25.0 / (2 * 25.0**2)
    Fi, T, sa, nf, nsep, nproof = bolt_check(P_max, 20.1, 600.0, 830.0, 129.0, 6.0)
    print(f"Moment at flange      : {M:.2f} N*m")
    print(f"Max bolt tension P    : {P_max:.1f} N")
    print(f"Preload / torque      : {Fi:.0f} N / {T:.2f} N*m")
    print(f"Bolt sigma_a          : {sa:.2f} MPa")
    print(f"n_f / n_sep / n_proof : {nf:.1f} / {nsep:.1f} / {nproof:.1f}")
```

**Output**

Approximate values, rounded (small differences can arise from rounding and platform):

```plaintext
Grip force per finger : 98.73 N
Nominal root stress   : 39.99 MPa
Tip deflection        : 0.155 mm
Tip slope             : 0.222 deg
Static n_y (Kf)       : 6.99
Corrected Se          : 101.7 MPa
Goodman n_f           : 2.40
Moment at flange      : 22.36 N*m
Max bolt tension P    : 447.2 N
Preload / torque      : 9045 N / 10.85 N*m
Bolt sigma_a          : 2.22 MPa
n_f / n_sep / n_proof : 23.0 / 25.3 / 33.7
```

### Verification: FEA and Testing

Hand calculations give a fast first estimate. Finite element analysis and testing confirm complex geometry and boundary conditions.

- **Linear static FEA:** Use it for stress hot spots and stiffness. Refine the mesh at fillets and holes until the peak stress converges; singularities at sharp re-entrant corners or point loads give stresses that grow without bound with mesh refinement and should not be read directly.
- **Boundary conditions:** Model bolted interfaces and contacts realistically (bonded, frictional, or bolt-preload contacts) because over-constraining artificially stiffens the model.
- **Modal analysis:** Confirm the first natural frequencies against hand estimates and the robot's motion content.
- **Fatigue FEA:** Combine FEA stress results with an S–N curve and the load cycle definition, applying the same Marin and notch corrections used in hand calculations.
- **Physical testing:** Static proof-load tests, deflection measurement with dial gauges or laser sensors, strain-gauge measurements during real cycles, and accelerated life tests on prototypes. Testing is essential for printed, composite, and welded structures.

### Common Failure Modes and Mitigations

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Finger cracks at the root | Sharp fillet, high alternating stress | Increase fillet radius, add depth, shot-peen or polish, check $K_f$ |
| Bolt loosening or fatigue at flange | Insufficient preload, vibration | Specify torque and verify it, use proper bolt class, add locking features, use dowel pins for shear |
| Excessive finger deflection | Long, thin fingers | Increase depth (cubic effect), shorten overhang, switch to a stiffer material |
| Grip force loss at long finger length | Guide moment rating exceeded | Use the datasheet's derating chart, shorten fingers, use a larger gripper |
| Jaw guide wear or play | Overload moments, contamination | Respect moment ratings, add covers, schedule inspection |
| Pad slip | Low $\mu$, oil, underestimated acceleration | Increase $\mu$ or grip force, use form-fit geometry, reduce acceleration |
| Printed part creep | Sustained stress in polymer | Lower stress, reinforce with metal inserts, use fiber-filled or higher-temperature polymers |
| Crash damage | Mispicks or collisions | Fit a breakaway collision sensor or overload coupling set below damage load |
| Resonance and long settling time | Low stiffness-to-mass ratio | Stiffen, lighten tip mass, add damping, adjust motion profile |

### Design Checklist

1. List all load cases (static, peak inertial, process, collision) and the cycle count.
2. Verify the robot payload limits (mass, CG offset, inertia) first.
3. Size grip force for the worst-case acceleration, with a documented safety factor and a verified friction coefficient.
4. Compute static stress at every critical section, including stress concentrations, and check yield with a safety factor.
5. Compute tip deflection, TCP error, and series compliance; compare to tolerance.
6. Estimate the first natural frequency; compare to motion content.
7. Perform a fatigue check with Marin factors, $K_f$, and a mean-stress criterion (and Miner's rule for variable spectra).
8. Check bolted joints for preload, separation, and fatigue.
9. Validate with FEA and testing; record assumptions and margins in the design documentation.

**Conclusion**

Strength, fatigue, and deflection calculations form a layered check on every end-effector. Start with accurate loads (including inertia), size sections for static strength, verify that deflection and natural frequency meet accuracy and cycle-time needs, and then confirm long-term durability through fatigue analysis with realistic stress concentrations, surface and size effects, and mean-stress corrections. In lightweight tooling, stiffness and fatigue usually dominate over static strength, so geometry choices (section depth, fillet radii, overhang length) typically matter more than material strength. Hand calculations frame the design, and FEA and testing validate it.

**Related Topics**

- Topology optimization and lightweighting of end-effector structures
- Finite element modeling of fingers, jaws, and flanges
- Compliant mechanisms and flexure-based gripper design
- Vibration, damping, and residual-vibration suppression in tooling
- Collision protection and overload devices
- Tool changer and ISO 9409-1 flange interface design
- Material selection for tooling (aluminum alloys, titanium, composites, additive manufacturing)
- Fatigue of additively manufactured parts
- Gripper force selection and finger design
- Safety standards for robot end-effectors (ISO 10218, ISO/TS 15066)