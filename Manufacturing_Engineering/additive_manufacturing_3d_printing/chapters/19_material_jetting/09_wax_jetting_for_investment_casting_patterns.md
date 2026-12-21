## Wax Jetting for Investment Casting Patterns


### Overview

**Investment casting** (lost-wax casting) makes metal parts by building a disposable **pattern** of the part, surrounding it with a ceramic or gypsum-bonded refractory shell (the "investment"), melting or burning the pattern out, and pouring molten metal into the resulting cavity. It is used for jewelry, dental frameworks, turbine airfoils, medical implants, and complex industrial components.

**Wax jetting** is a **material jetting** process that builds the pattern directly. Printheads eject picoliter-scale droplets of molten wax (drop-on-demand, like an inkjet printer) onto a build platform. The droplets solidify by cooling, so each layer is solid before the next arrives. A second, sacrificial support wax is jetted wherever overhangs or cavities require it. Because the pattern is made without tooling, it removes the cost and lead time of machined wax-injection dies and allows geometries (internal channels, lattices, undercuts) that a die cannot produce.

Two related jetted-pattern families are in use:

1. **Thermoplastic (phase-change) wax jetting**: the ink is a true wax blend that is liquid in the heated printhead and freezes on contact. Many systems of this type mill the top of each layer flat (planarization) to hold thickness accurately.
2. **UV-curable "wax-like" jetting**: the ink is a hybrid of wax and photopolymer. It is jetted hot, solidifies partly by cooling, and is then cured by UV light. The finished pattern melts out of the shell like wax but contains acrylate components, so burnout behavior must be validated.

**Key Points**

- The pattern is a *consumable intermediate*. Its job is to deliver accurate geometry, a good surface for the shell, safe dewaxing, and clean burnout with almost no ash.
- Wax expands far more than a ceramic shell when heated. Dewaxing rate and pattern design (wall thickness, hollow or lattice interiors, drain paths) are therefore as important as print resolution.
- Final cast dimensions are the product of several scale factors (pattern, shell expansion, metal solidification and cooling shrinkage). Compensation is applied to the pattern CAD, and only bias can be corrected, not scatter.
- Molten wax has a low viscosity and moderate surface tension, so it sits in the same printability window ($Z \approx 1$ to $10$) as other inkjet fluids, unlike molten metals.
- Values in this reference (temperatures, viscosities, resolutions, accuracies) are representative. Vendor materials, machine specifications, and shell recipes change, so verify them against current datasheets and foundry practice. [Unverified: current commercial catalogs]

(svg_diagram) of the digital-to-metal chain:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" role="img" aria-labelledby="waxTitle">
<title id="waxTitle">Wax Pattern Investment Casting Chain (svg_diagram)</title>
<rect x="0" y="0" width="800" height="330" fill="#f8f9fa" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Wax Pattern Investment Casting Chain (svg_diagram)</text>
<rect x="19" y="55" width="112" height="100" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="75" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">1. CAD</text>
<text x="75" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Scale for shell</text>
<text x="75" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">and metal</text>
<text x="75" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">shrinkage</text>
<rect x="149" y="55" width="112" height="100" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="205" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">2. Jet wax</text>
<text x="205" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Build wax and</text>
<text x="205" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">support wax,</text>
<text x="205" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">layer by layer</text>
<rect x="279" y="55" width="112" height="100" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="335" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">3. Finish</text>
<text x="335" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Planarize layers,</text>
<text x="335" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">remove support</text>
<text x="335" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">(melt or solvent)</text>
<rect x="409" y="55" width="112" height="100" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="465" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">4. Shell</text>
<text x="465" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Attach to sprue,</text>
<text x="465" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">dip and stucco or</text>
<text x="465" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">pour investment</text>
<rect x="539" y="55" width="112" height="100" rx="8" fill="#fef9c3" stroke="#854d0e" stroke-width="1.5" />
<text x="595" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">5. Dewax</text>
<text x="595" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Melt out wax,</text>
<text x="595" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">then burn out</text>
<text x="595" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">residue</text>
<rect x="669" y="55" width="112" height="100" rx="8" fill="#fce7f3" stroke="#9d174d" stroke-width="1.5" />
<text x="725" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">6. Cast</text>
<text x="725" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Pour metal,</text>
<text x="725" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">knock out shell,</text>
<text x="725" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">finish part</text>
<line x1="131" y1="105" x2="149" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#arrW)" />
<line x1="261" y1="105" x2="279" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#arrW)" />
<line x1="391" y1="105" x2="409" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#arrW)" />
<line x1="521" y1="105" x2="539" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#arrW)" />
<line x1="651" y1="105" x2="669" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#arrW)" />
<rect x="19" y="185" width="762" height="120" rx="8" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="400" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Where accuracy and quality are decided</text>
<text x="400" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Steps 1 to 3: pattern geometry, layer thickness, surface finish, support scars</text>
<text x="400" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Step 4: shell thickness and permeability, shell expansion</text>
<text x="400" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Step 5: heating rate versus wax expansion (shell cracking), residual ash</text>
<text x="400" y="294" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Step 6: metal solidification and cooling shrinkage</text>
</svg>

### Investment Casting Context

#### Process chain

| Stage | What happens | Why it matters for the pattern |
| --- | --- | --- |
| Pattern making | Wax pattern is jetted (or injected, milled, or printed by another route) | Sets geometry, surface texture, and wall design |
| Assembly | Patterns are attached to a wax sprue and runner system (a "tree" or "cluster") to feed metal | Pattern needs sprue attachment points and compatible wax for welding |
| Shell building | Industrial process: repeated dips in ceramic slurry plus sand "stucco", dried between coats. Jewelry and dental: pattern tree is placed in a flask and refractory investment slurry (gypsum- or phosphate-bonded) is poured around it | Shell must replicate the pattern surface and withstand dewax and pour |
| Dewax | Wax is melted out by steam autoclave, flash-fire furnace, or oven | Wax expands faster than the shell. Rapid surface melt avoids cracking |
| Burnout / firing | Shell heated to several hundred °C or more to remove residual organics and develop strength | Pattern residue (ash, carbon) causes inclusions and rough castings |
| Pouring | Metal poured into hot shell | Shell cavity dimensions govern casting dimensions |
| Knockout and finishing | Shell removed; gates cut; parts heat treated, machined, or polished | Pattern surface quality carries through to casting surface |

#### Requirements placed on any investment-casting pattern

1. **Dimensional accuracy** and repeatability at the scale of the part.
2. **Surface finish** good enough that shell replication reproduces it. Layer steps and support scars appear on the casting.
3. **Clean melt-out**: low residual ash, low viscosity when molten, and no residue that blocks shell pores.
4. **Compatibility with dewax**: controlled thermal expansion and sufficient flow to drain.
5. **Adequate green strength** to survive handling, assembly onto a sprue, and shell dipping without distortion.
6. **Compatibility with shell chemistry**: the pattern must not react with or contaminate the slurry or investment.

### Wax Jetting Technologies

| Attribute | Thermoplastic wax jetting with planarization | UV-curable wax-like jetting |
| --- | --- | --- |
| Ink | Wax blend, solid at room temperature, liquid in heated head | Hot-melt hybrid of wax and acrylate photopolymer |
| Solidification | Freezing on contact with the cooler substrate | Cooling plus UV cure |
| Layer control | Often a milling cutter flattens each layer to a defined thickness | UV roller or wiper and defined layer height |
| Support | Second wax, dissolved in solvent or melted out at lower temperature | Wax-like support melted out in oven, then cleaned |
| Strengths | Very fine layers and surface quality; clean melt-out; well suited to small, detailed parts such as jewelry | Faster volumetric build rates and batch loading; robust parts |
| Weaknesses | Slower; milling debris to handle; smaller build volume | Residual acrylate content requires validated burnout; ash performance is formulation-specific |

Commercial systems of both types exist (for example drop-on-demand wax systems with milled layers and multi-jet systems using wax-like cast materials). Specific models, materials, and specifications change, so confirm them with the vendor. [Unverified: current commercial catalogs]

### Jetting Physics

#### Printability number

For a fluid of density $\rho$, surface tension $\gamma$, and dynamic viscosity $\eta$, ejected at speed $v$ through a nozzle of diameter $d$, the **Reynolds number** (inertia versus viscous force), **Weber number** (inertia versus surface tension), and **Ohnesorge number** (viscous force versus the combination of inertia and surface tension) are:

$$Re = \frac{\rho v d}{\eta}, \qquad We = \frac{\rho v^{2} d}{\gamma}, \qquad Oh = \frac{\eta}{\sqrt{\gamma \rho d}}, \qquad Z = \frac{1}{Oh} = \frac{Re}{\sqrt{We}}$$

A commonly cited drop-on-demand printable window is about $1 < Z < 10$ (published bounds vary). Below it, viscous dissipation prevents clean ejection. Above it, long ligaments and satellite droplets form. Molten waxes, with viscosity of roughly 5 to 20 mPa·s at jetting temperature and surface tension of roughly 25 to 35 mN/m, fall inside this window for nozzles of tens of micrometers. [Inference: representative values; actual inks are proprietary]

#### Temperature dependence of viscosity

Wax viscosity falls steeply as it is heated. A simple two-parameter model (Andrade equation) is:

$$\eta(T) = A\,\exp\left(\frac{B}{T}\right)$$

where $T$ is absolute temperature and $A$, $B$ are fitted constants. Given measured viscosities $\eta_1$ and $\eta_2$ at $T_1$ and $T_2$:

$$B = \frac{\ln(\eta_1/\eta_2)}{1/T_1 - 1/T_2}$$

Because viscosity is so temperature sensitive, printhead temperature control within a degree or two keeps drop volume and speed stable. Operating the head hotter lowers viscosity but also increases wax vapor, oxidation, and thermal degradation over time [Inference: degradation rate depends on wax chemistry and residence time in the head].

#### Drop volume and addressable resolution

For a roughly spherical drop of diameter $d_{drop}$:

$$V_{drop} = \frac{\pi}{6}d_{drop}^{3}$$

The center-to-center pitch for a print resolution of $r$ dots per inch is $p = 25.4\ \text{mm}/r$, so 600 dpi gives about 42 µm. Drops landing on a molten or just-frozen surface spread, so the printed line width is larger than the nominal drop diameter.

#### Solidification of a deposited layer

Wax is a poor thermal conductor (thermal conductivity near 0.2 to 0.3 W/m·K), so solidification is controlled by heat conduction into the substrate and by latent heat of fusion. The **Stefan number** compares sensible heat to latent heat:

$$Ste = \frac{c_p\,\Delta T}{L_f}$$

where $c_p$ is specific heat, $\Delta T$ is the temperature difference driving cooling, and $L_f$ is the latent heat of fusion. For small Stefan numbers, the freezing time of a layer of thickness $h$ against a substrate held at $T_s$ below the wax melting temperature $T_m$ is estimated by a quasi-steady conduction balance:

$$t_f \approx \frac{\rho\,L_f\,h^{2}}{2\,k\,(T_m - T_s)}$$

where $k$ is thermal conductivity. This neglects superheat in the arriving drop and spreading, so it is an order-of-magnitude estimate. The result is typically a few milliseconds for a layer around 15 µm thick, which is why a layer can be jetted, frozen, and planarized in a continuous cycle.

#### Solidification shrinkage and planarization

Waxes contract appreciably as they cool and crystallize. The volumetric contraction from the molten jetting state to a solid at room temperature is on the order of ten percent for many paraffin and microcrystalline blends [Inference: value depends on blend and temperature range]. Two consequences follow:

- The solidified layer is thinner than the volume of wax deposited would suggest. Layer height from volume conservation is approximately $h \approx V_{drop}(1-\sigma_v)/(p_x p_y)$, where $\sigma_v$ is the volumetric shrinkage fraction and $p_x$, $p_y$ are the drop spacings. This ignores lateral constraint and spreading.
- Shrinkage is uneven because drops cool and freeze at different times. Surface relief builds up over many layers. **Planarization** (milling or wiping the layer to a fixed thickness) resets the surface each layer and prevents errors from accumulating.

#### Stair-stepping and surface roughness

Layer-wise construction produces a stair-step profile on inclined surfaces. For layer thickness $t$ and a surface inclined at angle $\theta$ from the vertical, the cusp height normal to the surface is:

$$c = t\sin\theta$$

and a triangle-wave approximation gives arithmetic mean roughness $R_a \approx c/4$. With $t = 15\ \mu\text{m}$ and $\theta = 30^\circ$, $c \approx 7.5\ \mu\text{m}$ and $R_a \approx 1.9\ \mu\text{m}$, before shell replication and surface finishing. Thin layers and planarization are what give jetted patterns smooth surfaces. Near-horizontal surfaces ($\theta \to 90^\circ$) show the largest steps.

### Materials

#### Pattern wax composition

| Component | Typical role | Notes |
| --- | --- | --- |
| Paraffin wax | Base; low viscosity when molten; sharp melting range | Brittle alone; low strength |
| Microcrystalline wax | Toughness, flexibility, adhesion; broader melting range | Higher viscosity |
| Natural waxes (carnauba, candelilla, beeswax) | Hardness, surface finish, melting point adjustment | Natural variability |
| Synthetic waxes and polymers (polyethylene wax, ethylene-vinyl acetate) | Strength, shrinkage and flow control | Raise viscosity and can raise ash if not designed for clean burnout |
| Resins (hydrocarbon, rosin esters) | Tack, strength, surface finish, filler wetting in injection waxes | Must burn out cleanly |
| Dyes | Visual contrast for inspection | Kept at very low loading |
| Photoinitiator and acrylate fraction (UV-curable systems only) | Cure and green strength | Residue must be validated in burnout |

**Ash content** (non-combustible residue after burnout) must be extremely low, typically well below 0.1 wt% for pattern waxes [Inference: foundry specifications vary]. Residual ash lodges in the shell cavity and produces surface defects and inclusions in the casting.

#### Representative property targets

| Property | Representative range | Why it matters |
| --- | --- | --- |
| Jetting temperature | about 70 to 100 °C | Sets viscosity at the nozzle |
| Viscosity at jetting temperature | about 5 to 20 mPa·s | Printable window for drop-on-demand heads |
| Surface tension (molten) | about 25 to 35 mN/m | Drop formation and wetting |
| Melting range of build wax | about 55 to 75 °C | Must remain rigid at workshop temperature and handling |
| Density (solid) | about 0.90 to 0.95 g/cm³ | Pattern mass and shell loading |
| Linear thermal expansion (solid) | about $1\times10^{-4}$ to $2\times10^{-4}$ per K | Drives shell cracking risk during dewax |
| Ash content | typically below about 0.05 wt% | Casting cleanliness |
| Melted wax viscosity at dewax temperature | low (a few mPa·s) | Drains quickly from shell |

These values are representative of hydrocarbon wax systems and vary by supplier and grade.

#### Support materials

The support ink serves three functions: (1) it holds overhangs and fills cavities during printing, (2) it keeps a flat, rigid surface for planarization, and (3) it must be fully removable without damaging the pattern. Two removal routes are used:

- **Melt-out**: support wax has a lower melting point than the build wax. Heating the pattern block in an oven just above the support melting point liquefies the support while the build wax stays rigid. A narrow thermal window requires good temperature control, and residual support film is removed by a rinse or cleaning bath.
- **Solvent dissolution**: the support is dissolved by a specific solvent that does not attack the build wax. This gives clean removal of delicate geometry but requires solvent handling, waste management, and drying.

Both routes are vendor specific. [Inference: details of support chemistry and removal conditions depend on the system]

### Pattern Design for Casting

#### Dewax and thermal expansion

Wax expands much more than the shell as it is heated. Consider a wax pattern with linear thermal expansion coefficient $\alpha_w$ inside a shell with coefficient $\alpha_s$ and a temperature rise $\Delta T$. The unrelieved linear strain mismatch is approximately:

$$\Delta\varepsilon \approx (\alpha_w - \alpha_s)\,\Delta T$$

On melting, wax expands further in volume (often by several to over ten percent). If the interior of the pattern expands before the surface has melted and drained, pressure is applied to the shell from within, which can crack it. This is why dewaxing must heat the pattern *surface* quickly:

- **Steam autoclave**: saturated steam at several bar melts the outer wax layer within seconds, creating a liquid film that relieves pressure and allows the rest to drain.
- **Flash-fire furnace**: the shell is placed in a very hot furnace so the wax surface melts and drains before the bulk expands.
- **Slow oven dewax** is used mainly for gypsum-bonded jewelry flasks, where shells are thick and tolerant. It requires careful ramp control.

#### Design rules

| Guideline | Rationale |
| --- | --- |
| Use hollow or lattice-infilled patterns for large solid volumes where permitted | Less wax to expand and melt; lower shell stress; less residue |
| Provide drain and vent holes in hollow sections (often a few millimeters or larger) | Lets molten wax and trapped gas escape and lets slurry or investment enter |
| Keep wall thickness at or above the vendor's stated minimum for handling | Very thin wax walls deform or break during assembly and shell dipping |
| Place sprue and gate attachments on non-critical surfaces | Gate scars remain on the casting and need finishing |
| Orient critical surfaces to avoid support contact and shallow-angle stair-steps | Support contact leaves scars; shallow slopes show the largest stair steps |
| Avoid sharp internal corners; add fillets where possible | Reduces stress concentration in the shell and the casting |
| Avoid deep narrow slots and blind holes that trap slurry or air | Poor shell coverage and inclusions |
| Add small ceramic-friendly vent paths for blind features | Trapped air prevents shell filling |
| Account for casting alloy fluidity when setting minimum feature size | Thin features may misrun regardless of print resolution |

Minimum feature sizes and thicknesses depend on the machine, wax, shell system, and alloy and should be validated with test patterns.

### Dimensional Accuracy and Compensation

The final cast dimension results from a chain of changes. Let the pattern length be $L_p$, the effective shell cavity expansion factor from burnout and pour temperature be $e_{shell}$ (a positive fractional expansion), and the metal's linear solidification and cooling shrinkage be $s_{metal}$ (a positive fraction). The cast length is approximately:

$$L_{cast} = L_p\,(1 + e_{shell})\,(1 - s_{metal})$$

To obtain a target length $L_0$, the pattern must be printed at:

$$L_p = \frac{L_0}{(1 + e_{shell})(1 - s_{metal})}, \qquad k = \frac{L_p}{L_0} = \frac{1}{(1 + e_{shell})(1 - s_{metal})}$$

The factor $k$ is the **pattern scale factor** applied to the CAD model, usually per axis. The jetted pattern itself has a small scale error, which is included by calibrating the complete chain on a test artifact cast in the actual alloy and shell system.

**Example**

For $e_{shell} = 0.4\%$ and $s_{metal} = 2.1\%$ (representative of a foundry steel or bronze case; actual values depend on alloy and shell):

$$k = \frac{1}{1.004 \times 0.979} = 1.0174$$

A 25.00 mm nominal dimension is printed as $25.00 \times 1.0174 = 25.435\ \text{mm}$.

Independent error sources combine approximately as a root-sum-square (RSS):

$$\sigma_{total} = \sqrt{\sigma_{pattern}^{2} + \sigma_{shell}^{2} + \sigma_{metal}^{2}}$$

For $\sigma_{pattern} = 0.02\ \text{mm}$, $\sigma_{shell} = 0.05\ \text{mm}$, and $\sigma_{metal} = 0.04\ \text{mm}$ the combined scatter is about 0.067 mm. Printing the pattern more accurately has little effect on the final tolerance once the shell and metal terms dominate. Compensation removes systematic bias but not scatter, so process control (consistent shell recipe, dewax cycle, pour temperature) is what reduces variation.

Feature-dependent offsets are also needed: shell and metal behavior differ at thin sections, holes, and large flat areas, so compensation can include per-axis scale and local offsets derived from calibration casts. [Inference: the magnitude depends on alloy and process]

### Worked Example: Screening Calculations

**Example**

The script below calculates the printability number, drop volume, freezing time, dewax strain mismatch, pattern scale factor, error budget, and ash allowance for an illustrative wax and pattern. Property values are representative round numbers and must be replaced by measured data.

```python
import math

# 1. Printability of molten wax at jetting temperature
rho, gamma, eta = 780.0, 0.028, 9.0e-3      # kg/m3, N/m, Pa s
d, v = 40e-6, 6.0                            # nozzle diameter (m), drop speed (m/s)
re = rho * v * d / eta
we = rho * v**2 * d / gamma
oh = eta / math.sqrt(gamma * rho * d)
z = 1 / oh
print(f"Re = {re:.1f}, We = {we:.1f}, Oh = {oh:.3f}, Z = {z:.2f}")

# 2. Drop volume, mass, and number of drops for a pattern
vol_drop = math.pi / 6 * d**3
mass_drop = rho * vol_drop
part_cm3 = 12.0
n_drops = part_cm3 * 1e-6 / vol_drop
print(f"Drop volume = {vol_drop*1e15:.1f} pL, mass = {mass_drop*1e12:.1f} ng, "
      f"drops for {part_cm3:.0f} cm3 = {n_drops:.3e}")

# 3. Quasi-steady freezing time of one 15 um layer
k_w, latent = 0.25, 2.0e5                    # W/m K, J/kg
h, t_melt, t_sub = 15e-6, 65.0, 35.0         # m, C, C
t_f = rho * latent * h**2 / (2 * k_w * (t_melt - t_sub))
print(f"Freezing time of a 15 um layer: {t_f*1e3:.2f} ms")

# 4. Wax-versus-shell thermal strain mismatch during heating
alpha_w, alpha_s, dT = 1.5e-4, 5e-6, 45.0
strain = (alpha_w - alpha_s) * dT
print(f"Wax-shell mismatch strain over {dT:.0f} K: {strain*100:.2f} %")

# 5. Pattern scale factor and error budget
e_shell, s_metal, nominal = 0.004, 0.021, 25.00
k_scale = 1 / ((1 + e_shell) * (1 - s_metal))
print(f"Pattern scale factor = {k_scale:.5f}; pattern length for "
      f"{nominal:.2f} mm = {nominal*k_scale:.3f} mm")
rss = math.sqrt(0.02**2 + 0.05**2 + 0.04**2)
print(f"RSS error budget = {rss:.3f} mm")

# 6. Pattern mass and maximum ash allowance
density_solid = 0.93                         # g/cm3
mass_g = part_cm3 * density_solid
ash_mg = mass_g * 0.0005 * 1000              # 0.05 wt% limit
print(f"Pattern mass = {mass_g:.2f} g; ash at 0.05 wt% = {ash_mg:.2f} mg")
```

**Output**

```text
Re = 20.8, We = 40.1, Oh = 0.304, Z = 3.28
Drop volume = 33.5 pL, mass = 26.1 ng, drops for 12 cm3 = 3.581e+08
Freezing time of a 15 um layer: 2.34 ms
Wax-shell mismatch strain over 45 K: 0.65 %
Pattern scale factor = 1.01738; pattern length for 25.00 mm = 25.435 mm
RSS error budget = 0.067 mm
Pattern mass = 11.16 g; ash at 0.05 wt% = 5.58 mg
```

**Interpretation**

- The ink sits inside the drop-on-demand window ($Z \approx 3.3$), consistent with stable jetting without long ligaments or satellites.
- A 12 cm³ pattern requires several hundred million drops (build and support wax combined would be somewhat higher), so a printhead with many nozzles at kilohertz firing rates is essential for acceptable build time.
- Freezing in a few milliseconds shows that layers solidify quickly relative to the machine's layer cycle, which supports rapid deposition and planarization. The estimate neglects spreading and superheat.
- The 0.65 percent mismatch strain greatly exceeds the strain a ceramic shell can usually tolerate (a small fraction of one percent) [Inference: shell fracture strain depends on its composition and thickness]. This quantifies why rapid surface melting, vent paths, and hollow or lattice-infilled patterns are used.
- The 1.7 percent scale-up is a bias correction. The 0.067 mm RSS error shows the shell and metal steps dominate the tolerance budget.
- The ash allowance is only a few milligrams for a pattern of this size, which illustrates why burnout residue from additives and photopolymer components must be controlled.

### End-to-End Workflow

```mermaid
flowchart TD
    A["Define part, alloy,<br/>tolerance and quantity"] --> B["Design pattern geometry<br/>drain holes, gating, fillets"]
    B --> C["Apply scale factor and<br/>feature offsets from calibration"]
    C --> D["Orient and nest patterns<br/>minimize support contact"]
    D --> E["Jet build wax and<br/>support wax"]
    E --> F["Planarize layers<br/>or UV cure"]
    F --> G["Remove support<br/>melt-out or solvent"]
    G --> H{"Inspect pattern:<br/>dimensions and surface OK?"}
    H -- "No" --> C
    H -- "Yes" --> I["Attach to sprue,<br/>assemble tree"]
    I --> J["Build shell or<br/>pour investment"]
    J --> K["Dewax: autoclave,<br/>flash-fire or oven"]
    K --> L{"Shell cracked<br/>or blocked?"}
    L -- "Yes" --> M["Revise infill, vents,<br/>or dewax cycle"]
    M --> B
    L -- "No" --> N["Burnout and preheat"]
    N --> O["Pour metal<br/>and knock out"]
    O --> P["Finish, inspect<br/>and measure"]
    P --> Q{"Within tolerance?"}
    Q -- "No" --> C
    Q -- "Yes" --> R["Release process with<br/>documented parameters"]
```

### Comparison with Other Pattern Routes

| Route | Tooling | Strengths | Limitations |
| --- | --- | --- | --- |
| Wax jetting | None | Fine detail, smooth surface, complex internal geometry, fast changes between designs | Higher cost per pattern at high volume; limited build size on some systems; wax strength limits thin features |
| Injection molded wax | Machined or cast die | Lowest cost per pattern at high volume; excellent repeatability | Die cost and lead time; geometry limited by die parting and cores |
| Machined (milled) wax | None | Good surface; dimensionally stable blocks | Material waste; undercuts and internal features difficult |
| Vat photopolymerization burnout resins | None | Strong, accurate patterns; wide availability of printers | Expands on heating and can crack shells unless lattice-infilled; ash and residue require burnout validation |
| Powder bed fusion of wax or polystyrene patterns | None | Complex geometry with self-supporting powder | Rougher surface; porous patterns can require sealing |
| Extrusion of wax or burnout filaments | None | Low-cost equipment | Coarse layers and rough surfaces |

For a given part, the choice depends on quantity, size, feature scale, surface requirements, and foundry experience.

### Quality Control and Characterization

| Property | Method |
| --- | --- |
| Ink viscosity, surface tension, melting range | Rheometer, tensiometer, differential scanning calorimetry (DSC) |
| Drop speed, volume, satellites | Stroboscopic or high-speed imaging |
| Pattern dimensions | Coordinate measuring machine (CMM) or optical/structured-light scanning, with temperature control because wax expands noticeably with temperature |
| Surface finish | Contact or optical profilometry |
| Thermal expansion | Thermomechanical analysis (TMA) or dilatometry |
| Residual ash | Burnout in a furnace followed by weighing (thermogravimetric analysis) |
| Wax flow and melt-out | Dewax trials with shell samples |
| Shell integrity after dewax | Visual and dye-penetrant inspection; leak testing |
| Cast part dimensions | CMM comparison with the nominal CAD |
| Casting defects | Visual inspection, radiography, metallography |

Measure patterns at a controlled, recorded temperature, since wax dimensions shift measurably with a few degrees of change.

### Troubleshooting

| Symptom | Likely cause | Possible adjustment |
| --- | --- | --- |
| Missing or misdirected drops | Clogged or degraded nozzles; wax oxidation in the head | Purge or replace head; check wax age and head temperature |
| Wavy or rough walls | Drop spreading variation; delayed planarization | Tune head temperature and layer thickness; verify cutter condition (milled systems) |
| Layer lines visible on inclined surfaces | Stair-stepping | Reduce layer thickness; re-orient the part |
| Pattern distortion or warping | Differential shrinkage on cooling; uneven mass | Adjust cooling, add support, redesign thick sections |
| Support residue or film on surface | Incomplete removal | Extend solvent or oven cycle within the validated window; improve cleaning step |
| Pattern softening or sagging during support melt-out | Support and build wax melting ranges too close | Tighten oven temperature control; confirm material pairing |
| Shell cracking during dewax | Wax expansion before surface melt | Faster surface heating, hollow or lattice pattern, add vents, thicker or more compliant shell |
| Ceramic or gypsum shell not filling features | Trapped air; surface tension | Add vent paths, adjust slurry, apply vacuum |
| Inclusions or rough casting surface | Residual ash; shell erosion | Check wax ash content; extend burnout; review shell binder |
| Castings consistently undersized or oversized | Incorrect scale factor | Recalibrate with a test casting in the production alloy and shell recipe |
| Casting dimensions vary between runs | Variation in shell, dewax cycle, or pour temperature | Standardize the process; use statistical process control on a reference artifact |

**Note:** corrective effectiveness varies with the machine, wax, shell system, and alloy, and behavior may vary between installations.

### Safety and Handling

- **Hot wax** and heated printheads cause burns. Molten wax can ignite at high temperature. Use temperature limits and keep ignition sources away.
- **Wax fumes** from heated wax and from burnout can be irritating. Provide ventilation and extraction as specified in the safety data sheet.
- **Solvents** used to dissolve support wax may be flammable or hazardous. Use appropriate storage, ventilation, protective equipment, and waste disposal.
- **UV-curable wax-like inks** contain acrylates, which are skin and eye irritants and sensitizers. Avoid skin contact and follow glove and eye-protection guidance.
- **Steam autoclaves** operate at pressure and high temperature. Follow pressure-vessel procedures and regular inspection requirements.
- **Burnout furnaces and molten metal** present high-temperature and splash hazards. Use shielding, protective clothing, and moisture control. Water in contact with molten metal can cause violent steam eruptions.
- **Silica-containing shell materials** (stucco, investment powders) generate respirable crystalline silica dust when mixed, handled, or knocked out. Use dust control and respiratory protection.
- **Dispose** of used wax, solvents, and shell debris according to local regulations.

**Conclusion**

Wax jetting provides tool-less investment-casting patterns with fine layers, smooth surfaces, and geometry that injection dies cannot make. The physics at the printhead (printability window, viscosity-temperature behavior, rapid freezing, solidification shrinkage, and planarization) determine how accurately and quickly the pattern is built. The quality of the final casting, however, depends equally on downstream steps. Wax expands far more than the shell, so dewax rate and pattern design (hollow or lattice interiors, vents, wall thickness) prevent cracking. Residual ash must be negligible. Dimensional accuracy is set by a chain of scale factors from pattern to shell to metal, which is calibrated on test castings in the actual alloy and shell recipe. Compensation corrects bias only, so process control of the shell, dewax, and pour sets the scatter.

**Related Topics**

- Investment casting shell systems: colloidal silica, ethyl silicate, and gypsum-bonded investments
- Dewax methods: steam autoclave, flash-fire, and controlled oven cycles
- Burnout kinetics and ash control for pattern waxes and UV-curable melt-out materials
- Drop-on-demand printhead physics and drive-waveform design
- Phase-change inks: crystallization, shrinkage, and thermal management
- Lattice and hollow pattern design for shell-safe dewaxing
- Casting alloy shrinkage and shell-metal interaction for dimensional compensation
- Support material chemistry and removal strategies for jetted patterns
- Statistical process control and measurement of cast-part dimensional accuracy
- Pattern route selection: jetted wax, burnout resins, injection wax, and machined wax