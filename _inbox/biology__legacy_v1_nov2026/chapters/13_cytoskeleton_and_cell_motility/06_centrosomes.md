## Centrosomes


The centrosome is the principal microtubule-organizing center (MTOC) of most animal cells. It consists of a pair of **centrioles** (barrel-shaped assemblies of nine microtubule triplets) embedded in a dense, protein-rich matrix called the **pericentriolar material (PCM)**. The PCM concentrates the **γ-tubulin ring complex (γ-TuRC)** and other factors that nucleate and anchor microtubule minus ends. Centrosomes organize the interphase microtubule array, serve as the poles of the mitotic spindle, and provide the basal bodies that template cilia and flagella. Because there must be exactly two centrosomes in a mitotic cell, centrosome number is tightly controlled by a once-per-cell-cycle duplication program coupled to the cell cycle. Errors in this program (centrosome amplification, premature disjunction, or loss) are linked to chromosomal instability, cancer, microcephaly, ciliopathies, and infertility.

**Key Points**

- A centrosome contains a **mother centriole** (older, with distal and subdistal appendages) and a **daughter centriole** (younger, lacking appendages), arranged roughly orthogonally, surrounded by PCM.
- Each centriole is about 200–250 nm in diameter and about 400–500 nm long in human cells (longer in some cell types). Its wall comprises nine microtubule triplets (A, B, and C tubules) with a nine-fold symmetric proximal **cartwheel** of SAS-6 that sets the symmetry.
- Centrosomes duplicate **once per cell cycle**. Duplication starts at the G1/S transition, with the daughter centriole arising at the side of each existing centriole, a process controlled by **PLK4**, **STIL (SAS-5)**, and **SAS-6 (SASS6)**.
- In late G2 and mitosis, the PCM expands greatly (**centrosome maturation**), driven by **PLK1**-dependent phosphorylation and scaffold proteins such as **CEP192**, **pericentrin (PCNT)**, **CDK5RAP2 (CEP215)**, and **CEP152**. This increases microtubule nucleation capacity several-fold.
- Separation of the duplicated centrosomes (**centrosome disjunction and separation**) is driven by NEK2A-mediated loosening of the linker, and kinesin-5 (Eg5) and dynein, to form a bipolar spindle.
- Centrosomes are **not essential** for spindle assembly in all cells (acentrosomal spindles form in oocytes, in plants, and in cells where PLK4 is inhibited), but centrosome loss triggers p53-dependent arrest in many mammalian cells and increases error rates in others.
- Excess centrosomes can be tolerated by **clustering** into a pseudo-bipolar spindle, but this raises the rate of merotelic attachments and chromosome missegregation.
- The mother centriole becomes the **basal body** during ciliogenesis.

---

### Overall Architecture

#### Components of the centrosome

| Component | Description | Key proteins |
| --- | --- | --- |
| Mother centriole | Older of the pair; carries distal and subdistal appendages; can dock at the membrane and form a cilium | CEP164, CEP83, SCLT1, FBF1, CEP89 (distal); ODF2/cenexin, ninein, CEP170 (subdistal) |
| Daughter centriole | Younger centriole assembled next to the mother; matures into a mother in the next cell cycle | Cartwheel proteins SAS-6, STIL, CEP135 |
| Pericentriolar material (PCM) | Amorphous, layered matrix surrounding the mother centriole; nucleates and anchors microtubules | Pericentrin, CDK5RAP2, CEP192, CEP152, γ-tubulin, GCP2–6, NEDD1 |
| Intercentriolar linker | Fibrous connection tethering the two centrosomes in G1 and S | C-NAP1 (CEP250), rootletin, CEP68, CEP215 |
| Centriolar satellites | Granules around centrosome that traffic proteins to it | PCM1, CEP290, BBS4 |

#### Centriole ultrastructure

```mermaid
flowchart TD
    A["Centriole (about 450 nm long, about 230 nm wide)"] --> B["Proximal end: cartwheel (SAS-6 hub and spokes), A-C linker"]
    A --> C["Central core"]
    A --> D["Distal end: distal appendages (mother only), subdistal appendages"]
    B --> E["Triplet microtubules: A (13 protofilaments), B (10), C (10)"]
    C --> E
    D --> F["Distal end: triplets transition to doublets in a cilium"]
```

- **Triplet microtubules:** the A-tubule is a complete 13-protofilament tubule, and the B and C tubules are incomplete 10-protofilament tubules. Toward the distal end the C-tubule terminates, leaving doublets.
- **Cartwheel:** located at the proximal end, it consists of a central hub with nine radial spokes that connect to the A-tubules, formed by a stack of SAS-6 ring oligomers. SAS-6 homodimers assemble into nine-fold symmetrical rings through their N-terminal head domains, and their coiled-coil tails extend radially. Cartwheel structure is the basis of the nine-fold symmetry.
- **A–C linker:** connects adjacent triplets and stabilizes the barrel.
- **Inner scaffold:** a recently resolved structure (via cryo-ET and expansion microscopy) in the central region of the centriole lumen that contains POC5, POC1B, FAM161A, centrin, and others. It stabilizes the barrel against mechanical stress. [Inference] Its detailed contribution to centriole length control is still being refined.
- **Distal region:** carries CP110, CEP97, and centrin that cap the distal end and regulate length.
- **Tubulin PTMs:** centriolar microtubules are heavily polyglutamylated, acetylated, and detyrosinated, reflecting their stability. Centrioles are exceptionally stable compared to cytoplasmic microtubules.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" role="img">
<rect width="800" height="440" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Centrosome Architecture (svg_diagram)</text>
<ellipse cx="240" cy="230" rx="190" ry="150" fill="#eaf2fb" stroke="#4a7fc1" stroke-width="2" stroke-dasharray="6 4" />
<text x="240" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Pericentriolar material (PCM)</text>
<rect x="150" y="200" width="150" height="60" rx="10" fill="#e4a853" stroke="#333333" stroke-width="2" />
<text x="225" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Mother centriole</text>
<rect x="195" y="285" width="60" height="100" rx="10" fill="#f2cf9a" stroke="#333333" stroke-width="2" />
<text x="225" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Daughter</text>
<line x1="310" y1="215" x2="342" y2="200" stroke="#333333" stroke-width="2" />
<line x1="310" y1="245" x2="342" y2="262" stroke="#333333" stroke-width="2" />
<text x="350" y="205" font-family="Arial, sans-serif" font-size="11" fill="#222222">distal appendages</text>
<text x="350" y="268" font-family="Arial, sans-serif" font-size="11" fill="#222222">subdistal appendages</text>
<circle cx="110" cy="150" r="6" fill="#8064a2" stroke="#333333" />
<circle cx="95" cy="230" r="6" fill="#8064a2" stroke="#333333" />
<circle cx="115" cy="310" r="6" fill="#8064a2" stroke="#333333" />
<circle cx="360" cy="140" r="6" fill="#8064a2" stroke="#333333" />
<line x1="110" y1="150" x2="60" y2="70" stroke="#4a7fc1" stroke-width="3" />
<line x1="95" y1="230" x2="30" y2="230" stroke="#4a7fc1" stroke-width="3" />
<line x1="115" y1="310" x2="55" y2="390" stroke="#4a7fc1" stroke-width="3" />
<line x1="360" y1="140" x2="420" y2="70" stroke="#4a7fc1" stroke-width="3" />
<text x="520" y="110" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Legend</text>
<circle cx="530" cy="136" r="6" fill="#8064a2" stroke="#333333" />
<text x="544" y="140" font-family="Arial, sans-serif" font-size="12" fill="#222222">gamma-TuRC (nucleation site)</text>
<line x1="522" y1="165" x2="540" y2="165" stroke="#4a7fc1" stroke-width="3" />
<text x="548" y="169" font-family="Arial, sans-serif" font-size="12" fill="#222222">microtubule (minus end anchored)</text>
<rect x="522" y="188" width="16" height="16" fill="#e4a853" stroke="#333333" />
<text x="546" y="201" font-family="Arial, sans-serif" font-size="12" fill="#222222">mother centriole</text>
<rect x="522" y="214" width="16" height="16" fill="#f2cf9a" stroke="#333333" />
<text x="546" y="227" font-family="Arial, sans-serif" font-size="12" fill="#222222">daughter centriole</text>
<rect x="522" y="240" width="16" height="16" fill="#eaf2fb" stroke="#4a7fc1" />
<text x="546" y="253" font-family="Arial, sans-serif" font-size="12" fill="#222222">PCM</text>
<text x="520" y="300" font-family="Arial, sans-serif" font-size="12" fill="#222222">Schematic only; the centrioles are orthogonal</text>
<text x="520" y="318" font-family="Arial, sans-serif" font-size="12" fill="#222222">in vivo, and proportions are approximate.</text>
</svg>

---

### Pericentriolar Material (PCM)

#### Organization

Super-resolution microscopy has shown that interphase PCM is organized in concentric layers around the mother centriole:

- **Inner layer:** **CEP152, CEP63, CEP57, and PCNT (C-terminal end)**, directly contacting the centriole wall.
- **Intermediate and outer layers:** pericentrin is elongated radially, with its N-terminus extending outward, and recruits **CDK5RAP2** and **γ-TuRC** to the outer layer.
- The scaffold proteins **PCNT, CDK5RAP2, and CEP192** in mammals (SPD-2, SPD-5, and PCMD-1 in *C. elegans*; Cnn and Spd-2 in *Drosophila*) are large coiled-coil proteins that self-assemble into a lattice.

#### Mitotic PCM expansion (maturation)

At the G2/M transition, PCM mass increases several-fold. In current models:

1. **PLK1** (recruited by phosphorylation-dependent binding to CEP192 and pericentrin) phosphorylates scaffold proteins (for example Cnn in flies and SPD-5 in worms) to promote their assembly into a branched, cross-linked scaffold.
2. **Aurora A**, activated by **Bora** and **TPX2**, is recruited by CEP192 and contributes to scaffold assembly and microtubule nucleation.
3. The expanded PCM recruits additional **γ-TuRC**, **NEDD1**, **CDK5RAP2**, **TACC–chTOG**, and microtubule-stabilizing factors, raising nucleation capacity substantially.

[Inference] In *C. elegans*, PCM scaffold assembly has been modeled as a PLK-1-dependent, phase-separation-like condensation of SPD-5, though the extent to which this reflects liquid–liquid phase separation in vertebrate cells remains debated.

A simple growth model of PCM mass $M(t)$, with an assembly rate dependent on PLK1 activity and a loss term, can be written as

$$\frac{dM}{dt} = k_{on}\,M^{\alpha} - k_{off}\,M$$

where $\alpha$ describes cooperative scaffold self-assembly (for example $\alpha \approx 1$ for growth proportional to existing PCM) and $k_{off}$ describes disassembly. When $\alpha = 1$ and $k_{on} > k_{off}$, growth is exponential:

$$M(t) = M_0\,e^{(k_{on}-k_{off})t}$$

**Example**

If PCM doubles over 20 min under mitotic conditions ($M/M_0 = 2$ at $t = 20$ min), then

$$k_{on} - k_{off} = \frac{\ln 2}{20\ \text{min}} \approx 0.035\ \text{min}^{-1}$$

The model is a conceptual simplification. Real PCM growth saturates and is regulated by phosphorylation thresholds and scaffold availability.

#### Microtubule nucleation at the PCM

γ-TuRC nucleates microtubules from the PCM and anchors their minus ends. A typical γ-TuRC contains γ-tubulin and GCP2 to GCP6, with accessory proteins MZT1 and MZT2, and is recruited and activated by **NEDD1**, **CDK5RAP2 (CM1 motif)**, pericentrin, and **CEP192**. **TPX2, XMAP215/chTOG, and augmin** add branching nucleation within the spindle, which supplements centrosomal nucleation. In mitotic centrosomes the number of nucleated microtubules rises sharply as PCM matures.

---

### Centriole Duplication

#### The centriole cycle

```mermaid
flowchart LR
    A["Mitotic exit: disengagement of mother-daughter pair (separase, PLK1)"] --> B["G1: one centrosome with two centrioles (loosely tethered)"]
    B --> C["G1/S: PLK4 recruited by CEP152/CEP192; STIL and SAS-6 recruited; procentriole starts"]
    C --> D["S/G2: procentriole elongation (CPAP, CEP120, SPICE1, CP110/CEP97 cap)"]
    D --> E["G2: centriole maturation; mother acquires appendages; PCM expands (PLK1, Aurora A)"]
    E --> F["Mitosis: two centrosomes form spindle poles"]
    F --> A
```

The **centriole cycle** involves four coordinated phases:

1. **Disengagement (late mitosis and early G1):** the tight orthogonal engagement between mother and daughter is lost. This **licenses** each centriole for duplication in the next cycle. Disengagement depends on **separase** cleavage of cohesin or pericentrin-related targets, together with **PLK1**. [Inference] The precise separase substrate (pericentrin versus cohesin-related factors) at the centriole is debated.
2. **Initiation (G1/S):** PLK4 is recruited to a ring around the mother centriole, then focuses into a single spot, where it phosphorylates **STIL**, which recruits **SAS-6** to initiate cartwheel assembly. The ring-to-dot transition is thought to arise from symmetry breaking via PLK4 autophosphorylation and local concentration.
3. **Elongation (S and G2):** the daughter centriole (procentriole) elongates in a CPAP-dependent manner. **CPAP (CENPJ), CEP120, SPICE1, CEP135, and centrobin** govern microtubule growth and length; **CP110 and CEP97** cap the distal end and limit overgrowth.
4. **Maturation (G2 to M):** the daughter centriole recruits PCM components and, in the next cycle, acquires distal and subdistal appendages (through **CEP83, CEP89, ODF2**, and others), making it competent to dock at the membrane.

#### PLK4: the master regulator

PLK4 is a serine/threonine kinase whose abundance is exquisitely controlled:

- **Autophosphorylation** in a degron (phosphodegron) generates a binding site for the **SCF–β-TrCP (FBXW1)** ubiquitin ligase, targeting PLK4 for proteasomal degradation. This keeps PLK4 low and promotes a single duplication site.
- **Overexpression of PLK4** produces multiple procentrioles around each centriole (a "rosette" or "flower" pattern), leading to centrosome amplification.
- **Inhibition of PLK4** (for example with centrinone) blocks duplication. Centrosome numbers decline with each division, and p53-dependent arrest follows (the "mitotic surveillance" or centrosome loss response involving **USP28–53BP1–p53**).

**Example**

If a cell lacks duplication (centrinone treatment), the number of centrosomes per cell after $n$ divisions follows a dilution pattern. Starting with 2 centrosomes per cell in the parent, a population with no duplication gives on average

$$N_{cent}(n) = \frac{2}{2^{n}}$$

per daughter cell. After 1 division: 1 centrosome per cell; after 2 divisions: 0.5 per cell on average (that is, about half of cells have none). This simplification ignores the asymmetry of inheritance and the arrest triggered when centrosome-free cells are detected. Cells that are p53-proficient arrest after a few divisions.

```python
import numpy as np

def centrosome_dilution(n_divisions, start_centrosomes=2):
    """Average centrosomes per cell after n rounds of division without duplication."""
    return [start_centrosomes / (2 ** n) for n in range(n_divisions + 1)]

for n, v in enumerate(centrosome_dilution(4)):
    print(f"After {n} divisions: {v:.3f} centrosomes per cell (mean)")
```

**Output**



```
After 0 divisions: 2.000 centrosomes per cell (mean)
After 1 divisions: 1.000 centrosomes per cell (mean)
After 2 divisions: 0.500 centrosomes per cell (mean)
After 3 divisions: 0.250 centrosomes per cell (mean)
After 4 divisions: 0.125 centrosomes per cell (mean)
```

#### Cartwheel assembly mechanism

SAS-6 dimers assemble into a ring with a nine-fold symmetric hub, with the oligomerization strength set by the N-terminal "head" interface. Cartwheel stacking, together with **CEP135** and **CPAP**, links the hub to the A-tubule and recruits tubulin. Assembly of the first microtubule triplets occurs on the cartwheel scaffold, with microtubule polymerization stabilized by CPAP. In flies, the *de novo* pathway makes centrioles without a preexisting parent, confirming that the cartwheel and PLK4 hub carry the intrinsic ability to nucleate centrioles.

#### Alternative pathways

- **De novo centriole formation:** occurs when centrioles are absent (for example after laser ablation or in some parthenogenetic embryos).
- **Deuterosome-mediated amplification:** in multiciliated cells, hundreds of centrioles form around electron-dense deuterosomes under the control of **CCDC78, DEUP1, CEP63, PLK4**, and the transcription factors **MCIDAS/GEMC1, CCNO, E2F4/5**.
- **Mother-centriole-dependent amplification:** several procentrioles can form simultaneously around a mother centriole in some cell types, usually under PLK4 overexpression or in specialized cells.

---

### Centrosome Cycle and Cell-Cycle Coupling

| Stage | Centrosome events | Key regulators |
| --- | --- | --- |
| Late M / early G1 | Centriole disengagement; PCM disassembly; centrosomes decrease in size | Separase, PLK1, APC/C |
| G1 | One centrosome (two centrioles) tethered by linker | C-NAP1, rootletin, CEP68 |
| G1/S | Initiation of procentriole assembly | CDK2–cyclin E/A, PLK4, STIL, SAS-6 |
| S/G2 | Procentriole elongation | CPAP, CEP120, SPICE1, CP110 |
| G2 | Centrosome disjunction; recruitment of PLK1 and Aurora A | NEK2A, NEK9, NEK6/7, PLK1, Aurora A |
| Prophase/prometaphase | Centrosome separation; PCM maturation; spindle bipolarity | Eg5 (kinesin-5), dynein, PLK1, CDK1 |
| Anaphase/telophase | Spindle pole positioning; disengagement | Separase, PLK1 |

Cyclin-dependent kinase activity (CDK2–cyclin E in G1/S) is required for duplication, and **CDK1–cyclin B** drives mitotic maturation. Disengagement requires inactivation of CDK1 and activation of separase at anaphase onset, thereby coupling centrosome licensing to mitotic exit.

---

### Spindle Assembly and Centrosome Function in Mitosis

#### Centrosome separation

Before nuclear envelope breakdown, centrosomes separate through:

- **NEK2A-mediated phosphorylation** of C-NAP1 and rootletin, which dissolves the linker.
- **Kinesin-5 (Eg5)** sliding antiparallel microtubules apart, and **dynein** pulling from the nuclear envelope and cortex, with opposing contribution from kinesin-14 (HSET) in some contexts.
- Actomyosin-dependent forces during prophase in some cell types.

#### Spindle architecture

Centrosome-derived **astral microtubules** position the spindle via cortical **NuMA–LGN–Gαi–dynein** pulling forces. **Kinetochore microtubules** attach to chromosomes, and **interpolar microtubules** form the central overlap. In cells with centrosomes, the spindle uses a combination of centrosomal nucleation, chromatin-mediated (RanGTP-dependent) nucleation, and **augmin-dependent branching** nucleation.

#### Orientation and asymmetric division

Centrosome orientation relative to polarity cues determines the division axis. In asymmetrically dividing stem cells (for example *Drosophila* neuroblasts and male germline stem cells), the two centrosomes differ in age and PCM content, and asymmetric inheritance of the older mother centrosome has been linked to cell fate. [Inference] Whether this asymmetry is causal for fate in mammalian stem cells remains unresolved and probably depends on cell type.

---

### Centrosome–Cilium Relationship

During cell-cycle exit, the **mother centriole** converts to a **basal body**:

- Distal appendages (CEP164, CEP83, SCLT1, FBF1) dock the centriole to a ciliary vesicle or the plasma membrane.
- **CP110 and CEP97** are removed from the distal end, with the kinase **TTBK2** and **MPP9** involved, allowing axoneme extension.
- **Centriolar satellites** (PCM1, CEP290, BBS4) traffic ciliogenic proteins to the base.
- As cells re-enter the cell cycle, the cilium is resorbed (involving Aurora A, HDAC6, and PLK1), and the centrosome is released to serve as a spindle pole.

This reciprocal relationship means that centrosome–cilium cycling is a regulatory node in proliferation. Centrosomal proteins are mutated in many ciliopathies (for example *CEP290*, *CEP164*, *OFD1*).

---

### Centrosome Function in Non-Mitotic Cells

- **Interphase microtubule organization:** a radial array focused at the centrosome in many cultured cells, giving the Golgi and nucleus a polarized organization. Many differentiated cells (epithelia, muscle, neurons) use **non-centrosomal MTOCs** (apical cortex, Golgi, nuclear envelope) with minus-end anchors such as CAMSAPs and nucleation by γ-TuRC.
- **Cell migration and polarity:** the centrosome and Golgi are positioned in front of the nucleus in many migrating cells, with Cdc42-dependent dynein signaling.
- **Immune synapse:** in T cells and cytotoxic lymphocytes, the centrosome polarizes to the synapse to direct secretory granule delivery.
- **Signaling scaffold:** the centrosome concentrates kinases and phosphatases (for example Aurora A, PLK1, PKA via AKAP450, and cyclin B1), and plays a role in stress response and DNA-damage signaling.
- **Primary cilium base:** noted above.

---

### Centrosome Number Control and Surveillance

#### Mechanisms limiting duplication

- **Licensing by disengagement:** only disengaged centrioles can duplicate.
- **"One daughter per mother":** the first procentriole inhibits further ones, through local PLK4 and STIL regulation, consistent with a mother-centered "template" and competition model.
- **PLK4 proteolysis:** via β-TrCP (SCF), as described above.
- **Cell-cycle coupling:** duplication restricted to S phase by CDK2 activity.

#### Surveillance

- **The mitotic surveillance (centrosome loss) pathway:** prolonged mitosis or loss of centrosomes activates the **USP28–53BP1–p53** axis, leading to p21 induction and G1 arrest.
- **Centrosome amplification response:** extra centrosomes can activate the **PIDDosome** (PIDD1–RAIDD–caspase-2), which cleaves MDM2, stabilizes p53, and arrests cells. This response is relevant in tetraploid cells and in cells with centrosome amplification.
- **Clustering:** cancer cells with supernumerary centrosomes survive by clustering extra poles using **HSET (KIFC1)**, NuMA, and other factors, which raises interest in HSET inhibitors as therapeutic candidates.

#### Consequences of amplification

Supernumerary centrosomes promote transient multipolar spindles, merotelic kinetochore attachments, lagging chromosomes, and chromosomal instability (CIN). In addition, extra centrosomes increase microtubule nucleation, which can alter Rac1 signaling and invasion, promoting a pro-invasive phenotype. [Inference] The relative importance of CIN versus signaling consequences in tumor progression may differ among tumor types.

---

### Experimental Methods

#### Imaging and markers

| Marker | Compartment |
| --- | --- |
| γ-Tubulin, pericentrin, CDK5RAP2 | PCM |
| Centrin, CP110, glutamylated tubulin (GT335) | Centriole (distal and lumen) |
| SAS-6, STIL, CEP135 | Procentriole/cartwheel |
| CEP164, CEP83, ODF2 | Mother-centriole appendages |
| C-NAP1 (CEP250) | Proximal end, linker |
| PCM1 | Centriolar satellites |

- **Immunofluorescence** counts of centrin or γ-tubulin foci per cell give centrosome numbers.
- **Super-resolution (STORM, STED, SIM) and expansion microscopy (U-ExM):** resolve centriole substructure, nine-fold symmetry, and PCM layering.
- **Electron microscopy and cryo-electron tomography:** show ultrastructure, triplet organization, cartwheels, and the inner scaffold.
- **Live imaging:** centrin-GFP or SAS-6-GFP track duplication and centrosome movement.
- **Tools and perturbations:** centrinone (PLK4 inhibitor), PLK4 overexpression (inducible), CPAP and CEP120 depletion or overexpression to alter length, nocodazole washout to examine regrowth from the centrosome, and **TRIM-Away or auxin-inducible degrons** for acute loss.
- **Microtubule regrowth assays:** depolymerize with cold or nocodazole, wash out, and observe asters nucleating from centrosomes to measure nucleation capacity.

**Example**

Quantification of centrosome amplification in a population: if 300 cells are scored and 45 contain more than two γ-tubulin foci in G2/M-enriched cells,

$$\text{amplification index} = \frac{45}{300} \times 100\% = 15\%$$

Counts should be restricted to cells at an appropriate cell-cycle stage (for example, G2 cells can legitimately have four centrioles but only two centrosomes, so use a centrosome marker such as pericentrin or γ-tubulin along with centriole markers).

```python
import numpy as np

def amplification_index(centrosome_counts, expected_max=2):
    """
    centrosome_counts: list of per-cell centrosome counts (integers).
    Returns percent of cells exceeding the expected maximum.
    """
    counts = np.asarray(centrosome_counts)
    return 100.0 * np.mean(counts > expected_max)

rng = np.random.default_rng(3)
# Synthetic population: 85% normal (1 or 2), 15% amplified (3 to 6)
normal = rng.integers(1, 3, size=255)
amplified = rng.integers(3, 7, size=45)
cells = np.concatenate([normal, amplified])
print(f"Amplification index = {amplification_index(cells):.1f}%")
```

**Output**



```
Amplification index = 15.0%
```

---

### Diseases and Clinical Relevance

| Disorder or condition | Genes or lesions | Mechanism or notes |
| --- | --- | --- |
| Primary autosomal recessive microcephaly (MCPH) | *ASPM*, *WDR62*, *CDK5RAP2*, *CEP152*, *CENPJ (CPAP)*, *STIL*, *CEP135*, *CEP63*, *PCNT* (some) | Depleted neural progenitors from mitotic delay, spindle defects, or p53-dependent apoptosis |
| Microcephalic osteodysplastic primordial dwarfism type II (MOPD II) | *PCNT* | Pericentrin loss; severe growth restriction with microcephaly |
| Seckel syndrome | *CEP152*, *CENPJ*, *ATR*, others | Microcephaly and growth failure |
| Ciliopathies | *CEP290*, *CEP164*, *OFD1*, *NPHP* genes | Defective basal body docking or ciliogenesis |
| Cancer | Overexpression of *PLK4*, *AURKA*, *CEP* proteins; loss of *TP53* | Centrosome amplification, CIN, and invasive behavior |
| Male infertility | Centriole proteins and sperm-specific proximal centriole (for example *CEP135*, *SPATA*) defects | Sperm flagellum assembly and zygote spindle formation (the sperm proximal centriole contributes to the zygote's first centrosome in most mammals) |

Therapeutic interest includes **PLK4 inhibitors** (for example CFI-400945, evaluated in clinical trials), **Aurora A inhibitors** (alisertib), **HSET inhibitors**, and strategies exploiting p53 status in cells with amplified centrosomes. Clinical efficacy depends on tumor genetics, and it is not established that any one mechanism accounts for observed responses.

---

### Evolution and Comparative Biology

- **Animals:** centrosomes with centrioles are the norm. *C. elegans* uses SPD-2/SPD-5/SAS-4 and SAS-6/ZYG-1 (PLK4 ortholog) pathways, and *Drosophila* uses Asl (CEP152 homolog), Sas-4, Sas-6, Ana2 (STIL homolog), and Plk4 (SAK).
- **Fungi:** yeasts lack centrioles and use the **spindle pole body (SPB)**, a layered nuclear-envelope-embedded structure that nucleates microtubules through the γ-tubulin small complex (γ-TuSC).
- **Plants:** higher plants have no centrioles or centrosomes, and organize spindles and cortical arrays with non-centrosomal nucleation (augmin-dependent branching).
- **Oocytes:** most mammalian oocytes eliminate centrioles and assemble acentrosomal spindles, and the zygote's first centrosome derives from the sperm.
- **Protists:** many flagellated protists use basal bodies that carry the centriole architecture.

---

### Common Pitfalls

- **Centriole is not the same as centrosome.** A centrosome includes the PCM, and centrioles can exist without much PCM (for example basal bodies of cilia), while PCM can assemble acentriolar foci in some conditions.
- **Counting errors:** G2 cells contain four centrioles but two centrosomes, so use a PCM marker (γ-tubulin, pericentrin) and centriole markers together, and match cell-cycle stage.
- **Centrosomes are not required for all spindle formation.** Do not conflate "no centrosome" with "no spindle." Acentrosomal spindles occur in oocytes and in PLK4-inhibited cells, though they may have higher error rates.
- **Centrosome loss in p53-proficient cells triggers arrest,** so experiments in p53-wild-type cells may show growth arrest rather than viable acentrosomal proliferation. Use p53-deficient backgrounds where appropriate.
- **"Centrosome amplification" can arise through multiple routes:** overduplication, cytokinesis failure, cell fusion, and fragmentation of PCM. Distinguish true supernumerary centrioles from PCM fragmentation.
- **PLK4 overexpression artifacts:** high expression can cause ring-like or condensate structures and other unnatural states.
- **Inhibitor specificity:** centrinone is relatively selective for PLK4 (and PLK4 inhibitors such as CFI-400945 can inhibit Aurora kinases at higher concentrations), so validate with genetic approaches.
- **Mother versus daughter centriole identification** depends on markers (CEP164, ODF2, ninein), and loss of appendage staining may be due to cell-type differences.
- **Species differences:** protein names and architectures differ (for example CEP152 and Asl; STIL and Ana2/SAS-5), so extrapolate carefully.

**Conclusion**

The centrosome is a cell-cycle-regulated organelle that combines a stable, nine-fold symmetric centriole pair with a dynamic PCM scaffold that nucleates and anchors microtubules. Its duplication is licensed by disengagement and executed once per cycle through PLK4–STIL–SAS-6 cartwheel assembly, followed by maturation, separation, and spindle pole formation. Beyond mitosis, centrioles convert to basal bodies for ciliogenesis, and the centrosome serves as a signaling and organizational hub in interphase. Disruption of centrosome number, structure, or function underlies microcephaly, ciliopathies, infertility, and chromosomal instability in cancer, and surveillance pathways centered on p53 couple centrosome integrity to cell survival.

**Related Topics**

- Centriole assembly: PLK4, STIL, SAS-6, and cartwheel structure
- Pericentriolar material scaffold assembly and mitotic maturation
- γ-Tubulin ring complex structure and microtubule nucleation
- Mitotic spindle assembly and the spindle assembly checkpoint
- Centriolar satellites and ciliogenesis
- Primary ciliary signaling and ciliopathies
- Mitotic surveillance pathway (USP28–53BP1–p53) and PIDDosome
- Centrosome amplification in cancer and HSET-dependent clustering
- Microcephaly genes and neural progenitor division
- Spindle pole body in yeast
- Acentrosomal spindle assembly in oocytes
- Augmin-dependent branching microtubule nucleation