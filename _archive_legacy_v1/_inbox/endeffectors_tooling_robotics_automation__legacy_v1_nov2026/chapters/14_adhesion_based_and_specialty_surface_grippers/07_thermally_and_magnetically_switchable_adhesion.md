## Thermally and Magnetically Switchable Adhesion


### Overview

A **switchable adhesive** gripper can turn its holding force on and off on command, so it can attach firmly and then release cleanly. Two broad ways of commanding the switch are common in end-effector design:

- **Thermal switching** changes the temperature of the contact material or interface. Heat changes stiffness (through a glass transition), causes melting or solidification, triggers shape recovery, or alters polymer-network swelling.
- **Magnetic switching** uses a magnetic field either to *hold* a ferromagnetic workpiece directly (electromagnets, switchable permanent magnets, electropermanent magnets) or to *reconfigure* a magnetically responsive microstructured surface (for example, tilting micropillars) so contact area or peel geometry changes.

Both families address the central problem of adhesion-based handling: strong adhesion helps grasping but obstructs release, and weak adhesion releases easily but cannot carry load.

**Key Points**

- Adhesion can be switched by changing **material stiffness**, **real contact area**, **peel angle or geometry**, **phase (solid or liquid)**, or by applying a **non-contact force field**.
- Thermal methods give large, reliable switching ratios but are **slow** (seconds to tens of seconds, limited by heat diffusion and cooling) and need heater power.
- Magnetic holding of ferrous parts is **fast and robust**, but the force falls steeply with **air gap**, depends on workpiece thickness and material, and is limited in **shear** by friction.
- Magnetically responsive microstructures work on non-ferrous parts and give fast switching, but typically achieve lower absolute forces than macroscopic magnets.
- Hybrid systems combine both: magnetic particles in a polymer can be heated remotely by induction to give contactless thermal switching.

### Fundamentals of Switchable Adhesion

#### Work of Adhesion and Pull-Off

The thermodynamic work of adhesion between two surfaces with surface energies $\gamma_1$ and $\gamma_2$ and interfacial energy $\gamma_{12}$ is:

$$W_{adh}=\gamma_1+\gamma_2-\gamma_{12}$$

For van der Waals contacts, $W_{adh}$ is typically of the order of tens of mJ/m² (about 0.05 J/m²). Pull-off force then depends strongly on geometry and elasticity.

- **JKR sphere-on-flat pull-off** (compliant contacts, radius $R$):

$$F_{pull}=\frac{3}{2}\pi W_{adh}R$$

- **Kendall flat-punch pull-off** (a flat fibril tip of contact radius $a$, reduced modulus $E^*=E/(1-\nu^2)$ against a rigid counterface):

$$F_c=\sqrt{8\pi E^*a^3W_{adh}}$$

For a given $a$ and $W_{adh}$ with *full contact*, a stiffer tip has a *larger* ideal pull-off, scaling as $\sqrt{E^*}$. In practice, stiffer materials cannot conform to rough surfaces, so the **real contact fraction** drops and the measured adhesion falls. Switchable adhesives exploit this trade-off: a soft state establishes intimate contact, and a stiff state can then carry load, or a soft state is used to peel away easily.

#### Dahlquist Criterion

A material develops useful tack when its contact modulus is low enough to conform to the counterface during the contact time, roughly below the order of 0.1 MPa [Inference: an approximate guideline, not a sharp threshold]. Heating a polymer through its glass transition can change its modulus by two or three orders of magnitude, which moves it across this boundary and switches adhesion on or off.

#### Contact Splitting

Dividing one large contact into $n$ smaller fibrillar contacts increases total pull-off by roughly $\sqrt n$ (for sphere-type tips of matching total area). Fibrillar surfaces also tolerate roughness better and allow tilt-based or peel-based switching, which is why many switchable adhesives are micropatterned.

#### Switching Strategies

| Strategy | What changes | Typical trigger |
| --- | --- | --- |
| Modulus switching | Material stiffness, hence contact conformity | Temperature crossing $T_g$ |
| Phase change | Solid adhesive bond versus liquid, no bond | Melting or solidification, thermal |
| Shape recovery | Geometry (pull-away, peeling) | Heat on shape-memory polymer |
| Contact-area switching | Real contact area | Tilting or collapsing structures (magnetic or thermal) |
| Peel-angle or load-path switching | Direction of load on fibrils | Magnetic tilt, actuated backing |
| Direct force field | Non-contact attractive force | Magnetic circuit on or off |
| Swelling / wettability | Polymer network hydration | Temperature through LCST (for hydrogels) |

### Thermally Switchable Adhesion

#### Shape Memory Polymer (SMP) Adhesives

An SMP is rigid (glassy) below its transition temperature $T_g$ and soft (rubbery) above it. It can be deformed above $T_g$, then fixed in the deformed shape by cooling under constraint, and later recovers its original shape when reheated.

**Adhesive cycle**

1. **Heat** the SMP pad above $T_g$ so it is soft.
2. **Press** onto the target, where the soft pad conforms and develops intimate contact.
3. **Cool** below $T_g$ under load, which locks the conformed shape and gives a stiff, load-bearing contact (high adhesion and high shear capacity).
4. **Carry** the load at ambient temperature with no heating power.
5. **Reheat** above $T_g$ so the pad softens and recovers its shape, which pulls the contact apart (shape-assisted release) and drops adhesion.

Micropatterned SMP surfaces (pillars or tips) can combine this with fibrillar adhesion. Conformal preloaded contact is followed by locking, and reheating recovers an unloaded geometry whose contact is minimal. [Unverified: representative of published reversible SMP adhesive concepts.]

```mermaid
stateDiagram-v2
    [*] --> Released
    Released: Released (cold, rigid, low adhesion)
    Heated: Heated above Tg (soft, conforming)
    Loaded: Pressed (intimate contact)
    Locked: Cooled below Tg under load (rigid, high adhesion)
    Carry: Transport (no heating power)
    Recover: Reheated (soft, shape recovery, peel-off)
    Released --> Heated: heater on
    Heated --> Loaded: press onto object
    Loaded --> Locked: heater off, cool
    Locked --> Carry: lift
    Carry --> Recover: place and heater on
    Recover --> Released: cool, pad reset
```

#### Time-Temperature Behavior

Near $T_g$, polymer response is rate- and temperature-dependent. The Williams-Landel-Ferry (WLF) relation gives a time-temperature shift factor $a_T$ relative to a reference temperature $T_{ref}$:

$$\log a_T=-\frac{C_1(T-T_{ref})}{C_2+T-T_{ref}}$$

where $C_1$ and $C_2$ are material constants. This is why contact time, cooling rate, and loading rate influence adhesion strength, and why a gripper should be characterized under realistic temperature profiles.

#### Other Thermal Mechanisms

| Mechanism | Principle | Typical switching | Notes |
| --- | --- | --- | --- |
| Hot-melt / thermoplastic adhesive | Melts to wet the surface, solidifies to bond | Heat to melt, cool to bond, reheat to release | High holding strength, slow cycle, residue risk |
| Wax or low-melting-point polymer | Solid-liquid transition | Melt/freeze | Simple, low temperature |
| Low-melting-point alloy or solder (for example Field's metal near 62 °C) | Metal wets and solidifies in contact | Melt/freeze | Strong, conductive, wetting oxide issues |
| Liquid crystal elastomer (LCE) | Order-disorder transition changes modulus or shape | Heat or light | Reversible, actuating pads or peeling |
| Thermoresponsive hydrogel (for example PNIPAM, lower critical solution temperature about 32 °C) | Swelling or collapse with temperature | Heat/cool in water | Wet environments, slow |
| Thermal release tape or foam | Gas-generating layer loses adhesion on heating | One-way, irreversible | Disposable handling |
| Bimorph / thermal expansion mismatch | Heating bends backing, peeling fibrils | Heat/cool | Moderate force, tunable geometry |
| Shape memory alloy (SMA) peel actuator | Wire or strip actuates peeling | Heat | Combined with a passive adhesive |
| Cryogenic (ice) adhesion | Freezing a liquid film bonds surfaces | Freeze/thaw | Needs cooling, moisture |

Transition temperatures are formulation-dependent and tunable, with SMP $T_g$ often engineered to a range from near ambient to roughly 100 °C [Inference: varies widely with chemistry].

#### Heating Methods

- **Joule (resistive) film heaters** embedded under the pad, the most common and compact.
- **Hot air or radiant (infrared) heating**, non-contact but less efficient.
- **Peltier modules**, which can heat and cool, useful to speed up cooling.
- **Laser or light heating**, localized, with photothermal absorbers.
- **Induction or magnetic heating** of embedded magnetic particles or metal layers (see the hybrid section).
- **Conduction from a heated gripper body or substrate.**

#### Thermal Time Scales and Energy

The thermal diffusion time through a layer of thickness $L$ with thermal diffusivity $\alpha$ is:

$$\tau\approx\frac{L^2}{\alpha}$$

For polymers, $\alpha\sim10^{-7}$ m²/s, so a 0.5 mm layer has $\tau\approx2.5$ s. The sensible energy to raise a mass $m$ with specific heat $c$ by $\Delta T$ is:

$$Q=mc\,\Delta T$$

Cooling is usually the slower half of the cycle because it depends on passive convection and conduction. Thin pads, heat sinks, forced air, or Peltier cooling shorten it. Total cycle time, energy per cycle, and the risk of heating sensitive workpieces are the main drawbacks of thermal switching.

### Magnetically Switchable Adhesion

#### Macroscopic Magnetic Gripping of Ferromagnetic Parts

Three architectures are standard.

| Type | Mechanism | Holding power | Switching | Notes |
| --- | --- | --- | --- | --- |
| Electromagnet | Current in a coil magnetizes an iron core | Continuous power while on | Current on or off, fast | Heat, power, possible residual magnetism |
| Switchable permanent magnet | A permanent magnet rotates or slides inside a yoke, shunting flux through the part (on) or through the yoke (off) | Zero holding power | Mechanical actuation | Strong, needs an actuator |
| Electropermanent magnet (EPM) | A short current pulse reverses the polarization of a low-coercivity magnet (typically AlNiCo) in series with a fixed high-coercivity magnet (typically NdFeB) | Zero holding power | Pulse (milliseconds) | Compact, power-efficient, fail-safe holding |

**Force relations.** For a normal flux density $B$ in an air gap over pole area $A$, the Maxwell attractive force across one pole face is:

$$F=\frac{B^2A}{2\mu_0}$$

For a U-shaped core with two air gaps of length $g$, ignoring iron reluctance and fringing, with $N$ turns carrying current $I$:

$$B=\frac{\mu_0NI}{2g},\qquad F=\frac{B^2A}{\mu_0}=\frac{\mu_0N^2I^2A}{4g^2}$$

The force falls with the **square of the gap** until magnetic saturation of the core or workpiece (of the order of 1.5 to 2 T for common steels) limits $B$. [Inference: first-order estimate. Real devices have fringing, leakage, and nonlinear permeability, so measure them.]

**EPM switching energy.** A capacitor-discharge pulse stores:

$$E=\tfrac{1}{2}CV^2$$

and the holding state then consumes no power, which makes EPMs attractive for battery-powered and fail-safe grippers.

**Practical derating factors for magnetic grasping**

- **Air gap**: paint, scale, rust, rough surfaces, and curvature all reduce force sharply.
- **Workpiece thickness**: thin steel saturates and cannot carry the flux, so holding force drops.
- **Material grade**: low-carbon steel is best. Alloy steels, cast iron, and some stainless grades hold less, and austenitic stainless is essentially non-magnetic.
- **Shear (sliding) capacity**: friction limits tangential holding, so shear force is roughly $\mu F_n$ with a modest friction coefficient. Magnetic grippers hold well in normal pull but may slip under lateral load.
- **Temperature**: permanent magnets lose strength when heated, and rated maximum operating temperatures differ by grade. [Inference: check the datasheet for the specific magnet grade.]
- **Residual magnetism**: parts may retain magnetization after release, which can attract chips and debris or interfere with downstream processes.
- **Multiple parts or sheets**: magnetic grippers may pick several stacked thin sheets at once.

#### Magnetically Responsive Microstructured Adhesives

Micropillars or microwedges made of an elastomer with embedded magnetic particles (such as NdFeB or iron) respond to a magnetic field. A particle with magnetic moment $\mathbf m$ in a field $\mathbf B$ experiences a torque:

$$\boldsymbol\tau=\mathbf m\times\mathbf B$$

For a pillar magnetized along its axis, with the field applied perpendicular to the axis, equilibrium tilt $\theta$ satisfies a torque balance with the elastic restoring moment (simplifying the pillar to a cantilever with rotational stiffness $k_\theta\approx EI/L$):

$$mB\cos\theta=k_\theta\theta$$

[Inference: a simplified model that treats the magnetic moment as acting at the tip and ignores nonuniform bending.]

**Adhesion switching by tilting.** Upright pillars make full flat-tip contact and give high pull-off. Tilted pillars contact on their edges, which reduces contact area and alters the peel geometry, lowering adhesion. Some designs use tilted wedges to give **directional adhesion** (strong in one pull direction, weak in the other), and the field then reverses or removes that anisotropy. These structures function on non-ferrous objects, including glass, paper, and electronic components. [Unverified: representative of published magnetically actuated micropattern adhesives.]

#### Magnetic Soft Composites and Magnetorheological Materials

- **Hard-magnetic soft composites** (hard-magnetic particles in an elastomer, magnetized in a programmed pattern) bend, curl, or twist under an external field. They can be used as soft gripper fingers or as peel-off actuators, with tethered or untethered control.
- **Magnetorheological elastomers (MRE) and fluids (MRF)** change stiffness or yield stress with field, so a field can switch a pad between a soft conforming state and a stiff load-bearing state, or strengthen a jamming volume.
- **Magnet-assisted attachment** of adhesive layers: a magnet holds a thin adhesive-coated element against a surface, and removing or moving the magnet releases it.

### Hybrid Thermal-Magnetic Approaches

- **Induction heating**: an alternating magnetic field heats embedded magnetic nanoparticles (through hysteresis and eddy-current losses) or a metal layer, so an SMP or hot-melt layer can be switched wirelessly, without wired heaters. This helps with tool changers and sealed or rotating systems. [Inference: heating efficiency depends strongly on particle size, field frequency, and amplitude.]
- **Curie-temperature switching**: a magnetic material loses its magnetization above the Curie temperature, so heating acts as a magnetic switch. This is a passive, self-limiting concept, though high Curie temperatures make it impractical for many gripper uses.
- **Magnetic shape memory alloys** (such as Ni-Mn-Ga) change shape under field and can drive peeling.

### Illustration: Magnetic Tilt Switching of Micropillars

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" role="img" font-family="sans-serif" font-size="12">

<title>Magnetic Tilt Switching of Micropillar Adhesive (svg_diagram)</title>

<text x="320" y="20" text-anchor="middle" font-weight="bold">Magnetic Tilt Switching of Micropillar Adhesive (svg_diagram)</text>

<text x="150" y="48" text-anchor="middle">Field off: upright pillars</text>

<rect x="40" y="70" width="220" height="12" fill="#999" />

<text x="270" y="80" font-size="11" fill="#555">target</text>

<rect x="55" y="82" width="12" height="100" fill="`#b03030`" />

<rect x="95" y="82" width="12" height="100" fill="`#b03030`" />

<rect x="135" y="82" width="12" height="100" fill="`#b03030`" />

<rect x="175" y="82" width="12" height="100" fill="`#b03030`" />

<rect x="215" y="82" width="12" height="100" fill="`#b03030`" />

<rect x="40" y="182" width="220" height="14" fill="#555" />

<text x="150" y="222" text-anchor="middle" font-size="11">Full tip contact: high pull-off</text>

<text x="480" y="48" text-anchor="middle">Field on: tilted pillars</text>

<rect x="370" y="70" width="220" height="12" fill="#999" />

<rect x="385" y="82" width="12" height="100" fill="`#b03030`" transform="rotate(-35 391 182)" />

<rect x="425" y="82" width="12" height="100" fill="`#b03030`" transform="rotate(-35 431 182)" />

<rect x="465" y="82" width="12" height="100" fill="`#b03030`" transform="rotate(-35 471 182)" />

<rect x="505" y="82" width="12" height="100" fill="`#b03030`" transform="rotate(-35 511 182)" />

<rect x="545" y="82" width="12" height="100" fill="`#b03030`" transform="rotate(-35 551 182)" />

<rect x="370" y="182" width="220" height="14" fill="#555" />

<line x1="380" y1="250" x2="470" y2="250" stroke="`#2f5fa5`" stroke-width="2.5" marker-end="url(#bArr)" />

<text x="425" y="268" text-anchor="middle" font-size="11" fill="`#2f5fa5`">Applied field B</text>

<text x="480" y="290" text-anchor="middle" font-size="11">Edge contact, reduced area: low adhesion</text>

</svg>

### Quantitative Example

The script below estimates: (1) electromagnet force versus air gap with a saturation limit, (2) EPM pulse energy, (3) SMP heating energy and thermal diffusion time, (4) the Kendall pull-off ratio between glassy and rubbery states, and (5) magnetic micropillar tilt versus field.

**Example**

```python
import math

MU0 = 4 * math.pi * 1e-7

# ---------- Magnetic: electromagnet holding force vs air gap (two-gap U-core) ----------
def em_force(N, I, A, g, B_sat=1.6):
    B_lin = MU0 * N * I / (2.0 * g)          # gap flux density, iron reluctance neglected
    B = min(B_lin, B_sat)                    # crude saturation clamp
    F = B**2 * A / MU0                       # two pole faces: 2 * B^2*A/(2*mu0)
    return B_lin, B, F

# ---------- Magnetic: electropermanent magnet pulse energy ----------
def pulse_energy(C, V):
    return 0.5 * C * V**2

# ---------- Thermal: lumped heating and diffusion time ----------
def heating(volume, rho, c, dT, t_heat):
    m = rho * volume
    Q = m * c * dT
    return Q, Q / t_heat

def diffusion_time(L, alpha):
    return L**2 / alpha

# ---------- Contact mechanics: Kendall flat-punch pull-off ----------
def kendall_pull_off(E, nu, a, W):
    E_star = E / (1.0 - nu**2)
    return math.sqrt(8.0 * math.pi * E_star * a**3 * W)

# ---------- Magnetic micropillar tilt: m*B*cos(theta) = k_theta*theta ----------
def pillar_tilt(m, B, k_theta):
    lo, hi = 0.0, math.pi / 2
    f = lambda th: m * B * math.cos(th) - k_theta * th
    for _ in range(80):
        mid = 0.5 * (lo + hi)
        if f(mid) > 0: lo = mid
        else: hi = mid
    return 0.5 * (lo + hi)

if __name__ == "__main__":
    print("Electromagnet (N=500, I=1 A, A=1 cm^2): gap, B_lin, B_used, force")
    for g in (0.1e-3, 0.5e-3, 1.0e-3, 2.0e-3):
        Bl, B, F = em_force(500, 1.0, 1e-4, g)
        print(f"  g = {g*1e3:3.1f} mm  B_lin = {Bl:5.2f} T  B = {B:4.2f} T  F = {F:6.1f} N")

    print(f"\nEPM pulse energy (2200 uF, 24 V): {pulse_energy(2200e-6, 24.0):.3f} J")

    Q, P = heating(volume=20e-4 * 0.5e-3, rho=1100.0, c=1500.0, dT=45.0, t_heat=10.0)
    print(f"\nSMP layer heating energy: {Q:.1f} J, mean power over 10 s: {P:.2f} W")
    print(f"Diffusion time (0.5 mm, alpha=1e-7 m^2/s): {diffusion_time(0.5e-3, 1e-7):.2f} s")

    a, W = 10e-6, 0.05
    Fg = kendall_pull_off(1.0e9, 0.35, a, W)
    Fr = kendall_pull_off(1.0e6, 0.50, a, W)
    print(f"\nKendall pull-off, glassy (1 GPa): {Fg*1e3:.3f} mN; rubbery (1 MPa): {Fr*1e6:.1f} uN")
    print(f"Ratio glassy/rubbery (perfect contact): {Fg/Fr:.1f}")

    r, L, E = 10e-6, 100e-6, 2.0e6
    I = math.pi * r**4 / 4.0
    k_theta = E * I / L
    V = math.pi * r**2 * L
    m = 1.6e5 * V
    for B in (0.01, 0.05, 0.1):
        th = pillar_tilt(m, B, k_theta)
        print(f"Pillar tilt at B = {B*1e3:3.0f} mT: {math.degrees(th):5.1f} deg")
```

**Output**

```text
Electromagnet (N=500, I=1 A, A=1 cm^2): gap, B_lin, B_used, force
  g = 0.1 mm  B_lin =  3.14 T  B = 1.60 T  F =  203.7 N
  g = 0.5 mm  B_lin =  0.63 T  B = 0.63 T  F =   31.4 N
  g = 1.0 mm  B_lin =  0.31 T  B = 0.31 T  F =    7.9 N
  g = 2.0 mm  B_lin =  0.16 T  B = 0.16 T  F =    2.0 N

EPM pulse energy (2200 uF, 24 V): 0.634 J

SMP layer heating energy: 74.2 J, mean power over 10 s: 7.42 W
Diffusion time (0.5 mm, alpha=1e-7 m^2/s): 2.50 s

Kendall pull-off, glassy (1 GPa): 1.197 mN; rubbery (1 MPa): 40.9 uN
Ratio glassy/rubbery (perfect contact): 29.2
Pillar tilt at B =  10 mT:  17.5 deg
Pillar tilt at B =  50 mT:  53.9 deg
Pillar tilt at B = 100 mT:  68.2 deg
```

**Interpreting the results**

- Electromagnet force falls from about 204 N (saturation-limited) at 0.1 mm to about 2 N at 2 mm for the same current. A 20-fold gap increase therefore reduces force by about 100 times, which is why paint, scale, or part curvature can ruin a magnetic grasp.
- An EPM needs only about 0.6 J per pulse in this example and no holding power afterwards.
- Heating a 20 cm² by 0.5 mm SMP pad by 45 K takes roughly 74 J, about 7 W for 10 s, ignoring heat loss to the gripper body and ambient air, so real energy and time are higher. The thermal diffusion time through the layer is 2.5 s, and cooling is typically slower still.
- The Kendall model with perfect contact predicts about 29 times higher pull-off for the glassy state than the rubbery state, because pull-off scales with $\sqrt{E^*}$. This is why SMP grippers *press while soft* and then *cool to lock*. A stiff pad pressed cold would contact only a fraction of the surface and give much lower adhesion.
- The micropillar tilt rises from about 17° at 10 mT to about 68° at 100 mT in this simplified model, which shows that modest fields can tilt soft magnetic pillars strongly. Real values depend on magnetization, geometry, and nonuniform bending, and may differ.

### Design and Selection

```mermaid
flowchart TD
    A[Define target: material, surface, mass, cycle time] --> B{Workpiece ferromagnetic and thick enough?}
    B -- Yes --> C{Need zero holding power or fail-safe?}
    C -- Yes --> D[Electropermanent or switchable permanent magnet]
    C -- No --> E[Electromagnet, fast and simple]
    B -- No --> F{Smooth surface, light payload, fast switching needed?}
    F -- Yes --> G[Magnetically actuated micropillar or wedge adhesive]
    F -- No --> H{Rough or irregular surface, slow cycle acceptable?}
    H -- Yes --> I[Thermal SMP, hot-melt, or phase-change pad]
    H -- No --> J[Consider other mechanisms: electroadhesion, vacuum, gecko adhesive]
    D --> K[Check air gap, thickness, shear, residual magnetism]
    E --> K
    G --> L[Check contamination, cycle life, force per area]
    I --> M[Check heating energy, cooling time, workpiece temperature limit]
```

**Comparison of approaches**

| Aspect | Thermal (SMP, phase change) | Magnetic macroscopic (EM, EPM, switchable PM) | Magnetic microstructured |
| --- | --- | --- | --- |
| Object materials | Almost any, rough surfaces possible | Ferromagnetic only | Non-ferrous and smooth surfaces |
| Typical switch time | Seconds to tens of seconds | Milliseconds to seconds | Milliseconds to seconds |
| Holding power | Zero (SMP lock, hot-melt solid) | Zero (EPM, switchable PM) or continuous (EM) | Often needs field for the "off" or "on" state |
| Force range | High (can be strong with conformal contact) | High for thick steel, gap-sensitive | Low to moderate |
| Shear capacity | Good when locked | Friction-limited | Moderate, directional |
| Main limits | Heat, cycle time, residue, fatigue | Gap, thickness, residual magnetism | Contamination, particle loading, smooth surfaces |
| Energy per cycle | Joules to tens of joules | Small (EPM pulse) to continuous (EM) | Field generation |

**Selection and integration guidelines**

- Match the mechanism to the **workpiece**, with magnets for steel parts and thermal or microstructured pads for others.
- Specify **maximum allowable workpiece temperature** when using thermal pads.
- Account for **cycle time**: thermal cooling often dominates the cycle.
- Use **thin, thermally low-mass pads**, heat sinks, or active cooling to speed switching.
- For magnets, specify **minimum workpiece thickness, maximum air gap, and surface condition**, and derate the rated holding force.
- Add **force or slip sensing** (load cells, tactile sensors) to confirm attachment before lifting.
- Include **controlled release sequences**: heating profiles for SMP and demagnetization pulses for EMs and EPMs that leave residual magnetism.
- Provide **safety interlocks**: loss of power, overtemperature cutoffs, and fail-safe holding where a dropped load is hazardous.

### Control and Sensing

- **Temperature control**: closed-loop heater control with thermocouples, thermistors, or resistance sensing, with limits to prevent overheating the pad or the workpiece.
- **Magnetic control**: current regulation for electromagnets, controlled pulse shaping for EPMs, and position control for rotating switchable permanent magnets.
- **State verification**: Hall-effect or flux sensors can confirm magnetic on/off state and workpiece presence, and force or tactile sensing confirms mechanical contact.
- **Sequencing**: approach, press (with preload for thermal pads), switch to hold, lift, transport, place, switch to release, and retract.
- **Fault handling**: detect failed attachment, partial detachment, overtemperature, and unexpected force loss.

### Characterization and Testing

- **Pull-off (normal) force** in both switched states, measured at controlled preload, dwell time, and temperature.
- **Shear and peel force** in several directions, since fibrillar and magnetic microstructures are often anisotropic.
- **Switching ratio** $=F_{on}/F_{off}$ and the time to reach each state.
- **Temperature profiles** with thermocouples or an infrared camera, and the transition behavior from dynamic mechanical analysis (DMA) for SMPs.
- **Magnetic field mapping** with a Gauss meter or Hall probe, and holding force on representative steel samples with different thicknesses, grades, and gaps.
- **Surface variation**: roughness, contamination (dust, oil), and curvature.
- **Cycle life** over thousands of switching cycles, tracking drift in force, delamination, and pad degradation.
- **Environmental effects**: humidity, ambient temperature, and workpiece temperature.

### Failure Modes and Mitigations

| Failure | Cause | Mitigation |
| --- | --- | --- |
| Loss of adhesion on rough surfaces | Poor conformity in the stiff state | Press while soft, increase preload, use compliant backing |
| Incomplete release (thermal) | Not fully heated or insufficient shape recovery | Longer or hotter release, verify with temperature sensing |
| Slow cycle | Heat diffusion and cooling time | Thin pads, heat sinks, active cooling, Peltier |
| Workpiece heat damage | High transition temperature | Lower-$T_g$ material, localized heating, shorter exposure |
| Residue or contamination | Hot-melt or phase-change material transfers | Material selection, cleaning cycles, barrier layers |
| Pad degradation | Thermal fatigue, repeated deformation | Lower peak temperature, durable formulations |
| Magnetic force drop | Air gap, thin or non-ferrous material | Derate, gap control, matched magnet design |
| Part slip under lateral load | Friction-limited shear on magnets | Higher-friction pads, mechanical stops or fences |
| Residual magnetism | Remanent flux after release | Demagnetization pulse, low-remanence materials |
| Multiple sheets picked | Magnet field penetrates stack | Fanning, sheet separation, field tuning |
| Particle settling or loss of magnetization | Poorly dispersed magnetic composite | Process control, re-magnetization |
| Magnet overheating or demagnetization | Excess temperature | Thermal limits, magnet grade selection |
| Electromagnet overheating | Continuous current | Duty-cycle limits, thermal design |

### Applications

- Pick-and-place of steel parts, sheet metal, and fasteners using EPM or switchable magnet end-effectors.
- Handling of glass, wafers, displays, and electronic components with micropatterned dry adhesives that switch by heat or field.
- Reconfigurable fixtures and workholding that bond via thermoplastic or low-melting alloy and release on heating.
- Space and vacuum environments where suction fails and dry or magnetic adhesion is required.
- Climbing and perching robots using thermal or magnetic adhesion on metal or smooth surfaces.
- Disposable or one-way handling with thermal-release layers.
- Sealed, wireless tool changers using induction-based switching.

### Limitations and Open Challenges

- Thermal switching is slow, and energy per cycle can be high, which limits throughput.
- Magnetic macroscopic grippers need ferromagnetic workpieces and are gap-sensitive.
- Microstructured adhesives lose performance with dirt and wear, and fabrication at scale remains costly.
- High force and fast, repeatable switching rarely come together in a single device.
- Standardized testing and comparative performance data across designs are limited.
- Operating temperature windows constrain both polymers (through $T_g$ and degradation) and magnets (through demagnetization).

**Conclusion**

Thermally switchable adhesives change the stiffness, phase, or shape of a contact material, giving strong, low-power holding on diverse surfaces at the cost of heat energy and cycle time. Magnetically switchable systems give fast, controllable holding of ferrous parts and, with magnetically responsive microstructures, switchable adhesion on non-ferrous objects. The governing physics, adhesion energy and contact mechanics for thermal pads, and magnetic flux, air gap, and torque for magnetic systems, determine the design limits. Reliable gripper design pairs the right switching mechanism with the workpiece, derates for real surface conditions, sequences preload, switching, and release, and verifies attachment with sensing.

**Representative Literature**

[Unverified: listed from memory, so confirm titles, authors, and years in the original publications.]

- Reddy, Arzt, and del Campo, "Bioinspired surfaces with switchable adhesion," Advanced Materials (2007).
- Drotlef, Blümler, and del Campo, "Magnetically actuated patterns for bioinspired reversible adhesion (dry and wet)," Advanced Materials (2014).
- Arzt, Gorb, and Spolenak, "From micro to nano contacts in biological attachment devices," PNAS (2003).
- Kendall, "The adhesion and surface energy of elastic solids," Journal of Physics D (1971).
- Johnson, Kendall, and Roberts, "Surface energy and the contact of elastic solids," Proceedings of the Royal Society A (1971).
- Knaian, "Electropermanent magnetic connectors and actuators," MIT thesis (2010).
- Kim et al., "Ferromagnetic soft continuum robots," Science Robotics (2019).
- Williams, Landel, and Ferry, "The temperature dependence of relaxation mechanisms in amorphous polymers and other glass-forming liquids," Journal of the American Chemical Society (1955).

### Related Topics

**Related Topics**

- Gecko-inspired dry adhesive microstructures and contact splitting
- Electroadhesion and electrostatic gripping
- Shape memory polymer and alloy actuation
- Electropermanent and switchable permanent magnet circuit design
- Hard-magnetic soft composites and programmable magnetization
- Magnetorheological materials and variable stiffness pads
- Induction heating of magnetic nanocomposites
- Adhesion testing: pull-off, peel, and shear protocols
- Surface roughness, contamination, and contact mechanics models
- Tool changers and fail-safe holding design