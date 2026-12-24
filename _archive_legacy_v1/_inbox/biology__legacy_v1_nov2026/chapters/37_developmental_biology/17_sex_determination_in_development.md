## Sex Determination in Development


### Scope and Definitions

**Sex determination** is the initial developmental decision that commits a bipotential embryonic primordium (typically the gonad) to one of two alternative fates, testis or ovary in vertebrates, or the equivalent male or female program in other organisms. **Sex differentiation** is the downstream cascade of hormonal, morphological, and behavioral events that follows from that decision. Behavior can vary among species, strains, and individuals, and the timings below are approximate.

| Level of "sex" | Defined by | Typical determinants |
| --- | --- | --- |
| Chromosomal (genetic) sex | Sex chromosome constitution, or autosomal or environmental trigger | XX/XY, ZZ/ZW, X:A ratio, haplodiploidy |
| Gonadal sex | Whether the gonad differentiates as testis or ovary | SRY→SOX9 (mammals), DMRT1 (birds), temperature (many reptiles) |
| Hormonal sex | Gonadal secretions during a critical window | Testosterone, DHT, AMH, estrogens |
| Phenotypic sex | Internal and external genitalia, secondary sexual traits | Ducts, urogenital sinus, genital tubercle, hormone receptors |

Gender identity is a separate topic and is not covered here.

**Key Points**

- Sex determination is a developmental switch that acts on a bipotential tissue.
- The upstream trigger (the "top" of the cascade) differs widely among lineages, while downstream effectors, especially DM-domain transcription factors, are strongly conserved.
- Gonadal sex is actively maintained throughout life in mammals and is not fixed once at fertilization.

### Diversity of Sex-Determining Systems

| System | Examples | Principal trigger |
| --- | --- | --- |
| XX/XY (male heterogametic), Y-dominant | Most mammals, medaka | *SRY* (mammals); *dmy/dmrt1bY* (medaka *Oryzias latipes*) |
| XX/X0 | *C. elegans* (XX hermaphrodite, XO male), some insects, some rodents | X chromosome dose |
| X:A ratio | *Drosophila melanogaster*, *C. elegans* | X chromosome number relative to autosome sets |
| ZZ/ZW (female heterogametic) | Birds, *Xenopus laevis*, Lepidoptera, many snakes | *DMRT1* dosage (birds); *DM-W* (*X. laevis*); W-linked piRNA *Fem* (silkworm) |
| Haplodiploidy | Hymenoptera (bees, ants, wasps) | Fertilization status and heterozygosity at *csd* (honeybee) |
| Temperature-dependent (TSD) | Many turtles, crocodilians, some lizards and fish | Incubation temperature during a thermosensitive period |
| Social or behavioral | Clownfish (protandry), bluehead wrasse (protogyny) | Social hierarchy cues |
| Hybrid genetic plus environmental | Bearded dragon *Pogona vitticeps* | ZZ/ZW genotype that can be overridden by high temperature |
| Polygenic or labile | Some fish, including some domesticated zebrafish strains | Multiple loci plus environment |

**Conserved design principles**

1. A **bipotential primordium** that can follow either of two fates.
2. A **trigger** that is genetic, environmental, or social.
3. A **threshold or positive feedback** that locks in the decision.
4. **Mutual antagonism** between male and female pathways.
5. **Active maintenance** of the chosen fate.
6. Frequent involvement of **DM-domain genes** (*doublesex*, *mab-3*, *DMRT1*) and TGF-β family members (*AMH* and its receptor).

### Evolutionary Framework

The "bottom-up" hypothesis (Wilkins) proposes that sex-determining cascades evolve by recruiting new regulators at the top while retaining downstream effectors. This explains why the DM-domain family functions in flies (*dsx*), nematodes (*mab-3*, *dmd-3*), fish, birds, and mammals (*DMRT1*), while the upstream signals (*Sxl*, *xol-1*, *SRY*, temperature) are unrelated.

**Sex chromosome evolution** typically proceeds as follows:

1. An autosome pair acquires a sex-determining allele.
2. Recombination is suppressed around that locus, often through inversions.
3. The non-recombining chromosome (Y or W) accumulates repeats and loses genes, a process called degeneration.
4. Dosage compensation evolves on the X or Z in some lineages.
5. Sex chromosomes may turn over, with new sex-determining genes replacing old ones, as in many fish and frogs.

Mammalian *SRY* is derived from *SOX3*, an X-linked gene, after the X and Y began diverging in the therian lineage. The human Y chromosome retains only on the order of 60–70 protein-coding genes (the count varies with annotation). Pseudoautosomal regions (PAR1, PAR2) still recombine with the X.

### Mammalian Sex Determination

#### Formation of the Bipotential Gonad

The genital ridge arises from coelomic epithelium overlying the mesonephros (mouse ~E10.0). Genes required for ridge formation and bipotentiality include:

- **WT1** (including the +KTS isoform)
- **NR5A1** (SF1)
- **LHX9**, **EMX2**, **SIX1/SIX4**
- **GATA4** with its cofactor **ZFPM2** (FOG2)
- **CBX2** (a polycomb component)

Loss of these genes prevents gonad formation or causes gonadal dysgenesis. The XX and XY gonads are initially morphologically indistinguishable. Primordial germ cells migrate into the ridge, and supporting-cell precursors (pre-Sertoli or pre-granulosa) form from the coelomic epithelium.

#### SRY: The Mammalian Y-Linked Switch

- *SRY* (sex-determining region Y) lies on the short arm of the Y chromosome (Yp11.3 in humans).
- It encodes an HMG-box DNA-binding protein that binds the minor groove and bends DNA.
- In mouse, *Sry* is expressed transiently in pre-Sertoli cells, roughly E10.5–E12.5, peaking near E11.5.
- **Sufficiency:** XX mouse embryos carrying an *Sry* transgene develop testes.
- **Necessity:** Human 46,XY individuals with loss-of-function *SRY* variants often have gonadal dysgenesis (Swyer syndrome).

Regulators of *Sry* expression include NR5A1, WT1(+KTS), GATA4/ZFPM2, SIX1/SIX4, the MAP3K4–GADD45G–p38 MAPK pathway, CBX2, and the histone demethylase JMJD1A (KDM3A).

**Threshold timing:** *Sry* must reach sufficient levels within a critical window to recruit enough Sertoli precursors. Delayed or low *Sry* expression, as on some mouse strain backgrounds carrying particular Y chromosomes, can produce XY ovotestes or XY females. Because SRY acts only transiently, its job is to ignite a self-sustaining network.

#### The SOX9 Network

SRY, together with SF1 (NR5A1), binds the *Sox9* testis-specific enhancer core (TESCO, roughly 13 kb upstream in mouse) and other regulatory elements. A distal enhancer (Enh13, more than 500 kb upstream in mouse) is also required, because its deletion causes XY sex reversal in mouse.

Once *SOX9* is up-regulated:

- SOX9 maintains its own expression, with SF1 and other cofactors, by positive autoregulation.
- Feed-forward signals support Sertoli identity. These include **FGF9/FGFR2** and **prostaglandin D2** (via PTGDS).
- SOX9 induces **AMH**, SOX8, **DMRT1**, and other Sertoli differentiation genes.
- The pathway suppresses the ovarian **WNT4/RSPO1/β-catenin** program.

**Sufficiency and necessity of SOX9:** Conditional *Sox9* deletion in XY gonads causes male-to-female reversal. Ectopic *Sox9* expression in XX gonads causes testis formation. *SOX9* duplications in humans are linked to 46,XX testicular DSD, whereas *SOX9* mutations cause campomelic dysplasia, often with 46,XY sex reversal.

#### Testis Morphogenesis

Sertoli cells aggregate around germ cells to form testis cords. Further events include:

- Proliferation of the coelomic epithelium.
- Endothelial and other cell migration from the mesonephros, which builds testis-specific vasculature.
- Fetal Leydig cell differentiation, supported by Sertoli-derived signals such as **Desert hedgehog (DHH)** and Notch pathway components.
- Formation of peritubular myoid cells and the tunica albuginea.

Fetal germ cells are held in a non-meiotic state in the testis. Germ-cell sexual fate is determined by the gonadal environment. Retinoic acid is degraded by **CYP26B1** in the testis, and NANOS2 helps prevent meiotic entry.

#### The Ovarian Pathway

The ovary is not simply a "default" lacking active signals. Pro-ovarian pathways include:

- **RSPO1** and **WNT4**, which stabilize β-catenin (CTNNB1).
- **FOXL2** and follistatin (FST).
- RUNX1 and related factors.

Without SRY, supporting cells differentiate into pre-granulosa cells. Retinoic acid, with STRA8, promotes meiotic entry of oogonia in the fetal ovary (mouse ~E13.5). Primordial follicles assemble later (around birth in mouse; second trimester in human).

An important feature is that **estrogen is not required for initial mammalian ovarian determination**, as aromatase-deficient mouse models show. Estrogen is required for later ovarian function and maintenance of secondary sexual characteristics.

#### Antagonism and Lifelong Maintenance

The testis and ovary pathways repress each other: SOX9/FGF9 versus WNT4/RSPO1/β-catenin. Mouse genetic studies show that fate remains plastic after birth:

- Deleting *Foxl2* in the adult mouse ovary leads to transdifferentiation of granulosa cells toward Sertoli-like cells with *Sox9* up-regulation.
- Deleting *Dmrt1* in postnatal Sertoli cells causes reprogramming toward granulosa-like cells with *Foxl2* up-regulation.

**Example:** The **Four Core Genotypes** mouse model separates gonadal sex from sex chromosome complement. The Y chromosome is engineered to lack *Sry*, and an *Sry* transgene is placed on an autosome. This yields XX and XY mice that each can develop either testes or ovaries, which allows researchers to test whether a trait arises from gonadal hormones or from chromosome dosage (for example, X-escape genes such as *Kdm6a* and *Kdm5c*).

#### The Jost Paradigm: Hormonal Differentiation

Classic embryological experiments (Jost) showed that fetal gonadectomy produces a female internal and external phenotype in either chromosomal sex. This established that the testis must actively secrete factors to masculinize the embryo.

```mermaid
flowchart LR
    T["Fetal testis"] --> S["Sertoli cells"]
    T --> L["Leydig cells"]
    S --> A["AMH"]
    A --> M["Mullerian duct regression"]
    L --> TT["Testosterone"]
    L --> I["INSL3"]
    TT --> W["Wolffian duct: epididymis, vas deferens, seminal vesicle"]
    TT --> D["DHT via SRD5A2"]
    D --> E["Prostate, penis, scrotum"]
    I --> DS["Testicular descent"]
```

- **AMH** (a TGF-β family hormone) acts through **AMHR2** on Müllerian duct mesenchyme and causes duct regression. Without AMH, Müllerian derivatives (oviduct, uterus, upper vagina) persist.
- **Testosterone** acts through the **androgen receptor** (X-linked *AR*) and stabilizes Wolffian duct derivatives.
- **Dihydrotestosterone (DHT)**, produced by **5α-reductase type 2** (*SRD5A2*), drives virilization of the urogenital sinus and external genitalia. An alternative "backdoor" pathway of DHT synthesis also contributes in some contexts.
- **INSL3** from Leydig cells contributes to testicular descent.
- A **masculinization programming window** (defined in rodents, with an approximate human counterpart) is the period when androgen exposure determines male reproductive tract development.

#### Illustration of the Core Mammalian Network

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="100%" role="img" aria-label="Mammalian gonadal sex determination network">
<title>Mammalian Gonadal Sex Determination Network (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">Mammalian Gonadal Sex Determination Network (svg_diagram)</text>
<rect x="240" y="40" width="280" height="55" rx="8" fill="#e8e8e8" stroke="#333" />
<text x="380" y="62" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Bipotential gonad</text>
<text x="380" y="80" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">SF1 · WT1 · GATA4 · LHX9 · EMX2</text>
<rect x="40" y="130" width="230" height="45" rx="8" fill="#cfe3f7" stroke="#333" />
<text x="155" y="157" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">XY: SRY expressed (mouse E10.5–E12.5)</text>
<rect x="490" y="130" width="230" height="45" rx="8" fill="#f7d6e3" stroke="#333" />
<text x="605" y="157" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">XX: SRY absent</text>
<rect x="40" y="205" width="230" height="60" rx="8" fill="#cfe3f7" stroke="#333" />
<text x="155" y="230" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">SOX9 up (TESCO, Enh13)</text>
<text x="155" y="249" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">FGF9 / PGD2 feed-forward</text>
<rect x="490" y="205" width="230" height="60" rx="8" fill="#f7d6e3" stroke="#333" />
<text x="605" y="230" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">RSPO1 / WNT4 → β-catenin</text>
<text x="605" y="249" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">FOXL2, follistatin</text>
<rect x="40" y="295" width="230" height="45" rx="8" fill="#cfe3f7" stroke="#333" />
<text x="155" y="322" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Sertoli cells: AMH, DHH</text>
<rect x="490" y="295" width="230" height="45" rx="8" fill="#f7d6e3" stroke="#333" />
<text x="605" y="322" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Granulosa cells</text>
<rect x="40" y="365" width="230" height="45" rx="8" fill="#a9cdf0" stroke="#333" />
<text x="155" y="392" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Testis: Leydig cells → testosterone</text>
<rect x="490" y="365" width="230" height="45" rx="8" fill="#f0b3cc" stroke="#333" />
<text x="605" y="392" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Ovary: Müllerian ducts persist</text>
<line x1="300" y1="95" x2="170" y2="130" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="460" y1="95" x2="590" y2="130" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="155" y1="175" x2="155" y2="205" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="605" y1="175" x2="605" y2="205" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="155" y1="265" x2="155" y2="295" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="605" y1="265" x2="605" y2="295" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="155" y1="340" x2="155" y2="365" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="605" y1="340" x2="605" y2="365" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="275" y1="240" x2="485" y2="240" stroke="#a00" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="380" y="230" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">mutual antagonism</text>
</svg>

#### Developmental Timeline (Approximate)

Human timings differ between sources and between gestational and post-conception age conventions.

| Event | Mouse | Human (approx. weeks) |
| --- | --- | --- |
| Genital ridge formation | ~E10.0 | ~5 |
| SRY/Sry expression | E10.5–E12.5 | ~6–7 |
| Testis cords visible | ~E12.5 | ~7–8 |
| AMH expression begins | ~E12.5 | ~8 |
| Fetal Leydig testosterone | ~E12.5–E13.5 | ~8–9 |
| Müllerian duct regression | ~E13.5–E14.5 | ~8–10 |
| Meiotic entry in fetal ovary | ~E13.5 | ~11–12 |
| External genital virilization | late gestation (rodent window E15.5–E18.5) | ~9–14 |
| Primordial follicle assembly | ~birth to P4 | ~18–20 |

#### Exceptions Among Mammals

- **Monotremes** (platypus) have multiple sex chromosomes (10 in the platypus) and lack *SRY*. A Y-linked *AMH* copy (*AMHY*) is a candidate determinant. Reports of the male-determining function are not fully established, so treat this as [Inference].
- **Some rodents** (the spiny rat *Tokudaia osimensis*; mole voles of the genus *Ellobius*) have lost the Y chromosome and *Sry*. Reports for *Tokudaia* indicate a duplication in an enhancer region near *Sox9* substituting for *Sry*.
- Marsupials use *SRY* but have different gonad–hormone relationships (the scrotum and mammary glands develop before the gonad's hormonal influence is complete).

### Sex Chromosome Dosage in Mammals

In XX cells, one X is silenced by the long non-coding RNA **XIST**, which equalizes X-linked gene dosage with XY cells. Some genes escape inactivation. In humans, the Y chromosome dominates gonadal sex: **47,XXY (Klinefelter)** individuals develop testes, while **45,X (Turner)** individuals typically develop streak gonads, which indicates that two X chromosomes (or an X and a Y) are needed for normal gonadal maintenance in humans.

### Drosophila: The X:A Ratio and Splicing Cascade

In *Drosophila melanogaster*, sex is determined **cell-autonomously** by the ratio of X chromosomes to autosome sets (X:A). The Y chromosome does not determine sex but is required for male fertility.

- **X:A ≈ 1.0** → female. **X:A ≈ 0.5** → male. **X:A ≈ 0.67** → intersex. Ratios above 1 give "metafemales"; below 0.5, "metamales".
- **Numerator elements** on the X (e.g., *sisterless-A*, *sisterless-B/scute*, *runt*) activate the **early promoter (Sxl-Pe)** of *Sex-lethal* (*Sxl*). Autosomal denominator elements (e.g., *deadpan*) oppose this.
- Early Sxl protein promotes female-specific splicing of *Sxl* transcripts from the maintenance promoter, creating an **autoregulatory loop**.
- Sxl promotes female splicing of *transformer* (*tra*) and blocks translation of **msl-2**, which prevents male dosage compensation in females.
- **Tra** with **Tra2** directs female splicing of *doublesex* (*dsx*) and *fruitless* (*fru*).
- **DSX-F** and **DSX-M** are DM-domain transcription factors that activate female or male differentiation programs, such as yolk protein genes in females. **FRU-M** shapes male courtship behavior circuits.

```mermaid
flowchart TD
    A["X:A ratio"] --> B{"X:A about 1.0 or higher?"}
    B -- "Yes (XX)" --> C["Sxl-Pe activated"]
    B -- "No (XY)" --> D["Sxl-Pe silent"]
    C --> E["Sxl protein: autoregulatory female splicing"]
    E --> F["tra spliced to functional Tra"]
    E --> G["msl-2 translation repressed"]
    F --> H["Tra + Tra2 direct female dsx and fru splicing"]
    H --> I["DSX-F: female differentiation"]
    D --> J["Default tra splicing: nonfunctional"]
    J --> K["Default dsx and fru splicing: DSX-M, FRU-M"]
    K --> L["Male differentiation"]
    G --> M["No MSL dosage compensation in females"]
```

**Example**

```python
from fractions import Fraction

def sex_call(x, a):
    ratio = Fraction(x, a)
    if ratio > 1:
        return "metafemale"
    if ratio == 1:
        return "female"
    if ratio > Fraction(1, 2):
        return "intersex"
    if ratio == Fraction(1, 2):
        return "male"
    return "metamale"

cases = [("XX;AA", 2, 2), ("XY;AA", 1, 2), ("XXX;AA", 3, 2),
         ("XX;AAA", 2, 3), ("XXX;AAA", 3, 3), ("X;AAA", 1, 3),
         ("XX;AAAA", 2, 4)]

for label, x, a in cases:
    print(f"{label:<8} X:A = {x}/{a} = {x/a:.2f} -> {sex_call(x, a)}")
```

**Output**



```
XX;AA    X:A = 2/2 = 1.00 -> female
XY;AA    X:A = 1/2 = 0.50 -> male
XXX;AA   X:A = 3/2 = 1.50 -> metafemale
XX;AAA   X:A = 2/3 = 0.67 -> intersex
XXX;AAA  X:A = 3/3 = 1.00 -> female
X;AAA    X:A = 1/3 = 0.33 -> metamale
XX;AAAA  X:A = 2/4 = 0.50 -> male
```

The code is a simplified classifier of Bridges' classical ratio categories. Real thresholds are smooth, genotype-dependent, and not strictly discrete.

### Caenorhabditis elegans

*C. elegans* has two sexes: **XX hermaphrodite** (produces sperm then oocytes) and **XO male**. The X:A signal acts through a chain of regulators:

1. **X-signal elements** (e.g., SEX-1, FOX-1) repress transcription of the male-specific gene ***xol-1*** (XO-lethal) in XX animals. Autosomal signal elements oppose them.
2. In XX animals, low XOL-1 allows the **SDC proteins** (SDC-1/2/3) to act. They repress ***her-1*** and also trigger dosage compensation (X chromosome gene expression is halved by a condensin-containing complex).
3. Without HER-1, the transmembrane receptor **TRA-2A** inhibits the **FEM-1/-2/-3** complex.
4. The Gli-like transcription factor **TRA-1** remains stable and promotes hermaphrodite development.
5. In XO animals, XOL-1 is active, SDC activity is reduced, and **HER-1** is expressed. HER-1 binds TRA-2A, FEM proteins become active, and TRA-1 is degraded through a CUL-2 ubiquitin ligase pathway, producing male development.

```mermaid
flowchart TD
    A["X:A signal"] --> B{"High X dose (XX)?"}
    B -- "XX" --> C["XSEs repress xol-1"]
    B -- "XO" --> D["xol-1 active"]
    C --> E["SDC-1/2/3 active: her-1 repressed; dosage compensation"]
    E --> F["TRA-2A active; inhibits FEM-1/2/3"]
    F --> G["TRA-1 stable (GLI-like)"]
    G --> H["Hermaphrodite development"]
    D --> I["SDC inhibited; her-1 expressed"]
    I --> J["HER-1 binds TRA-2A; FEM-1/2/3 active"]
    J --> K["TRA-1 degraded"]
    K --> L["Male development"]
```

Downstream DM-domain genes (*mab-3*, *dmd-3*) are involved in male-specific differentiation. The germline sperm/oocyte switch uses related genes (*fog-1*, *fog-3*, and the *fem* genes).

### Birds

Birds are ZZ male / ZW female. The Z-linked gene **DMRT1** is the leading candidate for the sex-determining signal and acts by dosage: two copies in ZZ embryos promote testis development, and one copy in ZW embryos is insufficient. Knockdown or loss-of-function of *DMRT1* in ZZ chicken embryos causes gonadal feminization. A W-linked gene has not been conclusively established as the female determinant, so the "dosage" model remains the best-supported view.

- Female birds typically develop one functional (left) ovary, and the right gonad regresses.
- Avian somatic cells show strong **cell-autonomous sex identity** (gynandromorph birds have male and female halves), so hormonal signals alone do not override all sex differences.
- Embryonic estrogen treatment (through aromatase, CYP19A1) can feminize the gonad of ZZ embryos, and aromatase inhibition can masculinize ZW gonads.

### Fish and Amphibians

Fish show frequent turnover of sex-determining genes. Examples include:

- **medaka**: *dmy/dmrt1bY*, a duplicated copy of *dmrt1* on the Y.
- ***Oryzias luzonensis***: a Y-linked *gsdf*.
- **rainbow trout**: *sdY* (derived from an immune-related gene, *irf9*).
- **Nile tilapia and pejerrey**: Y-linked *amh* duplicates (*amhy*).
- **fugu** (*Takifugu rubripes*): a variant of *amhr2*.
- **zebrafish**: wild strains are ZZ/ZW, but many domesticated lab strains lost the sex chromosome and show polygenic and environmental influence (for example, germ-cell number can influence gonadal fate).

In amphibians, *Xenopus laevis* uses a W-linked gene, **DM-W** (a *dmrt1* paralog), as the female determinant. Environmental factors such as estrogenic compounds can influence gonadal differentiation in some fish and amphibians under laboratory conditions, though field-level effects are debated.

**Sequential hermaphroditism:** In clownfish (protandrous), the largest individual becomes female and the next largest becomes the breeding male. In bluehead wrasse (protogynous), the loss of a dominant male can trigger a female-to-male change. These processes involve neuroendocrine and gonadal remodeling, and mechanistic details are still active research.

### Reptiles and Temperature-Dependent Sex Determination

In **TSD**, incubation temperature during a **thermosensitive period** (often the middle third of development) sets gonadal fate.

| Pattern | Description | Examples |
| --- | --- | --- |
| Ia | Males at low temperature, females at high | Many turtles |
| Ib | Females at low temperature, males at high | Some lizards, tuatara |
| II | Females at both extremes, males at intermediate | Alligators, some turtles (e.g., snapping turtles) |

The **pivotal temperature** gives a 1:1 sex ratio, and the **transitional range of temperatures (TRT)** is the zone where both sexes appear.

**Molecular findings (best studied in the red-eared slider *Trachemys scripta*):**

- High temperature up-regulates **aromatase (CYP19A1)** and promotes female development.
- Low temperature up-regulates **DMRT1** and **SOX9** and promotes male development.
- The histone demethylase **KDM6B** removes the repressive H3K27me3 mark at the *Dmrt1* promoter at male-producing temperatures. A pSTAT3-dependent mechanism represses *Kdm6b* at female-promoting temperature.
- Calcium and redox signaling and cold-inducible RNA-binding protein (CIRBP) are further proposed thermosensors. The full upstream temperature-sensing mechanism is still under investigation [Inference].

In the bearded dragon *Pogona vitticeps* (ZZ/ZW), high incubation temperatures can sex-reverse ZZ genetic males into phenotypic females. Climate warming has been reported to skew sea-turtle sex ratios toward females at some nesting sites, but magnitude varies by population and beach.

**Example (illustrative logistic reaction norm)**

$$P(\text{female}\mid T)=\frac{1}{1+e^{-k(T-T_{piv})}}$$

```python
import math

def p_female(temp_c, t_pivotal=29.0, k=2.0):
    return 1.0 / (1.0 + math.exp(-k * (temp_c - t_pivotal)))

for t in (26, 28, 29, 30, 32):
    print(f"{t} C -> P(female) = {p_female(t):.3f}")
```

**Output**



```
26 C -> P(female) = 0.002
28 C -> P(female) = 0.119
29 C -> P(female) = 0.500
30 C -> P(female) = 0.881
32 C -> P(female) = 0.998
```

The parameters $T_{piv}$ and $k$ here are arbitrary values for illustration and are not measured species data. This models a Pattern Ia-like monotonic relationship.

### Haplodiploidy and Other Insect Systems

**Hymenoptera (haplodiploidy):** Fertilized eggs (diploid) develop as females. Unfertilized eggs (haploid) develop as males.

- In the **honeybee**, the **complementary sex determiner (csd)** gene acts as a primary signal. Heterozygosity at *csd* gives females. Hemizygous (haploid) or homozygous individuals develop as males, and homozygous diploid males are typically eliminated by workers or are sterile. *csd* acts upstream of *feminizer* (*fem*), which regulates *dsx* splicing.
- With $k$ equally frequent *csd* alleles, the fraction of fertilized eggs that are homozygous (diploid males) is approximately $1/k$, so inbred populations with few alleles have higher brood loss.

| Number of *csd* alleles ($k$) | Approx. diploid male fraction ($1/k$) |
| --- | --- |
| 5 | 20% |
| 10 | 10% |
| 20 | 5% |

- In *Nasonia* wasps, a maternally imprinted mechanism acting through *transformer* has been described, an example of a different upstream trigger converging on conserved downstream genes.

**Other insects:**

- Silkworm (*Bombyx mori*): a W-linked piRNA (*Fem*) represses *Masc* and promotes female splicing of *dsx*.
- Housefly (*Musca domestica*): a male-determining factor (*Mdmd*) or a dominant *Tra* variant (*F^D*) in different strains.
- *Aedes aegypti*: the Y-linked-like *Nix* gene in the M locus is male-determining. In *Anopheles*, *Yob* has an analogous role.

The conserved bottom of the pathway is *doublesex* in nearly all insects studied.

### Sex Determination in Plants (Brief)

Most plants are hermaphroditic, but dioecious species have genetic systems that are often independently evolved: XY in *Silene latifolia*, kiwifruit (*Shy Girl* and *Friendly Boy* genes), and asparagus (*SOFF*, *TDF1*); persimmon uses *OGI*/*MeGI*. The liverwort *Marchantia* has U/V sex chromosomes, in which sex is determined in the haploid gametophyte.

### Clinical Correlates in Humans

The 2006 consensus statement introduced the term **disorders (differences) of sex development (DSD)** for congenital conditions in which chromosomal, gonadal, or anatomical sex is atypical. Current clinical practice emphasizes patient-centered, multidisciplinary care. The table summarizes mechanisms only and is not medical advice.

| Gene / condition | Typical karyotype | Mechanism and presentation |
| --- | --- | --- |
| *SRY* loss-of-function (Swyer syndrome) | 46,XY | Gonadal dysgenesis, female phenotype |
| *SRY* translocation to X | 46,XX | Testicular development despite XX chromosomes (46,XX testicular DSD) |
| *SOX9* mutation (campomelic dysplasia) | 46,XY | Skeletal dysplasia with frequent XY sex reversal |
| *SOX9* duplication or regulatory rearrangement | 46,XX | XX testicular or ovotesticular DSD |
| *NR5A1* (SF1) variants | 46,XY (also 46,XX) | Gonadal dysgenesis, variable adrenal and ovarian insufficiency |
| *WT1* (Denys-Drash, Frasier) | 46,XY | Nephropathy with gonadal dysgenesis |
| *DHH* | 46,XY | Gonadal dysgenesis, sometimes with neuropathy |
| *MAP3K1* variants | 46,XY | Gonadal dysgenesis (altered MAPK signaling) |
| *NR0B1* (DAX1) duplication | 46,XY | Dosage-sensitive sex reversal; *NR0B1* loss causes adrenal hypoplasia congenita |
| *RSPO1* loss-of-function | 46,XX | Testicular tissue, palmoplantar keratoderma |
| *WNT4* variants | 46,XX | Müllerian anomalies, hyperandrogenism, or severe syndromic forms |
| *FOXL2* | 46,XX | Blepharophimosis–ptosis–epicanthus inversus syndrome with premature ovarian insufficiency |
| *AR* (androgen insensitivity) | 46,XY | Complete or partial insensitivity to androgens; testes but variable external phenotype |
| *SRD5A2* deficiency | 46,XY | Impaired DHT synthesis; undervirilized genitalia at birth, with virilization at puberty in some cases |
| *AMH* / *AMHR2* | 46,XY | Persistent Müllerian duct syndrome |
| *CYP21A2* (congenital adrenal hyperplasia) | 46,XX | Androgen excess causes virilization of external genitalia |
| Klinefelter syndrome | 47,XXY | Testes present; seminiferous tubule dysfunction (~1 in 600 male births) |
| Turner syndrome | 45,X | Gonadal dysgenesis, short stature (~1 in 2000–2500 female births) |

### Experimental Approaches

- **Genetic gain- and loss-of-function** in mouse (transgenics, conditional knockouts, CRISPR enhancer deletions) to test sufficiency and necessity.
- **Lineage tracing** with Cre reporters to track supporting-cell and steroidogenic-cell origins.
- **Gonad explant culture** to test growth factors (FGF9, PGD2, WNT4) and inhibitors.
- **Single-cell RNA sequencing** of fetal gonads in mouse and human to map cell states and bipotential progenitors.
- **ChIP-seq, ATAC-seq, and CUT&RUN** to map SRY, SOX9, SF1, and FOXL2 binding and enhancer accessibility.
- **Embryo sexing** by PCR, commonly using *Sry* with an autosomal control, or using the X/Y homologous genes *Kdm5c* and *Kdm5d* (which give products of different size from the same primer pair).
- **Temperature-shift experiments** during the thermosensitive period in reptile eggs.
- **Gynandromorphs and chimeras** to distinguish cell-autonomous from hormonal effects.

### Common Misconceptions

1. **"The Y chromosome carries many male genes."** In mammals, the key determinant is a single gene, *SRY*, acting through *SOX9*.
2. **"The ovary is a passive default."** Active pathways (RSPO1/WNT4/β-catenin, FOXL2) are required to promote ovarian development and to prevent testis formation.
3. **"Estrogen sets ovary fate in mammals."** It is not required for initial ovarian determination in mouse, though it is important in birds and in some fish and reptiles.
4. **"Sex is permanently fixed in the embryo."** In mammals, fate is actively maintained postnatally, and in many fish and reptiles it is more plastic.
5. **"TSD has no genetic component."** TSD operates through conserved genes (*DMRT1*, *CYP19A1*, *SOX9*, *AMH*) responding to temperature.

### Conclusion

Sex determination is a developmental switch acting on a bipotential tissue, with highly variable upstream triggers and conserved downstream effectors. In mammals, SRY initiates SOX9-driven testis formation that is stabilized by FGF9, PGD2, and antagonism of the WNT4/RSPO1/β-catenin ovarian program. Hormones from the fetal testis then masculinize ducts and external genitalia. Other taxa use dosage (X:A ratio, *DMRT1*), splicing cascades (*Sxl–tra–dsx*), heterozygosity (*csd*), or environment (temperature).

**Key Points**

- Distinguish sex determination (the switch) from sex differentiation (the downstream cascade).
- Mammalian cascade: bipotential gonad → SRY → SOX9 (+FGF9, PGD2) → Sertoli cells → AMH and testosterone/DHT; ovary through RSPO1/WNT4/β-catenin and FOXL2.
- The DM-domain family (*dsx*, *mab-3*, *DMRT1*) is the most widely conserved effector class.
- Gonadal fate in mammals requires continuous maintenance through male–female pathway antagonism.
- Sex-determining genes turn over frequently in fish, frogs, and insects.

**Related Topics**

- Dosage compensation and X-chromosome inactivation
- Gonad and germ cell development (PGC specification and migration)
- Sex chromosome evolution and recombination suppression
- Alternative splicing regulation (SR proteins, Sxl, Tra)
- Hormone receptors and endocrine disruption in development
- Sexual dimorphism in the nervous system and behavior
- Genomic imprinting and epigenetic regulation of sex determination
- Clinical genetics of DSD