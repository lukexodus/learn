## Self Incompatibility


### Overview

**Self-incompatibility (SI)** is a genetically controlled, pre-zygotic barrier by which a hermaphroditic flowering plant rejects its own pollen, and pollen from related plants that share the relevant S-gene specificities, even though the pollen is fully viable on other genotypes. SI is a physiological rejection mechanism. It is distinct from male sterility and from physical separation of anthers and stigma. The reaction is usually controlled by a single multiallelic region, the **S-locus**, a cluster of tightly linked, non-recombining genes that encode a **pistil-S** (female) determinant and a **pollen-S** (male) determinant. Each distinct allele combination is an **S-haplotype**.

SI is estimated to occur in roughly 40% of angiosperm species and in more than 100 families [estimates depend on survey methods], and it has evolved and been lost many times. At least three molecular recognition systems are characterized in detail, and they share no common ancestry in their determinant genes.

**Key Points**

- SI blocks self-**fertilization**, not self-**pollination**. Self pollen still lands on the stigma but is arrested at the stigma surface, in the style, or (in late-acting systems) in the ovary.
- **Gametophytic SI (GSI)**: the pollen phenotype is set by its own haploid S-allele. **Sporophytic SI (SSI)**: the pollen phenotype is set by both S-alleles of the diploid pollen parent, so **dominance** among S-alleles matters.
- **S-RNase-based GSI** (Solanaceae, Rosaceae, Plantaginaceae) works by **non-self recognition**. A cytotoxic ribonuclease from the style kills all pollen tubes except those that can detoxify it.
- **Brassicaceae SSI** and **Papaveraceae GSI** work by **self recognition**. A receptor-ligand match triggers a rejection signal.
- **Heteromorphic SI** (distyly, tristyly) couples SI with floral morphology controlled by a hemizygous S-supergene.
- Negative frequency-dependent selection maintains dozens of S-alleles in a population, and S-allele diversity directly determines the proportion of compatible matings.
- SI is exploited in **hybrid seed production** (Brassica vegetables) and is a constraint in **orchard design** (pollinizer cultivars). Its loss through mutation is common and is exploited in breeding (for example, self-compatible diploid potato).

---

### Historical Background

| Period | Milestone |
| --- | --- |
| 1877 | Darwin documents heterostyly and the failure of "illegitimate" (same-morph) unions in *Primula* and *Lythrum*. |
| 1925 | East and Mangelsdorf formulate the genetic basis of gametophytic SI (*Nicotiana*) as a multiallelic S-locus. |
| c. 1950 | Sporophytic control of the pollen reaction is described (for example, in *Crepis*). |
| 1985–1991 | S-locus glycoprotein (SLG), then the S-receptor kinase (SRK), are cloned from *Brassica*. |
| 1989 | Stylar S-glycoproteins of *Nicotiana alata* are identified as **ribonucleases** (S-RNases). |
| 1994 | Transgenic experiments show S-RNase is necessary and sufficient for pistil-side specificity. |
| 1999–2000 | The pollen ligand **SCR/SP11** is identified in *Brassica*. |
| 2000s | **SLF/SFB** F-box proteins are identified as pollen-S in Antirrhinum, Petunia and Prunus. |
| 2010 | The **collaborative non-self recognition** model is proposed for Petunia. |
| 2014 | Pollen determinant **PrpS** is identified in *Papaver*. |
| 2016 | Crystal structures of SCR–SRK ectodomain complexes are reported. |
| 2018–2022 | S-RNase knockout yields self-compatible diploid potato, and the brassinosteroid-inactivating P450 CYP734A50 is shown to determine female SI type in heterostylous *Primula*. |

[Dates are approximate and cited at the level of decade or discovery.]

---

### Core Terminology

| Term | Definition |
| --- | --- |
| **S-locus / S-haplotype** | A non-recombining genomic region carrying linked pistil-S and pollen-S genes. Each allelic variant is an S-haplotype (S₁, S₂, …). |
| **Pistil-S** | The female determinant (S-RNase, SRK, PrsS, or style-length genes in heterostyly). |
| **Pollen-S** | The male determinant (SLF/SFB, SCR/SP11, PrpS). |
| **Self recognition** | Matching of pollen-S and pistil-S of the same haplotype triggers rejection. |
| **Non-self recognition** | Pollen is rejected by default unless it can recognize and inactivate a non-self pistil factor. |
| **Cross-incompatible** | Two plants sharing the same S-genotype (or S-alleles in SSI) that reject each other's pollen. |
| **Semi-compatible** | Two genotypes sharing one S-allele, so only part of the pollen is accepted (GSI). |
| **Incompatibility group** | A set of genotypes (for example, cultivars) that are mutually cross-incompatible. |
| **Pseudo-self-compatibility (PSC)** | Partial breakdown of SI under developmental or environmental conditions. |
| **Modifier genes** | Genes outside the S-locus that are required for, or tune, the SI response. |
| **Self-compatible (SC)** | Capable of seed set after self-pollination. |

#### Site of Pollen Arrest

| Arrest site | System (typical) | Observation |
| --- | --- | --- |
| **Stigma surface** (hydration or germination blocked) | Brassicaceae SSI; Papaver GSI; Asteraceae SSI | Pollen does not hydrate or the tube fails to penetrate the papilla |
| **Style (transmitting tract)** | S-RNase GSI | Tubes grow part way, swell, and stop; tip bursts or growth ceases |
| **Ovary or ovule** | Late-acting SI (LSI) | Tubes reach the ovule, but fertilization or early seed development fails |

---

### Classification of SI Systems

```mermaid
flowchart TD
    A["Self-incompatibility (SI)"] --> B["Homomorphic SI"]
    A --> C["Heteromorphic SI"]
    A --> D["Late-acting SI (ovarian)"]
    B --> B1["Gametophytic SI (GSI): pollen haploid S-genotype"]
    B --> B2["Sporophytic SI (SSI): pollen parent diploid S-genotype"]
    B1 --> B1a["S-RNase type: Solanaceae, Rosaceae, Plantaginaceae"]
    B1 --> B1b["PrsS / PrpS type: Papaveraceae"]
    B1 --> B1c["Two-locus S-Z type: Poaceae"]
    B2 --> B2a["SCR/SP11 + SRK type: Brassicaceae"]
    B2 --> B2b["Other SSI: Asteraceae, Convolvulaceae, Betulaceae"]
    C --> C1["Distyly: pin and thrum morphs"]
    C --> C2["Tristyly: long, mid, short morphs"]
```

| System | Representative taxa | Pistil-S | Pollen-S | Recognition logic | Pollen phenotype set by |
| --- | --- | --- | --- | --- | --- |
| **S-RNase GSI** | Petunia, tobacco, apple, pear, cherry, snapdragon | S-RNase (secreted T2 ribonuclease) | SLF/SFB F-box proteins (SCF E3 ligase) | Non-self | Pollen's own haploid S-allele |
| **Papaver GSI** | Poppy (*Papaver rhoeas*) | PrsS (secreted protein) | PrpS (membrane protein) | Self | Pollen's own haploid S-allele |
| **Poaceae S-Z GSI** | Rye, perennial ryegrass | Two loci (S and Z), candidate DUF247-family genes [functional validation incomplete] | Same two loci | Two-locus match required | Pollen's haploid S and Z alleles |
| **Brassicaceae SSI** | *Brassica*, *Raphanus*, *Arabidopsis lyrata* | SRK (receptor kinase), SLG | SCR/SP11 (cysteine-rich peptide in pollen coat) | Self | Both S-alleles of the pollen parent, modified by dominance |
| **Heteromorphic** | *Primula*, *Turnera*, *Fagopyrum*, *Lythrum* | Style-length and female SI genes (for example, CYP734A50 in *Primula*) | Male SI genes (less well characterized) | Morph-based | Morph of the pollen parent |
| **Late-acting SI** | *Narcissus*, *Theobroma cacao* (some genotypes), *Acacia* | Not resolved in most cases | Not resolved | Variable | Variable |

---

### Genetics of the S-Locus

#### Structure and Behavior

- The S-locus behaves as a **supergene**: tightly linked pistil-S and pollen-S genes are inherited together because recombination is suppressed in the region. Recombination between them would create self-compatible mutants, so selection maintains the linkage.
- S-haplotypes are highly divergent, with allelic sequence variants differing strongly in the specificity-determining regions, and the S-locus region can span tens to hundreds of kilobases.
- Specificity regions are under strong balancing selection. In S-RNases, **hypervariable regions** (HVa and HVb) lie on the surface of the protein and are associated with specificity.

#### Genotype Rules

**GSI.** Pollen is rejected if its haploid S-allele matches either S-allele of the pistil. S-homozygotes cannot arise in populations of a strictly SI species, because the pollen that would form them is always rejected.

**SSI.** Pollen is rejected according to the S-phenotype of its diploid parent. S-alleles show **codominance** or **dominance** in the pollen (and, more weakly, in the stigma). Homozygotes occur and are used in breeding.

#### Dominance in Sporophytic SI

In *Brassica*, S-haplotypes fall into **class I** (generally dominant) and **class II** (recessive). Dominance in pollen is generated by small RNAs. A **24-nucleotide small RNA** (named Smi in *Brassica rapa*) produced from a dominant haplotype directs RNA-directed DNA methylation of the promoter of the recessive allele's *SCR/SP11* in the anther tapetum, silencing it. Analogous small-RNA-mediated dominance has been described in *Arabidopsis halleri* [mechanistic details differ between species and haplotypes].

---

### Gametophytic SI: S-RNase System

#### Components

| Component | Gene family | Location | Function |
| --- | --- | --- | --- |
| **S-RNase** | T2-type ribonuclease, about 30 kDa, glycosylated | Secreted by the transmitting tract cells into the extracellular matrix of the style | Cytotoxin that degrades RNA of pollen tubes in the absence of detoxification; pistil-S |
| **SLF/SFB** (S-locus F-box; SFB in *Prunus*) | F-box protein, part of an SCF ubiquitin ligase | Pollen tube cytoplasm | Pollen-S; targets non-self S-RNases for ubiquitination |
| **SSK1, Cullin1, Rbx1** | SCF scaffold components | Pollen tube | Complete the E3 ligase with the F-box protein |
| **HT-B, 120K, and others** | Small asparagine-rich protein; glycoprotein | Style | Non-S-locus modifiers required for pollen rejection in some species (*Nicotiana*) |

#### Mechanism

1. Pollen germinates on the stigma and the tube grows through the transmitting tract, which contains many S-RNase molecules (from both S-alleles of the style).
2. The tube takes up S-RNases by endocytosis.
3. In a **compatible** tube, the non-self S-RNases are inactivated by ubiquitin-mediated degradation by SCF(SLF) and/or by sequestration in vacuolar compartments, and growth continues to the ovary.
4. In an **incompatible** tube, the S-RNase of the same haplotype is not recognized by the SLF/SFB proteins of that pollen haplotype. It remains active in the cytoplasm, degrades RNA (including ribosomal RNA), and the tube stops growing.

```mermaid
flowchart TD
    A["Pollen lands and germinates on stigma"] --> B["Tube grows through transmitting tract"]
    B --> C["Tube takes up S-RNases from extracellular matrix"]
    C --> D{"Does SCF(SLF/SFB) recognize the S-RNase?"}
    D -->|"Non-self S-RNase: recognized"| E["Ubiquitination and proteasomal degradation, or vacuolar sequestration"]
    D -->|"Self S-RNase: not recognized"| F["Active S-RNase in cytosol: RNA degradation"]
    E --> G["Tube continues to ovary: compatible"]
    F --> H["Tube arrest in style: incompatible"]
```

#### Models of Recognition

| Model | Description | Support |
| --- | --- | --- |
| **Collaborative non-self recognition** | A single pollen haplotype carries multiple SLF genes (on the order of 15–20 in *Petunia* [number varies by haplotype and species]). Each SLF detoxifies a subset of non-self S-RNases, and none recognizes the S-RNase of its own haplotype. Together, the set of SLFs covers all non-self S-RNases. | Petunia, Plantaginaceae, Maleae (Rosaceae) |
| **Single SFB self-vs-non-self in *Prunus*** | In *Prunus* (cherry, almond, apricot), one SFB gene per haplotype is observed, and loss of SFB function produces self-compatibility. A different recognition architecture from the Maleae and Solanaceae pattern has been proposed [mechanistic details remain under investigation]. | Prunus |
| **Compartmentalization (vacuolar sequestration)** | S-RNase is sequestered in vacuoles in compatible tubes. In incompatible tubes, vacuolar membrane breakdown releases it. | *Nicotiana* |
| **Degradation (inhibitor) model** | Non-self S-RNase is polyubiquitinated and degraded by the 26S proteasome. | Petunia, Antirrhinum |

The models are not mutually exclusive, and the relative contribution of each mechanism may differ between families [debated].

#### Competitive Interaction

If pollen carries **two different S-alleles** (as in diploid pollen of a tetraploid), the pollen becomes self-compatible. SLF products of two haplotypes together detoxify the S-RNases of both. This explains why **polyploidization** often breaks down GSI.

---

### Gametophytic SI: Papaveraceae System

The *Papaver rhoeas* system uses unrelated molecules to a completely different outcome: **programmed cell death (PCD)** of the self pollen tube.

| Component | Description |
| --- | --- |
| **PrsS** | Small secreted protein expressed in the stigma (pistil-S) |
| **PrpS** | Small transmembrane protein of pollen (pollen-S) |

**Sequence of events in an incompatible interaction:**

1. Cognate PrsS binds PrpS at the pollen tube surface.
2. Cytosolic **Ca²⁺ influx** and cytosolic acidification occur within seconds.
3. The **actin cytoskeleton** depolymerizes and forms punctate foci.
4. Reactive oxygen species and a MAP kinase (p56-MAPK) are activated.
5. **Caspase-3-like (DEVDase) activity** and nuclear DNA fragmentation follow, culminating in PCD.

Transfer of *PrsS* and *PrpS* into *Arabidopsis thaliana* has been shown to confer a functional SI response, demonstrating that the signal-transduction machinery needed for the response is present in a species that is not naturally related to Papaveraceae [reported in transgenic experiments].

---

### Sporophytic SI: Brassicaceae System

#### Components

| Component | Description | Location |
| --- | --- | --- |
| **SRK** (S-locus receptor kinase) | Transmembrane serine/threonine receptor kinase with an S-domain extracellular region and cytoplasmic kinase | Stigma papilla plasma membrane (pistil-S) |
| **SLG** (S-locus glycoprotein) | Secreted glycoprotein similar to the SRK ectodomain; enhances the response in some species | Stigma papilla cell wall |
| **SCR/SP11** | Small cysteine-rich peptide (roughly 50–60 residues, eight conserved cysteines) | Pollen coat; synthesized in the anther tapetum (pollen-S) |
| **MLPK** | M-locus protein kinase, a receptor-like cytoplasmic kinase | Papilla cell, associated with SRK |
| **ARC1** | Armadillo-repeat U-box E3 ubiquitin ligase | Papilla cytoplasm (best established in *Brassica napus*; universality across Brassicaceae is debated) |
| **Compatibility factors (Exo70A1, glyoxalase I)** | Proteins required for pollen hydration and germination | Papilla |

#### Mechanism

```mermaid
flowchart TD
    A["Pollen coat SCR/SP11 contacts stigma papilla"] --> B{"Same S-haplotype specificity as SRK?"}
    B -->|Yes| C["SCR binds SRK ectodomain: receptor complex forms"]
    C --> D["SRK kinase activated; MLPK phosphorylation"]
    D --> E["ARC1 E3 ligase activated"]
    E --> F["Ubiquitination of compatibility factors such as Exo70A1 and GLO1"]
    F --> G["Proteasomal degradation: vesicle secretion to pollen contact site blocked"]
    G --> H["Hydration and germination blocked: incompatible"]
    B -->|No| I["No SRK activation: compatibility factors persist"]
    I --> J["Pollen hydrates, germinates, penetrates papilla: compatible"]
```

- Crystal structures indicate that cognate SCR and the SRK ectodomain form a **2:2 complex**, with specificity determined by surface residues in the hypervariable regions of both proteins [reported for selected *Brassica rapa* haplotypes].
- Without SCR, SRK is held inactive by interactions with regulatory proteins (such as thioredoxin-h-like proteins).
- The SI response of the stigma is **developmentally regulated**. In *Brassica*, it is not yet expressed in young buds (about one to two days before anthesis), which allows bud self-pollination to produce selfed seed from SI lines.

#### Natural Variation: *Arabidopsis*

Self-compatible *Arabidopsis thaliana* has lost functional *SCR* and *SRK*. In *A. thaliana* ecotypes, a rearrangement (inversion) disrupted *SCR*, and *SRK* is a pseudogene. Introducing functional *SCR* and *SRK* genes from the self-incompatible relative *A. lyrata* restores SI in *A. thaliana* in many transgenic experiments, showing that the downstream signaling machinery was retained. The timing of SI loss is estimated at several hundred thousand years or earlier [dating estimates vary and are debated].

---

### Other Homomorphic Systems

#### Poaceae Two-Locus System (S-Z)

Grasses such as rye (*Secale cereale*) and perennial ryegrass (*Lolium perenne*) have a **two-locus gametophytic system** with unlinked S and Z loci. Pollen is rejected only when its S-allele **and** its Z-allele both match alleles in the pistil. Mismatch at either locus is sufficient for compatibility. The consequence is a higher fraction of compatible matings than in a single-locus GSI with the same number of alleles. Genes encoding **DUF247**-domain proteins are candidates for the determinants [functional validation incomplete].

#### Asteraceae and Other Sporophytic Systems

Some Asteraceae (for example *Senecio squalidus*), Convolvulaceae (sweet potato, *Ipomoea*) and Betulaceae (hazelnut, *Corylus*) display sporophytic-type SI controlled by a single S-locus, but the molecular determinants differ from the Brassicaceae system or are unresolved. In *Senecio*, a receptor-kinase-like gene has been described [mechanism incompletely characterized].

#### Late-Acting (Ovarian) SI

In **late-acting SI (LSI)**, self pollen tubes grow through the style and reach the ovary, and rejection occurs near the ovule or after fertilization. Examples include *Narcissus*, some *Acacia* species, and certain cacao genotypes (*Theobroma cacao*) [the molecular basis is unresolved in most cases, and some authors distinguish LSI from post-zygotic inbreeding depression].

---

### Heteromorphic SI

In **heterostyly**, plants of one species occur as discrete floral morphs that differ in style length and anther height (reciprocal herkogamy), and SI acts within morphs.

| Feature | Distyly | Tristyly |
| --- | --- | --- |
| Morphs | Pin (long style, low anthers) and thrum (short style, high anthers) | Long, mid, short |
| Genetic control | Single S-supergene (thrum is hemizygous: S/0 in many descriptions; pin has no S-haplotype) | Two loci (S and M) |
| Compatible matings | Pin × thrum (**legitimate** crosses) | Crosses between organs of equal height |
| Incompatible matings | Pin × pin, thrum × thrum (**illegitimate**) | Within-morph crosses |
| Morph ratio at equilibrium | About 1:1 under negative frequency-dependent selection | About 1:1:1 |
| Examples | *Primula*, *Turnera*, *Fagopyrum*, *Linum* | *Lythrum salicaria*, *Eichhornia* |

**Molecular findings in *Primula*** (S-supergene of roughly 280 kb, present only in thrums):

- **CYP734A50** inactivates brassinosteroids and controls both **style length** and the **female SI type**.
- **GLO2** controls anther position.
- Additional genes in the supergene (for example, *CCM*, *PUM1*, *KFB*) have been proposed to contribute to the syndrome [functional roles incompletely resolved]. The determinant of male incompatibility is less well characterized.

Distyly has evolved independently several times, and the supergenes differ among families. In *Turnera*, *TsBAHD* and *TsSPH1* are candidates for female and male SI [reported], and in *Fagopyrum* an *EARLY FLOWERING 3*-related gene (*S-ELF3*) is implicated in style length [reported].

Morphs also differ in **pollen size** and **stigma papilla** structure, which are used as diagnostic traits.

---

### Comparison of Recognition Logic

The following diagram contrasts the logic of the three best-characterized homomorphic systems.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 830 415" width="830" height="415" font-family="Arial, sans-serif" font-size="11">
<rect x="0" y="0" width="830" height="415" fill="#ffffff" />
<text x="415" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111">Recognition Logic of Three Homomorphic SI Systems (svg_diagram)</text>
<rect x="20" y="45" width="240" height="46" rx="8" fill="#e3edf9" stroke="#1565c0" />
<text x="140" y="66" text-anchor="middle" font-weight="bold" fill="#111">S-RNase gametophytic SI</text>
<text x="140" y="82" text-anchor="middle" fill="#111">(non-self recognition)</text>
<rect x="20" y="105" width="240" height="46" rx="6" fill="#f5f5f5" stroke="#777" />
<text x="140" y="125" text-anchor="middle" fill="#111">Style secretes S-RNase</text>
<text x="140" y="141" text-anchor="middle" fill="#111">(cytotoxic T2 ribonuclease)</text>
<rect x="20" y="165" width="240" height="46" rx="6" fill="#f5f5f5" stroke="#777" />
<text x="140" y="185" text-anchor="middle" fill="#111">Pollen tube imports S-RNase;</text>
<text x="140" y="201" text-anchor="middle" fill="#111">SCF(SLF/SFB) tests for non-self</text>
<rect x="20" y="225" width="240" height="62" rx="6" fill="#ffebee" stroke="#c62828" />
<text x="140" y="245" text-anchor="middle" fill="#111">Self S-RNase not recognized:</text>
<text x="140" y="261" text-anchor="middle" fill="#111">RNA breakdown, tube arrest</text>
<text x="140" y="277" text-anchor="middle" font-weight="bold" fill="#c62828">INCOMPATIBLE</text>
<rect x="20" y="305" width="240" height="62" rx="6" fill="#e8f4e8" stroke="#2e7d32" />
<text x="140" y="325" text-anchor="middle" fill="#111">Non-self S-RNase ubiquitinated</text>
<text x="140" y="341" text-anchor="middle" fill="#111">and degraded or sequestered</text>
<text x="140" y="357" text-anchor="middle" font-weight="bold" fill="#2e7d32">COMPATIBLE</text>
<line x1="140" y1="151" x2="140" y2="165" stroke="#333" stroke-width="1.5" marker-end="url(#si)" />
<line x1="140" y1="211" x2="140" y2="225" stroke="#333" stroke-width="1.5" marker-end="url(#si)" />
<path d="M260,188 L272,188 L272,336 L260,336" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#si)" />
<rect x="290" y="45" width="240" height="46" rx="8" fill="#fff3e0" stroke="#ef6c00" />
<text x="410" y="66" text-anchor="middle" font-weight="bold" fill="#111">Brassicaceae sporophytic SI</text>
<text x="410" y="82" text-anchor="middle" fill="#111">(self recognition)</text>
<rect x="290" y="105" width="240" height="46" rx="6" fill="#f5f5f5" stroke="#777" />
<text x="410" y="125" text-anchor="middle" fill="#111">Pollen coat carries SCR/SP11</text>
<text x="410" y="141" text-anchor="middle" fill="#111">ligand (made in the tapetum)</text>
<rect x="290" y="165" width="240" height="46" rx="6" fill="#f5f5f5" stroke="#777" />
<text x="410" y="185" text-anchor="middle" fill="#111">Papilla SRK receptor kinase</text>
<text x="410" y="201" text-anchor="middle" fill="#111">binds ligand of same haplotype</text>
<rect x="290" y="225" width="240" height="62" rx="6" fill="#ffebee" stroke="#c62828" />
<text x="410" y="245" text-anchor="middle" fill="#111">SRK, MLPK, ARC1 signaling</text>
<text x="410" y="261" text-anchor="middle" fill="#111">blocks hydration, germination</text>
<text x="410" y="277" text-anchor="middle" font-weight="bold" fill="#c62828">INCOMPATIBLE</text>
<rect x="290" y="305" width="240" height="62" rx="6" fill="#e8f4e8" stroke="#2e7d32" />
<text x="410" y="325" text-anchor="middle" fill="#111">No cognate binding: no signal;</text>
<text x="410" y="341" text-anchor="middle" fill="#111">pollen hydrates and germinates</text>
<text x="410" y="357" text-anchor="middle" font-weight="bold" fill="#2e7d32">COMPATIBLE</text>
<line x1="410" y1="151" x2="410" y2="165" stroke="#333" stroke-width="1.5" marker-end="url(#si)" />
<line x1="410" y1="211" x2="410" y2="225" stroke="#333" stroke-width="1.5" marker-end="url(#si)" />
<path d="M530,188 L542,188 L542,336 L530,336" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#si)" />
<rect x="560" y="45" width="240" height="46" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="680" y="66" text-anchor="middle" font-weight="bold" fill="#111">Papaver gametophytic SI</text>
<text x="680" y="82" text-anchor="middle" fill="#111">(self recognition)</text>
<rect x="560" y="105" width="240" height="46" rx="6" fill="#f5f5f5" stroke="#777" />
<text x="680" y="125" text-anchor="middle" fill="#111">Stigma secretes PrsS</text>
<text x="680" y="141" text-anchor="middle" fill="#111">(small signaling protein)</text>
<rect x="560" y="165" width="240" height="46" rx="6" fill="#f5f5f5" stroke="#777" />
<text x="680" y="185" text-anchor="middle" fill="#111">Pollen tube PrpS receptor</text>
<text x="680" y="201" text-anchor="middle" fill="#111">interacts with cognate PrsS</text>
<rect x="560" y="225" width="240" height="62" rx="6" fill="#ffebee" stroke="#c62828" />
<text x="680" y="245" text-anchor="middle" fill="#111">Ca2+ influx, ROS, actin changes,</text>
<text x="680" y="261" text-anchor="middle" fill="#111">caspase-like activity, PCD</text>
<text x="680" y="277" text-anchor="middle" font-weight="bold" fill="#c62828">INCOMPATIBLE</text>
<rect x="560" y="305" width="240" height="62" rx="6" fill="#e8f4e8" stroke="#2e7d32" />
<text x="680" y="325" text-anchor="middle" fill="#111">No cognate PrsS-PrpS pair:</text>
<text x="680" y="341" text-anchor="middle" fill="#111">tube continues to grow</text>
<text x="680" y="357" text-anchor="middle" font-weight="bold" fill="#2e7d32">COMPATIBLE</text>
<line x1="680" y1="151" x2="680" y2="165" stroke="#333" stroke-width="1.5" marker-end="url(#si)" />
<line x1="680" y1="211" x2="680" y2="225" stroke="#333" stroke-width="1.5" marker-end="url(#si)" />
<path d="M800,188 L812,188 L812,336 L800,336" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#si)" />

<text x="415" y="393" text-anchor="middle" font-size="10" fill="#555">Pathways are simplified; details vary by species.</text>

</svg>

| Feature | S-RNase GSI | Papaver GSI | Brassicaceae SSI |
| --- | --- | --- | --- |
| Rejection is the... | Default, unless pollen detoxifies | Active response to a match | Active response to a match |
| Cell fate of rejected pollen | Growth arrest (RNA degradation) | Programmed cell death | Failure to hydrate or germinate |
| Arrest site | Style | Stigma surface | Stigma surface |
| Dominance among alleles | None (codominant) | None (codominant) | Present (class I and class II) |
| Pollen determinants per haplotype | Often multiple SLF genes (Maleae, Solanaceae, Plantaginaceae) or one SFB (*Prunus*) | One | One (SCR/SP11) |
| Typical S-allele number | Often tens | Often tens | Dozens in *Brassica* class I and II |

---

### Population Genetics and Evolution of SI

#### Negative Frequency-Dependent Selection

A pollen grain carrying S-allele $S_i$ is rejected by every pistil that carries $S_i$. Under GSI with a rare allele, few pistils carry it, so rare pollen alleles have higher mating success. Approximating random mating, the male fitness of an S-allele with frequency $p_i$ is

$$w_i \approx 1 - 2p_i$$

Because $w_i$ decreases as $p_i$ increases, selection favors rare alleles. At equilibrium all alleles have equal fitness and, with $n$ alleles,

$$p_i^{*} = \frac{1}{n}$$

New S-alleles that arise by mutation are initially rare and therefore favored, so many alleles accumulate. A minimum of **three** alleles is required in GSI for any fertile progeny to be produced from a cross, since two alleles would give completely cross-incompatible heterozygotes. This approximation ignores drift, S-allele dominance, and finite populations.

#### Proportion of Compatible Pollen

**GSI**, random pollen, $n$ equally frequent alleles, heterozygous pistil:

$$f_{\text{GSI}} = 1 - \frac{2}{n}$$

**SSI** with codominance and random heterozygous genotypes (pollen parent $\{k,l\}$, pistil $\{i,j\}$ drawn at random without shared alleles):

$$f_{\text{SSI}} = \frac{(n-2)(n-3)}{n(n-1)}$$

| Number of alleles $n$ | $f_{\text{GSI}}$ | $f_{\text{SSI}}$ (codominant) |
| --- | --- | --- |
| 3 | 0.333 | 0 |
| 5 | 0.600 | 0.300 |
| 10 | 0.800 | 0.622 |
| 40 | 0.950 | 0.900 |

Dominance relationships in real SSI systems change these values, and the SSI formula is an idealized baseline.

#### Effective Number of S-Alleles

When allele frequencies are unequal, the **effective number of alleles** is

$$n_e = \frac{1}{\sum_i p_i^{2}}$$

For frequencies 0.4, 0.3, 0.2, 0.1:

$$\sum p_i^2 = 0.16 + 0.09 + 0.04 + 0.01 = 0.30, \qquad n_e = \frac{1}{0.30} \approx 3.33$$

Four actual alleles therefore behave like about 3.3 equally frequent ones.

#### Trans-Specific Polymorphism and Long Coalescence Times

S-alleles can be older than the species that carry them. Alleles from different species of Solanaceae or Rosaceae often cluster by allele specificity rather than by species in phylogenies (**trans-specific polymorphism**), which reflects long-term balancing selection. In SI populations, S-allele richness is high, for example an estimated 45 alleles in a small *Oenothera organensis* population, a classic case.

#### Mate Limitation

In small, fragmented SI populations, loss of S-alleles by drift reduces the proportion of compatible matings, and an **S-allele Allee effect** (reduced seed set at low density or diversity) has been documented in conservation studies of some SI species [examples include *Aster furcatus* and *Rutidosis leptorrhynchoides*; magnitude depends on population history].

#### Loss of SI

Transitions from SI to self-compatibility are among the most frequent evolutionary transitions in angiosperms. Common routes include:

- **Loss-of-function mutations** in pollen-S or pistil-S genes (for example, truncated *SFB* in self-compatible sweet cherry cultivars carrying the S₄′ haplotype).
- **Loss of modifier genes** needed for the SI response.
- **Polyploidy**, through competitive interaction in GSI.
- **Changes in expression** of SRK or SCR (*Arabidopsis thaliana*).
- **Pollen-part inhibitors**, such as the **S-locus inhibitor (Sli)** of diploid potato, a gene that confers pollen self-compatibility [reported by two independent studies].

Baker's law, the observation that colonizing species are often self-compatible, proposes that loss of SI is favored when mates or pollinators are scarce. SI loss is generally considered difficult to reverse [the long-term "dead-end" view of selfing is debated].

#### Costs of SI

- Failure of reproduction when mates sharing no S-alleles or pollinators are scarce.
- Self-pollen that clogs stigmas can reduce seed set (**stigma interference**).
- Linkage to the S-locus can shelter deleterious alleles (**sheltered load**) [reported in *Arabidopsis halleri*].

---

### Unilateral Incompatibility and the SI × SC Rule

**Unilateral incompatibility (UI)** is an interspecific barrier in which pollen of one species is rejected by the pistil of another, but the reciprocal cross succeeds. A frequent pattern, the **SI × SC rule**, is that a self-incompatible species rejects pollen of a self-compatible relative, whereas the reverse cross is compatible. In *Solanum* and *Nicotiana*, UI is associated with S-RNase and pistil factors such as HT-B, with pollen factors partially overlapping those involved in SI. Consequently, UI and SI are connected, and the evolution of self-compatibility affects the direction of gene flow between species [mechanisms vary among genera].

---

### Polyploidy and SI

| Condition | Effect |
| --- | --- |
| Tetraploids from GSI diploids | Diploid pollen carrying two different S-alleles is often compatible through **competitive interaction**, which causes breakdown of SI |
| Autotetraploid *Petunia* and *Nicotiana* | Self-compatible when heteroallelic pollen is produced |
| SSI polyploids (Brassica) | SI may persist, since pollen phenotype is determined by the parent |
| Allopolyploid *Brassica napus* | Self-compatible; S-locus genes in the genome are not functional for SI in most lines |

---

### Environmental and Developmental Modulation

- **Developmental stage:** SI is typically weak or absent in young buds and strengthens as the flower matures. It can weaken in aged flowers (pseudo-self-compatibility).
- **Temperature and humidity:** High temperature and certain humidity conditions can weaken SI in some species [effects are species-specific].
- **Elevated CO₂:** In *Brassica*, brief exposure (several percent CO₂) after pollination overcomes SSI.
- **Chemical treatments:** Salt solutions applied to stigmas have been used in *Brassica* breeding [efficacy varies].
- **Mentor pollen:** Mixtures of killed compatible pollen with live self pollen sometimes break SI [variable results].
- **Mechanical injury:** Stigma damage or removal can bypass stigma-level rejection but not style-level (S-RNase) rejection.

---

### Experimental Methods

#### Phenotyping SI

- **Controlled pollinations**: self, cross, and bud pollinations with bagged flowers, with seed set counted.
- **Pollen tube staining**: pistils softened (for example, in NaOH) and stained with aniline blue for fluorescence microscopy, to locate the arrest site.
- **Stigma assays**: pollen hydration, adhesion, and germination counted on isolated stigmas.
- **Calcium, actin, and cell death imaging** of *Papaver* pollen tubes in semi-in vivo assays.

#### Molecular Genotyping

- **PCR-based S-genotyping** with allele-specific or consensus primers (for example, primers flanking S-RNase introns of different lengths in *Prunus* and Maleae; SLG/SRK-based markers in *Brassica*).
- **S-RNase zymograms**: isoelectric focusing followed by RNase activity staining, used historically for Solanaceae and Rosaceae.
- **Sequencing and assembly of S-haplotypes**, challenging because of divergence and repeats, so long-read sequencing is used.
- **Expression analysis**: qPCR and RNA-seq of stigma, style, and pollen.

#### Functional and Structural Tests

- **Transgenic complementation** and **CRISPR/Cas9 knockout** of S-RNase, SLF/SFB, SRK or SCR.
- **Interaction assays**: yeast two-hybrid, co-immunoprecipitation, bimolecular fluorescence complementation, surface plasmon resonance.
- **Structural biology**: X-ray crystallography of SRK–SCR ectodomain complexes.
- **Population genetic surveys** of S-allele frequencies and coalescent analysis of balancing selection.

---

### Practical Examples

**Example: Genotype outcomes in GSI**

Consider crosses among diploid S-RNase genotypes. A pollen S-allele is rejected if it matches either S-allele of the pistil.

| Cross (pistil × pollen parent) | Pollen alleles | Accepted pollen | Progeny genotypes |
| --- | --- | --- | --- |
| $S_1S_2 \times S_1S_2$ | $S_1$, $S_2$ | None | No seed (fully incompatible) |
| $S_1S_2 \times S_1S_3$ | $S_1$, $S_3$ | $S_3$ only (50%) | $S_1S_3$ and $S_2S_3$ (1:1) |
| $S_1S_2 \times S_3S_4$ | $S_3$, $S_4$ | Both (100%) | $S_1S_3$, $S_1S_4$, $S_2S_3$, $S_2S_4$ (1:1:1:1) |

**Output**

| Relationship | Fraction of compatible pollen | Class |
| --- | --- | --- |
| Same genotype | 0 | Cross-incompatible |
| One shared allele | 1/2 | Semi-compatible |
| No shared alleles | 1 | Fully compatible |

**Example: Pollinizer selection for an orchard**

Four cultivars have the S-genotypes: A $S_1S_2$, B $S_1S_3$, C $S_3S_4$, E $S_1S_2$ (the same as A). The values below are the fraction of the pollen donor's grains that are compatible with the pistil.

| Pistil (row) / Pollen donor (column) | A ($S_1S_2$) | B ($S_1S_3$) | C ($S_3S_4$) | E ($S_1S_2$) |
| --- | --- | --- | --- | --- |
| **A** ($S_1S_2$) | 0 | 0.5 | 1.0 | 0 |
| **B** ($S_1S_3$) | 0.5 | 0 | 0.5 | 0.5 |
| **C** ($S_3S_4$) | 1.0 | 0.5 | 0 | 1.0 |

Cultivar A and E are in the same incompatibility group, so E cannot pollinate A. C is the best pollinizer for A. Cultivar C (pistil) is fully compatible with both A and E as donors. The table assumes equal bloom time and similar pollen viability, and real orchard decisions also depend on flowering overlap and pollinator activity. Published S-genotype tables for specific cultivars should be used instead of generic labels.

**Example: Dominance in sporophytic SI**

Let $S_a$ be a class I (dominant) haplotype and $S_b$, $S_c$ class II (recessive) haplotypes. Dominance in the pollen is assumed, and codominance in the stigma.

| Pollen parent | Pistil | Pollen phenotype | Pistil SRK expressed | Outcome |
| --- | --- | --- | --- | --- |
| $S_aS_b$ | $S_bS_c$ | $S_a$ only ($S_b$ SCR silenced) | $S_b$, $S_c$ | **Compatible** (no match), although the genotypes share $S_b$ |
| $S_bS_c$ | $S_aS_b$ | $S_b$ and $S_c$ | $S_a$, $S_b$ | **Incompatible** (match at $S_b$) |

The reciprocal crosses give different results (**non-reciprocal** or **unilateral** compatibility), which is a diagnostic feature of dominance in SSI. In real Brassica genotypes, dominance in the stigma is generally weaker than in pollen [varies with the haplotype pair].

**Example: Calculating an SI index**

Forty flowers of a *Brassica* line are tested.

| Treatment | Mean seeds per pod |
| --- | --- |
| Open-flower self-pollination | 2.4 |
| Open-flower cross-pollination | 18.0 |
| Bud self-pollination | 16.5 |

$$\text{SI index} = \frac{\bar{S}_{\text{self}}}{\bar{S}_{\text{cross}}} = \frac{2.4}{18.0} \approx 0.13$$

The bud-pollination ratio is $16.5/18.0 \approx 0.92$. The line shows strong SI in open flowers, since self seed set is far below cross seed set. The near-complete seed set after bud pollination is consistent with SI not yet being expressed in the bud, so selfed seed of the line can be produced for maintenance. Thresholds used to call a line "self-incompatible" differ among studies and crops.

**Example: Interpreting pollen tube arrest**

| Observation (aniline blue) | Interpretation |
| --- | --- |
| Pollen unhydrated, no tube on papilla | Stigma-level SSI (Brassicaceae type) or Papaver-type response |
| Tubes grow in upper style, swollen tips, arrest | S-RNase GSI |
| Tubes reach the ovary, no seeds set | Late-acting SI, or post-zygotic failure |
| Tubes grow normally after cross-pollination with different S-genotype | Confirms pollen viability and tests specificity |

---

### Agricultural and Biotechnological Applications

| Application | Use of SI | Considerations |
| --- | --- | --- |
| **Hybrid seed in Brassica vegetables** | Two SI inbred parents with different S-haplotypes are interplanted, and F₁ seed is harvested from both | SI lines are maintained by bud pollination or CO₂ treatment; stable SI strength and S-allele homozygosity are required |
| **Orchard design** | Pollinizer cultivars with compatible S-genotypes and overlapping bloom are interplanted (apple, pear, sweet cherry, almond, plum) | Self-fertile cultivars (such as sweet cherry carrying S₄′, and some almond cultivars carrying the *Sf* allele) reduce pollinizer need |
| **Self-compatible diploid potato** | S-RNase knockout and *Sli*-based approaches enable inbred line development for hybrid breeding | Allows fixation of inbred parents |
| **Heterostylous crops** | Buckwheat yield depends on pollination between morphs | Morph ratio and pollinator access matter |
| **SI crops needing cross-pollination** | Robusta coffee, red clover, tea, sweet potato, hazelnut, rye | Pollen supply and planting design are critical |
| **Engineering SI into SC crops** | Transfer of *SRK* and *SCR* (or *PrsS* and *PrpS*) to create SI parents | Experimental in most crops |
| **S-genotyping for breeding** | Marker-assisted selection of S-haplotypes, cultivar identification, and orchard planning | Allele-specific PCR and sequencing |
| **Conservation management** | Monitoring S-allele diversity in small populations of SI species | Mate availability can limit seed set |

---

### Common Misconceptions

- **"SI plants cannot self-pollinate."** Self pollen is deposited, but fertilization is blocked after pollen arrival.
- **"SI is the same as male or female sterility."** Pollen and ovules are fully functional with compatible partners.
- **"All SI systems work the same way."** Three well-characterized systems use unrelated molecules and different logic (non-self recognition by cytotoxin detoxification, versus self recognition by receptor-ligand match).
- **"S-RNase is the recognition receptor."** S-RNase is a cytotoxin. Specific recognition is by SLF/SFB (or the corresponding mechanism), and different families use different architectures.
- **"Dominance exists in all SI."** Dominance among S-alleles is characteristic of sporophytic SI, whereas GSI alleles are codominant.
- **"SI is absolute."** Leaky and partial SI occurs, and SI strength varies with developmental stage, environment and genetic background.
- **"Heterostyly alone prevents selfing."** In most heterostylous species, SI acts within morphs, and the physical separation is an additional mechanism.
- **"SI can never be overcome."** Breeders use bud pollination, CO₂, polyploidy and genetic modification of S-locus genes.
- **"SI genes were inherited from a single ancestral mechanism."** The S-locus determinants differ among families, and SI has evolved several times [S-RNase SI itself is considered to have a common origin in several eudicot lineages].

---

### Conclusion

Self-incompatibility is a genetically encoded recognition system that prevents self-fertilization in hermaphroditic flowering plants and enforces outcrossing. It is controlled by a multiallelic S-locus whose pistil-S and pollen-S genes are inherited as a single non-recombining unit. In gametophytic S-RNase systems, a stylar cytotoxin kills every pollen tube that cannot recognize and inactivate it. In the Papaveraceae and Brassicaceae systems, matching of ligand and receptor triggers programmed cell death or blocks hydration. Heteromorphic SI pairs a morphological supergene with a physiological barrier. Negative frequency-dependent selection maintains large numbers of S-alleles, and mutation, polyploidy and loss of modifiers repeatedly break SI down and favor selfing. Knowledge of these mechanisms supports hybrid seed production in Brassica, orchard pollinizer selection, creation of self-compatible diploid potato, and conservation of SI species in small populations.

**Related Topics**

- Pollination mechanisms and outcrossing strategies
- Pollen–pistil interactions and pollen tube growth
- Double fertilization
- Gametophyte development
- Heterostyly and floral polymorphism
- Unilateral incompatibility and interspecific hybridization barriers
- Balancing selection and the evolution of multiallelic loci
- Mating system evolution and inbreeding depression
- Hybrid seed production and male sterility systems
- Polyploidy and breakdown of SI
- Ubiquitin–proteasome system and SCF E3 ligases in plants
- Receptor kinase signaling in plant reproduction
- Programmed cell death in plants
- Orchard pollination management and pollinizer selection
- CRISPR/Cas9 genome editing of reproductive genes