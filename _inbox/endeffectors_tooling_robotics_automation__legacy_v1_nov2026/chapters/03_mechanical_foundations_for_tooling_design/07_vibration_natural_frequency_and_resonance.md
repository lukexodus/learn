## Vibration, Natural Frequency, and Resonance


### Purpose and Scope

An end-effector is an elastic structure with mass, stiffness, and a small amount of damping, mounted on the moving tip of a robot arm. Every such structure has natural frequencies at which it vibrates freely, and any periodic or impulsive load near those frequencies is amplified. In tooling, this shows up as:

- **Residual vibration:** the tool keeps oscillating after a fast move, so settling time and cycle time grow.
- **Positioning and process error:** a placed part, screw, dispensed bead, or camera image is displaced or blurred.
- **Grip instability:** parts slip, rattle in the jaws, or swing on compliant vacuum cups.
- **Fatigue damage:** resonant amplification multiplies the dynamic stress, and a resonance at tens of Hz accumulates cycles very quickly.
- **Process problems:** chatter in robotic machining, deburring, and sanding, and noise in force/torque and vision sensors.

This reference covers single- and multi-degree-of-freedom models, estimation of natural frequencies, forced response and resonance, damping and isolation, rotating-tool unbalance, motion shaping, process-induced vibration, the link to fatigue, and measurement and validation.

**Key Points**

- Natural frequency scales as $\sqrt{k/m}$. Stiffening raises it and added mass lowers it, so stiffness-to-mass ratio is the design lever.
- At resonance, amplitude is limited only by damping. The amplification is about $1/(2\zeta)$, which is 10 to 50 for typical lightly damped metal tooling.
- Payload changes the natural frequency. A tool that carries a part can have a first mode 20% or more lower than the same tool empty, and the design must hold for both states.
- Joints, guides, pads, and trapped air are often the softest elements, so they usually set the first mode rather than the beams.
- Keep excitation well away from natural frequencies. Common practice is a frequency ratio below about 0.3 (quasi-static) or above about $\sqrt2$ with margin (isolation), and never inside roughly 0.7 to 1.4 [Inference: these bands are rules of thumb, and the margin depends on damping and consequences].
- Hand formulas give a first estimate. Confirm with finite element modal analysis and an impact test on the prototype.
- Units used throughout are N, mm, MPa, kg, and s unless stated. Frequencies are in Hz ($f=\omega/2\pi$).

### Design Workflow

```mermaid
flowchart TD
    A[Define payload range, motion profile, and process excitations] --> B[Build a frequency map of all excitation sources]
    B --> C[Idealize the structure as SDOF, beam, plate, or MDOF model]
    C --> D[Estimate natural frequencies at minimum and maximum payload]
    D --> E[Assign damping ratio from data or a conservative estimate]
    E --> F{Frequency separation margin met?}
    F -- No --> G[Stiffen, lighten, change speed, add damping, isolate, or shape inputs]
    G --> D
    F -- Yes --> H[Check dynamic stress and fatigue at resonant amplification]
    H --> I[Run FEA modal and harmonic analysis]
    I --> J[Validate with impact test and run-time accelerometer data]
    J --> K[Tune motion profile and document margins]
```

### Vibration Fundamentals

#### Single-Degree-of-Freedom Model

The simplest useful model of a tool is a lumped mass $m$ (tool plus payload, with an effective share of the structure's own mass) on a spring $k$ (the series stiffness from flange to tip) and a viscous damper $c$. The model captures one vibration mode, normally the lowest, and is the basis for most design rules.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 420 300" width="420" height="300" role="img">
<rect width="420" height="300" fill="#ffffff" />
<text x="210" y="16" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">Single-Degree-of-Freedom Tooling Model (svg_diagram)</text>
<line x1="60" y1="260" x2="360" y2="260" stroke="#444444" stroke-width="2" />
<line x1="80" y1="260" x2="68" y2="272" stroke="#444444" />
<line x1="120" y1="260" x2="108" y2="272" stroke="#444444" />
<line x1="160" y1="260" x2="148" y2="272" stroke="#444444" />
<line x1="200" y1="260" x2="188" y2="272" stroke="#444444" />
<line x1="240" y1="260" x2="228" y2="272" stroke="#444444" />
<line x1="280" y1="260" x2="268" y2="272" stroke="#444444" />
<line x1="320" y1="260" x2="308" y2="272" stroke="#444444" />
<path d="M150,260 L150,235 L135,225 L165,205 L135,185 L165,165 L135,145 L150,135 L150,100" fill="none" stroke="#1f77b4" stroke-width="2" />
<line x1="270" y1="260" x2="270" y2="170" stroke="#1f77b4" stroke-width="2" />
<line x1="258" y1="170" x2="282" y2="170" stroke="#1f77b4" stroke-width="2" />
<rect x="255" y="140" width="30" height="60" fill="none" stroke="#1f77b4" stroke-width="2" />
<line x1="270" y1="140" x2="270" y2="100" stroke="#1f77b4" stroke-width="2" />
<rect x="110" y="60" width="200" height="40" fill="#eaf2fb" stroke="#444444" stroke-width="2" />
<text x="210" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">m (tool + payload)</text>
<text x="112" y="190" font-family="Arial, sans-serif" font-size="13" fill="#1f77b4">k</text>
<text x="294" y="175" font-family="Arial, sans-serif" font-size="13" fill="#1f77b4">c</text>
<line x1="210" y1="26" x2="210" y2="58" stroke="#c0392b" stroke-width="3" marker-end="url(#ah1)" />
<text x="222" y="42" font-family="Arial, sans-serif" font-size="13" fill="#c0392b">F(t)</text>
<line x1="350" y1="100" x2="350" y2="62" stroke="#c0392b" stroke-width="2" marker-end="url(#ah1)" />
<text x="358" y="86" font-family="Arial, sans-serif" font-size="13" fill="#c0392b">x(t)</text>
<text x="210" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">m x'' + c x' + k x = F(t)</text>
</svg>

The equation of motion and its characteristic quantities are:

$$m\ddot{x}+c\dot{x}+kx=F(t)$$



$$\omega_n=\sqrt{\frac{k}{m}},\qquad f_n=\frac{\omega_n}{2\pi},\qquad \zeta=\frac{c}{2\sqrt{km}},\qquad \omega_d=\omega_n\sqrt{1-\zeta^2}$$

where $\omega_n$ is the undamped natural frequency, $\zeta$ is the damping ratio (damping as a fraction of the critical value $2\sqrt{km}$), and $\omega_d$ is the damped frequency. With $k$ in N/m and $m$ in kg the frequency comes out in rad/s. With $k$ in N/mm, multiply by 1000 first.

#### Free Vibration and Damping Measures

For an underdamped system ($\zeta<1$), released from displacement $x_0$ and velocity $v_0$:

$$x(t)=e^{-\zeta\omega_n t}\left[x_0\cos\omega_d t+\frac{v_0+\zeta\omega_n x_0}{\omega_d}\sin\omega_d t\right]$$

The oscillation decays inside the envelope $e^{-\zeta\omega_n t}$. Common ways to quantify damping:

| Measure | Expression | Use |
| --- | --- | --- |
| Logarithmic decrement | $\delta=\ln\dfrac{x_i}{x_{i+1}}=\dfrac{2\pi\zeta}{\sqrt{1-\zeta^2}}\approx2\pi\zeta$ | Estimate $\zeta$ from a measured decay trace; use $\delta=\frac1n\ln\frac{x_i}{x_{i+n}}$ over $n$ cycles for better accuracy |
| Half-power bandwidth | $\zeta\approx\dfrac{f_2-f_1}{2f_n}$ | From a measured frequency response; $f_1,f_2$ are the frequencies where amplitude falls to $1/\sqrt2$ of the peak |
| Quality factor | $Q\approx\dfrac{1}{2\zeta}$ | Peak amplification at resonance |
| Loss factor | $\eta\approx2\zeta$ at resonance | Used for hysteretic and material damping models |
| Settling time (about 2% band) | $t_s\approx\dfrac{4}{\zeta\omega_n}$ | Time for residual vibration to decay |
| Cycles to settle | $N\approx\dfrac{4}{2\pi\zeta}\approx\dfrac{0.64}{\zeta}$ | At $\zeta=0.02$, about 32 cycles |

A step input in force or position makes an underdamped system overshoot by a fraction $K=e^{-\pi\zeta/\sqrt{1-\zeta^2}}$ of the final value, so the peak is $1+K$ times the steady value. For lightly damped structures this approaches 2, which is the origin of the factor of 2 used for suddenly applied loads.

#### Forced Response and Resonance

For a harmonic force $F_0\sin\omega t$ the steady-state amplitude is $X=(F_0/k)\,M(r)$, with frequency ratio $r=\omega/\omega_n$ and magnification factor:

$$M(r)=\frac{1}{\sqrt{(1-r^2)^2+(2\zeta r)^2}},\qquad \phi=\tan^{-1}\frac{2\zeta r}{1-r^2}$$

At $r=1$, $M=1/(2\zeta)$ and the phase is 90°. The peak of the amplitude curve sits slightly below resonance at $r=\sqrt{1-2\zeta^2}$ with value $1/(2\zeta\sqrt{1-\zeta^2})$ (it exists only for $\zeta<0.707$). Below resonance the structure moves in phase with the load, and above resonance it moves in opposition.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" width="700" height="320" role="img">
<rect width="700" height="320" fill="#ffffff" />
<text x="350" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Magnification Factor vs Frequency Ratio (svg_diagram)</text>
<line x1="70" y1="250" x2="470" y2="250" stroke="#333333" stroke-width="1.5" />
<line x1="70" y1="250" x2="70" y2="40" stroke="#333333" stroke-width="1.5" />
<line x1="70" y1="210" x2="470" y2="210" stroke="#bbbbbb" stroke-dasharray="4,4" />
<line x1="203" y1="250" x2="203" y2="40" stroke="#bbbbbb" stroke-dasharray="4,4" />
<line x1="258" y1="250" x2="258" y2="40" stroke="#bbbbbb" stroke-dasharray="4,4" />
<text x="203" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">1</text>
<text x="337" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">2</text>
<text x="470" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">3</text>
<text x="70" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">0</text>
<text x="262" y="36" font-family="Arial, sans-serif" font-size="11" fill="#777777">r = √2</text>
<text x="58" y="254" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#333333">0</text>
<text x="58" y="214" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#333333">1</text>
<text x="58" y="174" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#333333">2</text>
<text x="58" y="134" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#333333">3</text>
<text x="58" y="94" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#333333">4</text>
<text x="58" y="54" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#333333">5</text>
<polyline points="70,210 103,207.4 137,197.1 170,163.5 190,97.2 203,50 217,118.4 237,185 270,218.9 337,236.8 403,242.4 470,245" fill="none" stroke="#1f77b4" stroke-width="2.5" />
<polyline points="70,210 103,207.9 137,200.5 170,186.3 190,180.1 203,183.3 217,192.2 237,207.3 270,224 337,237.6 403,242.7 470,245.1" fill="none" stroke="#e67e22" stroke-width="2.5" />
<polyline points="70,210 103,210 137,211 170,214.8 190,218.6 203,221.4 217,224.3 237,228.2 270,233.6 337,240.3 403,243.7 470,245.6" fill="none" stroke="#c0392b" stroke-width="2.5" />
<text x="270" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#333333">Frequency ratio r = ω / ωn</text>
<text x="20" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#333333" transform="rotate(-90 20 150)">Magnification M</text>
<line x1="490" y1="80" x2="520" y2="80" stroke="#1f77b4" stroke-width="2.5" />
<text x="528" y="84" font-family="Arial, sans-serif" font-size="12" fill="#222222">ζ = 0.1 (peak M = 5.0)</text>
<line x1="490" y1="104" x2="520" y2="104" stroke="#e67e22" stroke-width="2.5" />
<text x="528" y="108" font-family="Arial, sans-serif" font-size="12" fill="#222222">ζ = 0.3 (peak M ≈ 1.75)</text>
<line x1="490" y1="128" x2="520" y2="128" stroke="#c0392b" stroke-width="2.5" />
<text x="528" y="132" font-family="Arial, sans-serif" font-size="12" fill="#222222">ζ = 0.7 (no peak)</text>
<text x="490" y="170" font-family="Arial, sans-serif" font-size="11" fill="#555555">Metal tooling with ζ = 0.01 to 0.05</text>
<text x="490" y="186" font-family="Arial, sans-serif" font-size="11" fill="#555555">peaks at M = 10 to 50 (off this scale).</text>
<text x="490" y="210" font-family="Arial, sans-serif" font-size="11" fill="#555555">Curves are polylines through</text>
<text x="490" y="226" font-family="Arial, sans-serif" font-size="11" fill="#555555">computed points (schematic).</text>
</svg>

Representative magnification for a lightly damped tool ($\zeta=0.02$):

| Frequency ratio $r$ | 0.2 | 0.3 | 0.5 | 0.7 | 0.9 | 1.0 | 1.1 | 1.5 | 2.0 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| $M$ | 1.04 | 1.10 | 1.33 | 1.96 | 5.17 | 25.0 | 4.66 | 0.80 | 0.33 |

For small damping and $r<0.5$, $M\approx1/(1-r^2)$. Below $r\approx0.3$ the structure follows the load quasi-statically, with less than 10% dynamic amplification.

#### Transmissibility and Isolation

When the base (robot flange) moves harmonically, or when a force on the mass is transmitted to the base, the transmitted-to-input ratio is:

$$T(r)=\sqrt{\frac{1+(2\zeta r)^2}{(1-r^2)^2+(2\zeta r)^2}}$$

$T>1$ for $r<\sqrt2$ (the mount amplifies), $T=1$ at $r=\sqrt2$ regardless of damping, and $T<1$ for $r>\sqrt2$ (the mount isolates). Above $r=\sqrt2$, more damping increases the transmitted vibration, so isolation mounts trade damping against high-frequency isolation. Isolation is useful for fragile payloads such as cameras, force/torque sensors, and inspection probes, but it reduces stiffness and conflicts with positioning accuracy, so it should not sit in the load path of an accuracy-critical tool.

The natural frequency of a mount follows from its static deflection under the supported weight:

$$f_n=\frac{1}{2\pi}\sqrt{\frac{g}{\delta_{st}}}\approx\frac{15.8}{\sqrt{\delta_{st}\ [\text{mm}]}}\ \text{Hz}$$

#### Impulse, Step, and Shock Response

For an impulse $\hat I$ (N·s) applied to an undamped system the peak displacement is $x_{max}=\hat I/(m\omega_n)$. Collision and hard-stop impacts excite a broad band of frequencies and the structure responds mainly at its own modes. The response amplitude for a given impact is larger for structures with lower natural frequency and lower mass, and the resulting stresses decay at rate $\zeta\omega_n$. Impact on a stiff structure produces short, high-frequency, high-acceleration events that are most damaging to sensors and electronics.

### Natural Frequency Estimation

#### Lumped Mass and Effective Mass

For a cantilever of mass $m_b$ carrying a tip mass $M_t$ with tip stiffness $k=3EI/L^3$, equating kinetic energy of the assumed static-deflection shape gives the effective mass:

$$m_{eff}=M_t+\frac{33}{140}\,m_b\approx M_t+0.236\,m_b$$



$$f_1=\frac{1}{2\pi}\sqrt{\frac{k}{m_{eff}}}$$

For the same beam with a mass placed at the end of a series stiffness chain, use the series stiffness $1/k_{tot}=\sum 1/k_i$ (flange, adapter, arm, guide, finger, pad). The weakest element dominates both the stiffness and the frequency.

If the stiffness is unchanged and the mass changes from $m_1$ to $m_2$:

$$f_2=f_1\sqrt{\frac{m_{1}}{m_{2}}}$$

#### Static Deflection Method

For a single dominant mass, a measured or calculated static deflection $\delta_{st}$ under gravity along the vibration direction gives:

$$f_n\approx\frac{0.4985}{\sqrt{\delta_{st}\ [\text{m}]}}=\frac{15.76}{\sqrt{\delta_{st}\ [\text{mm}]}}\ \text{Hz}$$

It is a fast prototype check and needs only a dial indicator.

#### Rayleigh and Dunkerley Estimates

For several lumped masses $m_i$ with static gravity deflections $y_i$ (computed with all masses present), the Rayleigh quotient gives an estimate of the first frequency that never falls below the true value:

$$\omega_1^2\approx\frac{g\sum m_i y_i}{\sum m_i y_i^2}$$

Dunkerley's method gives a lower-bound-type estimate from the frequency $\omega_{ii}$ of each mass acting alone:

$$\frac{1}{\omega_1^2}\approx\sum_i\frac{1}{\omega_{ii}^2}$$

Both are useful for stepped fingers, tools with several components, or hand checks of a finite element model. [Inference: the two together usually bracket the true first frequency within a few percent for simple shapes, but the bracket can be wider for complex assemblies.]

#### Distributed-Mass Beams

For a uniform beam with mass per unit length $\rho A$ and no tip mass, the $n$th flexural frequency is:

$$f_n=\frac{C_n}{2\pi}\sqrt{\frac{EI}{\rho A\,L^4}}$$

| Boundary conditions | $C_1$ | $C_2$ | $C_3$ |
| --- | --- | --- | --- |
| Cantilever (fixed–free) | 3.516 | 22.03 | 61.70 |
| Simply supported | 9.870 | 39.48 | 88.83 |
| Fixed–pinned | 15.42 | 49.96 | 104.2 |
| Fixed–fixed | 22.37 | 61.67 | 120.9 |
| Free–free (first elastic mode) | 22.37 | 61.67 | 120.9 |

Consistent SI units are needed in this form: $E$ in Pa, $I$ in m⁴, $\rho A$ in kg/m, $L$ in m. For a cantilever with a tip mass the first frequency falls well below the bare-beam value, and the single-mass formula above with $m_{eff}$ is more reliable.

#### Plates, Axial, and Torsional Modes

For a simply supported rectangular plate ($a\times b$, thickness $h$, density $\rho$, Poisson ratio $\nu$) the fundamental frequency is:

$$f_{11}=\frac{\pi}{2}\left(\frac{1}{a^2}+\frac{1}{b^2}\right)\sqrt{\frac{D}{\rho h}},\qquad D=\frac{Eh^3}{12(1-\nu^2)}$$

For a 200 × 100 × 5 mm aluminum plate ($E=69$ GPa, $\nu=0.33$, $\rho=2700$ kg/m³), $D\approx807$ N·m and $f_{11}\approx1.5$ kHz with simply supported edges. Clamped edges raise this. Plate thickness enters through $\sqrt{h^2}=h$, so frequency is nearly proportional to thickness. Thin-walled panels, vacuum manifolds, and covers can resonate locally even when the global tool is stiff.

Axial and torsional modes of a uniform bar of length $L$ (fixed at one end and free at the other):

$$f_{axial}=\frac{1}{4L}\sqrt{\frac{E}{\rho}},\qquad f_{torsion}=\frac{1}{4L}\sqrt{\frac{G}{\rho}}$$

For a rotational system, such as a servo gripper drive, spindle shaft, or a tool on a twisting arm:

$$f=\frac{1}{2\pi}\sqrt{\frac{k_T}{J}},\qquad f_{two\text{-}inertia}=\frac{1}{2\pi}\sqrt{k_T\frac{J_1+J_2}{J_1J_2}}$$

where $k_T=GJ_p/L$ is the torsional stiffness of the connecting member and $J_1,J_2$ are the mass moments of inertia at each end.

#### Joints, Guides, and Interface Compliance

A bolted flange, tool changer, gripper guide, or linear carriage adds rotational compliance $1/k_\theta$ at its location. The tip stiffness contribution of a rotational spring is $k_\theta/L^2$, which combines in series with the beam's $3EI/L^3$. Because the joint term scales with $1/L^2$, it becomes more important as overhang grows. Real joint stiffness depends on preload, surface flatness, and bolt pattern, and is hard to compute by hand, so use vendor data, FEA with contact, or measurement [Inference: treat hand estimates of joint stiffness as uncertain].

#### Pneumatic Air Spring and Compliant Cups

Trapped air in a pneumatic gripper or cylinder acts as a spring. For a single chamber of volume $V$, piston area $A$, and absolute pressure $p$, with adiabatic behavior (heat ratio $\gamma\approx1.4$):

$$k_{air}\approx\frac{\gamma\,p\,A^2}{V}$$

A 20 mm bore at 6 bar gauge (7 bar absolute) with a 30 cm³ chamber gives about 3.2 N/mm, and a 0.5 kg mass on it would have a mode near 13 Hz. That is very low compared with metallic structure and often the dominant compliance in a gripper. [Inference: with both chambers pressurized the stiffnesses add approximately, and valve and tube dynamics change the effective behavior.] Vacuum cups, bellows, and elastomer pads add similarly soft, nonlinear, and load-dependent stiffness.

**Part-in-the-loop modes:** a flexible workpiece (sheet metal, panels, tubes, bagged goods) held by a few cups can have its own low modes, and the part-plus-cup system often vibrates well below the frequency of the tool structure. Include the part in the model for handling of flexible parts.

#### Nonlinear Behavior

Clearance in jaw guides, pins, and tool changers, elastomer pads, and friction in joints make stiffness amplitude-dependent. Rattling and impacts spread energy over many frequencies, and measured natural frequencies can shift with excitation level. Test at the amplitudes that actually occur in service.

### Multi-Degree-of-Freedom Systems and Mode Shapes

A structure with $n$ degrees of freedom has $n$ natural frequencies and mode shapes. The equation of motion in matrix form, with mass matrix $[M]$, damping matrix $[C]$, and stiffness matrix $[K]$, is:

$$[M]\{\ddot{x}\}+[C]\{\dot{x}\}+[K]\{x\}=\{F(t)\}$$

Free undamped vibration, $\{x\}=\{\phi\}\sin\omega t$, gives the eigenvalue problem:

$$\left([K]-\omega^2[M]\right)\{\phi\}=\{0\}$$

Properties that matter in practice:

- Modes are mass- and stiffness-orthogonal, so the response can be decomposed into independent single-degree-of-freedom modal equations (modal superposition).
- A mode contributes to the response only when the load excites it, and its contribution depends on the modal participation factor and effective modal mass. FEA modal results should include enough modes to capture at least about 90% of the mass in each excitation direction [Inference: the 90% target is customary].
- Closely spaced modes interact, and their frequencies can differ substantially from those of each sub-assembly considered alone.
- Mode shapes show where to measure and where to add stiffness or damping. High-motion regions (antinodes) are good places for dampers, and nodes are poor places for them.

A common two-mass tooling model has the tool body $m_1$ on a joint stiffness $k_1$ and the held part $m_2$ on a pad or cup stiffness $k_2$ attached to the tool. Setting the determinant to zero gives:

$$m_1m_2\lambda^2-\left[m_2(k_1+k_2)+m_1k_2\right]\lambda+k_1k_2=0,\qquad \lambda=\omega^2$$

The mode shape ratio follows from the second equation of motion:

$$\frac{x_2}{x_1}=\frac{k_2}{k_2-m_2\lambda}$$

The lower mode is typically lower than either sub-system's isolated frequency, because the two compliances act in series on the combined mass, and the part swings with larger amplitude than the tool.

### Excitation Sources

A frequency map of excitation, with natural frequencies for each payload state plotted against it, is the main tool for spotting resonance risk.

| Source | Typical frequency content | Notes |
| --- | --- | --- |
| Robot trajectory (acceleration and jerk profile) | Mostly low (a few Hz); sharp corners and short jerk times add content at higher frequencies | Shaping the profile moves energy away from structural modes |
| Robot structural and gear modes | Often a few Hz to a few tens of Hz [Inference: varies widely by robot size and reach] | The tool mass lowers these modes, so correct payload data matters |
| Servo or motor-driven gripper | Controller bandwidth and drive resonance | Mechanical resonance in the drive train limits usable servo bandwidth; use notch filters |
| Rotating tool (spindle, sander, deburring tool) | Rotation frequency $f_{rot}=\text{rpm}/60$ and harmonics | Unbalance excites at 1× |
| Cutting or abrasion | Tooth-passing frequency $z\cdot\text{rpm}/60$ and harmonics | A 4-flute cutter at 12,000 rpm gives 800 Hz |
| Pneumatic and vacuum | Valve switching, ejector pulsing, air pulsation | Mostly broadband or low-frequency; also excites air-spring modes |
| Gripper impacts | Impulsive, broadband | Jaw closure on the part, hard stops |
| Screwdriving and nutrunners | Clutch release and impulse tools | Strong impulses and torque reaction |
| Vibratory feeders and nearby machinery | Often 50 to 120 Hz, tied to mains frequency or its double | Floor and fixture vibration reaches the robot base |
| Ultrasonic welding or cleaning | 20 to 40 kHz | Process-intended resonance in the horn (see below) |
| Collisions and mispicks | Impulsive | Treat as shock loads, not steady vibration |

#### Mains and Drive Harmonics

Electromagnetic devices driven from the mains excite at twice the line frequency (100 or 120 Hz), and variable-frequency drives sweep their own harmonic series. Check structural modes against these fixed frequencies.

### Rotating Tools: Unbalance, Critical Speed, and Campbell Diagrams

#### Unbalance Response

A rotating mass $m_e$ at eccentricity $e$ (unbalance $U=m_ee$) produces a force $F=U\omega^2$ that rotates with the shaft. For a mass $m$ on a structure with natural frequency $\omega_n$, the steady-state amplitude is:

$$X=\frac{U}{m}\,\frac{r^2}{\sqrt{(1-r^2)^2+(2\zeta r)^2}}=\frac{U}{m}\,r^2M(r)$$

At low speed the amplitude tends to zero. At resonance it is $\dfrac{U}{m}\cdot\dfrac{1}{2\zeta}$. At high speed ($r\gg1$) it approaches $U/m$ (the structure rotates about its center of mass). A rotating tool that must be run above a structural natural frequency has to pass through resonance during run-up, so accelerate quickly through the critical band.

The **critical speed** is the rotation speed at which $f_{rot}=f_n$, that is $N_{crit}=60f_n$ rpm.

#### Balance Quality

For rigid rotors, balance quality grade $G$ (in mm/s, equal to $e\omega$) sets the permissible residual unbalance. For a rotor of mass $m$ (kg) at speed $n$ (rpm), the permissible residual unbalance in g·mm is:

$$U_{per}=\frac{9549\,G\,m}{n}$$

Balance grades such as G6.3 (general rotating parts) and G2.5 (high-speed spindles and precision tooling) are defined in ISO 21940-11 (the successor to ISO 1940-1). Check the current edition and the tool or spindle vendor's requirement.

#### Campbell Diagram

A Campbell diagram plots natural frequencies (horizontal lines) and excitation orders (lines through the origin: 1× rotation, tooth-passing, and harmonics) against operating speed. Every crossing is a potential resonance. A speed range is acceptable when it keeps clear of the crossings by a margin, and a payload-dependent natural frequency becomes a band rather than a line.

### Residual Vibration and Motion Shaping

Even with a properly designed structure, fast moves excite its modes. Motion planning is the cheapest way to cut residual vibration, because it removes the excitation rather than strengthening the structure.

#### Smoother Trajectories

- **Jerk-limited (S-curve) profiles** reduce high-frequency content compared with trapezoidal velocity profiles.
- **Moving-average (boxcar) filtering** of a command over a window $T_f$ has zero gain at frequencies $f=k/T_f$ ($k=1,2,\dots$). Setting $T_f$ to one structural period $1/f_n$ cancels that mode, at the cost of $T_f$ of added move time.

#### Input Shaping

Input shaping convolves the command with a sequence of impulses so that the vibration from each impulse cancels the vibration from the others. The zero-vibration (ZV) shaper uses two impulses at $t=0$ and $t=T_d/2$, where $T_d=2\pi/\omega_d$ is the damped period:

$$A_1=\frac{1}{1+K},\qquad A_2=\frac{K}{1+K},\qquad K=e^{-\pi\zeta/\sqrt{1-\zeta^2}}$$

The zero-vibration-and-derivative (ZVD) shaper adds a third impulse at $T_d$ with amplitudes $\dfrac{1}{(1+K)^2}$, $\dfrac{2K}{(1+K)^2}$, and $\dfrac{K^2}{(1+K)^2}$ at $0$, $T_d/2$, and $T_d$. ZVD tolerates frequency errors much better, at the cost of an extra half-period of delay. [Inference: published guidance suggests ZV tolerates only a few percent of frequency error, while ZVD tolerates roughly several times more; verify for your system.]

The shaper needs the correct frequency. A tool whose first mode shifts by 20% between empty and loaded states needs payload-scheduled shaper settings or a robust (ZVD or extra-insensitive) shaper. Many robot controllers also offer built-in vibration suppression that depends on correct tool mass, center of gravity, and inertia data, and wrong load data can itself excite vibration.

#### Controller Interaction

Do not command servo bandwidth near a structural resonance. A common practice is to keep the closed-loop bandwidth several times below the first mechanical resonance, or to place a notch filter on it [Inference: factors of about 3 to 5 are typical, and the proper margin depends on phase margin and the controller structure].

### Damping

#### Sources and Typical Values

Damping in tooling comes from material internal friction, joint micro-slip, contact friction, air drag, and any viscoelastic parts. Joints and interfaces often contribute more damping than the material itself. Typical ranges are broad and must be treated as estimates [Inference]:

| Structure | Typical $\zeta$ range |
| --- | --- |
| Monolithic machined aluminum or steel part | about 0.001 to 0.005 |
| Welded steel frame | about 0.005 to 0.02 |
| Bolted assembly with several joints | about 0.01 to 0.05 |
| Structure with elastomer pads or constrained-layer treatment | about 0.05 to 0.2 |

Measure the damping of the actual prototype with a decay trace or half-power method. Damping can be strongly amplitude-dependent because joint slip increases with amplitude.

#### Damping Models

- **Viscous** damping uses $c\dot x$ and is convenient for time-domain analysis.
- **Hysteretic (structural)** damping uses a loss factor $\eta$ that is independent of frequency and is common for frequency-domain FEA.
- **Rayleigh damping** sets $[C]=\alpha[M]+\beta[K]$, which gives modal damping $\zeta_i=\frac12\left(\frac{\alpha}{\omega_i}+\beta\omega_i\right)$. Choose $\alpha$ and $\beta$ to match measured $\zeta$ at two frequencies of interest.

#### Ways to Add Damping

| Method | Mechanism | Caveats |
| --- | --- | --- |
| Constrained-layer or free-layer viscoelastic damping treatments | Shear or extension of a viscoelastic layer | Temperature- and frequency-dependent performance; adds some mass |
| Elastomer pads or washers in joints | Dissipative interface | Reduces joint stiffness; creep |
| Friction (slip) joints | Coulomb friction dissipation | Wear and unrepeatable behavior |
| Particle or granular dampers in hollow members | Impact and friction between particles | Orientation-dependent; mainly for higher-frequency modes [Inference] |
| Foam-filled or sandwich members | Core damping | Added mass; bonding quality |
| Tuned mass damper (TMD) | Small secondary mass-spring-damper tuned to the target mode | Narrow band; detuned by payload changes |
| Active damping (piezo or controller-based) | Sensor and actuator feedback | Complexity and cost |

#### Tuned Mass Damper

For a mass ratio $\mu=m_d/m$ (damper mass over modal mass of the primary), Den Hartog's classical optimum for an undamped primary is:

$$\frac{f_d}{f_n}=\frac{1}{1+\mu},\qquad \zeta_{d,opt}=\sqrt{\frac{3\mu}{8(1+\mu)^3}}$$

and the peak magnification for an undamped primary is about $\sqrt{1+2/\mu}$. A TMD is effective only when the primary frequency is stable. If the payload changes the frequency by more than the TMD's effective bandwidth, the benefit is lost, and a broadband damping treatment is more appropriate.

### Process-Induced Vibration and Chatter

In robotic machining, deburring, and grinding, the process force depends on the vibration history (regeneration of the surface waviness left by the previous pass), and instability grows at frequencies near a dominant structural mode. For orthogonal cutting, the classical limit on stable depth of cut is:

$$b_{lim}=\frac{-1}{2K_s\,\min\mathrm{Re}[G(\omega)]}$$

where $K_s$ is the cutting stiffness of the material and $G$ is the tool-point receptance (displacement per unit force). For a single mode with modal stiffness $k$ and damping $\zeta$, $\min\mathrm{Re}[G]\approx-1/(4k\zeta(1+\zeta))$, giving:

$$b_{lim}\approx\frac{2k\zeta(1+\zeta)}{K_s}$$

The stable limit is proportional to stiffness times damping. Raising either, or moving the dominant mode away from the process excitation, expands the stable window. Changing spindle speed, tool path direction, and feed also shifts the chatter conditions. Robots are generally less stiff than machine tools and their stiffness varies with arm configuration, so test stability at the actual process poses.

### Vibration and Fatigue

Vibration links dynamics to durability in two ways.

**Dynamic stress amplification.** Under a load that excites a mode, the alternating stress is the quasi-static stress multiplied by the magnification factor. At resonance for $\zeta=0.02$, a 4 MPa quasi-static alternating stress becomes about 100 MPa.

**Cycle accumulation.** A resonance at 36.6 Hz accrues $36.6\times3600\times1000\approx1.3\times10^8$ cycles per 1000 hours of excitation. A resonant mode that runs continuously reaches the very-high-cycle regime within months.

For a refresher, Palmgren–Miner damage summation adds the ratios of applied cycles to cycles-to-failure at each stress level, $D=\sum n_i/N_i$, and failure is predicted near $D=1$ (with the usual caveats about sequence effects and scatter). Combining the dynamic stress at each excitation with the corresponding cycle count lets vibration loading enter a fatigue check. Fatigue strength in the very-high-cycle regime is generally lower than at $10^6$ to $10^7$ cycles, and aluminum has no endurance limit, so use fatigue strength at the target life.

Random vibration environments (for example, a tool mounted on a vibrating machine) can be treated with Miles' equation for a single-degree-of-freedom system with a flat acceleration power spectral density $\text{PSD}(f_n)$ (in $g^2$/Hz):

$$G_{rms}=\sqrt{\frac{\pi}{2}\,f_n\,Q\,\text{PSD}(f_n)}$$

The equation is an approximation for lightly damped single modes with a smooth input spectrum, and the three-sigma response is often used for stress checks.

### Intentional Resonance

Some tooling is designed to resonate. An ultrasonic welding horn or cleaning probe is a half-wavelength bar whose length is set by the wave speed $c=\sqrt{E/\rho}$:

$$L=\frac{c}{2f}$$

For a titanium (Ti-6Al-4V) horn at 20 kHz, $c\approx5070$ m/s and $L\approx127$ mm. The design must hold its resonance within the generator's tuning range, keep unwanted modes away from the operating frequency, and keep the nodal mounting points where the horn is clamped. Such parts are sensitive to material, geometry, and temperature, so they are tuned by measurement.

### Worked Calculations

**Example: Arm With Flexible Joint, Payload Shift, and Residual Vibration**

Design data:

- Arm: 6061-T6 rectangular tube, 30 mm wide × 40 mm deep × 3 mm wall, length $L=400$ mm, bending in the 40 mm direction. $E=68{,}900$ MPa, $\rho=2700$ kg/m³.
- Tool 0.9 kg and part 0.6 kg at the tip.
- Mounting joint rotational stiffness $k_\theta=2\times10^7$ N·mm/rad (assumed for illustration [Inference: real values need FEA, test, or vendor data]).
- Damping ratio $\zeta=0.02$ (assumed [Inference]).

Step 1: Section and mass.

$$I=\frac{30\times40^3-24\times34^3}{12}=81{,}392\ \text{mm}^4,\qquad A=384\ \text{mm}^2,\qquad m_b=0.4147\ \text{kg}$$

Step 2: Stiffness chain.

$$k_{beam}=\frac{3EI}{L^3}=262.9\ \text{N/mm},\qquad k_{joint}=\frac{k_\theta}{L^2}=125\ \text{N/mm},\qquad k_{tip}=\left(\frac{1}{262.9}+\frac{1}{125}\right)^{-1}=84.7\ \text{N/mm}$$

Step 3: Natural frequency. Effective mass loaded: $m_{eff}=1.5+0.2357\times0.4147=1.598$ kg.

| Condition | $f_1$ (Hz) |
| --- | --- |
| Rigid base, loaded | 64.6 |
| Flexible joint, loaded | 36.6 |
| Flexible joint, empty ($m_{eff}=0.998$ kg) | 46.4 |

The joint cuts the frequency by about 43%, and the payload shifts it by about 21% between the empty and loaded states. A static-deflection check ($\delta_{st}=1.5\times9.81/84{,}716=0.174$ mm) gives $15.76/\sqrt{0.174}\approx37.8$ Hz, which agrees closely with the 36.6 Hz estimate (the small difference is the beam's own mass, which the static check omits).

Step 4: Damping and settling. With $\zeta=0.02$: resonance amplification $1/(2\zeta)=25$, logarithmic decrement $\delta=0.126$, settling time $4/(\zeta\omega_n)\approx0.87$ s, and about 32 cycles. That is long for a fast cycle.

Step 5: Input shaping for the loaded state. $K=e^{-\pi\zeta/\sqrt{1-\zeta^2}}=0.939$. ZV impulse amplitudes are $A_1=0.516$ and $A_2=0.484$, separated by $T_d/2=13.65$ ms. If the shaper is tuned to 36.6 Hz and the tool runs empty at 46.4 Hz, the frequency error (about 27%) is far outside a ZV shaper's tolerance, so use a payload-scheduled or robust shaper.

**Example: Two-Mass Tool With Compliant Cup**

Data: tool $m_1=1.0$ kg on joint stiffness $k_1=200$ N/mm, part $m_2=0.5$ kg on a cup stiffness $k_2=50$ N/mm.

Isolated frequencies: tool on its joint alone is $f=\frac{1}{2\pi}\sqrt{200{,}000/1.0}=71.2$ Hz, and part on the cup alone is $\frac{1}{2\pi}\sqrt{50{,}000/0.5}=50.3$ Hz.

Solving $\lambda^2-350{,}000\lambda+2\times10^{10}=0$ gives $\lambda_1=71{,}922$ and $\lambda_2=278{,}078$ (rad/s)²:

| Mode | Frequency (Hz) | $x_2/x_1$ | Description |
| --- | --- | --- | --- |
| 1 | 42.7 | +3.56 | Part swings on the cup with larger amplitude than the tool, in phase |
| 2 | 83.9 | −0.56 | Part and tool move in opposition |

The first mode (42.7 Hz) is below both isolated frequencies, which is typical when two compliances act in series.

**Example: Rotating Tool on the Arm**

The arm from the first example (loaded $f_1=36.6$ Hz, $\zeta=0.02$, $m_{eff}=1.598$ kg) carries a sanding head with unbalance $U=40$ g·mm ($4\times10^{-5}$ kg·m).

| Speed (rpm) | Frequency (Hz) | $r$ | $M$ | Amplitude (µm) |
| --- | --- | --- | --- | --- |
| 1200 | 20.0 | 0.546 | 1.42 | 10.6 |
| 2200 | 36.7 | 1.000 | 24.98 | 626.0 |
| 4000 | 66.7 | 1.819 | 0.43 | 35.9 |

Running at 2200 rpm sits on the resonance, and the unbalance force of only about 2.1 N produces roughly 0.63 mm of motion. Moving to 1200 rpm cuts the amplitude by a factor of about 60. Above resonance the amplitude approaches $U/m=31$ µm, but reaching 4000 rpm requires a run-up through the resonance. Balancing to a stricter grade reduces $U$ and therefore reduces every row proportionally. For a 0.5 kg tool and holder at 12,000 rpm the permissible unbalance is 2.5 g·mm at G6.3 and 1.0 g·mm at G2.5.

**Example: Tuned Mass Damper for the Arm Mode**

For $\mu=0.05$: $m_d=0.05\times1.598=79.9$ g, $f_d=36.6/1.05=34.9$ Hz, $\zeta_{d,opt}=0.127$, and $k_d=3.84$ N/mm. The undamped-primary peak magnification is about $\sqrt{1+2/0.05}=6.4$, compared with 25 for the bare arm. Because the arm's frequency shifts about 21% with payload while a TMD works over a narrow band, the TMD would be detuned in one of the two payload states, and a broadband damping treatment or input shaping may be more appropriate [Inference].

### Python Reference Implementation

The code implements the examples above. Results depend on the inputs and assumptions entered (especially joint stiffness and damping), so verify them against independent calculations before using them for design.

```python
import math

G_ACC = 9.81  # m/s^2


def rect_tube_I(b, h, t):
    """Second moment of area of a rectangular tube, bending about the axis normal to depth h (mm^4)."""
    return (b * h**3 - (b - 2 * t) * (h - 2 * t) ** 3) / 12.0


def rect_tube_A(b, h, t):
    return b * h - (b - 2 * t) * (h - 2 * t)


def f_from_k_m(k_N_per_mm, m_kg):
    """Natural frequency (Hz) from stiffness in N/mm and mass in kg."""
    return math.sqrt(k_N_per_mm * 1000.0 / m_kg) / (2.0 * math.pi)


def magnification(r, zeta):
    return 1.0 / math.sqrt((1.0 - r * r) ** 2 + (2.0 * zeta * r) ** 2)


def unbalance_amplitude(U_kgm, m_kg, r, zeta):
    """Steady-state amplitude (m) for rotating unbalance U = m_e * e (kg*m)."""
    return (U_kgm / m_kg) * r * r * magnification(r, zeta)


def zv_shaper(f_n, zeta):
    wd = 2.0 * math.pi * f_n * math.sqrt(1.0 - zeta**2)
    K = math.exp(-math.pi * zeta / math.sqrt(1.0 - zeta**2))
    return 1.0 / (1.0 + K), K / (1.0 + K), math.pi / wd


def two_dof(m1, m2, k1, k2):
    """Ground -k1- m1 -k2- m2. Returns frequencies (Hz) and x2/x1 mode ratios (SI units)."""
    a = m1 * m2
    b = -(m2 * (k1 + k2) + m1 * k2)
    c = k1 * k2
    disc = math.sqrt(b * b - 4.0 * a * c)
    lams = [(-b - disc) / (2.0 * a), (-b + disc) / (2.0 * a)]
    freqs = [math.sqrt(l) / (2.0 * math.pi) for l in lams]
    ratios = [k2 / (k2 - m2 * l) for l in lams]
    return freqs, ratios


if __name__ == "__main__":
    # ---------- Example 1: arm with flexible joint ----------
    E, b, h, t, L = 68900.0, 30.0, 40.0, 3.0, 400.0   # MPa, mm
    rho = 2.7e-6                                       # kg/mm^3
    k_theta = 2.0e7                                    # N*mm/rad (assumed)
    zeta = 0.02                                        # assumed
    I, A = rect_tube_I(b, h, t), rect_tube_A(b, h, t)
    m_beam = rho * A * L
    m_tool, m_part = 0.9, 0.6
    k_beam = 3.0 * E * I / L**3
    k_joint = k_theta / L**2
    k_tip = 1.0 / (1.0 / k_beam + 1.0 / k_joint)
    m_eff_loaded = m_tool + m_part + 33.0 / 140.0 * m_beam
    m_eff_empty = m_tool + 33.0 / 140.0 * m_beam

    EI_SI = (E * 1e6) * (I * 1e-12)                    # N*m^2
    lam = (rho * 1e9) * (A * 1e-6)                     # kg/m
    f_bare = 3.516 / (2.0 * math.pi) * math.sqrt(EI_SI / (lam * (L / 1000.0) ** 4))

    f_rigid = f_from_k_m(k_beam, m_eff_loaded)
    f_loaded = f_from_k_m(k_tip, m_eff_loaded)
    f_empty = f_from_k_m(k_tip, m_eff_empty)
    delta_st = (m_tool + m_part) * G_ACC / k_tip       # mm
    f_static = math.sqrt(G_ACC / (delta_st / 1000.0)) / (2.0 * math.pi)

    print(f"I = {I:.0f} mm^4, beam mass = {m_beam:.4f} kg")
    print(f"k_beam = {k_beam:.2f} N/mm, k_joint(tip) = {k_joint:.2f} N/mm, k_tip = {k_tip:.2f} N/mm")
    print(f"f1 bare beam, rigid base, no tip mass = {f_bare:.1f} Hz")
    print(f"f1 rigid base, loaded      = {f_rigid:.1f} Hz")
    print(f"f1 flexible joint, loaded  = {f_loaded:.1f} Hz")
    print(f"f1 flexible joint, empty   = {f_empty:.1f} Hz (payload shift {100*(f_loaded-f_empty)/f_empty:.1f} %)")
    print(f"static-deflection check    = {f_static:.1f} Hz (delta_st = {delta_st:.4f} mm)")

    wn = 2.0 * math.pi * f_loaded
    ts = 4.0 / (zeta * wn)
    log_dec = 2.0 * math.pi * zeta / math.sqrt(1.0 - zeta**2)
    print(f"Amplification at resonance 1/(2 zeta) = {1.0/(2.0*zeta):.1f}")
    print(f"Log decrement = {log_dec:.4f}")
    print(f"Settling time 4/(zeta*wn) = {ts:.2f} s, about {ts*f_loaded:.1f} cycles")
    A1, A2, T_half = zv_shaper(f_loaded, zeta)
    print(f"ZV shaper: A1 = {A1:.4f}, A2 = {A2:.4f}, delay = {T_half*1000:.2f} ms")

    # ---------- Rotating tool on the arm ----------
    U = 40.0e-3 * 1.0e-3                               # 40 g*mm = 4e-5 kg*m
    for rpm in (1200, 2200, 4000):
        f_ex = rpm / 60.0
        r = f_ex / f_loaded
        X = unbalance_amplitude(U, m_eff_loaded, r, zeta)
        print(f"{rpm:5d} rpm: f = {f_ex:5.1f} Hz, r = {r:.3f}, M = {magnification(r, zeta):6.2f}, X = {X*1e6:6.1f} um")
    w_res = 2.0 * math.pi * (2200 / 60.0)
    print(f"Unbalance force at 2200 rpm = {U * w_res**2:.2f} N")
    for G_grade in (6.3, 2.5):
        U_per = 9549.0 * G_grade * 0.5 / 12000.0
        print(f"Permissible unbalance, G{G_grade}, 0.5 kg at 12000 rpm = {U_per:.2f} g*mm")

    # ---------- Tuned mass damper ----------
    mu = 0.05
    f_d = f_loaded / (1.0 + mu)
    zeta_d = math.sqrt(3.0 * mu / (8.0 * (1.0 + mu) ** 3))
    m_d = mu * m_eff_loaded
    k_d = m_d * (2.0 * math.pi * f_d) ** 2 / 1000.0    # N/mm
    print(f"TMD: m_d = {m_d*1000:.1f} g, f_d = {f_d:.2f} Hz, zeta_d = {zeta_d:.3f}, "
          f"k_d = {k_d:.2f} N/mm, peak M = {math.sqrt(1.0 + 2.0/mu):.2f}")

    # ---------- Example 2: tool plus part on compliant cup ----------
    freqs, ratios = two_dof(1.0, 0.5, 2.0e5, 5.0e4)
    print(f"2-DOF: f1 = {freqs[0]:.2f} Hz (x2/x1 = {ratios[0]:.2f}), "
          f"f2 = {freqs[1]:.2f} Hz (x2/x1 = {ratios[1]:.2f})")
    print(f"Isolated: tool on joint = {math.sqrt(2.0e5/1.0)/(2*math.pi):.2f} Hz, "
          f"part on cup = {math.sqrt(5.0e4/0.5)/(2*math.pi):.2f} Hz")

    # ---------- Pneumatic air spring ----------
    A_p = math.pi * 0.010**2                           # 20 mm bore, m^2
    k_air = 1.4 * 7.0e5 * A_p**2 / 3.0e-5              # N/m, per chamber
    print(f"Air spring k = {k_air/1000:.2f} N/mm, f with 0.5 kg = "
          f"{math.sqrt(k_air/0.5)/(2*math.pi):.1f} Hz")
```

**Output**

Approximate values, rounded (small differences can arise from rounding and platform):

```plaintext
I = 81392 mm^4, beam mass = 0.4147 kg
k_beam = 262.87 N/mm, k_joint(tip) = 125.00 N/mm, k_tip = 84.72 N/mm
f1 bare beam, rigid base, no tip mass = 257.2 Hz
f1 rigid base, loaded      = 64.6 Hz
f1 flexible joint, loaded  = 36.6 Hz
f1 flexible joint, empty   = 46.4 Hz (payload shift -21.0 %)
static-deflection check    = 37.8 Hz (delta_st = 0.1737 mm)
Amplification at resonance 1/(2 zeta) = 25.0
Log decrement = 0.1257
Settling time 4/(zeta*wn) = 0.87 s, about 31.8 cycles
ZV shaper: A1 = 0.5157, A2 = 0.4843, delay = 13.65 ms
 1200 rpm: f =  20.0 Hz, r = 0.546, M =   1.42, X =   10.6 um
 2200 rpm: f =  36.7 Hz, r = 1.000, M =  24.98, X =  626.0 um
 4000 rpm: f =  66.7 Hz, r = 1.819, M =   0.43, X =   35.9 um
Unbalance force at 2200 rpm = 2.12 N
Permissible unbalance, G6.3, 0.5 kg at 12000 rpm = 2.51 g*mm
Permissible unbalance, G2.5, 0.5 kg at 12000 rpm = 0.99 g*mm
TMD: m_d = 79.9 g, f_d = 34.90 Hz, zeta_d = 0.127, k_d = 3.84 N/mm, peak M = 6.40
2-DOF: f1 = 42.68 Hz (x2/x1 = 3.56), f2 = 83.93 Hz (x2/x1 = -0.56)
Isolated: tool on joint = 71.18 Hz, part on cup = 50.33 Hz
Air spring k = 3.22 N/mm, f with 0.5 kg = 12.8 Hz
```

### Measurement and Validation

#### Impact (Tap) Testing

An instrumented hammer and an accelerometer give the frequency response function (FRF) of the tool, which shows natural frequencies, damping, and mode shapes. For the SDOF model the receptance (displacement per unit force) is:

$$H(\omega)=\frac{X(\omega)}{F(\omega)}=\frac{1}{k-m\omega^2+j\,c\,\omega}$$

Accelerance (acceleration per unit force) is $-\omega^2H(\omega)$.

Practical points:

- A harder hammer tip gives a shorter pulse and more high-frequency content. A softer tip concentrates energy at low frequencies.
- Use an exponential window on lightly damped responses to avoid leakage, and a force window to cut noise after the pulse.
- Average several hits (the H1 estimator) and check coherence close to 1 at the peaks.
- Choose the sampling rate at least 2.56 times the highest frequency of interest and a record length long enough for the response to decay.
- Accelerometer mass shifts the frequency down by approximately $\Delta f/f\approx-m_a/(2m_{eff})$, so use sensors that weigh a small fraction of the modal mass.
- Test with the tool in its real mounting (robot flange, tool changer locked) and in both payload states. Free–free suspension tests are useful for validating FEA models but omit the real joint stiffness.
- Measure at the robot poses used in production, since robot stiffness changes with configuration.

#### Run-Time Measurement

Mount a lightweight triaxial accelerometer near the tool center point and record during real moves and processes. Spectra and spectrograms (frequency against time) show which frequencies are excited and when, which exposes excitations tied to rotation speed, valve events, or motion segments. Operational modal analysis methods can extract modes without force measurement, but they rely on broadband excitation.

#### Finite Element Modal Analysis

- Model joints with contact, preload, or calibrated springs. Fully fixed boundary faces over-stiffen the model and overpredict frequency.
- Include payload, cables, and mounted components as lumped masses with their rotary inertia.
- Verify that enough modes are extracted to capture the participating mass.
- Use harmonic response analysis (with damping) for steady excitation and random-vibration or transient analysis for broadband or impulsive loads.
- Compare model and test using frequency differences (differences within about 5% are commonly sought for well-characterized parts [Inference]) and the Modal Assurance Criterion for mode shapes:

$$\text{MAC}=\frac{\left|\{\phi_a\}^T\{\phi_e\}\right|^2}{\left(\{\phi_a\}^T\{\phi_a\}\right)\left(\{\phi_e\}^T\{\phi_e\}\right)}$$

where $\phi_a$ is the analytical and $\phi_e$ the experimental mode shape. Values above roughly 0.9 indicate good correlation [Inference: threshold is conventional]. Update uncertain properties (joint stiffness, damping) until the model matches test.

#### Standards

Balance quality of rotors follows ISO 21940-11. Mechanical-mobility measurements are covered by the ISO 7626 series, and environmental vibration testing of electrical components by IEC 60068-2-6 (sinusoidal) and IEC 60068-2-64 (random). Machine-vibration severity standards (the ISO 20816 series) apply to machines and are not written for end-effectors. Always check the current edition and the applicability for your product and jurisdiction.

### Design Strategies

| Strategy | Effect | Cost or caveat |
| --- | --- | --- |
| Shorten overhang and deepen sections | Raises stiffness cubically and frequency strongly | Reach and interference limits |
| Use closed sections and ribs | High stiffness-to-mass ratio | Machining and cleaning access |
| Reduce tip mass (lightweight fingers, pockets, composites) | Raises frequency as $1/\sqrt m$ | Strength and cost |
| Stiffen joints (larger bolt circle, dowels, face contact, tighter guides) | Raises the often-dominant compliance term | Mass and machining |
| Remove soft elements from the load path (air springs, long hoses, soft pads) | Eliminates low modes | May conflict with gripper function |
| Move operating speed or timing away from modes | Cheapest way to avoid resonance | Process window limits |
| Balance rotating tools to a tighter grade | Reduces 1× forcing proportionally | Cost; rebalance after wear |
| Add damping (constrained layer, pads, damped joints) | Cuts resonance peaks and settling time | Added mass, reduced joint stiffness |
| Tuned mass damper | Strong reduction at one frequency | Narrow band; detuned by payload |
| Smooth trajectories and input shaping | Reduces excitation and settling time | Needs accurate frequency and payload data |
| Isolate sensors and cameras | Lower transmissibility above $\sqrt2$ times the mount frequency | Reduces stiffness; added motion |
| Match payload data to the robot | Robot controller compensates correctly | Incorrect data causes vibration |

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Using a rigid base in the model | Overestimated frequency | Include joint and robot compliance |
| Ignoring the payload shift | Tool resonates when loaded or empty | Check both states and the full mass range |
| Taking the structure's own mass as negligible | Overestimated frequency | Include the effective mass share ($33/140$ of cantilever mass) |
| Assuming a damping value | Wrong resonance amplitude and settling time | Measure $\zeta$ on the prototype |
| Operating a rotating tool near a critical speed | Large amplitudes and fatigue | Use a Campbell diagram and keep margin |
| Treating only the first mode | Missing higher modes excited by impacts or tooth passing | Check the whole excitation band |
| Detuned TMD or shaper after payload change | Little benefit | Use robust shapers or payload-scheduled settings |
| Placing an accelerometer or hammer test on the wrong axis | Missed modes | Measure in all three directions and several points |
| Ignoring part flexibility and cup compliance | Unexpected low modes | Include the part in the model |
| Assuming an isolator is always beneficial | Amplification below $\sqrt2\,f_n$ | Verify the frequency ratio |
| Skipping fatigue checks at resonance | Cracks after months | Convert dynamic amplification and cycle counts to damage |

### Design Checklist

1. List the payload range, motion profile, process excitations, and rotating speeds, and build a frequency map.
2. Idealize the structure and identify the softest elements (joints, guides, pads, air volume).
3. Estimate natural frequencies at minimum and maximum payload using series stiffness and effective mass.
4. Set a justified damping ratio, and measure it on the prototype.
5. Check frequency separation: aim for excitation below about 0.3 of the lowest mode, or above $\sqrt2$ with margin and no crossing of resonance during run-up.
6. Evaluate residual vibration and settling time, and apply trajectory smoothing or input shaping if needed.
7. Balance rotating tools to the specified grade and check unbalance response and critical speeds.
8. Check dynamic stresses and fatigue life at the amplified response.
9. Validate with FEA modal and harmonic analysis, then confirm by impact testing and run-time accelerometer data.
10. Document assumptions, margins, and payload-dependent settings.

**Conclusion**

Every end-effector has natural frequencies set by its stiffness and mass, and the lowest is usually set by compliant joints, guides, pads, or trapped air rather than by the beams themselves. Resonance occurs when excitation from the robot's motion, a rotating tool, a pneumatic event, or a process meets one of these frequencies, and lightly damped structures amplify the response by a factor of 10 to 50 or more. The reliable approach is to estimate frequencies for every payload state, keep the excitation away from them with explicit margins, add damping where the margin cannot be achieved, shape the motion to avoid exciting the modes, and then convert any remaining amplification into stress and fatigue checks. Hand calculations frame the design, and FEA, impact testing, and measurements in real operation confirm the assumptions about joint stiffness and damping that matter most.

**Related Topics**

- Beam deflection and stiffness of tooling structures
- Stress concentration, fatigue, and safety factors
- Finite element modal and harmonic analysis of end-effectors
- Input shaping and robot trajectory optimization
- Vibration isolation and damping treatments
- Rotor balancing and spindle dynamics
- Chatter and stability of robotic machining
- Tool changer and flange interface stiffness
- Flexible-part handling and vacuum cup dynamics
- Experimental modal analysis and frequency response measurement
- Compliant mechanisms and flexure-based grippers
- Collision protection and shock response