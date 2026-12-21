## Elastomeric and Dual Cure Resins


### Scope and Definitions

Vat photopolymerization (VPP, as defined in ISO/ASTM 52900) builds parts by selectively curing a liquid photopolymer with light. The common implementations are SLA (laser), DLP (projector) and LCD/MSLA (masked LCD panel). This topic covers two related resin families that extend VPP beyond rigid, brittle acrylates:

| Family | Defining idea | Typical outcome |
| --- | --- | --- |
| Elastomeric resins | Low-glass-transition-temperature (low-$T_g$), lightly crosslinked networks that stretch and recover | Rubber-like parts, from soft gels to firm, tough elastomers |
| Dual cure resins | Two sequential curing mechanisms: light forms the shape, a second trigger (heat, moisture, a catalyst or a second chemistry) completes the network | Higher toughness, better isotropy and engineering-grade chemistries such as polyurethane, epoxy, cyanate ester and silicone |

The families overlap. Many production-grade elastomeric resins are dual cure systems, and many dual cure systems are not elastomeric. Some of the rigid and high-temperature dual cure families are included here because they share the same mechanism.

**Key Points**

- Elastomeric behavior comes from network architecture (a flexible soft segment, a low crosslink density, and a $T_g$ well below use temperature).
- Soft, weakly crosslinked green parts are mechanically fragile during printing, so peel forces, supports and orientation matter more than for rigid resins.
- Dual cure separates shape formation (stage 1, light) from property development (stage 2, thermal or other), which allows chemistries that light alone cannot cure.
- Final properties depend on the whole process chain (exposure, wash, support during bake, bake schedule and storage). Datasheet values apply only to the stated workflow.

### Photopolymerization Refresher

Most VPP resins cure by free-radical chain-growth polymerization of acrylate or methacrylate groups, started by a photoinitiator that absorbs at the printer wavelength (typically 365-405 nm). Two relationships matter for soft and dual cure materials.

**Working curve (Jacobs).** Cure depth $C_d$ grows with the logarithm of radiant exposure $H$:

$$C_d = D_p \ln\left(\frac{H}{H_c}\right)$$

Here $D_p$ is the penetration depth and $H_c$ is the critical exposure for gelation. Radiant exposure is $H = I\,t$ (irradiance times time). Adhesion between layers requires $C_d$ to exceed the layer thickness. Overexposure widens small features through light scattering and over-cures the part, which reduces elongation in soft networks.

**Oxygen inhibition.** Dissolved oxygen scavenges radicals and slows or prevents cure at oxygen-exposed surfaces. This leaves tacky surfaces on soft acrylates after printing. Continuous liquid interface production (CLIP) uses this effect deliberately, as described below.

**Vitrification versus rubbery cure.** Rigid acrylate networks vitrify during cure, which freezes the remaining double bonds and caps conversion. Elastomeric networks stay rubbery, so conversion can continue to be high, but the green part is soft and low in modulus.

### Elastomer Fundamentals

#### Rubber Elasticity

An ideal elastomer is a network of flexible chains joined by crosslinks. Stretching reduces chain entropy, and the network recovers when the load is removed. In classical rubber elasticity (affine network model), the shear modulus is:

$$G = \nu_c R T = \frac{\rho R T}{M_c}$$

where $\nu_c$ is the crosslink density (mol/m³), $R$ is the gas constant, $T$ is absolute temperature, $\rho$ is density and $M_c$ is the average molar mass between crosslinks. For a nearly incompressible rubber (Poisson's ratio close to 0.5), Young's modulus is approximately:

$$E \approx 3G$$

**Example**

A resin network with $\rho = 1100\ \mathrm{kg/m^3}$ and $M_c = 5\ \mathrm{kg/mol}$ at $T = 298\ \mathrm{K}$:

$$G = \frac{1100 \times 8.314 \times 298}{5} \approx 5.45\times10^{5}\ \mathrm{Pa} \approx 0.55\ \mathrm{MPa}$$



$$E \approx 3G \approx 1.6\ \mathrm{MPa}$$

This lands in the range of a soft rubber. Halving $M_c$ (doubling the crosslink density) doubles $G$. The model ignores entanglements, chain defects, hard-segment domains and fillers, so it gives order-of-magnitude guidance rather than a prediction.

#### Hardness and Modulus

Durometer hardness is the most common datasheet specification for elastomers. The Shore A scale covers soft to firm rubbers, Shore 00 covers very soft gels, and Shore D covers hard plastics. Approximate everyday references: a rubber band is about 40A, a pencil eraser around 50A, and a shoe heel around 80A. Hardness is not a stand-alone design property, because it combines modulus, thickness and indentation effects.

Gent's empirical relation converts Shore A hardness $S$ to Young's modulus in MPa:

$$E = \frac{0.0981\,(56 + 7.62336\,S)}{0.137505\,(254 - 2.54\,S)}$$

The relation is an empirical fit for standard rubber, and its reliability is lowest at very high $S$ because the denominator approaches zero [Inference: based on the functional form].

**Example**

```python
def gent_modulus_mpa(shore_a):
    return 0.0981 * (56 + 7.62336 * shore_a) / (0.137505 * (254 - 2.54 * shore_a))

for s in (30, 50, 70):
    print(f"Shore A {s}: E = {gent_modulus_mpa(s):.2f} MPa")
```

**Output**

```text
Shore A 30: E = 1.14 MPa
Shore A 50: E = 2.46 MPa
Shore A 70: E = 5.52 MPa
```

Printed parts show anisotropy, surface skins and incomplete cure gradients, so measured moduli can deviate from this conversion.

#### Hyperelastic Behavior

Rubber-like materials undergo large strains and are modeled as hyperelastic. The simplest model is neo-Hookean, with strain energy density:

$$W = \frac{G}{2}\left(I_1 - 3\right)$$

where $I_1$ is the first invariant of the left Cauchy-Green deformation tensor. For uniaxial extension with stretch $\lambda = L/L_0$, the nominal (engineering) stress is:

$$\sigma_n = G\left(\lambda - \frac{1}{\lambda^{2}}\right)$$

and the true (Cauchy) stress is $\sigma_t = \lambda\,\sigma_n$.

**Example**

```python
G = 0.5  # shear modulus, MPa
print("stretch  nominal(MPa)  true(MPa)")
for lam in (1.0, 1.5, 2.0, 3.0):
    nominal = G * (lam - 1.0 / lam**2)
    true = lam * nominal
    print(f"{lam:7.1f}  {nominal:12.3f}  {true:9.3f}")
```

**Output**

```text
stretch  nominal(MPa)  true(MPa)
    1.0         0.000      0.000
    1.5         0.528      0.792
    2.0         0.875      1.750
    3.0         1.444      4.333
```

The neo-Hookean model is accurate only at moderate strains. Finite element analysis of printed elastomers usually requires Mooney-Rivlin or Ogden models fitted to uniaxial, equibiaxial and planar-shear data. Real printed elastomers also show the Mullins effect (softening after the first loading cycle), hysteresis and rate dependence, so test specimens should be preconditioned for data intended for simulation.

#### Key Properties and Test Methods

| Property | Common methods | What it tells you |
| --- | --- | --- |
| Hardness | ASTM D2240, ISO 48-4, ISO 868 | Surface indentation resistance; sample thickness (about 6 mm in ASTM D2240) and dwell time affect results |
| Tensile strength, elongation, modulus | ASTM D412, ISO 37 (ASTM D1708 for micro-specimens) | Stress-strain curve and ultimate failure |
| Tear strength | ASTM D624, ISO 34-1 | Resistance to crack growth, critical for snap-fits, gaskets and thin walls |
| Compression set | ASTM D395, ISO 815-1 | Permanent deformation after sustained compression, critical for seals |
| Rebound resilience | ASTM D2632, ISO 4662 | Energy return versus damping |
| Dynamic properties | DMA (storage modulus $E'$, loss modulus $E''$, $\tan\delta$) | $T_g$, damping and rubbery plateau |
| Fatigue and abrasion | Cyclic tension or compression, ASTM D5963 | Durability in service |
| Swelling and chemical resistance | ASTM D471 | Behavior in oils, solvents and fluids |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 370" width="640" height="370" role="img" aria-labelledby="ssTitle">
<title id="ssTitle">Illustrative Elastomer Stress-Strain Curves (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Illustrative Elastomer Stress-Strain Curves (svg_diagram)</text>
<line x1="70" y1="40" x2="600" y2="40" stroke="currentColor" stroke-opacity="0.15" />
<line x1="70" y1="100" x2="600" y2="100" stroke="currentColor" stroke-opacity="0.15" />
<line x1="70" y1="160" x2="600" y2="160" stroke="currentColor" stroke-opacity="0.15" />
<line x1="70" y1="220" x2="600" y2="220" stroke="currentColor" stroke-opacity="0.15" />
<line x1="70" y1="280" x2="600" y2="280" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="40" x2="70" y2="280" stroke="currentColor" stroke-width="1.5" />
<text x="62" y="284" text-anchor="end" font-size="11" fill="currentColor">0</text>
<text x="62" y="224" text-anchor="end" font-size="11" fill="currentColor">2.5</text>
<text x="62" y="164" text-anchor="end" font-size="11" fill="currentColor">5</text>
<text x="62" y="104" text-anchor="end" font-size="11" fill="currentColor">7.5</text>
<text x="62" y="44" text-anchor="end" font-size="11" fill="currentColor">10</text>
<text x="70" y="298" text-anchor="middle" font-size="11" fill="currentColor">0</text>
<text x="202" y="298" text-anchor="middle" font-size="11" fill="currentColor">100</text>
<text x="335" y="298" text-anchor="middle" font-size="11" fill="currentColor">200</text>
<text x="467" y="298" text-anchor="middle" font-size="11" fill="currentColor">300</text>
<text x="600" y="298" text-anchor="middle" font-size="11" fill="currentColor">400</text>
<text x="335" y="318" text-anchor="middle" font-size="12" fill="currentColor">Engineering strain (%)</text>
<text transform="rotate(-90 20 160)" x="20" y="160" text-anchor="middle" font-size="12" fill="currentColor">Engineering stress (MPa)</text>
<polyline points="70,280 136,265.6 202.5,253.6 335,234.4 467.5,208" fill="none" stroke="#5b8def" stroke-width="3" />
<polyline points="70,280 103,256 136,236.8 202.5,203.2 268.75,160" fill="none" stroke="#d9534f" stroke-width="3" />
<polyline points="70,280 136,244 202.5,217.6 335,179.2 467.5,136 533.75,64" fill="none" stroke="#2e9e5b" stroke-width="3" />
<text x="478" y="204" font-size="11" fill="#5b8def">A: soft silicone-like, single cure</text>
<text x="278" y="156" font-size="11" fill="#d9534f">B: urethane acrylate elastomer, single cure</text>
<text x="400" y="58" font-size="11" fill="#2e9e5b">C: dual cure polyurethane</text>
<text x="335" y="352" text-anchor="middle" font-size="11" fill="currentColor">Schematic shapes only, not measured data</text>
</svg>

### Elastomeric Resin Chemistry

#### Formulation Components

| Component | Typical examples | Function and trade-offs |
| --- | --- | --- |
| Acrylated or methacrylated urethane oligomers | Aliphatic urethane acrylates with polyether, polyester, polycarbonate or polybutadiene soft segments | Provide the elastic backbone; molecular weight between reactive groups sets crosslink density; high-molecular-weight oligomers are viscous |
| Low-$T_g$ monofunctional diluents | 2-ethylhexyl acrylate, lauryl acrylate, isodecyl acrylate | Reduce viscosity and soften the network; raise residual monomer and extractables concerns |
| Higher-$T_g$ diluents | Isobornyl acrylate (IBOA), acryloyl morpholine | Raise strength and hardness; trade off elongation |
| Multifunctional crosslinkers | Di- and tri-acrylates | Increase modulus and hardness; make the network more brittle and reduce tear strength when overused |
| Photoinitiators | Phosphine oxides (TPO, BAPO), alpha-hydroxy ketones | Generate radicals at 365-405 nm; some phosphine oxides carry regulatory scrutiny |
| Light blockers and dyes | Benzotriazoles, organic dyes | Limit light scattering and bleed, improve fine feature resolution |
| Additives | Defoamers, stabilizers, thermal inhibitors | Shelf life and process stability |
| Fillers (uncommon) | Silica nanoparticles | Improve tear strength and stiffness; raise viscosity and sedimentation |

#### Soft Segment Selection

| Soft segment | Strengths | Weaknesses |
| --- | --- | --- |
| Polyether (for example PTMEG-based) | Good hydrolysis resistance, low-temperature flexibility | Lower oxidative and UV stability than some alternatives [Inference: general polyether behavior] |
| Polyester | Good strength and abrasion resistance | Susceptible to hydrolysis in warm, humid or aqueous service |
| Polycarbonate | Balanced strength, hydrolytic and thermal stability | Higher viscosity and cost |
| Polybutadiene | Low water uptake, good electrical properties | Poor oxidative and UV stability unless hydrogenated |
| Polydimethylsiloxane (PDMS) | Wide temperature range, biocompatibility history, gas permeability, low surface energy | Low tear strength unless reinforced, difficult to formulate for light cure, platinum-cure variants can be poisoned by contaminants |

#### Network Architectures

- **Chain-growth acrylate networks:** radical polymerization of acrylate groups forms heterogeneous networks with dense crosslink clusters, which limits toughness and uniformity. This is the most common single-cure approach.
- **Thiol-ene networks:** step-growth radical reaction between thiols and alkenes gives more homogeneous networks, delayed gelation, lower shrinkage stress and less oxygen sensitivity. Trade-offs are odor, lower shelf life and possible yellowing.
- **Silicone-based photopolymers:** methacrylate-functional or thiol-ene silicones, or hybrid systems, enable UV-cured silicones. Pure addition-cure silicones are usually thermally cured and therefore appear among dual cure systems rather than single-cure ones.
- **Interpenetrating networks (IPN):** two independent networks (for example acrylate and polyurethane) are formed in the same part. They are the basis for most dual cure elastomers.

#### Viscosity and Thermal Management

High-molecular-weight oligomers are viscous. Diluting them with monomers lowers viscosity but weakens the elastic network and increases extractables. Alternatives are:

- **Heated vats:** resin viscosity drops rapidly with temperature (roughly exponential), and several industrial platforms operate at elevated vat temperatures. Heated processes are often called hot lithography when run at temperatures well above room temperature.
- **Reduced layer-to-layer speed:** slow recoating and rest times allow viscous resin to refill.
- **Mixing and degassing:** soft and filled resins often need mixing before use, and bubbles in viscous resin cause voids.

#### Typical Property Ranges

| Category | Shore hardness | Elongation at break | Tensile strength | Notes |
| --- | --- | --- | --- | --- |
| Soft single-cure elastomeric acrylate | About 30A-60A | About 100-300% | About 1-5 MPa | Often tacky; limited tear strength |
| Firm single-cure flexible resin | About 70A-90A | About 80-200% | About 4-10 MPa | Higher modulus, lower elongation |
| Dual cure polyurethane (flexible and elastomeric grades) | About 40A-90A | About 100-400% | About 5-30 MPa | Better tear and fatigue resistance |
| Silicone-based (photocurable or dual cure) | About 20A-60A | About 200-500% | About 1-8 MPa | Low surface energy; temperature stable |

These ranges are order-of-magnitude orientation only. Datasheet values depend on specimen geometry, orientation, post-processing and test speed, and may differ between vendors and lots.

### Printing Elastomers in VPP

#### Peel Mechanics

In bottom-up SLA, DLP and MSLA, each layer cured against a transparent film must be separated (peeled) from it. Peel force grows with cross-sectional area, peel speed and resin viscosity. A soft green part has a low modulus, so peel forces distort it or tear it from the build plate.

**Example**

A simple uniform-stress estimate (real peel stress concentrates at the edges and propagates as a crack front):

$$\sigma = \frac{F}{A} = \frac{10\ \mathrm{N}}{4\times10^{-4}\ \mathrm{m^2}} = 25\ \mathrm{kPa}$$

If the green layer stack has a modulus near $E_g = 0.3\ \mathrm{MPa}$, the strain is:

$$\epsilon = \frac{\sigma}{E_g} = \frac{25\times10^{3}}{0.3\times10^{6}} \approx 0.083$$

That is about 8% strain from a single separation event, enough to distort fine features [Inference: illustrative numbers; actual peel forces depend on film, resin, speed and geometry]. Corrective measures include slower and longer lift, tilt or sliding separation, lower-adhesion films, increased cure of the base and early layers, and reducing the cross-sectional area per layer by orientation.

CLIP removes the peel step altogether by holding an oxygen-inhibited dead zone of uncured resin, typically tens of micrometers thick, between the window and the part. Light-driven radical formation is suppressed there, so the part never bonds to the window and builds continuously. The dead zone thickness falls as irradiance increases.

#### Process Parameters

| Parameter | Elastomer-specific guidance |
| --- | --- |
| Layer thickness | Commonly 50-100 µm; thicker layers can improve peel robustness but reduce resolution |
| Exposure | Enough to exceed the layer thickness in cure depth; excess exposure widens thin features and lowers elongation |
| Base layers | Extra exposure and a roughened build plate help soft parts stay attached |
| Lift and retract | Slower and longer than for rigid resins |
| Vat temperature | Warm to the datasheet temperature to reduce viscosity and improve cure consistency |
| Supports | Larger contact tips than for rigid parts, placed on non-functional surfaces; soft supports tear instead of snapping |
| Orientation | Tilt the part so each layer has a small cross-section; align the most loaded direction with layer planes where possible |
| Minimum features | Walls thinner than about 0.5-1 mm often print unreliably or sag [verify against the manufacturer's stated limits] |

#### Lattice and Structural Design

Elastomer lattices tune stiffness by geometry. The Gibson-Ashby scaling for cellular solids gives:

$$\frac{E^{*}}{E_s} \approx C\left(\frac{\rho^{*}}{\rho_s}\right)^{n}$$

where $E^*$ and $\rho^*$ are the lattice's effective modulus and density, $E_s$ and $\rho_s$ are the solid material's, $C$ is close to 1, $n \approx 1$ for stretch-dominated lattices and $n \approx 2$ for bending-dominated lattices.

**Example**

For a bending-dominated lattice ($n = 2$) with a relative density of 0.25 printed in a material with $E_s = 2\ \mathrm{MPa}$:

$$E^{*} \approx 2 \times 0.25^{2} = 0.125\ \mathrm{MPa}$$

Actual printed lattices fall below the ideal because of strut defects, node effects and loading nonlinearity [Inference]. Lattice and gyroid geometries are widely used for cushioning, midsoles, helmet liners, grips and vibration isolators, because density can be graded in space to give zones of different stiffness from one resin.

### Dual Cure Resins

#### Concept and Terminology

| Term | Meaning |
| --- | --- |
| Dual cure (sequential) | A second, chemically distinct curing step follows light exposure and is needed to reach final properties |
| Hybrid cure | Two chemistries cure simultaneously under the same light, such as free-radical acrylate plus cationic epoxy |
| Post-cure (single-chemistry) | Additional light or heat further cures the same acrylate network; this is not dual cure by itself |
| Dual-wavelength | Two light colors trigger different reactions or inhibit each other during printing |

#### Why Dual Cure

- **Engineering chemistries:** polyurethane, epoxy, cyanate ester and silicone networks can be incorporated, even though they do not photopolymerize by themselves.
- **Isotropy:** the second-stage reaction can span layer interfaces, so parts show less layer-direction anisotropy than single-cure parts (commonly reported, though magnitude varies by system).
- **Toughness and fatigue resistance:** an interpenetrating network pairs a stiff photocured scaffold with a tough second network.
- **Thermal and chemical resistance:** thermal second stages can reach higher conversion and higher $T_g$.
- **Lower residual monomer:** the second stage consumes or immobilizes reactive species that single-cure post-cure leaves unreacted [Inference: varies by formulation].
- **Green strength decoupling:** stage 1 only needs to build a self-supporting shape, not final properties.

#### Chemistry Families

| Second-stage chemistry | Trigger | Resulting network | Typical features |
| --- | --- | --- | --- |
| Blocked isocyanate with polyol or amine extenders | Heat (deblocking, roughly 100-150 °C [verify per product]) | Polyurethane and polyurea interpenetrating network | Elastomeric to rigid grades; high toughness |
| Epoxy with amine or anhydride | Heat | Epoxy-amine network | High strength, high $T_g$, chemical resistance |
| Cyanate ester | High-temperature heat | Triazine network | Very high $T_g$ and thermal stability |
| Addition-cure silicone (platinum-catalyzed) | Heat | Silicone elastomer | Wide temperature range, low surface energy |
| Moisture cure (isocyanate or alkoxysilane) | Ambient humidity | Urea or siloxane network | No oven; slow, thickness-dependent, shadow-area cure |
| Anaerobic or redox cure | Oxygen exclusion or mixed catalysts | Radical network | Cures in regions shadowed from light |
| Thermal radical (peroxide or azo initiator) | Heat | Additional acrylate network | Completes conversion in shadow regions and thick sections |

#### Blocked-Isocyanate Polyurethane Mechanism

The best-documented commercial dual cure approach uses prepolymers whose isocyanate groups are blocked (temporarily deactivated). Patent and journal literature describes reactive blocking agents such as tert-butylaminoethyl methacrylate that carry a polymerizable group, so the blocked prepolymer can participate in the light-cured network [verify against the specific product's documentation]. In outline:

```text
Stage 1 (light):   methacrylate groups polymerize -> green part (soft, shaped)
                   polyurethane precursors stay unreacted inside the network

Stage 2 (heat):    blocked isocyanate  ->  free isocyanate (-N=C=O) + blocking agent
                   -N=C=O + HO-R'  ->  urethane  (-NH-CO-O-)
                   -N=C=O + H2N-R' ->  urea      (-NH-CO-NH-)
```

The result is an interpenetrating or partially grafted network of polyacrylate and polyurethane/polyurea. The exact topology varies by formulation [Inference]. Examples of commercial dual cure families include Carbon's rigid, flexible and elastomeric polyurethanes (RPU, FPU, EPU), silicone urethane (SIL), urethane methacrylate (UMA), epoxy (EPX) and cyanate ester (CE) materials. Product names and properties change over time, so verify against current datasheets.

#### Second-Stage Kinetics and Bake Design

Thermal reactions follow Arrhenius behavior:

$$k = A\exp\left(-\frac{E_a}{RT}\right)$$

For a first-order process, conversion evolves as $\alpha(t) = 1 - e^{-kt}$, so the time to reach 95% conversion is:

$$t_{95} = \frac{\ln 20}{k} \approx \frac{3.0}{k}$$

The rate ratio between two temperatures $T_1$ and $T_2$ is:

$$\frac{k_2}{k_1} = \exp\left[\frac{E_a}{R}\left(\frac{1}{T_1} - \frac{1}{T_2}\right)\right]$$

**Example**

Take an illustrative deblocking and extension step with $E_a = 100\ \mathrm{kJ/mol}$ and $k = 0.02\ \mathrm{min^{-1}}$ at 120 °C (393.15 K). Going down to 100 °C (373.15 K):

$$\frac{k_{120}}{k_{100}} = \exp\left[\frac{100000}{8.314}\left(\frac{1}{373.15} - \frac{1}{393.15}\right)\right] \approx 5.2$$

| Bake temperature | $k$ (min⁻¹) | $t_{95}$ |
| --- | --- | --- |
| 120 °C | 0.020 | about 150 min (2.5 h) |
| 100 °C | about 0.0039 | about 770 min (12.9 h) |

The values are illustrative parameters, not measured data for any product. Real dual cure bakes are multi-step, with a ramp, soak and controlled cool-down, and they depend on part thickness (heat conduction), oven uniformity and the exotherm of the reaction. A 20 K reduction in setpoint can extend the required time by a factor of five, so oven calibration and logging matter.

#### Green Part Handling

- **Low green strength:** green parts are often soft or weak and must be handled gently, supported on cradles or fixtures through the bake, and kept from sagging or creeping.
- **Wash selectivity:** the green part holds unreacted second-stage components inside its network. Solvent that swells the green part can extract these components, which can degrade final properties and shift dimensions [Inference]. Use the manufacturer's solvent, time and temperature, and replace contaminated wash baths.
- **Bake support:** place parts on non-stick, flat or shaped supports; thin features may need support to avoid gravity-driven deformation at bake temperature.
- **Shrinkage and warpage:** dimensional change during the thermal stage depends on the reaction, and compensation is built into manufacturer print profiles.
- **Storage:** green parts may continue to react slowly if left at ambient temperature (for moisture-sensitive systems) or darken under light; bake within the stated window.

#### Characterizing Cure and Network Structure

| Technique | What it measures |
| --- | --- |
| FTIR | Methacrylate C=C near 1637 cm⁻¹ and about 810 cm⁻¹ (stage 1 conversion); isocyanate (-NCO) near 2270 cm⁻¹ (disappearance on bake) |
| DSC | Residual exotherm in green parts (second-stage reactivity) and in finished parts (incomplete cure); $T_g$ |
| DMA | $T_g$ from the $\tan\delta$ peak and rubbery plateau modulus $E'$; crosslink density estimate |
| Swelling and gel fraction | Crosslink density and extractables |
| Tensile, tear and compression set tests | Functional performance versus orientation and bake variation |

From the rubbery plateau storage modulus $E'$ measured well above $T_g$, the crosslink density is approximately:

$$\nu_c \approx \frac{E'}{3RT}$$

Equilibrium swelling gives an alternative estimate through the Flory-Rehner equation:

$$\ln(1-v_2) + v_2 + \chi v_2^{2} = -V_1\,\nu_c\left(v_2^{1/3} - \frac{v_2}{2}\right)$$

where $v_2$ is the polymer volume fraction in the swollen network, $\chi$ is the polymer-solvent interaction parameter and $V_1$ is the solvent molar volume. Both methods assume an ideal network, so use them for comparing batches rather than as absolute values.

### Workflow

```mermaid
flowchart TD
    A["Dual-cure resin: photoreactive acrylate network precursors plus latent thermal reactants"] --> B["Stage 1: light exposure builds green part layer by layer"]
    B --> C["Gel point reached: shape locked, thermal reactants still unreacted"]
    C --> D["Wash: remove surface resin without extracting reactive components"]
    D --> E["Support green part: cradle or fixture for the bake"]
    E --> F["Stage 2: thermal bake, deblocking and chain extension or network formation"]
    F --> G["Cool slowly to room temperature"]
    G --> H["Finish: remove supports, optional coating"]
    H --> I{"Inspection: dimensions, hardness, tack, visual"}
    I -->|"Pass"| J["Release"]
    I -->|"Fail"| K["Root cause: exposure, wash, bake or resin age"]
    K --> B
```

#### Post-Processing Comparison

| Step | Single-cure elastomeric resin | Dual cure resin |
| --- | --- | --- |
| Wash | IPA or glycol-based solvent for the stated time; avoid long soaks that swell the part | Solvent and time chosen to avoid extracting second-stage reactants |
| Drying | Air dry fully so solvent does not remain in a swollen network | Same; residual solvent can volatilize during bake and cause bubbles |
| Stage 2 | Light post-cure at a controlled dose, sometimes at moderate temperature | Thermal bake with defined ramp, soak and cool-down |
| Surface tack | Common; use inert-atmosphere or under-liquid post-cure, rinsing or dusting | Usually reduced after bake |
| Support removal | Before or after post-cure per datasheet; soft supports tear | Often after bake when the part is stronger |
| Finishing | Coatings, powder or silicone spray for tack | Coatings and dyeing in some platforms [verify per product] |

**Example**

A flexible gasket on a dual cure polyurethane platform (illustrative workflow, not a validated procedure):

| Step | Action |
| --- | --- |
| 1 | Design with a minimum wall thickness at or above the datasheet limit; add a slight draft to reduce peel area per layer |
| 2 | Orient the sealing face away from supports; print with the manufacturer's elastomer profile |
| 3 | Wash with the specified solvent for the stated time; air dry until all solvent has left the part |
| 4 | Place the green gasket on a flat, non-stick fixture; bake on the specified schedule in a calibrated oven |
| 5 | Cool to room temperature, remove supports and inspect |
| 6 | Verify hardness and compression set on witness coupons printed in the same build |

### Aging, Durability and Environmental Behavior

| Factor | Effect | Mitigation |
| --- | --- | --- |
| Hydrolysis (polyester soft segments) | Chain scission, strength loss in warm, humid or aqueous service | Prefer polyether or polycarbonate soft segments |
| UV and oxidation | Yellowing and surface cracking; softening or hardening | UV stabilizers, coatings, shaded storage |
| Heat aging | Continued crosslinking (stiffening) or chain degradation | Operate within the datasheet temperature range |
| Creep and compression set | Permanent deformation under sustained load | Higher crosslink density, dual cure grades, design for lower strain |
| Fatigue | Crack growth in cyclic loading, often from layer lines or support marks | Smooth surfaces, orient layers parallel to principal tension, reduce stress concentrators |
| Plasticizer, monomer or oil migration | Surface tack, dimensional change, contamination | Complete wash and cure; test against contact materials |
| Fluid swelling | Volume increase in oils, fuels and solvents | Test per ASTM D471 in the service fluid |
| Moisture absorption | Property change and dimensional shift | Condition specimens before testing |

### Biocompatibility and Regulatory Context

Elastomeric and silicone-like resins are used for skin-contact parts such as hearing-aid components, wearable straps, orthoses, soft tooling and anatomical models. ISO 10993-1 (biological evaluation of medical devices) classifies a device by contact type (skin, mucosa, tissue or bone) and contact duration (limited, prolonged or long-term) and selects endpoints such as cytotoxicity, sensitization and irritation. Evidence applies to the validated combination of resin lot, printer, wash solvent, post-cure or bake parameters and any coating. A different oven, solvent or exposure can invalidate it. Under-cured or poorly washed elastomers are the most common source of cytotoxicity and sensitization findings in printed parts [Inference: consistent with extractables behavior, varies by system]. Regulatory status (FDA clearance, EU MDR classification) applies to specific products and indications, so confirm it with the manufacturer.

### Safety and Handling

- **Sensitizers:** uncured acrylates, methacrylates and thiols can cause skin sensitization. Use suitable gloves (change often, because some monomers permeate thin nitrile within minutes) and avoid skin contact with green parts.
- **Isocyanates:** blocked isocyanates deblock during the bake and can release free isocyanate and blocking agents. Isocyanates are respiratory sensitizers. Vent the oven to exhaust, avoid opening it at temperature, and follow the safety data sheet.
- **Ovens:** use a dedicated oven (not one used for food), with controlled ventilation, and guard against burns from hot parts and fixtures.
- **Solvents:** IPA and glycol ethers are flammable or irritating, so ensure ventilation and appropriate storage.
- **Platinum-cure silicones:** the catalyst is poisoned by sulfur compounds, amines and tin, which can inhibit cure if present as contaminants on gloves, fixtures or tools [Inference: general silicone behavior].
- **Light:** wear suitable eye protection around UV or 405 nm sources.
- **Waste:** cure leftover resin before disposal and follow local regulations.

### Troubleshooting

| Symptom | Likely cause | Corrective direction |
| --- | --- | --- |
| Part detaches from build plate | Weak base layers, high peel force | Increase base exposure; roughen the plate; slow lift |
| Tearing or stretching during print | Peel forces exceed green strength | Reduce layer area (tilt), slow separation, use lower-adhesion film |
| Torn supports or surface scars | Supports too fine or placed on critical faces | Enlarge contact tips; move supports to hidden surfaces |
| Tacky surface | Oxygen inhibition, under-cure, residual resin | Post-cure in inert atmosphere or under liquid; wash thoroughly; apply a surface treatment |
| Brittle or low elongation | Over-exposure, over-post-cure, excess crosslinker | Reduce exposure and cure dose; follow datasheet |
| Sagging or warping during bake | No support, bake temperature too high for green modulus | Use a fixture; ramp slowly |
| Bubbles or voids after bake | Trapped solvent or air, volatile blocking agent | Dry fully before baking; degas resin; vent oven |
| Low strength after dual cure | Under-bake, extracted second-stage reactants, aged resin | Verify oven temperature with a logger; shorten wash; check resin lot and expiry |
| Yellowing or discoloration | Heat or UV exposure, oxidation | Lower bake temperature (if allowed); store protected from light |
| Dimensional error | Over-exposure, bake shrinkage, wrong orientation | Calibrate with test parts and use manufacturer compensation |
| Layer delamination or weak interfaces | Under-exposure, cold resin, contaminated film | Verify irradiance; warm vat; clean or replace film |

### Comparison with Other Flexible Processes

| Process | Hardness range | Surface and detail | Isotropy | Post-processing |
| --- | --- | --- | --- | --- |
| Single-cure elastomeric VPP | About 30A-90A | Excellent | Moderate to low | Wash and post-cure; tack management |
| Dual cure VPP (for example CLIP-based) | About 40A-90A and beyond | Excellent | Higher | Wash and thermal bake |
| TPU powder (SLS or MJF) | About 80A-95A | Grainy, textured | Good | Powder removal and surface finishing |
| TPU filament (FDM) | About 85A-95A | Visible layers | Low in Z | Minimal |
| PolyJet rubber-like | About 27A-95A (digital materials) | Excellent; multi-material and gradients | Good | Support removal |
| Direct silicone deposition | About 20A-80A | Moderate | Good | Thermal cure |

### Selection Guide

```mermaid
flowchart TD
    A["Need a flexible part"] --> B{"Production-grade durability and isotropy required?"}
    B -->|"Yes"| C{"Access to a dual-cure platform and bake oven?"}
    B -->|"No"| D["Single-cure elastomeric resin on SLA, DLP or MSLA"]
    C -->|"Yes"| E["Dual-cure polyurethane, silicone urethane or epoxy family"]
    C -->|"No"| F["Tough single-cure elastomeric resin plus validated post-cure"]
    D --> G{"Skin or mucosa contact?"}
    E --> G
    F --> G
    G -->|"Yes"| H["Choose resin with documented ISO 10993 evaluation for the validated workflow"]
    G -->|"No"| I["Select by hardness, elongation, tear strength and aging needs"]
```

| Need | Prefer | Verify |
| --- | --- | --- |
| Soft prototypes, grips, haptic parts | Single-cure elastomeric resin (about 40A-60A) | Tack control, tear strength |
| Firm flexible hinges and snap-fits | Firm flexible or tough dual cure grade | Fatigue and compression set |
| Seals and gaskets | Dual cure polyurethane or silicone grade | Compression set per ASTM D395, fluid compatibility |
| Cushioning and lattices (midsoles, helmet liners) | Dual cure elastomer with lattice design | Rebound, fatigue, hysteresis |
| Wide temperature range, low surface energy | Silicone-based resin | Tear strength, cure inhibition risks |
| High-temperature or chemically resistant parts | Dual cure epoxy or cyanate ester family | Bake schedule, $T_g$, brittleness |
| Skin-contact wearables | Resin with documented ISO 10993 results | Test scope matches workflow and contact duration |

**Conclusion**

Elastomeric resins bring rubber-like behavior to VPP by pairing flexible soft segments with lightly crosslinked networks, and they succeed when peel mechanics, green strength and surface cure are managed. Dual cure resins separate shape formation from property development, so engineering networks such as polyurethane, epoxy, cyanate ester and silicone can be printed with improved isotropy, toughness and durability. Final properties depend on the whole chain (formulation, exposure, wash, support, bake and aging), so datasheet values hold only for the stated workflow. Behavior varies by printer, resin lot, oven and operator practice, and the manufacturer's instructions and your own validation take precedence over generic guidance.

**Related Topics**

- Continuous liquid interface production (CLIP) and oxygen-permeable window physics
- Hot lithography and heated-vat processing of high-viscosity resins
- Photoinitiator systems, absorption spectra and regulatory trends
- Thiol-ene and other step-growth photopolymer networks
- Hyperelastic material modeling and finite element simulation of printed elastomers
- Lattice and metamaterial design for graded stiffness
- Compression set, fatigue and durability testing of printed elastomers
- Silicone additive manufacturing routes and catalyst poisoning
- Thermal post-processing: oven validation, bake fixtures and temperature logging
- Biological evaluation of elastomeric devices under ISO 10993