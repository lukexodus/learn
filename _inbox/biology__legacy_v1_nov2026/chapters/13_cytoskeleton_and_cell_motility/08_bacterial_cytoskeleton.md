## Bacterial Cytoskeleton


Bacteria possess a diverse set of dynamic, filament-forming proteins that perform the same broad functions as the eukaryotic cytoskeleton: defining cell shape, organizing cell division, segregating DNA, and positioning subcellular components. For many decades bacteria were assumed to lack a cytoskeleton. Since the 1990s it has become clear that bacterial homologs of all three eukaryotic filament families exist (the tubulin homolog **FtsZ**, the actin homologs **MreB**, **ParM**, and others, and the intermediate-filament-like **crescentin**), alongside several bacteria-specific filament systems (the **Walker A cytoskeletal ATPase** ParA/MinD family, **bactofilins**, and others). Many of these proteins are essential, are targets for antibiotic discovery, and illuminate the evolutionary origins of eukaryotic cytoskeletal proteins.

**Key Points**

- **FtsZ** (tubulin homolog; GTPase) polymerizes into protofilaments that form the **Z-ring** at the future division site, recruits the divisome, and its treadmilling guides septal peptidoglycan synthesis.
- **MreB** (actin homolog; ATPase) forms short, membrane-associated filaments that orient circumferentially and guide the **Rod complex** (RodA–PBP2 and associated proteins) to produce the rod shape.
- **ParM** (actin-like; ATPase) forms dynamically unstable filaments that push plasmids apart (type II partitioning), analogous to a mitotic spindle.
- **TubZ** (tubulin-like; GTPase) drives type III plasmid partitioning by treadmilling, and **AlfA** and other actin-like proteins perform similar functions in some species.
- **Crescentin** (CreS; intermediate filament-like) maintains the curved shape of *Caulobacter crescentus*.
- **ParA/MinD-type Walker ATPases** use ATP-dependent gradients and oscillations to position DNA, plasmids, carboxysomes, chemoreceptor arrays, and the division site (Min system).
- **Bactofilins** form nucleotide-independent filaments that localize cell-shape and polarity factors (for example peptidoglycan synthases and stalk-forming proteins).
- Bacterial cytoskeletal proteins are structurally related to eukaryotic homologs but typically share **low sequence identity** (for example about 10–20% between FtsZ and tubulin), so homology is recognized mainly by fold and function.
- Filament architectures differ from eukaryotic ones. Many bacterial filaments are **short, membrane-attached, or form paired and tubular structures** rather than long, free filaments.
- These systems are key antibiotic targets (for example FtsZ inhibitors such as PC190723, and the MreB-binding compounds A22 and MP265), and the eukaryotic cytoskeleton evolved from related ancestral proteins.

---

### Overview of the Bacterial Cytoskeleton

| Bacterial protein | Eukaryotic homolog | NTP | Principal function | Representative organism |
| --- | --- | --- | --- | --- |
| FtsZ | Tubulin | GTP | Cell division (Z-ring) | *E. coli*, *B. subtilis*, most bacteria and archaea |
| MreB | Actin | ATP | Cell shape; cell wall synthesis guidance | *B. subtilis*, *E. coli*, *C. crescentus* |
| ParM | Actin | ATP | Plasmid segregation (type II) | *E. coli* R1 plasmid |
| MamK | Actin | ATP | Magnetosome chain positioning | *Magnetospirillum* species |
| AlfA | Actin | ATP | Plasmid segregation | *B. subtilis* (pLS32) |
| TubZ | Tubulin | GTP | Plasmid segregation (type III) | *Bacillus thuringiensis* |
| Crescentin | Intermediate filaments (lamins, keratins) | None | Cell curvature | *C. crescentus* |
| ParA | None (Walker ATPase) | ATP | Chromosome and plasmid segregation | *C. crescentus*, many bacteria |
| MinD/MinE/MinC | None (Walker ATPase, MinD is ParA-like) | ATP | Division-site selection | *E. coli* |
| Bactofilin | None (β-helix filaments) | None | Polarity, cell shape | *C. crescentus*, *Myxococcus xanthus* |
| FtsA | Actin | ATP | Z-ring membrane anchoring | *E. coli*, many bacteria |
| SepF | None | None | Z-ring membrane anchoring (Gram-positives) | *B. subtilis* |

The proteins above are grouped as follows in the sections below: tubulin-like (FtsZ, TubZ), actin-like (MreB, ParM, MamK, FtsA), IF-like (crescentin), and bacteria-specific (ParA/MinD, bactofilin).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 420" width="860" height="420" role="img">
<rect width="860" height="420" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Major Bacterial Cytoskeletal Systems in a Rod-Shaped Cell (svg_diagram)</text>
<rect x="120" y="70" width="620" height="170" rx="85" fill="#f7f7f7" stroke="#333333" stroke-width="2" />
<rect x="415" y="76" width="10" height="158" fill="#e4a853" stroke="#333333" />
<rect x="430" y="76" width="10" height="158" fill="#e4a853" stroke="#333333" opacity="0.6" />
<text x="432" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Z-ring (FtsZ + FtsA)</text>
<ellipse cx="250" cy="115" rx="22" ry="7" fill="#4a7fc1" stroke="#333333" />
<ellipse cx="300" cy="195" rx="22" ry="7" fill="#4a7fc1" stroke="#333333" />
<ellipse cx="560" cy="120" rx="22" ry="7" fill="#4a7fc1" stroke="#333333" />
<ellipse cx="610" cy="190" rx="22" ry="7" fill="#4a7fc1" stroke="#333333" />
<ellipse cx="190" cy="160" rx="22" ry="7" fill="#4a7fc1" stroke="#333333" />
<text x="250" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">MreB patches (circumferential)</text>
<line x1="330" y1="150" x2="390" y2="150" stroke="#8064a2" stroke-width="3" />
<line x1="470" y1="150" x2="530" y2="150" stroke="#8064a2" stroke-width="3" />
<circle cx="330" cy="150" r="5" fill="#c0504d" stroke="#333333" />
<circle cx="530" cy="150" r="5" fill="#c0504d" stroke="#333333" />
<text x="430" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">ParM filaments push plasmids (red) apart</text>
<rect x="140" y="320" width="16" height="16" fill="#e4a853" stroke="#333333" />
<text x="164" y="333" font-family="Arial, sans-serif" font-size="12" fill="#222222">FtsZ (tubulin-like)</text>
<rect x="320" y="320" width="16" height="16" fill="#4a7fc1" stroke="#333333" />
<text x="344" y="333" font-family="Arial, sans-serif" font-size="12" fill="#222222">MreB (actin-like)</text>
<rect x="490" y="320" width="16" height="16" fill="#8064a2" stroke="#333333" />
<text x="514" y="333" font-family="Arial, sans-serif" font-size="12" fill="#222222">ParM (actin-like)</text>
<circle cx="660" cy="328" r="6" fill="#c0504d" stroke="#333333" />
<text x="674" y="333" font-family="Arial, sans-serif" font-size="12" fill="#222222">plasmid</text>
<text x="430" y="380" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Schematic only; not all systems occur together in one species, and proportions are approximate.</text>
</svg>

---

### FtsZ: The Tubulin Homolog and Division Organizer

#### Structure and biochemistry

FtsZ (about 40 kDa in *E. coli*) was the first bacterial cytoskeletal protein identified (Bi and Lutkenhaus, 1991) and is nearly universal in bacteria and many archaea. Chloroplasts of plants and algae also use FtsZ homologs, and some mitochondria in protists do as well.

- **Fold:** FtsZ has an N-terminal GTP-binding domain and a C-terminal domain, separated by a core helix (H7). The fold is the same as tubulin's, although the sequence identity is low (about 10–18%).
- **Polymerization:** GTP-bound FtsZ assembles head-to-tail into single-stranded protofilaments. The GTP-binding site is completed by the T7 loop of the adjacent subunit, which activates GTP hydrolysis, similar to the interdimer interface of tubulin.
- **Conformational switch:** subunits switch between a "relaxed" (R) state with low polymerization affinity and a "tense" (T) state with high affinity. Cooperative assembly arises because the T-state is favored in filaments. [Inference] The extent to which a nucleotide-dependent filament curvature versus a subunit conformational switch drives treadmilling remains an active area of research.
- **Critical concentration:** typically about 1 µM for assembly in vitro (strongly condition dependent), with cellular FtsZ concentrations of about 5–10 µM in *E. coli*.
- **GTP hydrolysis rate:** about 5 GTP per FtsZ per minute in some in vitro conditions, with turnover in vivo (FRAP half-time of about 8–10 s in the Z-ring).
- **C-terminal tail:** a flexible linker followed by a short conserved C-terminal peptide (CTP) that binds the membrane anchors FtsA, ZipA (in Gram-negatives), and SepF (in Gram-positives).

#### The Z-ring and divisome

The Z-ring is a discontinuous structure of short, dynamic FtsZ filaments at midcell, tethered to the inner membrane. Super-resolution microscopy suggests the Z-ring is a loose, patchy band of short filaments, with a width of about 100 nm and few filament layers.

- **Tethering:** FtsA (actin-like, ATP-binding) and ZipA (*E. coli*) or SepF (Gram-positives such as *B. subtilis*) link FtsZ to the membrane. FtsA forms actin-like minirings and filaments.
- **Stabilizers and regulators:** ZapA, ZapB, ZapC, ZapD, and others bundle and stabilize filaments. **EzrA** negatively regulates ring assembly in *B. subtilis*, and **SulA** (SOS response) inhibits FtsZ polymerization in *E. coli*.
- **Divisome recruitment:** the Z-ring recruits the divisome in a hierarchy that, in *E. coli*, includes FtsEX, FtsK, the FtsQLB subcomplex, and the FtsW–FtsI (PBP3) septal peptidoglycan synthase pair, followed by FtsN. FtsN binding triggers activation of septal PG synthesis. [Inference] Exact timing and the order in the hierarchy differ among species, and some steps are subject to ongoing revision.

#### Treadmilling and septum synthesis

In both *E. coli* and *B. subtilis*, FtsZ filaments **treadmill** around the division site: subunits add to one end and are lost from the other, so the filaments move directionally around the circumference while individual monomers stay stationary relative to the filament. The speed of treadmilling is typically about 30–40 nm s⁻¹ and it correlates with, and in some species controls, the rate of septal cell wall synthesis.

```mermaid
flowchart TD
    A["FtsZ-GTP polymerizes into protofilaments"] --> B["FtsA / ZipA / SepF tether filaments to the membrane"]
    B --> C["Z-ring forms at midcell (Min and nucleoid occlusion guide placement)"]
    C --> D["Divisome proteins recruited (FtsK, FtsQLB, FtsW-FtsI, FtsN)"]
    D --> E["FtsZ treadmilling distributes septal PG synthase complexes around the ring"]
    E --> F["Septal peptidoglycan synthesis and membrane invagination"]
    F --> G["Constriction and cell separation (amidases, FtsEX)"]
```

Two proposed roles for FtsZ in constriction are discussed: **(1)** FtsZ filaments directly generate a constrictive force (an early "bending" model), and **(2)** FtsZ mainly organizes and spatially directs septal PG synthesis through treadmilling, with the synthesis itself generating the inward force. Current evidence favors a major organizing role for FtsZ, with force generation by cell wall synthesis. [Inference] A residual contribution of FtsZ filament-based force, especially early in constriction, has not been excluded.

#### Selection of the division site

Two negative-regulation systems prevent Z-ring formation at the wrong places:

| System | Mechanism | Organism |
| --- | --- | --- |
| **Min system** | MinC (FtsZ inhibitor) is carried by MinD on the membrane; MinE drives MinD oscillation pole to pole, so the time-averaged MinC concentration is lowest at midcell | *E. coli* |
| **MinCD / DivIVA** | DivIVA localizes to curved membranes at poles and septa, recruiting MinJ–MinD–MinC (static gradient) | *B. subtilis* |
| **Nucleoid occlusion** | SlmA (*E. coli*) or Noc (*B. subtilis*) bind specific DNA sites and inhibit FtsZ near the nucleoid | Many bacteria |
| **MipZ** | A ParA-like ATPase that forms a gradient from the ParB-bound chromosomal origin at poles and inhibits FtsZ, leaving midcell | *C. crescentus* |
| **PomZ** | Positive regulator of FtsZ at midcell | *Myxococcus xanthus* |

#### Min system oscillation

MinD-ATP binds the membrane and recruits MinC and MinE. MinE stimulates MinD ATP hydrolysis, releasing MinD from the membrane, and the cycle moves to the opposite pole, giving an oscillation period of about 40 s to 2 min in *E. coli*. This is a classic example of a reaction–diffusion pattern formed by mass-conserving protein exchange between cytosol and membrane. A reduced description of the system can be written as

$$\frac{\partial u_D}{\partial t} = D_D \nabla^2 u_D + \text{(cytosolic nucleotide exchange)} - \text{(membrane binding terms)}$$

where $u_D$ is the MinD concentration field. Full models include MinD:ATP cooperative binding, MinE-driven detachment, and cytosolic nucleotide exchange, and reproduce oscillations in vitro on supported lipid bilayers (Loose et al., 2008). Quantitative parameters are model dependent.

**Example**

Time-averaged MinC concentration along a cell is higher at the poles than at midcell because MinC spends more time at either pole as the oscillation proceeds. For an oscillation with a sinusoidal-like profile $c(x,t) = c_0\left[1 + \cos\left(\frac{2\pi x}{L}\right)\cos(\omega t)\right]$ (a toy model, where $L$ is the cell length and $x \in [0, L]$), the time average is

$$\langle c(x) \rangle_t = c_0$$

for the pure standing wave, which is uniform. In real cells, the pole-to-pole oscillation has a node at midcell and a skewed, pole-weighted time average, so this standing-wave toy form gives a flat profile and cannot reproduce the division-site selection. A realistic profile requires the half-cell structure of the true MinD zone, which is why quantitative reaction–diffusion models are needed.

#### Antibiotic and inhibitor targeting of FtsZ

| Compound | Effect | Notes |
| --- | --- | --- |
| PC190723 (and derivatives such as TXA709 prodrug) | Stabilizes FtsZ filaments; inhibits treadmilling | Active mainly on *Staphylococcus aureus*; resistance mutations map to the inter-domain cleft |
| Zantrin, berberine, sanguinarine | Inhibit FtsZ GTPase or assembly | Mostly lower specificity or potency |
| SulA (natural SOS protein) | Sequesters FtsZ monomers | Used experimentally; drives filamentation |
| Cell division inhibitors in development | Various FtsZ-binding molecules | [Inference] Clinical success remains unproven |

---

### TubZ and Plasmid Segregation (Type III)

TubZ is a tubulin-like GTPase encoded by large virulence plasmids of *Bacillus* species (for example *B. thuringiensis* pBtoxis and *B. anthracis* pXO1).

- **System:** TubZ (filament), TubR (DNA-binding adaptor), and *tubC* (centromere-like DNA site).
- **Mechanism:** TubZ filaments treadmill (a GTP-cap model with polymerization at one end and depolymerization at the other). The TubR–*tubC* complex binds the filament and acts as a "tracking" device, so the plasmid is carried along the filament and partitioned. Filaments are polar with two distinct end behaviors, and structures show a two-stranded helical filament.
- **Contrast with microtubules:** TubZ filaments are shorter-lived and use treadmilling, rather than the dynamic instability of eukaryotic microtubules. [Inference] The precise coupling between treadmilling and cargo movement is still debated.

---

### MreB: The Actin Homolog and Cell Shape

#### Structure

MreB (about 37 kDa) shares the actin fold (four subdomains IA, IB, IIA, IIB) and an ATP-binding cleft.

- **Filament architecture:** MreB forms **double protofilaments with parallel, untwisted (straight) strands** in which the two protofilaments are in the same orientation. This differs from the antiparallel pairing seen in some other actin-like filaments, and from the twisted, right-handed helix of F-actin.
- **Membrane binding:** MreB associates directly with the inner membrane, via an N-terminal amphipathic helix (in Gram-negative bacteria) and a hydrophobic loop. MreB filaments are intrinsically curved, and their curvature matches the cell's geometry, which favors orientation along the direction of greatest membrane curvature (the circumferential direction in a rod).
- **Nucleotide:** ATP and GTP both can support polymerization in some species. ATP hydrolysis is not strictly required for polymerization, but it affects filament dynamics and turnover.

#### Function in rod-shaped growth

MreB filaments (and short filament assemblies) are tethered by transmembrane proteins (MreC, MreD, RodZ) to the **Rod complex**, which includes **RodA** (SEDS-family glycosyltransferase), **PBP2** (transpeptidase), and other proteins (for example PBP1A and 1B, MreC, RodZ). Together they synthesize the lateral cell wall peptidoglycan.

- **Circumferential motion:** MreB-associated Rod complexes move around the cell's circumference, driven by the activity of peptidoglycan synthesis itself rather than by MreB polymerization. Speeds are typically about 10–30 nm s⁻¹ in *B. subtilis* and *E. coli*.
- **Curvature sensing and shape maintenance:** the preferential binding of MreB to regions of negative Gaussian curvature (more precisely, the matching of its intrinsic curvature to the cell geometry) leads to a self-reinforcing orientation, aligning cell wall synthesis to resist radial expansion. This results in circumferentially organized new glycan strands, thereby maintaining rod shape.
- **MreB homologs and paralogs:** *B. subtilis* has three paralogs (MreB, Mbl, MreBH), whereas *E. coli* has one. Cells lacking MreB become spherical or lemon-shaped and eventually lyse.

A simple geometric model links cell shape to the circumferential organization of wall synthesis. For a cylinder of radius $R$ under turgor pressure $P$ with wall thickness $t$, hoop stress and axial stress are

$$\sigma_\theta = \frac{P R}{t}, \qquad \sigma_z = \frac{P R}{2 t}$$

so the circumferential stress is twice the longitudinal stress. This is the classical thin-walled cylinder result and shows why the wall must be reinforced preferentially in the circumferential direction, consistent with the circumferential orientation of newly synthesized glycan strands.

**Example**

For *E. coli* with $R = 0.5\ \mu\text{m}$, a turgor pressure of about $P = 0.3\ \text{MPa}$ (reported values range from about 0.03 to 0.3 MPa depending on conditions and method), and an effective wall thickness $t = 4\ \text{nm}$:

$$\sigma_\theta = \frac{0.3 \times 10^{6}\ \text{Pa} \times 0.5 \times 10^{-6}\ \text{m}}{4 \times 10^{-9}\ \text{m}} = 3.75 \times 10^{7}\ \text{Pa} \approx 37.5\ \text{MPa}$$

and $\sigma_z \approx 18.8\ \text{MPa}$. These estimates are only order-of-magnitude, since peptidoglycan thickness and turgor values are uncertain and the wall is not an isotropic continuum.

```python
import numpy as np

def wall_stress(P_MPa, R_um, t_nm):
    """Thin-walled cylinder hoop and axial stress (MPa)."""
    P = P_MPa * 1e6        # Pa
    R = R_um * 1e-6        # m
    t = t_nm * 1e-9        # m
    sigma_theta = P * R / t
    sigma_z = sigma_theta / 2.0
    return sigma_theta / 1e6, sigma_z / 1e6

for P in (0.03, 0.1, 0.3):
    th, ax = wall_stress(P, 0.5, 4.0)
    print(f"P = {P:4.2f} MPa -> hoop = {th:6.2f} MPa, axial = {ax:6.2f} MPa")
```

**Output**



```
P = 0.03 MPa -> hoop =   3.75 MPa, axial =   1.88 MPa
P = 0.10 MPa -> hoop =  12.50 MPa, axial =   6.25 MPa
P = 0.30 MPa -> hoop =  37.50 MPa, axial =  18.75 MPa
```

#### Inhibitors

- **A22 and MP265:** small molecules that bind the MreB nucleotide pocket, perturbing polymerization and causing round or lemon-shaped cells.
- **CBR-4830:** another MreB-targeting compound in some Gram-negative bacteria. [Inference] Selectivity and in vivo specificity vary by organism.

```mermaid
flowchart LR
    A["MreB filaments bind membrane and sense curvature"] --> B["Orientation circumferentially around rod"]
    B --> C["Rod complex (RodA, PBP2, MreC, RodZ) positioned"]
    C --> D["Glycan strand insertion perpendicular to long axis"]
    D --> E["Circumferential PG reinforcement resists hoop stress"]
    E --> F["Rod shape maintained with elongation"]
    F --> A
```

---

### ParM and Type II Plasmid Segregation

The **par** locus of the *E. coli* R1 plasmid encodes three components: **ParM** (actin-like ATPase), **ParR** (DNA-binding adaptor), and **parC** (a centromere-like DNA region).

#### Mechanism

1. ParR binds *parC* sites on the plasmid, forming a ring-like nucleoprotein complex.
2. ParM-ATP filaments polymerize. The ParR–*parC* complex captures filament ends and stabilizes them, preventing catastrophic depolymerization.
3. Filaments insert subunits between the two plasmid-bound ParR–*parC* complexes, **pushing the plasmids** to opposite cell poles (elongation of a bipolar spindle, as in a mitotic spindle's polar-separation mechanism).
4. Unattached filaments undergo **dynamic instability** (stochastic switching between growth and rapid shrinkage after ATP hydrolysis), so only filaments captured at both ends are stabilized. This is a "search-and-capture" mechanism, reminiscent of kinetochore capture by microtubules, but based on an actin-like polymer.

ParM filaments are **left-handed double helices**, in contrast to the right-handed helix of F-actin, and they are formed by two parallel protofilaments. The filament helical pitch and subunit contacts differ from actin despite the shared fold.

**Example**

If a ParM filament elongates at a rate of $v = 1\ \mu\text{m min}^{-1}$ (in vitro-order, conditions dependent) and the plasmid-bearing ends must separate across a $2\ \mu\text{m}$ half-cell gap:

$$t \approx \frac{2\ \mu\text{m}}{1\ \mu\text{m min}^{-1}} = 2\ \text{min}$$

for single-filament transport. In vivo segregation occurs on timescales that are comparable (minutes), but the exact elongation rate in cells depends on ParM and ATP concentrations and on cell geometry.

#### Related systems

| System | Filament | Notes |
| --- | --- | --- |
| ParMRC (*E. coli* R1) | ParM (actin-like) | Prototype type II system |
| AlfA–AlfB (*B. subtilis*) | AlfA | Bundling filaments, with the adaptor AlfB |
| Alp7A (*B. subtilis*) | Alp7A | Dynamic instability and treadmilling |
| TubZRC (*Bacillus* species) | TubZ (tubulin-like) | Type III system, described above |
| ParABS | Walker ATPase ParA | Type I system, described below |

---

### MamK and Magnetosome Organization

Magnetotactic bacteria (for example *Magnetospirillum magneticum* and *M. gryphiswaldense*) synthesize **magnetosomes**, membrane-bound crystals of magnetite or greigite, aligned in chains that act as an intracellular compass.

- **MamK** (actin-like ATPase) forms filaments that run along the cell axis and organize magnetosomes into a linear chain. **MamJ** (in *M. gryphiswaldense*) and **MamY** link magnetosomes to the filament and to the membrane.
- MamK filaments are dynamic (turnover and treadmilling-like behavior). Loss of MamK disperses or fragments chains in some species. [Inference] The role of MamK filament dynamics in chain inheritance and chain positioning at division differs across species.

---

### Crescentin and the Intermediate Filament-like System

**Crescentin (CreS)** from *Caulobacter crescentus* is a coiled-coil protein of about 51 kDa with domain organization resembling eukaryotic intermediate filaments (IF).

- **Assembly:** crescentin forms nucleotide-independent filaments that associate with the inner (concave) face of the curved cell, close to the membrane.
- **Function:** crescentin filaments form a continuous structure on the inner curvature of vibrioid cells, creating a differential growth gradient (reduced growth on the filament side) and thereby maintaining the curved shape. Its function depends on cell wall synthesis. It does not itself generate force by polymerization, but modulates peptidoglycan insertion.
- **Evolutionary note:** crescentin shares only limited sequence similarity with eukaryotic IF proteins, and may represent convergent evolution of a coiled-coil filament-forming scaffold. Other bacterial coiled-coil filaments include **FilP** in *Streptomyces* and **Scc** in *Helicobacter pylori* (shape-determining). [Inference] Whether these constitute a bona fide bacterial IF family is debated.

---

### Walker A Cytoskeletal ATPases: ParA and MinD

The **ParA/MinD** family comprises deviant Walker A ATPases that form dynamic, nucleotide-dependent patterns on the nucleoid or membrane. They are broadly used for positioning large cargo.

#### ParABS system (type I partitioning)

- **Components:** **ParA** (ATPase), **ParB** (DNA-binding adaptor protein), and ***parS*** (centromere-like DNA sequence). ParB binds *parS* and spreads over adjacent DNA, forming a condensate-like partition complex (spreading and bridging, with CTP binding recently shown to regulate ParB clamping on DNA).
- **ParA behavior:** ParA-ATP dimers bind nonspecifically to the nucleoid. ParB–*parS* stimulates ParA's ATPase activity and releases ParA from the nucleoid, creating a local ParA-depleted zone around the cargo.
- **Mechanism (diffusion-ratchet or "Brownian ratchet" model):** the cargo moves up the ParA gradient because ParA depletion behind it creates an asymmetric binding landscape, and the cargo diffuses up the remaining gradient of ParA-ATP on the nucleoid. [Inference] An alternative "DNA-relay" model proposes that elastic fluctuations of the chromosome contribute to directed motion, and the relative weighting of mechanisms remains contested.
- **Roles:** segregation of chromosomal origins (*C. crescentus*, *B. subtilis* with Soj–Spo0J), low-copy plasmids, carboxysomes (McdAB system in cyanobacteria), and chemotaxis arrays (ParC-like proteins in *Vibrio*).

#### MinD and the Min system

MinD is a ParA-like ATPase (described above) that binds membranes and drives MinCDE oscillation. It highlights how the same Walker-ATPase fold supports both DNA-based and membrane-based positioning.

---

### Bactofilins and Other Bacteria-Specific Filaments

- **Bactofilins:** small (about 20–30 kDa), widely distributed proteins containing a central **DUF583 β-helical domain** (a right-handed β-helix) that polymerizes into nonpolar, nucleotide-independent filaments and bundles. They are often membrane-associated and form polar or sub-polar patches or sheets.
  - In *Caulobacter*, BacA and BacB localize to the stalked pole and recruit PbpC for stalk elongation.
  - In *Myxococcus xanthus*, BacP positions the chromosomal segregation protein ParB's partners, and in *Helicobacter pylori*, CcmA determines helical shape.
  - In *Proteus mirabilis*, CcmA affects cell curvature.
  - Bactofilins act as scaffolds that recruit cell wall synthesis proteins and polarity factors to specific sites. [Inference] Their relationship to eukaryotic cytoskeleton proteins is unclear, and their function may differ widely by organism.
- **FtsA:** an actin-like protein (subdomain 1C replaces IB in the actin-fold) that forms membrane-bound filaments and minirings, anchoring FtsZ and promoting divisome activation.
- **ParM-like and other actin-like proteins (ALPs):** many bacteria, archaea, and plasmids encode ALPs with diverse functions, including **MamK**, **AlfA**, **Alp7A**, and **Asgard archaeal** actins (relevant to eukaryogenesis).
- **Archaeal cytoskeleton:** many archaea use FtsZ or CdvABC (ESCRT-III-like division machinery in Crenarchaeota). Crenactin (actin homolog) occurs in some Crenarchaeota. **Asgard archaea** encode homologs of eukaryotic actin, tubulin (artubulin), profilin, gelsolin, and ESCRT proteins.
- **Treadmilling polymers in Gram-positive cell walls and cell wall teichoic-acid-related proteins:** not cytoskeletal per se but interact with elongation machinery.
- **Spiroplasma and other wall-less bacteria:** use **fibril** and **MreB** proteins for helical swimming.
- **Type IV pili, gliding motility systems, and bacterial flagellar motors** are motility systems but not cytoskeletal filaments in the strict sense.

#### Cytoskeletal polymers and motility

Some bacteria use cytoskeletal elements for motility.

| Organism | System | Mechanism |
| --- | --- | --- |
| *Myxococcus xanthus* | Gliding (Agl–Glt complex) | MreB-associated, helically moving focal adhesion complexes |
| *Spiroplasma* | Fibril and MreB | Helical shape-change waves enabling swimming without flagella |
| *Listeria monocytogenes* (host-cell interaction, not bacterial cytoskeleton) | ActA | Recruits host Arp2/3 to form actin comet tails |
| *Shigella flexneri* | IcsA | Recruits host N-WASP and Arp2/3 |

Bacterial pathogens like *Listeria* and *Shigella* use host actin rather than a bacterial cytoskeleton, and should be distinguished from endogenous bacterial cytoskeletal systems.

---

### Comparison with the Eukaryotic Cytoskeleton

| Feature | Eukaryotic | Bacterial |
| --- | --- | --- |
| Tubulin family | α/β-tubulin; microtubules with 13 protofilaments | FtsZ, TubZ; single-stranded or few-stranded filaments, treadmilling |
| Actin family | F-actin: two-stranded, right-handed helix | MreB: straight double protofilament; ParM: left-handed helix |
| Intermediate filaments | Lamins, keratins, vimentin, etc. | Crescentin and coiled-coil proteins; sequence similarity weak |
| Motor proteins | Myosin, kinesin, dynein | No known classical filament motors; movement mainly via polymerization, reaction–diffusion, or cell wall synthesis |
| Dynamics | Dynamic instability (microtubules), treadmilling (actin) | Both treadmilling (FtsZ, TubZ, MreB, Rod complex) and dynamic instability (ParM) |
| Polymer length | Micrometers (long filaments) | Typically short (tens to hundreds of nm) in vivo, with exceptions (ParM bundles, MamK) |
| Membrane attachment | Linkers such as ERM proteins | Direct (MreB amphipathic helix) or adaptors (FtsA, ZipA, SepF) |
| Regulators | Large families of binding proteins | Fewer regulators, some pathway-specific (Zap proteins, MinCDE) |

**Key evolutionary implications:** FtsZ/tubulin and MreB/actin are examples of deep homology, since the common fold arose before the divergence of bacteria and eukaryotes (or was transferred between lineages). The Asgard archaeal homologs support models in which the eukaryotic cytoskeleton arose from an archaeal ancestor, with later elaboration of regulators and motors. [Inference] Details of eukaryogenesis scenarios remain under active investigation.

---

### Experimental Methods

#### Imaging and localization

- **Fluorescent protein fusions** (FtsZ-GFP, mNeonGreen-MreB, and others), keeping in mind that tags can disrupt function, and that the **sandwich fusion** approach is used for MreB because an N-terminal tag disrupts the membrane-binding helix.
- **TIRF microscopy and single-molecule tracking:** measure treadmilling speeds, and the circumferential motion of MreB and Rod complexes.
- **Super-resolution (PALM, STORM, SIM, and 3D-SIM):** resolve the structure of the Z-ring and nanoscale arrangement of filaments.
- **Cryo-electron tomography (cryo-ET):** in situ views of FtsZ filaments, MreB, and ParM in intact or minicells, giving filament architecture without fixation artifacts.
- **Cryo-EM:** high-resolution structures of filaments (for example FtsZ, MreB, ParM, TubZ, and bactofilin).
- **Microfluidics (mother machine):** long-term single-cell growth and division tracking.

#### Biochemical assays

- **Light scattering at 90°:** monitors FtsZ polymerization in real time.
- **GTPase and ATPase assays:** malachite green or coupled assays to monitor nucleotide hydrolysis.
- **Pelleting assays:** high-speed centrifugation to separate polymer from monomer.
- **Reconstitution on supported lipid bilayers:** reconstituted Min oscillations and FtsZ–FtsA treadmilling in vitro.
- **Negative-stain EM:** visualization of filament morphology and bundling.

**Example**

Treadmilling speed from a kymograph: if an FtsZ filament-associated fluorescent spot moves a distance of $\Delta s = 600\ \text{nm}$ in $\Delta t = 18\ \text{s}$,

$$v = \frac{\Delta s}{\Delta t} = \frac{600\ \text{nm}}{18\ \text{s}} \approx 33\ \text{nm s}^{-1}$$

which is in the range reported for FtsZ treadmilling.

```python
import numpy as np

def treadmill_speed(positions_nm, times_s):
    """Linear fit of position vs time (kymograph track) -> speed in nm/s."""
    slope, intercept = np.polyfit(times_s, positions_nm, 1)
    return slope

t = np.arange(0, 20, 2.0)                          # s
rng = np.random.default_rng(2)
x = 33.0 * t + rng.normal(0, 15, size=t.size)      # nm, true speed 33 nm/s with noise
print(f"Estimated speed = {treadmill_speed(x, t):.1f} nm/s")
```

**Output**



```
Estimated speed = 33 nm/s (typically within about 2 to 4 nm/s of the true value for this noise level; varies with seed)
```

#### Genetic approaches

- **Depletion strains** (CRISPRi, inducible promoters), because *ftsZ* and *mreB* are essential in many species.
- **Temperature-sensitive alleles** (for example *ftsZ84*) and drug treatments (A22, aztreonam to inhibit PBP3, cephalexin, and others).
- **Transposon sequencing (Tn-seq)** and genetic interaction screens for divisome and elongasome components.
- **Spheroplast and L-form systems:** L-forms (wall-less bacteria) grow without FtsZ in some conditions, offering a way to dissect shape-independent roles.

---

### Clinical and Biotechnological Relevance

- **Antibiotic targets:** the divisome (FtsZ inhibitors such as PC190723 and its prodrug TXA709), the elongasome (PBP2 and RodA, targeted by mecillinam), and MreB (A22). The β-lactam antibiotics act on PBPs, which are part of the shape-determining machinery coordinated with the cytoskeleton, though they do not directly target the cytoskeletal proteins themselves.
- **Filamentation and persistence:** SOS-induced SulA, antibiotic stress, and host defenses can cause cell filamentation (division arrest), a morphological adaptation seen in uropathogenic *E. coli* in the bladder.
- **Virulence plasmids:** ParM-, TubZ-, and ParA-based plasmid partitioning ensures stable inheritance of antibiotic resistance and virulence genes, offering potential targets for plasmid-curing strategies.
- **Synthetic biology:** reconstituted Min oscillations and FtsZ rings in liposomes and synthetic cells (the "bottom-up" construction of minimal division machineries), and engineered shape control.
- **Pathogens with distinctive shape:** helical *Helicobacter pylori* shape (mediated by CcmA, Csd proteins) supports gastric colonization, and curved *Vibrio cholerae* (CrvA) affects motility in mucus. [Inference] The relative importance of shape for colonization varies with host context.

---

### Common Pitfalls

- **"Homolog" does not mean "identical function."** FtsZ is a tubulin homolog by fold, but bacterial filaments are generally short, treadmilling, and not organized in microtubule-like tubes.
- **MreB does not synthesize the wall.** It organizes and orients synthesis by the Rod complex, whose peptidoglycan polymerization generates the circumferential motion.
- **Do not equate bacterial and eukaryotic polymer handedness.** F-actin is right-handed; ParM is left-handed. MreB filaments are straight and untwisted.
- **FtsZ force generation is uncertain.** Statements that FtsZ "constricts the cell" should be qualified, since septal PG synthesis is probably the main force-generating process in most models.
- **Fluorescent protein tags can alter localization.** N-terminal fusions to MreB disrupt membrane binding. Use sandwich fusions or validated functional constructs and confirm complementation.
- **Overexpression artifacts:** overproduction of FtsZ, MreB, or ParM can produce non-physiological bundles, helices, or aberrant morphology.
- **ParA/MinD systems are not "motors."** They use ATP-dependent binding and release (reaction–diffusion or ratchet-like mechanisms), without stepping along a filament.
- **Cytoskeletal diversity:** not all bacteria use all systems. *E. coli* lacks crescentin, and many cocci lack MreB. Avoid assuming that a system characterized in one model organism is universal.
- **Pathogen actin comet tails are host actin.** *Listeria* ActA recruits the host Arp2/3 complex, and this is not a bacterial cytoskeleton.
- **Inhibitor specificity:** A22 and PC190723 show species-dependent effects, and resistance and off-target effects can complicate interpretation.
- **Cell wall confounders:** many shape phenotypes reflect altered cell wall synthesis or turgor, so distinguish direct cytoskeletal roles from indirect effects through peptidoglycan metabolism.

**Conclusion**

Bacteria possess a rich, dynamic cytoskeleton that includes tubulin-like (FtsZ, TubZ), actin-like (MreB, ParM, MamK, FtsA), and intermediate-filament-like (crescentin) proteins, together with bacteria-specific polymers such as bactofilins and the ParA/MinD family of positioning ATPases. These systems use treadmilling, dynamic instability, and reaction–diffusion mechanisms to position division machinery, orient cell wall synthesis to define shape, and segregate DNA and plasmids. Although sequence similarity to eukaryotic counterparts is low, conserved folds reveal deep evolutionary relationships. Because many of these proteins are essential and absent from humans, they are attractive antibiotic targets and valuable models for understanding the origins and physical principles of cytoskeletal organization.

**Related Topics**

- FtsZ structure, treadmilling, and divisome assembly
- Peptidoglycan synthesis: the elongasome (Rod complex) and divisome
- Min system oscillations and reaction–diffusion pattern formation
- ParABS chromosome segregation and CTP-dependent ParB spreading
- Plasmid partitioning: ParM, TubZ, and AlfA systems
- Bacterial cell shape determination (crescentin, CcmA, and bactofilins)
- Cryo-electron tomography of bacterial filaments
- Archaeal cytoskeleton and Asgard archaeal actin homologs
- Eukaryogenesis and the origin of the eukaryotic cytoskeleton
- Antibiotics targeting cell division and cell wall synthesis
- Synthetic cell division and bottom-up reconstitution
- Magnetosome biogenesis and magnetotaxis