## Synapsis and Crossing Over


**Synapsis** is the intimate, gene-by-gene pairing of homologous chromosomes during prophase I of meiosis, physically mediated in most eukaryotes by the **synaptonemal complex (SC)**. **Crossing over** is the reciprocal exchange of DNA segments between non-sister chromatids of homologous chromosomes, produced by **homologous recombination (HR)** and visible cytologically as **chiasmata**. Together, they (1) generate new allele combinations, (2) create the physical connections (chiasmata) that hold homologs together until anaphase I, and (3) ensure accurate reductional segregation.

### Overview and Key Definitions

**Key Points**

- **Homologous chromosomes** carry the same genes in the same order, one inherited from each parent (they may carry different alleles).
- **Sister chromatids** are identical copies produced by S-phase replication and joined by cohesin.
- **Non-sister chromatids** are chromatids of different homologs; crossing over occurs between these.
- A **bivalent** (two homologs) consists of four chromatids and is also called a **tetrad**.
- A **chiasma** (plural: chiasmata) is the cytological cross-shaped structure at a crossover site; it is maintained by the crossover plus cohesion between sister chromatids distal to it.
- **Crossover (CO)** outcomes exchange flanking markers; **non-crossover (NCO)** outcomes (gene conversion without flanking exchange) do not.
- **Synapsis** and **recombination** are coupled but not identical: in some organisms (e.g., budding yeast, mammals, plants), recombination initiates synapsis; in *Drosophila* females and *C. elegans*, synapsis can occur independently of recombination.

| Term | Meaning | Stage |
| --- | --- | --- |
| Pairing | Homologs colocalize near each other | Leptotene–zygotene |
| Synapsis | Close (~100 nm) SC-mediated alignment | Zygotene–pachytene |
| Recombination | DSB repair using homolog template | Leptotene–pachytene |
| Crossing over | Reciprocal exchange of flanking DNA | Pachytene |
| Chiasma | Visible crossover connection | Diplotene–diakinesis |

### Homolog Search, Pairing, and Chromosome Movements

Before synapsis, homologs must find each other in a nucleus containing the entire genome. Mechanisms include:

- **Telomere-led bouquet formation:** telomeres attach to the inner nuclear envelope through **SUN/KASH LINC complexes** and cluster in a small region, facilitating homolog encounter. In mammals, the telomere-binding shelterin-associated protein **TERB1/TERB2/MAJIN** tether telomeres to the nuclear envelope.
- **Cytoskeleton-driven rapid prophase movements:** telomere attachment sites are moved along the nuclear envelope by forces transmitted from cytoplasmic microtubules and/or actin (species-dependent), promoting alignment and helping resolve nonhomologous entanglements.
- **Recombination-based homology sensing:** RAD51 and the meiosis-specific recombinase **DMC1** form nucleoprotein filaments on resected single-stranded DNA and test candidate donor duplexes for sequence identity.
- **Specialized pairing centers:** in *C. elegans*, chromosome-specific **pairing centers** bind zinc-finger proteins (ZIM-1/2/3, HIM-8) that link to nuclear envelope and cytoskeletal forces, enabling recombination-independent pairing.
- **Somatic pairing:** in *Drosophila*, homologs are already paired in somatic cells, so meiotic synapsis builds on preexisting associations.

### The Synaptonemal Complex

The SC is a tripartite proteinaceous scaffold zipper-like structure that holds homologs at a fixed distance of roughly 100 nm along their lengths (structure conserved across most taxa; protein sequences are poorly conserved).

**Structural components**

- **Lateral elements (LEs)** (derived from axial elements): assembled along each sister-chromatid pair. Mammalian proteins: **SYCP2, SYCP3**, plus HORMA-domain proteins **HORMAD1/2**. Yeast: Red1, Hop1. *C. elegans*: HTP-1/2/3, HIM-3.
- **Transverse filaments (TFs):** coiled-coil proteins spanning the space between lateral elements. Mammals: **SYCP1**. Yeast: Zip1. *C. elegans*: SYP-1/2/3/4. *Drosophila*: C(3)G.
- **Central element (CE):** located at the midline where TF N-termini overlap. Mammals: **SYCE1, SYCE2, SYCE3, TEX12, SIX6OS1**.
- **Chromatin loops** emanate from the axis, with loop-base attachment to the axis defined by cohesin (REC8/RAD21L) and axis proteins, giving the **loop-axis architecture** of meiotic chromosomes.

**Assembly logic** (mammalian example)

1. Axial elements assemble along the sister chromatid axes during leptotene (SYCP2/SYCP3 recruited onto REC8-containing cohesin axes).
2. SYCP1 is loaded between aligned axes during zygotene, initiating at sites often associated with nascent recombination intermediates.
3. Central element proteins stabilize SYCP1 lattice via SYCE3 → SYCE1–SIX6OS1 → SYCE2–TEX12 hierarchical assembly.
4. Full-length synapsis defines pachytene.
5. Disassembly at diplotene occurs through phosphorylation-dependent processes (e.g., Polo-like kinase and Aurora B/C activity) and removal of SYCP1.

**Functions of the SC**

- Stabilizes homolog alignment and provides a scaffold for recombination machinery.
- Regulates **crossover patterning**, including interference (see below).
- Mediates **meiotic silencing** signals in unsynapsed regions (MSUC) through BRCA1–ATR–γH2AX pathways; the unsynapsed X and Y in male mammals undergo **MSCI** and form the sex body.
- [Inference] The SC may act as a liquid-crystalline compartment that regulates diffusion of pro-crossover factors along the axis.

### Stages of Prophase I in Relation to Synapsis and Recombination

| Substage | Synapsis status | Recombination status | Marker proteins |
| --- | --- | --- | --- |
| Leptotene | Axial elements forming; no synapsis | SPO11 makes DSBs; MRN resection | γH2AX, SYCP3, SPO11, HORMAD1/2 |
| Zygotene | Synapsis initiating; partial SC | Strand invasion, D-loops; ZMM protein loading | DMC1, RAD51, MSH4–MSH5, TEX11 (ZIP4), SYCP1 |
| Pachytene | Full synapsis | Crossover designation and dHJ resolution | MLH1, MLH3, CDK2, RNF212/HEI10, SYCE1–3 |
| Diplotene | SC disassembly | Crossovers matured; chiasmata visible | SYCP3 remains on axes; loss of SYCP1 |
| Diakinesis | Fully desynapsed except at chiasmata | Chiasmata terminalized | Cohesin (REC8) distal to chiasmata |

### Initiation of Recombination: Programmed Double-Strand Breaks

Meiotic recombination begins with **programmed DSBs** made by the **SPO11–TOPOVIBL** complex (a topoisomerase VI-like enzyme), with accessory proteins that vary by species (in yeast: Rec114, Mei4, Mer2; in mammals: REC114, MEI4, IHO1, ANKRD31).

**Features of DSB formation**

- Approximately 200–400 DSBs per mouse or human meiotic nucleus, but only about 10–15% (roughly 20–30 in mice, 40–60 in human) mature as COs.
- DSBs are non-random: in many mammals (mouse, human) their positions are directed by **PRDM9**, a histone methyltransferase with a zinc-finger array that deposits H3K4me3 and H3K36me3 at recombination hotspots. Species lacking PRDM9 (e.g., dogs, birds, yeast) tend to place DSBs at promoters and other open chromatin.
- SPO11 remains covalently attached to 5' ends; endonucleolytic cleavage by **MRN–CtIP (Sae2)** releases a SPO11–oligonucleotide complex, followed by 5'→3' resection by **EXO1** to yield 3' ssDNA overhangs of about 1 kb.
- DSB formation is regulated by **ATM/Tel1** feedback, which limits total DSB number.

### The Double-Strand Break Repair (DSBR) Pathway

```mermaid
flowchart TD
    A["SPO11 creates DSB"] --> B["5' end resection: 3' ssDNA tails"]
    B --> C["RAD51/DMC1 filament assembly"]
    C --> D["Homology search and strand invasion of homolog"]
    D --> E["D-loop formation"]
    E --> F{"Fate of D-loop"}
    F -->|"Disassembly, SDSA"| G["Non-crossover (gene conversion)"]
    F -->|"Second-end capture, ZMM-stabilized"| H["Single-end invasion intermediate, then dHJ"]
    H --> I["Class I resolution: MutL-gamma (MLH1-MLH3), EXO1"]
    H --> J["Class II resolution: MUS81-EME1, SLX1-SLX4"]
    H --> K["Dissolution: BLM/Sgs1-TOP3-RMI1"]
    I --> L["Crossover"]
    J --> L
    K --> G
```

**Step-by-step description**

1. **DSB formation:** SPO11 cuts both strands.
2. **Resection:** produces long 3' ssDNA tails coated by RPA.
3. **Filament formation:** RAD51 and DMC1, assisted by mediators (BRCA2, HSF2BP, BRME1, HOP2–MND1, SWI5–SFR1), replace RPA to form presynaptic filaments. DMC1 preferentially promotes **interhomolog** repair (versus sister repair) through interaction with Hop1/HORMAD-dependent **interhomolog bias** and Mek1/Rad54 regulation in yeast.
4. **Strand invasion:** the filament invades an intact non-sister chromatid, forming a **D-loop**.
5. **DNA synthesis:** the invading 3' end is extended using the homolog as template.
6. **Two alternative outcomes:**
   - **Synthesis-dependent strand annealing (SDSA):** the extended strand is displaced (helicases such as FANCJ, RTEL1, Sgs1/BLM) and anneals with the other end → **non-crossover** with a local gene conversion tract.
   - **Second-end capture** and ligation forming a **double Holliday junction (dHJ)**, stabilized by ZMM proteins → mostly **crossover**.
7. **dHJ resolution:** biased asymmetric nicking by **MutLγ (MLH1–MLH3)** with EXO1 and CDC5/PLK activity generates COs exclusively (class I). Alternative resolvases, **MUS81–EME1**, **SLX1–SLX4**, and **GEN1/Yen1**, generate COs and NCOs (class II). In some contexts, dHJs are dissolved by the **BLM–TOP3α–RMI1/2** complex into NCOs.

### ZMM Proteins and Crossover Designation

The **ZMM** proteins (Zip1, Zip2, Zip3, Zip4, Msh4, Msh5, Mer3 in yeast; SYCP1, SHOC1, RNF212/HEI10, TEX11, MSH4–MSH5, HFM1 in mammals) form a pro-crossover protein assembly that stabilizes single-end invasion intermediates and biases them toward class I crossover fate.

**Crossover designation**

- Recombination sites are dynamically marked with pro-crossover factors (RNF212, HEI10, CNTD1).
- A **coarsening** model proposes that HEI10 (a SUMO/ubiquitin E3 ligase) diffuses along the SC and accumulates at a few sites while dissolving elsewhere, akin to Ostwald ripening, thereby producing evenly spaced designated sites and interference [Inference; supported by modeling and cytology in *Arabidopsis* and mouse but still debated].
- Designated crossovers acquire **MLH1/MLH3 foci** at mid-late pachytene, detectable by immunofluorescence and used as a cytological proxy for class I crossover number.

### Crossover Regulation: Obligate CO, Interference, and Homeostasis

**Key Points**

- **Obligate crossover (crossover assurance):** each homolog pair (including tiny chromosomes and the pseudoautosomal region of XY) receives at least one CO to ensure chiasma formation and proper segregation.
- **Crossover interference:** the presence of one crossover reduces the probability of another nearby, causing COs to be more evenly spaced than random. Class I COs exhibit interference; class II COs largely do not.
- **Crossover homeostasis:** CO number remains relatively constant even as DSB number varies experimentally, with NCOs absorbing the excess.
- **Crossover-designation to maturation:** many DSBs are repaired as NCOs, so CO:DSB ratio is low (approximately 1:10 in mouse).

**Quantifying interference**

Coefficient of coincidence ($C$) and interference ($I$):

$$C = \frac{\text{observed double crossovers}}{\text{expected double crossovers}}$$



$$I = 1 - C$$

If two adjacent intervals have recombination frequencies $r_1$ and $r_2$, the expected double crossover frequency is $r_1 r_2$ (assuming no interference). Observed $I$ close to 1 indicates strong positive interference; $I = 0$ indicates independence; $I < 0$ indicates negative interference (seen in some fungi and in local phenomena).

### Chiasmata and Their Mechanical Role

- **Formation:** a chiasma is the visible manifestation of a crossover between two non-sister chromatids, combined with cohesion along the sister arms distal to the crossover, which holds the exchanged chromatids together.
- **Function:** chiasmata resist the poleward pulling force of microtubules on bioriented bivalents at metaphase I, creating **tension** that stabilizes correct kinetochore–microtubule attachments (via Aurora B/C error correction).
- **Terminalization:** at diakinesis, chiasmata appear to slide toward chromosome ends as SC dissolves and arms condense; the effective retention of distal arm cohesin until anaphase I is essential.
- **Cohesin release at anaphase I:** separase cleaves REC8 on arms, resolving chiasmata and allowing homologs to separate, while centromeric cohesin is protected by **shugoshin–PP2A**.
- **Consequence of failure:** achiasmate bivalents may missegregate at meiosis I, producing aneuploid gametes (e.g., a leading contributor to trisomy 21 of maternal origin when a single crossover is too near the centromere or too distal).

### Genetic Consequences of Crossing Over

**Recombination of alleles**

For two heterozygous loci in **coupling** (cis) phase, $AB/ab$, a crossover between them yields:

| Gamete type | Genotype | Origin |
| --- | --- | --- |
| Parental | $AB$ | No crossover between loci |
| Parental | $ab$ | No crossover between loci |
| Recombinant | $Ab$ | Crossover between loci |
| Recombinant | $aB$ | Crossover between loci |

**Recombination frequency (RF)**

$$RF = \frac{\text{number of recombinant gametes}}{\text{total gametes}}$$

By convention, $1\%$ RF $= 1$ **centimorgan (cM)** for small distances.

**Relationship with chiasma frequency**

Because a single crossover in a tetrad produces two recombinant and two parental chromatids, the maximum observable RF between two loci is $50\%$. The genetic distance in Morgans equals the mean number of crossovers per chromatid between two loci:

$$d \text{ (Morgans)} = \frac{\text{mean number of chiasmata}}{2}$$

**Mapping functions** correct for multiple crossovers that mask recombination:

- **Haldane** (no interference):

$$d = -\tfrac{1}{2}\ln(1 - 2r)$$

- **Kosambi** (accounts for interference):

$$d = \tfrac{1}{4}\ln\!\left(\frac{1 + 2r}{1 - 2r}\right)$$

Here $r$ is the observed recombination fraction and $d$ is map distance in Morgans.

**Worked Example: Two-point cross**

A testcross $AaBb \times aabb$ yields 1000 progeny: 420 $AaBb$, 430 $aabb$, 75 $Aabb$, 75 $aaBb$.

- Recombinants: $75 + 75 = 150$
- $RF = 150/1000 = 0.15 = 15\%$, so $A$ and $B$ are $15$ cM apart (approximately).
- Haldane correction: $d = -\tfrac{1}{2}\ln(1 - 0.30) = -\tfrac{1}{2}\ln(0.70) \approx 0.178$ M $= 17.8$ cM.

**Worked Example: Three-point cross and interference**

Cross $+/a\; +/b\; +/c$ testcross with observed classes (out of 1000): parental 700 (350 + 350), single crossover (region 1: 100; region 2: 160), double crossover 40 (assuming class definitions distinguish the middle gene).

- Region 1 RF: $(100 + 40)/1000 = 0.14$; Region 2 RF: $(160 + 40)/1000 = 0.20$
- Expected double crossovers (no interference): $0.14 \times 0.20 \times 1000 = 28$
- Observed double crossovers: $40$
- $C = 40/28 \approx 1.43$; $I = 1 - 1.43 = -0.43$ (negative interference in this constructed example, illustrating the computation; in most eukaryotes positive interference is observed).

### Cytological Detection of Crossing Over

| Method | What it shows |
| --- | --- |
| Giemsa staining of diplotene/diakinesis spreads | Chiasmata as X-shaped configurations |
| Immunofluorescence for SYCP3 + SYCP1 | Synapsis extent (unsynapsed axes vs. SC) |
| γH2AX staining | Persistent DSBs and unsynapsed chromatin |
| RAD51/DMC1 foci | Early recombination intermediates (peak in zygotene) |
| MLH1/MLH3 foci | Class I crossover sites (pachytene) |
| Electron microscopy (surface-spread) | Recombination nodules on SC |
| Sister-chromatid differential staining (BrdU) | Sister chromatid exchange in mitotic cells (contrast) |

### Diagram: Crossing Over Between Non-Sister Chromatids

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" font-family="Arial, Helvetica, sans-serif">
<title>Crossing Over Between Non-Sister Chromatids (svg_diagram)</title>
<rect x="0" y="0" width="760" height="380" fill="#ffffff" />
<text x="380" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#222">Crossing Over Between Non-Sister Chromatids (svg_diagram)</text>


<text x="150" y="60" font-size="13" font-weight="bold" text-anchor="middle" fill="#222">Tetrad before crossover</text>

<text x="30" y="98" font-size="11" fill="#333">Maternal</text>

<text x="30" y="118" font-size="11" fill="#333">sisters</text>

<text x="30" y="178" font-size="11" fill="#333">Paternal</text>

<text x="30" y="198" font-size="11" fill="#333">sisters</text>

<rect x="90" y="80" width="130" height="10" rx="4" fill="#c0392b" />
<rect x="90" y="96" width="130" height="10" rx="4" fill="#c0392b" />
<rect x="90" y="160" width="130" height="10" rx="4" fill="#2980b9" />
<rect x="90" y="176" width="130" height="10" rx="4" fill="#2980b9" />

<text x="105" y="76" font-size="11" fill="#222">A</text>

<text x="155" y="76" font-size="11" fill="#222">B</text>

<text x="205" y="76" font-size="11" fill="#222">C</text>

<text x="105" y="156" font-size="11" fill="#222">a</text>

<text x="155" y="156" font-size="11" fill="#222">b</text>

<text x="205" y="156" font-size="11" fill="#222">c</text>

<circle cx="90" cy="133" r="0" fill="none" />
<rect x="82" y="124" width="146" height="18" rx="6" fill="none" stroke="#999" stroke-dasharray="3,3" />
<text x="155" y="137" font-size="10" text-anchor="middle" fill="#666">SC and cohesin</text>

<line x1="260" y1="135" x2="330" y2="135" stroke="#333" stroke-width="2" />
<polygon points="330,129 344,135 330,141" fill="#333" />
<text x="300" y="120" font-size="11" text-anchor="middle" fill="#333">Crossover</text>
<text x="300" y="155" font-size="10" text-anchor="middle" fill="#333">(between B and C)</text>


<text x="560" y="60" font-size="13" font-weight="bold" text-anchor="middle" fill="#222">Tetrad after crossover</text>


<rect x="440" y="80" width="130" height="10" rx="4" fill="#c0392b" />

<rect x="440" y="96" width="60" height="10" rx="4" fill="#c0392b" />
<rect x="500" y="96" width="70" height="10" rx="4" fill="#2980b9" />

<rect x="440" y="160" width="60" height="10" rx="4" fill="#2980b9" />
<rect x="500" y="160" width="70" height="10" rx="4" fill="#c0392b" />

<rect x="440" y="176" width="130" height="10" rx="4" fill="#2980b9" />

<line x1="500" y1="106" x2="500" y2="160" stroke="#555" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="500" y="128" font-size="10" fill="#555" transform="translate(12,10)">Chiasma</text>

<text x="450" y="76" font-size="11" fill="#222">A</text>

<text x="500" y="76" font-size="11" fill="#222">B</text>

<text x="550" y="76" font-size="11" fill="#222">C</text>



<text x="590" y="90" font-size="10" fill="#333">ABC (parental)</text>

<text x="590" y="106" font-size="10" fill="#333">ABc (recombinant)</text>

<text x="590" y="170" font-size="10" fill="#333">abC (recombinant)</text>

<text x="590" y="186" font-size="10" fill="#333">abc (parental)</text>


<line x1="30" y1="260" x2="730" y2="260" stroke="#ddd" />
<rect x="50" y="280" width="24" height="10" rx="4" fill="#c0392b" />
<text x="82" y="289" font-size="11" fill="#333">Maternal DNA</text>
<rect x="200" y="280" width="24" height="10" rx="4" fill="#2980b9" />
<text x="232" y="289" font-size="11" fill="#333">Paternal DNA</text>
<text x="380" y="289" font-size="11" fill="#333">Only two of four chromatids are recombinant per crossover;</text>
<text x="380" y="305" font-size="11" fill="#333">sister chromatids of each homolog remain joined by cohesin.</text>
<text x="50" y="340" font-size="10" fill="#666">Schematic only: allele letters denote three linked loci; real crossovers involve DNA strand exchange at the molecular level.</text>
</svg>

### Synapsis and Recombination in Sex Chromosomes

- **Pseudoautosomal region (PAR):** human X and Y share PAR1 (~2.7 Mb, at the tips of the short arms) and PAR2 (~0.33 Mb, tips of the long arms). PAR1 has an obligate crossover in male meiosis, leading to an extremely high recombination rate there (roughly 50% RF across PAR1).
- **Non-homologous regions of X and Y** remain unsynapsed, get coated by γH2AX and ATR, and undergo **MSCI**, forming the **XY body (sex body)**.
- **Failure of PAR pairing** leads to meiotic arrest (pachytene checkpoint) in males, a cause of spermatogenic failure.
- In ZW systems (birds), the equivalent recombination-suppressed regions vary; details differ by taxon [Unverified for less-studied species].

### Species Variations

| Organism | Recombination-dependent synapsis? | DSB hotspot determinant | Notes |
| --- | --- | --- | --- |
| *S. cerevisiae* | Yes | Promoters/open chromatin | Extensive genetic tools; ZMM pathway defined here |
| *C. elegans* | No (pairing centers drive synapsis) | Not PRDM9; regulated | One obligate CO per chromosome; strong interference |
| *Drosophila* female | No | Not fully defined | No crossing over in males (achiasmate meiosis) |
| Mouse/human | Yes | PRDM9 | Sex differences in crossover rate |
| *Arabidopsis* | Yes | Open chromatin, gene-associated | HEI10 dosage tunes crossover number |
| *S. pombe* | No SC; linear elements | Regulated by Rec12 (SPO11) | Lacks a canonical SC, but still recombines |

### Sex Differences and Age Effects in Mammals

- Human female meiosis exhibits a higher genome-wide crossover count than male meiosis (roughly 1.5-fold), while males show more recombination near telomeres [Unverified for exact ratios; estimates vary by study].
- Oocyte prophase I occurs during fetal development, and homologs remain held together by chiasmata and cohesin for years. **Maternal age effect:** cohesin loss, reduced crossover number, or suboptimal crossover placement increase susceptibility to nondisjunction.

### Consequences of Defects

**Key Points**

- **SPO11 loss:** no DSBs → no recombination; synapsis is abnormal; mouse spermatocytes arrest at zygotene–pachytene.
- **DMC1 loss:** unresolved DSBs, impaired interhomolog repair → arrest and infertility.
- **SYCP1 loss:** no SC formation; chromosome pairing fails to be stabilized.
- **MSH4/MSH5, MLH1/MLH3 loss:** reduced or absent crossovers, achiasmate bivalents, meiotic arrest and infertility (in mouse); human variants in these genes are associated with infertility and premature ovarian insufficiency [Inference regarding causal strength; associations vary].
- **PRDM9 variation:** alters hotspot usage; certain allele combinations in mouse hybrids cause hybrid sterility (*Prdm9* is the *Hst1* locus).
- **Aneuploidy:** crossovers too few, too close to the centromere, or too distal to it predispose to nondisjunction.

### Pseudocode: Simulating Crossover Placement With Interference

```python
import numpy as np

def place_crossovers(length_cM=100.0, mean_chiasmata=1.5, nu=8.0, seed=None):
    """
    Gamma renewal model of crossover interference on one bivalent.
    Inter-crossover distances follow a Gamma(shape=nu, scale=1/(2*nu*rate)) distribution
    scaled so the mean crossover count per bivalent approximates mean_chiasmata.
    nu = 1 recovers a Poisson process (no interference); larger nu = stronger interference.
    Behavior is a teaching model; parameters are illustrative, not fitted to any organism.
    """
    rng = np.random.default_rng(seed)
    total_length = length_cM / 50.0        # ~50 cM per crossover on the bivalent scale
    mean_spacing = total_length / mean_chiasmata
    positions = []
    x = rng.uniform(0, mean_spacing)        # stationary-ish random start
    while x < total_length:
        positions.append(x)
        x += rng.gamma(shape=nu, scale=mean_spacing / nu)
    return [p * 50.0 for p in positions]    # back to cM units

if __name__ == "__main__":
    for i in range(3):
        cos = place_crossovers(seed=i)
        print(f"Bivalent {i+1}: {len(cos)} crossover(s) at (cM) {[round(c, 1) for c in cos]}")
```

**Output**

Example output (exact values depend on the random number generator and library version):



```
Bivalent 1: 2 crossover(s) at (cM) [12.3, 58.9]
Bivalent 2: 1 crossover(s) at (cM) [41.7]
Bivalent 3: 2 crossover(s) at (cM) [25.4, 71.2]
```

### Common Misconceptions

- **"Crossing over happens between sister chromatids."** In meiosis, interhomolog exchange (between non-sister chromatids) is the productive event; sister exchanges occur too but are genetically silent because sisters are identical (apart from spontaneous mutations).
- **"Every DSB becomes a crossover."** Only about 10% or fewer mature as crossovers; the rest are non-crossover or sister-repair events.
- **"Synapsis and crossing over are the same thing."** Synapsis is the SC-mediated alignment; crossing over is a DNA exchange event. They are coupled but mechanistically distinct and can be separated genetically in some species.
- **"Crossing over occurs at diplotene."** Crossovers are made and resolved during pachytene; **chiasmata become visible** at diplotene when the SC disassembles.
- **"Chiasmata are the crossovers."** Chiasmata are cytological structures; the molecular crossover is a DNA joint molecule resolved product. A chiasma additionally requires distal sister cohesion.
- **"Recombination frequency can exceed 50%."** Between two loci on the same chromosome, the observed RF is capped at 50% because multiple exchanges cannot raise recombinant fraction above that level.

**Conclusion**

Synapsis and crossing over are integrated processes that (1) ensure faithful homolog segregation by converting DNA exchanges into physical linkages (chiasmata), and (2) reshuffle parental alleles, generating heritable diversity. The SC scaffold and the ZMM-driven class I pathway coordinate crossover number, spacing, and placement, while regulated DSB formation, interhomolog bias, and repair pathway choice determine the CO versus NCO outcome. Deviations in any step can produce infertility, aneuploidy, or (through altered hotspot usage) reproductive isolation. Details of protein composition, timing, and regulatory circuits vary among species [Unverified for taxa outside the well-studied model organisms].

**Next Steps**

- Work through three-point testcross mapping problems, including interference and coefficient of coincidence calculations.
- Study the molecular biochemistry of RAD51 vs. DMC1 filaments and interhomolog bias.
- Examine PRDM9 evolution, hotspot erosion, and hybrid sterility.
- Compare SC architecture and protein sequence divergence across kingdoms.
- Explore meiotic checkpoints (pachytene checkpoint, ATM/ATR signaling) and their role in eliminating defective meiocytes.

**Related Topics**

- Meiosis I and Meiosis II
- Homologous Recombination and DNA Double-Strand Break Repair
- Genetic Linkage and Gene Mapping
- Chromosomal Nondisjunction and Aneuploidy
- Meiotic Sex Chromosome Inactivation
- Cohesin, Shugoshin, and Kinetochore Regulation
- Gene Conversion and Biased Repair
- Recombination Hotspots and PRDM9
- Hybrid Sterility and Speciation Genetics
- Sister Chromatid Exchange in Mitotic Cells