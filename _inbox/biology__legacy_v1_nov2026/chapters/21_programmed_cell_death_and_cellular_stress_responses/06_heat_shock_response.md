## Heat Shock Response


### Overview

The **heat shock response (HSR)** is a conserved, rapid cellular program that protects against **proteotoxic stress**, meaning conditions that cause proteins to misfold or aggregate. It was first observed as a chromosomal "puffing" pattern in *Drosophila* salivary glands after a temperature rise and is now known to be triggered not only by heat but also by heavy metals, oxidative stress, ethanol, amino acid analogs, proteasome inhibition, and some viral infections.

The core logic is a feedback loop. Misfolded proteins appear, **heat shock transcription factor 1 (HSF1)** is activated, and it induces **heat shock proteins (HSPs)**, most of which are **molecular chaperones** or degradation-related factors. These HSPs refold or remove damaged proteins, and once the load falls, HSPs inhibit HSF1 and the response switches off.

The HSR is a branch of a larger network called **proteostasis** (protein homeostasis). It interacts with cell death pathways: moderate stress induces protective HSPs, while overwhelming stress leads to apoptosis or necrosis. Several HSPs directly inhibit cell death machinery.

### Prerequisites

| Concept | Concise definition | Why it is needed first |
| --- | --- | --- |
| Protein folding | A polypeptide adopts a specific three-dimensional structure determined mainly by its amino acid sequence | The HSR defends folded-state integrity |
| Hydrophobic effect | Nonpolar side chains cluster in the protein interior, away from water | Heat and stress expose these regions, which drives aggregation |
| Protein aggregation | Misfolded proteins stick together through exposed hydrophobic surfaces | Aggregates are the toxic outcome the HSR prevents |
| Molecular chaperone | A protein that assists folding or prevents aggregation of other proteins without being part of the final structure | HSPs are largely chaperones |
| ATP hydrolysis cycle | Many chaperones bind and release substrate in step with ATP binding and hydrolysis | HSP70 and HSP90 work through ATPase cycles |
| Transcription factor and promoter | A transcription factor binds specific DNA sequences to regulate gene expression | HSF1 acts by binding heat shock elements |
| Post-translational modification | Chemical modification of a protein (phosphorylation, acetylation, SUMOylation) that alters its function | HSF1 is regulated by multiple modifications |
| Ubiquitin-proteasome system | Ubiquitin tags proteins for degradation by the proteasome | Terminally damaged proteins are removed this way |
| Autophagy | Lysosomal degradation of cytoplasmic material | Aggregates are cleared by autophagy when refolding fails |
| Apoptosis | Caspase-dependent regulated cell death | HSPs modulate it |

**Learning progression:** We begin with why proteins misfold under stress, since the HSR only makes sense as a response to that problem. Next comes the chaperone cycle, because it is the working part of the response. Only then do we cover how HSF1 senses stress and drives the program, followed by its connection to cell death and disease.

### Concrete Entry Points

**Analogy.** Think of an egg white. Heating it unfolds its proteins, and they clump into a solid mass that cannot reverse. A living cell faces the same chemistry at a smaller scale. The HSR is like a fire-response system: sensors detect smoke (misfolded proteins), the control room (HSF1) dispatches crews (chaperones), and once the smoke clears, the crews themselves signal the control room to stand down.

**Two concrete scenarios.**

1. *Mild heat treatment of cultured cells* (for example 42 °C for 1 hour for many mammalian cell lines): HSP70 mRNA rises rapidly, HSP70 protein accumulates, and the cells become tolerant to a later, otherwise lethal heat dose. This acquired resistance is called **thermotolerance**.
2. *A cell with a misfolding-prone protein, such as polyglutamine-expanded huntingtin:* Aggregates sequester chaperones, the chaperone supply falls, and the cell becomes vulnerable to additional stress.

### Part 1: Why Stress Causes Proteotoxicity

#### Protein Stability Is Marginal

Many proteins are only modestly stable. The folding free energy difference between folded and unfolded states is often on the order of a few to a few tens of kJ/mol, which is small compared with the total of all interactions. [Inference] This means modest perturbations, such as a few degrees of temperature, can shift a meaningful fraction of the population toward unfolded or partially folded states.

The equilibrium between folded (F) and unfolded (U) states is:

$$K = \frac{[U]}{[F]} = e^{-\Delta G/RT}$$

where $\Delta G = G_U - G_F$ is the free energy of unfolding, $R$ is the gas constant, and $T$ is absolute temperature.

**Worked example.** Suppose $\Delta G = +20$ kJ/mol at 310 K. Then $RT = 8.314 \times 310 \approx 2577$ J/mol $= 2.58$ kJ/mol, so $K = e^{-20/2.58} = e^{-7.75} \approx 4.3\times10^{-4}$. About 0.04% of molecules are unfolded at equilibrium. If heat lowers $\Delta G$ to 10 kJ/mol, then $K = e^{-10/2.58} = e^{-3.88} \approx 0.021$, about 2% unfolded, a roughly 50-fold rise. In reality $\Delta G$ is itself temperature dependent, and these values are illustrative, not measured for any particular protein.

#### Consequences of Misfolding

- Exposed hydrophobic patches promote aggregation, which can sequester other proteins.
- Loss of function of essential enzymes and structural proteins.
- Toxic gain of function by oligomers.
- Overload of the proteasome and autophagy systems.
- Membrane damage, mitochondrial dysfunction, and oxidative stress.
- Heat also disrupts membrane fluidity, cytoskeleton, RNA splicing, and translation, so effects are broader than protein misfolding alone.

#### Other Inducers

| Inducer | Mechanism of proteotoxicity |
| --- | --- |
| Heat | Thermal unfolding |
| Heavy metals (cadmium, arsenite) | Bind thiol groups, cause misfolding and oxidative stress |
| Oxidative stress | Oxidation of amino acid side chains |
| Amino acid analogs (for example azetidine-2-carboxylic acid) | Incorporation yields defective proteins |
| Puromycin | Premature chain termination yields truncated proteins |
| Proteasome inhibitors (MG132, bortezomib) | Accumulation of damaged proteins |
| HSP90 inhibitors (geldanamycin, 17-AAG) | Release HSF1 from HSP90 and destabilize client proteins |
| Ethanol, ischemia, viral infection | Varied stress mechanisms |

### Part 2: The Heat Shock Proteins

HSPs are conventionally named by approximate molecular mass in kilodaltons (HSP100, HSP90, HSP70, HSP60, HSP40, small HSPs). Many family members are constitutively expressed (called **cognates** or **HSCs**, for example HSC70/HSPA8) and others are stress-inducible (HSP70/HSPA1A).

| Family | Representative members | Principal functions | ATP dependent |
| --- | --- | --- | --- |
| HSP100/ClpB | ClpB (bacteria), Hsp104 (yeast); no direct metazoan cytosolic ortholog | Disaggregation of aggregates (the metazoan system uses HSP70-HSP110-DNAJ combinations) | Yes |
| HSP90 | HSP90α (HSP90AA1), HSP90β (HSP90AB1), GRP94 (ER), TRAP1 (mitochondria) | Late-stage folding and activation of "client" proteins (kinases, steroid hormone receptors); regulates HSF1 | Yes |
| HSP70 | HSPA1A/B (inducible), HSPA8 (HSC70), HSPA5 (BiP/GRP78, ER), HSPA9 (mortalin, mitochondria) | Binds nascent and unfolded polypeptides, prevents aggregation, promotes folding, transport, and degradation targeting | Yes |
| HSP60/chaperonin | HSPD1 (mitochondria), TRiC/CCT (cytosol) | Encapsulates unfolded proteins in a chamber for folding | Yes |
| HSP40/J-domain proteins (DNAJ) | DNAJA1, DNAJB1, and many others | Recruit substrates to HSP70 and stimulate its ATPase | No |
| Small HSPs (sHSPs) | HSPB1 (HSP27), HSPB5 (αB-crystallin) | "Holdases": bind unfolded proteins ATP-independently, keeping them in a refolding-competent state | No |
| Nucleotide exchange factors | BAG family, HSP110 (HSPH1) | Release ADP from HSP70 to reset the cycle | Variable |

#### The HSP70 Chaperone Cycle

HSP70 has an N-terminal nucleotide-binding domain (NBD) and a C-terminal substrate-binding domain (SBD).

1. **ATP-bound state.** The SBD is open, with fast substrate on-rates and off-rates (low affinity).
2. **Substrate delivery.** An HSP40 (J-domain protein) binds the unfolded substrate and delivers it to HSP70-ATP.
3. **ATP hydrolysis.** The J-domain stimulates hydrolysis to ADP. The SBD closes over the substrate (high affinity), preventing aggregation.
4. **Nucleotide exchange.** A nucleotide exchange factor (NEF) promotes ADP release and ATP rebinding.
5. **Release.** The SBD reopens and substrate is released. If it has folded, it is done; if not, it rebinds and repeats.
6. **Alternative fate.** HSP70 can hand off the substrate to HSP90, or to ubiquitin ligases such as **CHIP (STUB1)**, which ubiquitinates it for proteasomal degradation (a "triage" decision between refolding and degradation).

```mermaid
flowchart TD
    U["Unfolded or misfolded substrate"] --> J["HSP40 binds substrate"]
    J --> A["HSP70-ATP, open SBD"]
    A --> H["ATP hydrolysis stimulated: HSP70-ADP, closed SBD, substrate trapped"]
    H --> N["NEF promotes ADP release, ATP rebinds"]
    N --> R["Substrate released"]
    R --> F{"Folded?"}
    F -->|"Yes"| OK["Native protein"]
    F -->|"No"| U
    H --> T{"Triage"}
    T -->|"Handoff"| H90["HSP90 client maturation"]
    T -->|"CHIP ubiquitination"| P["Proteasomal degradation"]
```

#### HSP90 and Its Clients

HSP90 functions as a dimer with an ATPase cycle regulated by co-chaperones (for example CDC37 for kinases, p23, AHA1, and HOP/STIP1). **Clients** include many signaling kinases (for example AKT, RAF-1, CDK4), steroid hormone receptors, and transcription factors. HSP90 inhibition destabilizes clients, which is the basis of anticancer drug interest.

#### Small HSPs and Chaperonins

- sHSPs form large, dynamic oligomers that dissociate upon stress, exposing substrate-binding surfaces. They bind unfolded proteins and keep them soluble, but cannot refold them; HSP70 does that afterward.
- Chaperonins (HSP60 and TRiC) enclose substrate in a barrel-shaped cavity where folding occurs in isolation from the crowded cytosol.

#### Disaggregation

In metazoans, a combination of HSP70, a J-domain protein (class B DNAJ), and HSP110 can dissolve protein aggregates. Fungal and bacterial systems use HSP104 or ClpB hexameric AAA+ unfoldases for this purpose.

### Part 3: HSF1, the Master Regulator

#### Domain Structure

HSF1 (human) is a roughly 529-residue protein. Its key regions are:

- **DNA-binding domain (DBD):** winged helix-turn-helix that recognizes the heat shock element.
- **Oligomerization domain (HR-A/B, leucine zipper repeats):** mediates trimerization.
- **Regulatory domain (RD):** a flexible, heavily modified region that represses activity and integrates stress signaling.
- **HR-C (C-terminal leucine zipper):** keeps the trimerization domain in a repressed, intramolecular state.
- **Transactivation domain (TAD):** recruits transcriptional machinery.

#### The Heat Shock Element (HSE)

HSF1 binds the **heat shock element**, formed by inverted repeats of the 5-bp unit **nGAAn**. A canonical HSE has at least three repeats, written for example as nTTCnnGAAnnTTCn. Promoters of HSP genes carry HSEs upstream of the transcription start site, which lets a single factor activate many genes.

#### Regulation: Step by Step

1. **Basal state.** HSF1 is mostly a monomer in the cytosol and nucleus, held in an inactive complex with chaperones (HSP90, HSP70, TRiC/CCT, and others).
2. **Stress.** Misfolded proteins compete for chaperone binding, titrating HSP70 and HSP90 away from HSF1. This is the **chaperone titration model**. The balance between chaperone supply and demand acts as a sensor.
3. **Trimerization.** Freed HSF1 monomers trimerize through their leucine zipper regions.
4. **DNA binding.** Trimers bind HSEs in the nucleus (sometimes visible as **nuclear stress bodies**, which form around satellite III repeats at particular loci in primate cells).
5. **Post-translational modification.** Phosphorylation at many sites (for example S326 by mTOR, ERK, and others, associated with activation; S303/S307 associated with repression), SUMOylation (K298 reported to dampen activity), and acetylation (K80 reduces DNA binding, K118 and others affect stability) fine-tune activity. Some effects are cell-context dependent.
6. **Transcription.** HSF1 recruits chromatin remodelers and the transcription machinery; HSP70 genes are often already poised with paused RNA polymerase II, enabling very rapid induction.
7. **Attenuation (negative feedback).** Accumulating HSP70, HSP90, and DNAJB1 bind HSF1, promoting trimer dissociation and inactivation. Acetylation by p300/CBP and deacetylation by SIRT1 modulate DNA binding duration; SIRT1 is reported to prolong HSF1 DNA binding by deacetylating K80.
8. **Reset.** HSF1 returns to a monomeric, chaperone-bound state.

```mermaid
flowchart TD
    B["Basal: HSF1 monomer bound by HSP70 and HSP90"] --> S["Stress: misfolded proteins titrate chaperones"]
    S --> R["HSF1 released"]
    R --> T["Trimerization"]
    T --> D["Nuclear entry and HSE binding"]
    D --> M["Phosphorylation, SUMOylation, acetylation tune activity"]
    M --> X["Transcription of HSP genes"]
    X --> H["HSP70, HSP90, HSP40, sHSPs accumulate"]
    H --> C["Refolding and clearance of misfolded proteins"]
    H --> FB["Chaperones rebind HSF1: negative feedback"]
    FB --> B
```

#### Other Heat Shock Factors

| Factor | Notes |
| --- | --- |
| HSF1 | Main factor in vertebrate stress response; essential for thermotolerance |
| HSF2 | Regulates developmental and some stress-related programs; can heterodimerize with HSF1 |
| HSF3 | Reported in avian cells |
| HSF4 | Expressed in lens, involved in lens development |
| HSF5 | Reported role in spermatogenesis |
| Yeast Hsf1 | Single essential factor; constitutively trimeric with a different regulatory logic |

#### Transcriptional Program Beyond HSPs

HSF1 regulates a broader program that includes genes involved in the ubiquitin-proteasome system, metabolism, translation control, and cytoskeletal organization. In cancer cells, HSF1 drives an expanded transcriptional program that differs from the classic heat shock program (reported in the literature as a malignant HSF1 signature).

### Part 4: Other Features of the Heat Shock Response

#### Translational Control

During severe heat shock, global cap-dependent translation is suppressed (partly through phosphorylation of eIF2α by stress kinases such as HRI, PKR, PERK, and GCN2, and through other mechanisms), while HSP mRNAs continue to be translated. Heat shock mRNAs in some organisms (*Drosophila*) have 5′ UTR features that favor translation under stress. Stalled mRNAs and translation factors can gather in **stress granules**, RNA-protein assemblies that form reversibly and are regulated by chaperones.

#### RNA Processing

Heat shock disrupts splicing and promotes intron retention for many transcripts, and HSP genes often have few or no introns, which helps them evade this block. [Inference] This may be one reason their expression persists under stress.

#### Compartment-Specific Stress Responses

The HSR described here is cytosolic and nuclear. Other compartments have related pathways:

| Pathway | Compartment | Sensor and key transcriptional effector |
| --- | --- | --- |
| Heat shock response | Cytosol and nucleus | HSF1 |
| Unfolded protein response | Endoplasmic reticulum | IRE1, PERK, ATF6; transcription factors XBP1s, ATF4, ATF6f |
| Mitochondrial unfolded protein response | Mitochondria | ATF5 (mammals), ATFS-1 (*C. elegans*) |
| Integrated stress response | Cytosol | eIF2α kinases; ATF4 |
| Oxidative stress response | Cytosol | KEAP1–NRF2 |

#### Thermotolerance

A short, sublethal heat treatment makes cells and organisms resistant to subsequent severe heat that would otherwise kill them. The protection typically peaks hours after the first treatment, correlates with HSP70 (and other HSP) levels, and decays over one to several days as HSPs are turned over. Tolerance can also be cross-protective against other stresses (for example ischemia or toxins), though the extent varies.

#### Hormesis

A mild stress can enhance later stress resistance, a principle called **hormesis**. Heat-based hormetic effects have been reported to extend lifespan in some model organisms (for example *C. elegans*). Applicability to humans is not established.

### Part 5: The Heat Shock Response and Cell Death

#### Protective Functions: Inhibition of Apoptosis

| HSP | Anti-death mechanism (reported) |
| --- | --- |
| HSP70 | Binds APAF-1 and blocks apoptosome assembly; inhibits translocation or action of AIF; stabilizes lysosomal membranes (reported); inhibits JNK signaling; promotes degradation of damaged proteins |
| HSP90 | Stabilizes pro-survival clients (AKT, RIPK1 in some contexts, IKK components) |
| HSP27 (HSPB1) | Binds cytochrome c in the cytosol, interacts with procaspase-3, and stabilizes actin cytoskeleton |
| αB-crystallin (HSPB5) | Inhibits caspase-3 activation (reported) and stabilizes cytoskeleton |
| HSP60 | Has reported pro- and anti-apoptotic roles that depend on context |

The extrinsic and intrinsic pathways are both modulated; however, the effect size depends on cell type and stress intensity.

#### Pro-death Outcomes

If stress exceeds the capacity of the HSR, the cell proceeds to death:

- Severe or prolonged heat triggers apoptosis, and with extreme stress, necrosis. In many cultured mammalian cells, mild hyperthermia (roughly 41–43 °C) induces apoptosis and higher temperatures (≥ 45 °C) cause necrosis, though exact thresholds vary by cell type and duration, so these numbers are approximate.
- Chaperone exhaustion by aggregates (as in neurodegenerative diseases) compromises stress tolerance.
- Some HSPs have context-dependent pro-apoptotic functions.
- Extracellular HSPs (released from necrotic cells or by active secretion) can act as **DAMPs** that stimulate innate immune receptors. Reported effects differ across studies, and some early findings were later attributed to contaminants, so this area requires careful controls.

#### Crosstalk with Other Death Pathways

- **Necroptosis and ferroptosis:** HSP90 supports RIPK1 and RIPK3 stability in some systems, and HSP90 inhibitors can influence necroptotic signaling. Heat shock proteins such as HSPB1 have been reported to protect against ferroptosis in some cell types, but effects are context dependent.
- **Autophagy:** HSPs participate in chaperone-assisted selective autophagy (for example the BAG3–HSPB8–HSC70–CHIP complex) and in chaperone-mediated autophagy through HSC70.
- **Pyroptosis:** HSP90 is reported to be required for some inflammasome sensor function (for example NLRP3 and NLRP1 stabilization), with variability among studies.

### Part 6: Physiological and Pathological Contexts

| Context | Summary |
| --- | --- |
| Development | HSF1 and HSPs contribute to embryonic and gametogenic processes; HSF2 and HSF4 have tissue-specific roles. *Hsf1* knockout mice are viable but show reduced fertility and stress sensitivity (as commonly reported) |
| Aging | HSR capacity declines with age in several model organisms (for example *C. elegans*), and HSF1 activity is linked to lifespan in worms |
| Neurodegeneration | Aggregation-prone proteins (amyloid-β, tau, α-synuclein, huntingtin, TDP-43) tax the chaperone network; overexpressing chaperones reduces toxicity in many models |
| Cancer | HSF1 and HSP90 are frequently upregulated in tumors, supporting survival of cells with high mutational and proteotoxic load; this is termed non-oncogene addiction. HSP90 inhibitors have been tested clinically with mixed results |
| Heart and ischemia | HSP induction by preconditioning is protective in ischemia-reperfusion models |
| Fever | Fever raises temperature by a few degrees and can induce HSPs. Evidence for a causal protective role in humans is limited |
| Exercise and heat therapy | Acute exercise and heat exposure induce HSP70 in skeletal muscle and other tissues; clinical benefits of heat therapies are under investigation |
| Heat illness | Extreme hyperthermia (heat stroke) can overwhelm the HSR, leading to multi-organ damage |
| Infection | Pathogens induce HSPs in host cells and can hijack chaperones; HSP90 and HSP70 contribute to viral replication in some cases |
| Genetic chaperonopathies | Mutations in small HSPs (for example *HSPB1*, *HSPB5*, *HSPB8*) cause neuropathies, myopathies, and cataracts |
| Autoimmunity | Some HSPs are reported as autoantigens; their role in disease is variable and debated |

### Part 7: Quantitative Analysis and Measurement

#### Typical Readouts

| Readout | What it reports | Notes |
| --- | --- | --- |
| HSP70 (HSPA1A) mRNA by RT-qPCR | Transcriptional induction | Rapid and sensitive; mRNA rises within minutes to an hour |
| HSP70 protein by western blot | Protein accumulation | Use an antibody that distinguishes inducible HSP70 from HSC70 |
| HSF1 phosphorylation (mobility shift, S326) | HSF1 activation | A slower-migrating band appears on SDS-PAGE upon activation |
| HSF1 trimer/DNA binding (EMSA, ChIP) | Direct HSF1 activity | ChIP-seq maps genome-wide binding |
| HSE-luciferase reporter | Pathway activity | Convenient for screening |
| Thermotolerance assay | Functional protection | Survival after a challenge heat dose |
| Aggregation reporters (for example luciferase refolding, FlucDM-GFP) | Chaperone capacity | Measures proteostasis load |
| Stress granule markers (G3BP1, TIA1) | Translational stress | Immunofluorescence |
| Filter-trap or insoluble fraction | Aggregated protein | Quantifies aggregates |

#### Fold Induction Calculation (RT-qPCR)

The comparative cycle threshold method estimates relative expression:

$$\text{Fold change} = 2^{-\Delta\Delta C_t}, \quad \Delta\Delta C_t = (C_{t,\text{target}} - C_{t,\text{ref}})_{\text{treated}} - (C_{t,\text{target}} - C_{t,\text{ref}})_{\text{control}}$$

This assumes roughly 100% amplification efficiency for both primer pairs.

**Worked example.** Control: HSPA1A $C_t = 28.0$, reference gene $C_t = 18.0$. Heat-shocked: HSPA1A $C_t = 22.0$, reference gene $C_t = 18.2$.

- $\Delta C_t$ control $= 28.0 - 18.0 = 10.0$
- $\Delta C_t$ treated $= 22.0 - 18.2 = 3.8$
- $\Delta\Delta C_t = 3.8 - 10.0 = -6.2$
- Fold change $= 2^{6.2} \approx 73.5$

The treated sample has roughly 74-fold more HSPA1A mRNA relative to the reference gene (illustrative values).

#### Thermotolerance Survival

Percent survival is calculated as:

$$\text{Survival (\%)} = \frac{N_{\text{treated, viable}}}{N_{\text{untreated control, viable}}} \times 100$$

**Worked example.** A control (no heat) well contains $1.0\times10^5$ viable cells. After a challenge of 46 °C for 30 minutes, a naive well has $1.5\times10^4$ viable cells (15%) while a well pre-conditioned with 42 °C for 1 hour followed by 4 hours of recovery has $6.5\times10^4$ viable cells (65%). The difference supports acquired thermotolerance (illustrative values).

#### Feedback Dynamics (Conceptual Model)

[Inference] A minimal way to think about the HSR is as a negative feedback loop in which free (active) HSF1 $H$ induces chaperone $C$, and chaperone sequesters HSF1:

$$\frac{dC}{dt} = \alpha H - \delta C, \qquad H = \frac{H_T}{1 + C/K}$$

where $\alpha$ is the production rate per unit active HSF1, $\delta$ is the chaperone loss rate, $H_T$ is the total HSF1, and $K$ is the chaperone level that halves free HSF1. At steady state, $\alpha H_T /(1 + C/K) = \delta C$, which is a quadratic in $C$ and has one positive solution. This shows why chaperone levels return to a set point after perturbation. It is a conceptual abstraction, and I cannot verify specific parameter values for the HSR.

**Example: Analysis Script**

```python
import math

# 2^-ddCt analysis for HSPA1A (illustrative placeholder Ct values)
samples = {
    "Control":     {"hspa1a": 28.0, "ref": 18.0},
    "Heat 42C 1h": {"hspa1a": 22.0, "ref": 18.2},
    "Heat + HSF1i": {"hspa1a": 26.5, "ref": 18.1},
}

ctrl_dct = samples["Control"]["hspa1a"] - samples["Control"]["ref"]

for name, s in samples.items():
    dct = s["hspa1a"] - s["ref"]
    ddct = dct - ctrl_dct
    fold = 2 ** (-ddct)
    print(f"{name:<14} dCt = {dct:5.1f}  ddCt = {ddct:5.1f}  fold = {fold:7.1f}")

# Thermotolerance survival (illustrative cell counts)
control_viable = 1.0e5
challenge = {"Naive": 1.5e4, "Pre-conditioned": 6.5e4}
for name, n in challenge.items():
    print(f"{name:<16} survival = {100 * n / control_viable:5.1f}%")
```

**Output** (expected, calculated by hand from the formulas, not executed; the input values are illustrative placeholders):

```plaintext
Control        dCt =  10.0  ddCt =   0.0  fold =     1.0
Heat 42C 1h    dCt =   3.8  ddCt =  -6.2  fold =    73.5
Heat + HSF1i   dCt =   8.4  ddCt =  -1.6  fold =     3.0
Naive            survival =  15.0%
Pre-conditioned  survival =  65.0%
```

**Interpretation:** Heat shock produces a large HSPA1A induction (about 74-fold) that is largely blunted by an HSF1 inhibitor (about 3-fold). Pre-conditioned cells survive a lethal challenge far better than naive cells, consistent with acquired thermotolerance.

### Part 8: Experimental Toolkit

#### Inducers

| Tool | Notes |
| --- | --- |
| Water bath or incubator at 42–43 °C | Standard mild heat shock for mammalian cells; time and temperature need optimization per cell type |
| Sodium arsenite, cadmium chloride | Chemical induction; also cause other stress pathways |
| MG132 | Proteasome inhibitor; induces HSPs through accumulation of misfolded proteins |
| 17-AAG, geldanamycin, ganetespib | HSP90 inhibitors; paradoxically induce HSPs by releasing HSF1 |
| Celastrol (reported) | Natural compound that activates HSF1; also has multiple other targets |

#### Inhibitors

| Tool | Target | Notes |
| --- | --- | --- |
| KNK437 | Reported HSP induction inhibitor | Mechanism and specificity are not fully defined |
| Quercetin (reported) | HSP expression inhibitor in some systems | Broad activity, so not a specific tool |
| VER-155008 | HSP70 ATPase inhibitor | Used to probe HSP70 function |
| MKT-077, pifithrin-μ | HSP70 inhibitors (reported) | Specificity debated |
| CCT251236 and related | Reported HSF1 pathway inhibitors | Check current literature for specificity |
| HSF1 knockout or siRNA | Genetic confirmation | Preferred for attribution |

#### Controls and Pitfalls

- Heat shock changes many processes, so show that a phenotype depends on HSF1 or HSP genes genetically, not just that it follows heat.
- Antibodies against HSP70 can cross-react among family members; confirm inducible-specific detection.
- Temperature readouts: measure the medium temperature, not the incubator setting, because small differences matter greatly.
- Cell density, passage number, and serum affect the baseline stress state.
- HSP90 inhibitors reduce client proteins, which confounds interpretation of downstream phenotypes.
- Recovery time matters: HSP70 mRNA peaks early, while protein and tolerance peak later.
- Chemical HSF1 activators and inhibitors often have off-target effects; use multiple approaches.
- Species and cell-line differences are substantial (for example the temperature thresholds in mammals, *Drosophila*, yeast, and plants differ).

#### Decision Workflow for Interpreting a Stress Phenotype

```mermaid
flowchart TD
    A["Cells show stress response after treatment"] --> B{"HSPA1A mRNA and HSP70 protein induced?"}
    B -->|"Yes"| C{"Blocked by HSF1 knockdown or inhibitor?"}
    B -->|"No"| D["Consider other pathways: UPR, ISR, NRF2"]
    C -->|"Yes"| E["Consistent with HSF1-driven heat shock response"]
    C -->|"No"| F["Induction via other factors, or incomplete knockdown"]
    E --> G{"Does HSP knockdown remove the protection?"}
    G -->|"Yes"| H["Protection depends on HSPs"]
    G -->|"No"| I["Protection may involve other HSF1 targets or pathways"]
```

### Part 9: Evolutionary and Comparative Notes

- The HSR is found in bacteria (regulated by σ³² in *E. coli*, which controls DnaK, DnaJ, GroEL expression), archaea, and eukaryotes. Chaperone families such as HSP70 (DnaK in bacteria) and HSP60 (GroEL) are highly conserved.
- The regulation differs: bacteria use alternative sigma factors and RNA thermometers, while eukaryotes use HSF family transcription factors.
- Plants have large HSF families and additional HSP families, and heat shock responses are important for crop thermotolerance.
- Some organisms (for example tardigrades and some thermophiles) have specialized stress adaptations, but the HSR itself is the general mechanism.
- RNA thermometers in some bacterial mRNAs change structure with temperature and control translation of heat shock genes.

### Part 10: Therapeutic Perspectives

- **HSP90 inhibition** in cancer: several inhibitors entered trials. Clinical benefit has been limited so far, partly because inhibition triggers a compensatory HSF1-driven induction of HSP70 and other HSPs. Current trial status should be checked in clinical registries; I cannot verify the latest results.
- **HSF1 inhibition** as a strategy against tumor survival is under research.
- **HSF1 activation or chaperone enhancement** is explored for neurodegeneration. Arimoclomol, an agent reported to amplify the HSR, has been tested in clinical studies, and results have been mixed; consult current literature.
- **Hyperthermia** is used as an adjunct to radiation or chemotherapy in some cancers; the HSR in tumors is a known resistance factor.
- **Heat therapy and preconditioning** (for example sauna use) are studied for cardiovascular and other benefits. [Unverified] Evidence for specific mechanisms involving HSPs in humans is incomplete.
- **Small molecule chaperones and pharmacological chaperones** (for example for cystic fibrosis CFTR folding defects) act by related principles, assisting folding of specific mutant proteins.

### Checkpoints

Before moving on, you should be able to answer these without looking back. If not, revisit the named prerequisite.

1. Why do proteins misfold at elevated temperature? *(prerequisite: protein folding and hydrophobic effect)*
2. What does a molecular chaperone do, and does it become part of the final folded protein?
3. Describe the HSP70 ATPase cycle in four steps. What role do HSP40 and nucleotide exchange factors play?
4. What DNA sequence does HSF1 bind, and what is its state when it binds?
5. Explain the chaperone titration model of HSF1 activation.
6. How does the HSR switch itself off?
7. A drug raises HSP70 mRNA but the HSF1 knockout line shows no induction. What does this suggest?
8. How can heat shock proteins protect against apoptosis? Give two examples.
9. What is thermotolerance, and why does it fade?
10. Why might HSP90 inhibitors increase HSP70 expression?

**Answer key:**

1. Folded proteins are only marginally stable; heat shifts the equilibrium toward unfolded states exposing hydrophobic regions that aggregate.
2. It assists folding or prevents aggregation of other proteins; no, it is not part of the final structure.
3. ATP-HSP70 (open) binds substrate delivered by HSP40; ATP is hydrolyzed and the lid closes on the substrate; a NEF promotes ADP release and ATP rebinding; substrate is released to fold or rebind. HSP40 delivers substrate and stimulates hydrolysis; NEFs reset the cycle.
4. The heat shock element, inverted repeats of nGAAn; HSF1 binds as a trimer.
5. Chaperones normally hold HSF1 inactive; misfolded proteins compete for the chaperones, freeing HSF1 to trimerize and activate transcription.
6. Newly made HSPs (HSP70, HSP90, DNAJB1) rebind HSF1 and promote its inactivation and dissociation from DNA (negative feedback), with help from post-translational modifications.
7. The induction is HSF1-dependent.
8. HSP70 blocks apoptosome formation by binding APAF-1; HSP27 binds cytochrome c and procaspase-3 (also HSP90 stabilizing pro-survival clients).
9. Acquired resistance to a second severe stress following a mild first one, due to accumulated HSPs; it fades as HSPs are degraded and diluted over time.
10. Inhibition releases HSF1 from HSP90 complexes, freeing it to activate HSP genes.

### Summary

**Key Points**

- The heat shock response is a conserved program that counters proteotoxic stress by inducing molecular chaperones and degradation factors.
- HSF1 is the master transcription factor: it is held inactive by chaperones, released when misfolded proteins titrate those chaperones away, trimerizes, binds heat shock elements, and induces HSP genes.
- HSP70 (with HSP40 and nucleotide exchange factors), HSP90, small HSPs, and chaperonins act at different stages of folding, holding, and refolding, and can hand substrates to the ubiquitin-proteasome system or autophagy.
- Negative feedback from accumulating chaperones returns HSF1 to its inactive state.
- HSPs raise the threshold for apoptosis, but overwhelming stress leads to cell death; related pathways exist for other compartments (UPR, mitochondrial UPR) and for integrated stress signaling.
- The HSR matters in aging, neurodegeneration, cancer, and ischemic injury, and it is a target for drug development with context-dependent goals.
- Behavior varies by species, cell type, stress intensity, and duration, so conclusions should be validated in the system of interest.

**Conclusion**

The heat shock response couples a sensing mechanism (chaperone titration), a transcriptional effector (HSF1), and a set of effector proteins (HSPs) into a self-limiting feedback loop that maintains protein quality under stress. It sits between adaptive survival and regulated cell death: moderate stress yields protection and thermotolerance, while excessive stress leads to apoptosis or necrosis. Correct interpretation of experiments requires genetic evidence of HSF1 or HSP dependence and attention to temperature, timing, and cell context.

**Related Topics**

- Unfolded protein response and ER stress
- Mitochondrial unfolded protein response
- Integrated stress response and eIF2α kinases
- Proteostasis network and chaperone-assisted degradation
- Ubiquitin-proteasome system and CHIP
- Stress granules and biomolecular condensates
- NRF2-mediated oxidative stress response
- Protein aggregation diseases and amyloid formation
- HSP90 inhibitors and cancer therapy
- Hormesis, aging, and heat-based interventions
- Bacterial σ³² response and RNA thermometers
- Chaperone-assisted selective autophagy