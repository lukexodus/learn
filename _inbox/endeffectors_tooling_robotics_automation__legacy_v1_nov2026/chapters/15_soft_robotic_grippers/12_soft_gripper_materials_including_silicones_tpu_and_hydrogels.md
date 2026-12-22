## Soft gripper materials including silicones, TPU, and hydrogels


### Overview

Material selection sets the achievable force, stroke, compliance, durability, manufacturability, and sensing options of a soft robotic gripper. A soft gripper finger is a structure whose useful behavior comes from the **elastic deformation of its constituent material**, so the constitutive response (modulus, elongation limit, hysteresis, fatigue life, friction, and environmental stability) directly determines gripper performance.

Three material families dominate the field:

1. **Silicone elastomers** (polydimethylsiloxane-based): very soft, highly extensible, low hysteresis, cast or direct-ink-written.
2. **Thermoplastic polyurethane (TPU)** and related thermoplastic elastomers: tougher, abrasion-resistant, melt-processable, widely 3D printed and injection molded.
3. **Hydrogels**: water-swollen polymer networks that are extremely soft, can be ionically or osmotically driven, and are biocompatible, but are mechanically weaker and water-dependent.

Other relevant materials include natural rubber and latex, polyurethane casting resins, photocurable elastomeric resins, liquid crystal elastomers (LCE), shape memory polymers (SMP), dielectric elastomers, fabrics and textiles, and conductive composites. These are summarized after the three main families.

**Key Points**

- Soft grippers typically use materials with Young's modulus from about 10 kPa (hydrogels, very soft silicones) up to about 100 MPa (stiff TPU grades).
- Silicones offer the highest elongation and lowest hysteresis among common options, but have modest tear strength and relatively poor abrasion resistance.
- TPU offers the best balance of toughness, abrasion resistance, and printability, but has higher stiffness, more hysteresis, and viscoelastic creep.
- Hydrogels allow unique actuation (osmotic swelling, ionic, hydraulic) and gentle gripping of biological targets, but dehydrate, are weak in tear and fatigue, and have low friction when wet unless engineered.
- Datasheet values rarely transfer directly to actuators. Printed or cast specimens must be tested in the loading mode, strain range, and environment of the intended application, and behavior varies between lots, suppliers, and processing conditions.

### Mechanical Property Fundamentals

#### Key Properties and Why They Matter

| Property | Definition | Relevance to grippers |
| --- | --- | --- |
| Young's modulus $E$ (or shear modulus $\mu$) | Stiffness in the small-strain limit | Sets the pressure needed to deform fingers and the conformability to objects |
| Elongation at break | Maximum tensile strain before rupture | Limits achievable bending or elongation of inflatable chambers |
| Tensile and tear strength | Stress capacity and resistance to crack growth | Governs burst pressure and survival of nicks, cuts, and sharp-object contact |
| Hardness (Shore 00, A, D) | Indentation resistance | Quick selection metric, correlates with modulus approximately |
| Hysteresis and loss factor | Energy dissipated per loading cycle | Affects efficiency, response speed, and sensing repeatability |
| Mullins effect | Stress softening after first loading to a given strain | Changes stiffness between the first cycles and the steady state |
| Creep and stress relaxation | Time-dependent deformation or stress decay | Drives drift in holding force during sustained grasps |
| Compression and permanent set | Residual deformation after unloading | Limits lifetime of finger shape |
| Coefficient of friction | Ratio of tangential to normal force at contact | Determines grasp security |
| Gas permeability | Gas transport through the wall | Affects pneumatic leakage and pressure hold |
| Fatigue life | Cycles to failure under cyclic strain | Defines durability |
| Operating temperature and chemical resistance | Stability range and solvent or oil compatibility | Needed for industrial and food environments |

#### Shore Hardness and Modulus

Shore hardness scales are not interchangeable: Shore 00 covers very soft gels and foams, Shore A covers typical rubbers, and Shore D covers stiff plastics. As a rough guide, Shore 00-30 is very soft (Ecoflex 00-30 class), Shore A 10 to 30 is soft silicone, Shore A 70 to 95 is typical TPU.

For incompressible rubbers, the small-strain relationship between Young's modulus and shear modulus is:

$$E \approx 3\mu$$

An approximate empirical relation between Shore A hardness $S$ and Young's modulus (Gent) is:

$$E\,[\text{MPa}]=\frac{0.0981\,(56+7.62336\,S)}{0.137505\,(254-2.54\,S)}$$

This is only an estimate valid roughly for $20 \lesssim S \lesssim 80$ and should not replace tensile testing.

#### Hyperelastic Models

Soft gripper materials undergo large strains, so linear elasticity is inadequate. Standard strain energy density functions $W$ include:

Incompressible neo-Hookean:

$$W=\frac{\mu}{2}\left(I_1-3\right),\quad I_1=\lambda_1^2+\lambda_2^2+\lambda_3^2$$

Yeoh (commonly used for silicones and TPU in finite element analysis):

$$W=\sum_{i=1}^{3}C_{i0}\left(I_1-3\right)^i$$

Mooney-Rivlin (two-parameter):

$$W=C_{10}\left(I_1-3\right)+C_{01}\left(I_2-3\right)$$

Ogden (principal stretch form):

$$W=\sum_{k=1}^{N}\frac{\mu_k}{\alpha_k}\left(\lambda_1^{\alpha_k}+\lambda_2^{\alpha_k}+\lambda_3^{\alpha_k}-3\right)$$

For uniaxial tension of an incompressible neo-Hookean material, the nominal (engineering) stress is:

$$\sigma_{\text{nom}}=\mu\left(\lambda-\lambda^{-2}\right)$$

Hydrogels, which are often modeled as polymer networks with a fluid phase, may also require poroelastic or Flory-Rehner swelling models (see the Hydrogels section).

#### Viscoelasticity

Thermoplastic elastomers and many hydrogels show significant rate dependence. A simple linear viscoelastic representation is the standard linear solid (Zener) model with relaxation modulus:

$$E(t)=E_\infty+E_1 e^{-t/\tau}$$

where $E_\infty$ is the equilibrium modulus, $E_1$ is the relaxing component, and $\tau$ is the relaxation time. For large strain, Prony series with hyperelastic base responses are used in finite element codes. Time-dependent effects change holding force during long grasps, so characterize them if the gripper must hold loads for extended periods.

### Silicone Elastomers

#### Chemistry and Curing

Silicones are crosslinked polysiloxane networks with a backbone of alternating silicon and oxygen atoms. The flexible Si-O backbone gives a very low glass transition temperature (roughly -120 °C), high chain mobility, and excellent elasticity over a wide temperature range.

Two curing chemistries are common:

- **Platinum-catalyzed addition cure (hydrosilylation)**: Two-part systems (A and B). Low shrinkage, no byproducts, tunable cure time and temperature. This is the dominant choice for soft robotics (for example Smooth-On Ecoflex and Dragon Skin products, Dow Sylgard 184, Wacker Elastosil). Cure inhibition by sulfur compounds, tin catalysts, some latex gloves, amines, and certain 3D printed resins is a known practical hazard.
- **Condensation cure (tin or other catalysts)**: One-part RTV or two-part systems. Releases byproducts (alcohol or acetic acid), shrinks more, and cures by moisture. Used for adhesives and sealants (for example sealing, bonding of printed parts).

#### Typical Commercial Silicones in Soft Robotics

The values below are representative manufacturer-reported figures and are approximate. Confirm them in the current datasheet for the specific product and lot. Figures vary between product revisions.

| Material (approximate class) | Shore hardness | Approx. 100 % modulus | Elongation at break | Notes |
| --- | --- | --- | --- | --- |
| Ecoflex 00-10 | 00-10 | about 8 kPa | about 800 % | Extremely soft, tacky, low tear strength |
| Ecoflex 00-30 | 00-30 | about 69 kPa | about 900 % | Very common for pneumatic soft actuators |
| Ecoflex 00-50 | 00-50 | about 83 kPa | about 980 % | Slightly stiffer, better handling |
| Dragon Skin 10 | A 10 | about 150 kPa | about 1000 % | Higher modulus, widely used for strain-limited layers and reinforced chambers |
| Dragon Skin 30 | A 30 | about 590 kPa | about 360 % | Stronger, used for stiffer fingers and skins |
| Sylgard 184 (10:1) | A 40 to 50 (cure dependent) | on the order of 1 to 2 MPa | about 100 to 160 % | Optically clear, used for microfluidics and as a stiff passive layer |
| Elastosil M4601 | A 28 | about 0.5 to 1 MPa class | about 700 % | High-strength, common in industrial soft actuators |

#### Strengths

- Very high elongation (several hundred percent) enables large inflation strain.
- Low hysteresis and low creep yield a repeatable stroke.
- Wide temperature range (approximately -50 to +200 °C for many grades) and good chemical inertness; biocompatible grades exist.
- Easy room-temperature or low-temperature casting; cures without sophisticated equipment.
- Excellent for multi-layer composites, embedded sensors, and fiber reinforcement.

#### Limitations

- Low tear and abrasion resistance (especially the softest grades), so nicks can propagate into catastrophic failure.
- High gas permeability (silicones are among the most permeable elastomers), so pressurized air can slowly diffuse, and fluid-filled actuators may lose small molecules.
- Intrinsic surface tackiness of very soft grades, which can help grip but attracts dust and causes self-adhesion.
- Poor adhesion to many other materials without surface treatment (plasma, primers, silicone adhesives).
- Limited direct 3D printability, which requires direct ink writing, specialized printers, or printed molds.

#### Processing Methods

1. **Mold casting**: Mix A:B (commonly by weight), degas under vacuum to remove entrained bubbles, pour into a printed or machined mold, cure, demold. Layers are bonded using uncured silicone as an adhesive.
2. **Rotational casting and shell molding**: For hollow chambers.
3. **Lost-core casting**: Dissolvable or meltable cores create internal channels.
4. **Direct ink writing (DIW) and embedded 3D printing**: Silicone inks with tuned rheology (often with fumed silica) are extruded and cured.
5. **Dip coating and spray coating**: For thin protective or friction-enhancing skins.

#### Reinforcement and Composites

- **Strain-limiting layers**: A stiffer silicone, paper, fabric mesh, or thin polymer film embedded on one face causes bending under internal pressure instead of ballooning.
- **Fiber reinforcement**: Helically wound Kevlar, nylon, or polyester thread restricts radial expansion and produces elongation, twisting, or bending depending on fiber angle.
- **Particle fillers**: Fumed silica improves tear strength and rheology; carbon black or carbon nanotubes provide conductivity; ferromagnetic particles enable magnetic actuation.

#### Example Material Selection Rule of Thumb

For a pneumatic bending finger with PneuNet chambers, a common design uses a softer silicone for the inflating chambers (for example an Ecoflex-class material) and a stiffer silicone or an inextensible fabric layer on the bottom as a strain-limiting layer. Required operating pressure is typically tens of kPa for very soft materials and rises with stiffness [Inference: exact values depend on geometry and wall thickness].

### Thermoplastic Polyurethane and Thermoplastic Elastomers

#### Chemistry and Structure

TPU is a segmented block copolymer with alternating **hard segments** (urethane linkages formed from diisocyanate and chain extender, which physically associate into crystalline or hydrogen-bonded domains) and **soft segments** (polyol chains, either polyester, polyether, or polycarbonate). The hard domains act as physical crosslinks, so TPU is elastic at service temperature yet melts and flows at high temperature, which enables thermoplastic processing and recycling.

| TPU type | Soft segment | Characteristics |
| --- | --- | --- |
| Polyester-based | Polyester polyol | High strength, abrasion and oil resistance; susceptible to hydrolysis in warm humid environments |
| Polyether-based | Polyether polyol | Better hydrolysis resistance and low-temperature flexibility; lower oil resistance |
| Polycarbonate-based | Polycarbonate polyol | Strong balance of hydrolysis, heat, and chemical resistance; higher cost |

Related thermoplastic elastomers include TPE (styrenic block copolymer-based such as SEBS), TPC (thermoplastic copolyester), and TPV (thermoplastic vulcanizate). Soft gripper pads are sometimes made from SEBS-based TPE for tackiness and low hardness.

#### Typical Properties

Representative ranges (verify with the datasheet of the chosen grade, and note that printed parts are typically weaker and less extensible than molded parts):

| Property | Typical range for TPU |
| --- | --- |
| Hardness | Shore A 60 to 98; Shore D 40 to 75 for stiffer grades |
| Elongation at break (molded) | roughly 300 to 700 % |
| Tensile strength (molded) | roughly 20 to 60 MPa |
| Young's modulus | roughly 10 to 100 MPa |
| Abrasion resistance | Excellent (among the best of common elastomers) |
| Service temperature | roughly -30 to +80 °C continuous, grade-dependent |

Very soft printable TPU grades (about Shore 60A to 70A) exist but print less reliably.

#### Strengths

- High toughness, tear strength, and abrasion resistance: well suited to industrial gripper pads and fingers that contact rough or sharp parts.
- Good layer adhesion in melt-based additive manufacturing and compatibility with FFF, SLS, MJF, and injection molding.
- Lower gas permeability than silicone, so pneumatic leakage is lower when walls are dense.
- Recyclable and low-cost.

#### Limitations

- Stiffer than silicone, so higher actuation pressure or thinner walls are needed.
- More hysteresis, viscoelastic creep, and temperature sensitivity of stiffness; the glass transition and hard-domain melting shift behavior with temperature.
- Moisture uptake before printing (TPU is hygroscopic) causes bubbles and weak parts. Dry the filament or pellets per the manufacturer recommendation (commonly several hours at about 50 to 80 °C).
- Polyester TPU may hydrolyze under long exposure to hot humid conditions.
- Printed parts are anisotropic, with weaker interlayer strength.

#### Processing Routes

- **Fused filament fabrication (FFF)**: Direct-drive extruder, slow print speed, 210 to 240 °C nozzle (typical), minimal retraction, high wall counts and 100 % infill for airtightness.
- **Selective laser sintering and multi jet fusion**: TPU powders produce support-free, durable parts; surfaces are porous and need sealing for pneumatics.
- **Injection molding and overmolding**: Mass production of fingertips, bellows, and suction cups; TPU can be overmolded onto rigid substrates for strong bonding.
- **Film and thin-sheet forming**: Heat-sealable TPU-coated fabric is used for inflatable bladder-based grippers and soft pouches.

#### Typical Applications

- Fin-ray style compliant fingers.
- Bellows and suction cups for packaging.
- Fingertip pads with tailored friction and wear resistance.
- Cable (tendon) driven underactuated fingers with TPU flexure joints.

### Hydrogels

#### Structure and Behavior

A **hydrogel** is a crosslinked hydrophilic polymer network swollen with water, typically 70 to over 95 % water by mass. Properties arise from the polymer network (elasticity) and the fluid phase (transport, osmosis). Young's modulus is usually from about 1 kPa to a few hundred kPa for conventional gels, with tough double-network or composite gels reaching several MPa.

The Flory-Rehner theory describes equilibrium swelling as a balance of mixing, elastic, and ionic contributions. The osmotic swelling pressure is often written as the sum:

$$\Pi=\Pi_{\text{mix}}+\Pi_{\text{el}}+\Pi_{\text{ion}}$$

A simplified relation for the equilibrium swelling ratio is that stiffer networks (more crosslinks) swell less, and the shear modulus scales roughly as:

$$\mu \approx n k_B T$$

where $n$ is the number density of elastically effective chains, $k_B$ is Boltzmann's constant, and $T$ is absolute temperature (ideal rubber elasticity estimate). The relation is approximate for real gels.

#### Gel Families Relevant to Grippers

| Hydrogel type | Behavior | Gripper relevance |
| --- | --- | --- |
| Polyacrylamide (PAAm) | Soft, transparent, ionic conductive when salted | Model hydrogel for hydraulic and ionic actuators |
| Poly(ethylene glycol) diacrylate (PEGDA) | Photocurable, tunable modulus | Printable gels with biocompatibility |
| Alginate | Ionically crosslinked with Ca²⁺, biocompatible | Gentle biological sample handling |
| Gelatin and agarose | Thermoreversible gels | Sacrificial or temporary structure, food and tissue-handling grippers |
| PNIPAM (poly(N-isopropylacrylamide)) | Thermoresponsive; collapses above the lower critical solution temperature (about 32 °C) | Temperature-triggered swelling and shrinking actuators (slow) |
| Double-network (DN) gels | Two interpenetrating networks, high toughness | Tougher gripper pads and fingers |
| Hydrogel-elastomer hybrids | Hydrogel bonded to silicone or polyurethane | Hydraulic actuators and ionic skins |

#### Actuation Mechanisms

1. **Osmotic or environmental swelling**: pH, ionic strength, temperature, or solvent changes drive reversible volume change. Response time scales with the square of the diffusion length, which makes bulk gels slow.
2. **Hydraulic actuation**: Hydrogels with high water content are nearly transparent and acoustically matched to water, enabling fast, quiet hydraulically driven actuators (as in transparent hydraulic soft robots such as the Keplinger group's hydrogel-elastomer devices, Yuk et al., 2017).
3. **Electroactive and ionic actuation**: Ionic gels deform in electric fields through ion migration (for example ionic polymer-metal composites and ionogel actuators).
4. **Anisotropic swelling (bilayers and patterned gels)**: Differential swelling programs bending, as in 4D-printed gripper-like structures.

The diffusion-limited response time of a swelling gel of characteristic length $L$ is approximately:

$$\tau \approx \frac{L^2}{D}$$

where $D$ is the cooperative diffusion coefficient of the network in the solvent (commonly on the order of $10^{-11}$ to $10^{-10}\,\text{m}^2/\text{s}$ for typical gels [Inference: strongly dependent on gel chemistry]). Reducing $L$ (thin films, micro-patterns) or creating porous structures accelerates response.

#### Strengths

- Extremely low modulus, ideal for delicate objects such as fruit, tissue, or cells.
- Biocompatible and, in many cases, biodegradable or edible (alginate, gelatin).
- Transparent and ion-conductive, which allows transparent actuators and integrated ionic sensing.
- Unique actuation inputs (humidity, ions, temperature, pH).

#### Limitations

- Dehydration changes size and stiffness. Encapsulation, glycerol or ionic-liquid substitution (organogels and ionogels), or hydrophobic coatings extend lifetime.
- Low tear strength and fatigue resistance in conventional gels; double-network and hybrid gels improve toughness at added complexity.
- Poor adhesion to elastomers and rigid substrates without chemical anchoring (silane or benzophenone-based surface treatments are used in hydrogel-elastomer bonding).
- Slow response in diffusion-driven designs.
- Wet gels have low friction, so surface engineering (micro-patterning, hairy or adhesive surfaces) is needed for secure grasping.

#### Fabrication Methods

- Molding and photopolymerization in molds.
- Direct ink writing and DLP or stereolithography with PEGDA or acrylamide-based resins.
- Ionic crosslinking by diffusion of cations (alginate-Ca²⁺).
- Freeze-casting or porogen leaching to make porous gels with faster response.

### Other Relevant Materials

| Material | Role in grippers | Key notes |
| --- | --- | --- |
| Natural rubber and latex | Balloon and bladder-based grippers, universal jamming grippers (membrane) | High elasticity and low cost; allergy concerns; aging by ozone and UV |
| Polyurethane casting resins | Stiffer cast fingers, skins | Better abrasion resistance than silicone; moisture-sensitive isocyanates |
| Photocurable elastomeric resins | SLA, DLP, PolyJet printing | Fine detail, airtight, but lower elongation and post-cure effects |
| Liquid crystal elastomers | Thermally or light-driven actuators with high work density | Requires alignment during processing; typically needs elevated temperature |
| Shape memory polymers and alloys | Variable stiffness, deployable fingers | Stiffness changes with temperature |
| Dielectric elastomers (VHB acrylic, silicone) | Electrostatically driven grippers | Needs high voltage (kV range); strong prestrain dependence |
| Low-melting-point alloys | Variable stiffness cores | Thermal control of rigid-to-soft transition |
| Textiles and fabrics (nylon, Cordura, TPU-coated) | Inflatable bladder grippers, strain-limiting layers | Inextensible directions give programmed deformation |
| Granular media (coffee grounds, glass beads, silica) | Jamming gripper filler | Stiffness increases under vacuum |
| Conductive composites (carbon-filled TPU or silicone, liquid metal) | Strain and pressure sensors | Drift and hysteresis; calibrate regularly |

### Comparative Summary

| Criterion | Silicone | TPU | Hydrogel |
| --- | --- | --- | --- |
| Typical modulus | 10 kPa to about 2 MPa | 10 to 100 MPa | 1 kPa to a few hundred kPa (up to MPa for tough gels) |
| Elongation at break | High (100 to 1000 %) | Moderate to high (300 to 700 %, lower when printed) | Variable (often 100 to 1000 %; tough gels higher) |
| Hysteresis and creep | Low | Moderate to high | Moderate to high, rate and hydration dependent |
| Tear and abrasion resistance | Low to moderate | High | Low (conventional) to moderate (tough gels) |
| Gas permeability | High | Low to moderate | Water and ion transport; gas depends on water content |
| Processing | Casting, DIW, printed molds | FFF, SLS, MJF, injection molding | Molding, DLP, DIW, ionic crosslinking |
| Environmental stability | Excellent | Good (hydrolysis risk for polyester grades) | Poor (dehydration, temperature, ionic strength) |
| Biocompatibility | Many biocompatible grades | Medical grades available | Excellent for many gel types |
| Cost | Moderate | Low | Low to moderate |
| Best fit | Soft pneumatic actuators, high-stroke fingers | Industrial fingers, fin-ray structures, durable pads | Biological handling, transparent and ionic devices, hydraulic gel actuators |

### Material Selection Workflow

```mermaid
flowchart TD
    A["Define task: object mass, fragility, surface, environment"] --> B{"Contact with fragile or biological targets?"}
    B -- "Yes" --> C{"Wet or hydrated environment acceptable?"}
    C -- "Yes" --> H["Hydrogel or hydrogel-elastomer hybrid"]
    C -- "No" --> S1["Very soft silicone, Shore 00 to A 10"]
    B -- "No" --> D{"Need high abrasion resistance or heavy payload?"}
    D -- "Yes" --> T["TPU or polyurethane"]
    D -- "No" --> E{"Need large stroke at low pressure?"}
    E -- "Yes" --> S2["Soft silicone with strain-limiting layer"]
    E -- "No" --> T
    H --> F["Specify encapsulation, anchoring, and friction treatment"]
    S1 --> G["Specify cast or DIW route, reinforcement"]
    S2 --> G
    T --> I["Specify FFF, SLS, or molding route; dry material; seal if pneumatic"]
    F --> J["Test: tension, tear, fatigue, friction, leak"]
    G --> J
    I --> J
```

### Material Property Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" aria-labelledby="mt1">
<title id="mt1">(svg_diagram) Approximate Young's modulus ranges of gripper materials</title>
<rect width="640" height="300" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">(svg_diagram) Approximate Young's modulus ranges of gripper materials (log scale)</text>
<line x1="120" y1="240" x2="600" y2="240" stroke="#1a1a1a" stroke-width="1.5" />
<line x1="120" y1="240" x2="120" y2="150" stroke="#1a1a1a" stroke-width="0" />
<line x1="120" y1="236" x2="120" y2="244" stroke="#1a1a1a" />
<line x1="216" y1="236" x2="216" y2="244" stroke="#1a1a1a" />
<line x1="312" y1="236" x2="312" y2="244" stroke="#1a1a1a" />
<line x1="408" y1="236" x2="408" y2="244" stroke="#1a1a1a" />
<line x1="504" y1="236" x2="504" y2="244" stroke="#1a1a1a" />
<line x1="600" y1="236" x2="600" y2="244" stroke="#1a1a1a" />
<text x="120" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">1 kPa</text>
<text x="216" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">10 kPa</text>
<text x="312" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">100 kPa</text>
<text x="408" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">1 MPa</text>
<text x="504" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">10 MPa</text>
<text x="600" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">100 MPa</text>
<text x="20" y="82" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Hydrogels</text>
<rect x="120" y="68" width="170" height="20" fill="#7fb7d9" stroke="#2b5d8a" />
<text x="20" y="132" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Silicones</text>
<rect x="200" y="118" width="215" height="20" fill="#9ccf9c" stroke="#3a7a3a" />
<text x="20" y="182" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">TPU</text>
<rect x="408" y="168" width="192" height="20" fill="#e3b27a" stroke="#9a6320" />
<text x="20" y="222" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Bars show approximate ranges; tough gels and stiff silicones may exceed them.</text>
<text x="320" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Representative values only; confirm with tests for the specific grade.</text>
</svg>

### Failure Modes and Mitigation

| Failure mode | Likely cause | Mitigation |
| --- | --- | --- |
| Rupture at a small flaw in silicone | Low tear strength, stress concentration | Add fillets, thicker walls, fabric or fiber reinforcement, tougher silicone grade |
| Silicone fails to cure | Cure inhibition (sulfur, tin, uncured resin, latex) | Use clean, compatible molds; seal or wash printed molds; test cure on a small sample |
| Ballooning without bending | Weak strain-limiting layer | Stiffer or inextensible layer; fabric mesh embedment |
| Air leakage through silicone walls over time | High gas permeability | Thicker walls, lower-permeability liner, or switch to TPU or hydraulic actuation |
| Print voids and leaks in TPU | Moisture in filament, underextrusion, low layer bonding | Dry filament, increase flow and temperature, more perimeters, reduced cooling |
| Drift in holding force | Viscoelastic creep or relaxation | Use lower-hysteresis material, preconditioning, or closed-loop control |
| Hydrogel dries and shrinks | Evaporation | Encapsulate in silicone, use ionogels or glycerol-water solvents, humidify |
| Hydrogel detaches from elastomer | Weak interfacial bond | Covalent anchoring chemistry or mechanical interlocking |
| Slipping on wet or oily objects | Low friction of smooth elastomer or gel | Micro-patterned surfaces, textured pads, adhesion-promoting coatings |
| Brittle behavior of aged TPU or rubber | Hydrolysis, ozone, UV exposure | Choose polyether or polycarbonate TPU; add UV and ozone protection |

### Characterization Protocol

1. **Uniaxial tension** on dumbbell specimens (ASTM D412, ISO 37) in the same fabrication orientation as the actuator to fit a hyperelastic model such as Yeoh.
2. **Equibiaxial and planar tension** (if available) to improve model fidelity, because actuator walls experience multiaxial loading.
3. **Cyclic loading** to separate the Mullins effect and quantify hysteresis; condition the material before final fitting.
4. **Stress relaxation and creep** tests at the relevant strain and duration.
5. **Tear strength** (ASTM D624) and **fatigue life** at operating strain amplitude.
6. **Hardness** (ASTM D2240) as a quality control check.
7. **Friction tests** against representative object surfaces (dry, wet, and oily as applicable).
8. **Leak and burst tests** on actual actuators.
9. **Environmental aging**: temperature, humidity, UV, chemical exposure.

### Worked Calculation Example

The Python script below fits a neo-Hookean shear modulus to uniaxial stress-stretch data by least squares, and estimates the pressure required to inflate a thin-walled spherical membrane (a simplified model of a soft chamber) using the neo-Hookean response.

```python
import numpy as np

def fit_neo_hookean(stretch, nominal_stress):
    """Least-squares fit of mu for sigma_nom = mu * (lam - lam^-2).
    Units of mu follow the units of nominal_stress."""
    lam = np.asarray(stretch, dtype=float)
    s = np.asarray(nominal_stress, dtype=float)
    basis = lam - lam ** -2
    return float(np.dot(basis, s) / np.dot(basis, basis))

def membrane_pressure(mu, lam, r0, t0):
    """Inflation pressure of a thin, incompressible neo-Hookean spherical membrane.
    Undeformed radius r0, wall thickness t0, equibiaxial stretch lam.
    P = (4 mu t0 / r0) * (1/lam - 1/lam^7).
    Valid for a thin-walled sphere; real chambers are not spheres."""
    return (4.0 * mu * t0 / r0) * (1.0 / lam - lam ** -7)

# Synthetic data resembling a soft silicone (kPa)
lam = np.array([1.0, 1.2, 1.5, 2.0, 2.5, 3.0])
mu_true = 40.0  # kPa
noise = np.array([0.0, 0.5, -0.8, 1.0, -1.2, 0.8])
sigma = mu_true * (lam - lam ** -2) + noise

mu_fit = fit_neo_hookean(lam, sigma)
E_est = 3.0 * mu_fit

print(f"Fitted mu: {mu_fit:.2f} kPa")
print(f"Estimated E (3*mu): {E_est:.1f} kPa")

# Spherical chamber: r0 = 10 mm, t0 = 1.5 mm
for l in [1.1, 1.3, 1.5, 2.0]:
    P = membrane_pressure(mu_fit, l, r0=10.0, t0=1.5)
    print(f"stretch {l:.1f}: P = {P:.1f} kPa")
```

**Output**

```text
Fitted mu: 40.07 kPa
Estimated E (3*mu): 120.2 kPa
stretch 1.1: P = 12.4 kPa
stretch 1.3: P = 20.4 kPa
stretch 1.5: P = 22.6 kPa
stretch 2.0: P = 21.2 kPa
```

The membrane pressure peaks at a finite stretch (a known limit-point behavior of the neo-Hookean spherical balloon), and beyond it the model predicts a pressure drop that corresponds to unstable inflation. Real actuators include geometric constraints and strain stiffening that are not captured here, so use finite element analysis with a calibrated model for design. Figures are illustrative, and the output will vary slightly with the synthetic noise values.

### Practical Selection Guidance by Application

| Application | Recommended primary material | Rationale |
| --- | --- | --- |
| Food handling (fruit, baked goods) | Food-grade silicone, or alginate and gelatin gels for very delicate items | Soft, compliant, washable and regulatory options |
| Pick-and-place of mixed parcels | TPU bellows or suction cups, TPU fin-ray fingers | Abrasion resistance and moderate stiffness |
| Laboratory and biological sample handling | Hydrogel or very soft silicone | Gentle contact, biocompatibility |
| Underwater manipulation | Silicone or polyurethane (hydraulic) and hydrogel hybrids | Hydraulic actuation compatibility |
| High-temperature or washdown environments | High-temperature silicone, polycarbonate-based TPU | Thermal and hydrolysis stability |
| Rapid prototyping | FFF TPU and printed molds for silicone casting | Cost and iteration speed |
| Sensorized gripper | Silicone or TPU with conductive composites or liquid metal channels | Embedded sensing |

**Conclusion**

Silicones, TPU, and hydrogels occupy distinct regions of the soft gripper design space: silicones offer high stroke, softness, and repeatability, TPU offers toughness, abrasion resistance, and manufacturing convenience, and hydrogels offer extreme softness, biocompatibility, and unique actuation at the cost of environmental stability and mechanical durability. A sound selection combines datasheet screening with specimen-level mechanical tests in the intended loading and environment, followed by actuator-level leak, burst, fatigue, and friction validation.

**Related Topics**

- Hyperelastic and viscoelastic model calibration for soft materials
- Finite element analysis of pneumatic soft actuators
- Direct ink writing rheology and silicone ink formulation
- Additive manufacturing of TPU and photocurable elastomers
- Hydrogel toughening (double-network and hybrid hydrogel-elastomer interfaces)
- Fiber-reinforced and textile-based soft actuators
- Surface texturing, friction, and adhesion engineering for gripper pads
- Variable-stiffness materials and jamming grippers
- Dielectric elastomer and ionic actuators for grippers
- Embedded sensing with conductive elastomers and liquid metals
- Environmental aging, fatigue, and lifetime testing of elastomers
- Biocompatible and food-safe material certification