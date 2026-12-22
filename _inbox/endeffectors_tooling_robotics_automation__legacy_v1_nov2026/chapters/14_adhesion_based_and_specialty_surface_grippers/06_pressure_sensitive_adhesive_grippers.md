## Pressure sensitive adhesive grippers

### Overview

A **pressure sensitive adhesive (PSA) gripper** is an adhesion-based end-effector whose holding interface is a layer of **pressure sensitive adhesive**. A PSA is a soft viscoelastic polymer that bonds to most surfaces under light contact pressure, with no heat, solvent, water, or chemical curing needed. The bond comes from intimate, conformal contact (dispersive van der Waals interactions) between the adhesive and the part. Separation is resisted because the adhesive deforms and dissipates energy as it debonds (viscoelastic dissipation).

Classic PSA performance is described by three properties: **tack** (how quickly a bond forms under light contact), **peel adhesion** (resistance to peeling from an edge), and **shear holding** (resistance to sliding under a sustained parallel load).

A PSA gripper needs no vacuum supply, no compressed air, no electrical power at the contact, and no sealed surface. The trade-offs are limited capacity per area, sensitivity to contamination, wear of the adhesive layer, and the need for a deliberate release mechanism.

Typical applications include:

- Smooth, lightweight, flat parts: glass and display panels, thin plastic and metal foils, films, labels, printed circuit boards, and sheet-like electronic components
- Fragile or marking-sensitive parts that cannot tolerate vacuum cup marks, clamping, or needle penetration
- Porous-looking or perforated parts where a vacuum seal fails but a continuous smooth adhesive surface can still contact the part (for example films with holes elsewhere)
- Micro-assembly and transfer printing of small dies, chiplets, and micro-LEDs using soft viscoelastic stamps
- Vacuum or cleanroom environments where suction cannot be used
- Low-cost disposable tooling where the adhesive tape is renewed every cycle or every few cycles

**Key Points**

- Holding force scales with the *effectively bonded area*, not with a pressure difference. Capacity per unit area is modest compared with vacuum, so PSA grippers suit light to moderate loads.
- The adhesive is strongest in **shear**, intermediate in **normal tension (pull-off)**, and weakest in **peel**. A good design loads the pad in shear or uniform tension and keeps edge peel and tilting moments away.
- The same peel weakness is used on purpose for **release**: peeling the pad away from one edge at a large peel angle needs very little force.
- Adhesion depends on contact pressure, dwell time, surface energy, roughness, cleanliness, temperature, and separation speed, so it must be characterized on the actual part.
- Adhesive wear, dust, and transfer of residue limit pad life. Roll-fed tape cassettes renew the surface automatically.
- Some designs add *switchable* adhesion (thermal-release, UV-release, stretch-release, or rate-dependent viscoelastic stamps) to make release reliable.
- All numeric ranges in this reference are indicative and vary by adhesive, part, and process. Behavior may vary with surface condition, temperature, humidity, and aging, and must be validated per application.

### Physical Foundations

#### What Makes an Adhesive Pressure Sensitive

A PSA must be soft enough to flow into surface roughness during the short contact time (bonding) yet tough and cohesive enough to resist separation (debonding). A widely used rule of thumb is the **Dahlquist criterion**: a material shows useful tack when its storage (shear) modulus $G'$ at the bonding frequency (about 1 Hz, corresponding to a contact time of roughly a second) is below roughly:

$$G' \lesssim 0.3\ \text{MPa}$$

[Inference] The criterion is a screening guideline, not a strict limit, and real PSAs are formulated for specific frequency ranges.

During debonding, the soft adhesive stretches into fibrils (a fibrillated or cavitated structure) before the bond fails. The work absorbed by this deformation is far larger than the thermodynamic work of adhesion, and it is the main source of PSA strength.

#### Rate and Temperature Dependence

Viscoelastic dissipation makes adhesion depend on separation speed $v$ and temperature $T$. The adhesion energy per unit area (energy release rate) is commonly expressed in the Gent–Schultz form:

$$\mathcal{G}(v,T) = \mathcal{G}_{0}\left[1 + \Phi(a_{T}\,v)\right]$$

where $\mathcal{G}_{0}$ is the low-rate (near-threshold) adhesion energy, $\Phi$ is a viscoelastic loss function that rises with rate, and $a_{T}$ is the time–temperature shift factor. The shift factor is often modeled by the Williams–Landel–Ferry (WLF) relation with reference temperature $T_{ref}$ and material constants $C_1$ and $C_2$:

$$\log_{10} a_{T} = -\frac{C_{1}\,(T - T_{ref})}{C_{2} + T - T_{ref}}$$

Practical consequences:

- Faster pulling gives a higher peel force and a higher pull-off force. Fast lifts and fast peels are stronger than slow ones.
- Warmer temperatures soften the adhesive and lower the force (until it becomes too fluid and cohesive failure appears). Cold temperatures stiffen it and reduce tack.
- Transfer-printing stamps exploit this: fast retraction picks up a part, and slow retraction (or a different adhesion state) releases it.

#### Loading Modes

| Mode | Description | Relative Capacity |
| --- | --- | --- |
| Shear | Load parallel to the bonded interface | Highest, but time-dependent creep appears under sustained load |
| Normal tension (pull-off) | Load perpendicular, distributed over the contact area | Intermediate; depends on uniformity and wetted fraction |
| Peel | Load concentrated along a moving line at the bond edge | Lowest; governed by adhesion energy per width |
| Cleavage / tilt | Moment that loads one edge in tension and lifts it | Low; starts as edge peel |

For a flexible adherend or tape peeled at angle $\theta$ with force per unit width $F/b$, the **Kendall peel equation** relates force to the adhesion energy $\mathcal{G}$, backing modulus $E$, and backing thickness $h$:

$$\frac{1}{2Eh}\left(\frac{F}{b}\right)^{2} + \frac{F}{b}\,(1-\cos\theta) - \mathcal{G} = 0$$

For an inextensible backing (the elastic term vanishes) this reduces to:

$$\frac{F}{b} = \frac{\mathcal{G}}{1-\cos\theta}$$

Peeling at a small angle needs a much larger force than peeling at 90° or 180°. At 180° the force per width is $\mathcal{G}/2$, which makes a 180° peel the easiest release direction.

#### Wetting, Surface Energy, and Roughness

- **Wetting and dwell**: Bonding is progressive. The adhesive flows into surface roughness over a timescale of tenths of a second to seconds, so the bonded area fraction grows with contact pressure and dwell time.
- **Surface energy**: High-surface-energy materials (glass, metals, many polar plastics) bond easily. Low-surface-energy materials (PE, PP, PTFE) bond poorly with standard acrylic PSAs, and silicone or specially tackified formulations are often used.
- **Roughness**: Roughness whose wavelength and amplitude exceed what the adhesive can fill reduces the true contact area. Soft, thick, or low-modulus adhesive layers tolerate more roughness.
- **Contamination**: Dust, oil, release agents, and moisture lower adhesion substantially because the contaminants block molecular contact.

### Operating Principle

When the pad touches the part under light pressure, the adhesive wets the surface and forms a bond. The robot lifts, and the load transfers through the adhesive layer to the pad. For release, the part is placed onto a target that retains it, and the pad is separated by a peel motion (or the adhesive is deactivated). A roll-fed tape cassette can advance a fresh tape section after each pick or every few cycles.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img">
<title>Pressure Sensitive Adhesive Gripper Principle (svg_diagram)</title>
<rect x="0" y="0" width="640" height="380" fill="#ffffff" />
<text x="320" y="22" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#222222">Pressure Sensitive Adhesive Gripper Principle (svg_diagram)</text>
<rect x="190" y="40" width="260" height="50" fill="#dfe6ee" stroke="#222222" />
<text x="320" y="70" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Gripper body / tape cassette</text>
<circle cx="215" cy="65" r="14" fill="#b8c4d2" stroke="#222222" />
<circle cx="425" cy="65" r="14" fill="#b8c4d2" stroke="#222222" />
<rect x="250" y="99" width="140" height="12" fill="#9fc5e8" stroke="#222222" />
<circle cx="240" cy="113" r="4" fill="#777777" stroke="#222222" />
<circle cx="400" cy="113" r="4" fill="#777777" stroke="#222222" />
<path d="M215,79 L240,113 L400,113 L425,79" fill="none" stroke="#d4a017" stroke-width="3" />
<rect x="230" y="115" width="180" height="26" fill="#f2d7a0" stroke="#222222" />
<text x="320" y="132" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Part (flat, smooth)</text>

<text x="20" y="62" font-family="sans-serif" font-size="11" fill="`#222222`">Feed reel</text>

<line x1="75" y1="60" x2="199" y2="65" stroke="`#222222`" />

<text x="20" y="104" font-family="sans-serif" font-size="11" fill="`#222222`">Backing pad</text>

<line x1="92" y1="102" x2="250" y2="105" stroke="`#222222`" />

<text x="20" y="128" font-family="sans-serif" font-size="11" fill="`#222222`">Peel roller</text>

<line x1="78" y1="125" x2="236" y2="115" stroke="`#222222`" />

<text x="470" y="62" font-family="sans-serif" font-size="11" fill="`#222222`">Take-up reel</text>

<line x1="468" y1="60" x2="441" y2="65" stroke="`#222222`" />

<text x="470" y="108" font-family="sans-serif" font-size="11" fill="`#222222`">PSA tape (adhesive out)</text>

<line x1="468" y1="106" x2="402" y2="113" stroke="`#222222`" />

<line x1="320" y1="185" x2="320" y2="148" stroke="#222222" stroke-width="2" marker-end="url(#arrPSA)" />
<text x="335" y="172" font-family="sans-serif" font-size="11" fill="#222222">Lift: load carried by the adhesive</text>

<text x="320" y="212" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="`#222222`">Loading modes of the adhesive layer</text>

<rect x="70" y="232" width="80" height="8" fill="#9fc5e8" stroke="#222222" />
<rect x="70" y="240" width="80" height="16" fill="#f2d7a0" stroke="#222222" />
<line x1="156" y1="248" x2="192" y2="248" stroke="#222222" stroke-width="2" marker-end="url(#arrPSA)" />
<text x="110" y="282" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Shear (strongest)</text>
<text x="110" y="298" font-family="sans-serif" font-size="10" text-anchor="middle" fill="#222222">load parallel to interface</text>
<rect x="280" y="232" width="80" height="8" fill="#9fc5e8" stroke="#222222" />
<rect x="280" y="240" width="80" height="16" fill="#f2d7a0" stroke="#222222" />
<line x1="320" y1="258" x2="320" y2="288" stroke="#222222" stroke-width="2" marker-end="url(#arrPSA)" />
<text x="320" y="306" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Pull-off (intermediate)</text>
<text x="320" y="322" font-family="sans-serif" font-size="10" text-anchor="middle" fill="#222222">uniform tension over the area</text>
<rect x="490" y="232" width="80" height="8" fill="#9fc5e8" stroke="#222222" />
<path d="M490,246 L540,246 Q565,246 575,284" fill="none" stroke="#8a6d2f" stroke-width="5" />
<line x1="575" y1="284" x2="580" y2="300" stroke="#222222" stroke-width="2" marker-end="url(#arrPSA)" />
<text x="530" y="322" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Peel (weakest)</text>
<text x="530" y="338" font-family="sans-serif" font-size="10" text-anchor="middle" fill="#222222">line load at the edge</text>

<text x="320" y="364" font-family="sans-serif" font-size="11" text-anchor="middle" fill="`#222222`">Design rule: load the pad in shear or uniform tension, and release by peeling.</text>

</svg>

### Adhesive Materials and Chemistries

| Adhesive Type | Indicative Service Temperature [Inference] | Strengths | Limitations |
| --- | --- | --- | --- |
| Acrylic PSA | about −40 °C to +120 °C (higher for special grades) | Clean, aging and UV stable, good on glass, metals, and many polar plastics | Lower tack on low-surface-energy plastics; shear creep under sustained load |
| Natural or synthetic rubber PSA (for example block copolymers) | about −20 °C to +70 °C | High initial tack; tolerant of rough surfaces | Poor UV, oxidation, and solvent resistance; residue risk |
| Silicone PSA | about −60 °C to +200 °C | Wide temperature range; bonds low-surface-energy materials; clean peel on many surfaces | Silicone transfer can contaminate parts (paint, coating, and cleanroom issues); lower cohesive strength; higher cost |
| Soft polyurethane or gel-type pad | about −20 °C to +80 °C | Washable and reusable; low residue | Lower adhesion; dust-sensitive |
| PDMS viscoelastic stamp | about −50 °C to +200 °C | Rate-dependent adhesion suited to transfer printing; very clean | Needs smooth parts; limited capacity |
| Thermal-release adhesive | Adhesion drops sharply above an activation temperature (commonly marketed in roughly the 90 °C to 180 °C range [Inference]) | Clean, reliable release by heating | Needs heating step; part must tolerate the temperature |
| UV-release adhesive | Adhesion drops after UV exposure | Clean release; used as carrier tape | Requires UV-transparent side and a UV source |
| Stretch-release adhesive | Adhesion drops when the tape is stretched along the bond line | Low-force, residue-free removal | Needs mechanism to stretch; one-way use |

**Selection factors**

1. **Part surface energy and roughness**: match the adhesive to the part (for example silicone PSA for low-surface-energy plastics).
2. **Cleanliness requirements**: silicone transfer is unacceptable in many coating, bonding, and cleanroom processes.
3. **Temperature**: stay within the adhesive's service range, with margin for creep.
4. **Release approach**: pure peel release, or a switchable adhesive.
5. **Cycle count**: disposable tape for high-contamination or one-shot picks, reusable washable pads for clean low-wear picking.
6. **Residue tolerance**: confirm that no transferred adhesive remains on the part surface.

### Gripper Architecture

#### Main Components

- **PSA layer**: a pad or a tape. The adhesive thickness is typically tens of micrometers for tape and up to a millimeter or more for soft gel pads.
- **Backing**: a compliant (foam or rubber) or rigid support pad that sets the contact pressure distribution and conformity.
- **Tape cassette** (for roll-fed designs): a feed reel, a take-up reel, and a drive that advances a fresh tape section.
- **Peel rollers or peel edges**: define the peel angle and radius at the ends of the pad during release.
- **Release mechanism**: a stripper, a peel actuator, a heater, a UV source, or a stretch mechanism.
- **Compliance element**: absorbs tilt and height variation so the pad lands flat and the contact pressure is even.
- **Sensing**: contact force sensor, force/torque sensor for grip verification, tape-position or tape-end sensor, and optionally a vision system.
- **Mounting interface**: robot flange (for example ISO 9409-1) through an adapter.
- **Optional dust control**: cover, ionizing air, or a cleaning station for reusable pads.

```mermaid
flowchart LR
    A["Robot flange"] --> B["Compliance and force sensor"]
    B --> C["Gripper body"]
    C --> D["Backing pad"]
    D --> E["PSA layer: tape or fixed pad"]
    E --> F["Workpiece"]
    G["Tape cassette: feed and take-up reels"] --> E
    H["Controller"] --> G
    H --> C
    I["Load and contact sensing"] --> H
    H --> J["Optional heater, UV source, or stretch drive"]
    J --> E
```

#### Common Variants

| Variant | Description | Typical Use |
| --- | --- | --- |
| Roll-fed tape cassette | A fresh tape section is advanced after each pick or after N picks | Dusty environments; high-contamination picks; labels and foils |
| Fixed reusable PSA pad | Soft silicone or polyurethane pad, cleaned periodically | Clean, repeated picking of smooth parts |
| Compliant-backed pad | PSA on a foam or rubber backing | Parts with slight waviness or tilt |
| Rigid-backed pad | PSA on a flat plate | Flat, rigid parts; high shear stiffness |
| Segmented pad array | Multiple small pads with individual peel or release | Large thin sheets; sequential release |
| Thermal-release gripper | Heater under the pad deactivates the adhesive | Electronic components and wafers needing clean release |
| UV-release gripper | UV illumination through a transparent backing | Wafer and die handling on carrier tape |
| Stretch-release gripper | Tape is stretched to lose adhesion | Low-force release of delicate parts |
| Viscoelastic stamp | Soft PDMS (or similar) stamp with rate-dependent adhesion | Micro-transfer printing of dies and micro-LEDs |

### Sizing Models

The following simplified models are for early sizing. Real capacity must be established by tests on the actual adhesive-part pairing.

#### Normal Pull-Off and Shear Capacity

With bonded area $A$, wetted (effectively bonded) fraction $\eta_{A} \le 1$, normal (tensile) adhesion strength $\sigma_{t}$, and shear strength $\tau_{s}$:

$$F_{n} = \eta_{A}\,\sigma_{t}\,A$$



$$F_{s} = \eta_{A}\,\tau_{s}\,A$$

#### Required Force

For a part of mass $m$ lifted with vertical acceleration $a$ and safety factor $S$:

$$F_{req} = S\,m\,(g + a)$$

The minimum area follows from the governing load mode:

$$A_{min} = \frac{F_{req}}{\eta_{A}\,\sigma_{t}}$$

For loads that mix normal and shear components (for example a tilted lift), a first-order interaction check is:

$$\left(\frac{F_{n,applied}}{F_{n}}\right)^{2} + \left(\frac{F_{s,applied}}{F_{s}}\right)^{2} \le 1$$

[Inference] This quadratic interaction is a conservative engineering approximation and not a universal failure law. Measure the combined-load envelope on the actual adhesive.

#### Offset Loads and Edge Stress

A moment $M$ (from an off-center center of mass or a dynamic tilt) concentrates stress at one pad edge. For a rectangular rigid-backed pad of width $b$ and length $L$, a linear-stress approximation of the peak edge tension is:

$$\sigma_{max} = \frac{F_{n,applied}}{A} + \frac{6M}{b\,L^{2}}$$

The design requirement is $\sigma_{max} \le \eta_{A}\,\sigma_{t}/S$. When $\sigma_{max}$ exceeds the bond strength at an edge, a peel front starts and can run across the pad, so a moment is a more dangerous load than its static value suggests.

#### Peel Capacity at the Pad Edge

The edge peel force for pad width $b$ and adhesion energy $\mathcal{G}$ at peel angle $\theta$ (inextensible-backing approximation) is:

$$F_{peel} = \frac{\mathcal{G}\,b}{1-\cos\theta}$$

#### Dwell and Contact Development

An empirical first-order model for the wetted fraction as the adhesive flows into the surface:

$$\eta_{A}(t) = \eta_{\infty}\left(1 - e^{-t/\tau_{w}}\right)$$

where $\eta_{\infty}$ is the long-dwell wetted fraction and $\tau_{w}$ a wetting time constant. [Inference] The exponential form is empirical. It captures the trend that capacity grows with dwell and saturates, and $\tau_w$ must be measured for each pairing.

#### Shear Creep and Holding Time

Under a sustained shear load the adhesive creeps, and the time to failure shortens as the load increases. A common empirical form is a power law:

$$t_{f} \approx t_{0}\left(\frac{\tau}{\tau_{0}}\right)^{-n}$$

where $\tau$ is the applied shear stress and $t_0$, $\tau_0$, $n$ are fitted constants. [Inference] The constants depend strongly on adhesive, temperature, and surface, so they come from shear holding tests. Transport times of seconds are short compared with creep failure times, but long dwell on a vertical-hanging load needs checking.

#### Degradation Over Cycles

A reusable pad loses capacity with dust and wear. A simple empirical decay is:

$$F(N) = F_{0}\,e^{-N/N_{c}}$$

where $N$ is the cycle count and $N_c$ a characteristic life. [Inference] Real degradation is often step-like when contamination or pad damage occurs. The model is only a way to schedule replacement from measured trend data, and the replacement interval is better defined by directly measured capacity.

#### Design Allowable

Use measured data with a statistical allowable:

$$F_{allow} = \bar{F} - k\,\sigma_{F}$$

where $\bar{F}$ is the mean measured capacity, $\sigma_F$ the standard deviation, and $k$ a coverage factor chosen per risk tolerance (for example 3).

### Release Strategies

Release is the central design problem of a PSA gripper. A bond strong enough to carry the part is also strong enough to resist letting go.

| Strategy | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Peel release | The pad or tape is peeled from one edge at a large angle, often using a peel roller | Very low force at 180° peel; no extra hardware beyond motion | Needs the part to be held on the target; adds a peel stroke |
| Tape advance and cut-off | Tape is pulled away over a sharp peel edge while the part rests on the target | Same peel principle, built into the cassette | Needs cassette geometry |
| Adhesion contrast | Target holds the part more strongly than the pad does (higher-adhesion target, vacuum chuck, fixture) | Simple, fast | Requires target preparation; the target must be strong enough |
| Rate-dependent release | Fast retraction for pick-up, slow retraction for release (viscoelastic stamps) | No active actuator | Speed window must be controlled; small capacity |
| Thermal release | Heating deactivates the adhesive | Clean and reliable | Heating time; temperature limit of the part |
| UV release | UV exposure reduces adhesion | Clean | UV source and transparent backing needed |
| Stretch release | Stretching the tape thins and debonds it | Low force | Mechanism complexity; single use per tape |
| Mechanical stripper or ejector pin | A pin or plate pushes the part off the pad | Positive release | Can mark or displace the part; adds a moving part |
| Pneumatic membrane inflation | A soft membrane inflates to peel the part progressively | Gentle, progressive peel | Needs air supply and a membrane backing |

```mermaid
flowchart TD
    S["Part held by PSA pad"] --> Q1{"Target retains part with more force than the peel force?"}
    Q1 -- Yes --> R1["Place, then peel the pad away at a large angle"]
    Q1 -- No --> Q2{"Part tolerates heat or UV?"}
    Q2 -- Yes --> R2["Use thermal-release or UV-release adhesive"]
    Q2 -- No --> Q3{"Rate-dependent stamp acceptable?"}
    Q3 -- Yes --> R3["Use a viscoelastic stamp with slow retraction for release"]
    Q3 -- No --> R4["Use a stripper, ejector pins, or membrane inflation, and add a target hold-down"]
```

### Pick-and-Place Cycle

```mermaid
flowchart TD
    A["Align pad over part"] --> B["Approach slowly"]
    B --> C["Press to target contact force"]
    C --> D["Dwell for wetting"]
    D --> E["Lift at limited speed"]
    E --> F{"Load check passed?"}
    F -- No --> G["Fault: re-press, advance tape, or reject part"]
    F -- Yes --> H["Transport at limited acceleration"]
    H --> I["Place and press onto target"]
    I --> J["Peel pad away at a large angle"]
    J --> K{"Part left on target and load near zero?"}
    K -- No --> G
    K -- Yes --> L["Advance tape if scheduled and repeat"]
```

#### Key Cycle Considerations

1. **Alignment and tilt**: A flat landing makes the contact uniform. A compliance element or a gimbal absorbs small angle errors, and tilt otherwise causes partial bonding and edge peel.
2. **Contact force**: Too little force gives poor wetting; too much force squeezes soft adhesive out or deforms thin parts. A force-controlled approach gives repeatable contact pressure.
3. **Dwell**: Allow the wetted fraction to develop. The dwell can be shortened by raising contact pressure or temperature within process limits.
4. **Lift**: Lift in the direction that loads the adhesive in shear or uniform tension. A slow start to the lift reduces edge peel initiation.
5. **Transport**: Limit acceleration using the measured allowable force, and keep the part's center of mass near the pad center.
6. **Release**: Press the part onto the target, then peel the pad away from one edge. Speed and angle set the release force.
7. **Surface renewal**: Advance fresh tape on a schedule or when contamination is detected.

### Example

The following Python calculation sizes a PSA gripper for a 0.2 kg smooth flat part using a 40 mm by 40 mm pad. It computes the required force, minimum area, pull-off and shear margins, the edge peel force at several angles, the effect of dwell time, a release check using a 180° peel, and a suggested replacement interval. The adhesion strengths, adhesion energy, wetting time constant, target retention, and characteristic life are illustrative assumptions and must be replaced with measured data.

```python
import math

G = 9.81

def required_force(mass, a, safety):
    return safety * mass * (G + a)

def pull_off_capacity(sigma_t, area, eta):
    return eta * sigma_t * area

def shear_capacity(tau_s, area, eta):
    return eta * tau_s * area

def peel_force(g_adh, width, angle_deg):
    """Inextensible-backing peel force (N) for adhesion energy g_adh (J/m^2)."""
    return g_adh * width / (1.0 - math.cos(math.radians(angle_deg)))

def wetted_fraction(eta_inf, dwell_s, tau_w):
    return eta_inf * (1.0 - math.exp(-dwell_s / tau_w))

def cycle_life(f0, f_req, n_c):
    return n_c * math.log(f0 / f_req)

# Inputs (assumed, to be validated by tests)
mass, a, safety = 0.2, 5.0, 3.0
side = 0.040                      # m, square pad
area = side * side
sigma_t, tau_s = 30e3, 50e3       # Pa, normal and shear adhesion strength
eta_inf, tau_w = 0.6, 0.5         # long-dwell wetted fraction, wetting time (s)
g_adh = 320.0                     # J/m^2 (equals 8 N per 25 mm at 90 degrees)
n_c = 2000.0                      # characteristic life (cycles)
target_retention, s_rel = 12.0, 1.5

weight = mass * G
f_req = required_force(mass, a, safety)
f_n = pull_off_capacity(sigma_t, area, eta_inf)
f_s = shear_capacity(tau_s, area, eta_inf)

print(f"Part weight: {weight:.2f} N")
print(f"Required holding force: {f_req:.2f} N")
print(f"Pad area: {area * 1e4:.1f} cm^2")
print(f"Minimum area, pull-off: {f_req / (eta_inf * sigma_t) * 1e4:.2f} cm^2")
print(f"Minimum area, shear: {f_req / (eta_inf * tau_s) * 1e4:.2f} cm^2")
print(f"Pull-off capacity: {f_n:.1f} N (margin {f_n / f_req:.2f})")
print(f"Shear capacity: {f_s:.1f} N (margin {f_s / f_req:.2f})")

print("Edge peel force of the 40 mm pad:")
for ang in (30, 90, 135, 180):
    print(f"  {ang:3d} deg: {peel_force(g_adh, side, ang):6.1f} N")

f_rel = s_rel * peel_force(g_adh, side, 180.0)
avail = target_retention + weight
print(f"Release by 180 deg peel: need {f_rel:.1f} N, available {avail:.1f} N -> "
      f"{'OK' if avail >= f_rel else 'FAIL'}")

print("Dwell (s)   eta    Capacity (N)   Margin")
for t in (0.2, 0.5, 1.0, 2.0):
    eta = wetted_fraction(eta_inf, t, tau_w)
    cap = pull_off_capacity(sigma_t, area, eta)
    print(f"  {t:7.1f}   {eta:.3f}   {cap:11.1f}   {cap / f_req:6.2f}")

n_life = cycle_life(f_n, f_req, n_c)
print(f"Cycles until pull-off capacity falls to the requirement: {n_life:.0f}")
print(f"Suggested replacement at 70 % of that life: {0.7 * n_life:.0f} cycles")
```

**Output**

```text
Part weight: 1.96 N
Required holding force: 8.89 N
Pad area: 16.0 cm^2
Minimum area, pull-off: 4.94 cm^2
Minimum area, shear: 2.96 cm^2
Pull-off capacity: 28.8 N (margin 3.24)
Shear capacity: 48.0 N (margin 5.40)
Edge peel force of the 40 mm pad:
   30 deg:   95.5 N
   90 deg:   12.8 N
  135 deg:    7.5 N
  180 deg:    6.4 N
Release by 180 deg peel: need 9.6 N, available 14.0 N -> OK
Dwell (s)   eta    Capacity (N)   Margin
      0.2   0.198           9.5     1.07
      0.5   0.379          18.2     2.05
      1.0   0.519          24.9     2.80
      2.0   0.589          28.3     3.18
Cycles until pull-off capacity falls to the requirement: 2352
Suggested replacement at 70 % of that life: 1646
```

**Interpretation**

- The factored requirement (8.89 N) needs only about 5 cm² of fully wetted pad, a third of the 16 cm² available. Nominal strength is therefore not the governing issue. Wetting, edge peel, and degradation are.
- Shear capacity is higher than pull-off capacity (margin 5.40 against 3.24), which supports the design rule of loading the adhesive in shear or uniform tension.
- The edge peel force varies by a factor of about 15 between a 30° peel (95.5 N) and a 180° peel (6.4 N). The same pad that is hard to pull off at a shallow angle releases with a few newtons at 180°, which is why peel is the standard release direction.
- Because $S$ is already included in the required force, a margin near 1.0 means the capacity only just equals the *factored* requirement. At 0.2 s of dwell the margin is 1.07, so a short dwell nearly consumes the whole safety factor, and the dwell time must be set from the wetting measurements.
- The release check passes only because the target adds 12 N of retention (for example a fixture or vacuum chuck) in this assumed case. Without retention the part could be pulled off the target by the peel force.
- The life estimate (about 2350 cycles to the requirement) is only as good as the assumed $N_c$. In practice, replace pads from measured capacity or evacuated-contact trends and confirm with a direct pull test.

### Control and Integration

#### Grip Sequence Controller

The following simplified Python state machine illustrates force-controlled pressing, dwell, a lift-and-verify load check, a peel-release stroke, and tape advance for a roll-fed gripper.

```python
import time

class PSAGripper:
    """Simplified sequence for a roll-fed PSA tape gripper."""

    def __init__(self, move_z, read_fz_N, read_load_N, advance_tape, peel_stroke):
        self.move_z = move_z              # move_z(z_mm, speed_mm_s)
        self.read_fz_N = read_fz_N        # contact force along z (N), positive = pressing
        self.read_load_N = read_load_N    # load carried by the gripper (N)
        self.advance_tape = advance_tape  # advance_tape(length_mm)
        self.peel_stroke = peel_stroke    # peel_stroke(angle_deg, speed_mm_s)
        self.cycles_on_tape = 0
        self.state = "IDLE"

    def _press(self, z_start_mm, press_N, step_mm=0.05, timeout_s=2.0):
        z = z_start_mm
        start = time.monotonic()
        while self.read_fz_N() < press_N:
            if time.monotonic() - start > timeout_s:
                return False
            z -= step_mm
            self.move_z(z, 5.0)
        return True

    def pick(self, z_contact_mm, part_weight_N, press_N=5.0, dwell_s=1.0,
             lift_mm=30.0, lift_speed=50.0, tol=0.3):
        self.move_z(z_contact_mm + 2.0, 50.0)      # fast approach to standoff
        if not self._press(z_contact_mm + 2.0, press_N):
            self.state = "FAULT_CONTACT"
            return False
        time.sleep(dwell_s)                        # wetting dwell
        self.move_z(z_contact_mm + lift_mm, lift_speed)
        load = self.read_load_N()
        if abs(load - part_weight_N) > tol * part_weight_N:
            self.state = "FAULT_GRIP"
            return False
        self.state = "HOLDING"
        return True

    def place(self, z_target_mm, press_N=3.0, peel_angle_deg=180.0,
              peel_speed=20.0, residual_N=0.2, tape_pitch_cycles=1,
              tape_step_mm=25.0):
        self.move_z(z_target_mm + 2.0, 30.0)
        if not self._press(z_target_mm + 2.0, press_N):
            self.state = "FAULT_PLACE"
            return False
        self.peel_stroke(peel_angle_deg, peel_speed)   # peel pad away from one edge
        if self.read_load_N() > residual_N:            # part still on the pad
            self.state = "FAULT_RELEASE"
            return False
        self.cycles_on_tape += 1
        if self.cycles_on_tape >= tape_pitch_cycles:
            self.advance_tape(tape_step_mm)
            self.cycles_on_tape = 0
        self.state = "RELEASED"
        return True
```

#### Grip Verification

A bond can form without reaching full capacity, and the adhesive gives no end-position signal. Useful checks:

- **Lift-and-verify**: lift a short distance and compare the measured load with the expected part weight using a force/torque sensor or payload estimate.
- **Contact force profile**: monitor the contact force during pressing; a drooping force during dwell can indicate adhesive flow or poor contact.
- **Pull-test**: a short controlled tug before transport verifies the bond (only for parts that tolerate it).
- **Vision**: check part position and tilt before the pick, and confirm part position after release.
- **Tape-state sensing**: detect the tape end, tape tear, or a contaminated section with an optical sensor.

#### Tape Management

- Use a tension-limited drive so the tape neither sags nor tears.
- Advance by a length at least as long as the contact patch, plus margin, so each contact sees fresh adhesive.
- Provide a peel edge or roller of controlled radius so the tape leaves the part at a defined angle.
- Include a tape-end alarm and a cassette change procedure.
- Choose the tape width and pitch to match the pad area.

#### Integration Notes

- Mount the pad on a compliance element so it lands flat, and add force sensing for repeatable contact pressure.
- Keep the lift direction aligned with the pad normal so the load is carried in tension, not peel.
- Define a separate target-side retention (fixture, vacuum chuck, or locating pocket) to hold the part while the pad peels away.
- Shield the adhesive surface from dust when idle.
- Control ambient temperature and humidity where the adhesive is sensitive to them.

### Part and Process Suitability

| Part / Surface | Suitability | Notes |
| --- | --- | --- |
| Glass and display panels | High | Smooth, high surface energy; watch adhesive residue and particles |
| Smooth metal foils and sheets | High | Clean surfaces needed; oil film lowers adhesion |
| Plastic films and thin sheets | Medium–High | Low-surface-energy films need silicone or tackified adhesive |
| Printed circuit boards and electronic modules | Medium–High | Check electrostatic charge and residue on pads and finish |
| Semiconductor dies and micro-LEDs | High (viscoelastic stamp or release tape) | Very clean, rate-dependent, or switchable adhesion is used |
| Labels and release-liner sheets | High | Matches existing tape handling practice |
| Painted or coated surfaces | Medium | Check for transfer, marking, or lifting of the coating |
| Rough, dusty, or oily parts | Low | Contamination and roughness reduce true contact area |
| Textured, woven, or fibrous materials | Low | Adhesive contacts only the high points; residue and fiber pull-out |
| Porous or absorbent materials (cardboard, foam, wood) | Low | Weak surface contact; fibers can transfer to the adhesive |
| Hot parts above the adhesive service range | Not suitable | Adhesive softens and flows or degrades |
| Heavy parts | Low | Capacity per area is modest; area and shear loading must become large |
| Parts needing residue-free, silicone-free surfaces | Check adhesive chemistry | Silicone PSAs can transfer silicone |

### Comparison with Other Surface Grippers

| Technology | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| PSA gripper | Viscoelastic adhesive bond under light contact pressure | No air, power, or seal needed; conformal; works in vacuum; gentle | Modest capacity; contamination and wear; needs a release method |
| Vacuum suction cup | Pressure differential across a seal | Fast, strong, simple release | Needs a sealed non-porous surface; not usable in vacuum |
| Electroadhesion | Electrostatic attraction through a dielectric | Dry, fast on/off, works on varied smooth surfaces | Needs high voltage; residual charge; limited force on rough surfaces |
| Gecko-inspired dry adhesive | Microstructured dry van der Waals adhesion | Clean, reusable, controllable by peel or shear | Needs smooth clean parts; fabrication cost; limited durability |
| Capillary / liquid bridge | Surface tension of a liquid bridge | Strong at micro scale, self-aligning | Liquid contamination; evaporation; difficult release |
| Cryogenic (ice) | Frozen liquid film bond | Strong and conformal on porous surfaces | Thermal cycle time; moisture exposure |
| Needle gripper | Mechanical penetration of fibers | Strong hold on porous fabrics | Leaves marks; unsuitable for films and dense laminates |

```mermaid
flowchart TD
    S["Start: part to handle"] --> Q1{"Surface smooth, clean, and reasonably flat?"}
    Q1 -- No --> A["Consider vacuum with foam pads, needle, or cryogenic gripper"]
    Q1 -- Yes --> Q2{"Vacuum or compressed air available and usable?"}
    Q2 -- Yes --> V["Vacuum suction cup is usually simpler and stronger"]
    Q2 -- No --> Q3{"Adhesive residue and contact acceptable?"}
    Q3 -- No --> B["Consider electroadhesion or gecko-inspired dry adhesive"]
    Q3 -- Yes --> Q4{"Load light to moderate, release strategy available?"}
    Q4 -- Yes --> P["PSA gripper recommended"]
    Q4 -- No --> C["Reconsider: mechanical gripper or larger area with switchable adhesive"]
```

### Process Quality Impact

- **Residue**: Adhesive transfer or oligomer migration can contaminate parts. Confirm by surface analysis or a cleanliness test (for example water-break, contact-angle, or wipe tests).
- **Silicone contamination**: Silicone PSA can interfere with painting, coating, and bonding downstream. Verify compatibility before use.
- **Electrostatic charge**: Peeling a pad or tape can generate triboelectric charge. Where parts are ESD-sensitive, use dissipative materials and ionization and follow ESD control practice (for example ANSI/ESD S20.20 or IEC 61340-5-1).
- **Marking and deformation**: High contact pressure can leave impressions on soft or thin parts; local peel stress can lift coatings or thin films.
- **Particle generation**: Dust embedded in the adhesive can scratch or contaminate; cleanroom use requires qualified materials (for example per ISO 14644-1 cleanliness class).
- **Outgassing**: Adhesives may release volatiles under vacuum or heat. [Inference] Vacuum and optical applications should check outgassing data for the adhesive.

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Part not picked up | Contaminated or aged adhesive; insufficient contact force or dwell; surface energy mismatch | Advance fresh tape; raise contact force; extend dwell; switch to a compatible adhesive |
| Part drops during transport | Edge peel from tilt or moment; excess acceleration; creep; heat | Re-center the pick; reduce acceleration; enlarge pad; check temperature |
| Part peels from one edge | Moment loading; uneven contact; tilted landing | Add compliance and tilt control; shift the pick point; use a larger or stiffer pad |
| Part will not release | Target retention too low; peel angle too shallow; adhesion too strong | Add target hold-down; use a 180° peel; lower pad adhesion; use switchable adhesive |
| Part displaced during release | Peel force exceeds target retention | Reduce peel speed or increase target retention |
| Adhesive residue on the part | Cohesive failure; overheated or aged adhesive; incompatible adhesive | Change adhesive; reduce temperature or contact pressure; renew tape |
| Adhesion declines over cycles | Dust and particles; adhesive wear; migration of plasticizers | Replace tape or pad; add cover, ionization, or cleaning |
| Inconsistent lifting force | Variable contact pressure or dwell; humidity; batch variation | Add force control; condition environment; qualify tape lots |
| Tape tears or jams | Excess tension; sharp peel edge; debris | Reduce tension; round the edge; clean the path |
| Electrostatic damage or part attraction | Triboelectric charging during peel | Add ionization; use dissipative materials; slow the peel |
| Part slides under shear load | Adhesive too soft or too warm; sustained load creep | Use a cross-linked or higher-cohesion adhesive; reduce hold time |

### Safety Considerations

- **Drop hazard on adhesion loss**: Contamination or aging reduces capacity gradually and without a warning signal. Add periodic capacity checks or lift-and-verify tests, and assess the drop zone and consequences.
- **No power-failure release**: PSA adhesion persists without power, which keeps the part held but may block a safe release; define a manual release procedure.
- **Risk assessment**: Perform one per ISO 12100 and ISO 10218-2 for robot cells. Where holding monitoring is safety-relevant, design it to the required performance level under ISO 13849-1.
- **Chemical handling**: Cleaning solvents such as isopropanol are flammable and irritating; follow safety data sheets and provide ventilation.
- **Skin contact and sensitization**: Some adhesives and primers can irritate skin; use appropriate gloves for tape changes.
- **Heat and UV sources**: Thermal-release and UV-release designs need guarding against burns and UV exposure (eye and skin protection, interlocks).
- **Electrostatic discharge**: Handle ESD-sensitive devices with proper control measures.
- **Outgassing in closed spaces**: Check material data when heated adhesives are used in enclosed or vacuum systems.

### Maintenance and Wear

- Inspect pads and tape for dust, fibers, particles, tears, residue, and discoloration.
- Replace tape or pad from measured capacity trends or a validated cycle count, rather than waiting for visible damage.
- Clean reusable gel or silicone pads with the manufacturer-approved method (for example lint-free wipe or tacky roller), and re-verify adhesion afterward.
- Verify the tape path, reels, tension, and peel edge for wear, dirt, and alignment.
- Check the compliance element and force sensor calibration.
- Store spare tape in sealed packaging within the temperature and humidity limits, and control tape lot and shelf life.
- Record adhesive lot numbers for traceability.

### Validation Testing

A basic test rig consists of a load cell, a precision linear axis, a contact-force control loop, a part holder or target fixture, and environmental control. Standard adhesive test methods provide a common language for adhesive characterization. Examples include ASTM D3330/D3330M and ISO 29862 (peel adhesion), ASTM D3654/D3654M and ISO 29863 (static shear), ASTM D2979 (probe tack), ASTM D6195 (loop tack), and ASTM D3121 (rolling ball tack). These coupon tests characterize the adhesive and still need to be complemented by gripper-level tests on the real part.

**Suggested procedure**

1. Condition the adhesive and part samples and record temperature and humidity.
2. Clean the part surface using the production cleaning method.
3. Press the pad on the part at the production contact force and dwell time.
4. Pull off in the normal direction at a controlled rate; record peak force, force–displacement curve, and failure mode (adhesive failure at the part, adhesive failure at the pad, or cohesive failure within the adhesive).
5. Repeat in shear and at several tilt moments to build a combined-load envelope.
6. Measure the release peel force at the intended peel angle and speed.
7. Repeat across factor combinations and compute the mean $\bar{F}$ and standard deviation $\sigma_{F}$ for the design allowable:

$$F_{allow} = \bar{F} - k\,\sigma_{F}$$

8. Run cycle-life tests with realistic contamination and record capacity versus cycle count to set the replacement interval.
9. Inspect parts for residue, marking, and contamination.

**Design of experiments factors**

| Factor | Levels (example) |
| --- | --- |
| Adhesive chemistry | Acrylic, silicone, rubber-based |
| Contact force | Low, medium, high |
| Dwell time | 0.2, 0.5, 1, 2 s |
| Pull-off speed | 1, 10, 100 mm/s |
| Peel angle | 30°, 90°, 180° |
| Temperature | 15 °C, 25 °C, 40 °C |
| Part surface | Glass, coated metal, polymer film |
| Surface condition | Clean, dusty, oily |
| Cycle count | New, 500, 2000 |

### Advanced Configurations

- **Switchable thermal-release grippers** with a heated backing that drops adhesion for clean release of electronics.
- **Transfer-printing stamps** with kinetically controlled adhesion, where retraction speed selects pick-up versus release.
- **Microstructured PSA surfaces** (pillars or mushroom-shaped tips) that tune the contact area and peel behavior [Inference: the benefit over flat PSA depends on the part and process].
- **Shape-memory or stiffness-tunable adhesive pads** where a stiffness change controls contact and release (largely a research topic) [Speculation].
- **Magnetically or pneumatically peeled membranes** that progressively peel the pad from the part with low force.
- **Sensorized pads** with embedded force or capacitive sensing to detect contact area and early peel.
- **Hybrid PSA and vacuum or mechanical support** where a PSA pad carries the shear load and a secondary support handles overload or tilt.
- **Automatic tape renewal with contamination detection** by optical inspection of the tape surface.

**Conclusion**

Pressure sensitive adhesive grippers hold parts through the viscoelastic adhesion of a soft polymer layer, which needs no vacuum, no power at the contact, and no sealed surface. The adhesive is strongest in shear, intermediate in uniform tension, and weakest in peel. A sound design therefore loads the pad in shear or uniform tension, controls tilt and moments, and uses the peel weakness deliberately for release. Capacity depends on wetted area, contact pressure, dwell time, temperature, separation speed, surface energy, and cleanliness, so it must be measured on the actual part with a statistical allowable. Reliable operation also depends on a deliberate release strategy (peel, adhesion contrast, or a switchable adhesive), grip verification, contamination and residue control, and a tape or pad renewal schedule based on measured capacity. Contamination, residue, and ESD behavior must be qualified for each application.

**Related Topics**

- Gecko-inspired and microstructured dry adhesive grippers
- Electroadhesion grippers for flexible sheets
- Transfer printing and viscoelastic stamp handling of micro-devices
- Capillary and liquid bridge gripping
- Cryogenic and freeze grippers
- Viscoelasticity, time–temperature superposition, and adhesion energy
- Peel, tack, and shear testing of adhesives (ASTM and ISO methods)
- Thermal-release, UV-release, and stretch-release adhesive systems
- Force/torque grip verification and lift-and-verify strategies
- ESD control and cleanroom contamination control for end-effectors