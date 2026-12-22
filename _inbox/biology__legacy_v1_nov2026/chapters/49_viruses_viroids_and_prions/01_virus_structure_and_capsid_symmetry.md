## Virus Structure and Capsid Symmetry


**Scope note:** The structural principles below are well established for the viruses used as examples, but dimensions, protein counts, and details vary between strains, preparation methods, and measurement techniques. Numerical values are approximate unless stated otherwise.

---

### Learning Roadmap and Prerequisites

We need the following building blocks first, because capsid architecture is a geometry problem solved with biological parts. Each has a short refresher.

| Prerequisite | Concise refresher |
| --- | --- |
| **Virus (virion)** | A virus is an obligate intracellular parasite. The extracellular, infectious particle is called a **virion**. It contains a nucleic acid genome surrounded by protective protein, and sometimes a lipid membrane. |
| **Protein subunits and self-assembly** | Proteins fold into defined 3D shapes. Identical copies can bind each other through complementary surfaces and assemble spontaneously into larger ordered structures. |
| **Nucleic acid genome types** | Viral genomes can be DNA or RNA, single-stranded (ss) or double-stranded (ds), linear, circular, or segmented. Sense terminology: (+) strand RNA can act directly as mRNA, (−) strand RNA is complementary to mRNA. |
| **Lipid bilayer and membrane proteins** | Cell membranes are phospholipid bilayers with embedded proteins. Glycoproteins have attached sugar chains and often face outward. |
| **Basic geometry** | A **regular polyhedron** has identical faces. A **helix** is a spiral described by its pitch (rise per turn) and number of units per turn. **Symmetry** means a shape looks the same after some operation, such as rotation. |
| **Resolution and microscopy units** | 1 nm = 10⁻⁹ m. Viruses typically span about 20 nm to over 1 µm. Light microscopes resolve roughly 200 nm, so most virion structure requires electron microscopy or X-ray methods. |

**Checkpoint (before continuing):** Can you explain why a virus with a small genome would benefit from building its shell from many copies of one protein rather than one huge protein? If not, reread the protein subunit row. This idea, **genetic economy**, drives nearly everything below.

---

### Concrete Starting Point: Two Familiar Virions

Start with two specific particles, then extract principles.

**Example 1: Tobacco mosaic virus (TMV).** Under the electron microscope TMV looks like a rigid rod about 300 nm long and 18 nm wide. It is built from about 2,130 identical coat protein subunits wound in a helix around a single RNA strand.

**Example 2: Poliovirus.** Poliovirus appears as a roughly spherical particle about 30 nm across. Its shell is built from 60 copies of a set of capsid proteins arranged with icosahedral symmetry, enclosing a (+) strand RNA genome.

**Questions this raises:**

1. Why are shells built from many identical subunits rather than a single large unit?
2. Why do two basic shapes, rods and spheres, dominate?
3. How can 60 (or more) subunits form a closed sphere with no gaps?
4. What changes when a virus also has a lipid membrane?

The answers organize the rest of this reference.

---

### Core Principle: Genetic Economy and Symmetry

**Key Points**

- A genome has limited coding capacity. Encoding a shell from many copies of one or a few proteins saves genome space.
- Identical subunits in identical (or nearly identical) environments must be arranged symmetrically. Only a few arrangements are geometrically possible: **helical** and **icosahedral** for most viruses, plus **complex** architectures for others.
- Subunit-subunit contacts are noncovalent, which makes assembly reversible and error-correcting, and permits controlled disassembly (uncoating) during infection.
- The shell must be stable enough to protect the genome outside the cell and unstable enough to release it inside the cell. This **metastability** is a recurring design feature.

---

### Components of a Virion

#### Genome

DNA or RNA, with the strand type and topology varying by family. Genome length ranges from about 1.7 kb (circoviruses and related small ssDNA viruses) to over 2.5 Mb (giant viruses such as pandoraviruses).

#### Capsid

The protein shell enclosing the genome.

- **Protomer (structural unit):** the smallest repeating protein unit of the capsid. It may be one protein or an assembly of several different proteins (poliovirus protomers contain VP1, VP2, VP3, and VP0, which is cleaved to VP2 and VP4).
- **Capsomere (morphological unit):** a cluster of protomers visible as a bump in electron micrographs. Pentamers (five protomers) and hexamers (six) are common.
- **Nucleocapsid:** the capsid together with the enclosed genome.

#### Envelope (in enveloped viruses)

A lipid bilayer acquired from a host membrane during budding, carrying virus-encoded glycoproteins (spikes). Different viruses bud from different host membranes (plasma membrane, endoplasmic reticulum, Golgi, nuclear membrane).

#### Matrix and tegument

- **Matrix protein:** a layer between the envelope and nucleocapsid in many enveloped viruses (for example influenza M1).
- **Tegument:** a protein layer between capsid and envelope in herpesviruses.

#### Other internal components

Some virions package enzymes needed for early infection, such as RNA-dependent RNA polymerase in (−) strand RNA viruses and reverse transcriptase and integrase in retroviruses.

**Terminology summary**

| Term | Meaning |
| --- | --- |
| Virion | Complete infectious particle |
| Capsid | Protein shell around the genome |
| Capsomere | Visible cluster of subunits on the capsid |
| Protomer | Smallest repeating structural unit |
| Nucleocapsid | Capsid plus genome |
| Envelope | Host-derived lipid membrane with viral glycoproteins |
| Naked (non-enveloped) virus | Virion lacking an envelope |

---

### Helical Symmetry

#### Concrete example: TMV

In a helical capsid, identical subunits bind the nucleic acid and each other in a regular spiral. The RNA lies in a groove between turns.

**TMV parameters (well-established approximate values):**

- About 16.3 subunits per helical turn
- Pitch of about 2.3 nm
- About 3 nucleotides of RNA bound per subunit
- Genome about 6.4 kb of ssRNA(+)
- Hollow central channel about 4 nm wide

The number of subunits per turn need not be an integer. A helix is defined by its rise per subunit and rotation per subunit.

**Length is determined by the genome.** Because RNA is bound along the helix, particle length is set by genome length. If the number of nucleotides per subunit is $n$ and the genome has $L$ nucleotides, then the number of subunits is approximately:

$$N_{\text{subunits}} = \frac{L}{n}$$

**Worked example (TMV):**

$$N_{\text{subunits}} \approx \frac{6400}{3} \approx 2133$$

This agrees closely with the known value of about 2,130 subunits.

**Output:** A helical capsid has a built-in length-measuring mechanism, since the genome templates the assembly.

#### Helical viruses with envelopes

Many enveloped (−) strand RNA viruses (influenza, measles, rabies, Ebola) have a **helical nucleocapsid** inside an envelope. These nucleocapsids are generally flexible and coiled rather than rigid, and the nucleoprotein binds RNA.

#### Features of helical viruses

| Feature | Detail |
| --- | --- |
| Genome protection | RNA is sheltered in a protein groove |
| Length | Set by genome length |
| Width | Set by subunit size |
| Examples | TMV (rigid rod), filamentous phages such as M13, influenza and rabies nucleocapsids |

---

### Icosahedral Symmetry

#### Why an icosahedron?

Among the Platonic solids (regular polyhedra), the **icosahedron** has the highest number of identical faces (20) while using only equivalent vertices. It maximizes enclosed volume for a given number of subunits, which is efficient for a shell.

**Geometry of the icosahedron:**

- 20 faces (equilateral triangles)
- 12 vertices
- 30 edges

**Rotational axes of symmetry (the 532 point group):**

| Axis type | Number | Rotation angle | Passes through |
| --- | --- | --- | --- |
| 5-fold | 6 | 72° | Opposite vertex pairs |
| 3-fold | 10 | 120° | Opposite face centers |
| 2-fold | 15 | 180° | Opposite edge midpoints |

**Subunit count from symmetry:** Each of the 20 triangular faces has 3 equivalent positions, so an icosahedron's symmetry produces $20 \times 3 = 60$ equivalent positions. A shell with strictly equivalent subunits therefore contains $60$ subunits. The count can also be found as 12 vertices × 5 (five-fold) = 60.

$$N = 60 \times T$$

where $T$ is the **triangulation number** (introduced next). A $T=1$ capsid has exactly 60 subunits and is the simplest case.

**Example:** Satellite tobacco necrosis virus and many small ssDNA viruses such as parvoviruses are $T=1$ capsids with 60 subunits.

#### The problem: larger shells

Genetic economy limits subunit size, but larger genomes need larger shells. A bigger shell needs more than 60 subunits. If all subunits are identical but occupy slightly different local environments, the symmetry is no longer strictly equivalent. This led to **quasi-equivalence theory**.

---

### Quasi-Equivalence and the Triangulation Number

**Theory (Caspar and Klug, 1962):** Larger icosahedral shells can be built from $60T$ subunits when the subunits make *nearly* the same contacts with their neighbors but with small, controlled variations in bonding geometry. These are **quasi-equivalent** positions.

**Triangulation number (T):** Take a hexagonal lattice of equivalent sites. Choose two integers $h$ and $k$ (non-negative) that define a step on the lattice. Then:

$$T = h^2 + hk + k^2$$

**Allowed T-numbers** come from integer pairs $(h,k)$:

| $(h,k)$ | $T$ | Subunits ($60T$) | Pentamers | Hexamers ($10(T-1)$) |
| --- | --- | --- | --- | --- |
| (1,0) | 1 | 60 | 12 | 0 |
| (1,1) | 3 | 180 | 12 | 20 |
| (2,0) | 4 | 240 | 12 | 30 |
| (2,1) | 7 | 420 | 12 | 60 |
| (3,0) | 9 | 540 | 12 | 80 |
| (2,2) | 12 | 720 | 12 | 110 |
| (3,1) | 13 | 780 | 12 | 120 |
| (4,0) | 16 | 960 | 12 | 150 |
| (3,2) | 19 | 1140 | 12 | 180 |
| (5,0) | 25 | 1500 | 12 | 240 |

**Key rules:**

- Every closed icosahedral shell has exactly **12 pentamers** (at the 12 vertices), regardless of $T$.
- The number of hexamers is $10(T-1)$.
- Total capsomeres: $10T + 2$.
- Total subunits: $12 \times 5 + 10(T-1) \times 6 = 60 + 60(T-1) = 60T$. This is consistent with the formula above.
- When $h \neq k$ and both are nonzero, the lattice step is **chiral**, so the capsid has two mirror-image forms (**skew**, with left- and right-handed versions). Examples: $T=7$ ($h=2,k=1$ or $h=1,k=2$).

**Worked example ($T=3$, e.g., many small plant RNA viruses):**

$$T = 1^2 + 1\cdot1 + 1^2 = 3$$



$$\text{Subunits} = 60 \times 3 = 180$$



$$\text{Pentamers} = 12,\quad \text{Hexamers} = 10(3-1) = 20$$



$$\text{Capsomeres} = 10(3)+2 = 32$$

**Output:** A $T=3$ capsid has 180 subunits arranged as 12 pentamers and 20 hexamers, giving 32 capsomeres.

**Worked example (bacteriophage HK97 procapsid and capsid, $T=7$):**

$$T = 2^2 + 2\cdot1 + 1^2 = 7$$



$$\text{Subunits} = 60 \times 7 = 420$$



$$\text{Pentamers} = 12,\quad \text{Hexamers} = 10(7-1) = 60$$

**Output:** HK97 has 420 coat protein subunits arranged as 12 pentamers and 60 hexamers. Its mature capsid also has covalent cross-links between subunits (a notable feature, often described as chainmail-like).

#### Pseudo-T numbers

Some capsids contain 60 *protomers* that each contain several different or fused proteins, giving an apparent $T=3$ architecture built from three different (but similar-fold) proteins. This is written **pseudo T=3** ($P=3$). **Poliovirus** is the standard example: VP1, VP2, and VP3 occupy three quasi-equivalent positions but are distinct proteins, so there are 60 copies of each (180 chains in total).

(Icosahedral Capsid Geometry diagram follows.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" height="520" role="img">
<title>Icosahedral Capsid Geometry (svg_diagram)</title>
<rect x="0" y="0" width="900" height="520" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Icosahedral Capsid Geometry (svg_diagram)</text>
<text x="230" y="62" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Panel A: T = 1 (60 subunits)</text>
<polygon points="230,90 340,150 340,270 230,330 120,270 120,150" fill="#eef4fb" stroke="#555555" stroke-width="2" />
<polygon points="230,150 280,180 280,240 230,270 180,240 180,180" fill="#fde8d0" stroke="#555555" stroke-width="1.5" />
<line x1="230" y1="90" x2="230" y2="150" stroke="#555555" />
<line x1="340" y1="150" x2="280" y2="180" stroke="#555555" />
<line x1="340" y1="270" x2="280" y2="240" stroke="#555555" />
<line x1="230" y1="330" x2="230" y2="270" stroke="#555555" />
<line x1="120" y1="270" x2="180" y2="240" stroke="#555555" />
<line x1="120" y1="150" x2="180" y2="180" stroke="#555555" />
<circle cx="230" cy="210" r="6" fill="#aa0000" />
<text x="230" y="352" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Schematic view down a 5-fold axis (red dot)</text>
<text x="230" y="368" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">12 vertices x 5 subunits = 60</text>
<text x="660" y="62" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Panel B: Symmetry axes</text>
<rect x="470" y="85" width="380" height="250" rx="8" fill="#f7f7f7" stroke="#555555" />
<circle cx="505" cy="125" r="9" fill="#aa0000" />
<text x="525" y="130" font-family="sans-serif" font-size="12" fill="#111111">5-fold axes: 6 (through vertices), rotation 72 degrees</text>
<polygon points="505,160 515,180 495,180" fill="#1a5fb4" />
<text x="525" y="178" font-family="sans-serif" font-size="12" fill="#111111">3-fold axes: 10 (through face centers), rotation 120 degrees</text>
<ellipse cx="505" cy="220" rx="10" ry="5" fill="#2f8f2f" />
<text x="525" y="225" font-family="sans-serif" font-size="12" fill="#111111">2-fold axes: 15 (through edge midpoints), rotation 180 degrees</text>
<text x="490" y="262" font-family="sans-serif" font-size="12" fill="#111111">Faces: 20 Vertices: 12 Edges: 30</text>
<text x="490" y="284" font-family="sans-serif" font-size="12" fill="#111111">Subunits = 60 x T</text>
<text x="490" y="306" font-family="sans-serif" font-size="12" fill="#111111">Pentamers = 12 (always) Hexamers = 10(T-1)</text>
<text x="450" y="410" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Panel C: Subunit count by T-number</text>
<rect x="80" y="430" width="740" height="60" rx="6" fill="#eef4fb" stroke="#555555" />
<text x="160" y="455" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">T=1: 60</text>
<text x="290" y="455" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">T=3: 180</text>
<text x="420" y="455" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">T=4: 240</text>
<text x="550" y="455" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">T=7: 420</text>
<text x="690" y="455" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">T=13: 780</text>
<text x="450" y="478" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Each case contains exactly 12 pentamers; extra subunits form hexamers</text>
</svg>

#### Examples of icosahedral viruses

| Virus | Family | Genome | Approx. diameter | T-number / architecture |
| --- | --- | --- | --- | --- |
| Satellite tobacco necrosis virus | Satellite virus | ssRNA(+) | ~17 nm | $T=1$ |
| Parvovirus (e.g., canine parvovirus) | *Parvoviridae* | ssDNA | ~18–26 nm | $T=1$ |
| Poliovirus | *Picornaviridae* | ssRNA(+) | ~30 nm | pseudo $T=3$ |
| Tomato bushy stunt virus | *Tombusviridae* | ssRNA(+) | ~33 nm | $T=3$ |
| Hepatitis B virus (core) | *Hepadnaviridae* | Partially dsDNA, with reverse transcription | ~32 and ~36 nm | $T=3$ and $T=4$ forms |
| Adenovirus | *Adenoviridae* | dsDNA | ~90 nm | Pseudo $T=25$ (hexons and pentons, fibers at vertices) |
| Herpes simplex virus capsid | *Orthoherpesviridae* | dsDNA | ~125 nm (capsid) | $T=16$ |
| Rotavirus (triple-layered particle) | *Sedoreoviridae* | dsRNA, segmented | ~70–100 nm | Multilayer, inner $T=1$, outer $T=13$ |
| Paramecium bursaria chlorella virus 1 (PBCV-1) | *Phycodnaviridae* | dsDNA | ~190 nm | $T=169$ |

**Note:** Numerical diameters differ depending on whether spikes or fibers are included and on the measurement method. Treat these as approximate.

#### Why icosahedral symmetry can include larger genomes

Capsid volume grows faster than surface area. A shell of radius $r$ has approximate internal volume:

$$V = \frac{4}{3}\pi r^3$$

Doubling $r$ increases internal volume by a factor of 8, while the number of subunits needed (proportional to surface area, $\propto r^2$) increases by only 4. Larger shells therefore enclose more genome per unit of protein, though genome packing density and internal pressure impose limits (dsDNA phage heads package DNA to near-crystalline density).

---

### Complex Symmetry and Other Architectures

Some viruses do not fit the simple helical or icosahedral categories.

#### Tailed bacteriophages (head–tail architecture)

Bacteriophages of the class *Caudoviricetes* (such as T4, λ, T7) combine an icosahedral (or elongated) head with a tail.

- **Head (capsid):** icosahedral, filled with dsDNA.
- **Portal vertex:** a special 12-fold ring at one of the 12 icosahedral vertices through which DNA enters during packaging and exits during infection. This breaks the icosahedral symmetry at one vertex, since one pentamer is replaced by a dodecameric portal.
- **Tail:** a helical sheath and tube (contractile in *Myoviridae*, long non-contractile in *Siphoviridae*, short in *Podoviridae*).
- **Baseplate and fibers:** attach to host receptors.

Bacteriophage T4 has an elongated (prolate) head, which is a variation in which extra rings of hexamers elongate the icosahedron.

#### Poxviruses

Poxviruses (e.g., vaccinia) are large (~200–400 nm), brick- or ovoid-shaped particles with a dumbbell-shaped core containing the genome and enzymes, flanked by lateral bodies and enclosed by a lipid membrane. They are described as having complex symmetry.

#### Retroviruses and conical cores

HIV-1 virions are enveloped. Inside, the capsid (CA) protein assembles into a conical (fullerene-like) core built from about 200 hexamers and exactly 12 pentamers. Fullerene geometry requires exactly 12 pentamers in a closed shell with hexamers otherwise, the same counting principle seen in icosahedral shells, but the cone shape departs from regular icosahedral symmetry.

#### Giant viruses

Giant viruses such as mimivirus and pandoravirus have very large capsids or unusual shapes. Mimivirus has an icosahedral capsid of ~500 nm (excluding fibers) with a very large triangulation number. Pandoraviruses are ovoid with an apical pore and are not icosahedral. [Unverified] The exact T-number commonly cited for mimivirus differs across reports, so verify against current structural literature if a specific value is required.

#### Other forms

| Architecture | Example | Notes |
| --- | --- | --- |
| Spindle- or lemon-shaped | Archaeal viruses (e.g., *Fuselloviridae*) | Often found in extreme environments |
| Bottle-shaped, droplet-shaped | Some archaeal viruses | Varied morphologies |
| Pleomorphic | Some enveloped viruses | Shape varies between virions |
| Filamentous with envelope | Filoviruses (Ebola, Marburg) | Variable length, helical nucleocapsid |

---

### Enveloped vs. Non-Enveloped Viruses

| Property | Non-enveloped (naked) | Enveloped |
| --- | --- | --- |
| Outer layer | Protein capsid | Lipid bilayer with glycoprotein spikes |
| Environmental stability | Generally high (resistant to drying, detergents, many disinfectants) | Generally lower (sensitive to drying, detergents, alcohol) |
| Release from host cell | Often by cell lysis | Often by budding (cell may survive) |
| Entry | Receptor binding, then endocytosis or penetration | Receptor binding, then membrane fusion or endocytosis |
| Examples | Poliovirus, adenovirus, norovirus, parvovirus | Influenza, HIV, SARS-CoV-2, herpes simplex virus |

**Practical consequence:** Because the envelope is lipid, solvents and soaps that disrupt membranes inactivate enveloped viruses efficiently. Non-enveloped viruses often require stronger disinfection. (Susceptibility varies by virus, so specific disinfection claims should be confirmed against recognized guidance.)

#### Envelope glycoproteins and their symmetry

Spikes can be arranged regularly or irregularly:

- **Influenza:** hemagglutinin (HA, trimer) and neuraminidase (NA, tetramer) project from a lipid envelope over a matrix layer. Spike arrangement is not strictly symmetric.
- **Coronaviruses:** the spike (S) protein trimer decorates the envelope, giving the "crown" appearance. The nucleocapsid is helical inside.
- **Alphaviruses (e.g., Sindbis):** the envelope glycoproteins form a regular $T=4$ icosahedral lattice outside the lipid bilayer, which in turn surrounds an icosahedral nucleocapsid (also $T=4$). This is an unusual case of an enveloped virus with a regular icosahedral glycoprotein shell.
- **Flaviviruses (e.g., dengue, Zika):** the envelope (E) protein is arranged in a herringbone pattern on a smooth particle surface in the mature virion, with icosahedral symmetry of the outer protein layer.

---

### Genome Packaging

How does the genome get inside a preformed or forming capsid?

| Strategy | Description | Example |
| --- | --- | --- |
| **Co-assembly** | Capsid proteins assemble around the genome (often RNA, with packaging signals) | TMV, many ssRNA viruses |
| **Packaging into a procapsid** | A preformed empty shell (procapsid) is filled with DNA by an ATP-driven molecular motor at the portal | Tailed phages, herpesviruses |
| **Packaging signals** | Specific RNA or DNA sequences or structures that recruit capsid or packaging proteins so that the correct genome is selected | HIV-1 Ψ site, many ssRNA viruses |
| **Segmented genome packaging** | Specific mechanisms ensure each segment is incorporated | Influenza (eight segments), rotavirus (eleven segments) |

**Packaging motor pressure:** In tailed bacteriophages, motor proteins compress DNA to very high density, generating internal pressure of the order of several MPa to tens of atmospheres equivalent. [Inference] This stored pressure is thought to help drive DNA ejection into the host, based on biophysical measurements and models, although the extent to which pressure alone drives injection likely varies between phages.

---

### Assembly and Maturation

**Self-assembly:** Under suitable conditions, isolated TMV coat protein and RNA reassemble into infectious rods in vitro. This classic result shows that all information needed for assembly is contained in the components.

**Scaffolding and procapsid maturation:** For many dsDNA viruses:

1. Coat protein and scaffolding protein assemble into an immature **procapsid**.
2. DNA is packaged through the portal, displacing the scaffold.
3. The shell undergoes **maturation**, often with expansion and stabilization (e.g., HK97 cross-linking).

**Proteolytic maturation:** Many viruses cleave precursor proteins to activate virions. In poliovirus, VP0 is cleaved to VP2 and VP4. In HIV-1, Gag is cleaved by viral protease, triggering rearrangement into the mature conical core.

```mermaid
flowchart TD
    A["Capsid protein and scaffolding protein synthesized"] --> B["Assembly of empty procapsid"]
    B --> C["Portal complex incorporated at one vertex"]
    C --> D["Terminase and ATP-driven motor package dsDNA"]
    D --> E["Scaffold removed or degraded"]
    E --> F["Capsid expansion and maturation"]
    F --> G["Tail attachment"]
    G --> H["Infectious phage particle"]
```

---

### Structural Methods

| Method | What it provides | Typical use for viruses |
| --- | --- | --- |
| **Negative-stain transmission EM** | Low-resolution outline of particles; fast screening | Morphology, size, symmetry estimate |
| **Cryo-electron microscopy (cryo-EM)** | 3D density maps, often at near-atomic resolution; samples are frozen in vitreous ice | Capsid structures, icosahedral reconstructions, receptor complexes |
| **Cryo-electron tomography** | 3D reconstructions of individual, non-identical particles | Pleomorphic or enveloped virions, virus-cell interactions |
| **X-ray crystallography** | Atomic structures from crystals | Many historical capsid structures, individual proteins |
| **Atomic force microscopy** | Surface topography and mechanics under near-native conditions | Capsid stiffness, assembly |
| **Small-angle X-ray scattering** | Averaged size and shape in solution | Particle dimensions, assembly states |
| **Mass spectrometry (native)** | Mass of intact assemblies | Stoichiometry of subunits |

**Icosahedral reconstruction principle:** Because an icosahedral particle has 60-fold redundancy, many particle images can be averaged and symmetry can be imposed to improve the signal-to-noise ratio. Sixty copies in each particle effectively multiply the information available per picture.

**Limitation of symmetry averaging:** Averaging assumes all asymmetric units are identical. Non-symmetric features (the portal vertex, the genome, flexible spikes) are blurred in symmetrized maps, so asymmetric or localized reconstructions are used when those features matter.

---

### Size Comparison

| Virion | Approx. dimensions | Notes |
| --- | --- | --- |
| Parvovirus | ~18–26 nm diameter | Among the smallest |
| Poliovirus | ~30 nm diameter |  |
| TMV | ~300 nm × 18 nm | Rigid rod |
| Influenza virion | ~80–120 nm | Pleomorphic, enveloped |
| HIV-1 virion | ~100–150 nm | Enveloped |
| Bacteriophage T4 | Head ~100 nm × 80 nm, total length ~200 nm with tail | Complex symmetry |
| Vaccinia (poxvirus) | ~200–400 nm | Brick-shaped |
| Mimivirus | ~400 nm capsid, up to ~750 nm with fibers | Giant virus |
| Pandoravirus | ~1 µm length | Largest known viruses by physical size |

These values are approximate and depend on strain, preparation, and the technique used.

---

### Structure–Function Relationships

**Key Points**

- **Protection:** The capsid shields the genome from nucleases, mechanical shear, UV and chemical damage.
- **Attachment:** Capsid surface loops, spikes, or fibers bind host receptors, determining host and tissue tropism. For example, picornavirus capsids contain a surface "canyon" that is a receptor-binding site and is partly shielded from antibodies.
- **Antigenicity:** Exposed capsid or envelope proteins are the main targets of neutralizing antibodies. Repeating surface arrays (60 or more copies) strongly cross-link B-cell receptors, which is one reason virus-like particles are potent vaccines.
- **Uncoating:** Receptor binding, low pH in endosomes, or proteolysis can trigger conformational changes that open the capsid or fuse the envelope.
- **Vaccine design:** Recombinant virus-like particles (VLPs), such as those used for human papillomavirus and hepatitis B vaccines, are empty capsids assembled from recombinant capsid proteins.
- **Drug targets:** Capsid-binding compounds can stabilize or destabilize capsids. [Unverified] Specific agents and their clinical status change over time, so consult current drug labeling or reviews for up-to-date information.

---

### Quantitative Tools

#### Subunit count and capsid mass estimate

For an icosahedral capsid with triangulation number $T$ and subunit molecular mass $M_s$ (Da):

$$M_{\text{capsid}} \approx 60\,T \times M_s$$

**Worked example:** A $T=3$ capsid with a 28 kDa coat protein:

$$M_{\text{capsid}} \approx 60 \times 3 \times 28{,}000 = 5.04 \times 10^{6}\ \text{Da} \approx 5.0\ \text{MDa}$$

#### Geometric surface count

Given that every icosahedral shell has $12$ pentamers and $10(T-1)$ hexamers, the number of capsomeres is:

$$N_{\text{capsomeres}} = 10T + 2$$

**Worked example ($T=7$):**

$$N_{\text{capsomeres}} = 10(7) + 2 = 72$$

This matches $12 + 60 = 72$.

#### Genome capacity estimate for a dsDNA phage head

If a head has internal volume $V_{\text{int}}$ and DNA is packaged at a density of approximately $\rho$ base pairs per nm³, the packaged length is:

$$L_{\text{bp}} \approx \rho \times V_{\text{int}}$$

**Worked example (hypothetical numbers):** Suppose the internal radius is 25 nm and $\rho \approx 0.5$ bp/nm³ (an illustrative figure; actual values depend on the phage):

$$V_{\text{int}} = \frac{4}{3}\pi (25)^3 \approx 65{,}450\ \text{nm}^3$$



$$L_{\text{bp}} \approx 0.5 \times 65{,}450 \approx 32{,}700\ \text{bp}$$

**Output:** About 33 kb. This is a rough order-of-magnitude estimate, because heads are not perfect spheres and packing density varies.

#### Python helper for T-number calculations

```python
def triangulation_numbers(max_h=5):
    """Return sorted unique (T, h, k) for icosahedral capsids with h >= k >= 0."""
    results = set()
    for h in range(0, max_h + 1):
        for k in range(0, h + 1):
            if h == 0 and k == 0:
                continue
            T = h * h + h * k + k * k
            results.add((T, h, k))
    return sorted(results)

def capsid_summary(T):
    return {
        "T": T,
        "subunits": 60 * T,
        "pentamers": 12,
        "hexamers": 10 * (T - 1),
        "capsomeres": 10 * T + 2,
    }

for T, h, k in triangulation_numbers(4):
    chiral = "chiral pair" if (h != k and h != 0 and k != 0) else "achiral"
    print((h, k), capsid_summary(T), chiral)
```

[Inference] Running this code should list T = 1, 3, 4, 7, 9, 12, 13, 16 for $h \le 4$ (with the corresponding $(h,k)$ pairs) and flag (2,1) and (3,1) as chiral; the code has not been executed here. Note that $(h,k)=(0,1)$ and $(1,0)$ are equivalent lattice steps, so the loop uses $h \ge k$ to avoid double-counting mirror pairs.

---

### Common Misconceptions

- **"Viruses are cells."** Virions are not cells: they lack ribosomes, independent metabolism, and cytoplasm.
- **"All viruses are enveloped."** Many important viruses are naked.
- **"Icosahedral capsids always have 60 subunits."** Only $T=1$ capsids do. Larger capsids have $60T$ subunits (or more complex counts).
- **"Capsomere and protomer are interchangeable."** A capsomere is a morphological unit seen in EM; a protomer is the structural unit of the chemical subunit.
- **"The number of pentamers varies with T."** Closed icosahedral shells always have 12 pentamers.
- **"Helical viruses are always rigid."** TMV is rigid, but many enveloped helical nucleocapsids are flexible.
- **"A capsid is a static, inert shell."** Capsids are dynamic and metastable, undergoing maturation and uncoating conformational changes.

---

### Checkpoints

Try to answer before reading the answers.

1. Why must a closed icosahedral shell contain exactly 12 pentamers?
2. A virus has $T=4$. How many subunits, pentamers, and hexamers does it have?
3. What determines the length of TMV?
4. Why are enveloped viruses generally more sensitive to detergents than naked viruses?
5. What is the difference between a protomer and a capsomere?

**Checkpoint Answers**

1. The 12 vertices of an icosahedron correspond to 5-fold symmetry axes, and the geometry of closing a hexagonal lattice into a sphere requires 12 five-fold defects (a consequence of Euler's polyhedron formula for closed surfaces made of mostly hexagons).
2. Subunits: $60 \times 4 = 240$. Pentamers: 12. Hexamers: $10(4-1) = 30$.
3. The genome length, because the RNA is bound along the helix and templates the assembly (approximately 3 nucleotides per subunit).
4. Detergents dissolve or disrupt lipid bilayers, which destroys the envelope and the glycoproteins needed for entry. Naked virions lack that lipid layer.
5. A protomer is the smallest repeating structural protein unit; a capsomere is a visible cluster of protomers on the capsid surface (e.g., a pentamer or hexamer).

---

### Conclusion

Virus structure follows from a simple constraint: a small genome can encode only a few proteins, so the shell is built from many identical or quasi-identical subunits arranged symmetrically. Helical capsids wind subunits around the nucleic acid so that length follows genome size. Icosahedral capsids close a shell with 12 pentamers and $10(T-1)$ hexamers, with $60T$ subunits set by the triangulation number. Many viruses add envelopes, tails, matrix layers, or other complexity. These structural features determine stability, host recognition, assembly, uncoating, antigenicity, and the strategies used in vaccine and antiviral design.

---

### Related Topics

- Quasi-equivalence theory and capsid assembly thermodynamics
- Virus classification (ICTV taxonomy and the Baltimore classification)
- Viral entry, fusion, and uncoating mechanisms
- Viral genome replication strategies by Baltimore class
- Bacteriophage biology: lytic and lysogenic cycles
- Cryo-electron microscopy and image reconstruction methods
- Viral glycoproteins and membrane fusion
- Virus-like particles and structure-based vaccine design
- Giant viruses and virophages
- Viroids and prions: non-capsid infectious agents
- Capsid-targeting antivirals
- Viral evolution and structural conservation across families