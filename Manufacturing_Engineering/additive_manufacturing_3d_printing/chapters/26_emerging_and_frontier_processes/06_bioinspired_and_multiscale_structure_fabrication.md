## Bioinspired and Multiscale Structure Fabrication


### Overview and Scope

**Bioinspired fabrication** uses design principles abstracted from biological materials (structural hierarchy, gradients, anisotropy, interfaces, and multifunctionality) to engineer synthetic parts. **Biomimetic** usually implies closer replication of a specific natural structure. **Bio-derived** means the material itself comes from a biological source. **Multiscale fabrication** produces features spanning several orders of magnitude, from nanometres (coatings, molecular alignment) through micrometres (lamellae, fibres, pillars) to millimetres and centimetres (lattices, whole components).

Additive manufacturing (AM) suits this domain because it builds geometry layer by layer or voxel by voxel. This allows internal architectures, spatial material gradients, and multimaterial placement that subtractive or casting routes cannot easily produce. No single AM process covers every length scale, so multiscale parts typically combine:

- **Single-process hierarchy:** one process writes features at several scales, for example a lattice whose struts are themselves lattices.
- **Process-chain hierarchy:** a macro-scale AM step is combined with micro/nano-scale treatment such as coating, etching, self-assembly, or field-assisted alignment.

**Key Points**

- Natural materials reach high toughness and strength combinations from weak constituents by arranging them hierarchically.
- AM resolution, material choice, and build volume trade off against each other, so process selection is the central design decision.
- Design is driven by mechanism (what the structure does), not only by geometry (what it looks like).
- Reported property values for printed bioinspired structures vary with system, material lot, orientation, post-processing, and test standard.

### Biological Design Principles

| Principle | Biological example | Functional consequence | Typical AM translation |
| --- | --- | --- | --- |
| Hierarchy | Bone: collagen molecule, mineralized fibril, lamella, osteon, whole bone | Damage resistance across scales | Multi-level lattices, process chains |
| Staggered "brick-and-mortar" | Nacre | Toughness through platelet sliding and crack deflection | Material jetting, DIW with aligned platelets |
| Helicoidal (Bouligand) layering | Mantis shrimp dactyl club, arthropod cuticle | Impact tolerance, in-plane quasi-isotropy | Rotating raster angle, rotational printing |
| Functional gradients | Bamboo, tooth enamel-dentin junction | Stress shielding of interfaces | Grayscale DLP, graded lattices, multimaterial jetting |
| Cellular and porous solids | Trabecular bone, wood, cuttlebone | High specific stiffness and energy absorption | PBF and vat photopolymerization lattices |
| Surface micro/nano texture | Lotus leaf, shark skin, gecko foot | Wetting, drag, adhesion control | Pillar arrays, riblets, 2PP, post-etching |
| Structural coloration | Morpho butterfly scales | Colour without pigments | Two-photon photonic structures |
| Anisotropic fibre orientation | Wood cell wall, tendon | Direction-dependent stiffness and shape change | Shear- or field-aligned fibres in inks |
| Multifunctionality | Bone: load bearing, remodeling, blood supply | One structure serves several roles | Sacrificial vascular channels, bioprinting |

### Length Scales and Hierarchy

The SVG below summarizes typical feature-size ranges of fabrication routes on a logarithmic axis. These are order-of-magnitude values, and individual systems differ.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 450" width="920" height="450" role="img" aria-label="Typical feature-size ranges of fabrication routes on a logarithmic axis">
<title>Typical Feature-Size Ranges of Fabrication Routes (svg_diagram)</title>
<rect x="0" y="0" width="920" height="450" fill="#ffffff" />
<text x="460" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Typical Feature-Size Ranges of Fabrication Routes (svg_diagram)</text>
<text x="460" y="44" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Order-of-magnitude ranges; actual capability varies by system and material</text>
<line x1="180" y1="56" x2="180" y2="385" stroke="#dddddd" />
<line x1="280" y1="56" x2="280" y2="385" stroke="#dddddd" />
<line x1="380" y1="56" x2="380" y2="385" stroke="#dddddd" />
<line x1="480" y1="56" x2="480" y2="385" stroke="#dddddd" />
<line x1="580" y1="56" x2="580" y2="385" stroke="#dddddd" />
<line x1="680" y1="56" x2="680" y2="385" stroke="#dddddd" />
<line x1="780" y1="56" x2="780" y2="385" stroke="#dddddd" />
<line x1="880" y1="56" x2="880" y2="385" stroke="#dddddd" />
<text x="172" y="79" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Self-assembly + coatings</text>
<rect x="180" y="62" width="300" height="26" rx="3" fill="#8e6bbf" />
<text x="330" y="79" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">1 nm – 1 µm</text>
<text x="172" y="119" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Two-photon polymerization</text>
<rect x="380" y="102" width="200" height="26" rx="3" fill="#2a7fb8" />
<text x="480" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">0.1 – 10 µm</text>
<text x="172" y="159" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Micro-SL / DLP / SLA</text>
<rect x="510" y="142" width="200" height="26" rx="3" fill="#2a9d8f" />
<text x="610" y="159" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">2 – 200 µm</text>
<text x="172" y="199" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Material jetting</text>
<rect x="610" y="182" width="140" height="26" rx="3" fill="#c27c0e" />
<text x="680" y="199" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">20 – 500 µm</text>
<text x="172" y="239" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Direct ink writing</text>
<rect x="480" y="222" width="300" height="26" rx="3" fill="#d1604d" />
<text x="630" y="239" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">1 µm – 1 mm</text>
<text x="172" y="279" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Melt electrowriting / EHD</text>
<rect x="480" y="262" width="170" height="26" rx="3" fill="#a24f93" />
<text x="565" y="279" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">1 – 50 µm</text>
<text x="172" y="319" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Powder bed fusion</text>
<rect x="680" y="302" width="170" height="26" rx="3" fill="#5c6b73" />
<text x="765" y="319" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">0.1 – 5 mm</text>
<text x="172" y="359" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Filament extrusion (FFF)</text>
<rect x="710" y="342" width="100" height="26" rx="3" fill="#6f8433" />
<text x="760" y="359" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">0.2 – 2 mm</text>
<line x1="180" y1="385" x2="880" y2="385" stroke="#333333" stroke-width="1.5" />
<text x="180" y="403" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">1 nm</text>
<text x="280" y="403" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">10 nm</text>
<text x="380" y="403" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">100 nm</text>
<text x="480" y="403" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">1 µm</text>
<text x="580" y="403" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">10 µm</text>
<text x="680" y="403" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">100 µm</text>
<text x="780" y="403" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">1 mm</text>
<text x="880" y="403" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">10 mm</text>
<text x="530" y="428" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Characteristic feature size (logarithmic scale)</text>
</svg>

**Key Points**

- No single process spans nanometres to centimetres at useful throughput. High-resolution processes (two-photon polymerization) have small build volumes, while large-volume processes (powder bed fusion, filament extrusion) have coarser features.
- Hierarchical parts therefore usually pair one meso/macro process with a second process or treatment at finer scales.

### Biological Exemplars and Structure–Property Relationships

#### Nacre (Brick-and-Mortar Composite)

Nacre is the iridescent inner shell layer of many molluscs. It consists of roughly 95 vol% aragonite (a calcium carbonate polymorph) platelets, each about 0.5 µm thick and several micrometres wide, stacked in a staggered arrangement with a thin organic interlayer. Its work of fracture is commonly reported to exceed that of monolithic aragonite by two to three orders of magnitude. The proposed mechanisms include platelet sliding, interface asperities and mineral bridges, crack deflection, and distributed damage.

#### Bone and Trabecular Architecture

Bone is hierarchical:

- Collagen molecules assemble into mineralized fibrils, with hydroxyapatite platelets only a few nanometres thick.
- Fibrils form lamellae a few micrometres thick.
- Lamellae wrap into osteons (Haversian systems) roughly 200 µm in diameter in cortical bone.
- At the macro scale, cortical bone surrounds trabecular (spongy) bone, whose struts align with principal stress directions.

Trabecular-like designs are typically realized as stochastic or Voronoi lattices, or as topology-optimized structures printed by powder bed fusion or vat photopolymerization.

#### Helicoidal (Bouligand) Structures

A **Bouligand structure** is a stack of fibre layers (plies) in which each ply is rotated by a small, constant angle relative to the one below, forming a helix through the thickness. The mantis shrimp dactyl club contains a helicoidally arranged chitin-fibre region beneath an impact surface of mineral. Helicoidal layering is associated with crack twisting, which increases energy dissipation, and with in-plane quasi-isotropic stiffness when the rotation increment is small. In AM it is readily reproduced by rotating the raster direction layer to layer in extrusion processes.

#### Plant Tissue and Wood

Wood and other plant tissues combine cellular architecture (honeycomb-like cells) with an oriented cell wall in which cellulose microfibrils lie at a defined microfibril angle. Differential swelling of oriented fibres drives shape change in seed pods and flowers. This has been translated into 4D printing: hydrogel inks containing aligned cellulose fibrils swell anisotropically, so printed bilayers fold into programmed shapes (Gladman et al., *Nature Materials*, 2016).

#### Glass Sponge Skeletons

The glass sponge *Euplectella aspergillum* has a cage-like skeleton of silica spicules arranged as a square lattice reinforced with diagonal members, with structural features from the nanoscale to the macroscale (Aizenberg et al., *Science*, 2005). It serves as a reference for hierarchical lattice and diagonal-bracing designs.

#### Functional Surfaces

- **Lotus leaf:** hierarchical micro-papillae covered with nanoscale wax crystals give water contact angles above 150° with low contact angle hysteresis.
- **Shark skin:** microscopic riblets aligned with flow can reduce turbulent skin-friction drag by a few percent up to roughly 10% in laboratory studies, with the optimum spacing commonly near a non-dimensional spacing of about 10–20 wall units.
- **Gecko foot:** a hierarchy of lamellae, setae (tens of micrometres long), and spatulae (about 100–200 nm wide tips) gives dry adhesion dominated by van der Waals forces.
- **Morpho butterfly:** ridged scales with multilayer lamellae produce structural colour through interference and diffraction rather than pigments.

### Governing Models

These simplified models are used to set design targets. Real printed parts deviate because of defects, anisotropy, and interface behaviour.

#### Cellular Solids Scaling

The Gibson–Ashby relations describe how stiffness and strength of a porous solid scale with relative density $\bar\rho = \rho^*/\rho_s$, where $\rho^*$ is the lattice density and $\rho_s$ the solid wall material density:

$$\frac{E^*}{E_s} \approx C\,\bar\rho^{\,n}$$

where $n \approx 1$ for **stretching-dominated** architectures (struts carry axial load) and $n \approx 2$ for **bending-dominated** architectures (struts bend). For open-cell bending-dominated foams the plastic collapse strength scales approximately as $\sigma^*/\sigma_{ys} \approx 0.3\,\bar\rho^{\,3/2}$.

The Maxwell criterion estimates whether a pin-jointed 3D frame is rigid:

$$M = b - 3j + 6$$

where $b$ is the number of struts and $j$ the number of joints. $M < 0$ indicates mechanisms and generally bending-dominated behaviour. $M \ge 0$ is necessary but not sufficient for stretching-dominated behaviour. The octet-truss is a well-known stretching-dominated lattice with stiffness approximately $\bar\rho E_s/9$ at low relative density, in the idealized pin-jointed limit.

For a two-level hierarchical lattice in which the struts are themselves lattices, relative densities multiply:

$$\bar\rho_{total} = \bar\rho_1\,\bar\rho_2$$

This lets very low overall density be reached with comparatively thicker features at each level.

#### Composite Mixing Bounds

For a composite with reinforcement volume fraction $V_f$, the Voigt (parallel, upper) and Reuss (series, lower) bounds on modulus are:

$$E_{Voigt} = V_f E_f + (1-V_f)E_m \qquad \frac{1}{E_{Reuss}} = \frac{V_f}{E_f} + \frac{1-V_f}{E_m}$$

#### Staggered Platelet Composite (Tension–Shear Chain Model)

For platelets of modulus $E_p$ and volume fraction $\phi$, with aspect ratio $\rho$ (length/thickness) and matrix shear modulus $G_m$, the tension–shear chain model of Gao and co-workers gives an effective stiffness:

$$\frac{1}{E} = \frac{1}{\phi E_p} + \frac{4(1-\phi)}{\phi^{2}\rho^{2}G_m}$$

It assumes a 50% staggered offset and neglects tensile load carried by the matrix. A simplified shear-lag estimate gives a critical aspect ratio: with overlap $L/2$ and shear on both platelet faces, force balance gives

$$\rho_c = \frac{\sigma_p}{\tau_y}$$

where $\sigma_p$ is platelet tensile strength and $\tau_y$ interfacial shear strength. Below $\rho_c$, platelets tend to pull out (more dissipative). Above it, platelets tend to fracture (stronger, more brittle). Treat this as a first-order design guide.

#### Helicoidal Pitch

If each ply has thickness $t$ and rotates by $\Delta\varphi$ from the previous ply, the through-thickness distance for a 180° rotation is

$$p = \frac{180^\circ}{\Delta\varphi}\,t$$

#### Wetting

The **Wenzel** state (liquid fills surface texture) and the **Cassie–Baxter** state (liquid rests on solid tops with trapped air) are the two classical wetting regimes. With $\theta_Y$ the flat-surface Young contact angle, $r$ the roughness ratio, and $f_s$ the solid fraction in contact with the liquid:

$$\cos\theta_W = r\cos\theta_Y \qquad \cos\theta_{CB} = f_s(\cos\theta_Y + 1) - 1$$

#### Structural Colour

For a periodic dielectric multilayer or photonic crystal with spacing $d$ and effective refractive index $n_{eff}$, the first-order reflected wavelength at incidence angle $\theta$ is approximately

$$\lambda \approx 2d\sqrt{n_{eff}^2 - \sin^2\theta}$$

#### Contact Splitting for Adhesion

In the Johnson–Kendall–Roberts picture, pull-off force of one spherical contact scales with tip radius. For a fixed apparent area divided into $n$ contacts, tip radius scales as $1/\sqrt n$ and total adhesion therefore scales approximately as $\sqrt n$. This motivates the fine-tipped fibrillar hierarchies seen in geckos.

#### Vat Photopolymerization Working Curve

The Jacobs working curve relates cure depth $C_d$ to exposure:

$$C_d = D_p\ln\!\left(\frac{E_{max}}{E_c}\right)$$

where $D_p$ is the resin penetration depth, $E_{max}$ the peak exposure at the surface, and $E_c$ the critical exposure for gelation. Grayscale exposure modulates $E_{max}$ pixel by pixel, which changes cure depth and conversion and hence local stiffness.

#### Ink Rheology for Extrusion

Direct ink writing uses yield-stress, shear-thinning inks, commonly described by the Herschel–Bulkley model:

$$\tau = \tau_y + K\dot\gamma^{\,n}$$

with yield stress $\tau_y$, consistency $K$, and flow index $n<1$ for shear-thinning. For a power-law fluid in a cylindrical nozzle of radius $R$ at volumetric flow $Q$, the wall shear rate is

$$\dot\gamma_w = \frac{3n+1}{4n}\cdot\frac{4Q}{\pi R^3}$$

A rough shape-retention check requires $\tau_y \gtrsim \rho g H$ for an unsupported feature of height $H$. For nano-rods such as cellulose nanocrystals, alignment depends on the Péclet number $Pe = \dot\gamma/D_r$ (with $D_r$ the rotational diffusivity). Micron-scale fibres are dominated by flow kinematics rather than Brownian motion.

#### Energy Absorption

$$W = \int_0^{\varepsilon_d}\sigma\,d\varepsilon \qquad SEA = \frac{W}{\rho}$$

where $\varepsilon_d$ is the densification strain and $SEA$ the specific energy absorption.

### Fabrication Routes

#### Vat Photopolymerization (SLA, DLP, Micro-Stereolithography)

A liquid photopolymer is cured by patterned light. Projection micro-stereolithography and DLP expose a full layer at once, with features down to a few micrometres in specialized systems and tens of micrometres in common systems.

- **Bioinspired use:** microlattices, hierarchical pillar arrays, shell-like architectures, and grayscale-graded stiffness (Kuang et al., *Science Advances*, 2019, demonstrated grayscale DLP for highly graded materials). Polymer microlattices produced this way underpinned early ultralight, ultrastiff metamaterial work (Zheng et al., *Science*, 2014).
- **Constraints:** trapped resin in closed cells, limited multimaterial capability, shrinkage and stair-stepping, and brittle or low-toughness resins unless toughened.

#### Two-Photon Polymerization (2PP)

A femtosecond laser focused into photoresin triggers polymerization only where the two-photon absorption threshold is exceeded. Since the absorption rate scales with intensity squared, voxels can be smaller than the diffraction limit, with lateral voxel dimensions around 0.1–1 µm typical (instrument dependent) and axially elongated voxels.

- **Bioinspired use:** nanolattices, photonic structures, gecko-like fibrillar adhesives, and scaffolds. 2PP polymer scaffolds coated by atomic layer deposition (ALD) and then etched to leave hollow ceramic tubes gave ceramic nanolattices with wall thicknesses of tens of nanometres (Meza et al., *Science*, 2014; Bauer et al., *PNAS*, 2014). Pyrolysis of 2PP scaffolds has produced glassy-carbon nanolattices with large linear shrinkage (Bauer et al., *Nature Materials*, 2016).
- **Constraints:** small build volumes (typically sub-mm³ to a few mm³ at high resolution), slow throughput, stitching artifacts between write fields, and limited material palette.

#### Direct Ink Writing (DIW) and Robocasting

A paste or ink is extruded through a nozzle (roughly 1 µm to 1 mm) and solidifies by rheology, evaporation, gelation, or light.

- **Fibre and platelet alignment:** shear in the nozzle aligns anisotropic fillers along the print path. This produced balsa-wood-inspired lightweight cellular composites with aligned silicon carbide whiskers (Compton and Lewis, *Advanced Materials*, 2014). Rotating the nozzle or the stage varies fibre orientation in the build plane (Raney et al., *PNAS*, 2018).
- **Field-assisted alignment:** weak magnetic fields align magnetized platelets (Erb et al., *Science*, 2012, for slip casting; Kokkinis et al., *Nature Communications*, 2015, and Martin et al., *Nature Communications*, 2015, for printing).
- **Ceramics and hydrogels:** concentrated ceramic inks are printed then debound and sintered. Hydrogel inks are used for biological structures.
- **Constraints:** nozzle clogging (as a rule of thumb, nozzle diameter should be several to ten times the largest particle or fibre dimension), die swell that perturbs alignment, and sagging of unsupported spans.

#### Material Jetting (PolyJet-type)

Droplets of photopolymer are deposited and cured, with voxel-level placement of different materials. In-plane drop pitch is on the order of tens of micrometres and layer thickness around 14–30 µm, depending on the system.

- **Bioinspired use:** rigid platelets in soft matrix for nacre-like composites (Dimas et al., *Advanced Functional Materials*, 2013), gradient interfaces, and digital materials with intermediate stiffness obtained by interlacing droplets.
- **Constraints:** limited material set, material mixing at voxel interfaces, and photopolymer ageing and creep.

#### Powder Bed Fusion (PBF) of Metals and Polymers

A laser or electron beam selectively fuses powder layers. The practical minimum strut size is typically a few hundred micrometres for metals.

- **Bioinspired use:** trabecular-like and TPMS lattices in titanium alloys for implants and lightweight structures. A **TPMS** (triply periodic minimal surface) is a periodic surface of zero mean curvature, such as the gyroid, that divides space into two interpenetrating channel networks and can be thickened into self-supporting sheets or networks.
- **Constraints:** as-built surface roughness on struts, powder trapping in closed cells, residual stress, and fatigue sensitivity to defects. Post-processing such as stress relief, hot isostatic pressing, and surface finishing is often required.

#### Melt Electrowriting and Electrohydrodynamic Printing

A polymer melt or solution is drawn into a fine jet by an electric field and deposited with stage motion, giving fibres of roughly 1–50 µm in diameter. It is used for fibre-scale scaffolds that resemble extracellular matrix architectures.

#### Bioprinting and Biofabrication

Cell-laden bioinks are deposited by extrusion, inkjet, laser-assisted, or light-based methods. Embedded printing in a support bath (for example FRESH, Hinton et al., *Science Advances*, 2015) allows soft hydrogel structures to be printed. Sacrificial (fugitive) inks printed and later removed can create vascular-like channels within a matrix. Shear stress and light dose must be controlled to preserve cell viability.

#### Liquid-Crystal and Shape-Morphing Systems (4D Printing)

Printing liquid crystal elastomer inks aligns the nematic director along the print path, so heating or other stimuli produce programmed deformation (Kotikian et al., *Advanced Materials*, 2018). Aligned cellulose fibril hydrogels (see above) provide a plant-inspired humidity-driven analogue.

#### Ice Templating and Hybrid Routes

Freeze casting grows aligned ice crystals that template lamellar porosity, producing nacre-like ceramics after infiltration and sintering (Deville et al., *Science*, 2006; Bouville et al., *Nature Materials*, 2014). It is not AM in itself, but it is frequently combined with AM molds, scaffolds, or infiltrated printed preforms.

### Hybrid and Field-Assisted Strategies

| Strategy | Mechanism | Scale controlled | Notes |
| --- | --- | --- | --- |
| Shear alignment | Nozzle flow orients rods and fibres | µm to mm | Depends on ink rheology and nozzle geometry |
| Magnetic alignment | Magnetized platelets rotate to field | µm to mm | Requires magnetic coating or intrinsic susceptibility |
| Acoustic patterning | Standing waves gather particles at nodes | 10 µm to mm | Pattern period set by wavelength |
| Electric field (dielectrophoresis) | Polarizable particles migrate and align | µm | Needs suitable dielectric contrast |
| Self-assembly in ink | Block copolymers, colloids, cellulose nanocrystals order spontaneously | nm to µm | Order can be preserved by rapid cure |
| Grayscale light | Spatially varying cure depth and conversion | 10 µm to cm | Needs calibration of intensity-to-property mapping |
| Post-deposition coating | ALD, electroless plating, sputtering | nm | Conformal on complex lattices |

### Materials Systems

- **Polymers:** acrylates, thiol-ene resins, epoxies, and elastomers. Toughened or dual-network resins improve damage tolerance.
- **Hydrogels:** alginate, gelatin methacryloyl (GelMA), collagen, silk fibroin, and cellulose-based gels.
- **Ceramics:** alumina, zirconia, hydroxyapatite, bioactive glasses, and polymer-derived ceramics. Typical debinding and sintering linear shrinkage is on the order of 15–25%, depending on solids loading.
- **Metals:** Ti-6Al-4V, 316L stainless steel, and biodegradable magnesium alloys for implants.
- **Fillers:** carbon or glass fibres, SiC whiskers, alumina platelets, cellulose nanocrystals, and magnetic nanoparticles.

### Design Workflow

```mermaid
flowchart TD
    A["Biological model<br/>nacre, bone, wood, cuticle"] --> B["Multiscale characterization<br/>micro-CT, SEM, SAXS, nanoindentation"]
    B --> C["Abstraction<br/>identify mechanism and governing length scales"]
    C --> D["Computational design<br/>unit cells, gradients, FEA, topology optimization"]
    D --> E{"Process selection<br/>resolution, material, volume"}
    E --> F["Macro and meso AM<br/>PBF, DIW, jetting, vat photopolymerization"]
    E --> G["Micro and nano AM<br/>2PP, micro-SL, MEW, EHD"]
    F --> H["Post-processing<br/>debinding, sintering, HIP, coatings, etching"]
    G --> H
    H --> I["Testing and validation<br/>mechanical, functional, microstructural"]
    I -->|"gap versus target"| D
    I --> J["Qualified design"]
```

```mermaid
flowchart TD
    S["Target feature size and part size"] --> Q1{"Smallest feature below 1 µm?"}
    Q1 -->|"Yes"| P1["2PP, FEBID, or self-assembly plus coating"]
    Q1 -->|"No"| Q2{"Smallest feature 1 to 50 µm?"}
    Q2 -->|"Yes"| P2["micro-SL, fine-nozzle DIW, or MEW"]
    Q2 -->|"No"| Q3{"Voxel-level multimaterial gradients needed?"}
    Q3 -->|"Yes"| P3["Material jetting or grayscale DLP"]
    Q3 -->|"No"| Q4{"Metal or load-bearing lattice?"}
    Q4 -->|"Yes"| P4["Laser or electron-beam PBF"]
    Q4 -->|"No"| P5["DIW with aligned fillers, FFF, or vat photopolymerization"]
```

#### Computational Tools and Methods

- **Geometry generation:** implicit modelling (level-set and TPMS fields), parametric lattice generators, and Voronoi or stochastic networks.
- **Multiscale modelling:** representative volume element homogenization, beam-element lattice models, phase-field fracture, and coarse-grained molecular models for nanoscale interfaces. A commonly used rule of thumb for homogenization is that the unit cell should be much smaller than the macroscopic feature, often by a factor of roughly 5–10 or more [Inference: the required ratio depends on the response being modelled].
- **Optimization:** topology optimization, gradient-based parameter tuning, and machine-learning surrogate or inverse-design models trained on simulation or experiment.
- **Data formats:** STL carries only surface geometry. Voxel stacks (image slices), 3MF with extensions, and implicit or volumetric representations are better suited to gradients and multimaterial prints.

**Key Points**

- Identify the mechanism first, then choose which features of the biological model must be preserved at which scale.
- Design for the process: minimum feature size, overhangs, escape paths for powder or resin, and build-orientation anisotropy must be built into the model.

### Practical Examples

#### Example 1: Graded Gyroid Lattice Generator

This script builds a sheet-type gyroid whose wall thickness increases along $z$, mimicking a functionally graded cellular structure, and exports an STL file. Behavior may vary by library version, grid resolution, and the printer's minimum feature size.

```python
import numpy as np
from skimage import measure
import trimesh

L = 20.0            # cube edge, mm
N = 160             # voxels per edge
cell = 5.0          # gyroid unit-cell size, mm
k = 2.0 * np.pi / cell

ax = np.linspace(0.0, L, N)
X, Y, Z = np.meshgrid(ax, ax, ax, indexing="ij")

phi = (np.sin(k * X) * np.cos(k * Y)
       + np.sin(k * Y) * np.cos(k * Z)
       + np.sin(k * Z) * np.cos(k * X))

# Sheet-type gyroid: solid where |phi| < t. t grows along +Z -> thicker walls.
t = 0.15 + 0.75 * (Z / L)
field = np.abs(phi) - t            # negative = solid

# Pad with void so the surface closes at the cube faces
field = np.pad(field, 1, constant_values=1.0)
step = ax[1] - ax[0]
verts, faces, _, _ = measure.marching_cubes(field, level=0.0,
                                            spacing=(step, step, step))
verts -= step                      # undo the one-voxel pad offset

mesh = trimesh.Trimesh(vertices=verts, faces=faces)
print("watertight:", mesh.is_watertight)
print("solid volume fraction:", abs(mesh.volume) / L**3)
mesh.export("graded_gyroid.stl")
```

**Output**

The script prints whether the mesh is watertight and the overall solid volume fraction, then writes `graded_gyroid.stl`. Exact values depend on the parameters. Wall thickness is approximately $w \approx 2t/\lvert\nabla\phi\rvert$, and $\lvert\nabla\phi\rvert$ scales with $k$, so verify the resulting thickness against the printer's minimum feature size before printing. Use a finer grid if the mesh shows faceting.

#### Example 2: Bouligand Toolpath for Extrusion

This script writes G-code-style moves for a disk whose raster direction rotates by a fixed angle every layer. Pressure-driven DIW systems normally replace the `E` extrusion words with valve or pressure commands, and dialect, units, and extrusion mode vary by firmware, so adapt it before use on a real machine.

```python
import math

R = 10.0            # disk radius, mm
layers = 30
layer_h = 0.25      # mm
line_w = 0.40       # mm, approx. nozzle inner diameter
pitch = 0.60        # mm between raster lines
dphi = 15.0         # deg rotation per layer
feed = 300          # mm/min
syringe_d = 4.6     # mm, barrel inner diameter
A_syr = math.pi * (syringe_d / 2) ** 2
k_e = layer_h * line_w / A_syr   # plunger travel per mm of path

def rot(x, y, a):
    c, s = math.cos(a), math.sin(a)
    return x * c - y * s, x * s + y * c

g = ["G21", "G90", "M83"]        # mm, absolute XYZ, relative extrusion
for i in range(layers):
    theta = math.radians(i * dphi)
    g.append(f"G0 Z{(i + 1) * layer_h:.3f}")
    n = int(R / pitch)
    flip = False
    for j in range(-n, n + 1):
        d = j * pitch
        half = math.sqrt(max(R * R - d * d, 0.0))
        p0, p1 = (-half, d), (half, d)
        if flip:
            p0, p1 = p1, p0
        flip = not flip
        x0, y0 = rot(*p0, theta)
        x1, y1 = rot(*p1, theta)
        g.append(f"G0 X{x0:.3f} Y{y0:.3f}")
        length = math.hypot(x1 - x0, y1 - y0)
        g.append(f"G1 X{x1:.3f} Y{y1:.3f} E{length * k_e:.5f} F{feed}")

with open("bouligand_disk.gcode", "w") as f:
    f.write("\n".join(g))
```

**Output**

With the parameters shown, the 180° pitch is $p = (180/15)\times 0.25 = 3.0$ mm, so the 7.5 mm stack completes about 2.5 half-turns. A smaller $\Delta\varphi$ gives a finer helix and more uniform in-plane stiffness. A larger $\Delta\varphi$ gives a coarser helix with larger anisotropy variation.

#### Example 3: Nacre-Inspired Multimaterial Composite

An illustrative parameter set for a scaled-up, material-jetted staggered composite with rigid platelets and a soft interlayer:

| Parameter | Value | Rationale |
| --- | --- | --- |
| Platelet length $L$ | 4 mm | Scaled-up relative to natural nacre |
| Platelet thickness $h$ | 0.5 mm | Aspect ratio $\rho = 8$ |
| Mortar gap | 0.15 mm | Several voxels wide, to limit material mixing at interfaces |
| Stagger offset | $L/2$ | Matches the tension–shear chain assumption |
| Platelet volume fraction $\phi$ | about 0.74 | $(hL)/((h+0.15)(L+0.15))$ |

**Procedure**

1. Compute the target stiffness with the tension–shear chain model, using vendor-reported modulus values for the rigid and soft photopolymers (which vary with temperature, strain rate, and ageing).
2. Estimate $\rho_c = \sigma_p/\tau_y$. Choose $\rho$ below $\rho_c$ if pull-out and dissipation are preferred, or above it for strength.
3. Print tensile and single-edge-notch bending specimens in at least two build orientations to quantify anisotropy.
4. Compare against a monolithic rigid control and a layered (non-staggered) control to isolate the effect of staggering.

#### Example 4: Hierarchical Superhydrophobic Surface

**Process chain:** print a micropillar array by DLP, add nanoscale roughness by plasma treatment or nanoparticle deposition, then apply a low-surface-energy fluorinated silane coating.

For square-array pillars of diameter $d = 100$ µm at pitch $p = 200$ µm, the solid fraction is

$$f_s = \frac{\pi d^2}{4p^2} = \frac{\pi}{16} \approx 0.196$$

Assuming a flat-surface Young angle $\theta_Y = 110^\circ$ after coating, Cassie–Baxter gives

$$\cos\theta_{CB} = 0.196(\cos 110^\circ + 1) - 1 \approx -0.871 \;\Rightarrow\; \theta_{CB} \approx 150.6^\circ$$

This is an idealized estimate. Measured angles and hysteresis depend on pillar shape, nanoscale roughness, and whether the surface stays in the Cassie state under droplet impact or pressure, so measure advancing and receding angles and test robustness.

### Post-Processing and Nano-Features

- **Coating:** ALD gives conformal nanometre-thick ceramic or metal-oxide layers on lattices. Electroless or electroplating adds metal shells.
- **Etching and dealloying:** chemical or plasma etching removes sacrificial cores or adds nanoscale roughness. Etchants such as acids can be hazardous, so follow appropriate laboratory safety practice.
- **Thermal processing:** debinding and sintering for ceramics and metals, pyrolysis of polymer scaffolds to carbon, and hot isostatic pressing of metal parts to close internal porosity.
- **Surface finishing:** chemical or electrochemical polishing of metal lattice struts to reduce roughness, at the cost of strut thinning that must be allowed for in the design.
- **Biofunctionalization:** hydroxyapatite coatings and anodized titania nanotube layers on titanium implants to promote bone integration.

### Characterization and Validation

| Property | Method | Notes |
| --- | --- | --- |
| 3D geometry and porosity | Micro-CT | Compare as-built with CAD to quantify strut thickness error |
| Surface and microstructure | SEM, TEM, AFM | Check roughness, layer lines, particle or fibre orientation |
| Fibre or platelet orientation | Polarized light microscopy, SAXS and WAXS | Quantifies the orientation distribution |
| Local mechanical properties | Nanoindentation | Local modulus and hardness, useful for gradients |
| Bulk mechanics | Tension, compression, flexure, DMA | Report orientation and strain rate |
| Fracture and damage tolerance | Notched bending, J-integral, impact tests | Compare toughness against strength to test the strength–toughness trade-off |
| Energy absorption | Quasi-static and dynamic compression | Report plateau stress, densification strain, and SEA |
| Wetting | Goniometry (advancing, receding angles) | Hysteresis matters as much as static angle |
| Optical response | Spectrophotometry, goniometric reflectance | Angle dependence of structural colour |
| Adhesion | Pull-off and shear tests | Control preload and surface preparation |
| Biological response | In vitro cell assays | Needed for biomedical constructs |

**Key Points**

- Report replicate counts and variability, since printed specimens often show larger scatter than conventional materials.
- Compare against matched controls (monolithic, non-hierarchical, or non-graded versions) to attribute gains to the bioinspired feature.

### Defects, Limitations, and Troubleshooting

| Problem | Likely cause | Mitigation |
| --- | --- | --- |
| Interface delamination in multimaterial parts | Weak adhesion between dissimilar materials or incomplete cure | Interlocking interface geometry, gradient transition zones, adhesion-compatible chemistries |
| Voxel bleed or material mixing at interfaces | Droplet spreading in jetting | Allow several voxels per feature, increase minimum feature thickness |
| Trapped resin or powder in closed cells | No escape path | Add drain holes, use open-cell architectures |
| Stair-stepping and loss of fine detail | Layer thickness too large for curved features | Reduce layer height, orient the part, or use voxel-accurate slicing |
| Misaligned fibres in DIW | Die swell, low shear rate, or insufficient yield stress | Adjust nozzle geometry, speed, and ink rheology |
| Nozzle clogging | Filler too large relative to nozzle | Use fillers well below nozzle diameter, improve dispersion |
| Cracking or warping during sintering | Differential or anisotropic shrinkage | Slow thermal ramps, uniform solids loading, shrinkage compensation |
| Stitching marks in 2PP | Field boundaries between write regions | Overlap fields, adjust stage and galvo calibration |
| Rough, fatigue-prone metal struts | Partially fused powder and surface defects | Surface finishing, hot isostatic pressing, thicker struts |
| Collapse of Cassie state | Insufficient hierarchy or pillar spacing | Add nanoscale texture, reduce pitch, re-evaluate coating |

#### Current Limitations

- **Resolution–volume–throughput trade-off:** features below a micrometre are available only in small volumes at slow write speeds.
- **Material gap:** natural composites combine hard minerals and soft organics at the nanoscale, a range printable materials only partly cover.
- **Scale effects:** mechanisms seen at 1 µm (flaw tolerance, size-dependent strength) do not necessarily carry over to millimetre-scale printed analogues, so scaled-up models should be treated as mechanism demonstrators rather than predictions of nanoscale behaviour.
- **Standards:** terminology and process categories follow ISO/ASTM 52900, but test standards for hierarchical and graded structures are still limited.

### Frontier Directions

- **Volumetric additive manufacturing:** tomographic light projection cures an entire volume at once, avoiding layers and supports.
- **Inverse design and machine learning:** generative models and surrogates that propose architectures meeting target property combinations, then validated by printing.
- **Multimaterial scaling:** higher-throughput multimaterial and multi-nozzle systems for graded composites.
- **Engineered living and self-healing materials:** printed matrices that embed cells or healing chemistries.
- **Sustainable biomaterials:** printable inks from cellulose, chitin, and silk.

**Conclusion**

Bioinspired and multiscale fabrication translates mechanisms found in nacre, bone, wood, cuticle, sponges, and functional surfaces into engineered parts by controlling structure across length scales. Success depends on identifying the governing mechanism, modelling it with appropriate scaling laws, selecting a process (or process chain) whose resolution, material set, and build volume match the target, and validating against matched controls. Current limits in resolution–volume–throughput trade-offs and material palettes mean most parts are partial analogues of their biological models. Advances in volumetric printing, field-assisted alignment, and computational inverse design are steadily narrowing this gap.

**Related Topics**

- Mechanical metamaterials and TPMS lattice design
- Topology optimization and generative design for AM
- Two-photon polymerization and nanoscale 3D printing
- Direct ink writing rheology and ink formulation
- Multimaterial and voxel-based printing (digital materials)
- 4D printing and stimuli-responsive materials
- Bioprinting, vascularization, and tissue scaffolds
- Functional surface engineering (superhydrophobicity, drag reduction, adhesion)
- Hierarchical modelling and homogenization methods
- Machine learning for inverse design of architected materials
- Volumetric additive manufacturing
- Post-processing of ceramic and metal AM parts (debinding, sintering, HIP)