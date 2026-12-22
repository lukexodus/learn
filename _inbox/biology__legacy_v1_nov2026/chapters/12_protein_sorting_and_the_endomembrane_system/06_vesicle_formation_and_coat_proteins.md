## Vesicle Formation and Coat Proteins


### Overview

**Vesicle formation** is the process by which a donor membrane bends, captures selected cargo, pinches off, and releases a small transport carrier (typically 40–150 nm in diameter) that carries soluble and membrane cargo to an acceptor compartment. **Coat proteins** are cytosolic protein assemblies that are recruited to the donor membrane and perform two coupled jobs: they select cargo, and they deform the membrane into a bud.

Three formal concepts are restated here so the topic is self-contained:

- **Small GTPase switch:** A monomeric GTP-binding protein (for example Sar1 or Arf1) that is active when bound to GTP and inactive when bound to GDP. A **guanine nucleotide exchange factor (GEF)** loads GTP, and a **GTPase-activating protein (GAP)** accelerates GTP hydrolysis.
- **Sorting signal:** A short peptide motif, or a folded surface patch, on a cargo protein that is recognized by a coat subunit or by an adaptor protein.
- **SNARE protein:** A membrane-anchored fusion protein with a characteristic helical SNARE motif. Cognate vesicle (v-) and target (t-) SNAREs zipper into a four-helix bundle that drives membrane fusion.

Three coat systems account for most vesicular traffic in the endomembrane system:

| Coat | Principal route |
| --- | --- |
| **COPII** | Endoplasmic reticulum (ER) to ER-Golgi intermediate compartment (ERGIC) and Golgi (anterograde) |
| **COPI** | Golgi and ERGIC to ER, and within the Golgi (retrograde) |
| **Clathrin with adaptors** | Plasma membrane to endosomes; trans-Golgi network (TGN) to endosomes and lysosomes; endosome to TGN |

Additional systems (retromer, caveolae, exomer, ESCRT-III) handle other routes. The mechanisms below are consensus models, and details vary with organism, cell type, and cargo.

**Key Points**

- Coat assembly is **nucleated by a regulated switch**: an active small GTPase or a specific phosphoinositide lipid marks the donor membrane.
- Coats are **bipartite or multilayered**: an inner layer binds the membrane and cargo, and an outer layer polymerizes into a lattice or cage.
- Bud formation must overcome the **bending energy** of the membrane, and the coat supplies binding energy to pay for it.
- **Scission** and **uncoating** are separate, regulated steps, and uncoating is required before the vesicle can tether and fuse.

### Historical Foundation

- **1964:** Roth and Porter described bristle-coated pits and vesicles during yolk protein uptake in mosquito oocytes.
- **1975:** Barbara Pearse isolated the principal coat protein from coated vesicles and named it **clathrin**.
- **1970s–1980s:** Randy Schekman and colleagues isolated yeast *sec* mutants that accumulate secretory intermediates, and James Rothman and colleagues established cell-free Golgi transport assays. Together they defined the genetic and biochemical components of vesicular transport.
- **1989–1991:** Non-clathrin coated vesicles were isolated from Golgi preparations, and their coat protein was named **coatomer** (the basis of COPI).
- **1994:** Barlowe and colleagues in the Schekman laboratory reconstituted **COPII** budding from the ER with purified components.
- **1993:** The **SNARE hypothesis** was proposed to explain membrane fusion specificity.
- **2013:** Rothman, Schekman, and Südhof received the Nobel Prize in Physiology or Medicine for discoveries of the machinery regulating vesicle traffic.

### General Stages of Vesicle Budding

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 410" width="900" height="410" font-family="Arial, Helvetica, sans-serif">
<rect width="900" height="410" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Stages of Coated Vesicle Formation (svg_diagram)</text>
<text x="10" y="62" font-size="12" font-weight="bold" fill="#444444">Cytosol</text>
<text x="10" y="274" font-size="12" font-weight="bold" fill="#444444">Lumen</text>
<line x1="15" y1="250" x2="165" y2="250" stroke="#a6842c" stroke-width="8" />
<rect x="105" y="228" width="44" height="20" fill="#e8d5f5" stroke="#5b3a99" stroke-width="2" />
<text x="127" y="242" text-anchor="middle" font-size="11" fill="#111111">GEF</text>
<circle cx="60" cy="236" r="10" fill="#cfe3ff" stroke="#1f4e99" stroke-width="2" />
<text x="60" y="214" text-anchor="middle" font-size="11" fill="#111111">GTPase</text>
<line x1="104" y1="238" x2="73" y2="238" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<path d="M195,250 L235,250 Q270,215 305,250 L345,250" fill="none" stroke="#a6842c" stroke-width="8" />
<path d="M236,242 Q270,205 304,242" fill="none" stroke="#1f4e99" stroke-width="7" />
<rect x="252" y="231" width="8" height="10" fill="#c62828" />
<rect x="280" y="231" width="8" height="10" fill="#c62828" />
<path d="M375,250 L410,250 Q450,185 490,250 L525,250" fill="none" stroke="#a6842c" stroke-width="8" />
<path d="M412,242 Q450,172 488,242" fill="none" stroke="#1f4e99" stroke-width="7" />
<path d="M408,236 Q450,160 492,236" fill="none" stroke="#e08a00" stroke-width="8" />
<rect x="430" y="217" width="8" height="10" fill="#c62828" />
<rect x="462" y="217" width="8" height="10" fill="#c62828" />
<path d="M555,250 L612,250 Q619,250 618,240" fill="none" stroke="#a6842c" stroke-width="8" />
<path d="M705,250 L648,250 Q641,250 642,240" fill="none" stroke="#a6842c" stroke-width="8" />
<circle cx="630" cy="212" r="30" fill="none" stroke="#a6842c" stroke-width="6" />
<path d="M657.6,235.1 A36,36 0 1,0 602.4,235.1" fill="none" stroke="#1f4e99" stroke-width="6" />
<path d="M662.9,239.6 A43,43 0 1,0 597.1,239.6" fill="none" stroke="#e08a00" stroke-width="7" />
<ellipse cx="630" cy="244" rx="15" ry="5" fill="none" stroke="#c62828" stroke-width="3" />
<rect x="617" y="204" width="8" height="10" fill="#c62828" />
<rect x="636" y="204" width="8" height="10" fill="#c62828" />
<line x1="735" y1="250" x2="885" y2="250" stroke="#a6842c" stroke-width="8" />
<circle cx="810" cy="210" r="28" fill="none" stroke="#a6842c" stroke-width="6" />
<rect x="800" y="204" width="8" height="10" fill="#c62828" />
<rect x="816" y="204" width="8" height="10" fill="#c62828" />
<circle cx="762" cy="185" r="6" fill="#cfe3ff" stroke="#1f4e99" stroke-width="2" />
<circle cx="860" cy="180" r="6" fill="#ffd9a8" stroke="#e08a00" stroke-width="2" />
<circle cx="868" cy="228" r="6" fill="#cfe3ff" stroke="#1f4e99" stroke-width="2" />
<circle cx="752" cy="222" r="6" fill="#ffd9a8" stroke="#e08a00" stroke-width="2" />
<g font-size="13" font-weight="bold" fill="#111111" text-anchor="middle">
<text x="90" y="300">1. GTPase activation</text>
<text x="270" y="300">2. Inner coat, cargo</text>
<text x="450" y="300">3. Outer coat assembly</text>
<text x="630" y="300">4. Scission</text>
<text x="810" y="300">5. Uncoating, release</text>
</g>
<g font-size="11" fill="#111111" text-anchor="middle">
<text x="90" y="320">GEF swaps GDP for GTP;</text>
<text x="90" y="335">GTPase inserts its</text>
<text x="90" y="350">amphipathic helix</text>
<text x="270" y="320">Adaptors bind GTPase,</text>
<text x="270" y="335">lipids, and cargo signals;</text>
<text x="270" y="350">cargo is concentrated</text>
<text x="450" y="320">Polymerizing scaffold</text>
<text x="450" y="335">imposes curvature and</text>
<text x="450" y="350">deepens the bud</text>
<text x="630" y="320">Neck constricts and</text>
<text x="630" y="335">fission machinery acts</text>
<text x="630" y="350">(Sar1 helix, dynamin)</text>
<text x="810" y="320">GTP hydrolysis and</text>
<text x="810" y="335">lipid or chaperone action</text>
<text x="810" y="350">shed the coat</text>
</g>
<line x1="20" y1="382" x2="46" y2="382" stroke="#a6842c" stroke-width="6" />
<text x="52" y="386" font-size="11" fill="#111111">Membrane</text>
<line x1="130" y1="382" x2="156" y2="382" stroke="#1f4e99" stroke-width="6" />
<text x="162" y="386" font-size="11" fill="#111111">Inner coat or adaptor</text>
<line x1="310" y1="382" x2="336" y2="382" stroke="#e08a00" stroke-width="6" />
<text x="342" y="386" font-size="11" fill="#111111">Outer coat</text>
<rect x="430" y="377" width="8" height="10" fill="#c62828" />
<text x="444" y="386" font-size="11" fill="#111111">Cargo</text>
<ellipse cx="520" cy="382" rx="13" ry="5" fill="none" stroke="#c62828" stroke-width="3" />
<text x="540" y="386" font-size="11" fill="#111111">Fission site</text>
</svg>

**Stage details**

1. **Initiation:** A GEF activates a small GTPase on the donor membrane. For Sar1 and Arf1, GTP binding exposes an N-terminal amphipathic helix that inserts into the cytosolic leaflet. For clathrin-mediated endocytosis, the plasma membrane lipid PI(4,5)P₂ and early adaptors serve as the initiating mark.
2. **Cargo capture:** Inner coat or adaptor subunits bind the active GTPase, specific lipids, and cargo sorting signals, so cargo is concentrated at the bud site.
3. **Polymerization:** The outer coat assembles into a cage or lattice. This adds binding energy and a geometric constraint that favors curvature.
4. **Scission:** The neck between the bud and the donor membrane is constricted and severed. Different systems use different fission machinery.
5. **Uncoating:** The coat is shed, which exposes the vesicle surface for Rab-dependent tethering and SNARE-mediated fusion.

### Membrane Curvature: Physical Basis

#### Mechanisms That Bend Membranes

| Mechanism | Description | Examples |
| --- | --- | --- |
| **Scaffolding** | A rigid lattice or cage imposes its own curvature on bound membrane | Clathrin cage, COPII cuboctahedral cage, COPI triads |
| **Amphipathic helix insertion** | A helix inserts into one leaflet and acts like a wedge | Sar1 and Arf1 N-terminal helices; epsin ENTH helix |
| **BAR domains** | Crescent-shaped dimers bind and tubulate membranes | Amphiphysin, endophilin (N-BAR); FCHo, syndapin (F-BAR) |
| **Lipid shape and asymmetry** | Cone-shaped lipids and leaflet asymmetry favor spontaneous curvature | Lysophospholipids, phosphoinositides |
| **Protein crowding** | Steric pressure from laterally crowded proteins bends the membrane | Reported for crowded cargo and disordered protein regions |
| **Cytoskeletal force** | Actin polymerization pulls or pushes the bud | Clathrin-mediated endocytosis under high membrane tension or turgor |

#### Energetics

The Helfrich bending energy of a closed spherical vesicle with zero spontaneous curvature is independent of its radius:

$$E_{bend} = 8\pi\kappa$$

Here $\kappa$ is the membrane bending rigidity, typically about $20\,k_BT$ for a fluid phospholipid bilayer (approximate; varies with composition).

A coat that binds with free energy density $\varepsilon$ per unit area can drive budding against membrane tension $\sigma$ when:

$$\varepsilon > \sigma + \frac{2\kappa}{r^{2}}$$

where $r$ is the bud radius. The term $2\kappa/r^2$ is the bending cost per unit area. The inequality is a simplified model that neglects neck line tension, spontaneous curvature, and lateral protein interactions. Its main lessons are that small buds are costlier per unit area, and that elevated tension raises the coat energy required.

**Example:** For $\kappa = 20\,k_BT$ and $r = 30$ nm, $2\kappa/r^2 = 40/900 = 0.0444\ k_BT/\text{nm}^2$. At 310 K, $k_BT \approx 4.28$ pN·nm, so this equals about $0.19$ pN/nm (equivalent to $0.19$ mN/m). Cellular membrane tensions are reported in the range of roughly 0.01 to 0.3 mN/m, which is why additional force from actin can be needed when tension is high.

#### Why Coats Are Layered

- An **inner layer** that contacts the lipid bilayer and cargo can be small and specific.
- An **outer layer** provides lateral cohesion. Polymerization is cooperative, so a modest binding energy per subunit sums to a large total.
- Layering lets the cell regulate cargo selection (inner layer) separately from curvature (outer layer).

### Regulatory GTPases and Lipid Codes

#### Sar1 and Arf Family

| Property | Sar1 | Arf1 (and Arf3–5) | Arf6 |
| --- | --- | --- | --- |
| Main coat partner | COPII | COPI, AP-1, AP-3, AP-4, GGA | Plasma membrane trafficking and actin |
| Membrane | ER | Golgi, ERGIC, TGN, endosomes | Plasma membrane, endosomes |
| Membrane anchor | N-terminal amphipathic helix | N-terminal amphipathic helix plus myristoyl group | Same |
| GEF | Sec12 (SAR1 exchange factor, ER membrane) | Sec7-domain GEFs: GBF1, BIG1/2 | EFA6 and cytohesin family |
| GAP | Sec23 (coat subunit) | ArfGAP1, ArfGAP2/3 | ASAP, ACAP, and others |
| Mammalian isoforms | SAR1A, SAR1B | ARF1, ARF3, ARF4, ARF5 | ARF6 |

- **Myristoyl switch:** In the GDP-bound state, the Arf myristoyl group and N-terminal helix are tucked into a hydrophobic pocket. GTP binding triggers conformational change that releases them for membrane insertion.
- **Naming:** Arf stands for **ADP-ribosylation factor**, because it was first identified as a protein cofactor required for cholera toxin activity.
- **Sec7 domain:** The catalytic domain of Arf GEFs. The fungal metabolite **brefeldin A (BFA)** traps an abortive Arf-GDP–Sec7 complex and inhibits GBF1, BIG1, and BIG2.
- **Curvature-sensing GAP:** ArfGAP1 carries **ALPS motifs** that bind strongly to highly curved, lipid-packing-defective membranes. As a result, ArfGAP1 activity rises as a bud becomes more curved, which builds a timer that triggers coat release after budding.

#### Rab GTPases and Phosphoinositides

- **Rab GTPases** mark organelle identity and recruit tethering factors and motors to a vesicle or compartment. Examples include Rab1 (ER–Golgi), Rab5 (early endosome), Rab7 (late endosome), and Rab11 (recycling endosome).
- **Phosphoinositides** act as a lipid identity code: PI4P enriches at the Golgi and TGN, PI(4,5)P₂ at the plasma membrane, PI3P on early endosomes, and PI(3,5)P₂ on late endosomes. Many adaptors, including AP-1, AP-2, and epsins, read these lipids.

### COPII: ER Export

#### Components

| Component | Gene(s) in humans | Function |
| --- | --- | --- |
| Sar1 | *SAR1A*, *SAR1B* | GTPase; inserts helix into ER membrane; contributes to fission |
| Sec12 | *PREB* | ER-membrane GEF for Sar1 |
| Sec23 | *SEC23A*, *SEC23B* | Binds Sar1-GTP; GAP activity; part of inner coat |
| Sec24 | *SEC24A–D* | Cargo-binding subunit of inner coat |
| Sec13/Sec31 | *SEC13*, *SEC31A*, *SEC31B* | Heterotetramer (two Sec13 and two Sec31) forming outer-coat rods |
| Sec16 | *SEC16A*, *SEC16B* | Scaffold that organizes ER exit sites (ERES) |
| TANGO1 family | *MIA3* (TANGO1), *MIA2* (cTAGE5) | Recruits and organizes COPII for large cargo such as procollagen |

#### Mechanism

```mermaid
flowchart TD
    A["Sec12 exchanges GDP for GTP on Sar1 at ER exit site (ERES)"] --> B["Sar1-GTP inserts amphipathic helix into cytosolic leaflet"]
    B --> C["Sec23/Sec24 binds Sar1-GTP: pre-budding complex"]
    C --> D["Sec24 binds cargo signals and cargo receptors"]
    D --> E["Sec13/Sec31 recruited; rods assemble into outer cage"]
    E --> F["Membrane curvature increases; bud forms"]
    F --> G["Neck constricts; Sar1 helix and coat contribute to scission"]
    G --> H["Sec31 stimulates Sec23 GAP activity; Sar1 hydrolyzes GTP"]
    H --> I["Coat dissociates; carrier tethers to ERGIC or cis-Golgi"]
    I --> J["SNAREs (for example Sec22b, Bet1, GS27, syntaxin 5) drive fusion"]
```

1. **Activation:** Sec12 acts at ERES, specialized ER regions where coat assembly is concentrated. Sar1-GTP anchors itself with its amphipathic helix.
2. **Inner coat recruitment:** Sec23 binds Sar1-GTP, and Sec24 binds cargo. The Sec23/Sec24 heterodimer has a bow-tie shape with the cargo-binding surface facing the membrane.
3. **Outer coat assembly:** Sec13/Sec31 binds through a proline-rich region of Sec31 that contacts Sec23 and Sar1. In vitro, Sec13/Sec31 self-assembles into a **cuboctahedron** (a polyhedron with 12 vertices, 24 edges, and 14 faces) about 60 nm in diameter, with each of the 24 edges formed by one Sec13/Sec31 heterotetramer.
4. **Fission:** Insertion of the Sar1 helix has been proposed to drive neck scission in vitro. The relative contributions of Sar1, the coat, and other cofactors in cells are still under investigation.
5. **Uncoating:** Sec31 binding stimulates the GAP activity of Sec23 on Sar1. Reconstituted assays report a stimulation on the order of ten-fold, though the magnitude depends on conditions. Hydrolysis weakens Sar1's membrane attachment and triggers coat release.

#### Cargo Selection

- **Direct cargo recognition:** Sec24 has multiple distinct cargo-binding sites that recognize ER export signals, including the **di-acidic motif D-x-E**, hydrophobic motifs, and other short motifs found in cytosolic tails of transmembrane proteins. Different Sec24 paralogs show partially distinct cargo preferences.
- **Cargo receptors for soluble cargo:** Soluble proteins cannot bind the coat directly and use transmembrane receptors that bind cargo in the lumen and the coat in the cytosol. **ERGIC-53 (LMAN1)** with MCFD2 exports selected glycoproteins such as coagulation factors V and VIII. **p24 family proteins (TMED)** and **SURF4 (yeast Erv29 homolog)** act as receptors for other soluble cargo.
- **Bulk flow:** Some abundant soluble proteins can be exported without a receptor, but at lower concentration than receptor-mediated cargo.
- **SNARE incorporation:** Sec24 binds SNAREs, which ensures the carrier carries the machinery required for fusion.
- **ER retention and quality control:** Folding status filters cargo before export, because misfolded proteins are retained by chaperones and are not packaged efficiently. The retention machinery operates upstream of coat recruitment.

#### Large Cargo

Procollagen trimers are about 300 nm long and exceed the size of a standard COPII vesicle.

- **TANGO1 and cTAGE5** assemble at ERES, bind procollagen through the lumenal domain, and organize COPII and Sec16 at the cytosolic side.
- Monoubiquitination of Sec31 by the **CUL3–KLHL12** ubiquitin ligase has been proposed to enlarge COPII carriers for large cargo, although models differ on the details.
- Tubular and pleomorphic COPII carriers form in addition to spherical vesicles. [Inference] The extent to which large carriers are discrete vesicles versus tubular extensions that remain connected to the ER at early times is not fully resolved.

### COPI: Retrograde and Intra-Golgi Transport

#### Components

**Coatomer** is a cytosolic heptameric complex of subunits α, β, β′, γ, δ, ε, and ζ, organized into two subcomplexes:

| Subcomplex | Subunits | Features |
| --- | --- | --- |
| **B-subcomplex (outer)** | α-COP, β′-COP, ε-COP | α and β′ have N-terminal WD40 β-propeller domains |
| **F-subcomplex (inner)** | β-COP, γ-COP, δ-COP, ζ-COP | Structurally related to the adaptor protein (AP) complexes; binds Arf1 |

Human cells express paralogs γ1/γ2-COP and ζ1/ζ2-COP.

#### Mechanism

1. **Arf1 activation:** GBF1 (cis-Golgi and ERGIC) activates Arf1. Arf1-GTP inserts its myristoyl group and helix into the membrane.
2. **Coatomer recruitment:** Coatomer binds Arf1-GTP through the β-COP and γ-COP subunits, and also binds cargo and membrane lipids.
3. **Lattice formation:** In reconstituted systems and cryo-electron tomography, coatomer assembles into a lattice built from **triads** of coatomer units that are linked together. Arf1 molecules are arranged beneath the coat.
4. **Cargo capture:** Cargo cytosolic tails bind the WD40 domains of α-COP and β′-COP, and the μ-homology domain of δ-COP binds other motifs.
5. **Scission:** The mechanism is less well defined than for clathrin. Proposed contributions include Arf1 helix insertion, curvature generated by the lattice, and accessory factors such as CtBP1-S/BARS. [Unverified] The relative importance of each contribution in vivo is not settled.
6. **Uncoating:** ArfGAP proteins stimulate GTP hydrolysis on Arf1, with coatomer itself enhancing the GAP activity. Loss of Arf1-GTP releases the coat.

#### Cargo Signals

| Signal | Cargo class | Recognition |
| --- | --- | --- |
| **KKXX** (and KXKXX) | Type I ER membrane proteins retrieved from Golgi | WD40 domains of α-COP and β′-COP |
| **Di-aromatic (FF) and related motifs** | p24 family proteins | γ-COP and ζ-COP surface |
| **WxW motifs** | Golgi-resident proteins | δ-COP μHD |
| **KDEL receptor** | Soluble ER residents with KDEL tail | Receptor binds KDEL in the acidic Golgi; the receptor tail is COPI-binding after ligand binding |
| **RKR (arginine-based) signals** | Unassembled multisubunit membrane proteins | COPI-dependent retrieval |

#### Roles and Debates

- COPI mediates **retrograde transport** of escaped ER residents, recycling of cargo receptors, and recycling of SNAREs and Golgi enzymes.
- The role of COPI in **intra-Golgi transport** has been debated. In the **cisternal maturation** model, cisternae themselves progress from cis to trans while COPI vesicles carry resident enzymes backward. In the **vesicular transport** model, anterograde vesicles move cargo between stable cisternae. Current views generally combine elements of both, and the balance may vary by cargo type and cell type.
- Coatomer is also implicated in lipid droplet biology and lipid metabolism.

### Clathrin and Adaptor Proteins

#### Clathrin Structure

A **triskelion** is the three-legged building block of the clathrin coat. It contains three heavy chains (about 190 kDa each) joined at a central hub, and a light chain (about 25 kDa) bound to each heavy chain.

- Triskelia pack into polyhedral cages built from **12 pentagons** and a variable number of **hexagons**. By Euler's formula for a closed polyhedron:

$$V - E + F = 2$$

- For a cage with $h$ hexagons, the numbers of faces, vertices (each occupied by one triskelion hub), and edges are $F = 12 + h$, $V = 20 + 2h$, and $E = 3V/2$.

| $h$ | Faces | Vertices (triskelia) | Edges | Description |
| --- | --- | --- | --- | --- |
| 0 | 12 | 20 | 30 | Dodecahedron-like minimal cage |
| 4 | 16 | 28 | 42 | "Mini coat" |
| 8 | 20 | 36 | 54 | Hexagonal barrel |
| 20 | 32 | 60 | 90 | Truncated-icosahedron (soccer-ball) cage |

- Flat lattices consisting mostly of hexagons are observed at the plasma membrane. Pentagon incorporation requires rearrangement, and clathrin plaques can convert to curved pits.
- The N-terminal **β-propeller (terminal domain)** of each heavy chain binds **clathrin-box motifs** (consensus L-Φ-x-Φ-[D/E], where Φ is a bulky hydrophobic residue) in adaptors and accessory proteins.

#### Adaptor Complexes

Clathrin does not bind membranes or cargo directly. Adaptors link clathrin to membrane lipids and cargo.

| Adaptor | Subunits | Location | Main role |
| --- | --- | --- | --- |
| **AP-2** | α, β2, μ2, σ2 | Plasma membrane | Cargo selection for clathrin-mediated endocytosis |
| **AP-1** | γ, β1, μ1, σ1 | TGN and endosomes | Bidirectional TGN–endosome sorting |
| **AP-3** | δ, β3, μ3, σ3 | Endosomes and TGN | Cargo to lysosomes and lysosome-related organelles |
| **AP-4** | ε, β4, μ4, σ4 | TGN | Cargo export, including ATG9A in neurons |
| **AP-5** | ζ, β5, μ5, σ5 | Late endosome | Endosome recycling; associated with SPG11 and SPG15 |
| **GGA1–3** | GAT, GAE, VHS domains | TGN | Mannose 6-phosphate receptor sorting (Arf1-dependent) |

Each AP complex is a heterotetramer: two large subunits, a medium subunit (μ), and a small subunit (σ). Clathrin binds mainly AP-1, AP-2, and GGAs. AP-3 and AP-4 can function with limited or no clathrin involvement.

#### AP-2 Cargo Recognition

| Signal | Recognized by |
| --- | --- |
| **YxxΦ** (tyrosine motif) | μ2 C-terminal domain |
| **[D/E]xxxL[L/I]** (dileucine motif) | α–σ2 hemicomplex |
| **NPxY** | Clathrin-associated sorting proteins (ARH, Dab2), which bind PI(4,5)P₂ and clathrin |
| **DxxLL** | GGA VHS domain (TGN) |
| **Acidic clusters** | PACS-1 and AP-1 |

- AP-2 binds PI(4,5)P₂ through α and μ2. On binding, AP-2 undergoes a conformational change from a **closed** state to an **open** state that exposes cargo-binding sites. Phosphorylation of μ2 at Thr156 by AAK1 stabilizes the open state.
- The LDL receptor illustrates the principle: mutations in its NPxY signal cause internalization-defective receptors and familial hypercholesterolemia, and loss of the adaptor ARH has a similar effect.

#### Clathrin-Mediated Endocytosis

```mermaid
flowchart TD
    A["Nucleation: FCHo, Eps15, intersectin and AP-2 bind PI(4,5)P2"] --> B["AP-2 opens; binds cargo signals (YxxPhi, dileucine, NPxY adaptors)"]
    B --> C["Clathrin recruited through clathrin boxes; lattice grows"]
    C --> D["Curvature: epsin ENTH helix, BAR proteins; actin assists under high tension"]
    D --> E["Neck formation: endophilin and amphiphysin recruit dynamin"]
    E --> F["Dynamin helix assembles at neck; GTP hydrolysis drives fission"]
    F --> G["Free clathrin-coated vesicle"]
    G --> H["Synaptojanin dephosphorylates PI(4,5)P2; auxilin or GAK recruits Hsc70"]
    H --> I["ATP-dependent uncoating; vesicle fuses with early endosome"]
```

1. **Nucleation and cargo capture:** Pioneer proteins (FCHo, Eps15, intersectin) and AP-2 assemble on PI(4,5)P₂-rich membrane. Cargo engagement stabilizes the nascent pit.
2. **Lattice growth and curvature:** Clathrin polymerization together with epsin (whose ENTH domain inserts an amphipathic helix) and BAR proteins curves the membrane. Typical clathrin-coated vesicles for endocytosis are roughly 100–150 nm in diameter, though sizes vary by cell type and cargo.
3. **Fission:** The large GTPase **dynamin** (isoforms DNM1, DNM2, DNM3) polymerizes into a helical collar at the neck. In vitro the helical tubes have an outer diameter of about 50 nm. GTP hydrolysis drives constriction and fission, with models differing on whether the dominant action is constriction, helical ratcheting, or a combination.
4. **Uncoating:** **Synaptojanin** dephosphorylates PI(4,5)P₂, weakening adaptor binding. **Auxilin** (neuronal) or **GAK** (ubiquitous) recruits the chaperone **Hsc70**, which uses ATP hydrolysis to disassemble the clathrin lattice.
5. **Timescale:** Productive clathrin-coated pits at the plasma membrane typically persist from tens of seconds to a few minutes in imaging experiments (varies with cell type and cargo load).

#### Clathrin at the TGN and Endosomes

- At the TGN, **Arf1-GTP and PI4P** recruit AP-1 and GGAs. GGAs bind mannose 6-phosphate receptors through their DxxLL motifs and carry lysosomal hydrolases to endosomes.
- **Epsin-related (EpsinR/CLINT1)** and other accessory proteins contribute to specific cargo and SNARE sorting.
- Clathrin-coated buds on endosomes sort cargo to lysosomes or recycling routes.

### Other Budding and Coat Systems

| System | Components | Function |
| --- | --- | --- |
| **Retromer** | VPS26–VPS29–VPS35 trimer; sorting nexins (SNX-BAR, SNX3, SNX27) | Retrieval of cargo from endosomes to the TGN or plasma membrane; works with the WASH complex for actin-assisted tubulation |
| **Caveolae** | Caveolin-1/3, cavins, EHD2, dynamin | Flask-shaped, 50–80 nm plasma membrane invaginations; mechanosensing and lipid regulation |
| **Exomer (yeast)** | Chs5, Chs6 and related ChAPs | Cargo sorting at the TGN for plasma membrane delivery |
| **ESCRT-III** | CHMP proteins, Vps4 | Topologically distinct "reverse" budding away from the cytosol (multivesicular bodies, viral budding, cytokinesis, membrane repair) |
| **Tubular carriers and CARTS** | Golgi-derived carriers with protein kinase D and other regulators | TGN to plasma membrane transport; coat identity less defined |

### Comparison of Major Coats

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="900" height="440" font-family="Arial, Helvetica, sans-serif">
<rect width="900" height="440" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Layered Architecture of Major Vesicle Coats (svg_diagram)</text>
<rect x="30" y="46" width="260" height="30" fill="#e0e0e0" stroke="#555555" stroke-width="2" />
<text x="160" y="66" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">COPII</text>
<rect x="320" y="46" width="260" height="30" fill="#e0e0e0" stroke="#555555" stroke-width="2" />
<text x="450" y="66" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">COPI</text>
<rect x="610" y="46" width="260" height="30" fill="#e0e0e0" stroke="#555555" stroke-width="2" />
<text x="740" y="66" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Clathrin and adaptors</text>
<rect x="30" y="88" width="260" height="60" fill="#ffd9a8" stroke="#a65a00" stroke-width="2" />
<text x="160" y="114" text-anchor="middle" font-size="12" fill="#111111">Outer coat: Sec13/Sec31</text>
<text x="160" y="132" text-anchor="middle" font-size="12" fill="#111111">heterotetramer cage</text>
<rect x="320" y="88" width="260" height="60" fill="#ffd9a8" stroke="#a65a00" stroke-width="2" />
<text x="450" y="114" text-anchor="middle" font-size="12" fill="#111111">B-subcomplex: α, β′, ε</text>
<text x="450" y="132" text-anchor="middle" font-size="12" fill="#111111">outer layer</text>
<rect x="610" y="88" width="260" height="60" fill="#ffd9a8" stroke="#a65a00" stroke-width="2" />
<text x="740" y="114" text-anchor="middle" font-size="12" fill="#111111">Clathrin triskelia</text>
<text x="740" y="132" text-anchor="middle" font-size="12" fill="#111111">heavy chains plus light chains</text>
<rect x="30" y="158" width="260" height="60" fill="#cfe3ff" stroke="#1f4e99" stroke-width="2" />
<text x="160" y="184" text-anchor="middle" font-size="12" fill="#111111">Inner coat: Sec23/Sec24</text>
<text x="160" y="202" text-anchor="middle" font-size="12" fill="#111111">cargo adaptor and Sar1 GAP</text>
<rect x="320" y="158" width="260" height="60" fill="#cfe3ff" stroke="#1f4e99" stroke-width="2" />
<text x="450" y="184" text-anchor="middle" font-size="12" fill="#111111">F-subcomplex: β, γ, δ, ζ</text>
<text x="450" y="202" text-anchor="middle" font-size="12" fill="#111111">adaptor-like layer</text>
<rect x="610" y="158" width="260" height="60" fill="#cfe3ff" stroke="#1f4e99" stroke-width="2" />
<text x="740" y="184" text-anchor="middle" font-size="12" fill="#111111">Adaptors: AP-1, AP-2, GGA,</text>
<text x="740" y="202" text-anchor="middle" font-size="12" fill="#111111">epsin, CALM</text>
<rect x="30" y="228" width="260" height="50" fill="#e8d5f5" stroke="#5b3a99" stroke-width="2" />
<text x="160" y="249" text-anchor="middle" font-size="12" fill="#111111">Sar1-GTP (Sec12 GEF)</text>
<text x="160" y="266" text-anchor="middle" font-size="12" fill="#111111">amphipathic helix inserts</text>
<rect x="320" y="228" width="260" height="50" fill="#e8d5f5" stroke="#5b3a99" stroke-width="2" />
<text x="450" y="249" text-anchor="middle" font-size="12" fill="#111111">Arf1-GTP (GBF1, BIG1/2 GEFs)</text>
<text x="450" y="266" text-anchor="middle" font-size="12" fill="#111111">myristoyl group and helix insert</text>
<rect x="610" y="228" width="260" height="50" fill="#e8d5f5" stroke="#5b3a99" stroke-width="2" />
<text x="740" y="249" text-anchor="middle" font-size="12" fill="#111111">Arf1-GTP (TGN) or</text>
<text x="740" y="266" text-anchor="middle" font-size="12" fill="#111111">PI(4,5)P2 (plasma membrane)</text>
<rect x="30" y="288" width="260" height="28" fill="#f6e3b4" stroke="#a6842c" stroke-width="2" />
<text x="160" y="307" text-anchor="middle" font-size="12" fill="#111111">ER membrane</text>
<rect x="320" y="288" width="260" height="28" fill="#f6e3b4" stroke="#a6842c" stroke-width="2" />
<text x="450" y="307" text-anchor="middle" font-size="12" fill="#111111">Golgi and ERGIC membrane</text>
<rect x="610" y="288" width="260" height="28" fill="#f6e3b4" stroke="#a6842c" stroke-width="2" />
<text x="740" y="307" text-anchor="middle" font-size="12" fill="#111111">TGN, endosome, plasma membrane</text>
<rect x="30" y="328" width="260" height="50" fill="#f4f4f4" stroke="#555555" stroke-width="1.5" />
<text x="160" y="349" text-anchor="middle" font-size="11" fill="#111111">Signals: D-x-E, hydrophobic motifs</text>
<text x="160" y="366" text-anchor="middle" font-size="11" fill="#111111">Receptors: ERGIC-53, p24, SURF4</text>
<rect x="320" y="328" width="260" height="50" fill="#f4f4f4" stroke="#555555" stroke-width="1.5" />
<text x="450" y="349" text-anchor="middle" font-size="11" fill="#111111">Signals: KKXX, KXKXX, di-aromatic</text>
<text x="450" y="366" text-anchor="middle" font-size="11" fill="#111111">Receptor: KDEL receptor</text>
<rect x="610" y="328" width="260" height="50" fill="#f4f4f4" stroke="#555555" stroke-width="1.5" />
<text x="740" y="349" text-anchor="middle" font-size="11" fill="#111111">Signals: YxxΦ, [DE]xxxL[LI], NPxY, DxxLL</text>
<text x="740" y="366" text-anchor="middle" font-size="11" fill="#111111">Clathrin box: L-Φ-x-Φ-[DE]</text>
<rect x="30" y="388" width="260" height="30" fill="#cdeccd" stroke="#2e7d32" stroke-width="2" />
<text x="160" y="408" text-anchor="middle" font-size="12" fill="#111111">Route: ER to ERGIC and Golgi</text>
<rect x="320" y="388" width="260" height="30" fill="#cdeccd" stroke="#2e7d32" stroke-width="2" />
<text x="450" y="408" text-anchor="middle" font-size="12" fill="#111111">Route: Golgi to ER, intra-Golgi</text>
<rect x="610" y="388" width="260" height="30" fill="#cdeccd" stroke="#2e7d32" stroke-width="2" />
<text x="740" y="408" text-anchor="middle" font-size="12" fill="#111111">Route: PM to endosome, TGN to endosome</text>
</svg>

| Feature | COPII | COPI | Clathrin with adaptors |
| --- | --- | --- | --- |
| Recruiting switch | Sar1-GTP | Arf1-GTP | Arf1-GTP (TGN) or PI(4,5)P₂ (plasma membrane) |
| GEF | Sec12 | GBF1, BIG1/2 | Sec7 GEFs (TGN); not GEF-dependent at the plasma membrane |
| GAP | Sec23 (coat subunit) | ArfGAP1/2/3 | Not applicable at the plasma membrane |
| Cargo-binding subunit | Sec24 | α-COP, β′-COP, δ-COP, γ-COP | AP-2 μ2/α/σ2; AP-1; GGAs |
| Outer scaffold | Sec13/Sec31 cuboctahedron | Triads of coatomer | Clathrin polyhedral cage |
| Fission mechanism | Sar1 helix, coat-driven (debated) | Arf1, coatomer lattice, accessory factors (debated) | Dynamin |
| Uncoating trigger | GTP hydrolysis on Sar1 | GTP hydrolysis on Arf1 | Synaptojanin, auxilin/GAK, Hsc70 |
| Typical size | About 60–80 nm (up to larger tubular carriers) | About 60–100 nm | About 60–200 nm |
| Inhibitors and dominant mutants | Sar1[T39N], Sar1[H79G] | Brefeldin A, Golgicide A, Arf1[T31N] | Dynasore, Pitstop 2, dominant-negative dynamin K44A |

### Cargo Selection and Sorting Principles

- **Signal-mediated sorting:** Coat subunits recognize short cytosolic motifs, so cargo with the right signal is enriched in vesicles. Cargo concentration can reach tens of fold relative to the donor membrane.
- **Receptor-mediated sorting:** Soluble cargo is captured by transmembrane receptors that bridge lumenal cargo and cytosolic coat.
- **Bulk flow:** Cargo lacking retention or retrieval signals can leave without enrichment, at the rate set by vesicle formation.
- **Retention:** Resident proteins carry retention signals, hydrophobic matching between transmembrane domains and bilayer thickness, or oligomerization, which keeps them out of vesicles. Lipid-based sorting involving sphingolipid and cholesterol-rich domains contributes for some cargo, such as GPI-anchored proteins.
- **Retrieval:** Proteins that escape are returned by COPI, retromer, or clathrin-dependent routes.
- **Enrichment factor:** Defined as the ratio of cargo-to-lipid in the vesicle versus the donor membrane:

$$EF = \frac{(\text{cargo}/\text{lipid})_{vesicle}}{(\text{cargo}/\text{lipid})_{donor}}$$

**Example:** If a donor membrane has 1 cargo molecule per 10,000 lipids and vesicles carry 1 cargo per 100 lipids, then $EF = (1/100)/(1/10000) = 100$.

### Linking Vesicle Formation to Targeting and Fusion

- **Uncoating before fusion:** Coat removal exposes SNAREs and Rab effectors so that docking can proceed.
- **Rab GTPases and tethers:** Rab effectors such as TRAPP complexes (ER–Golgi), golgins (p115, GM130), the COG complex (Golgi), EEA1 (early endosome), and HOPS (late endosome and lysosome) capture vesicles.
- **SNARE complexes:** A vesicle R-SNARE pairs with Qa, Qb, and Qc SNAREs on the target membrane to form a four-helix bundle. Zippering of the bundle pulls membranes together, and SM proteins (such as Munc18 and Sly1) chaperone assembly.
- **Disassembly:** The AAA+ ATPase **NSF**, together with the adaptor α-SNAP, disassembles SNARE complexes after fusion and recycles SNAREs.
- **Specificity:** Coat-based cargo and SNARE incorporation, Rab-effector interactions, and SNARE pairing together provide multiple layers of directional specificity.

### Quantitative Models

#### GTP Hydrolysis as a Budding Timer

Treat budding as a race between two first-order processes: scission with rate constant $k_s$ and GTP hydrolysis (which triggers coat loss) with rate constant $k_h$. The probability that the bud completes scission before the coat is lost and the mean time to the first event are:

$$P_{bud} = \frac{k_s}{k_s + k_h}, \qquad \langle t \rangle = \frac{1}{k_s + k_h}$$

In real systems the coat polymer shields the GTPase from GAPs and hydrolysis is regulated by coat composition and curvature, so this is a conceptual simplification.

**Example**

```python
import math

KBT = 4.28        # pN*nm at about 310 K
KBT_KCAL = 0.616  # kcal/mol at about 310 K

def vesicle_table(diameters, kappa_kbt=20.0, lipid_area=0.65):
    """Geometry and bending energetics of spherical vesicles."""
    print(f"{'d_nm':>5} {'area_nm2':>10} {'E_kBT':>8} {'E_kcal':>9} {'lipids':>9} {'sig_eq':>8}")
    for d in diameters:
        r = d / 2
        area = 4 * math.pi * r**2
        e_bend = 8 * math.pi * kappa_kbt           # independent of radius
        lipids = area / lipid_area                 # outer leaflet only
        sigma_eq = 2 * kappa_kbt * KBT / r**2      # pN/nm, equals mN/m
        print(f"{d:5d} {area:10.1f} {e_bend:8.1f} {e_bend*KBT_KCAL:9.1f} "
              f"{round(lipids):9d} {sigma_eq:8.4f}")

def clathrin_cage(h, triskelion_kda=645.0):
    """Faces, vertices (triskelia), edges, and mass for a cage with h hexagons."""
    faces = 12 + h
    verts = 20 + 2 * h
    edges = 3 * verts // 2
    return faces, verts, edges, verts * triskelion_kda / 1000.0

def bud_race(k_s, k_h):
    """Probability of scission before GTP hydrolysis, and mean time to first event."""
    return k_s / (k_s + k_h), 1.0 / (k_s + k_h)

print("Vesicle geometry (kappa = 20 kBT, 0.65 nm2 per lipid)")
vesicle_table([60, 80, 100, 200])

print()
print("Clathrin cages (triskelion = 3 x (190 + 25) kDa)")
print(f"{'h':>3} {'faces':>6} {'verts':>6} {'edges':>6} {'mass_MDa':>8}")
for h in (0, 4, 8, 20):
    f, v, e, m = clathrin_cage(h)
    print(f"{h:3d} {f:6d} {v:6d} {e:6d} {m:8.2f}")

print()
print("Scission versus GTP hydrolysis race")
print(f"{'k_s':>6} {'k_h':>6} {'P_bud':>8} {'t_mean_s':>8}")
for ks, kh in [(0.10, 0.02), (0.05, 0.02), (0.02, 0.02), (0.02, 0.10)]:
    p, t = bud_race(ks, kh)
    print(f"{ks:6.2f} {kh:6.2f} {p:8.4f} {t:8.2f}")
```

**Output**



```
Vesicle geometry (kappa = 20 kBT, 0.65 nm2 per lipid)
 d_nm   area_nm2    E_kBT    E_kcal    lipids   sig_eq
   60    11309.7    502.7     309.6     17400   0.1902
   80    20106.2    502.7     309.6     30933   0.1070
  100    31415.9    502.7     309.6     48332   0.0685
  200   125663.7    502.7     309.6    193329   0.0171

Clathrin cages (triskelion = 3 x (190 + 25) kDa)
  h  faces  verts  edges mass_MDa
  0     12     20     30    12.90
  4     16     28     42    18.06
  8     20     36     54    23.22
 20     32     60     90    38.70

Scission versus GTP hydrolysis race
   k_s    k_h    P_bud t_mean_s
  0.10   0.02   0.8333     8.33
  0.05   0.02   0.7143    14.29
  0.02   0.02   0.5000    25.00
  0.02   0.10   0.1667     8.33
```

The output was derived by hand calculation and is consistent with the code. Three points follow from the numbers:

- The **total bending energy** is the same for every vesicle size (about $503\,k_BT$), but the **per-area cost** ($\sigma_{eq}$) falls steeply as the bud becomes larger, so small buds need stronger coat binding.
- The cage geometry satisfies Euler's formula, for example $60 - 90 + 32 = 2$, and the complete 60-vertex cage has a mass of roughly 39 MDa under the stated assumptions (approximate; real masses depend on light-chain composition).
- A fast GTPase timer relative to scission ($k_h \gg k_s$) yields abortive buds, which explains why coat polymers and curvature-sensing GAPs are tuned to delay hydrolysis until the bud is nearly complete. Parameters are illustrative and real rate constants vary.

### Experimental Methods

| Method | What it tests | Typical readout |
| --- | --- | --- |
| Reconstitution with giant unilamellar vesicles (GUVs) or liposomes | Minimal components for budding | Coated buds and tubules by fluorescence or electron microscopy |
| Non-hydrolyzable GTP analogs (GMP-PNP, GTPγS) | Coat stabilization | Long-lived coated vesicles and buds that fail to uncoat |
| Dominant mutants (Sar1[T39N], Sar1[H79G], Arf1[T31N], Arf1[Q71L]) | Dependence on GTPase activation or hydrolysis | Block of ER export or Golgi trafficking; accumulation of coated intermediates |
| Brefeldin A | Arf GEF dependence | Golgi collapse into the ER, COPI loss from Golgi |
| Temperature-sensitive cargo (VSV-G ts045) | Synchronized ER export | Endo H resistance as cargo reaches the Golgi |
| RUSH (retention using selective hooks) assay | Synchronized cargo release from ER | Live imaging of cargo exit and traffic |
| Pulse-chase with Endo H digestion | ER-to-Golgi kinetics | Conversion from Endo H-sensitive to Endo H-resistant bands |
| Total internal reflection fluorescence (TIRF) microscopy | Clathrin-coated pit dynamics | Lifetime and intensity traces of AP-2, clathrin, and dynamin |
| Transferrin or EGF uptake | Clathrin-mediated endocytosis | Internalized fluorescent ligand |
| Cryo-electron tomography and subtomogram averaging | Coat architecture in vitro and in situ | Lattice structure of COPII, COPI, and clathrin |
| Cell-free ER budding and Golgi transport assays | Requirement for cytosolic factors | Packaged cargo or glycosylation changes |
| Proximity labeling and mass spectrometry | Coat interactors and cargo | Enriched proteins |
| CRISPR knockout or knockdown of coat paralogs | Cargo specificity of isoforms | Altered secretion or surface expression |

**Example: reading a dominant-mutant experiment**

| Condition | Observation | Interpretation |
| --- | --- | --- |
| Sar1[T39N] (GDP-restricted) | Secretory cargo stays in ER; Golgi shrinks | COPII budding requires Sar1 activation |
| Sar1[H79G] (GTPase-defective) | Cargo blocked; COPII accumulates at ERES | Coat disassembly is also required |
| Arf1[T31N] | COPI and AP-1 lost from Golgi; Golgi disperses | Arf1 activation recruits COPI and adaptors |
| Arf1[Q71L] | Persistent Arf1-GTP; tubulation | Hydrolysis is needed to release coats |
| Dynamin K44A | Deeply invaginated, constricted coated pits | Dynamin GTPase drives fission |

### Chemical Modulators

| Compound | Target | Effect and notes |
| --- | --- | --- |
| **Brefeldin A** | Sec7-domain GEFs GBF1, BIG1, BIG2 | Blocks COPI and AP-1 recruitment; Golgi merges with ER; some other Arf GEFs are resistant |
| **Golgicide A** | GBF1 | More selective inhibition of COPI recruitment |
| **Dynasore, Dyngo-4a** | Dynamin GTPase | Block endocytic fission; dynamin-independent effects have been reported |
| **Pitstop 2** | Clathrin terminal domain | Inhibits clathrin-box interactions; off-target effects on clathrin-independent endocytosis have been reported |
| **Hypertonic sucrose, K⁺ depletion** | Clathrin lattice assembly | Classical, nonspecific inhibition of clathrin-mediated endocytosis |
| **Cholera toxin** | Gαs ADP-ribosylation, with ARF as cofactor | Illustrates the origin of the Arf name; activates adenylate cyclase |

### Disease Relevance

| Disease or condition | Gene | Defect |
| --- | --- | --- |
| **Chylomicron retention disease (Anderson disease)** | *SAR1B* | Impaired COPII export of chylomicrons; fat malabsorption |
| **Cranio-lenticulo-sutural dysplasia** | *SEC23A* | Impaired procollagen secretion; skeletal and craniofacial defects |
| **Congenital dyserythropoietic anemia type II** | *SEC23B* | Defective erythroid differentiation |
| **Cole–Carpenter-like syndrome (type 2)** | *SEC24D* | Skeletal disease with defective collagen export |
| **Combined deficiency of factors V and VIII** | *LMAN1*, *MCFD2* | Loss of cargo receptor for two coagulation factors |
| **COPA syndrome** | *COPA* (WD40 domain variants) | Autoimmune interstitial lung disease and arthritis; ER stress and STING-dependent inflammation reported |
| **Syndromic disorders linked to coatomer subunits** | *ARCN1*, *COPB1*, *COPB2* and others | Variants reported in skeletal, neurodevelopmental, and other syndromes |
| **Periventricular heterotopia with microcephaly** | *ARFGEF2* (BIG2) | Disrupted neuronal migration |
| **Familial hypercholesterolemia** | *LDLR* (NPxY mutants), *LDLRAP1* (ARH) | Receptor fails to internalize LDL |
| **Hermansky–Pudlak syndrome type 2** | *AP3B1* | Defective lysosome-related organelle biogenesis |
| **MEDNIK syndrome** | *AP1S1* | Multisystem disorder with copper metabolism defects |
| **Hereditary spastic paraplegias (AP-4 and AP-5)** | *AP4B1*, *AP4M1*, *AP4E1*, *AP4S1* (SPG47, 50, 51, 52); *AP5Z1* (SPG48) | Neurodegeneration from cargo sorting defects |
| **Centronuclear myopathy; Charcot–Marie–Tooth neuropathy** | *DNM2* | Altered dynamin function in membrane remodeling |
| **Mucolipidosis II** | *GNPTAB* | Loss of mannose 6-phosphate tag blocks GGA-dependent lysosomal enzyme sorting at the TGN |

Genotype–phenotype relationships vary, and many coat-related disorders show tissue-specific effects because individual paralogs have partially redundant roles.

### Pathogen Exploitation

- **HIV-1 Nef** binds AP-1 and AP-2 to redirect CD4 and MHC class I molecules, which reduces their surface levels.
- **Legionella pneumophila** secretes RalF, an Arf GEF, to recruit Arf1 to the bacterial vacuole.
- **Enteroviruses** (for example poliovirus) depend on GBF1 and Arf1 activity to build replication organelles, which is why brefeldin A and Golgicide A inhibit their replication.
- **Cholera toxin and related toxins** use retrograde transport routes (clathrin-dependent and independent) to reach the ER and cytosol.
- **Many viruses** enter cells through clathrin-mediated endocytosis and use adaptor and dynamin function.

### Key Concepts Summary

**Key Points**

- Coated vesicle formation proceeds through activation of a small GTPase or lipid mark, inner coat and cargo capture, outer coat polymerization, scission, and uncoating.
- COPII (Sar1, Sec23/24, Sec13/31) exports cargo from the ER, COPI (Arf1, coatomer) retrieves and recycles proteins in the early secretory pathway, and clathrin with AP adaptors, GGAs, and dynamin drives sorting at the plasma membrane, TGN, and endosomes.
- Bending a membrane into a vesicle costs roughly $8\pi\kappa$ in energy, and coats pay this cost through cooperative polymerization, amphipathic helix insertion, and adaptor binding.
- Sorting signals (D-x-E, KKXX, YxxΦ, [DE]xxxL[LI], NPxY, DxxLL) and cargo receptors set which proteins are packaged.
- GTP hydrolysis, curvature-sensing GAPs, phosphoinositide conversion, and Hsc70 provide the timing for uncoating, which enables tethering and SNARE-mediated fusion.
- Defects in coat components cause disorders of lipid absorption, collagen secretion, lysosomal sorting, immune regulation, and neurodegeneration, and pathogens exploit coat machinery.

**Conclusion**

Vesicle formation couples a regulated molecular switch, a cargo-selective inner layer, and a cooperative outer scaffold to convert a flat membrane patch into a sealed, cargo-loaded carrier. The three main coat systems share a common logic but differ in their GTPase partners, scaffold geometry, and fission mechanisms, which lets each serve a distinct route in the endomembrane system. Understanding the physical, biochemical, and genetic basis of coat function explains how cells maintain organelle identity and why mutations in these components cause disease.

**Related Topics**

- Sar1 and Arf GTPase structure and the GEF–GAP cycle
- COPII cage architecture and cargo recognition by Sec24
- COPI coatomer structure and cryo-electron tomography of the lattice
- Clathrin-mediated endocytosis dynamics and mechanosensitivity
- AP complex structure, conformational activation, and cargo motifs
- Dynamin structure and membrane fission mechanisms
- Membrane curvature sensing: ALPS motifs, BAR domains, and amphipathic helices
- Rab GTPase cascades, tethering factors, and golgins
- SNARE complexes, SM proteins, and NSF-mediated disassembly
- Retromer, sorting nexins, and endosomal recycling
- Phosphoinositide metabolism and organelle identity
- Collagen secretion and TANGO1-mediated large cargo export
- Caveolae and clathrin-independent endocytosis
- ESCRT-III and multivesicular body formation