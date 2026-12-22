## Residual magnetism and demagnetization


### Introduction and Scope

**Residual magnetism** is the magnetization that a ferromagnetic body retains after the external field that produced it is removed. In magnetic and noncontact end-effectors it shows up in four places:

- In the **gripper**: electromagnet cores, pole pieces, wear plates, and the OFF state of switchable magnets.
- In the **workpiece**: blanks, plates, castings, and machined parts that were lifted, fanned, clamped, or conveyed magnetically.
- In **tooling and fixtures**: steel nests, guides, and conveyors that become magnetized over time.
- In **nearby sensors and electronics**: encoders, Hall sensors, force/torque sensors, and compasses, which are disturbed by stray fields from magnetized parts.

**Demagnetization** is any process that drives the net remanent magnetization of a body toward zero. In industry this almost always means subjecting the body to an alternating or reversing field whose amplitude starts high and decays gradually to near zero.

**Key Points**

- Residual magnetism is a consequence of magnetic hysteresis. It cannot be eliminated by simply switching a field off.
- The retained state depends on the material's coercivity, the peak field previously applied, the part's shape (demagnetizing factor), and whether the magnetic circuit was closed or open when the field was removed.
- Residual fields cause sheet clinging, chip and swarf adhesion, release failures, arc blow in welding, and sensor errors. They are a real source of double picks and dropped or dragged parts.
- Reliable demagnetization requires three things: a starting amplitude well above the part's coercivity, polarity reversal at every step, and a slow, smooth amplitude decay to well below coercivity.
- AC demagnetization at line frequency only penetrates the skin depth of the steel (a few millimeters). Thick sections need low-frequency or stepped DC reversing methods.
- The result must be verified with a gaussmeter or fluxgate. Acceptance limits come from the part drawing, customer, or process, and are not universal.
- Heating above the Curie temperature erases magnetization but is rarely practical because it affects metallurgy and dimensions.

### Magnetic Fundamentals

#### Hysteresis, remanence, and coercivity

In a ferromagnet the flux density is related to the field and magnetization by

$$B = \mu_0 (H + M)$$

where $H$ is the magnetic field strength, $M$ is the magnetization, and $\mu_0 = 4\pi \times 10^{-7}\ \text{H/m}$. Cycling $H$ between large positive and negative values traces a closed **B-H hysteresis loop**. Three loop features matter for residual magnetism:

| Quantity | Meaning | Relevance |
| --- | --- | --- |
| Saturation $B_s$ | Flux density when nearly all magnetic domains are aligned | Upper bound on holding force and residual field |
| Remanence $B_r$ (retentivity) | Flux density remaining when $H$ returns to zero in a closed circuit | Upper bound on residual magnetization |
| Coercivity $H_c$ | Reverse field needed to bring $B$ to zero | Sets how hard a part is to demagnetize |

Magnetically **soft** materials (low $H_c$, narrow loop) magnetize and demagnetize easily. Magnetically **hard** materials (high $H_c$, wide loop) retain magnetization strongly and need a larger reversing field to erase it.

| Material class | Representative coercivity $H_c$ | Residual tendency | Demagnetization difficulty |
| --- | --- | --- | --- |
| Annealed electrical (silicon) steel | About 10–50 A/m | Low | Easy |
| Annealed low-carbon steel, soft iron | About 50–300 A/m | Low to moderate | Easy to moderate |
| Medium-carbon or alloy steel (normalized) | About 300–1,500 A/m | Moderate | Moderate |
| Hardened tool or bearing steel, martensitic stainless | About 1–10 kA/m | High | Harder, needs a stronger starting field |
| Alnico (permanent magnet, for comparison) | About 50–130 kA/m | Very high | Not a demagnetization target |
| NdFeB (permanent magnet, for comparison) | About 900–2,800 kA/m | Very high | Not practically demagnetized by field |

These ranges are representative and depend on grade, heat treatment, cold work, and stress state [Inference]. Cold working, hardening, and high carbon content all raise coercivity.

#### Self-demagnetization and shape

A magnetized body generates its own opposing field inside itself, the **demagnetizing field**:

$$H_d = -N M$$

where $N$ is the demagnetizing factor (between 0 and 1 along an axis, with $N_x + N_y + N_z = 1$ for an ellipsoid). The operating point of the material after the external field is removed lies where its demagnetization curve meets the load line set by the **permeance coefficient**:

$$P_c = \frac{B_d}{\mu_0 |H_d|} = \frac{1-N}{N}$$

Shape therefore controls how much magnetization survives:

| Geometry and magnetization direction | Approx. $N$ | $P_c$ | Retention tendency |
| --- | --- | --- | --- |
| Sphere | 1/3 | 2 | Moderate |
| Long rod, magnetized along its axis (aspect ratio $m = 10$) | About 0.02 | About 49 | High |
| Thin sheet magnetized through its thickness | Close to 1 | Close to 0 | Very low, strong self-demagnetization |
| Thin sheet magnetized in its plane | Small | Large | High |

For a prolate spheroid with large aspect ratio $m = L/D$, the axial factor is approximately

$$N_a \approx \frac{\ln(2m) - 1}{m^2}$$

For $m = 10$ this gives $N_a \approx 0.020$. Sheet blanks that were exposed to in-plane fields (for example from a fanning magnet at the stack edge, or by lying in a magnetic conveyor) therefore retain far more magnetization than blanks that were pulled off a flat magnet face.

For a uniformly magnetized long rod, the flux density near the center of an end face is approximately

$$B_{pole} \approx \frac{\mu_0 M_{eff}}{2}$$

where $M_{eff}$ is the retained magnetization. Surface readings concentrate at ends, corners, edges, and holes, because those are the places where the magnetization direction changes abruptly.

#### Closed versus open circuits

A magnetized body in a **closed magnetic circuit** (for example an electromagnet's core pressed against a steel workpiece with no air gap) has an effective $N \approx 0$ and $P_c \to \infty$. Its operating point sits near $B_r$, so nearly the full remanence persists. Opening the circuit (lifting the part, creating an air gap) raises the demagnetizing field and collapses the flux. This explains a common field observation: a part sticks to a de-energized electromagnet while in contact, then falls away once lifted a fraction of a millimeter.

The residual holding force across the interface follows the Maxwell stress:

$$F_{res} = \frac{B_{res}^2 A}{2\mu_0}$$

**Example**

A soft-steel electromagnet core with a remanent flux density of $B_{res} = 0.3\ \text{T}$ at a closed, zero-gap interface of $A = 100\ \text{cm}^2 = 0.01\ \text{m}^2$:

$$F_{res} = \frac{(0.3)^2 (0.01)}{2(4\pi \times 10^{-7})} \approx 358\ \text{N}$$

That is roughly 36 kgf of residual pull from a de-energized device. Real values depend on the core material, gap, surface finish, and the history of the last current pulse. A single measurement on the real assembly is required.

### Sources of Residual Magnetism

| Source | Mechanism | Typical consequence |
| --- | --- | --- |
| Electromagnet or electro-lifting magnet cores | Core remanence after current is switched off | Parts stick or are dragged at release |
| Electropermanent (EPM) and switchable magnet OFF state | Imperfect internal flux short-circuit, and pole-piece remanence | Small but nonzero external field and pull |
| Fanning magnets and magnetic stack handling | In-plane magnetization of blank edges | Blanks cling to each other, double picks |
| Magnetic conveyors, lifting magnets, chucks | Contact with strong fields during transport or workholding | Parts arrive magnetized at the next station |
| Magnetic particle inspection (MPI) | Deliberate circular or longitudinal magnetization for crack detection | Strong residual fields that must be removed afterward |
| Electric current through or near parts | Resistance welding, arc welding, grounding clamps, busbars | Residual circular or longitudinal magnetization, arc blow in later welding |
| Machining and grinding with magnetic chucks | Prolonged holding in a static field | Chips cling to parts and spindles |
| Cold work, rolling, and plastic deformation | Stress-induced domain alignment in the Earth's field | Weak but persistent magnetization (tens of microtesla, comparable to Earth's field) [Inference] |
| Mechanical impact in an ambient field | Domain wall motion while aligned with a field | Weak magnetization along the field direction |
| Tool and fixture contact | Contact with magnetized steel | Gradual magnetization of fixtures and nests |

### Effects on Gripping and Downstream Processes

| Effect | Mechanism | Where it matters |
| --- | --- | --- |
| Sheet clinging and double picks | Magnetized adjacent blanks attract each other | Destacking, press feeding |
| Release failure or drag | Residual pull between gripper poles and part | Pick-and-place of steel parts, magnetic grippers |
| Chip and swarf adhesion | Magnetized parts and spindles attract ferrous fines | Machining, assembly, cleanliness-critical parts |
| Arc blow in welding | A magnetized part deflects the welding arc | Arc welding of steel assemblies |
| Sensor errors | Stray fields offset Hall sensors, magnetic encoders, compasses, and force/torque sensor electronics | Robot end-of-arm sensing |
| Accelerated wear | Magnetized bearings and gears collect abrasive particles | Bearings, gears, precision mechanisms |
| Coating and painting defects | Attracted particles contaminate surfaces | Finishing lines |
| Magnetic media and instruments disturbed | Stray field exposure | Test labs, electronics assembly |
| Magnetic residue in NDT results | Remanent fields mask or mimic indications | Inspection |

### Measurement and Acceptance

#### Units

| Quantity | SI | CGS | Conversion |
| --- | --- | --- | --- |
| Flux density $B$ | tesla (T) | gauss (G) | 1 T = 10,000 G; 1 mT = 10 G; 1 G = 100 µT |
| Field strength $H$ | A/m | oersted (Oe) | 1 Oe = 79.577 A/m |
| In air | $B = \mu_0 H$ | 1 Oe ≈ 1 G | 1 A/m ≈ 1.2566 µT |

The Earth's field is about 25–65 µT (0.25–0.65 G) depending on location. Measurements near this level must account for it.

#### Instruments

- **Hall-effect gaussmeter:** a thin probe measures the field component perpendicular to the probe face. It is the most common instrument for residual field checks.
- **Fluxgate magnetometer:** high sensitivity (down to nanotesla) for very low acceptance limits.
- **Field-indicator or pocket gauge (needle or bimetal strip type):** a go/no-go check at about the 0.1–1 mT scale [Inference].
- **Compass or magnetic particle paste:** a qualitative indicator only.
- **Pull-off force test:** a load cell measures the force needed to separate a standard steel test piece from the gripper or workpiece, which directly measures the effect that matters in gripping.

#### Measurement procedure

1. Zero the probe in a low-field region or zero-gauss chamber, and note the ambient field.
2. Select the probe orientation (axial or transverse) and hold the probe consistently, as close as practical to the surface.
3. Scan the **ends, corners, edges, holes, and sharp section changes**, since the highest readings occur there.
4. Measure all three field components when the specification is vector-based. Many specifications use the maximum absolute reading.
5. Record the peak reading, the location, and the probe distance.
6. Repeat after demagnetization and again after a waiting period, since weakly magnetized parts can drift (magnetic after-effect) [Inference].

Circular (closed-loop) magnetization inside a part, for example from current passed through it, can leave almost no external field and is therefore difficult to detect with a gaussmeter [Inference].

#### Acceptance levels

Limits are set by the part drawing, customer specification, or process engineering. The following are commonly cited, representative thresholds, not universal requirements [Inference]:

| Application | Commonly cited limit |
| --- | --- |
| Post-inspection (MPI) parts, aerospace and critical rotating components | About 0.3 mT (3 G) or lower |
| Precision bearings and instrument parts | About 0.2–0.5 mT (2–5 G) |
| Welding preparation (arc blow risk) | Arc blow is often reported once fields exceed roughly 2 mT (20 G) |
| General machined parts (chip cling) | A few mT is often tolerable |
| Sheet stacks (double-pick risk) | Process-dependent, established empirically |
| Gripper release | Defined as a residual pull force relative to part weight |

### Demagnetization Principles

A hysteresis loop has memory. To erase it, the material must be driven into a succession of minor loops of shrinking amplitude. Each reversal leaves a slightly smaller remanence than the one before it, and the sequence spirals toward the origin.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" font-family="Arial, Helvetica, sans-serif" font-size="12">

<rect width="760" height="380" fill="`#ffffff`" />

<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="`#222222`">Hysteresis loop and decaying-field demagnetization (svg_diagram)</text>

<text x="200" y="46" text-anchor="middle" font-weight="bold" fill="`#222222`">B-H loop with reversal spiral</text>

<line x1="40" y1="190" x2="360" y2="190" stroke="`#333333`" stroke-width="1.5" />

<line x1="200" y1="55" x2="200" y2="325" stroke="`#333333`" stroke-width="1.5" />

<text x="366" y="194" fill="`#222222`">H</text>

<text x="206" y="64" fill="`#222222`">B</text>

<path d="M 320 85 C 260 88 215 105 200 120 C 185 135 172 165 165 190 C 155 235 120 285 80 295" fill="none" stroke="`#2c6fbb`" stroke-width="2.5" />

<path d="M 80 295 C 140 292 185 275 200 260 C 215 245 228 215 235 190 C 245 145 280 95 320 85" fill="none" stroke="`#2c6fbb`" stroke-width="2.5" />

<polyline points="320,85 120,280 280,110 150,245 250,140 175,215 225,165 190,195 208,183 200,190" fill="none" stroke="`#c0392b`" stroke-width="1.8" />

<circle cx="200" cy="190" r="4" fill="`#c0392b`" />

<text x="208" y="116" fill="`#222222`">Br</text>

<text x="240" y="208" fill="`#222222`">Hc</text>

<text x="140" y="208" fill="`#222222`">-Hc</text>

<text x="326" y="80" fill="`#222222`">Saturation</text>

<text x="200" y="348" text-anchor="middle" fill="`#444444`">Blue: outer loop. Red: shrinking reversals (schematic).</text>

<text x="585" y="46" text-anchor="middle" font-weight="bold" fill="`#222222`">Applied field amplitude versus time</text>

<line x1="430" y1="190" x2="740" y2="190" stroke="`#333333`" stroke-width="1.5" />

<line x1="430" y1="75" x2="430" y2="305" stroke="`#333333`" stroke-width="1.5" />

<text x="716" y="208" fill="`#222222`">time</text>

<text x="436" y="72" fill="`#222222`">H(t)</text>

<line x1="430" y1="170" x2="740" y2="170" stroke="`#8e44ad`" stroke-width="1.2" stroke-dasharray="5 4" />

<line x1="430" y1="210" x2="740" y2="210" stroke="`#8e44ad`" stroke-width="1.2" stroke-dasharray="5 4" />

<text x="722" y="165" fill="`#8e44ad`">+Hc</text>

<text x="722" y="226" fill="`#8e44ad`">-Hc</text>

<polyline points="440,90 500,126 560,149 620,164 680,173" fill="none" stroke="`#999999`" stroke-width="1" stroke-dasharray="2 3" />

<polyline points="470,270 530,241 590,223 650,211 710,203" fill="none" stroke="`#999999`" stroke-width="1" stroke-dasharray="2 3" />

<polyline points="440,90 470,270 500,126 530,241 560,149 590,223 620,164 650,211 680,173 710,203" fill="none" stroke="`#c0392b`" stroke-width="2" />

<text x="446" y="84" fill="`#222222`">H0 well above Hc</text>

<text x="585" y="335" text-anchor="middle" fill="`#444444`">Alternate polarity, shrink amplitude gradually, finish well below Hc.</text>

</svg>

#### Governing rules

1. **Start above coercivity.** The first peak field must exceed the part's coercivity by a comfortable margin so the material begins on its outer loop. A common practice is a peak field several times $H_c$ [Inference].
2. **Reverse polarity on every step.** A unidirectional decay leaves residual magnetization.
3. **Decay gradually.** The ratio $q$ between successive half-cycle amplitudes should be close to 1.
4. **Finish well below $H_c$.** The last steps should be small compared with coercivity, and the process must not end abruptly with a large field.
5. **Ensure the field reaches the volume that is magnetized.** Alternating fields are attenuated inside conductive steel (see skin depth below).

#### Step-ratio model

A rate-independent play (backlash) operator with half-width $r$ equal to the coercivity is a minimal hysteresis model. It captures why gradual decay works. For alternating peaks $A_k = A_0 q^k$ with $A_0 > r$, the model's residual state freezes at a value bounded by

$$|y_{res}| \lesssim r \cdot \frac{1-q}{1+q}$$

The residual falls toward zero as $q \to 1$, and an abrupt cutoff ($q = 0$) leaves the largest residual. The model is a teaching idealization. Real materials have rounded loops, rate effects, and non-uniform magnetization.

**Example**

The following script applies the play operator with saturation $M = M_s \tanh(y/a)$ and compares abrupt switch-off against decaying-field sequences. Parameters are normalized and illustrative:

```python
import math

def play(y, h, r):
    """Play (backlash) operator with half-width r (coercivity)."""
    return max(h - r, min(h + r, y))

def demag_residual(a0, q, r=1.0, a=1.0, floor=1e-3):
    """Alternating peaks +a0, -q*a0, +q^2*a0, ... then field to zero.
    Returns normalized residual magnetization M/Ms."""
    y, amp, sign = 0.0, a0, 1.0
    while amp > floor * r:
        y = play(y, sign * amp, r)
        amp *= q
        sign = -sign
    y = play(y, 0.0, r)
    return math.tanh(y / a)

for q in (0.0, 0.5, 0.8, 0.9, 0.95):
    m = demag_residual(a0=5.0, q=q)
    print(f"{q:5.2f}  residual M/Ms = {m:+.4f}")
```

**Output**

```text
 0.00  residual M/Ms = +0.7616
 0.50  residual M/Ms = +0.2449
 0.80  residual M/Ms = -0.0485
 0.90  residual M/Ms = -0.0294
 0.95  residual M/Ms = -0.0195
```

An abrupt switch-off from saturation (first row) leaves about 76% of saturation magnetization in this model, while finer decay steps reduce the residual by an order of magnitude or more. The sign alternation of the residual reflects which half-cycle the sequence froze on.

### Demagnetization Methods

| Method | Principle | Best for | Limitations |
| --- | --- | --- | --- |
| AC coil, pass-through (conveyor or manual) | Part moves out of a 50/60 Hz coil field, which decays spatially | Small to medium parts, high throughput | Skin-depth limited, needs orientation and slow withdrawal |
| AC coil, fixed with decaying current | Current in a stationary coil ramps down electronically | Single large parts, fixtures | Needs a controllable AC supply |
| DC reversing with stepped decay | A DC field reverses polarity and shrinks in steps, at very low effective frequency | Thick sections, large castings, forgings | Slower, needs dedicated equipment |
| Capacitor ring-down (damped LC oscillation) | A charged capacitor rings down through a coil | Compact gripper coils, small coil stations | Requires bipolar-rated capacitors, damping must be tuned |
| Controlled reverse-current cycle (H-bridge) | A driver applies alternating pulses with a programmed amplitude decay | Electromagnet release cycles | Needs a bridge driver and a controller |
| Thermal (above Curie temperature) | Thermal agitation erases domain alignment | Rare, special cases | Alters metallurgy and dimensions, impractical in most lines |
| Mechanical shock or vibration | Domain-wall motion in an ambient field | Not recommended as a primary method | Unreliable, incomplete, may leave residual in the ambient field's direction |

#### AC decaying-field demagnetizers

A conveyorized or handheld AC coil produces an alternating field that is largest near the coil and decays along its axis. A part moving away from the coil experiences a succession of half-cycles with shrinking amplitude. If the axial field decays approximately exponentially with characteristic length $\lambda$, then the amplitude ratio between successive half-cycles is

$$q = \exp\!\left(-\frac{v}{2 f \lambda}\right)$$

where $v$ is the part's withdrawal speed and $f$ is the supply frequency.

**Example**

With $f = 50\ \text{Hz}$ and $\lambda = 0.1\ \text{m}$, a withdrawal speed of $v = 0.2\ \text{m/s}$ gives $q = e^{-0.02} \approx 0.980$, while $v = 2\ \text{m/s}$ gives $q = e^{-0.2} \approx 0.819$. Slower withdrawal yields a gentler decay and, per the step-ratio model, a lower residual. The coil's characteristic length and field profile are properties of the specific unit and must be measured or taken from vendor data.

Practical rules for coil demagnetizing:

- Orient long parts with their long axis along the coil axis, because this is the direction in which a long part retains the most magnetization.
- Pass the part through the coil's strongest region (close to the inner wall) and continue moving it away along the axis until it is well clear of the coil. A common guideline is at least about 1 m (3 ft), with the coil energized throughout [Inference].
- Do not de-energize the coil while the part is inside or close to it. Switching off in the field leaves an abrupt, uncontrolled residual.
- Do not rotate or tumble parts in the field while withdrawing them. Keep the orientation steady.
- Process parts individually or in non-magnetic baskets with space between them. Stacked or touching parts partly shield each other and distort the field.
- Repeat the cycle if the first pass leaves a reading above the limit.
- Keep steel tools, fixtures, and trays out of the coil region. They are themselves magnetized by the field and can re-magnetize the part.

#### Skin depth limitation

Eddy currents in conductive steel attenuate an alternating field with depth. The classical skin depth is

$$\delta = \frac{1}{\sqrt{\pi f \mu_0 \mu_r \sigma}}$$

where $\mu_r$ is the relative permeability and $\sigma$ the electrical conductivity. Because the effective $\mu_r$ in steel is high, a 50/60 Hz field penetrates only millimeters. Inner regions of thick sections stay magnetized, and a low-frequency or stepped DC approach is required.

**Example**

```python
import math

MU0 = 4e-7 * math.pi
MU_R = 200.0       # effective relative permeability (illustrative)
SIGMA = 6.0e6      # S/m, typical carbon steel order of magnitude

def skin_depth(f, mu_r, sigma):
    return 1.0 / math.sqrt(math.pi * f * MU0 * mu_r * sigma)

print(f"{'f (Hz)':>7} {'delta (mm)':>12} {'2*delta (mm)':>14}")
for f in (50.0, 5.0, 1.0, 0.1):
    d = skin_depth(f, MU_R, SIGMA) * 1e3
    print(f"{f:7.1f} {d:12.2f} {2*d:14.1f}")
```

**Output**

```text
 f (Hz)   delta (mm)   2*delta (mm)
   50.0         2.05            4.1
    5.0         6.50           13.0
    1.0        14.53           29.1
    0.1        45.94           91.9
```

As a screening rule, AC demagnetization is effective for sections up to roughly $2\delta$ thick [Inference]. The effective $\mu_r$ changes with field amplitude and material, so real penetration varies. Thick plate or massive castings therefore call for a very low-frequency or stepped DC reversing demagnetizer.

#### DC reversing and stepped demagnetization

A programmable DC supply drives a coil (or current through the part) with a series of steps: reverse polarity, reduce amplitude by a fixed factor, dwell until the field penetrates, repeat. Because the dwell per step can be long, the effective frequency is far below 1 Hz and the field penetrates thick sections. The trade-off is cycle time, since a decay with $q = 0.9$ from $5H_c$ down to $H_c$ takes about 15 reversals, and each reversal may last seconds for large parts.

#### Capacitor ring-down

A charged capacitor $C$ discharged through a coil of inductance $L$ and series resistance $R$ produces a damped oscillation when underdamped. The damping ratio and the half-cycle amplitude ratio are

$$\zeta = \frac{R}{2}\sqrt{\frac{C}{L}}, \qquad q = \exp\!\left(-\frac{\pi \zeta}{\sqrt{1-\zeta^2}}\right)$$

The number of half-cycles to decay from a starting field $H_0$ to coercivity $H_c$ is

$$n = \frac{\ln(H_0/H_c)}{\ln(1/q)}$$

**Example**

A target of $q = 0.9$ requires $\zeta \approx 0.0335$. For $L = 20\ \text{mH}$ and $C = 2200\ \mu\text{F}$:

- Natural frequency: $f_0 = 1/(2\pi\sqrt{LC}) \approx 24.0\ \text{Hz}$.
- Required total loop resistance: $R = 2\zeta\sqrt{L/C} \approx 0.20\ \Omega$.
- Half-cycles from $5H_c$ to $H_c$: $n = \ln 5/\ln(1/0.9) \approx 15.3$.
- Duration: about $15.3/(2 \times 24.0) \approx 0.32\ \text{s}$.

This is an illustrative first-pass design. In a real core, inductance varies with saturation, and eddy currents in solid steel add damping that shortens the ring-down and changes $q$. Measure the actual current waveform on the hardware.

Important hardware notes:

- Polarized electrolytic capacitors cannot tolerate voltage reversal. Use film or other non-polarized capacitors, or an arrangement rated for reversal.
- The discharge switch must conduct in both directions (for example, anti-parallel thyristors or a bidirectional switch arrangement).
- Stored energy $E = \tfrac{1}{2}CV^2$ must be bled safely after use.

#### Thermal demagnetization

Heating a ferromagnet above its Curie temperature (about 770 °C for pure iron, and roughly 700–770 °C for most steels [Inference]) destroys long-range magnetic order. Cooling in a low field restores a demagnetized state. In practice this is only applicable where the part is already being heat treated, because it changes microstructure, hardness, and dimensions.

### Demagnetizing the Gripper Itself

#### Electromagnet and electro-lifting magnet release

A core's remanence leaves residual holding force after the current is switched off. Common countermeasures:

- Use soft, low-coercivity core material and laminated or slit constructions to reduce remanence and speed flux decay.
- Include a small non-magnetic gap or wear plate in the circuit (this lowers remanence at the cost of peak holding force) [Inference].
- Apply a **release cycle** of reverse-polarity pulses with decreasing amplitude, driven by an H-bridge or a reversing contactor arrangement. A single full-amplitude reverse pulse can re-magnetize the core in the opposite polarity, so amplitude and duration must be tuned to the core.
- Provide a flyback or clamp network to manage inductive energy, and verify the current waveform on an oscilloscope.

```mermaid
sequenceDiagram
    participant PLC
    participant Driver as H-bridge Driver
    participant Coil as Gripper Coil
    participant Sensor as Hall Sensor
    PLC->>Driver: Request RELEASE
    Driver->>Coil: Reverse pulse, amplitude I1
    Driver->>Coil: Forward pulse, amplitude q x I1
    Driver->>Coil: Reverse pulse, amplitude q^2 x I1
    Note over Driver,Coil: Continue until amplitude below stop threshold
    Driver->>Coil: Output off
    PLC->>Sensor: Read residual field
    Sensor-->>PLC: Residual below limit?
    PLC->>PLC: Retract slowly if OK, otherwise hold and alarm
```

#### Electropermanent and switchable magnets

An electropermanent magnet (EPM) holds a part with a fixed high-coercivity magnet (typically NdFeB) and a switchable low-coercivity magnet (typically Alnico) whose magnetization is reversed by a current pulse. Mechanical switchable permanent magnets (SPMs) rotate or slide magnets to short-circuit flux internally. In both, the OFF state is a flux-recirculation state, not a true demagnetized state:

- The NdFeB elements remain magnetized in every state and cannot be demagnetized by the field levels used in these devices.
- The external field in the OFF state is small but nonzero. It depends on pole-piece geometry, magnet matching, and manufacturing tolerance.
- The pole pieces and any steel wear plates can carry remanence. Hard-coated or high-carbon plates retain more.
- Partial Alnico reversal or an oscillating pulse sequence can reduce pole-piece remanence, but cannot reduce NdFeB elements.
- A Hall sensor at the pole face is the standard way to confirm the OFF state, and its threshold should be calibrated against measured residual pull.

#### Pole faces, wear plates, and contamination

- Use low-coercivity steels for pole faces where possible.
- Clean swarf from pole faces regularly, since adhered particles act as an air gap and a contamination source.
- Mark magnetized-tool zones, and keep unrelated steel tools away from the gripper.

### Process Design and Integration

#### Where to place demagnetization

- **Before the gripper** (upstream): remove remanence from blanks that will be fanned and picked, to cut the clinging that causes double picks.
- **After magnetic handling or inspection**: remove strong residuals that would affect welding, machining, or assembly.
- **At the gripper**: run a release cycle every time a magnetic gripper releases a part when its residual pull is a concern.
- **Before sensitive operations**: precision assembly, welding, painting, or measurement.

```mermaid
flowchart TD
    A["Measure residual field"] --> B{"Above acceptance limit?"}
    B -->|No| Z["Release part to next process"]
    B -->|Yes| C{"Section thickness vs AC skin depth"}
    C -->|"Thin or small section"| D["AC decaying-field coil, pass-through"]
    C -->|"Thick or large section"| E["Low-frequency or stepped DC reversing demagnetizer"]
    C -->|"Many small parts"| F["Basket through coil, parts separated"]
    D --> G["Remeasure at ends, edges and corners"]
    E --> G
    F --> G
    G --> H{"Within limit?"}
    H -->|Yes| Z
    H -->|No| I{"Second pass tried?"}
    I -->|No| C
    I -->|Yes| J["Reject, inspect for hardened or cold-worked areas, review settings"]
```

#### Design checklist

1. Define the acceptance limit for each downstream process (gripper release, welding, machining, assembly, sensor proximity).
2. Characterize the material: grade, hardness, thickness, shape, and previous magnetic history.
3. Estimate coercivity and choose a starting field with margin.
4. Choose the method (AC coil, DC stepped, ring-down, or H-bridge cycle) based on thickness relative to skin depth and throughput.
5. Fix part orientation and withdrawal path, and remove steel objects from the demagnetizing zone.
6. Specify measurement points (ends, edges, holes), the instrument, and the pass/fail rule.
7. Provide interlocks so the station reports fault if the coil current, supply, or field is not within range.
8. Validate on worst-case parts (hardest, thickest, most magnetized).

#### Suggested I/O map

| Signal | Direction (from PLC) | Meaning |
| --- | --- | --- |
| DEMAG_START | Output | Start the demagnetization cycle |
| DEMAG_RUNNING | Input | Cycle in progress |
| DEMAG_DONE | Input | Cycle complete without fault |
| DEMAG_FAULT | Input | Coil overcurrent, supply fault, or cycle aborted |
| RESIDUAL_OK | Input | Post-cycle reading below limit |
| PART_PRESENT | Input | Part in the demagnetizing zone |

### Safety, Standards, and Handling

- **Stray fields near people:** a commonly cited exclusion level for wearers of pacemakers and other implants is 0.5 mT (5 G). Demagnetizing coils and energized grippers can exceed it close to the device, so mark and guard accordingly. Follow applicable occupational static and low-frequency field exposure guidance (for example ICNIRP) for your jurisdiction.
- **Electrical hazards:** demagnetizing coils operate from mains or from capacitor banks. Capacitor banks need bleed resistors and a clear discharge procedure before service, and coil connections need guarding.
- **Thermal limits:** coils run hot in continuous duty. Observe duty-cycle ratings and thermal cutouts.
- **Pinch and attraction hazards:** magnetized parts and tools can attract loose steel suddenly.
- **Robot and cell safety:** ISO 10218-1 and -2 govern industrial robot and cell safety. Where a release-failure or residual-pull detection is part of a safety function, a risk assessment (for example per ISO 13849-1) determines the required performance level.
- **Demagnetization guidance in NDT practice:** ISO 9934-1 and ASTM E1444 (magnetic particle testing) include guidance on post-inspection demagnetization. Check the current edition and the specification that applies to your part.
- **Sensitive equipment:** keep magnetic media, medical devices, and magnetometers outside the field zone, and avoid placing sensors close to an active demagnetizing coil.

### Failure Modes and Troubleshooting

| Symptom | Likely causes | Checks and remedies |
| --- | --- | --- |
| Part still magnetized after the cycle | Starting field too low for the part's coercivity, abrupt switch-off, part withdrawn too quickly | Increase peak field, slow the withdrawal, confirm the coil stays energized until the part is far clear |
| Residual returns after demagnetizing | Part re-magnetized by steel tools, trays, or the Earth's field during handling, or the part was only partly demagnetized | Use non-magnetic handling, re-measure at multiple points, repeat the cycle |
| Good surface reading but magnetization remains inside | AC skin depth too small for the section | Use low-frequency or stepped DC demagnetization |
| High reading at ends only | Longitudinal remanence in a long part | Align long axis with the coil axis, repeat |
| Little or no external reading but problems persist | Circular magnetization with no external leakage | Apply a decaying longitudinal field or reversing current through the part, then re-measure [Inference] |
| Gripper releases poorly | Core remanence, closed magnetic circuit, no release cycle | Add a controlled reverse-current decay cycle, add a thin non-magnetic wear plate, peel slowly |
| Release pulse magnetizes in the reverse direction | Single reverse pulse too large or too long | Reduce amplitude, use a decaying sequence |
| Ring-down shows too few oscillations | Damping too high (eddy currents, resistance) | Reduce loop resistance, adjust capacitance, measure the real waveform |
| Capacitor failure in the ring-down circuit | Polarized capacitor subjected to voltage reversal | Use non-polarized or bipolar-rated capacitors |
| Hall sensor reports ON/OFF incorrectly | Residual field close to the threshold or stray fields | Recalibrate thresholds, add distance or shielding |
| Chips cling to parts after the process | Parts magnetized above the limit, or chuck magnetization | Demagnetize parts and the chuck, clean the surfaces |

### Testing and Validation

- **Baseline mapping:** measure residual fields on representative parts before any treatment to establish the problem size and the worst-case locations.
- **Process capability:** run a statistically meaningful number of parts through the demagnetization station and record before and after readings, then compute the distribution and margin against the limit.
- **Worst-case parts:** include the hardest, thickest, longest, and most heavily magnetized parts, plus parts with holes and abrupt section changes.
- **Pull-off test:** use a load cell to measure the residual separation force between the gripper and a standard steel test piece after the release cycle.
- **Sensor and stray-field survey:** map the field around the gripper and the demagnetizer to define sensor placement and exclusion zones.
- **Repeatability and drift:** re-measure after a waiting period and after handling to confirm stability.
- **Equipment checks:** verify the coil current waveform, peak amplitude, and decay profile with a current probe, and confirm stored-energy discharge.

### Applications

- **Sheet destacking and press feeding:** removing residual magnetism from blanks to prevent clinging and double picks.
- **Electromagnetic lifting and pick-and-place:** release cycles that clear core remanence for clean part release.
- **Welding cells:** demagnetizing fixtures and parts to prevent arc blow.
- **Machining and grinding:** demagnetizing parts after magnetic chucks to control chip adhesion.
- **Bearing, gear, and precision component manufacturing:** removing remanence that attracts wear particles.
- **Post-inspection processing:** removing the intentional magnetization from magnetic particle inspection.
- **Robot sensor protection:** controlling stray fields near encoders, force/torque sensors, and Hall-based state sensors.
- **Assembly and cleanliness-critical processes:** keeping ferrous fines off parts.

### Limitations Summary

- Residual magnetism cannot be fully eliminated, and practical demagnetization reaches a level determined by the process, the part, and the ambient field.
- AC demagnetization at line frequency penetrates only a few millimeters of steel, so thick sections need slower methods.
- Hardened, high-carbon, and cold-worked steels have high coercivity and require stronger starting fields.
- Circular magnetization is difficult to detect externally.
- Parts can be re-magnetized by contact with magnetized tools, fixtures, or strong ambient fields after demagnetization.
- Permanent magnet materials (NdFeB, SmCo, Alnico) are not demagnetized by this process.
- Acceptance limits and measurement conditions vary by industry and customer, and must be defined and measured for each application.

**Conclusion**

Residual magnetism is a direct consequence of magnetic hysteresis, and it affects magnetic grippers, the parts they handle, and everything downstream. Its severity depends on material coercivity, part shape, and whether the magnetic circuit was closed when the field was removed. Effective demagnetization uses a high starting field, alternating polarity, and a slow, smooth amplitude decay, delivered by a method matched to the section thickness (AC coil, stepped DC, capacitor ring-down, or a programmed reverse-current cycle). Reliable operation depends on measuring residual fields at the right locations, defining acceptance limits for each downstream process, preventing re-magnetization during handling, and validating on worst-case parts. Specific field levels, timings, and thresholds vary with material, geometry, and equipment, so on-site measurement is required.

**Related Topics**

- Electropermanent and switchable magnets (OFF-state flux and Alnico switching)
- Sheet separation and fanning of ferrous blanks
- Electromagnetic gripper design and coil thermal limits
- Hall-sensor-based gripper state sensing and diagnostics
- Magnetic particle inspection and post-inspection demagnetization
- Arc blow in welding and magnetic field control
- Magnetic circuit simulation with finite element analysis
- Magnetic shielding and stray-field management for robot sensors
- Capacitor discharge and pulsed-power drivers for end-effectors
- Functional safety for end-effectors (ISO 13849-1, ISO 10218)