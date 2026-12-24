## Mediator Complex


### Introduction and Scope

The **Mediator complex** is a large, evolutionarily conserved, multisubunit coactivator (and, in some contexts, corepressor) that functions as a molecular bridge between sequence-specific transcription factors (TFs) bound at enhancers and promoters and the RNA polymerase II (Pol II) transcription machinery. It does not bind specific DNA sequences on its own. Instead, it integrates regulatory signals from DNA-bound activators and repressors and transmits them to the preinitiation complex (PIC), where it influences PIC assembly, Pol II initiation, promoter escape, pausing, and elongation.

Mediator was first identified in budding yeast (*Saccharomyces cerevisiae*) through genetic and biochemical studies of the Pol II holoenzyme and of factors required for activator-dependent transcription in reconstituted systems. Metazoan Mediator was independently purified under several names (TRAP, SMCC, ARC, DRIP, NAT, CRSP), which were later recognized as the same complex.

Quantitative values in this material (subunit counts, molecular weights, residence times, fold-effects) vary with species, cell type, purification method, and assay, and should be read as representative rather than universal. Structural and mechanistic details continue to be refined, and claims with incomplete evidence are labeled.

**Key Points**

- Mediator is a ~1.2 MDa (yeast, ~25 subunits) to ~1.4 MDa (human, up to ~30 subunits) complex organized into **head, middle, tail**, and a dissociable **CDK8 kinase module (CKM)**.
- The tail module contacts activators, and the head and middle modules contact Pol II and general transcription factors (GTFs), forming the physical bridge.
- Mediator stimulates PIC assembly, stabilizes TFIIH and the CDK7 kinase interaction with Pol II, promotes phosphorylation of the Pol II C-terminal domain (CTD), and participates in pause release.
- Mediator is required for transcription of most protein-coding genes by Pol II in yeast and for much of the transcriptome in metazoans, though subunit-specific dependencies vary widely.
- Mediator is concentrated at super-enhancers and is central to enhancer–promoter communication.
- Mutations in Mediator subunits cause developmental disorders and cancers, and Mediator-associated kinases (CDK8/CDK19) are therapeutic targets.

### Discovery and Historical Context

| Period | Development |
| --- | --- |
| 1990 | Kelleher, Flanagan, and Kornberg described a yeast activity ("mediator") required for activator-dependent transcription in a reconstituted system |
| Early 1990s | Genetic screens for suppressors of CTD truncation (SRB genes) identified components that associate with Pol II |
| 1994 | A Pol II holoenzyme containing SRB proteins and other factors was described in yeast |
| Late 1990s | Purification of metazoan complexes (TRAP, SMCC, ARC, DRIP, CRSP) and recognition of their relation to yeast Mediator |
| 2000s | Electron microscopy defined head, middle, and tail modules; CKM characterized as a regulatory module |
| 2010s–2020s | X-ray crystallography and cryo-EM defined architecture of Mediator, the Mediator–Pol II interaction, and Mediator within the PIC |
| 2010s onward | Role in super-enhancers, enhancer–promoter looping, and phase-separated condensates investigated |

A unified nomenclature for metazoan subunits (MED1 through MED31, plus CDK8, CCNC, MED12, and MED13) was adopted to replace the earlier, inconsistent names.

### Architecture and Subunit Composition

#### Modular Organization

Mediator is organized into four modules:

| Module | Approximate role | Representative human subunits |
| --- | --- | --- |
| **Head** | Contacts Pol II (particularly the Rpb3/Rpb11 region and the CTD), TFIIB, and TBP | MED6, MED8, MED11, MED17, MED18, MED19, MED20, MED22, MED30 |
| **Middle** | Structural scaffold; contacts Pol II and head module; communicates conformational changes | MED1, MED4, MED7, MED9, MED10, MED21, MED31 |
| **Tail** | Binds activators and repressors (sequence-specific TFs); varies most between species | MED2, MED3, MED5, MED14, MED15, MED16, MED23, MED24, MED25, MED27, MED29 |
| **CDK8 kinase module (CKM)** | Reversibly associates with Mediator; mainly regulatory | CDK8 (or CDK19), cyclin C (CCNC), MED12 (or MED12L), MED13 (or MED13L) |

Assignment of some subunits to modules varies between publications, because MED1 is sometimes grouped with the middle module (and sometimes with the tail), and MED14 acts as a structural backbone connecting modules. MED14 is among the subunits spanning the complex, and it is important for architectural integrity.

#### Core Mediator versus Mediator–CKM

- **Core Mediator** (head, middle, tail) engages Pol II and is generally associated with transcriptional activation.
- The **CKM** can bind core Mediator in a mutually exclusive manner with Pol II. In structural models, the CKM occupies a position that sterically hinders Pol II engagement, supporting a model in which CKM-bound Mediator is held in an inactive or poised state. The CKM also has kinase-dependent and kinase-independent functions that can be activating or repressive depending on context.

#### Subunit Features

- **MED1**: Binds nuclear receptors (for example thyroid hormone receptor, estrogen receptor, PPARγ) through LXXLL motifs. It is a frequent marker of Mediator occupancy in ChIP experiments.
- **MED12**: Activates CDK8 kinase activity within the CKM. Recurrent mutations in exon 1 and 2 are found in uterine leiomyomas, and MED12 mutations occur in other tumors and in X-linked intellectual disability syndromes (for example FG syndrome, Lujan syndrome, Opitz–Kaveggia).
- **MED14**: Structural spine linking the head, middle, and tail modules.
- **MED15** (ARC105): Contains activation-domain-binding KIX-like domains that contact activators including SREBP, Gal4, and Gcn4 (in yeast, Gal11).
- **MED17**: Head subunit with a prominent interface with Pol II.
- **MED23, MED25, MED16, MED24**: Tail subunits contacting specific TFs (for example MED25 binds VP16 and ATF6α, MED23 contacts ELK1 and other factors).
- **MED26**: Contributes to Mediator interaction with elongation factors (for example the super elongation complex) in some contexts.
- **MED30**: Metazoan-specific subunit with a role in head module stability.

Subunit specificity for interaction with TFs is one reason that Mediator can have different effects at different genes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" role="img">
<title>Mediator complex modular architecture (svg_diagram)</title>
<rect x="0" y="0" width="780" height="400" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Mediator modular architecture (svg_diagram)</text>
<rect x="250" y="44" width="280" height="50" rx="8" fill="#e1d5f5" stroke="#555555" />
<text x="390" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Pol II + GTFs (TFIID, TFIIB, TFIIH, TFIIF, TFIIE)</text>
<text x="390" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Preinitiation complex at promoter</text>
<rect x="290" y="124" width="200" height="44" rx="8" fill="#cfe8ff" stroke="#333333" />
<text x="390" y="143" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Head module</text>
<text x="390" y="159" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">MED6, 8, 11, 17, 18, 19, 20, 22, 30</text>
<rect x="290" y="176" width="200" height="44" rx="8" fill="#d7f5d0" stroke="#333333" />
<text x="390" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Middle module</text>
<text x="390" y="211" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">MED1, 4, 7, 9, 10, 21, 31</text>
<rect x="290" y="228" width="200" height="44" rx="8" fill="#ffe0b2" stroke="#333333" />
<text x="390" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tail module</text>
<text x="390" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">MED2, 3, 5, 14, 15, 16, 23, 24, 25, 27, 29</text>
<rect x="560" y="150" width="190" height="70" rx="8" fill="#f8cfcf" stroke="#333333" />
<text x="655" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CDK8 kinase module</text>
<text x="655" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">CDK8/19, Cyclin C,</text>
<text x="655" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">MED12, MED13</text>
<line x1="490" y1="198" x2="560" y2="190" stroke="#333333" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="390" y1="94" x2="390" y2="124" stroke="#333333" stroke-width="2" />
<line x1="390" y1="272" x2="390" y2="300" stroke="#333333" stroke-width="2" />
<rect x="230" y="300" width="320" height="40" rx="8" fill="#fff3b0" stroke="#333333" />
<text x="390" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Activators and repressors bound at enhancers / UAS</text>
<text x="390" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Tail binds TFs; head and middle bind Pol II and GTFs; CKM binds reversibly</text>
</svg>

### Structure and Conformational Dynamics

- **Overall shape**: Early negative-stain EM showed an elongated, modular structure. Cryo-EM and crystallography have since resolved much of yeast and human core Mediator at near-atomic resolution, as well as Mediator–Pol II and Mediator–PIC assemblies.
- **Flexibility**: Mediator is intrinsically flexible. The tail module is conformationally variable, and Mediator undergoes large rearrangements upon binding Pol II, reported as a change from an extended to a more compact arrangement. Many Mediator subunits contain **intrinsically disordered regions (IDRs)**, which contribute to multivalent interactions with activation domains.
- **Interaction with Pol II**: The head and middle modules wrap around the Pol II stalk (Rpb4/Rpb7) and the CTD-proximal region, with the CTD thought to thread into a cleft between the head and middle modules. Structures of Mediator–PIC place the complex between the TF-binding platform and the Pol II–TFIIH region.
- **Interaction with TFIIH**: Mediator stimulates TFIIH-mediated phosphorylation of the CTD at Ser5, and Mediator contacts have been observed with the TFIIH kinase module (CDK7–cyclin H–MAT1).
- **Interaction with TFIID**: Mediator associates with TFIID in some contexts, and structural work indicates contacts between Mediator and TFIID subunits within PIC assemblies.

### Molecular Functions

#### Bridging Activators to the Basal Machinery

The tail module binds activation domains (ADs) of TFs, often through multivalent, fuzzy interactions with disordered ADs rather than classical lock-and-key binding. Mediator contacts multiple ADs simultaneously and transmits their combined signal to Pol II and GTFs, so it acts as an integrator for combinatorial control.

#### Stimulation of PIC Assembly and Initiation

Mediator stimulates basal transcription in reconstituted systems and strongly enhances activator-dependent transcription. It promotes PIC assembly and stabilizes the Pol II–TFIIB–TFIIF complexes at promoters. In many experimental models, the stimulation can be represented as an increase in the effective on-rate of PIC formation. A simple recruitment model gives the probability of an active promoter as:

$$P_{active} = \frac{\dfrac{[Pol]}{K_{Pol}}\left(1 + \omega\,\theta_{Med}\right)}{1 + \dfrac{[Pol]}{K_{Pol}}\left(1 + \omega\,\theta_{Med}\right)}$$

where $[Pol]$ is the effective Pol II concentration, $K_{Pol}$ is the Pol II–promoter dissociation constant, $\theta_{Med}$ is the fractional occupancy of the promoter-proximal region by activator-bound Mediator, and $\omega$ is the cooperativity factor of Mediator-mediated recruitment. This is a simplified equilibrium representation, and real transcription involves kinetic steps and energy-consuming processes.

#### CTD Phosphorylation and Promoter Escape

Mediator interacts with the Pol II CTD, which consists of repeats of the heptad YSPTSPS (52 repeats in human Pol II, 26 in yeast). Mediator stimulates CDK7-mediated phosphorylation of Ser5 (promoter clearance and capping enzyme recruitment) and is functionally linked to Ser2 phosphorylation by P-TEFb (CDK9) during pause release.

$$\text{CTD heptad: } Y_1S_2P_3T_4S_5P_6S_7$$

#### Pause Release and Elongation

In metazoans, Mediator can recruit or stimulate P-TEFb, the super elongation complex (SEC), and BRD4-associated factors, and it is enriched at promoters with paused Pol II. MED26 has been implicated in switching between initiation-associated and elongation-associated factor binding. Mediator influences several steps, and the weighting of each step is gene-specific.

#### Chromatin-Level Functions

- **Enhancer–promoter communication**: Mediator and cohesin co-occupy enhancers and promoters, and the cohesin loader NIPBL has been reported to associate with Mediator, linking Mediator to cohesin-dependent E–P looping. The extent to which Mediator causes versus follows looping varies by locus.
- **Histone modification crosstalk**: Mediator interacts with histone acetyltransferases and methyltransferases (for example p300/CBP, MLL) and responds to chromatin state.
- **RNA processing and 3D organization**: Mediator has been linked to splicing factor recruitment, non-coding RNA activity, and nuclear organization in some systems.

#### Regulation by the CDK8 Kinase Module

The CKM modulates Mediator in several ways:

- **Steric exclusion** of Pol II from Mediator in structural models.
- **Phosphorylation by CDK8/CDK19** of TFs (for example STAT1 at Ser727, SMADs, NOTCH intracellular domain, SREBP, MYC-related factors), of Mediator subunits (for example MED12/MED13 and tail components), of histone H3 (Ser10), and of Pol II CTD in some contexts.
- **Context-dependent outputs**: CDK8 can promote activation of signal-responsive genes (serum response, hypoxia, p53, Wnt/β-catenin, TGF-β/SMAD, interferon/STAT) and can also repress, depending on target genes and cell type.
- **Regulation of the kinase module**: MED12 binding is required for CDK8 activation, and MED13 mediates the physical association with core Mediator. Cyclin C and CDK8 abundance and MED13 turnover through the SCF-Fbw7 ubiquitin ligase influence CKM occupancy.

### Mediator in Transcriptional Programs

#### Activation by Specific Pathways

| Pathway or factor | Mediator subunit link | Outcome |
| --- | --- | --- |
| Nuclear receptors (TR, ER, PPARγ, VDR) | MED1 via LXXLL motifs | Ligand-dependent gene activation |
| p53 | MED17 and others | Stress-response gene activation |
| SREBP | MED15 | Lipid biosynthesis genes |
| Heat shock factor (HSF) | MED12, MED23, and others | Heat shock response |
| ATF6α | MED25 | Unfolded protein response genes |
| VP16 (viral activator) | MED25, MED17 | Strong activation used as a model |
| Gal4 (yeast) | Gal11/MED15 | Galactose gene induction |
| Wnt/β-catenin | MED12, MED13 | Pathway-specific activation |
| NF-κB, STATs, SMADs | Multiple, including CDK8-dependent phosphorylation | Inflammatory and developmental signaling |

#### Super-Enhancers and Cell Identity

Mediator, together with BRD4, H3K27ac, and master TFs (for example OCT4, SOX2, NANOG in embryonic stem cells), is exceptionally enriched at **super-enhancers** associated with cell-identity genes. MED1 and BRD4 ChIP-seq signals have been used to define super-enhancers, and these elements are often sensitive to perturbation of Mediator or BET proteins. The classification is based on a ranked signal threshold and is operational, so whether super-enhancers function qualitatively differently from clusters of typical enhancers is debated.

#### Condensate Model

Mediator and BRD4, together with TF activation domains (IDRs), have been reported to form **liquid-like condensates** at super-enhancers in vitro and in cells. In this model, multivalent weak interactions among IDRs concentrate transcriptional machinery. The model is influential but contested, and key questions include whether condensate formation is necessary for transcription and how to distinguish phase separation from other forms of high-local-concentration clustering [Unverified as a general mechanism].

```mermaid
flowchart TD
    A["Activator TFs bind enhancer"] --> B["Tail module contacts activation domains"]
    B --> C["Mediator recruited to enhancer"]
    C --> D["Cohesin / NIPBL and looping bring enhancer near promoter"]
    D --> E["Head and middle modules engage Pol II and GTFs"]
    E --> F["PIC assembly stabilized; TFIIH kinase stimulated"]
    F --> G["CTD Ser5 phosphorylation; promoter escape"]
    G --> H["Pol II pauses (NELF/DSIF)"]
    H --> I["P-TEFb / SEC / BRD4 recruitment and pause release"]
    I --> J["Productive elongation"]
```

### Mediator Cycle at Promoters

A model, derived from yeast and metazoan data, describes Mediator behavior over the course of a transcription cycle:

1. **Recruitment**: Activator-bound enhancers recruit Mediator, often as a Mediator–CKM complex.
2. **CKM dissociation** (in many models): Removal or repositioning of the CKM exposes the Pol II interaction surface.
3. **PIC engagement**: Core Mediator engages Pol II and GTFs, forming a stable PIC.
4. **Initiation and escape**: CTD phosphorylation causes Pol II to disengage from Mediator and move into elongation.
5. **Scaffold persistence**: Mediator and some GTFs may remain at the promoter as a scaffold for reinitiation (the "scaffold" model), which accelerates subsequent rounds.

This model is a framework supported by multiple lines of evidence, and the persistence of Mediator after initiation and the order of CKM exchange vary by system.

### Evolution and Species Variation

| Feature | Yeast (*S. cerevisiae*) | Metazoans (human) |
| --- | --- | --- |
| Subunit number | ~25 | ~30 (with paralogs) |
| Size | ~1.2 MDa | ~1.4 MDa |
| Tail module | Smaller, with fewer TF-binding subunits | Larger, with additional subunits (MED25, MED26, MED30) and expanded TF interactions |
| Paralogs | Few | CDK8/CDK19, MED12/MED12L, MED13/MED13L, MED1-related variants |
| Essential subunits | Many (head, middle) essential; tail subunits largely nonessential | Many essential for development; variable by subunit |
| Global dependence | Mediator depletion reduces transcription of most Pol II genes | Context-dependent, with strong effects at enhancer-driven and inducible genes |

Core subunits of the head and middle modules are conserved across eukaryotes, whereas the tail and CKM show greater divergence, consistent with species-specific regulatory architectures.

### Experimental Approaches

| Method | Application |
| --- | --- |
| ChIP-seq, CUT&RUN, CUT&Tag for MED1, MED12, MED23, CDK8 | Genome-wide Mediator occupancy; super-enhancer identification |
| Affinity purification with mass spectrometry | Subunit composition, associated factors |
| Cryo-EM and X-ray crystallography | Mediator architecture, Mediator–Pol II and Mediator–PIC structures |
| Crosslinking mass spectrometry | Subunit proximity and interactions |
| *In vitro* reconstituted transcription | Mediator requirement, activator-dependent stimulation |
| Degron systems (auxin-inducible degron, dTAG) for MED14, MED1, CDK8 | Acute depletion to separate direct from indirect effects |
| Selective CDK8/19 inhibitors (for example Senexin, cortistatin A, CCT251545 analogs) | Define kinase-dependent functions |
| Nascent transcription assays (PRO-seq, TT-seq, SLAM-seq) | Direct transcriptional effects of Mediator perturbation |
| Single-molecule tracking and live-cell imaging | Mediator residence times, clustering, condensate behavior |
| Hi-C, Micro-C, HiChIP | Effects on E–P contacts and 3D organization |
| Genetic screens and CRISPR knockouts of individual subunits | Subunit-specific functions and dependencies |

Acute degradation of core subunits such as MED14 in mammalian cells has been reported to cause broad reductions in Pol II transcription and Pol II loss at many promoters, and Mediator depletion effects on E–P contacts have been smaller or locus-dependent in several studies, which indicates that function and 3D contact are only partially coupled [details vary by study].

### Disease Relevance

| Subunit or module | Associated conditions |
| --- | --- |
| **MED12** | Uterine leiomyoma (exon 1/2 mutations), breast fibroadenoma, phyllodes tumors, subsets of prostate and other cancers; X-linked syndromes (FG/Opitz–Kaveggia, Lujan–Fryns, Ohdo) |
| **MED13L** | Intellectual disability and congenital heart defects (MED13L haploinsufficiency syndrome) |
| **MED17** | Infantile cerebral and cerebellar atrophy with microcephaly (biallelic mutations) |
| **MED25** | Basel–Vanagait–Smirin–Yosef syndrome; Charcot–Marie–Tooth disease type 2B2 (reported) |
| **MED23** | Intellectual disability (reported) |
| **MED20, MED27, MED11, MED8** | Neurodevelopmental disorders and neurodegeneration (reported in individual families) |
| **MED1, MED15, MED28** | Overexpressed or altered in subsets of breast, prostate, and other cancers |
| **CDK8** | Amplification or overexpression in colorectal cancer, melanoma, and other cancers; oncogenic roles in Wnt/β-catenin-dependent contexts |
| **MED15 and others** | Roles in congenital heart disease (as in DiGeorge-region *MED15* studies) |

Many Mediator-related disease mutations are hypomorphic or affect specific interfaces, which is consistent with the finding that complete loss of core Mediator is incompatible with viability. Genotype–phenotype relationships are complex and often tissue-specific, reflecting subunit-specific interactions with developmental TFs.

**Therapeutic targeting**:

- **CDK8/CDK19 inhibitors** (for example cortistatin A, selective type I and type II inhibitors) have been studied in acute myeloid leukemia, colorectal cancer, and breast cancer models, and several have entered early-phase clinical trials. Reported on-target toxicities in some preclinical studies have limited development, and clinical outcomes remain under investigation.
- **BET inhibitors**, which indirectly affect Mediator-rich super-enhancers, and **p300/CBP inhibitors** act on interacting coactivators.
- Direct targeting of Mediator–activator interfaces (for example MED25–activator interactions) has been explored with small molecules.

### Worked Example: Estimating Mediator-Dependent Stimulation

Consider a promoter in which basal PIC formation has an effective occupancy parameter $a = [Pol]/K_{Pol} = 0.05$. An activator-bound enhancer recruits Mediator with fractional occupancy $\theta_{Med}$, and Mediator increases Pol II recruitment with factor $\omega = 40$. Using the simple recruitment model:

$$P_{active} = \frac{a(1+\omega\theta)}{1+a(1+\omega\theta)}$$

Without Mediator ($\theta = 0$):

$$P_{active} = \frac{0.05}{1.05} \approx 0.0476$$

With $\theta = 0.5$ (so $1+\omega\theta = 21$):

$$P_{active} = \frac{0.05 \times 21}{1 + 0.05\times 21} = \frac{1.05}{2.05} \approx 0.512$$

With $\theta = 0.9$ (so $1+\omega\theta = 37$):

$$P_{active} = \frac{0.05 \times 37}{1 + 0.05 \times 37} = \frac{1.85}{2.85} \approx 0.649$$

```python
def p_active(a, omega, theta):
    x = a * (1 + omega * theta)
    return x / (1 + x)

a, omega = 0.05, 40.0
base = p_active(a, omega, 0.0)

for theta in (0.0, 0.1, 0.5, 0.9, 1.0):
    p = p_active(a, omega, theta)
    print(f"theta = {theta:.1f} -> P_active = {p:.3f} "
          f"(fold over basal = {p / base:5.2f})")
```

**Output**



```
theta = 0.0 -> P_active = 0.048 (fold over basal = 1.00)
theta = 0.1 -> P_active = 0.200 (fold over basal = 4.20)
theta = 0.5 -> P_active = 0.512 (fold over basal = 10.75)
theta = 0.9 -> P_active = 0.649 (fold over basal = 12.51)
theta = 1.0 -> P_active = 0.672 (fold over basal = 12.60)
```

Increasing Mediator occupancy from 0 to 0.5 raises promoter activity about 11-fold, and further increases show saturation because $P_{active}$ approaches 1 as the recruitment term grows. This illustrates how Mediator-mediated recruitment can produce large fold-activation from a weak basal state and why the response saturates. The model assumes equilibrium binding and a single rate-limiting recruitment step, and real promoters involve multiple regulated steps (initiation, escape, pausing) and nonequilibrium dynamics.

### Open Questions and Limits of Current Knowledge

- **Global versus selective requirement**: Acute depletion studies suggest broad requirements for core Mediator for Pol II transcription in some mammalian systems, whereas genetic studies reveal highly gene-specific subunit functions. Reconciling the two views requires distinguishing core structural subunits from TF-specific tail subunits.
- **Mediator as cause versus consequence of looping**: The relationship between Mediator and enhancer–promoter contacts is locus-dependent.
- **Condensate function**: Whether phase separation is required for Mediator function is unresolved.
- **CKM mechanism**: The relative contributions of steric hindrance and kinase activity to repression and activation are context-dependent and still debated.
- **Dynamics**: Single-molecule studies suggest Mediator associates with chromatin transiently (residence times on the order of seconds), which challenges static-scaffold models and supports dynamic exchange.

### Common Misconceptions

- **"Mediator is a sequence-specific DNA-binding protein."** Mediator does not bind specific DNA sequences itself. Its recruitment depends on TFs and other chromatin features.
- **"Mediator is only an activator."** The CKM and some subunits can mediate repression, and Mediator can be both positive and negative regulator depending on context.
- **"Mediator is simply a passive bridge."** Mediator undergoes conformational changes, stimulates kinases, and integrates signals, so it has regulatory functions beyond physical bridging.
- **"All Mediator subunits are equally required everywhere."** Head and middle subunits tend to be essential and broadly required, whereas tail and CKM subunits show more gene- and tissue-specific roles.
- **"Mediator and the Pol II holoenzyme are the same thing."** Early holoenzyme preparations contained Mediator, but Mediator is now defined as a separate, defined complex that associates with Pol II reversibly.
- **"The CDK8 module is always repressive."** CDK8 can activate or repress transcription, depending on the signaling context and target genes.

**Conclusion**

The Mediator complex is a central integrator of eukaryotic transcription, linking enhancer-bound transcription factors to the Pol II machinery through a modular architecture of head, middle, tail, and the dissociable CDK8 kinase module. By contacting activation domains, stabilizing the PIC, stimulating TFIIH and P-TEFb, and associating with cohesin and super-enhancers, Mediator coordinates multiple steps from initiation to pause release. Its subunits show both broad essentiality and gene-specific functions, and mutations in them cause a spectrum of developmental disorders and cancers. Structural biology, acute degradation approaches, and single-molecule imaging continue to refine the understanding of how Mediator functions in dynamic nuclear environments.

**Related Topics**

- Preinitiation complex assembly and general transcription factors (TFIID, TFIIH)
- RNA polymerase II CTD code and phosphorylation
- Promoter-proximal pausing, NELF/DSIF, and P-TEFb pause release
- Enhancer–promoter interactions and chromatin looping
- Super-enhancers and BRD4/BET proteins
- Cohesin, NIPBL, and CTCF in 3D genome organization
- p300/CBP histone acetyltransferases and coactivators
- Combinatorial control and activation domain–coactivator interactions
- Biomolecular condensates and phase separation in transcription
- CDK8/CDK19 signaling and kinase inhibitors in cancer
- Nuclear receptor signaling and coregulators
- Transcriptional bursting and kinetic models of initiation
- Neurodevelopmental disorders linked to Mediator subunit mutations