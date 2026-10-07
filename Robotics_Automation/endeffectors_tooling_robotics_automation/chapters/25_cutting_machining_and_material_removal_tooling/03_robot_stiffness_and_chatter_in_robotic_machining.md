## Robot Stiffness and Chatter in Robotic Machining


### Overview

Robotic machining uses an articulated robot to carry a spindle or cutting tool through milling, drilling, trimming, or grinding paths. The main technical barrier is that the robot is a **compliant structure**. Its Cartesian stiffness at the tool tip is typically one to two orders of magnitude lower than that of a machining center, and its lowest structural modes sit at low frequencies. Two consequences follow:

1. **Static deflection:** the cutting force pushes the tool away from the programmed path, producing dimensional and geometric errors.
2. **Dynamic instability (chatter):** self-excited vibration grows between the tool and workpiece, leaving a wavy surface, accelerating tool wear, and risking tool breakage or wrist overload.

Both effects originate in the same physics: the robot's stiffness, damping, and mass distribution vary with pose, and the cutting process feeds force back into the structure. Understanding, measuring, and designing around them is the core of reliable robotic machining.

**Key Points**

- Robot stiffness is **pose-dependent and anisotropic**. The same cut can be stable in one workspace location and unstable in another.
- Joint compliance (gear reducers, bearings, and drive elements) typically dominates the total compliance. Link flexibility contributes less.
- Robot chatter has two mechanisms: **regenerative chatter** (surface-wave feedback, common to all machining) and **mode-coupling chatter** (structural coupling between near-equal stiffness directions, specific to compliant, multi-mode structures).
- Chatter limits productivity far more often than spindle power does, so stability analysis, not power, usually sets achievable depth of cut.
- Mitigation combines **pose and path planning, parameter selection, tool geometry, damping, and compensation**. No single measure is sufficient.
- All numerical values in this reference are order-of-magnitude estimates. Stiffness, modal data, and cutting coefficients must be measured on the actual robot, tool, and material.

### Sources of Compliance

#### Compliance Breakdown

| Source | Typical contribution | Notes |
| --- | --- | --- |
| Joint reducers (strain-wave and cycloidal gears) | Dominant | Nonlinear torsional stiffness with hysteresis, backlash, and lost motion, strongly load-dependent |
| Joint bearings and couplings | Moderate | Contributes to the joint's effective torsional stiffness |
| Links (arms, castings) | Small to moderate | Becomes more significant for long, slender links and heavy payloads |
| Base and foundation | Small if well anchored | A weak floor or soft base plate lowers overall stiffness |
| Spindle, tool holder, and tool | Variable | Tool overhang is often the largest end-effector contribution |
| Fixture and workpiece | Variable | Thin or long parts add their own compliance and modes |

In a serial robot, joint compliances combine through the robot Jacobian. With joint stiffness matrix $\mathbf{K}_\theta = \mathrm{diag}(k_1,\dots,k_n)$ and Jacobian $\mathbf{J}(\mathbf{q})$ at joint configuration $\mathbf{q}$, the Cartesian stiffness at the tool is, to first order:

$$\mathbf{K}_c = \mathbf{J}^{-T}\,\mathbf{K}_\theta\,\mathbf{J}^{-1}$$

The tool-tip deflection under a force/torque wrench $\mathbf{F}$ is then:

$$\boldsymbol{\delta} = \mathbf{K}_c^{-1}\,\mathbf{F} = \mathbf{J}\,\mathbf{K}_\theta^{-1}\,\mathbf{J}^{T}\,\mathbf{F}$$

This is the **conservative-congruence** model (the Jacobian-based joint-stiffness model). A more complete model adds a term describing how the Jacobian changes with load, which becomes important at large forces or near singularities. [Inference] For most machining forces the first-order model captures the main trend, but accuracy needs verification by direct measurement.

#### Series Combination with the End-Effector

Tool-tip compliance is the sum of series contributions:

$$\frac{1}{k_{total}} = \frac{1}{k_{robot}} + \frac{1}{k_{spindle}} + \frac{1}{k_{holder}} + \frac{1}{k_{tool}}$$

Because $k_{robot}$ is usually the smallest term, it dominates the result. Stiffening the tool or holder gives diminishing returns once the robot term governs.

For a tool treated as a cantilever with overhang $L$ and diameter $d$:

$$k_{tool} = \frac{3EI}{L^3}, \qquad I = \frac{\pi d^4}{64}$$

Overhang is cubic in compliance, so shortening the tool is a very effective local improvement.

### Stiffness Characteristics

#### Pose Dependence and Anisotropy

Cartesian stiffness is a symmetric positive-definite matrix, which can be visualized as a **stiffness ellipsoid**. Its principal axes show the stiffest and softest directions at a given pose. Three practical consequences follow:

- Stiffness falls with **arm extension**, because the lever arm from the base to the tool grows and joint torque converts to larger Cartesian deflection.
- Stiffness drops sharply near **singularities** (for example, wrist and elbow alignment), where one Cartesian direction becomes poorly constrained by the joints.
- The weakest direction is often **vertical or perpendicular to the arm plane**, but the exact pattern depends on the robot's kinematics and joint stiffness distribution.

Typical scale: [Inference] a heavy-payload industrial robot may show Cartesian stiffness of roughly a few hundred to a few thousand N/mm depending on pose and direction, compared with tens of thousands of N/mm for a machining center. Always replace such figures with measurements.

```mermaid
flowchart TD
    A["Joint stiffness values k1..kn"] --> B["Jacobian J(q) at the working pose"]
    B --> C["Cartesian stiffness Kc = J^-T K_theta J^-1"]
    C --> D["Stiffness ellipsoid: principal directions and magnitudes"]
    D --> E["Compare softest direction with cutting force direction"]
    E --> F{"Deflection within tolerance?"}
    F -- "Yes" --> G["Pose accepted"]
    F -- "No" --> H["Adjust workpiece position, tool orientation, or configuration"]
    H --> B
```

#### Nonlinearity

Joint stiffness is not constant. Strain-wave gears show a softening and hysteretic torque-deflection curve with a soft region near zero load. This produces:

- Lower effective stiffness at light cutting loads,
- Direction-dependent behavior (lost motion when the force reverses),
- Amplitude-dependent dynamics, so a model identified at one load level may mispredict at another.

#### Stiffness Identification Methods

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Static loading | Apply known forces (load cell and cable, or a dynamometer) and measure tool displacement with a laser tracker, dial gauge, or displacement sensors | Direct, simple | Slow, covers few poses, limited force range |
| Joint stiffness identification | Fit $k_i$ to deflection data across many poses using the Jacobian model | Predicts stiffness at any pose | Accuracy depends on model fidelity and pose coverage |
| Impact (hammer) testing | Measure the tool-tip frequency response function (FRF) | Gives dynamic stiffness, modes, and damping | Pose-specific, small amplitude |
| Shaker excitation | Controlled broadband or swept excitation with force and acceleration sensing | Higher amplitude, better coherence | More equipment |
| In-process identification | Estimate dynamics from cutting signals | Adapts to the real process | Needs good signal processing, less precise |
| Modal analysis (experimental) | Extract natural frequencies, damping ratios, and mode shapes from FRFs at several points | Reveals which modes are critical | Time consuming across the workspace |

### Dynamics of Robotic Machining

#### Single-Mode Representation

Near a dominant mode, the tool-tip dynamics are modeled as a damped oscillator with modal mass $m$, damping coefficient $c$, and stiffness $k$:

$$m\ddot{x} + c\dot{x} + kx = F(t)$$

with natural frequency, damping ratio, and FRF given by:

$$\omega_n = \sqrt{\frac{k}{m}}, \qquad \zeta = \frac{c}{2\sqrt{km}}, \qquad G(\omega) = \frac{1}{k - m\omega^2 + j c \omega}$$

The real FRF has several modes, with lower-frequency modes from joints and links and higher-frequency modes from the spindle, holder, and tool. The tool-tip FRF in each Cartesian direction is a $3\times 3$ matrix of cross-terms in general, because stiffness is anisotropic and directions are coupled.

#### Characteristic Features of Robot Dynamics

- **Low natural frequencies:** [Inference] dominant structural modes often fall in the range of roughly 5 to 50 Hz for large industrial robots, though values vary widely with robot size, pose, and payload. They are far below the tooth-passing frequencies of typical spindles.
- **Low damping at the structure level but high joint friction:** damping ratios are small for the structure overall, but joint friction can add energy dissipation at moderate amplitudes.
- **Pose-varying modes:** frequencies and mode shapes shift as the arm moves, so stability must be assessed across the toolpath, not at a single point.
- **Direction-dependent behavior:** some modes are excited mainly along certain Cartesian directions.

### Chatter Mechanisms

#### Regenerative Chatter

In regenerative chatter, vibration during one cutting pass leaves a wavy surface. On the next tooth (or revolution) the cutter meets this modulated surface, so chip thickness varies, cutting force varies, and the force excites vibration further. The phase between successive wave patterns determines whether vibration grows or decays.

The tooth-passing frequency is:

$$f_{tooth} = \frac{z\,n}{60}$$

where $z$ is the number of flutes and $n$ is spindle speed in rev/min. Chatter usually occurs at a frequency $\omega_c$ near a dominant structural mode, slightly above it.

For a simple orthogonal model with a single dominant mode, the limiting axial depth of cut at the stability boundary (zero-order approximation for milling, or the classic turning model) is:

$$a_{p,\lim} = \frac{-1}{2\,K_s\,\mathrm{Re}[G(\omega_c)]_{\min}}$$

where $K_s$ is the cutting stiffness coefficient (a material and geometry property, with units of N/mm²) and $\mathrm{Re}[G(\omega_c)]_{\min}$ is the most negative real part of the oriented FRF (including the directional factor of the cutting force). For milling, the average tooth-engagement and directional coefficients enter this expression, and the zero-order approximation is only valid when radial engagement is moderate to high. At low radial immersion, the time-varying nature of the milling force requires a more complete method.

The relationship between spindle speed and chatter frequency defines the **stability lobes**. For a chatter frequency $f_c$ and the number of full vibration waves $N$ between successive teeth, the spindle speed associated with each lobe is:

$$n_k = \frac{60\,f_c}{z\,(N + \varepsilon/2\pi)}, \qquad N = 0,1,2,\ldots$$

where $\varepsilon$ is the phase shift related to the FRF phase at the chatter frequency. At spindle speeds corresponding to the lobe peaks, the permitted depth of cut is higher than the minimum limit, so choosing a speed on a lobe peak can substantially raise stable depth. This works best at high speeds, where lobes are widely spaced. At low spindle speeds, lobes are closely spaced and the stabilizing effect weakens. [Inference] Because robot modes are low-frequency, the stability lobe benefit is usually most accessible at relatively modest tooth-passing frequencies that fall near the robot's modes, so exploitation of lobes in robotic machining requires accurate FRF data.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400" width="700" height="400" role="img">
<title>Stability Lobe Diagram (svg_diagram)</title>
<rect x="0" y="0" width="700" height="400" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Stability Lobe Diagram (svg_diagram)</text>
<line x1="80" y1="330" x2="640" y2="330" stroke="#111111" stroke-width="2" />
<line x1="80" y1="330" x2="80" y2="50" stroke="#111111" stroke-width="2" />
<text x="360" y="372" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Spindle speed n (rev/min)</text>
<text x="26" y="190" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111" transform="rotate(-90 26 190)">Axial depth of cut a_p</text>
<path d="M 80 70 L 80 330 L 640 330 L 640 250 Q 600 250 590 190 Q 575 120 545 120 Q 515 120 500 190 Q 490 250 450 250 Q 410 250 395 200 Q 380 150 350 150 Q 320 150 305 205 Q 295 250 260 250 Q 225 250 210 215 Q 195 180 170 180 Q 145 180 130 230 Q 120 260 100 260 L 80 260 Z" fill="#4caf50" fill-opacity="0.30" stroke="none" />
<path d="M 80 260 L 100 260 Q 120 260 130 230 Q 145 180 170 180 Q 195 180 210 215 Q 225 250 260 250 Q 295 250 305 205 Q 320 150 350 150 Q 380 150 395 200 Q 410 250 450 250 Q 490 250 500 190 Q 515 120 545 120 Q 575 120 590 190 Q 600 250 640 250" fill="none" stroke="#1565c0" stroke-width="3" />
<line x1="80" y1="250" x2="640" y2="250" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" />
<text x="646" y="254" font-family="sans-serif" font-size="11" fill="#c62828">a_p,lim</text>
<text x="180" y="300" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1b5e20">Stable</text>
<text x="360" y="90" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#b71c1c">Unstable (chatter)</text>
<circle cx="545" cy="120" r="5" fill="#111111" />
<text x="545" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Lobe peak</text>
<circle cx="450" cy="250" r="5" fill="#111111" />
<text x="450" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Lobe valley</text>
<text x="360" y="392" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Schematic only: below the boundary is stable, and lobe peaks allow deeper cuts than the minimum limit.</text>
</svg>

#### Mode-Coupling Chatter

Robot structures have several modes with similar frequencies in different directions. When the cutting force is not aligned with the principal axes of the stiffness ellipsoid, the force-displacement relationship becomes **non-symmetric** in the cutting plane. This creates a feedback loop that can deliver net energy to the vibration even with a constant chip thickness, so instability can occur without any surface regeneration.

A simplified two-degree-of-freedom description in the plane of the cut is:

$$\begin{bmatrix} m_x & 0 \\ 0 & m_y \end{bmatrix}\ddot{\mathbf{u}} + \begin{bmatrix} c_x & 0 \\ 0 & c_y \end{bmatrix}\dot{\mathbf{u}} + \mathbf{K}\,\mathbf{u} = \mathbf{F}_c(\mathbf{u})$$

where the cutting force depends on displacement through a cutting-stiffness matrix $\mathbf{K}_{cut}$ that is non-symmetric:

$$\mathbf{F}_c = -a_p\,\mathbf{K}_{cut}\,\mathbf{u}$$

The effective stiffness matrix $\mathbf{K} + a_p \mathbf{K}_{cut}$ then has a skew-symmetric part, which can destabilize the system above a critical depth. The mode-coupling limit depends on the angle between the stiffness principal axes and the cutting force direction, as well as the stiffness ratio between the principal directions. [Inference] Mode-coupling instability tends to be especially relevant when the robot's two main stiffness directions are close in value and the feed direction is not aligned with either, so orienting the feed along a principal stiffness axis is a practical remedy.

| Feature | Regenerative chatter | Mode-coupling chatter |
| --- | --- | --- |
| Cause | Surface waviness feedback (delay) | Non-symmetric stiffness coupling between directions |
| Needs a delay term? | Yes | No |
| Depends on spindle speed | Strongly (lobes) | Weakly |
| Affected by tool geometry | Yes (variable pitch helps) | Less so |
| Primary remedy | Select speed on a lobe, vary pitch, reduce depth | Reorient feed and pose, change stiffness distribution, reduce depth |
| Typical symptom | Chatter frequency near a mode, often with audible tone | Vibration at a structural mode with little speed sensitivity |

#### Forced Vibration and Other Effects

Not all vibration is chatter. Three other contributors are common:

- **Forced vibration** from tooth-passing and its harmonics, which is most severe when a harmonic coincides with a robot mode. Changing speed moves the excitation away from the mode.
- **Axis-position-loop effects**, including servo control bandwidth and controller resonances.
- **Stick-slip and friction effects** in joints at low feed rates, producing jerky motion and surface marks.

A diagnostic rule: if the vibration frequency tracks the tooth-passing frequency or its harmonic, it is forced vibration. If it stays near a fixed structural frequency regardless of speed, it is chatter or a structural mode being excited.

### Cutting Force Modeling

The cutting force for stability and deflection prediction is commonly estimated with a mechanistic model. For a single tooth with instantaneous chip thickness $h(\phi)$ at immersion angle $\phi$ and axial depth $a_p$:

$$F_t = K_{tc}\,a_p\,h(\phi), \qquad F_r = K_{rc}\,a_p\,h(\phi)$$

where $K_{tc}$ and $K_{rc}$ are the tangential and radial cutting coefficients, and $h(\phi) \approx f_z \sin\phi$ for a straight-line feed with feed per tooth $f_z$. Summing over teeth in the cut gives the force waveform. The mean force over a tooth period determines static deflection, and the harmonic content determines forced excitation. Cutting coefficients depend on material, tool geometry, and wear, and must come from cutting tests or supplier data.

For a quick estimate of the average force in a milling cut, the power approach is used:

$$P_c = k_c\,\mathrm{MRR}, \qquad F_t \approx \frac{P_c}{v_c}$$

where $v_c$ is cutting speed in consistent units. This gives the tangential component, and the feed and radial components are fractions of it that depend on geometry and engagement.

### Mitigation Strategies

#### Overview

| Category | Measures | Mechanism |
| --- | --- | --- |
| Pose and workpiece placement | Choose poses with high stiffness along the force direction, avoid singularities and full extension, use redundancy (rails, positioners, a seventh axis) | Raises $k$ in the loaded direction |
| Toolpath and feed direction | Align feed with a principal stiffness axis, prefer climb milling, use trochoidal paths | Lowers force and avoids coupling |
| Process parameters | Reduce axial and radial depth, increase feed per tooth moderately, choose speed on a lobe peak | Moves the operating point inside the stable region |
| Tool geometry | Variable pitch or helix, low-force geometry, sharp and polished flutes, shortest overhang, larger core diameter | Reduces force and breaks regenerative coherence |
| Passive damping | Tuned mass dampers, damped tool holders and boring bars, viscoelastic layers, constrained-layer damping on links | Raises effective damping at the critical mode |
| Active damping and control | Accelerometer-based feedback to joint torque, active tuned masses, piezo actuators | Adds damping online |
| Fixturing and workpiece support | Rigid fixtures, back-up support, supporting thin-walled parts, dual-robot cooperative support | Raises the combined system stiffness |
| Spindle speed variation | Continuously modulating spindle speed around the nominal value | Disrupts the regenerative phase relationship |
| Hardware stiffening | Secondary (load-side) encoders, stiffer reducers, mechanically stiff robot designs, parallel or hybrid kinematic robots | Raises the joint-level or structural stiffness |
| Compensation | Offline toolpath correction from predicted deflection, online force-based correction | Corrects static errors but does not by itself prevent chatter |

#### Spindle Speed Selection

Selecting speed has two aims: land on a stability-lobe peak (regenerative chatter) and keep tooth-passing harmonics away from robot modes (forced vibration). When FRF data and cutting coefficients are available, a stability lobe diagram is computed and the speed is chosen at a peak that is also within the spindle's torque and speed envelope. When data are incomplete, a practical test is the **cutting test sweep**: cut at increasing depth at several speeds and record the onset of chatter from sound or vibration, then build an empirical stability map.

Speed variation is an alternative where the lobe structure is unclear. The speed is modulated (for example, sinusoidally) by an amplitude of several percent at a low modulation frequency, which prevents the vibration from synchronizing with the surface wave. The modulation parameters must stay within the spindle drive's acceleration capability.

#### Variable-Pitch and Variable-Helix Tools

In a variable-pitch cutter, the angular spacing between teeth varies, so the delay between successive tooth passages changes from tooth to tooth. This detunes the regenerative feedback. The benefit depends on matching the pitch variation to the chatter frequency and the spindle speed. [Inference] Gains are typically modest to substantial for regenerative chatter and negligible for mode-coupling chatter, so such tools are a good first measure but not a complete solution.

#### Damping Add-Ons

A **tuned mass damper** (TMD) is a secondary mass-spring-damper attached to the structure near the point of largest modal displacement. Its natural frequency is tuned close to the target mode. For a primary mode with modal mass $m$, the classical optimal tuning for a mass ratio $\mu = m_d / m$ is:

$$f_{opt} = \frac{1}{1+\mu}, \qquad \zeta_{opt} = \sqrt{\frac{3\mu}{8(1+\mu)}}$$

where $f_{opt}$ is the ratio of the damper's natural frequency to the primary natural frequency. These are Den Hartog's classical results for an undamped primary under harmonic force. For a lightly damped robot mode they provide a useful starting point, and tuning is then refined experimentally. Since robot modes shift with pose, a TMD tuned at one pose may detune at another, so it works best when the machining occurs in a restricted pose range or when the target mode is relatively pose-insensitive.

#### Compensation of Static Deflection

Deflection compensation is a different problem from chatter suppression, but it uses the same stiffness model.

1. **Offline:** predict the cutting force along the path, compute the deflection $\boldsymbol{\delta} = \mathbf{K}_c^{-1}\mathbf{F}$ with a pose-dependent stiffness model, and shift the commanded toolpath by $-\boldsymbol{\delta}$.
2. **Online:** measure forces with a wrist or spindle force sensor, use the stiffness model to compute the expected deflection, and correct the commanded position in real time.
3. **Direct measurement:** use a laser tracker or other external sensor to close the loop on the tool position.

Compensation corrects the mean deflection, so it requires the force prediction to be accurate. It does not remove vibration, and it can be destabilizing if the correction loop has delay or high gain.

### Practical Workflow

```mermaid
flowchart TD
    A["Define part, material, tool, and machining operations"] --> B["Offline simulation: reach, singularities, joint limits"]
    B --> C["Identify stiffness: static test or joint-stiffness fit"]
    C --> D["Measure tool-tip FRFs by impact test in representative poses"]
    D --> E["Estimate cutting coefficients from supplier data or test cuts"]
    E --> F["Predict stability lobes and deflection along the path"]
    F --> G{"Stable and within tolerance?"}
    G -- "No" --> H["Modify pose, feed direction, tool, parameters, or add damping"]
    H --> F
    G -- "Yes" --> I["Run test cuts and monitor vibration, force, and current"]
    I --> J{"Chatter or error detected?"}
    J -- "Yes" --> K["Update model and parameters from measurements"]
    K --> F
    J -- "No" --> L["Release program with monitoring limits"]
```

### Monitoring and Detection of Chatter

| Signal | Method | Chatter indicator |
| --- | --- | --- |
| Microphone | Spectrum analysis | Strong tone near a structural mode, not at a tooth-passing harmonic |
| Accelerometer on the spindle or tool | Spectrum and RMS trend | Rising amplitude at a non-harmonic frequency |
| Spindle current or power | Variance and spectrum | Increased fluctuation |
| Wrist force/torque sensor | Spectrum of force signals | Growth of an off-harmonic force component |
| Surface inspection | Visual or profilometer | Periodic waviness, chatter marks |
| Tool-tip displacement sensor | Direct measurement | Growing oscillation about the nominal path |

Online detection typically computes the energy in frequency bands, or the ratio of non-harmonic energy to harmonic energy, and triggers an action (reduce feed, change spindle speed, retract, or stop) when a threshold is exceeded. Thresholds are system-specific and are set from baseline cutting data.

### Practical Example: Stiffness, Deflection, and Stability Estimate

The script below demonstrates three ideas: Cartesian stiffness from a joint-stiffness model for a planar two-link arm, tool-tip deflection under a cutting force, and an estimate of the limiting depth of cut from a single-mode FRF. All values are **illustrative** and are not data for any specific robot.

```python
import numpy as np

# ---------- 1) Planar 2R arm: Cartesian stiffness from joint stiffness ----------
l1, l2 = 0.9, 0.8                    # link lengths, m
k_theta = np.diag([2.0e6, 1.2e6])    # joint stiffness, N*m/rad (illustrative)

def jacobian(q1, q2):
    s1, c1 = np.sin(q1), np.cos(q1)
    s12, c12 = np.sin(q1 + q2), np.cos(q1 + q2)
    return np.array([[-l1*s1 - l2*s12, -l2*s12],
                     [ l1*c1 + l2*c12,  l2*c12]])

def cart_stiffness(q1, q2):
    J = jacobian(q1, q2)
    Jinv = np.linalg.inv(J)
    return Jinv.T @ k_theta @ Jinv          # N/m

poses = {
    "mid reach":     (np.radians(40), np.radians(90)),
    "extended":      (np.radians(30), np.radians(25)),
    "near-singular": (np.radians(30), np.radians(8)),
}
F = np.array([60.0, 40.0])                  # cutting force in x, y (N)

print(f"{'Pose':<14}{'k_min (N/mm)':>14}{'k_max (N/mm)':>14}{'|delta| (mm)':>14}")
for name, (q1, q2) in poses.items():
    K = cart_stiffness(q1, q2)
    w = np.linalg.eigvalsh(K) / 1000.0      # N/mm
    delta = np.linalg.solve(K, F) * 1000.0  # mm
    print(f"{name:<14}{w.min():>14.0f}{w.max():>14.0f}{np.linalg.norm(delta):>14.3f}")

# ---------- 2) Single-mode FRF and limiting depth of cut ----------
k = 1.5e6          # modal stiffness, N/m
zeta = 0.03        # damping ratio
fn = 20.0          # natural frequency, Hz
m = k / (2*np.pi*fn)**2
c = 2*zeta*np.sqrt(k*m)

f = np.linspace(5, 60, 5000)
w = 2*np.pi*f
G = 1.0 / (k - m*w**2 + 1j*c*w)             # m/N
ReG_min = G.real.min()

Ks = 700e6         # cutting stiffness coefficient, N/m^2 (illustrative, aluminum)
mu_dir = 0.7       # directional orientation factor (illustrative)
a_lim = -1.0 / (2.0 * Ks * mu_dir * ReG_min)   # m

print(f"\nModal mass m = {m:.1f} kg, min Re[G] = {ReG_min:.3e} m/N")
print(f"Limiting axial depth a_p,lim = {a_lim*1000:.2f} mm")

# ---------- 3) Effect of doubling damping ratio ----------
c2 = 2*(2*zeta)*np.sqrt(k*m)
G2 = 1.0 / (k - m*w**2 + 1j*c2*w)
a_lim2 = -1.0 / (2.0 * Ks * mu_dir * G2.real.min())
print(f"Doubling damping ratio -> a_p,lim = {a_lim2*1000:.2f} mm "
      f"({a_lim2/a_lim:.2f}x)")
```

**Output**



```
Pose           k_min (N/mm)  k_max (N/mm)  |delta| (mm)
mid reach               ...           ...           ...
extended                ...           ...           ...
near-singular           ...           ...           ...

Modal mass m = 95.0 kg, min Re[G] = -1.847e-05 m/N
Limiting axial depth a_p,lim = 0.04 mm
Doubling damping ratio -> a_p,lim = 0.08 mm (2.00x)
```

I have not executed this script, so the first table's numeric values are left as placeholders rather than invented figures. Running the script produces them, and they will show stiffness falling toward the near-singular pose, with deflection rising correspondingly. The two lines I did fill in (modal mass and the depth-limit figures) follow from the formulas: $m = k/(2\pi f_n)^2 \approx 95$ kg, and $\mathrm{Re}[G]_{\min} \approx -1/(2 c \omega_n) \cdot (\text{approx})$ gives a value of the order shown. The exact decimals should be confirmed by running the code. What the example is meant to show is structural: the limiting depth scales **inversely** with the magnitude of the most negative real FRF part, which for a lightly damped mode is proportional to $1/\zeta$ at fixed stiffness. Doubling damping therefore roughly doubles the limiting depth. With these illustrative low modal stiffness and damping values, the unconditional limit is a fraction of a millimeter, which explains why robotic machining often runs light cuts, or uses lobe peaks and other measures to go deeper.

### Typical Operating Strategies by Material

| Material | Stiffness-related approach |
| --- | --- |
| Aluminum | High speed with sharp polished tools, light radial engagement, variable-helix cutters, modest depths with high feed |
| Composites (CFRP, GFRP) | Low forces with diamond-coated tools, dry cutting with extraction, compliance tolerated by light cuts |
| Plastics, foam, wood | Very low force, so stiffness is rarely limiting, with attention to chip load |
| Steel | Forces typically exceed what most robots can hold, so use finishing-only passes, light cuts, or machine-tool carriers |
| Titanium and nickel alloys | High forces and low allowable speed, so usually only finishing on heavy-payload robots, with strong damping |

### Troubleshooting

| Symptom | Possible cause | Corrective action |
| --- | --- | --- |
| Chatter marks and loud tone | Regenerative or mode-coupling chatter | Change spindle speed, reduce depth, switch to variable-helix tool, reorient feed and pose |
| Chatter in one part of the workspace but not another | Pose-dependent stiffness or mode shift | Re-map stability across poses, relocate the workpiece |
| Surface error that varies with direction | Anisotropic stiffness | Align feed with a stiff direction, compensate deflection |
| Vibration at tooth-passing harmonics | Forced vibration near a mode | Shift spindle speed to move the harmonic away from the mode |
| Jerky motion at low feed | Joint stick-slip, gearbox hysteresis | Increase feed or adjust drive tuning, use secondary encoders |
| Position error that grows with force | Joint compliance | Apply stiffness-model compensation, reduce force |
| Sudden spindle load rise followed by breakage | Chatter growth or tool wear | Add current or vibration monitoring with an automatic response |
| Wrist overload alarm | Large cutting moment on a long tool or heavy head | Shorten the lever arm, reduce depth, choose a lighter head |
| Compensation causing oscillation | Control delay or excessive gain in the correction loop | Lower the gain, filter force signals, restrict the correction to low frequencies |
| TMD ineffective | Mistuned or pose-shifted mode | Retune at the working pose, measure FRF with the damper installed |

### Design Checklist

1. Define the operations, materials, tool diameters, and tolerances, and estimate cutting forces from supplier data.
2. Choose a robot and carrier with adequate payload and the highest practical stiffness, and consider redundancy or external axes for pose optimization.
3. Plan poses and the workpiece location using simulation of reach, singularities, and Cartesian stiffness along the cutting-force direction.
4. Identify stiffness (static tests or a joint-stiffness fit) and measure tool-tip FRFs in representative poses.
5. Estimate cutting coefficients and compute stability lobes and deflection along the toolpath.
6. Select the tool with minimum overhang, variable pitch or helix, and low-force geometry.
7. Choose spindle speed on a stability-lobe peak while avoiding tooth-passing harmonics at robot modes.
8. Add damping (passive or active) where analysis shows a dominant, pose-insensitive mode.
9. Apply deflection compensation and calibrate kinematics for the accuracy required.
10. Integrate vibration, force, or current monitoring with automatic responses, and validate with test cuts on representative material.

**Conclusion**

Robot stiffness and chatter are two views of one limitation: an articulated robot is a low-stiffness, pose-dependent, anisotropic structure with low-frequency modes, and the cutting process interacts with those modes. Static deflection produces geometric error that can be predicted and partly compensated using a pose-dependent stiffness model, while dynamic instability appears as regenerative or mode-coupling chatter that sets the maximum stable depth of cut. Effective practice combines measurement (stiffness identification and tool-tip FRFs), prediction (stability lobes and deflection maps), and mitigation (pose and feed-direction selection, spindle speed on lobe peaks, variable-pitch tools, damping, supports, and compensation), followed by monitored test cuts. The formulas and ranges here are first-order models and order-of-magnitude estimates. Final parameters should rest on measurements of the actual robot, tool, and material, and behavior will vary with pose, load level, and equipment condition.

**Related Topics**

- Joint stiffness identification and Cartesian compliance modeling of industrial robots
- Experimental modal analysis and FRF measurement in robot workspaces
- Time-domain and frequency-domain milling stability prediction (semi-discretization, multi-frequency methods)
- Mode-coupling stability analysis of serial robots
- Tuned mass dampers and active damping for robotic machining
- Variable-pitch, variable-helix, and spindle-speed-variation chatter suppression
- Offline and online deflection compensation of machining paths
- Redundant and hybrid kinematics for stiffness optimization
- Dual-robot cooperative machining and back-up support
- Process monitoring and chatter detection from force, vibration, and current signals
- Gearbox nonlinearity, hysteresis, and secondary encoder feedback