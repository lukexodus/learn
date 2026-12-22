## Gibberellins

Gibberellins (GAs) are a large family of tetracyclic diterpenoid plant hormones. They control seed germination, stem and root elongation, the juvenile-to-adult transition, flowering, anther development, and fruit growth. They act mainly by removing a nuclear growth repressor, the DELLA protein, through targeted proteolysis.

**Key Points**

- GAs are diterpenoid carboxylic acids built on the *ent*-gibberellane skeleton. More than 130 have been identified in plants, fungi, and bacteria, but only a few (principally $\mathrm{GA_1}$, $\mathrm{GA_3}$, $\mathrm{GA_4}$, $\mathrm{GA_7}$) bind the receptor and are bioactive.
- Biosynthesis runs in three compartments: plastid, endoplasmic reticulum (ER), and cytosol.
- The receptor is GID1, a soluble nuclear protein. GA binding triggers DELLA protein destruction through the SCF$^{\mathrm{SLY1/GID2}}$ ubiquitin ligase and the 26S proteasome.
- DELLA proteins are transcriptional regulators that act as signaling hubs. They bind transcription factors such as PIFs and sequester them, and GA relieves this repression.
- GA homeostasis is maintained by feedback on biosynthetic genes (*GA20ox*, *GA3ox*) and deactivation genes (*GA2ox*).
- The Green Revolution semi-dwarf alleles in wheat and rice altered GA signaling (*Rht*) or GA biosynthesis (*sd1*).

### Discovery and History

- **1926:** Eiichi Kurosawa showed that a culture filtrate of the fungus *Gibberella fujikuroi* (now *Fusarium fujikuroi*) reproduced the "foolish seedling" (*bakanae*) disease of rice, in which infected seedlings grow abnormally tall and spindly.
- **1938:** Teijiro Yabuta and Yusuke Sumiki isolated crystalline active material from the fungus and named it gibberellin.
- **1950s:** Gibberellins from the fungus were identified in higher plants. The $\mathrm{GA_n}$ numbering (assigned in order of characterization) was introduced.
- **Late 1990s to 2000s:** The pathway enzymes were cloned and the DELLA proteins were identified. The receptor *GID1* was cloned from rice in 2005, and the SCF–DELLA degradation mechanism was worked out.

### Chemical Structure

Gibberellins are tetracyclic (rings A–D) diterpenoid acids with 19 or 20 carbons.

| Feature | C20-GAs | C19-GAs |
| --- | --- | --- |
| Carbons | 20 (C-20 methyl or oxidized group retained) | 19 (C-20 lost as $\mathrm{CO_2}$) |
| Lactone bridge | Absent | $\gamma$-lactone between C-4 and C-10 |
| Typical role | Biosynthetic precursors (e.g., $\mathrm{GA_{12}}$, $\mathrm{GA_{53}}$) | Include all major bioactive forms |

Structural requirements for bioactivity:

- A C-6 carboxyl group.
- A $\gamma$-lactone bridge (in C19-GAs).
- A $3\beta$-hydroxyl group (as in $\mathrm{GA_1}$ and $\mathrm{GA_4}$).
- No $2\beta$-hydroxyl group. $2\beta$-hydroxylation inactivates the hormone.

Representative formulas: $\mathrm{GA_3}$ (gibberellic acid) is $\mathrm{C_{19}H_{22}O_6}$, $\mathrm{GA_1}$ is $\mathrm{C_{19}H_{24}O_6}$, and $\mathrm{GA_4}$ is $\mathrm{C_{19}H_{24}O_5}$.

### Biosynthesis

The pathway has three stages, each in a different cellular compartment.

**Stage 1: Plastid (terpene cyclization)**

1. Geranylgeranyl diphosphate (GGPP), made by the plastidial MEP pathway, is cyclized by *ent*-copalyl diphosphate synthase (CPS) to *ent*-copalyl diphosphate.
2. *ent*-Kaurene synthase (KS) converts this to *ent*-kaurene.

**Stage 2: ER membrane (cytochrome P450 oxidation)**

3. *ent*-Kaurene oxidase (KO, CYP701A) oxidizes *ent*-kaurene stepwise to *ent*-kaurenoic acid.
4. *ent*-Kaurenoic acid oxidase (KAO, CYP88A) converts this through *ent*-$7\alpha$-hydroxykaurenoic acid to $\mathrm{GA_{12}}$, the first true gibberellin.

**Stage 3: Cytosol (2-oxoglutarate-dependent dioxygenases, 2-ODDs)**

5. GA 20-oxidase (GA20ox) catalyzes sequential oxidations of C-20, ending in loss of that carbon. The sequence is $\mathrm{GA_{12}} \rightarrow \mathrm{GA_{15}} \rightarrow \mathrm{GA_{24}} \rightarrow \mathrm{GA_{9}}$, or $\mathrm{GA_{53}} \rightarrow \mathrm{GA_{44}} \rightarrow \mathrm{GA_{19}} \rightarrow \mathrm{GA_{20}}$.
6. GA 3-oxidase (GA3ox) adds the $3\beta$-hydroxyl group, producing bioactive $\mathrm{GA_4}$ (from $\mathrm{GA_9}$) or $\mathrm{GA_1}$ (from $\mathrm{GA_{20}}$).

Two parallel branches exist. The early-13-hydroxylation pathway runs through $\mathrm{GA_{53}}$ to $\mathrm{GA_1}$ and predominates in many species, such as rice and pea. The non-13-hydroxylation pathway runs from $\mathrm{GA_{12}}$ to $\mathrm{GA_4}$ and is the main route in *Arabidopsis*. Which GA predominates varies by species and tissue.

**Deactivation**

- GA 2-oxidases (GA2ox) add a $2\beta$-hydroxyl group, inactivating bioactive GAs and their immediate precursors ($\mathrm{GA_4}\rightarrow\mathrm{GA_{34}}$, $\mathrm{GA_1}\rightarrow\mathrm{GA_8}$, $\mathrm{GA_9}\rightarrow\mathrm{GA_{51}}$, $\mathrm{GA_{20}}\rightarrow\mathrm{GA_{29}}$).
- Other routes include epoxidation by the P450 enzyme CYP714D1 (ELONGATED UPPERMOST INTERNODE, EUI) in rice and methylation by GA methyltransferases (GAMT).

```mermaid
flowchart TD
    subgraph Plastid
        GGPP["GGPP"] -->|"CPS"| CPP["ent-copalyl diphosphate"]
        CPP -->|"KS"| KAU["ent-kaurene"]
    end
    subgraph ER["ER membrane"]
        KAU -->|"KO (CYP701)"| KA["ent-kaurenoic acid"]
        KA -->|"KAO (CYP88)"| GA12["GA12 (C20)"]
    end
    subgraph Cytosol
        GA12 -->|"GA20ox (3 steps)"| GA9["GA9 (C19)"]
        GA9 -->|"GA3ox"| GA4["GA4 (bioactive)"]
        GA12 -->|"13-hydroxylase (CYP714)"| GA53["GA53 (C20)"]
        GA53 -->|"GA20ox (3 steps)"| GA20["GA20 (C19)"]
        GA20 -->|"GA3ox"| GA1["GA1 (bioactive)"]
        GA4 -->|"GA2ox"| GA34["GA34 (inactive)"]
        GA1 -->|"GA2ox"| GA8["GA8 (inactive)"]
        GA9 -->|"GA2ox"| GA51["GA51 (inactive)"]
        GA20 -->|"GA2ox"| GA29["GA29 (inactive)"]
    end
```

**Sites of Synthesis and Transport**

- Bioactive GA is made mainly in rapidly growing tissue: shoot apices, young leaves, developing seeds, elongating internodes, root tips, and anthers.
- Precursors such as $\mathrm{GA_{12}}$ are mobile and move over long distances in the xylem and phloem.
- Transport across membranes uses members of the NITRATE TRANSPORTER1/PEPTIDE TRANSPORTER family (e.g., NPF3) and the SWEET transporters (e.g., SWEET13 and SWEET14) in *Arabidopsis*.
- Local synthesis and transport together create GA gradients, for example in the root endodermis and in elongating internodes.

### Perception and Signal Transduction

**GID1 receptor**

GIBBERELLIN INSENSITIVE DWARF1 (GID1) is a soluble nuclear receptor with a fold similar to hormone-sensitive lipase but no catalytic activity. Rice has one *GID1*, and *Arabidopsis* has three (*GID1a*, *GID1b*, *GID1c*). Binding of a bioactive GA in the pocket causes an N-terminal lid to close over it, creating a surface that binds DELLA proteins.

**DELLA proteins**

DELLA proteins are a subfamily of the GRAS family of nuclear regulators. They are named for a conserved N-terminal DELLA motif, which sits beside a TVHYNP motif. Both are needed for GID1 binding, and the C-terminal GRAS domain mediates interaction with other proteins.

| Species | DELLA gene(s) |
| --- | --- |
| *Arabidopsis thaliana* | *GAI*, *RGA*, *RGL1*, *RGL2*, *RGL3* |
| Rice | *SLR1* |
| Barley | *SLN1* |
| Wheat | *Rht-B1*, *Rht-D1* |
| Maize | *D8*, *D9* |

**Signaling sequence**

1. When GA is low, DELLAs accumulate and repress growth.
2. When GA is high, GA binds GID1, which then binds the DELLA N-terminus, forming the GA–GID1–DELLA complex.
3. The complex is recognized by the F-box protein SLY1 (*Arabidopsis*) or GID2 (rice), a subunit of an SCF E3 ubiquitin ligase.
4. The ligase polyubiquitinates DELLA, which the 26S proteasome then degrades.
5. Growth-related transcription factors are released and gene expression changes.

(An F-box protein is the substrate-recognition subunit of an SCF-type E3 ubiquitin ligase. The ligase tags target proteins with ubiquitin chains, marking them for proteasomal degradation.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" role="img" aria-labelledby="ga-svg-title">
<title id="ga-svg-title">Gibberellin Signaling Switch (svg_diagram)</title>
<rect width="760" height="440" fill="#ffffff" />
<text x="380" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#222222">Gibberellin Signaling Switch (svg_diagram)</text>
<rect x="20" y="50" width="350" height="370" rx="10" fill="#f5f7fa" stroke="#9aa5b1" />
<text x="195" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Low GA: DELLA active</text>
<text x="195" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">DELLA accumulates and binds</text>
<text x="195" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">transcription factors (PIFs, BZR1)</text>
<rect x="145" y="165" width="100" height="45" rx="8" fill="#7fb2e5" stroke="#2f5f8f" />
<text x="195" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">DELLA</text>
<rect x="145" y="210" width="100" height="42" rx="8" fill="#f9c784" stroke="#a66a14" />
<text x="195" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">PIF</text>
<line x1="195" y1="252" x2="195" y2="318" stroke="#333333" stroke-width="2" stroke-dasharray="5,4" />
<text x="195" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="20" font-weight="bold" fill="#c0392b">X</text>
<line x1="50" y1="330" x2="340" y2="330" stroke="#333333" stroke-width="4" />
<text x="195" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">growth-gene promoter</text>
<text x="195" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#c0392b">Growth genes OFF</text>
<rect x="390" y="50" width="350" height="370" rx="10" fill="#f5f7fa" stroke="#9aa5b1" />
<text x="565" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">High GA: DELLA degraded</text>
<circle cx="430" cy="118" r="17" fill="#8ad18a" stroke="#2d7a2d" />
<text x="430" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">GA</text>
<text x="458" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" fill="#222222">+</text>
<rect x="472" y="98" width="70" height="40" rx="8" fill="#c9a7e8" stroke="#6b3f94" />
<text x="507" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">GID1</text>
<text x="558" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" fill="#222222">+</text>
<rect x="572" y="98" width="90" height="40" rx="8" fill="#7fb2e5" stroke="#2f5f8f" />
<text x="617" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">DELLA</text>
<line x1="565" y1="142" x2="565" y2="166" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="485" y="168" width="160" height="34" rx="8" fill="#e8e8a8" stroke="#8a8a20" />
<text x="565" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">SCF(SLY1/GID2) + Ub</text>
<line x1="565" y1="204" x2="565" y2="226" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="485" y="228" width="160" height="34" rx="8" fill="#f2a0a0" stroke="#a03030" />
<text x="565" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">26S proteasome</text>
<text x="565" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">DELLA destroyed, PIF released</text>
<rect x="525" y="300" width="80" height="38" rx="8" fill="#f9c784" stroke="#a66a14" />
<text x="565" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">PIF</text>
<line x1="565" y1="338" x2="565" y2="360" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="410" y1="368" x2="720" y2="368" stroke="#333333" stroke-width="4" />
<text x="565" y="390" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">growth-gene promoter</text>
<text x="565" y="410" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#2d7a2d">Growth genes ON</text>
</svg>

**DELLA as a signaling hub**

DELLAs lack a DNA-binding domain. They regulate transcription by binding other proteins:

- Binding PHYTOCHROME-INTERACTING FACTORS (PIF3, PIF4) blocks their DNA binding, which restrains hypocotyl elongation.
- Binding BZR1 links GA to brassinosteroid signaling.
- Binding JAZ repressors and MYC2 links GA to jasmonate signaling.
- Binding other transcription factors, including SPL proteins and ARFs, links GA to flowering and auxin signaling.

Post-translational modifications also tune DELLA activity. In *Arabidopsis*, SPINDLY (SPY, an O-fucosyltransferase) and SECRET AGENT (SEC, an O-GlcNAc transferase) modify DELLA, and the relative effect of each modification is still an active research area.

### Feedback Regulation

GA levels are held within a narrow range by feedback on pathway genes.

```mermaid
flowchart LR
    GAB["Bioactive GA"] -->|"binds"| GID["GID1"]
    GID -->|"promotes degradation"| DEL["DELLA"]
    DEL -->|"activates transcription"| BIO["GA20ox / GA3ox / GID1 genes"]
    BIO -->|"synthesis"| GAB
    GAB -->|"feed-forward induction"| DEAC["GA2ox genes"]
    DEAC -->|"deactivation"| GAB
```

- **Negative feedback:** High bioactive GA lowers *GA20ox*, *GA3ox*, and *GID1* transcription. Low GA, or a DELLA that cannot be degraded, raises their transcription.
- **Feed-forward:** High GA raises *GA2ox* transcription.
- **Other inputs:** Auxin promotes *GA20ox* and *GA3ox* and represses *GA2ox*. Light (phytochrome), cold, temperature, and stress also modify GA pathway gene expression.

A simplified first-order model of active GA concentration treats synthesis as a constant rate and deactivation as proportional to concentration:

$$\frac{d[\mathrm{GA}]}{dt} = v_{syn} - k_{deg}[\mathrm{GA}]$$

At steady state:

$$[\mathrm{GA}]_{ss} = \frac{v_{syn}}{k_{deg}}$$

The cellular response is often described conceptually by a Hill-type dose–response function:

$$R = R_{max}\frac{[\mathrm{GA}]^{n}}{K_{0.5}^{n}+[\mathrm{GA}]^{n}}$$

Here $R$ is the response, $K_{0.5}$ is the concentration giving half-maximal response, and $n$ is a cooperativity coefficient. These models are conceptual simplifications. Real dynamics include feedback and tissue-specific transport.

**Example: Steady-State Effect of Altering GA Enzymes**

The code below uses illustrative, arbitrary parameter values (not measured data).

```python
scenarios = {
    "wild type":             (10.0, 0.5),   # (v_syn in nM/h, k_deg in 1/h)
    "GA2ox overexpression":  (10.0, 2.0),   # faster deactivation
    "GA20ox overexpression": (40.0, 0.5),   # faster synthesis
}

for name, (v, k) in scenarios.items():
    print(f"{name:<22} steady-state GA = {v/k:6.1f} nM")
```

**Output**



```
wild type              steady-state GA =   20.0 nM
GA2ox overexpression   steady-state GA =    5.0 nM
GA20ox overexpression  steady-state GA =   80.0 nM
```

This matches the known direction of effects. Overexpressing *GA2ox* gives GA-deficient dwarf plants, and overexpressing *GA20ox* gives taller plants with elevated GA. In real plants, feedback dampens the second change.

### Physiological Roles

**Seed germination and dormancy**

- GA counteracts abscisic acid (ABA), and the GA:ABA balance helps determine whether a seed germinates.
- In cereals, the embryo releases GA, which acts on the aleurone layer. The GA signal induces the transcription factor GAMYB, which activates $\alpha$-amylase and other hydrolase genes. These mobilize starch in the endosperm to feed the seedling.
- In *Arabidopsis* and tomato, GA weakens the tissues covering the embryo (endosperm cap, testa) and promotes radicle emergence through cell-wall remodeling enzymes such as expansins and xyloglucan endotransglucosylases/hydrolases.
- Cold stratification and light (via phytochrome) can induce *GA3ox* expression. *GA*-deficient *Arabidopsis ga1-3* mutants do not germinate without exogenous GA.

**Stem and internode elongation**

- GA promotes both cell elongation and cell division in internodes.
- Removing DELLA repression releases growth-promoting transcription factors, increases expression of cell-wall loosening genes, and aligns cortical microtubules transversely.
- In rosette plants, GA triggers bolting, the rapid elongation of the flowering stem.
- Mendel's tall/dwarf pea trait corresponds to the *Le* gene, which encodes GA $3\beta$-hydroxylase (GA3ox).

**Root growth**

GA signaling in the root endodermis is sufficient to control root elongation. Endodermal DELLA degradation permits growth of the whole organ.

**Flowering**

- In *Arabidopsis*, the GA pathway is required for flowering under short days. *ga1-3* mutants do not flower without applied GA under those conditions.
- GA activates flowering genes such as *LEAFY* and *SOC1*, partly through SPL transcription factors, and through GAMYB-related regulation.
- The effect is species-dependent. In many fruit trees (e.g., apple, citrus), GA instead inhibits floral induction.

**Fruit set and development**

- Auxin and GA together promote fruit growth. GA applied to unpollinated ovaries can induce parthenocarpic (seedless) fruit in species such as tomato and grape.
- GA also affects fruit size and shape.

**Sex expression and male fertility**

- GA is needed for stamen development, filament elongation, and pollen formation in many species, including *Arabidopsis* and rice.
- Effects on sex determination are species-specific. GA promotes male flowers in cucurbits such as cucumber, while GA-deficient maize mutants (*dwarf1* type) show anthers developing in the ear.

**Phase change**

GA treatment can induce or maintain the juvenile phase. In English ivy (*Hedera helix*), applying GA to the adult form can revert it toward juvenile morphology.

**Tuberization**

GA generally suppresses potato tuber formation.

**Stress responses**

Salt, cold, and other stresses can lower bioactive GA or raise DELLA accumulation, restricting growth. Surviving plants trade growth for stress tolerance.

### Crosstalk with Other Hormones

| Hormone | Interaction with GA |
| --- | --- |
| Auxin | Promotes GA biosynthesis (induces *GA20ox*, *GA3ox*) and represses deactivation. Auxin can also stabilize or promote GA response in some contexts. |
| ABA | Antagonistic in seed dormancy and germination. ABA promotes dormancy, GA promotes germination. |
| Ethylene | Often reduces growth through DELLA stabilization. The interaction is context-dependent. |
| Cytokinin | Often antagonistic in meristem function. GA reduces *KNOX* gene activity in leaf primordia. |
| Brassinosteroids | Synergistic in elongation. BZR1 and DELLA proteins interact directly. |
| Jasmonate | DELLA and JAZ compete for MYC2 binding, linking growth and defense. |

### Evolution

- The GA biosynthetic pathway in plants is derived from the general diterpenoid pathway.
- A GID1–DELLA signaling module with GA perception is present in lycophytes such as *Selaginella* and in seed plants. Mosses such as *Physcomitrium* lack a canonical GA-regulated GID1–DELLA response, though they have DELLA-like proteins and produce *ent*-kaurene-derived compounds.
- Fungi and some bacteria produce GAs through independent evolutionary routes. *Fusarium fujikuroi* uses a bifunctional CPS/KS enzyme and cytochrome P450 monooxygenases for later steps in place of the plant 2-ODDs. Some nitrogen-fixing bacteria such as *Bradyrhizobium japonicum* have GA biosynthesis operons.

### Genetic and Mutant Analysis

Phenotypic classes help assign a gene to biosynthesis, perception, or repression.

| Mutant | Gene / lesion | Class | Typical phenotype | Rescued by exogenous GA? |
| --- | --- | --- | --- | --- |
| *ga1-3* (*Arabidopsis*) | *CPS* null | Biosynthesis | Severe dwarf, dark green, non-germinating, late flowering, male sterile | Yes |
| *ga20ox1* (*Arabidopsis*) | *GA20ox* reduced | Biosynthesis | Semi-dwarf | Yes |
| *sd1* (rice) | *GA20ox2* | Biosynthesis | Semi-dwarf (Green Revolution allele) | Yes |
| *le* (pea) | *GA3ox1* | Biosynthesis | Dwarf | Yes |
| *gid1* (rice, *Arabidopsis* triple) | Receptor | Perception | Severe dwarf, elevated GA | No |
| *sly1* / *gid2* | F-box | Perception | Dwarf, DELLA accumulates | No |
| *gai-1* (*Arabidopsis*), *Rht-B1b* / *Rht-D1b* (wheat) | Mutated DELLA motif | Stable DELLA (gain-of-function) | Dwarf | No |
| *rga*, *gai-t6*, *slr1* | DELLA loss-of-function | Constitutive response | Tall, slender, partial suppression of GA-deficient phenotypes | Not applicable |

Behavior varies by species, allele, and growth conditions.

### Experimental Methods

**Classical bioassays**

- Dwarf rice microdrop assay (Tan-ginbozu).
- Dwarf pea and dwarf maize (*d1*) assays.
- Barley aleurone $\alpha$-amylase assay.
- Lettuce or cucumber hypocotyl elongation assays.

**Chemical analysis**

LC-MS/MS with isotope-labeled internal standards is the standard approach for quantifying GAs. Earlier work used GC-MS after derivatization.

**Molecular and imaging tools**

- Translational reporters such as GFP–RGA visualize DELLA stability. Fluorescence disappears as GA signaling increases.
- FRET-based GA biosensors (e.g., the GPS family) visualize GA gradients in living tissue.
- Chemical genetics uses biosynthesis inhibitors to phenocopy GA deficiency.

**Biosynthesis inhibitors**

| Inhibitor | Target |
| --- | --- |
| Chlormequat chloride (CCC) | Early cyclization (CPS and related) |
| Paclobutrazol, uniconazole | KO (P450) |
| Prohexadione-Ca, trinexapac-ethyl | 2-ODDs (late steps) |

Inhibited plants are rescued by GA application, which distinguishes biosynthesis defects from signaling defects.

### Agricultural and Commercial Applications

- **Seedless grapes:** $\mathrm{GA_3}$ sprays enlarge berries and loosen clusters in seedless table-grape cultivars.
- **Malting:** Barley treated with GA accelerates enzyme production and malting.
- **Sugarcane:** GA application can increase stalk elongation and yield.
- **Citrus, pears, and cherries:** GA is used for fruit set, size, firmness, and delaying rind senescence.
- **Celery and artichoke:** GA promotes elongation and bolting-related traits.
- **Growth retardants:** Inhibitors reduce lodging in cereals and control height in ornamentals. Paclobutrazol is also used to manage flowering in some fruit crops such as mango.
- **Industrial production:** $\mathrm{GA_3}$ is produced commercially by submerged fermentation of *Fusarium fujikuroi*.

**The Green Revolution**

- In wheat, the *Rht-B1b* and *Rht-D1b* alleles encode DELLA proteins with altered N-termini that resist GA-triggered degradation. They cause semi-dwarf stature, reduced lodging, and higher harvest index, and trace to the Norin 10 lineage.
- In rice, the *sd1* semi-dwarf allele (loss-of-function *GA20ox2*, e.g., in the cultivar IR8) lowers GA synthesis.
- Trade-off: reduced stature is helpful in high-input agriculture, but DELLA-stabilizing alleles can also affect seedling emergence and nitrogen response. Magnitude varies by genetic background.

### Common Misconceptions

- **"GA only promotes elongation."** GA also regulates germination, flowering, fruit development, and male fertility. Effects are species-specific.
- **"More GA is always better."** Excess GA causes weak, lodging-prone growth. GA2ox and feedback keep levels in a narrow range.
- **"DELLA proteins bind DNA."** They do not. They act by protein–protein interaction with transcription factors and chromatin regulators.
- **"GA-insensitive means GA-deficient."** Insensitive mutants (*gid1*, *gai-1*) are not rescued by GA. Deficient mutants (*ga1-3*, *le*) are rescued.

**Conclusion**

Gibberellins form a hormone family whose activity is set by a compartmentalized biosynthetic pathway (CPS/KS, KO/KAO, GA20ox/GA3ox), inactivated by GA2ox, and read out by the GID1–DELLA–SCF module. This mechanism removes a growth repressor in response to GA, integrates light, temperature, and other hormones through DELLA, and underpins both normal development and crop improvement.

**Related Topics**

- DELLA-interacting transcription factors (PIFs, BZR1, SPL, MYC2)
- The ubiquitin–proteasome system and SCF E3 ligases in plant signaling
- Abscisic acid and seed dormancy
- Auxin–GA crosstalk in elongation
- Brassinosteroid signaling
- Phytochrome signaling and photomorphogenesis
- Seed germination and the GA:ABA balance
- Vernalization and the flowering pathways of *Arabidopsis*
- Plant growth regulators and growth retardants in horticulture
- Biosynthesis and signaling evolution in non-seed plants