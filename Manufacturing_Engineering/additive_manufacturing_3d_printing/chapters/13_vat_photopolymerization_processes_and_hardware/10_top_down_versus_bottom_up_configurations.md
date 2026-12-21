## Top Down versus Bottom Up Configurations


### Overview

Vat photopolymerization machines are built in one of two basic geometries, defined by where the light enters the resin and which way the build platform moves.

- **Top-down (free-surface) configuration:** the light source sits above the vat and cures the layer at the **free surface** of the resin. The build platform starts near the surface and **descends** into the vat after each layer, so the part is progressively submerged.
- **Bottom-up (constrained-surface, inverted) configuration:** the light source sits below the vat and projects **through a transparent window or film** that forms the vat floor. The build platform starts near the window and **rises** after each layer, so the part hangs from the platform and is drawn out of the vat.

This single choice determines the layer-forming mechanism, the resin inventory, the dominant failure modes, the scaling of build time with part size, and the support strategy. Top-down systems must recoat a liquid surface, while bottom-up systems must separate each freshly cured layer from the window and refill the resulting gap.

**Key Points**

- Top-down systems define layer thickness by the **resin surface level** relative to the platform, and the dominant time cost is **recoating and leveling** of a free liquid surface.
- Bottom-up systems define layer thickness by the **mechanical gap** between the part and the window, and the dominant cost is **separation (peel) and resin refill**.
- Bottom-up systems use a small resin volume, because only a shallow vat is needed. Top-down systems need a vat deep enough to submerge the whole part, which becomes large for big parts.
- Separation force in bottom-up systems grows rapidly with cross-sectional area, which limits the usable area per layer and motivates tilt, slide, flexible-film and oxygen-permeable-window variants.
- Numerical values in this reference are indicative. Behavior varies with resin, hardware, vat and film materials, temperature and firmware, and must be calibrated per system.

---

### Configuration Anatomy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="100%" role="img" aria-label="Top-down versus bottom-up configurations (svg_diagram)" font-family="sans-serif" font-size="12" fill="currentColor">
<title>Top-Down versus Bottom-Up Configurations (svg_diagram)</title>
<text x="450" y="22" text-anchor="middle" font-size="16" font-weight="bold">Top-Down versus Bottom-Up Configurations (svg_diagram)</text>
<text x="220" y="52" text-anchor="middle" font-weight="bold">A. Top-down (free surface)</text>
<rect x="150" y="62" width="140" height="30" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="220" y="81" text-anchor="middle">Laser + galvo or DLP</text>
<line x1="220" y1="92" x2="220" y2="150" stroke="currentColor" stroke-width="2" />
<polygon points="220,156 214,144 226,144" fill="currentColor" />
<text x="232" y="125" font-size="11">light enters free surface</text>
<rect x="100" y="150" width="240" height="230" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="102" y="158" width="236" height="220" fill="#e8913a" fill-opacity="0.25" />
<line x1="102" y1="158" x2="338" y2="158" stroke="currentColor" stroke-width="2" stroke-dasharray="6 3" />
<text x="345" y="162" font-size="11">resin surface level</text>
<rect x="200" y="200" width="40" height="80" fill="#4a90d9" fill-opacity="0.5" stroke="currentColor" />
<text x="220" y="244" text-anchor="middle" font-size="11">part</text>
<rect x="140" y="280" width="160" height="10" fill="#888888" fill-opacity="0.6" stroke="currentColor" />
<text x="220" y="304" text-anchor="middle" font-size="11">platform (elevator)</text>
<line x1="220" y1="290" x2="220" y2="350" stroke="currentColor" stroke-width="2" />
<polygon points="220,356 214,344 226,344" fill="currentColor" />
<text x="232" y="338" font-size="11">descends</text>
<text x="220" y="400" text-anchor="middle" font-size="11">Vat must submerge the full part height</text>
<text x="220" y="416" text-anchor="middle" font-size="11">Recoat and level surface each layer</text>
<text x="670" y="52" text-anchor="middle" font-weight="bold">B. Bottom-up (constrained surface)</text>
<rect x="560" y="62" width="220" height="12" fill="#888888" fill-opacity="0.6" stroke="currentColor" />
<text x="670" y="58" text-anchor="middle" font-size="11">platform (elevator) rises</text>
<line x1="800" y1="110" x2="800" y2="64" stroke="currentColor" stroke-width="2" />
<polygon points="800,60 794,72 806,72" fill="currentColor" />
<rect x="640" y="74" width="60" height="90" fill="#4a90d9" fill-opacity="0.5" stroke="currentColor" />
<text x="670" y="124" text-anchor="middle" font-size="11">part</text>
<rect x="560" y="164" width="220" height="90" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="562" y="166" width="216" height="86" fill="#e8913a" fill-opacity="0.25" />
<text x="670" y="214" text-anchor="middle" font-size="11">shallow resin vat</text>
<rect x="560" y="254" width="220" height="12" fill="#7fd1c7" fill-opacity="0.6" stroke="currentColor" stroke-width="2" />
<text x="790" y="264" font-size="11">window / release film</text>
<rect x="600" y="320" width="140" height="30" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="670" y="339" text-anchor="middle">DLP / LCD / laser</text>
<line x1="670" y1="320" x2="670" y2="276" stroke="currentColor" stroke-width="2" />
<polygon points="670,270 664,282 676,282" fill="currentColor" />
<text x="682" y="302" font-size="11">light through window</text>
<text x="670" y="400" text-anchor="middle" font-size="11">Small resin volume, part hangs from platform</text>
<text x="670" y="416" text-anchor="middle" font-size="11">Separate layer from window, refill gap each layer</text>
<line x1="450" y1="44" x2="450" y2="430" stroke="currentColor" stroke-opacity="0.3" stroke-dasharray="4 4" />
<text x="450" y="450" text-anchor="middle" font-size="11">Layer cycle: top-down = expose, dip, level. Bottom-up = expose, separate, refill.</text>
</svg>

---

### Top-Down Configuration

#### Architecture

- **Light source:** a UV laser (commonly ~355 nm solid-state) with a two-axis galvanometer scanner and an f-theta or similar flat-field lens, or a DLP/LCD projector, aimed at the resin surface.
- **Vat:** an open container deep enough to submerge the part. Large-format industrial systems use vats holding hundreds of liters.
- **Elevator (platform):** a perforated platform on a vertical axis that moves down by the layer thickness plus any dip allowance after each layer.
- **Recoater:** a blade (sweeper, doctor blade or wiper) that spreads and levels resin over the previously cured layer. Some systems use deep-dip leveling with a pause instead of, or in addition to, a blade.
- **Level control:** a surface-level sensor with feedback to a resin replenishment or displacement system (for example, a displacement piston or overflow arrangement) so the free surface remains at the focal plane.
- **Optional heating:** vat or resin heating for viscosity control.

#### Layer Cycle

1. Expose the current layer at the free surface (laser scan or projected image).
2. Lower the platform by a **dip depth** larger than the layer thickness, so that fresh resin flows over the cured layer.
3. Raise the platform to a position leaving one layer thickness of resin above the part.
4. Allow settling and/or sweep a blade to level the surface.
5. Repeat.

#### Layer Thickness and Focus

The layer thickness equals the distance between the previous cured surface and the free surface. Surface-level error translates directly into layer-thickness error and focus error. For laser scanning, the surface must remain within the optical **depth of focus** so that spot size and dose stay uniform.

#### Advantages

- **No separation force:** cured layers are never pulled off a window, so large cross-sections and delicate geometry are not limited by peel loads.
- **Scalability to very large parts:** build envelopes on the order of a meter or more are generally top-down, because their build time and mechanical loads do not depend on peel forces.
- **No consumable window or film:** there is no window wear.
- **Resin supports the part:** buoyancy offsets part weight, and the liquid surrounds the part during building.
- **Direct laser access:** the beam reaches the surface without passing through a window, so there are no window-induced optical distortions or losses.

#### Limitations

- **Large resin inventory:** the vat must hold enough resin to submerge the build height. Material changes and storage are costly and slow, and aged resin is a continuing waste concern.
- **Recoating time and defects:** leveling a free surface takes time and can leave ridges, bubbles or voids, especially with viscous resins.
- **Free-surface sensitivity:** vibration, ripples and evaporation affect focus and layer thickness. Oxygen at the free surface inhibits cure in a thin layer, and surface contamination or skin formation affects the exposure.
- **Orientation constraints:** features that face downward can trap air when dipped, and enclosed volumes can trap liquid or gas.
- **Support requirements:** parts must still be anchored to the platform and held against recoating forces and the movement of resin, and isolated islands need supports, since uncured resin does not carry them.
- **Resin handling:** open surfaces expose the resin to dust, light and moisture.

---

### Bottom-Up Configuration

#### Architecture

- **Light source:** a DLP projector, LCD mask with collimated LED array (often called masked stereolithography, MSLA), or a laser with a scanner, placed under the vat and projecting upward.
- **Vat floor:** a transparent window, commonly glass supported, with a **release film** (for example, fluoropolymer such as FEP or PFA) or a **silicone** layer to reduce adhesion. Oxygen-permeable windows form a dead zone in the continuous process described separately.
- **Platform:** a build plate suspended from a vertical axis above the vat that moves **upward** by one layer thickness (plus a lift distance) after each layer.
- **Vat:** a shallow container with enough resin to fill the gap and part displacement, often with heating and a level sensor.
- **Optional features:** tilt or slide mechanisms, rotating vats, or recirculation for viscous or filled resins.

#### Layer Cycle

1. Expose the layer through the window while the platform holds the part at one layer thickness above the window.
2. **Separate** the cured layer from the window by lifting (and optionally tilting or sliding).
3. Move the platform back down to leave a gap equal to one layer thickness, allowing resin to flow into the gap.
4. Optionally pause so that bubbles and flow settle.
5. Repeat.

#### Layer Thickness and Cure Depth

The gap between the part and the window sets the layer thickness mechanically, independent of surface level. For adhesion between layers, the cure depth usually exceeds the layer thickness so that the new layer bonds to the previous one. The cure depth follows the Jacobs working curve, $C_d = D_p \ln(E/E_c)$, where $D_p$ is the resin penetration depth, $E$ the exposure dose and $E_c$ the critical dose for gelation. Higher overcure improves bonding but widens features and reduces z-resolution.

#### Advantages

- **Small resin volume:** a shallow vat requires only a small amount of resin, which makes material changes and expensive resin practical and reduces waste.
- **Precise layer thickness:** the gap is mechanically defined, and fine layers are obtained by controlling the stage.
- **No free-surface recoating:** there is no blade, level control or settling for a free liquid surface.
- **Protection from air:** resin in the vat is shielded from oxygen and dust at the cured interface.
- **Compact, easily enclosed hardware:** the optics are fixed below the vat, and the build is protected from ambient light by an enclosure.
- **Fine resolution through projection:** projected pixel patterns provide high xy detail for small parts.

#### Limitations

- **Separation (peel) force:** each layer must be detached from the window. Force scales strongly with cross-sectional area and with resin viscosity, and it loads thin supports, the first layers and the part itself.
- **Consumable window or film:** films wear, haze and accumulate cured debris, and require periodic replacement.
- **Throughput depends on layer area:** large cross-sections need slower lifts and longer refill times.
- **Suction and trapped resin:** cup-shaped features facing the window form suction cups, and cavities facing upward can hold uncured resin.
- **Support requirements:** the part hangs from the platform, so overhangs and the platform adhesion must resist gravity, peel loads and suction.
- **Build-size ceiling:** area and height are limited by window size, optics and the mechanical stiffness of the stage.

---

### Governing Physics

#### Bottom-Up Separation Force

During lifting, the resin in the gap between the cured layer and the window is squeezed or stretched in a thin film. The **Stefan adhesion** model for a rigid circular footprint of radius $R$ separating from a flat window across a viscous Newtonian film of thickness $h$ at separation speed $v$ gives:

$$F_S=\frac{3\pi\mu R^4}{2h^3}\,v$$

For a long rectangular footprint of width $W$ and length $L$ (with $L\gg W$):

$$F_S=\frac{\mu\,L\,W^3}{h^3}\,v$$

Both forms scale with $\mu v/h^3$ and strongly with footprint size ($R^4$ or $W^3$). Because the gap $h$ appears cubed, small gaps give very high forces. The force cannot exceed the limit set by ambient pressure acting over the footprint area, beyond which the film cavitates or air enters (so the system becomes **suction-limited**):

$$F_{atm}\approx P_{atm}\,\pi R^2\qquad(\text{circular footprint})$$

[Inference] Real separation involves film deformation, peel-front propagation and cavitation, so the Stefan model is an upper-bound scaling tool. Flexible films peel progressively from an edge, which reduces force relative to a rigid-plate pull.

#### Peel Mitigation Mechanisms

- **Slow, staged lift:** lower $v$ during the initial breakaway.
- **Tilt or slide separation:** relative motion starts a peeling crack from an edge, replacing simultaneous detachment over the whole area.
- **Flexible, low-adhesion films:** allow edge-to-center peel.
- **Oxygen-permeable windows:** keep a thin uncured layer over the window so that no adhesion forms (continuous processes).
- **Reduced cross-section per layer:** orient and hollow the part to reduce footprint area.
- **Heated resin:** lowers $\mu$.
- **Mobile liquid interlayers:** a fluid layer at the window prevents adhesion in some designs.

#### Top-Down Leveling Time

For a viscous liquid film of thickness $h$ with a step or ridge disturbance spanning a lateral length $L$, gravity-driven thin-film leveling has the characteristic time:

$$t_{lev}\sim\frac{3\mu L^2}{\rho\,g\,h^3}$$

Here $\rho$ is resin density and $g$ gravitational acceleration. The $h^{-3}$ dependence explains why **deep dipping** (increasing the resin film thickness over the part before returning to the layer height) speeds leveling, and why viscous resins need blades, heating or longer waits. [Inference] The scaling ignores surface tension, evaporation and the geometry of the part, so measured leveling times differ.

#### Layer Time Budget

$$t_{layer}^{\,top}=t_{exp}+t_{dip}+t_{lev},\qquad t_{layer}^{\,bottom}=t_{exp}+t_{sep}+t_{refill}$$

Exposure time $t_{exp}$ is set by the dose requirement, $t_{exp}=E/I$ for projected exposure at intensity $I$. For laser scanning, exposure time scales with the scanned area, so it also depends on part size and hatch density. For projection, the whole layer is exposed at once and exposure time does not depend on cross-section (until intensity uniformity or resin heating limits are reached).

Refill in bottom-up systems is a squeeze-flow process, so the time to close a gap under a given driving force $F$ rises steeply as the final gap $h$ decreases:

$$t_{refill}\sim\frac{3\pi\mu R^4}{4F}\left(\frac{1}{h^2}-\frac{1}{h_0^2}\right)$$

Here $h_0$ is the initial (lifted) gap. In practice, stage control rather than a constant force drives the approach, but the same viscosity, area and gap scaling applies.

#### Resin Inventory

$$V_{top}\approx A_{vat}\,(H_{part}+H_{margin}),\qquad V_{bottom}\approx A_{vat}\,h_{fill}$$

where $H_{part}$ is the part height, $H_{margin}$ a safety margin, and $h_{fill}$ the shallow fill depth of a bottom-up vat. Material usage and storage thus scale with build height in top-down systems but not in bottom-up systems.

#### Oxygen, Surfaces and Heat

- **Free surface:** in top-down systems, oxygen from air dissolves into the exposed surface and inhibits cure in a thin top layer, which affects interlayer bonding and surface cure. Inerting or accounting for it in dose settings is common.
- **Constrained surface:** in bottom-up systems, the window blocks air at the build interface (oxygen-permeable windows deliberately allow it). A film of low-oxygen resin may cure more readily at the window, which increases adhesion.
- **Heat:** polymerization is exothermic, and a thin film against a window dissipates heat differently from the large thermal mass of a deep top-down vat. Bottom-up systems with large cross-sections or fast exposure may need vat heating control or cooling to prevent temperature drift. [Inference] Magnitudes depend on resin, exposure and vat design.

#### Hydrostatics and Mechanics

- **Top-down:** the submerged part experiences buoyancy and resin drag during platform motion. The platform and supports resist recoating forces but not part weight, which is largely carried by the liquid.
- **Bottom-up:** the part hangs from the platform, so supports and platform adhesion must carry gravity (for overhanging mass), separation force and, in some cases, suction pressure. Failures show up as parts detaching from the platform and remaining on the film.

---

### Light Delivery by Configuration

| Aspect | Top-down | Bottom-up |
| --- | --- | --- |
| Typical sources | UV laser with galvanometer scanner, or DLP | DLP, LCD (MSLA) with LED array, or laser with scanner |
| Light path | Through air onto the resin surface | Through the window or film into the resin |
| Focus and depth control | Surface level must stay within depth of focus | Gap defined mechanically, focus plane at the window |
| Optical losses and distortion | No window, but surface ripples and reflections | Window and film absorption, scattering and thickness variation |
| Exposure scaling | Laser: scales with scanned area. Projection: full-layer exposure | Projection: full-layer exposure independent of area |
| Spot or pixel size | Spot size is set by laser focus and scanner optics | Pixel size is set by projector or LCD optics and magnification |
| Intensity uniformity | Controlled by scanning power and spot overlap | Controlled by projector optics and LCD or mask calibration |

---

### Support Strategy and Orientation

| Consideration | Top-down | Bottom-up |
| --- | --- | --- |
| Primary support role | Anchor to the platform, hold islands and resist recoater and resin flow | Carry gravity of overhangs, resist separation force and suction |
| Overhangs | Supports needed because uncured liquid does not carry cured material | Supports needed and typically more numerous, since peel loads add to gravity |
| Orientation for large cross-sections | Orientation affects recoat defects, air traps and surface finish | Tilt the part to reduce cross-section per layer and peel force |
| Cup-shaped features | Open side up: resin pools. Open side down: air traps while dipping | Open side toward the window: suction cup. Open side up: trapped resin |
| Drain and vent features | Provide holes so that gas or liquid can escape | Provide drain holes and vents, and avoid sealed suction pockets |
| Platform adhesion | Platform is submerged, adhesion to a perforated platform | Platform adhesion must withstand repeated peel loads on the first layers |

---

### Comparison Summary

| Attribute | Top-down | Bottom-up |
| --- | --- | --- |
| Light enters | Free surface | Through window or film |
| Platform motion | Descends | Rises |
| Layer thickness set by | Surface level and recoat | Mechanical gap |
| Resin volume | Scales with part height | Small and shallow |
| Dominant time cost | Recoating and leveling | Separation and refill |
| Dominant limit | Surface level control, bubbles, recoat time | Peel force, film wear, area per layer |
| Build-size scaling | Very large envelopes feasible | Limited by window, optics and peel loads |
| Resin changeover | Slow and costly | Fast and cheap |
| Part during build | Submerged and buoyant | Hanging from the platform |
| Window or film consumable | None | Required |
| Typical applications | Large industrial parts, patterns and models | Dental, jewelry, small high-detail parts, desktop and production systems |

---

### Variants and Hybrid Approaches

- **Tilt-peel and slide-peel bottom-up vats:** separate the layer by relative tilt or lateral sliding, reducing peak force.
- **Rotating or translating vat systems:** present fresh resin to the build zone, useful for viscous or filled resins, such as ceramic slurries, where a blade controls film thickness on the vat.
- **Flexible vat films (membrane vats):** the film deflects with lifting so that the layer peels progressively.
- **Continuous bottom-up with oxygen-permeable windows:** maintain a liquid dead zone that removes adhesion and enables continuous motion.
- **Mobile liquid interface:** use an immiscible fluid film over the window to remove adhesion.
- **Top-down with deep dip and blade:** combine a blade with deep immersion to speed leveling of viscous resins.
- **Top-down DLP:** replaces the scanning laser with a projector for layer-wide exposure, retaining free-surface recoating.

```mermaid
flowchart TD
    A["Define part: size, cross-section, features, resin viscosity, filler"] --> B{"Large envelope, around 0.5 m or more, or very large cross-sections?"}
    B -- Yes --> C["Top-down: no peel force, scale with vat size"]
    B -- No --> D{"Expensive resin, frequent material changes, or small batches?"}
    D -- Yes --> E["Bottom-up: small resin volume"]
    D -- No --> F{"Fine xy detail and thin layers needed?"}
    F -- Yes --> G["Bottom-up with projection, manage peel force"]
    F -- No --> H{"Viscous or filled resin, such as ceramic slurry?"}
    H -- Yes --> I["Top-down with blade, or bottom-up with rotating vat and doctor blade"]
    H -- No --> J["Either: choose by cost, footprint and available equipment"]
    E --> K{"Peel force limiting? Large cross-section per layer"}
    G --> K
    K -- Yes --> L["Tilt or slide peel, flexible film, oxygen-permeable window, reorient part"]
    K -- No --> M["Standard bottom-up cycle"]
```

---

### Worked Example: Separation Force, Leveling Time and Resin Budget

**Example**

The script evaluates the Stefan separation force and the atmospheric cap for circular footprints, the top-down leveling time scale for two viscosities and several film thicknesses, the resin volume needed to fill each type of vat for a $100\times100\times150$ mm envelope, and a layer-time budget for a 100 mm tall part at 50 µm layers. Layer-time inputs (a 2.5 s exposure, 3 s of separation and refill for bottom-up, and 1.5 s of dipping plus 6 s of settling for top-down) are assumed values for illustration.

```python
import numpy as np

P_atm = 101325.0

# 1) Bottom-up: Stefan separation force for a circular footprint vs atmospheric (suction) cap
mu, h, v = 0.2, 100e-6, 1e-3           # Pa.s, m, m/s
print("Bottom-up separation (circular footprint, mu=0.2 Pa.s, h=100 um, v=1 mm/s)")
print(" R(mm)  F_Stefan(N)  F_atm_cap(N)  governing")
for R_mm in [5, 10, 25]:
    R = R_mm * 1e-3
    F_s = 3 * np.pi * mu * R**4 * v / (2 * h**3)
    F_cap = P_atm * np.pi * R**2
    print(f" {R_mm:5d}  {F_s:11.1f}  {F_cap:12.1f}  {'Stefan' if F_s < F_cap else 'suction-limited'}")

# 2) Top-down: gravity-driven thin-film leveling time scale t ~ 3 mu L^2 / (rho g h^3)
rho, g, L = 1100.0, 9.81, 20e-3
print("\nTop-down leveling time scale (L = 20 mm, rho = 1100 kg/m^3)")
print(" h(mm)  mu=0.2 Pa.s  mu=1.0 Pa.s")
for h_mm in [0.5, 1, 2, 3]:
    hh = h_mm * 1e-3
    t = [3 * m * L**2 / (rho * g * hh**3) for m in (0.2, 1.0)]
    print(f" {h_mm:5.1f}  {t[0]:9.1f} s  {t[1]:9.1f} s")

# 3) Resin inventory: 100 x 100 x 150 mm build envelope
V_top = 0.100 * 0.100 * (0.150 + 0.010)           # vat covers full height + 10 mm
V_bot = 0.120 * 0.120 * 0.015                      # footprint + margin, 15 mm resin depth
print(f"\nResin to fill vat: top-down = {V_top*1e3:.2f} L, bottom-up = {V_bot*1e3:.3f} L, ratio = {V_top/V_bot:.1f}x")

# 4) Layer-time budget (assumed inputs), 100 mm tall part, 50 um layers
n = int(0.100 / 50e-6)
t_exp = 2.5
bu = t_exp + 3.0                                   # exposure + peel/retract/refill (assumed 3 s)
td = t_exp + 1.5 + 6.0                             # exposure + dip/lower + settle/recoat (assumed)
print(f"\nLayers = {n}")
print(f"Bottom-up : {bu:.1f} s/layer -> {n*bu/3600:.2f} h")
print(f"Top-down  : {td:.1f} s/layer -> {n*td/3600:.2f} h")
```

**Output**



```
Bottom-up separation (circular footprint, mu=0.2 Pa.s, h=100 um, v=1 mm/s)
 R(mm)  F_Stefan(N)  F_atm_cap(N)  governing
     5          0.6           8.0  Stefan
    10          9.4          31.8  Stefan
    25        368.2         199.0  suction-limited

Top-down leveling time scale (L = 20 mm, rho = 1100 kg/m^3)
 h(mm)  mu=0.2 Pa.s  mu=1.0 Pa.s
   0.5      177.9 s      889.6 s
   1.0       22.2 s      111.2 s
   2.0        2.8 s       13.9 s
   3.0        0.8 s        4.1 s

Resin to fill vat: top-down = 1.60 L, bottom-up = 0.216 L, ratio = 7.4x
                                                                                  
Layers = 2000
Bottom-up : 5.5 s/layer -> 3.06 h
Top-down  : 10.0 s/layer -> 5.56 h
```

Interpretation:

- **Peel force scaling:** going from a 5 mm to a 25 mm radius multiplies the Stefan force by $5^4=625$, from 0.6 N to 368 N. At 25 mm the model exceeds the roughly 199 N atmospheric cap, meaning the film would cavitate or admit air before the viscous force is reached. The 25 mm case is therefore **suction-limited**, and the practical separation load is set by pressure over the footprint area.
- **Leveling sensitivity:** the leveling time falls by a factor of 8 for each doubling of film thickness. At $h=1$ mm and $\mu=0.2$ Pa·s the scale is about 22 s, while at 2 mm it is under 3 s. Five-fold higher viscosity gives five-fold longer times, which is why viscous resins need heating, blades or deep dips.
- **Resin inventory:** for this envelope the top-down vat needs about 1.6 L, versus about 0.22 L for the bottom-up vat, a ratio of roughly 7. The ratio grows with build height.
- **Layer-time budget:** with the assumed inputs, the bottom-up cycle comes to 5.5 s per layer (about 3.1 h for 2000 layers) and the top-down cycle to 10.0 s per layer (about 5.6 h). This outcome follows from the assumed times, and it reverses for large cross-sections, where bottom-up separation and refill times rise sharply and top-down times stay nearly unchanged. [Inference] Real systems are not generally faster in one configuration, and the crossover depends on area, viscosity and hardware.
- The model uses a rigid circular plate, a Newtonian resin and constant gap, and it ignores film flexibility and tilt mechanisms. Measured forces differ and vary with the film, resin, temperature and lift profile.

---

### Troubleshooting

| Symptom | Configuration | Likely cause | Remedy |
| --- | --- | --- | --- |
| Part detaches from platform and stays on film | Bottom-up | Peel force exceeds platform adhesion, insufficient base layers | Slow the lift, add base layers or raft, roughen or treat the platform, reorient to reduce cross-section |
| Delamination between layers or layer shifting | Bottom-up | Peel loads, under-cure, resin starvation | Increase exposure or cure depth, slow the lift, allow longer refill, heat the resin |
| Cloudy, scratched or marked prints | Bottom-up | Worn or hazy film, cured debris on the window | Clean or replace the film, filter the resin, check the film tension |
| Voids, missing regions or incomplete layers in large areas | Bottom-up | Resin starvation under large cross-sections | Lower lift speed, add refill dwell, reduce viscosity, tilt the part |
| Suction-cup trapped resin or blown-out features | Bottom-up | Cup-shaped geometry facing the window or upward pooling | Add drain and vent holes, reorient the part |
| Uneven layers, ridges or surface waves | Top-down | Incomplete leveling, bubbles, vibration | Increase dip depth or settling time, use blade recoating, heat the resin, isolate vibration |
| Bubbles trapped in the part | Top-down | Air entrained during dip or recoating, downward-facing cavities | Slow the platform motion, add vent features, degas resin, reorient |
| Focus or dimensional drift over the build | Top-down | Surface level change as the part displaces resin | Use level sensing with active compensation or replenishment |
| Soft top surface or poor interlayer bonding | Top-down | Oxygen inhibition at the free surface, insufficient overcure | Adjust exposure, inert the surface, increase cure depth |
| Part sagging or distorting during build | Both | Inadequate supports, over-heating | Add supports, control vat temperature, adjust exposure |
| Resin ageing or contamination | Top-down | Large open vat, dust, partial cure | Filter, cover, store appropriately, replace on schedule |

---

### Post-Processing and Handling Differences

- **Draining:** parts from top-down systems are lifted from a deep vat and drain freely from the open surface. Bottom-up parts need drain holes in cavities, since uncured resin remains trapped.
- **Washing and secondary cure:** both configurations use solvent washing and UV (or thermal) post-cure. Residual resin at the platform interface and in support contact points needs careful cleaning.
- **Support removal:** supports in both configurations leave witness marks that are removed by cutting, sanding or polishing. Bottom-up parts often have a denser support pattern.
- **Vat and film care:** bottom-up films and windows are inspected and replaced on a schedule. Top-down vats need resin filtration and surface skimming.

---

### Safety and Maintenance

- Wear gloves and eye protection when handling uncured photopolymer resin, since acrylates can be skin sensitizers and irritants. Follow each resin's safety data sheet.
- Use interlocks and enclosures to prevent exposure to UV light from lasers and projectors. Laser-based top-down systems are rated as laser products and require appropriate controls.
- Ventilate for volatile components in open-vat systems and during solvent washing.
- Inspect and replace release films, windows and seals on a schedule, since damaged films can leak resin onto optics.
- Dispose of uncured resin, solvents and film waste according to local regulations.
- For large top-down vats, plan resin transfer, storage and spill containment.

---

**Conclusion**

Top-down and bottom-up configurations trade a free liquid surface for a constrained one. Top-down systems avoid separation forces and scale to very large parts, but they carry large resin volumes and must recoat and level a free surface. Bottom-up systems use small resin volumes, set layer thickness mechanically and offer fine projected detail, but they must manage separation force, film wear and refill, all of which grow with layer cross-section. Selection follows from part size, cross-section, resin cost and viscosity, and required detail, and many modern designs combine features of both through tilt or slide peel, flexible films, oxygen-permeable windows and blade-assisted vats. Calibrating exposure, lift or dip profiles and refill or leveling times for each resin and geometry is what turns either configuration into a repeatable process.

**Related Topics**

- Jacobs working curve and cure-depth calibration
- Release films and window materials (FEP, PFA, silicone) and their wear mechanisms
- Peel force measurement and lift-profile optimization
- Continuous liquid interface production and oxygen-permeable windows
- Laser scanning optics: galvanometers, f-theta lenses and spot-size control
- DLP versus LCD (MSLA) light engines and intensity uniformity calibration
- Recoating mechanisms: blades, deep dip and level control for viscous resins
- Ceramic and filled-resin vat photopolymerization with rotating vats and doctor blades
- Support generation and orientation optimization for vat photopolymerization
- Resin thermal management and viscosity control in vats