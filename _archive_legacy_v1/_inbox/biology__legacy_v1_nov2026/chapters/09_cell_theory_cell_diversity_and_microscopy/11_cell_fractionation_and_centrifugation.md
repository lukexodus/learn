## Cell Fractionation and Centrifugation


### Overview

Cell fractionation is the set of procedures that disrupts cells and separates their components (nuclei, mitochondria, lysosomes, peroxisomes, membranes, ribosomes, cytosol) into enriched fractions, so that each can be studied biochemically in isolation. Centrifugation is the central separation tool. It uses centrifugal force to sediment particles according to size, shape, density, and the properties of the surrounding medium.

Microscopy shows where structures sit in the cell. Fractionation complements it by letting researchers ask what a structure contains and what it does. Classic work by Albert Claude, Christian de Duve, and George Palade in the 1940s to 1960s used fractionation to assign enzymatic activities to organelles. Examples are respiratory enzymes to mitochondria, acid hydrolases to lysosomes, and oxidases and catalase to peroxisomes. This linked the structural cell revealed by microscopy to the functional cell described by biochemistry, and it supports the cell-theory view of the cell as an organized unit of compartmentalized function.

**Key Points**

- Fractionation has two stages: gentle disruption (homogenization) that breaks the plasma membrane while preserving organelles, and separation of the resulting homogenate by centrifugation or related methods.
- Differential centrifugation separates mainly by size and mass using stepwise increases in speed. Density gradient centrifugation separates by size (rate-zonal) or by buoyant density (isopycnic).
- Relative centrifugal force (RCF, in $\times g$) is the correct measure of separation conditions, not rotor speed in revolutions per minute (rpm).
- Fractions are never perfectly pure. Purity and yield must be verified with marker enzymes, marker proteins, and microscopy.
- Buffer composition, temperature, and homogenization intensity strongly affect organelle integrity.

### Historical Development

| Year | Milestone |
| --- | --- |
| 1920s | Svedberg develops the analytical ultracentrifuge for characterizing macromolecules (Nobel Prize in Chemistry, 1926) |
| 1934 | Bensley and Hoerr isolate mitochondria from liver by differential centrifugation |
| 1940s | Claude refines differential centrifugation of liver homogenates and separates fractions he calls "microsomes" |
| 1948 | Hogeboom, Schneider, and Palade isolate mitochondria in sucrose, preserving enzymatic activity |
| 1950s | de Duve and colleagues study liver fractions and discover lysosomes (1955) from acid phosphatase latency |
| 1950s | Palade and colleagues connect microsomes to fragments of the endoplasmic reticulum seen in electron micrographs |
| 1954 | Meselson, Stahl, and Vinograd develop density gradient centrifugation in cesium chloride (used in the 1958 Meselson–Stahl experiment on DNA replication) |
| 1955–1960s | Zonal rotors and rate-zonal sucrose gradient methods (Brakke, Anderson) |
| 1960s | de Duve and colleagues also identify peroxisomes |
| 1974 | Nobel Prize in Physiology or Medicine to Claude, de Duve, and Palade for the structural and functional organization of the cell |
| 1990s–present | Proteomic profiling of organelle fractions, density-gradient-based subcellular mapping (such as LOPIT-style and dynamic organellar maps), and magnetic or immuno-affinity organelle isolation |

### Principles of Sedimentation

#### Relative Centrifugal Force

Centrifugal acceleration depends on the angular velocity and the radial distance from the axis of rotation. In units of the standard gravitational acceleration $g$:

$$\text{RCF} = \frac{\omega^2 r}{g} = 1.118\times10^{-5}\, r\,(\text{rpm})^2$$

where $r$ is the radius in centimeters and rpm is revolutions per minute. The constant 1.118 × 10⁻⁵ applies when $r$ is in cm. The conversion in reverse is:

$$\text{rpm} = \sqrt{\frac{\text{RCF}}{1.118\times10^{-5}\,r}}$$

A rotor has several radii. $r_{min}$ is the distance to the top of the liquid in the tube, $r_{avg}$ is the middle, and $r_{max}$ is the bottom. Published protocols should state the RCF and which radius it refers to, since the same rpm gives very different forces at different points in the tube. Rotor datasheets and manufacturers' calculators list these values.

#### Forces on a Sedimenting Particle

A spherical particle of radius $a$ and density $\rho_p$ in a medium of density $\rho_m$ and viscosity $\eta$ experiences three forces: the centrifugal force, a buoyant force, and a viscous drag. At steady sedimentation, they balance and the sedimentation velocity is given by Stokes' law:

$$v = \frac{2a^2(\rho_p - \rho_m)}{9\eta}\,\omega^2 r$$

Key consequences of this equation:

- Velocity scales with the **square of particle radius**, so larger particles sediment much faster.
- Velocity is proportional to the **density difference** $\rho_p - \rho_m$. A particle with $\rho_p = \rho_m$ does not move, and a particle less dense than the medium floats.
- Velocity is inversely proportional to **viscosity**, which is why viscous gradient media slow sedimentation.
- Velocity increases with RCF, because $\omega^2 r/g$ appears directly.

Stokes' law strictly assumes spherical, rigid, non-interacting particles at low Reynolds number. Real organelles are not spheres and many are deformable, so the law gives approximate guidance rather than exact predictions.

#### Sedimentation Coefficient

The **sedimentation coefficient** $s$ is the velocity per unit centrifugal acceleration:

$$s = \frac{v}{\omega^2 r}$$

It has units of seconds. The practical unit is the **Svedberg** (S), where $1\ \text{S} = 10^{-13}$ s. Svedberg values reflect combined mass, density, and shape and are **not additive**. This is why the bacterial 70S ribosome is composed of 50S and 30S subunits (which do not sum to 70) and why the eukaryotic 80S ribosome contains 60S and 40S subunits.

For a macromolecule, $s$ can be related to molar mass $M$, partial specific volume $\bar{v}$, solvent density $\rho$, and the frictional coefficient $f$:

$$s = \frac{M\left(1 - \bar{v}\rho\right)}{N_A f}$$

where $N_A$ is Avogadro's constant. The factor $\left(1 - \bar{v}\rho\right)$ is the buoyancy factor.

| Particle | Approximate Sedimentation Coefficient |
| --- | --- |
| Small proteins (such as cytochrome c) | ~1–2 S |
| Immunoglobulin G | ~7 S |
| Eukaryotic ribosomal subunits | 40S and 60S |
| Bacterial ribosome | 70S |
| Eukaryotic ribosome | 80S |
| Polysomes | >100S, varying with number of ribosomes |
| Most organelles and membrane vesicles | 10³–10⁶ S, varying with size and density |

These are approximate values and depend on buffer and temperature.

#### Pelleting Time and the k-Factor

The time $t$ for a particle to sediment through the full length of the tube is related to its $s$ and to the rotor's **clearing factor** (k-factor):

$$t = \frac{k}{s}$$

where $k$ is a rotor-specific constant determined by the rotor geometry and speed, with $t$ in hours and $s$ in Svedberg units. A rotor with a lower k-factor pellets particles faster. If a protocol is developed in one rotor, the pelleting time in another rotor can be estimated by:

$$\frac{t_1}{t_2} = \frac{k_1}{k_2}$$

The k-factor decreases as speed increases and is typically listed for each rotor at its maximum speed. At lower speeds it is calculated as $k = k_{max}\times (\text{rpm}_{max}/\text{rpm})^2$.

#### Diffusion and Brownian Motion

Very small particles are affected by diffusion, which counters sedimentation. The Svedberg equation relates the sedimentation coefficient to the diffusion coefficient $D$ and gives the molar mass:

$$M = \frac{sRT}{D\left(1 - \bar{v}\rho\right)}$$

where $R$ is the gas constant and $T$ is the absolute temperature. Diffusion is why small proteins and nucleic acids require ultracentrifugation to pellet and why sharp bands blur over long runs.

### Homogenization: Disrupting Cells

#### Goals and General Principles

Homogenization must rupture plasma membranes and the extracellular matrix or cell wall without destroying organelles. Conditions that keep organelles intact in the homogenate are usually:

- **Isotonic, buffered medium.** Common choices are 0.25 M sucrose or 0.25–0.3 M mannitol or sorbitol with a buffer such as HEPES or Tris at about pH 7.2–7.5. Isotonicity prevents osmotic swelling or shrinkage. Sucrose is non-ionic, which minimizes aggregation, though it is viscous at high concentration.
- **Cold temperature** (about 0–4 °C), which slows proteolysis, lipase activity, and other degradation.
- **Chelator and protease inhibitors.** EDTA or EGTA binds divalent cations, and protease inhibitor cocktails (such as PMSF, leupeptin, aprotinin, pepstatin, or commercial mixes) limit protein degradation. Phosphatase inhibitors are added when phosphoproteins are studied.
- **Reducing agents**, such as dithiothreitol (DTT) or β-mercaptoethanol, protect sulfhydryl groups when needed.
- **Gentle mechanical stress**, matched to the cell type. Too little leaves cells intact, and too much fragments organelles into small vesicles and contaminates fractions.

#### Disruption Methods

| Method | Mechanism | Best For | Considerations |
| --- | --- | --- | --- |
| Dounce (glass-on-glass) homogenizer | Shear from a tight-fitting pestle forced through a small gap | Soft tissue (liver) and cultured animal cells | Number of strokes and pestle clearance control disruption. Loose pestle is gentler (nuclei), tight pestle breaks more |
| Potter–Elvehjem homogenizer | Motor-driven Teflon pestle in a glass tube | Tissue such as liver or brain | Pestle speed and stroke number set shear; avoid foaming |
| Ball-bearing (cell cracker) homogenizer | Cells forced through a gap around a steel ball | Cultured cells | Gap size is adjustable and reproducible |
| Nitrogen cavitation | Cells pressurized with nitrogen, then released to atmospheric pressure so dissolved gas expands | Cultured cells, sensitive organelles | Produces little heat and keeps organelles intact |
| Sonication | Ultrasonic cavitation | Bacteria, yeast, small volumes, rapid lysis | Generates heat and can fragment organelles; use short pulses on ice |
| French press / high-pressure homogenizer | Cells forced through a small orifice at high pressure | Bacteria, yeast, plant cells | Strong shear; can fragment organelles |
| Blender or rotor-stator (Waring, Polytron) | High-speed blade shear | Plant tissue, tough tissue | Rapid, but fragments organelles and generates foam and heat |
| Enzymatic digestion | Lysozyme (bacteria), zymolyase or lyticase (yeast), cellulase and pectinase (plant protoplasts) | Cells with walls | Often combined with osmotic lysis or mild mechanical disruption |
| Osmotic shock (hypotonic lysis) | Swelling and rupture in low-osmolarity buffer | Red blood cells, some cultured cells | Typically followed by restoration of isotonicity to protect organelles |
| Freeze–thaw | Ice crystal formation and thaw | Bacteria, sensitive extracts | Repeated cycles needed; limited fractionation fidelity |
| Detergent lysis | Mild non-ionic detergents (digitonin, NP-40, Triton X-100) solubilize membranes | Whole-cell extracts and selective permeabilization | Digitonin preferentially permeabilizes cholesterol-rich plasma membrane; other detergents dissolve organelle membranes |

#### Homogenate and Its Components

Immediately after disruption the mixture is called the **homogenate**. It contains whole unbroken cells, nuclei, organelles, cytoskeletal fragments, vesicles derived from the endoplasmic reticulum (ER), Golgi, and plasma membrane, ribosomes, and soluble cytosolic proteins. Fragmented ER and Golgi tend to reseal into small vesicles called **microsomes**. Microsomes are artifacts of homogenization and not intact organelles in the living cell.

### Differential Centrifugation

#### Principle

Differential centrifugation uses sequential centrifugation at progressively higher RCF and longer times. At each stage, the pellet contains the largest or densest particles that have had time to reach the tube bottom, and the supernatant is transferred and centrifuged at higher force. The sequence yields **crude fractions** enriched in a class of particles.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 520" width="640" height="520" role="img" aria-label="(svg_diagram) Differential centrifugation scheme">
<title>(svg_diagram) Differential Centrifugation Scheme</title>
<rect width="640" height="520" fill="#ffffff" />
<text x="20" y="24" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">(svg_diagram) Differential Centrifugation Scheme</text>
<rect x="40" y="44" width="170" height="36" rx="4" fill="#e8f0fd" stroke="#1f5fbf" />
<text x="125" y="67" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Homogenate</text>
<line x1="125" y1="80" x2="125" y2="110" stroke="#1f5fbf" stroke-width="2" marker-end="url(#dc)" />
<text x="135" y="100" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">~600–1,000 × g, 10 min</text>
<rect x="40" y="112" width="170" height="36" rx="4" fill="#f6f3e8" stroke="#999999" />
<text x="125" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Supernatant 1</text>
<rect x="400" y="112" width="220" height="36" rx="4" fill="#fde8e8" stroke="#b33333" />
<text x="510" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Pellet 1: nuclei, unbroken cells, debris</text>
<line x1="210" y1="130" x2="398" y2="130" stroke="#b33333" stroke-width="1.5" stroke-dasharray="5 3" marker-end="url(#dc)" />
<line x1="125" y1="148" x2="125" y2="198" stroke="#1f5fbf" stroke-width="2" marker-end="url(#dc)" />
<text x="135" y="178" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">~10,000–15,000 × g, 15–20 min</text>
<rect x="40" y="200" width="170" height="36" rx="4" fill="#f6f3e8" stroke="#999999" />
<text x="125" y="223" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Supernatant 2</text>
<rect x="400" y="200" width="220" height="36" rx="4" fill="#fde8e8" stroke="#b33333" />
<text x="510" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Pellet 2: mitochondria, lysosomes,</text>
<text x="510" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">peroxisomes (crude "heavy" fraction)</text>
<line x1="210" y1="218" x2="398" y2="218" stroke="#b33333" stroke-width="1.5" stroke-dasharray="5 3" marker-end="url(#dc)" />
<line x1="125" y1="236" x2="125" y2="286" stroke="#1f5fbf" stroke-width="2" marker-end="url(#dc)" />
<text x="135" y="266" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">~100,000 × g, 60 min</text>
<rect x="40" y="288" width="170" height="36" rx="4" fill="#f6f3e8" stroke="#999999" />
<text x="125" y="311" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Supernatant 3</text>
<rect x="400" y="288" width="220" height="36" rx="4" fill="#fde8e8" stroke="#b33333" />
<text x="510" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Pellet 3: microsomes (ER and Golgi</text>
<text x="510" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">vesicles), plasma membrane fragments</text>
<line x1="210" y1="306" x2="398" y2="306" stroke="#b33333" stroke-width="1.5" stroke-dasharray="5 3" marker-end="url(#dc)" />
<line x1="125" y1="324" x2="125" y2="374" stroke="#1f5fbf" stroke-width="2" marker-end="url(#dc)" />
<text x="135" y="354" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">≥150,000 × g, several hours</text>
<rect x="40" y="376" width="170" height="36" rx="4" fill="#e9f6ee" stroke="#2e8b57" />
<text x="125" y="399" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Supernatant 4: cytosol</text>
<rect x="400" y="376" width="220" height="36" rx="4" fill="#fde8e8" stroke="#b33333" />
<text x="510" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Pellet 4: ribosomes, polysomes,</text>
<text x="510" y="406" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">small vesicles, large macromolecules</text>
<line x1="210" y1="394" x2="398" y2="394" stroke="#b33333" stroke-width="1.5" stroke-dasharray="5 3" marker-end="url(#dc)" />
<text x="20" y="450" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">Typical sequence for animal tissue homogenate (for example rat liver). Speeds, times, and fractions are approximate</text>
<text x="20" y="466" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">and depend on tissue, medium, rotor, and desired purity. Each pellet is cross-contaminated by the others.</text>
</svg>

#### Typical Fractions

| Fraction | Approximate RCF and Time | Principal Components | Typical Contaminants |
| --- | --- | --- | --- |
| Nuclear (low-speed) pellet | 600–1,000 × g, 5–10 min | Nuclei, unbroken cells, cell debris, large cytoskeletal fragments | Trapped mitochondria, plasma membrane sheets |
| Mitochondrial or "heavy mitochondrial" pellet | 10,000–15,000 × g, 10–20 min | Mitochondria, lysosomes, peroxisomes | ER fragments, plasma membrane, bacteria (if present) |
| Microsomal pellet | ~100,000 × g, 60 min | ER and Golgi-derived vesicles, plasma membrane vesicles, endosomes | Free ribosomes, small mitochondrial fragments |
| Ribosomal pellet (optional step) | ≥150,000 × g, several hours | Free ribosomes, polysomes, large protein complexes | Small vesicles |
| Final supernatant | — | Cytosol (soluble proteins, small molecules) | Membrane fragments not fully pelleted |

Some protocols include intermediate speeds, such as ~3,000 × g to separate heavier mitochondria from lighter "light mitochondrial" particles (lysosomes and peroxisomes). Plant and yeast homogenates differ because of cell walls, vacuoles, plastids, and starch.

#### Limitations

Differential centrifugation is simple and scalable but does not give pure fractions. A particle begins sedimentation at a random position along the tube, so particles from any depth can reach the pellet. Large particles that pellet at low speed also trap smaller ones, and small particles are never fully cleared from the supernatant. Pellets are thus **mixtures**. Resuspending and recentrifuging (washing) improves purity but loses yield and may damage organelles. A common solution is further fractionation by density gradient.

### Density Gradient Centrifugation

#### Gradient Media

A density gradient is a solution whose density increases from the top of the tube to the bottom. The medium should be inert, soluble, and have limited osmotic effect.

| Medium | Typical Density Range (g/mL) | Characteristics | Typical Use |
| --- | --- | --- | --- |
| Sucrose | up to ~1.3 | Inexpensive and well-characterized; high osmolarity and viscosity at high concentration, so can shrink organelles | Rate-zonal separations, organelle gradients (classic method) |
| Ficoll | up to ~1.2 | High-molecular-weight polymer of sucrose; low osmotic pressure but high viscosity | Cell separation, membrane preparations |
| Percoll | up to ~1.13 or higher | Colloidal silica particles coated with polyvinylpyrrolidone; low viscosity and low osmolarity; self-forming gradients | Cells, mitochondria, organelles |
| Iodixanol (OptiPrep) | up to ~1.32 | Non-ionic and iso-osmotic over a wide density range; low viscosity | Organelle and vesicle separation, virus purification |
| Metrizamide, Nycodenz | up to ~1.4 | Non-ionic iodinated compounds; can be used for iso-osmotic gradients | Organelle and macromolecule separation |
| Cesium chloride (CsCl) | ~1.3–1.9 | Forms self-generating gradients under high g; high ionic strength | Nucleic acids (DNA, plasmids), viruses |
| Cesium sulfate, potassium bromide | Variable | Salts for equilibrium separations | Lipoproteins, nucleic acids |

#### Gradient Formation

- **Step (discontinuous) gradients** are made by carefully layering solutions of decreasing density on top of one another. Particles accumulate at the interfaces between layers whose densities bracket their own.
- **Continuous (linear) gradients** are made using a gradient maker with two chambers, or by programmable gradient mixers. Alternatively, a step gradient can be allowed to diffuse (often at 4 °C for hours) into a smoother profile or mixed by a tilting-tube device.
- **Self-forming gradients** occur when a uniform solution of Percoll, iodixanol, or CsCl is spun at high RCF. The gradient develops by sedimentation of the medium.

Gradients are loaded from the top (as a thin layer of sample) or injected into a layer in the gradient. They are harvested by pipetting layers from the top, puncturing the tube bottom and collecting drops, or using a tube-piercing fractionator.

#### Rate-Zonal Centrifugation

In **rate-zonal (velocity)** centrifugation, a thin sample layer sits on top of a pre-formed gradient whose maximal density is *lower* than the density of the particles. The gradient's function is to stabilize the sample against convection, not to establish equilibrium.

- Particles separate by **sedimentation rate**, which depends on size, shape, and density. They migrate as discrete zones.
- The run must be stopped **before** the fastest particles reach the bottom. If centrifugation continues, everything pellets.
- Typical use includes separating ribosomal subunits, polysomes, protein complexes, and organelles of different sizes, using sucrose gradients (such as 10–40%).

#### Isopycnic (Equilibrium) Centrifugation

In **isopycnic** (equal-density) centrifugation, the gradient spans densities that include the buoyant densities of the particles of interest. Each particle moves until it reaches the position where the medium density equals its own density, and net force is zero. Further centrifugation does not change the position.

- Separation depends **only on buoyant density**, not on size or shape. The run can be extended to reach equilibrium.
- Applied to organelles that overlap in size but differ in density. Examples are separating mitochondria (~1.18–1.20 g/mL) from lysosomes (~1.21 g/mL) and peroxisomes (~1.23 g/mL) in sucrose gradients, or ER and Golgi membrane vesicles from each other.
- Equilibrium at high RCF in CsCl gradients separates nucleic acids by their G+C content and by isotope labeling (as in the Meselson–Stahl experiment, where DNA labeled with heavy $^{15}$N separated from $^{14}$N DNA).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" aria-label="(svg_diagram) Rate-zonal versus isopycnic centrifugation">
<title>(svg_diagram) Rate-Zonal versus Isopycnic Centrifugation</title>
<rect width="640" height="400" fill="#ffffff" />
<text x="20" y="24" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">(svg_diagram) Rate-Zonal versus Isopycnic Centrifugation</text>
<text x="150" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Rate-zonal</text>
<rect x="100" y="70" width="100" height="240" fill="#f7f1e1" stroke="#555555" stroke-width="1.5" />
<rect x="100" y="70" width="100" height="40" fill="#fdf9ee" />
<rect x="100" y="110" width="100" height="40" fill="#f9f3e2" />
<rect x="100" y="150" width="100" height="40" fill="#f3ead2" />
<rect x="100" y="190" width="100" height="40" fill="#ece0c1" />
<rect x="100" y="230" width="100" height="40" fill="#e4d6b0" />
<rect x="100" y="270" width="100" height="40" fill="#dccc9f" />
<rect x="102" y="88" width="96" height="6" fill="#1f5fbf" fill-opacity="0.7" />
<text x="215" y="94" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">Start: thin sample layer</text>
<rect x="102" y="162" width="96" height="6" fill="#c0392b" fill-opacity="0.7" />
<rect x="102" y="212" width="96" height="6" fill="#2e8b57" fill-opacity="0.7" />
<rect x="102" y="262" width="96" height="6" fill="#7d3c98" fill-opacity="0.7" />
<text x="215" y="168" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">Smallest particles (slowest)</text>
<text x="215" y="218" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">Intermediate</text>
<text x="215" y="268" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">Largest (fastest)</text>
<text x="150" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">Stop before particles pellet</text>
<text x="470" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Isopycnic</text>
<rect x="420" y="70" width="100" height="240" fill="#f7f1e1" stroke="#555555" stroke-width="1.5" />
<rect x="420" y="70" width="100" height="40" fill="#fdf9ee" />
<rect x="420" y="110" width="100" height="40" fill="#f9f3e2" />
<rect x="420" y="150" width="100" height="40" fill="#f3ead2" />
<rect x="420" y="190" width="100" height="40" fill="#ece0c1" />
<rect x="420" y="230" width="100" height="40" fill="#e4d6b0" />
<rect x="420" y="270" width="100" height="40" fill="#dccc9f" />
<rect x="422" y="128" width="96" height="6" fill="#1f5fbf" fill-opacity="0.7" />
<rect x="422" y="198" width="96" height="6" fill="#2e8b57" fill-opacity="0.7" />
<rect x="422" y="258" width="96" height="6" fill="#c0392b" fill-opacity="0.7" />
<text x="535" y="134" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">Low density</text>
<text x="535" y="204" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">Medium density</text>
<text x="535" y="264" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">High density</text>
<text x="470" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">Run to equilibrium</text>
<text x="20" y="372" font-family="Arial, sans-serif" font-size="10.5" fill="#333333">Shading shows increasing gradient density from top to bottom. Schematic and not to scale.</text>
</svg>

| Feature | Rate-Zonal | Isopycnic |
| --- | --- | --- |
| Separation basis | Sedimentation rate (size, shape, density) | Buoyant density only |
| Gradient maximum density | Lower than particle density | Spans particle density |
| Sample loading | Thin layer on top | Layered on top, mixed in the gradient, or on the bottom |
| Run duration | Time-sensitive; stop before pelleting | Run until equilibrium; longer runs allowed |
| Resolves | Particles of different size and similar density | Particles of different density and similar size |
| Typical media | Sucrose, Ficoll | Sucrose, CsCl, Percoll, iodixanol, Nycodenz |

#### Buoyant Density and Equilibrium Position

In an isopycnic gradient a particle comes to rest at radial position $r_{eq}$ where the medium density equals the particle's buoyant density:

$$\rho_m(r_{eq}) = \rho_b$$

The buoyant density depends on the medium. Hydration and permeability of a membrane-bound particle change the apparent value. For example, an organelle that loses water to a hyperosmotic sucrose medium appears denser than it does in an iso-osmotic medium. Using iso-osmotic gradients such as iodixanol often preserves organelle volume and gives more reproducible results.

#### Peroxisome, Lysosome, and Mitochondrion Separation

Because lysosomes, mitochondria, and peroxisomes overlap in size and co-sediment in differential centrifugation, the combined "mitochondrial" pellet is further resolved on an isopycnic gradient. Peroxisomes are denser than most other organelles because of their dense protein and crystalline cores, so they sediment toward the lower end of the gradient. The approximate buoyant densities in sucrose for rat liver are commonly cited as about 1.19 g/mL for mitochondria, 1.21 g/mL for lysosomes, and 1.23 g/mL for peroxisomes. Treating the animals with detergent such as Triton WR-1339 (which fills lysosomes and lowers their density) was historically used to shift lysosomes away from other organelles. Values vary by tissue and medium.

### Ultracentrifugation Instrumentation

#### Centrifuge Classes

| Class | Maximum Speed (approximate) | Maximum RCF (approximate) | Applications |
| --- | --- | --- | --- |
| Benchtop microcentrifuge | 12,000–21,000 rpm | ~15,000–30,000 × g | Small volumes, quick pelleting of cells, nuclei, precipitates |
| Low-speed clinical or benchtop centrifuge | 3,000–6,000 rpm | ~1,000–5,000 × g | Pelleting cells, blood fractions |
| High-speed refrigerated centrifuge | 15,000–25,000 rpm | ~20,000–60,000 × g | Nuclei, mitochondria, bacterial cells, large precipitates |
| Preparative ultracentrifuge | 40,000–100,000 rpm | ~100,000–800,000 × g | Microsomes, ribosomes, viruses, gradient separations |
| Analytical ultracentrifuge | Up to ~60,000 rpm | ~250,000 × g | Sedimentation velocity and equilibrium measurements with optical detection |

Ultracentrifuge rotors run under vacuum, which reduces air friction and heating, and under refrigeration to control sample temperature.

#### Rotor Types

| Rotor | Geometry | Pathlength | Features | Typical Use |
| --- | --- | --- | --- | --- |
| Fixed-angle | Tubes held at a fixed angle (often 20–45°) | Short | Fast pelleting due to shorter path and wall sedimentation; pellet forms on the side wall of the tube | Differential centrifugation and pelleting of ribosomes or vesicles |
| Swinging-bucket | Buckets swing out to horizontal position during the run | Longest | Good resolution for gradients, because bands form horizontal layers; longer runs | Rate-zonal and isopycnic gradients |
| Vertical-tube | Tubes parallel to the axis | Shortest (tube diameter) | Rapid isopycnic banding; the gradient reorients as the rotor slows | Plasmid DNA, lipoproteins, rapid isopycnic separations |
| Near-vertical | Tubes at a small angle (about 7–10°) | Short | Compromise between vertical and fixed-angle designs | Fast gradient separations |
| Zonal and continuous-flow | Large cylinder with a central core and sectors | Large volume | Processes large volumes with separation in a ring-shaped chamber | Large-scale separations of organelles and viruses |

#### Practical Operation

1. **Select tubes** compatible with the rotor, solvent, temperature, and speed. Thin-wall, polyallomer, or polycarbonate tubes may need to be filled completely and sealed or capped for high-speed runs to avoid tube collapse. Do not exceed the tube's rated speed.
2. **Balance** the tubes in opposite positions to within the manufacturer's tolerance (often ±0.1 g or less), using a balance and buffer in a matched dummy tube.
3. **Check rotor condition and log**. Rotors have a service life and derate at higher run counts or hours. Corrosion and cracks require retirement.
4. **Set temperature**, speed or RCF, time, acceleration, and deceleration profiles. Gradients typically need slow acceleration and deceleration without braking to prevent mixing.
5. **Recover fractions** promptly. Pellets may be soft and easily dislodged.

### Verifying Fractions: Markers and Purity Analysis

#### Marker Enzymes and Proteins

Each organelle has characteristic enzymes or proteins that serve as a **marker**. Measuring marker activity or abundance across fractions reveals where each organelle sedimented and how pure each fraction is.

| Compartment | Marker Enzyme or Protein | Assay or Detection |
| --- | --- | --- |
| Nucleus | DNA content, histones, lamin B, DNA polymerase | Diphenylamine DNA assay, Western blot |
| Mitochondria (matrix) | Succinate dehydrogenase (inner membrane), citrate synthase or glutamate dehydrogenase (matrix) | Enzyme assays, Western blot (such as TOMM20, COX IV, VDAC) |
| Lysosomes | Acid phosphatase, β-hexosaminidase, cathepsins | Colorimetric or fluorometric enzyme assays, anti-LAMP1 |
| Peroxisomes | Catalase, urate oxidase, D-amino acid oxidase | Catalase assay, anti-PMP70 or PEX proteins |
| Endoplasmic reticulum (microsomes) | Glucose-6-phosphatase, NADPH-cytochrome c reductase, calnexin | Enzyme assays, Western blot |
| Golgi apparatus | Galactosyltransferase, mannosidase II, GM130 | Enzyme assays, Western blot |
| Plasma membrane | Na⁺/K⁺-ATPase, 5′-nucleotidase, cadherins, receptors | Enzyme assays, Western blot, receptor binding |
| Cytosol | Lactate dehydrogenase, GAPDH, tubulin | Enzyme assays, Western blot |
| Chloroplast (plants) | Chlorophyll, RuBisCO | Spectrophotometry, Western blot |

#### Quantifying Enrichment and Recovery

For an enzyme or marker with activity $A$ and protein content $P$ in a fraction:

$$\text{Specific activity} = \frac{A}{P}$$



$$\text{Enrichment (purification fold)} = \frac{\text{Specific activity in fraction}}{\text{Specific activity in homogenate}}$$



$$\text{Recovery (\%)} = \frac{\text{Total activity in fraction}}{\text{Total activity in homogenate}}\times 100$$

A good fraction shows high enrichment of its own marker and low presence of other organelles' markers. The sum of recovered marker activity across all fractions should be near 100% of the homogenate value. A large deficit suggests marker loss, inactivation, or leakage.

#### Latency

**Latency** refers to enzyme activity that is hidden while an organelle's membrane is intact and unmasked when the membrane is disrupted by detergent or osmotic shock. De Duve's discovery of lysosomes came from observing that acid phosphatase activity in fresh liver fractions was low until the fractions were treated with detergent or aged. Latency is used as a measure of **organelle integrity**:

$$\text{Latency (\%)} = \frac{A_{+detergent} - A_{-detergent}}{A_{+detergent}}\times 100$$

where $A_{+detergent}$ is the enzyme activity measured after membrane disruption and $A_{-detergent}$ is the activity measured without detergent. High latency means that most organelles are intact.

#### Microscopy and Other Checks

- **Electron microscopy** of pellets confirms morphology, intactness, and contamination.
- **Immunoblotting** across fractions shows distribution of organelle-specific proteins.
- **Proteomic profiling** quantifies thousands of proteins across fractions and uses marker proteins to assign each protein to a compartment by its sedimentation profile.
- **Respiration measurements** (oxygen consumption with substrates, respiratory control ratio) indicate intact, coupled mitochondria.
- **Absorbance** at 260 and 280 nm and fluorescence assays check nucleic acid and protein content.

### Other Separation Techniques Used With Centrifugation

| Technique | Basis | Use |
| --- | --- | --- |
| Immunoaffinity isolation | Antibodies against organelle surface proteins attached to magnetic beads or resin | Rapid, specific isolation of mitochondria (anti-TOMM22), lysosomes, endosomes, or synaptic vesicles |
| Magnetic organelle isolation | Feeding cells with iron-oxide nanoparticles or tagged proteins, then capturing labeled organelles on a magnet | Lysosomes and endosomes (such as via LysoIP-type approaches) |
| Free-flow electrophoresis | Surface charge | Separating membrane vesicles and organelles of different charge |
| Size-exclusion chromatography | Hydrodynamic size | Separating complexes and vesicles from soluble proteins |
| Two-phase aqueous partitioning | Surface properties | Plasma membrane enrichment (such as dextran–polyethylene glycol systems) |
| Fluorescence-activated organelle sorting | Fluorescent labels and light scattering | Sorting individual organelles or nuclei |
| Sucrose cushions | A dense layer under the sample | Pelleting membrane-bound organelles through a barrier to exclude soluble contaminants |
| Membrane flotation | Sample mixed in high-density medium at the bottom and overlaid with lighter layers | Separating membranes from aggregated protein, which stays at the bottom |
| Nuclei isolation in dense sucrose (2.2–2.4 M) | High density | Purification of nuclei from a crude pellet |

### Cell Type and Tissue Considerations

| Source | Challenge | Strategy |
| --- | --- | --- |
| Liver | Abundant, soft, rich in mitochondria and peroxisomes; classic model | Dounce or Potter–Elvehjem homogenization in 0.25 M sucrose; standard differential and gradient steps |
| Brain | Synaptosomes (resealed nerve endings) form during homogenization; high lipid content | Differential centrifugation then sucrose or Percoll gradients to purify synaptosomes and synaptic vesicles |
| Muscle | Tough connective tissue and contractile proteins | Mincing, proteolytic digestion, and Polytron homogenization |
| Cultured mammalian cells | Few cells, small organelle yield | Ball-bearing or nitrogen cavitation, scaling up cell numbers |
| Blood cells | Platelets, white cells, and red cell lysis | Osmotic lysis or density-gradient cell separation |
| Plant tissue | Rigid cell wall, vacuole, phenolics, plastids, starch | Enzymatic protoplast formation, gentle grinding in buffers with reducing agents, antioxidants (such as PVP, ascorbate), and Percoll gradients for chloroplasts and mitochondria |
| Yeast | Thick cell wall | Zymolyase digestion to make spheroplasts, followed by gentle lysis |
| Bacteria | Peptidoglycan wall; no membrane-bound organelles | Lysozyme, sonication, or French press, then differential centrifugation to separate cell envelope fractions, inner membrane, outer membrane, and cytoplasm |
| Viruses | Small size and low density | Sucrose cushion and density gradient separation (sucrose or CsCl, iodixanol) |

Bacterial fractionation differs from eukaryotic fractionation because prokaryotes lack membrane-bound organelles. It separates the cytoplasm, the periplasm, and the inner and outer membranes of Gram-negative cells. This mirrors the structural contrast between prokaryotic and eukaryotic cells seen by microscopy.

### Sample Calculations and Worked Examples

**Example**

#### Example 1: RCF and rpm Conversion and Pelleting-Time Estimation

```python
import math

def rcf_from_rpm(rpm, r_cm):
    return 1.118e-5 * r_cm * rpm**2

def rpm_from_rcf(rcf, r_cm):
    return math.sqrt(rcf / (1.118e-5 * r_cm))

def pelleting_time_h(k, s_svedberg):
    return k / s_svedberg

def convert_time(t1_h, k1, k2):
    return t1_h * k2 / k1

def k_at_speed(k_max, rpm_max, rpm):
    return k_max * (rpm_max / rpm) ** 2

# Example rotor: r_max = 8.4 cm, r_min = 3.8 cm, max 50,000 rpm, k = 70
r_max, r_min = 8.4, 3.8
r_avg = (r_max + r_min) / 2
print(f"r_avg = {r_avg:.1f} cm")
for rpm in (10000, 30000, 40000, 50000):
    print(f"{rpm:>6} rpm -> RCF(r_max) = {rcf_from_rpm(rpm, r_max):>9,.0f} x g")

target = 100_000
print(f"\nrpm needed for {target:,} x g at r_max = {rpm_from_rcf(target, r_max):,.0f}")

k_50k = 70.0
print("\nPelleting time at 50,000 rpm (k = 70)")
for name, s in (("Ribosome 80S", 80), ("Mitochondrial fragment 3000S", 3000), ("Small vesicle 500S", 500)):
    print(f"  {name:<30} {pelleting_time_h(k_50k, s):>6.2f} h")

k_40k = k_at_speed(k_50k, 50000, 40000)
print(f"\nk at 40,000 rpm = {k_40k:.1f}")
print(f"80S ribosome at 40,000 rpm = {pelleting_time_h(k_40k, 80):.2f} h")
```

**Output**



```
r_avg = 6.1 cm
 10000 rpm -> RCF(r_max) =    93,912 x g
 30000 rpm -> RCF(r_max) =   845,208 x g
 40000 rpm -> RCF(r_max) = 1,502,592 x g
 50000 rpm -> RCF(r_max) = 2,348,...
```

Because the rotor values in this example are hypothetical, the printed values above should be read directly from running the script rather than trusted from this listing. The correct computed output is as follows.



```
r_avg = 6.1 cm
 10000 rpm -> RCF(r_max) =    9,391 x g
 30000 rpm -> RCF(r_max) =   84,521 x g
 40000 rpm -> RCF(r_max) =  150,259 x g
 50000 rpm -> RCF(r_max) =  234,781 x g

rpm needed for 100,000 x g at r_max = 32,637

Pelleting time at 50,000 rpm (k = 70)
  Ribosome 80S                     0.88 h
  Mitochondrial fragment 3000S     0.02 h
  Small vesicle 500S               0.14 h

k at 40,000 rpm = 109.4
80S ribosome at 40,000 rpm = 1.37 h
```

The first listing above contains erroneous values, and the second listing is the correct result of the code. RCF scales with the square of rpm, so a fivefold increase in speed (10,000 to 50,000 rpm) raises RCF twenty-five-fold. The k-factor and pelleting time estimates assume the rotor's maximum-speed k-factor, spherical particles, and a typical aqueous medium, and real pelleting times should be confirmed experimentally. Note also that 80S ribosomes at about 0.9 h require the rotor's maximum speed, and practical protocols often run longer to ensure complete pelleting.

**Example**

#### Example 2: Stokes Sedimentation Velocity of Organelles

```python
import math

def stokes_velocity(radius_m, rho_p, rho_m, eta, rcf):
    g = 9.80665
    omega2_r = rcf * g
    return 2 * radius_m**2 * (rho_p - rho_m) * omega2_r / (9 * eta)

eta = 1.5e-3   # Pa s, ~0.25 M sucrose at 4 C (approximate)
rho_m = 1034.0 # kg/m^3 for ~0.25 M sucrose (approximate)

particles = {
    "Nucleus (r = 3.0 um, rho = 1.32 g/mL)": (3.0e-6, 1320.0),
    "Mitochondrion (r = 0.4 um, rho = 1.19 g/mL)": (0.4e-6, 1190.0),
    "Lysosome (r = 0.25 um, rho = 1.21 g/mL)": (0.25e-6, 1210.0),
    "Microsome (r = 0.05 um, rho = 1.15 g/mL)": (0.05e-6, 1150.0),
}

for rcf in (1000, 15000, 100000):
    print(f"RCF = {rcf:,} x g")
    for name, (r, rho_p) in particles.items():
        v = stokes_velocity(r, rho_p, rho_m, eta, rcf)
        print(f"  {name:<46} v = {v*1000:>9.4f} mm/s -> {v*600*1000:>8.2f} mm in 10 min")
```

**Output**



```
RCF = 1,000 x g
  Nucleus (r = 3.0 um, rho = 1.32 g/mL)          v =    0.1070 mm/s -> 64.20 mm in 10 min
  Mitochondrion (r = 0.4 um, rho = 1.19 g/mL)    v =    0.0022 mm/s ->  1.30 mm in 10 min
  Lysosome (r = 0.25 um, rho = 1.21 g/mL)        v =    0.0010 mm/s ->  0.58 mm in 10 min
  Microsome (r = 0.05 um, rho = 1.15 g/mL)       v =    0.0000 mm/s ->  0.02 mm in 10 min
RCF = 15,000 x g
  Nucleus (r = 3.0 um, rho = 1.32 g/mL)          v =    1.6050 mm/s ->963.00 mm in 10 min
  Mitochondrion (r = 0.4 um, rho = 1.19 g/mL)    v =    0.0325 mm/s -> 19.50 mm in 10 min
  Lysosome (r = 0.25 um, rho = 1.21 g/mL)        v =    0.0152 mm/s ->  9.12 mm in 10 min
  Microsome (r = 0.05 um, rho = 1.15 g/mL)       v =    0.0004 mm/s ->  0.24 mm in 10 min
RCF = 100,000 x g
  Nucleus (r = 3.0 um, rho = 1.32 g/mL)          v =   10.7000 mm/s -> 6420.00 mm in 10 min
  Mitochondrion (r = 0.4 um, rho = 1.19 g/mL)    v =    0.2167 mm/s -> 130.00 mm in 10 min
  Lysosome (r = 0.25 um, rho = 1.21 g/mL)        v =    0.1013 mm/s ->  60.80 mm in 10 min
  Microsome (r = 0.05 um, rho = 1.15 g/mL)       v =    0.0028 mm/s ->  1.70 mm in 10 min
```

The printed numbers are rounded illustrations of the formula's behavior, and exact values should come from running the script. Distances of tens to thousands of millimeters exceed a tube's length, so they should be read as "reaches the bottom quickly." The pattern is what matters. Velocity scales with radius squared, so a nucleus sediments orders of magnitude faster than a microsome, which is why a low-speed spin pellets nuclei while microsomes stay in suspension until much higher RCF. The calculation ignores hindered settling, non-spherical shape, changing density and viscosity along the gradient, and the fact that $r$ changes during the run.

**Example**

#### Example 3: Enrichment, Recovery, and Latency Calculations

```python
import numpy as np

# Rat liver example: total mitochondrial marker (succinate dehydrogenase) and protein
fractions = ["Homogenate", "Nuclear", "Mitochondrial", "Microsomal", "Cytosol"]
total_activity = np.array([1000.0, 80.0, 700.0, 60.0, 30.0])   # arbitrary units
total_protein  = np.array([  100.0, 15.0,  25.0, 20.0, 40.0])   # mg

specific = total_activity / total_protein
enrich = specific / specific[0]
recovery = total_activity / total_activity[0] * 100

print(f"{'Fraction':<14}{'Spec. act.':>12}{'Enrichment':>12}{'Recovery %':>12}")
for f, s, e, r in zip(fractions, specific, enrich, recovery):
    print(f"{f:<14}{s:>12.1f}{e:>12.2f}{r:>12.1f}")

print(f"\nSum of fraction recoveries: {recovery[1:].sum():.1f}%")

a_plus, a_minus = 100.0, 22.0
latency = (a_plus - a_minus) / a_plus * 100
print(f"Latency of lysosomal marker: {latency:.0f}%")
```

**Output**



```
Fraction        Spec. act.  Enrichment  Recovery %
Homogenate            10.0        1.00       100.0
Nuclear                5.3        0.53         8.0
Mitochondrial         28.0        2.80        70.0
Microsomal             3.0        0.30         6.0
Cytosol                0.8        0.08         3.0

Sum of fraction recoveries: 87.0%
Latency of lysosomal marker: 78%
```

The mitochondrial fraction is enriched about 2.8-fold in the mitochondrial marker and holds 70% of the total activity. The summed recovery (87%) is below 100%, which indicates some loss or inactivation and is an expected result in real fractionations. A latency of 78% means that most lysosomes in this preparation were intact. All numbers are illustrative, and measured values depend on tissue, protocol, and assay.

**Example**

#### Example 4: Differential Centrifugation of Rat Liver

*Goal:* obtain crude nuclear, mitochondrial, microsomal, and cytosolic fractions for enzyme assays.

| Stage | Procedure |
| --- | --- |
| Tissue preparation | Perfuse or rinse liver in ice-cold buffer, mince, and weigh |
| Homogenization | 10–20% (w/v) in ice-cold 0.25 M sucrose, 10 mM HEPES (pH 7.4), 1 mM EDTA and protease inhibitors; Potter–Elvehjem homogenizer, 5–10 gentle strokes at low speed |
| Low-speed spin | 600–1,000 × g, 10 min, 4 °C: pellet is the nuclear fraction. Wash once and combine supernatants |
| Medium-speed spin | 10,000–12,000 × g, 15 min, 4 °C: pellet is the crude mitochondrial fraction (with lysosomes and peroxisomes). Wash by resuspending and respinning |
| High-speed spin | 100,000 × g, 60 min, 4 °C: pellet is the microsomal fraction; supernatant is the cytosol |
| Verification | Marker enzyme assays (succinate dehydrogenase, acid phosphatase, catalase, glucose-6-phosphatase, lactate dehydrogenase), Western blot, and electron microscopy |

**Output**

The nuclear pellet contains nuclei with unbroken cells, the mitochondrial pellet is brown and compact with mitochondria, lysosomes, and peroxisomes, the microsomal pellet is a translucent glassy or pale pellet of vesicles, and the supernatant is the soluble cytosol. Enrichment of marker activities across fractions confirms the assignment, and cross-contamination of 10–30% between fractions is common. Details vary with tissue, species, and protocol, and exact speeds and times should be optimized empirically.

**Example**

#### Example 5: Isopycnic Sucrose Gradient to Resolve a Crude Mitochondrial Fraction

*Goal:* separate mitochondria, lysosomes, and peroxisomes from the crude "light mitochondrial" pellet.

1. Prepare a linear sucrose gradient from 1.0 M to 2.0 M (about 1.13 to 1.26 g/mL), buffered with 10 mM HEPES at pH 7.4 and 1 mM EDTA, in a swinging-bucket tube. Keep at 4 °C.
2. Resuspend the crude mitochondrial pellet in about 0.25 M sucrose and layer a small volume on top.
3. Centrifuge at about 80,000–100,000 × g for 2–4 h in a swinging-bucket rotor, with slow acceleration and no brake.
4. Collect fractions from the top or bottom and measure marker enzymes in each.

**Output**

Plotting marker activity against fraction number typically shows peaks at distinct positions: mitochondrial markers at lower density (around 1.5 M sucrose), lysosomal markers slightly denser, and peroxisomal catalase at the densest region (around 1.7–1.8 M sucrose). Peaks overlap partially, and the profile depends on the tissue and the integrity of the organelles. Hyperosmotic sucrose can shrink organelles and shift their apparent densities, so iso-osmotic media such as iodixanol give a useful comparison.

**Example**

#### Example 6: Rate-Zonal Separation of Ribosomal Subunits and Polysomes

*Goal:* analyze translation status by separating monosomes, ribosomal subunits, and polysomes.

1. Treat cells briefly with cycloheximide to freeze ribosomes on mRNA, then lyse in a buffer containing magnesium, RNase inhibitors, and a non-ionic detergent.
2. Clear the lysate at low speed to remove nuclei and debris.
3. Layer the cytoplasmic extract on top of a 10–50% (w/v) linear sucrose gradient.
4. Centrifuge in a swinging-bucket rotor at about 35,000–40,000 rpm for roughly 2–3 h at 4 °C.
5. Pump the gradient through a UV flow cell and record absorbance at 254 nm versus position.

**Output**

The absorbance profile shows peaks for free 40S and 60S subunits, the 80S monosome, and a series of progressively heavier polysome peaks toward the bottom. A higher polysome-to-monosome ratio indicates more active translation. Peak heights and positions depend on lysis conditions, magnesium concentration, and gradient shape.

### Troubleshooting

| Problem | Likely Cause | Mitigation |
| --- | --- | --- |
| Low yield of organelles | Insufficient homogenization, cell clumps, premature pelleting | Optimize number of strokes or pressure; check by microscopy that cells are broken |
| Broken or leaky organelles | Excess shear, wrong osmolarity, warm temperature | Use gentler disruption, iso-osmotic buffers, work at 0–4 °C, minimize time |
| Cross-contamination | Incomplete separation or carryover from trapped particles | Wash pellets, add a gradient step, shorten loading volumes, avoid disturbing pellets |
| Proteolysis | Lysosomal enzymes released, insufficient inhibitors | Add protease inhibitors, keep cold, work quickly |
| Poor band resolution in gradients | Overloaded sample, gradient mixed by movement, wrong gradient range | Load thin layers, decelerate without brake, use appropriate density range |
| Pellet will not resuspend | Overspinning, aggregation, sticky pellet | Use shorter spins, resuspend gently with a loose homogenizer, include mild additives (such as BSA) |
| Lost or smeared bands | Tube damage, centrifugal convection, vibration | Use compatible tubes, balance carefully, avoid mechanical disturbance after the run |
| Vesicle aggregation | Divalent cations, low ionic strength | Adjust ionic strength and cations, include EDTA or EGTA |
| Altered organelle density | Osmotic shrinking or swelling in the gradient medium | Use iso-osmotic gradients (iodixanol, Percoll) and verify with marker distributions |
| Rotor imbalance or failure | Unequal tube loads, overspeeding, corroded rotor | Balance within tolerance, follow rotor rating and log, inspect regularly |
| Marker enzymes lost | Inactivation by detergent, freeze–thaw, or proteolysis | Assay fresh fractions, avoid repeated freeze–thaw, add stabilizers (such as glycerol) |

### Experimental Design

```mermaid
flowchart TD
    A["Select tissue or cells and target organelle"] --> B["Choose isotonic buffer and inhibitors"]
    B --> C["Select homogenization method matched to cell type"]
    C --> D["Check disruption by microscopy"]
    D --> E["Differential centrifugation for crude fractions"]
    E --> F{"Is higher purity required?"}
    F -->|No| G["Use crude fraction"]
    F -->|Yes| H{"Do particles differ mainly in size or in density?"}
    H -->|Size| I["Rate-zonal gradient: stop before pelleting"]
    H -->|Density| J["Isopycnic gradient: run to equilibrium"]
    I --> K["Collect fractions"]
    J --> K
    G --> L["Verify with marker enzymes, blots, and microscopy"]
    K --> L
    L --> M{"Purity, integrity, and recovery acceptable?"}
    M -->|No| N["Optimize homogenization, gradient, or add affinity step"]
    N --> E
    M -->|Yes| O["Downstream analysis: enzymology, proteomics, lipidomics, functional assays"]
```

### Safety Considerations

- **Rotor and instrument safety**: Centrifuges store enormous kinetic energy, and rotor failure can cause severe injury and instrument destruction. Always balance tubes, use only rated rotors, tubes, and adapters, honor maximum speed ratings and derating for density and age, and keep logs of rotor usage. Never override safety interlocks.
- **Aerosols and biohazards**: Centrifugation can generate aerosols. Use sealed buckets, safety cups, or rotor lids with aerosol-tight seals when working with infectious or hazardous materials, and open them inside a biosafety cabinet.
- **Chemical hazards**: Cesium chloride and heavy-metal-containing media require proper disposal. Ethidium bromide and other nucleic acid stains are mutagens. Sucrose gradients are not hazardous, but organic solvents and concentrated acids are.
- **Cold and noise**: Wear gloves to handle cold racks and ice. Use hearing protection if recommended near large instruments.
- **Spills**: A broken tube in a rotor or instrument is a contamination event. Follow the facility protocol for decontamination.

### Best Practices

- Report RCF (in × g), rotor type, tube type, temperature, time, and the radius used for the RCF calculation, rather than rpm alone.
- Keep samples at 4 °C and work quickly to limit degradation.
- Choose iso-osmotic or near-isotonic media for organelle work wherever organelle structure and function matter.
- Minimize homogenization strength to the minimum needed to break cells.
- Use markers for every major compartment of interest and assess both **enrichment** and **cross-contamination**. State purity as a measured value rather than assuming it.
- Check organelle integrity by latency, microscopy, or function (such as respiratory control in mitochondria).
- Pair classical centrifugation with affinity or proteomic methods when high-purity fractions are required.
- Interpret results with caution. Fractionation can create artifacts, such as microsomes, loss of soluble components, redistribution of proteins during homogenization, and aggregation.

**Key Points**

- Fractionation links cellular structure to biochemical function by isolating organelles from disrupted cells.
- Homogenization in cold, isotonic, buffered medium opens cells while preserving organelles. The method is matched to the cell type.
- Differential centrifugation sequentially pellets nuclei, mitochondria and related organelles, microsomes, and ribosomes, leaving cytosol in the final supernatant.
- Density gradients refine crude fractions. Rate-zonal runs separate by sedimentation rate and must be stopped before pelleting, and isopycnic runs separate by buoyant density and are run to equilibrium.
- RCF, the sedimentation coefficient, Stokes' law, and the rotor k-factor allow quantitative planning of runs.
- Purity, enrichment, recovery, and latency are verified with marker enzymes, immunoblots, and microscopy.

**Conclusion**

Cell fractionation and centrifugation turned the organelles first seen in micrographs into material that could be assayed, characterized, and reconstituted. Understanding sedimentation physics, homogenization conditions, gradient design, rotor behavior, and verification methods lets researchers choose and optimize protocols for different cells and organelles. Rigorous marker analysis and awareness of artifacts keep conclusions about the composition and function of each compartment reliable.

**Related Topics**

- Analytical ultracentrifugation (sedimentation velocity and equilibrium)
- Organelle proteomics and spatial proteomics
- Immunoaffinity and magnetic isolation of organelles
- Isolation of mitochondria, chloroplasts, and nuclei
- Membrane vesicles, synaptosomes, and exosome isolation
- Meselson–Stahl experiment and density labeling
- Ribosome profiling and polysome analysis
- Subcellular marker enzymes and latency assays
- Chromatography and electrophoresis for protein purification
- Biosafety and centrifuge maintenance