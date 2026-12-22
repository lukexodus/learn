## Translation Initiation


Translation initiation is the phase of protein synthesis in which a ribosome is assembled on a messenger RNA (mRNA) with a methionyl initiator transfer RNA (tRNA) base-paired to the start codon in the ribosomal P site. A tRNA is an adaptor RNA of about 76 nucleotides that carries an amino acid on its 3′ CCA end and pairs its anticodon with an mRNA codon. The ribosome is built from a small subunit (SSU, which decodes mRNA) and a large subunit (LSU, which catalyzes peptide bond formation). Initiation establishes the **reading frame**, because the start codon defines which of the three possible frames is decoded. It is also the most heavily regulated step of translation, and it is generally rate-limiting for protein synthesis under normal growth conditions. Initiation is aided by **initiation factors** (IFs in bacteria and archaea, eIFs in eukaryotes), which are proteins that transiently associate with the ribosome and are not part of the elongating machine.

**Key Points**

- Initiation ends when a **70S (bacterial) or 80S (eukaryotic) initiation complex** has the initiator tRNA in the P site, paired with the AUG start codon, and the A site is empty and ready for the first elongator aminoacyl-tRNA.
- **Bacteria** recruit the 30S subunit directly to the mRNA through the **Shine–Dalgarno (SD)** sequence, using three factors (IF1, IF2, IF3) and **fMet-tRNA^fMet^**.
- **Eukaryotes** mostly use a **cap-dependent scanning** mechanism: the 43S preinitiation complex binds the 5′ cap, scans in the 3′ direction, and selects the first AUG in a good **Kozak** context. It uses at least a dozen eIFs and **Met-tRNA~i~^Met^** (unformylated).
- Some mRNAs use **cap-independent** routes, such as **internal ribosome entry sites (IRES)**.
- Eukaryotic initiation is controlled mainly through **eIF2α phosphorylation** and **4E-BP/mTORC1** regulation of eIF4E. Bacterial initiation is controlled mainly through mRNA structure (riboswitches, thermosensors), and in some cases small RNAs.
- Archaea use a mixed system: bacterial-like mRNA features (SD sequences on many mRNAs, plus leaderless mRNAs) combined with eukaryote-like initiation factors (aIF1, aIF1A, aIF2, aIF5B, and others).

### Overview of the Initiation Problem

The initiating ribosome must solve four problems:

1. **Find the correct start codon** among many AUG triplets and near-cognate codons on the mRNA.
2. **Place the initiator tRNA directly in the P site.** Unlike elongator tRNAs, which enter the A site, the initiator tRNA must bypass it.
3. **Prevent premature joining of the subunits** until the start codon has been selected.
4. **Be regulated** so that the cell can adjust translation of individual mRNAs and of global protein synthesis.

The solutions to these problems are distinct in bacteria and eukaryotes but share a common logic: ribosomal subunits associate with mRNA and the initiator tRNA in a controlled order, a GTPase checks the codon–anticodon match, and subunit joining is the irreversible commitment point.

### The Initiator tRNA

The initiator tRNA is structurally distinct from elongator tRNAs. These differences keep it out of the elongation pathway and direct it to the P site.

| Feature | Bacterial tRNA^fMet^ | Eukaryotic tRNA~i~^Met^ |
| --- | --- | --- |
| Amino acid on tRNA | N-formylmethionine (fMet) | Methionine (not formylated) |
| Acceptor stem | C1·A72 mismatch at the top of the stem | A1–U72 pair |
| Anticodon stem | Three consecutive G–C pairs (G29–C41, G30–C40, G31–C39) | Contains features that favor P-site binding (A1–U72, A54, A60) |
| Recognition by formyltransferase | Yes (methionyl-tRNA formyltransferase, MTF, uses the C1·A72 mismatch as a determinant) | Not applicable (no formylation) |
| Recognition by elongation factor | Poor binding to EF-Tu | Poor binding to eEF1A |
| Binding site | Binds to P site directly, with IF2 | Binds to P site directly, with eIF2·GTP |

**Formylation.** In bacteria (and in mitochondria and chloroplasts), methionyl-tRNA synthetase charges Met onto tRNA^fMet^, and then MTF transfers a formyl group from 10-formyltetrahydrofolate:

$$\text{Met-tRNA}^{\text{fMet}} + \text{10-formyl-THF} \rightarrow \text{fMet-tRNA}^{\text{fMet}} + \text{THF}$$

The formyl group blocks the free α-amino group of methionine, which prevents it from acting as an internal residue in an elongating chain. It also enhances recognition by IF2 and reduces binding to EF-Tu. After translation begins, **peptide deformylase (PDF)** removes the formyl group from the nascent chain, and **methionine aminopeptidase (MAP)** often removes the N-terminal methionine, depending on the identity of the second residue.

### Bacterial Translation Initiation

#### Components

| Factor | Approximate size | Function |
| --- | --- | --- |
| **IF1** | About 8 kDa | Binds the 30S A site, blocks premature tRNA entry, and stimulates the activity of IF2 and IF3 |
| **IF2** | About 97 kDa (GTPase) | Binds fMet-tRNA^fMet^, delivers it to the 30S P site, and promotes subunit joining |
| **IF3** | About 20 kDa | Binds the 30S and prevents premature association of 50S. It also promotes rejection of non-canonical start codons and initiator tRNA mismatches |
| **fMet-tRNA^fMet^** | Initiator tRNA | Base-pairs with the start codon in the P site |
| **30S subunit** | 16S rRNA plus about 21 proteins | Binds mRNA and decodes the start codon |
| **mRNA** | Template | Carries the SD sequence and start codon |

#### The Shine–Dalgarno Sequence

The **SD sequence** is a purine-rich element (consensus approximately 5′-AGGAGG-3′) located about 5–9 nucleotides upstream of the start codon. It pairs with the **anti-Shine–Dalgarno** sequence at the 3′ end of 16S rRNA (5′-CCUCC-3′ core, approximately). The spacing between the SD sequence and the start codon influences efficiency, and the optimum is about 5–9 nucleotides depending on the organism and mRNA.

The strength of SD pairing can be estimated by the free energy of the SD–anti-SD duplex:

$$\Delta G_{\text{SD}} = \sum \Delta G_{\text{stack}} + \Delta G_{\text{init}}$$

More negative $\Delta G_{\text{SD}}$ values generally correlate with higher translation initiation rates, though mRNA structure around the start site, and other factors, also contribute. The Salis, Mirsky, and Voigt RBS Calculator is one widely used biophysical model that combines these terms with mRNA folding energies to predict initiation rates (predictions are approximate).

#### Start Codons

AUG is the most common start codon in bacteria, and about 10–20% of genes in *E. coli* use GUG or UUG, with AUU and CUG being rare. The initiator tRNA reads these codons because the anticodon-codon geometry is checked in the P site with IF3 assisting in discrimination (the fraction of non-AUG starts varies by organism).

#### Step-by-Step Pathway

1. **30S preparation.** IF3 binds the 30S platform and prevents 50S association. IF1 binds the A site.
2. **mRNA binding.** The mRNA's SD sequence pairs with the anti-SD of 16S rRNA, which places the start codon near the P site. Many mRNAs also need ribosomal protein S1, which unfolds structured 5′ regions.
3. **fMet-tRNA^fMet^ delivery.** IF2·GTP binds the 30S (aided by IF1) and delivers fMet-tRNA^fMet^ to the P site. Codon–anticodon pairing forms the **30S initiation complex (30S IC)**.
4. **Codon verification.** IF3 helps to discriminate against non-canonical start codons or the wrong tRNA. The 30S undergoes a transition from an open to a closed state.
5. **IF3 release and 50S joining.** Correct codon–anticodon pairing destabilizes IF3 binding. The 50S subunit then joins, which triggers GTP hydrolysis by IF2.
6. **IF release.** IF2·GDP and IF1 dissociate, and the resulting **70S initiation complex (70S IC)** has fMet-tRNA^fMet^ in the P site and an empty A site.

```mermaid
flowchart TD
    A["30S + IF1 + IF3 (IF3 blocks 50S joining; IF1 occupies A site)"] --> B["mRNA binds via Shine-Dalgarno pairing to 16S rRNA"]
    B --> C["IF2·GTP delivers fMet-tRNA-fMet to P site"]
    C --> D["30S initiation complex: codon-anticodon pairing at start codon"]
    D --> E{"Correct start codon and initiator tRNA?"}
    E -- "No" --> F["IF3 promotes dissociation of the incorrect complex"]
    F --> A
    E -- "Yes" --> G["IF3 released"]
    G --> H["50S joins; IF2 stimulates GTP hydrolysis"]
    H --> I["IF2·GDP and IF1 released"]
    I --> J["70S initiation complex: fMet-tRNA in P site, empty A site"]
    J --> K["EF-Tu·GTP·aa-tRNA enters A site; elongation begins"]
```

#### Kinetic Control

Initiation rate in bacteria can be described by the rate-limiting step for each mRNA. A simple model treats the 30S initiation complex formation as a two-step process: reversible mRNA binding and a subsequent commitment step. The observed rate of initiation for a given mRNA is approximately:

$$k_{\text{init}} \approx \frac{k_{\text{on}}[\text{30S}]\,k_{\text{commit}}}{k_{\text{off}} + k_{\text{commit}}}$$

This model is a simplification, and actual systems involve multiple intermediates and factor-dependent steps. The equation shows that initiation efficiency depends on both the mRNA binding affinity (through $k_{\text{off}}$) and the rate of commitment steps (such as start-codon recognition and subunit joining).

#### Special Bacterial Mechanisms

- **Leaderless mRNAs.** Some mRNAs begin directly with the AUG (or have a very short 5′ untranslated region). These mRNAs are present in archaea and, to a lesser extent, bacteria, and they can be translated by 70S ribosomes without an SD sequence. [The relative contribution of 70S versus 30S recruitment varies by system.]
- **Translational coupling.** In polycistronic operons, termination of one open reading frame can lead directly to initiation of the next, often because their start and stop codons overlap (for example, the UGAUG or AUGA arrangement) or because of mRNA structure that melts when the upstream gene is translated.
- **Riboswitches and RNA thermometers.** Structures in the 5′ untranslated region can sequester the SD sequence and are released in response to a ligand (riboswitch) or temperature (thermometer), controlling access of 30S to the start site.
- **Small RNAs (sRNAs).** Base-pairing of an sRNA near the ribosome binding site can block or enhance initiation, usually with help from the chaperone Hfq.
- **Autoregulation.** Many ribosomal proteins bind their own mRNA near the start codon and repress translation when they are in excess of rRNA.

### Eukaryotic Translation Initiation

Eukaryotic initiation is more complex. The mRNA is monocistronic, capped, polyadenylated, and often bears a long and structured 5′ untranslated region (5′ UTR). The ribosome is recruited to the 5′ end and then scans to find the start codon.

#### Eukaryotic Initiation Factors

| Factor | Subunits and approximate roles |
| --- | --- |
| **eIF1** | Small protein that monitors codon–anticodon pairing in the P site and promotes rejection of non-AUG codons and poor Kozak contexts |
| **eIF1A** | Binds the 40S A site and works with eIF1 in scanning and start codon selection (analogous to bacterial IF1) |
| **eIF2** | Heterotrimer (α, β, γ). eIF2γ is a GTPase. Binds Met-tRNA~i~^Met^ and GTP to form the **ternary complex (TC)** |
| **eIF2B** | Guanine nucleotide exchange factor (GEF) that recharges eIF2·GDP to eIF2·GTP. Decameric in humans |
| **eIF3** | Large multi-subunit complex (13 subunits in mammals). Binds the 40S solvent side, stabilizes the preinitiation complex, prevents subunit joining, and interacts with eIF4G |
| **eIF4E** | Cap-binding protein |
| **eIF4G** | Scaffold that binds eIF4E, eIF4A, eIF3, and poly(A)-binding protein (PABP) |
| **eIF4A** | DEAD-box RNA helicase. Unwinds secondary structure in the 5′ UTR (activity is stimulated by eIF4B or eIF4H) |
| **eIF4B / eIF4H** | Stimulate eIF4A helicase activity |
| **eIF5** | GTPase-activating protein (GAP) for eIF2. Triggers GTP hydrolysis on start codon recognition |
| **eIF5B** | GTPase homologous to bacterial IF2. Promotes 60S joining |
| **eIF6** | Binds the 60S subunit and prevents premature joining of subunits (also functions in 60S biogenesis) |
| **PABP** | Binds the poly(A) tail and interacts with eIF4G, which circularizes the mRNA |

The eIF4E–eIF4G–eIF4A assembly is called **eIF4F**.

#### The Ternary Complex and the 43S Preinitiation Complex

The **ternary complex** is eIF2·GTP·Met-tRNA~i~^Met^. It binds the 40S subunit along with eIF1, eIF1A, eIF3, and eIF5 to form the **43S preinitiation complex (43S PIC)**. When it is bound to mRNA through eIF4F, the assembly is called the **48S initiation complex** after it has located the start codon.

#### Step-by-Step Pathway

1. **Ribosome dissociation and recycling.** Post-termination ribosomes are split into subunits (by ABCE1 and release factors), and eIF3, eIF1, and eIF1A help to keep the 40S separate from the 60S. eIF6 helps keep 60S free.
2. **Ternary complex formation.** eIF2·GTP binds Met-tRNA~i~^Met^.
3. **43S PIC assembly.** The ternary complex, eIF1, eIF1A, eIF3, and eIF5 bind the 40S subunit.
4. **mRNA activation.** eIF4E binds the 5′ cap (m⁷GpppN). eIF4G recruits eIF4A and eIF3, and PABP interaction circularizes the mRNA. eIF4A, with eIF4B, unwinds 5′ UTR structure.
5. **Attachment.** The 43S PIC is recruited to the 5′ end of the mRNA through eIF4G–eIF3 contact.
6. **Scanning.** The complex moves along the 5′ UTR in the 3′ direction in an open, scanning-competent conformation. eIF1 and eIF1A maintain this state, and the Met-tRNA~i~^Met^ is not fully accommodated in the P site (a "P~out~" conformation).
7. **Start codon recognition.** When the anticodon pairs with an AUG in a good context, eIF1 is displaced and the tRNA moves into the fully engaged "P~in~" state. The 40S closes around the mRNA. eIF5 stimulates eIF2γ to hydrolyze GTP, and the release of inorganic phosphate (P~i~) commits the complex to this start site.
8. **Factor release.** eIF2·GDP and other factors leave. The 48S IC is formed.
9. **60S joining.** eIF5B·GTP promotes joining of the 60S subunit. GTP hydrolysis by eIF5B and the release of eIF5B·GDP and eIF1A produce the **80S initiation complex**, which is ready for elongation.
10. **eIF2 recycling.** eIF2B catalyzes the exchange of GDP for GTP on eIF2.

```mermaid
flowchart TD
    A["eIF2·GTP + Met-tRNAi forms ternary complex"] --> B["43S PIC: 40S + ternary complex + eIF1, eIF1A, eIF3, eIF5"]
    C["mRNA 5' cap bound by eIF4E; eIF4G, eIF4A, eIF4B unwind structure"] --> D["43S PIC recruited to the mRNA 5' end"]
    B --> D
    D --> E["Scanning in the 5' to 3' direction (open conformation)"]
    E --> F{"AUG in good Kozak context?"}
    F -- "No" --> E
    F -- "Yes" --> G["eIF1 displaced; tRNA fully engaged in P site; 40S closes"]
    G --> H["eIF5-stimulated GTP hydrolysis by eIF2; Pi released"]
    H --> I["eIF2·GDP released; 48S initiation complex"]
    I --> J["eIF5B·GTP promotes 60S joining; eIF5B·GDP and eIF1A released"]
    J --> K["80S initiation complex: Met-tRNAi in P site, empty A site"]
    H --> L["eIF2B regenerates eIF2·GTP"]
    L --> A
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" aria-labelledby="scanTitle" font-family="sans-serif">
<title id="scanTitle">Cap-Dependent Scanning and Start Codon Selection (svg_diagram)</title>
<text x="380" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Cap-Dependent Scanning and Start Codon Selection (svg_diagram)</text>
<g stroke="currentColor" stroke-width="3" fill="none">
<line x1="60" y1="240" x2="720" y2="240" />
</g>
<g stroke="currentColor" stroke-width="2" fill="currentColor" fill-opacity="0.1">
<circle cx="60" cy="240" r="12" />
<rect x="150" y="150" width="130" height="80" rx="40" />
<rect x="470" y="150" width="130" height="80" rx="40" />
<rect x="470" y="105" width="130" height="40" rx="20" />
</g>
<g stroke="currentColor" stroke-width="2" fill="none" marker-end="url(#scanArr)">
<line x1="290" y1="190" x2="460" y2="190" />
</g>
<g stroke="currentColor" stroke-width="2" fill="currentColor" fill-opacity="0.25">
<rect x="515" y="232" width="40" height="16" rx="3" />
</g>
<g fill="currentColor" font-size="12" text-anchor="middle">
<text x="60" y="275" font-weight="bold">5′ cap</text>
<text x="60" y="291">(m⁷G, eIF4E)</text>
<text x="215" y="185" font-weight="bold">43S PIC</text>
<text x="215" y="203">40S, eIF1, eIF1A,</text>
<text x="215" y="219">eIF3, eIF2·GTP·Met-tRNAi</text>
<text x="375" y="178" font-size="11">scanning, 5′ to 3′</text>
<text x="375" y="210" font-size="11">(eIF4A helicase unwinds structure)</text>
<text x="535" y="185" font-weight="bold">48S complex</text>
<text x="535" y="203">AUG recognized,</text>
<text x="535" y="219">eIF1 displaced</text>
<text x="535" y="130" font-weight="bold">60S joins (eIF5B)</text>
<text x="535" y="270" font-weight="bold">AUG</text>
<text x="535" y="288" font-size="11">in good Kozak context</text>
<text x="380" y="330" font-size="11">Schematic: relative sizes and spacing are not to scale</text>
</g>
</svg>

#### The Kozak Context

Efficient start codon selection depends on nucleotides surrounding the AUG. The vertebrate **Kozak consensus** is approximately:

$$5'\text{-}\mathrm{GCC}\,\underline{\mathrm{R}}\,\mathrm{CC}\,\mathrm{AUG}\,\mathrm{G}\text{-}3'$$

where the nucleotides at position −3 (a purine, R, usually A) and +4 (G, immediately after AUG) are the most influential. Contexts are classified as **strong** (both −3 R and +4 G), **adequate** (one of them), and **weak** (neither). When a weak AUG is encountered, some scanning complexes continue past it, a process known as **leaky scanning**, and initiate downstream. Leaky scanning allows production of more than one protein isoform from the same mRNA. The consensus differs among species, so the vertebrate pattern should not be applied to yeast or plants without adjustment.

#### Start Codon Fidelity

Cells discriminate against non-AUG codons by cooperating roles of eIF1, eIF1A, eIF2, and eIF5:

- eIF1 prevents full accommodation of the initiator tRNA at near-cognate codons or in poor context.
- eIF1A's C-terminal tail stabilizes the closed state, and its N-terminal tail promotes the open state.
- eIF5 as a GAP promotes GTP hydrolysis, but P~i~ release is blocked until the tRNA is fully engaged.

Mutations in these factors that reduce stringency produce an experimentally useful phenotype in yeast, called **Sui⁻** (suppressor of initiation codon mutation), in which initiation at UUG in place of AUG is increased. Near-cognate starts such as CUG are also used physiologically by a minority of mRNAs, for example to generate N-terminally extended protein isoforms (the extent varies by cell type and condition).

#### Upstream Open Reading Frames and Reinitiation

Many mRNAs contain **upstream open reading frames (uORFs)** in the 5′ UTR. A scanning ribosome may translate the uORF, then in some cases continue scanning and reinitiate at a downstream ORF. Reinitiation requires the reacquisition of a ternary complex, which depends on eIF2 availability. This mechanism underlies the stress-responsive translation of the yeast transcription factor **GCN4** and the mammalian transcription factor **ATF4**: when eIF2α is phosphorylated and ternary complex levels fall, reinitiating ribosomes skip the inhibitory uORF and initiate at the downstream coding sequence, so these proteins are made more efficiently during stress.

### Cap-Independent Initiation

#### IRES-Mediated Initiation

An **internal ribosome entry site (IRES)** is a structured RNA element that recruits the ribosome without a cap or full scanning. IRES elements are classified by their factor requirements.

| IRES type | Example | Requirements and features |
| --- | --- | --- |
| Type I (picornavirus) | Poliovirus, rhinovirus | Needs eIF4G (central domain), eIF4A, eIF3, and several IRES trans-acting factors (ITAFs). Needs scanning to a start codon downstream |
| Type II (picornavirus) | Encephalomyocarditis virus (EMCV), foot-and-mouth disease virus | Binds eIF4G and eIF4A, with a start codon at the 3′ end of the IRES (direct landing or short scanning) |
| Type III (hepacivirus-like) | Hepatitis C virus (HCV), classical swine fever virus | Binds the 40S subunit directly and eIF3 with high affinity, and needs no eIF4F. Needs the ternary complex, but has reduced dependence on other factors |
| Type IV (dicistrovirus intergenic region, IGR) | Cricket paralysis virus (CrPV) IGR | Needs no initiator tRNA and no eIFs. The IRES mimics a tRNA–mRNA pair and enters the ribosomal A and P sites, then initiates with a non-AUG codon (GCU) |

Some cellular mRNAs, especially those involved in stress responses and cell-cycle control, have been proposed to use IRES-like elements. [Disputed: the frequency and mechanism of cellular IRES-mediated initiation remain controversial, and false positives from cryptic promoters or splicing have been documented.]

#### Other Cap-Independent Mechanisms

- **m⁶A-dependent initiation.** N⁶-methyladenosine in the 5′ UTR can recruit eIF3 and promote cap-independent initiation under stress. [Evidence is context-dependent.]
- **Cap-independent translation enhancers (CITEs)** in plant virus RNAs bind eIF4F components or ribosomal subunits near the 3′ UTR and bring the ribosome to the 5′ end by long-range RNA interactions.
- **TISU element.** A short sequence (SAASAUGGCGGC, where S is C or G) that supports efficient, scanning-based initiation with low dependence on eIF4A and eIF4F, and is found in many housekeeping genes.

### Regulation of Eukaryotic Translation Initiation

#### Phosphorylation of eIF2α (Integrated Stress Response)

Four kinases phosphorylate Ser51 of eIF2α in response to different stresses:

| Kinase | Stress signal |
| --- | --- |
| **PERK** | Endoplasmic reticulum stress (unfolded proteins) |
| **GCN2** | Amino acid deprivation (binds uncharged tRNA) |
| **PKR** | Double-stranded RNA (viral infection) |
| **HRI** | Heme deficiency, oxidative and other stress |

Phosphorylated eIF2 (eIF2-P) binds eIF2B much more tightly than unphosphorylated eIF2 and behaves as a competitive inhibitor of the GEF. Because eIF2B is present at lower levels than eIF2, phosphorylation of a fraction of eIF2 can reduce ternary complex formation substantially. The result is a global decrease in translation initiation and selective increase in translation of mRNAs with specific uORF architecture, such as ATF4. The pathway is reversed by the phosphatase complexes containing **GADD34 (PPP1R15A)** or **CReP (PPP1R15B)**. Small molecules such as ISRIB, which stabilizes eIF2B in its active decameric form, can bypass the effects of eIF2α phosphorylation in cells (effects depend on the degree of stress).

#### 4E-BP and mTORC1

The cap-binding step is controlled by **4E-binding proteins (4E-BPs)**. When hypophosphorylated, 4E-BPs bind eIF4E and compete with eIF4G, which prevents eIF4F assembly. The kinase **mTORC1** phosphorylates 4E-BPs in response to nutrients and growth factors, which releases eIF4E and promotes cap-dependent translation. mTORC1 also acts on S6K (which phosphorylates eIF4B and other substrates) and thereby affects the eIF4A helicase function.

Some mRNAs, such as those with a 5′ terminal oligopyrimidine (**5′ TOP**) tract (which encode ribosomal proteins and translation factors), are especially sensitive to mTOR signaling. The RNA-binding proteins LARP1 and others have been implicated in this regulation. [The detailed mechanism is under active investigation.]

#### Other Regulatory Mechanisms

- **eIF4E phosphorylation** by MNK1/2 at Ser209 is associated with oncogenic translation programs, but the effect on global translation is modest.
- **RNA-binding proteins and microRNAs** act at or near the 5′ cap or 3′ UTR to regulate initiation, and the mechanistic contribution relative to mRNA decay varies by system.
- **Closed-loop model.** The interaction between eIF4G and PABP circularizes mRNA, which promotes reinitiation and may increase translation of intact, polyadenylated mRNAs. Direct structural evidence for the closed loop in cells remains limited. [Inference]

### Archaeal Translation Initiation

Archaea combine features of both domains:

- Many mRNAs have an SD-like sequence recognized by the 30S subunit, while leaderless mRNAs (with few or no 5′ nucleotides) are also frequent in some lineages.
- The initiator tRNA is **unformylated** Met-tRNA~i~, delivered by an **aIF2** homologous to eIF2.
- Factors include aIF1, aIF1A, aIF2, aIF5A (a homolog of eIF5A and bacterial EF-P in function), and aIF5B (homolog of IF2/eIF5B). Others have been found in different species (such as aIF6).
- The ribosome is 70S, but its proteins are more similar to the eukaryotic ones.

### Comparison of Initiation Across Domains

| Feature | Bacteria | Archaea | Eukaryotes (cytosol) |
| --- | --- | --- | --- |
| Initiator tRNA | fMet-tRNA^fMet^ | Met-tRNA~i~ | Met-tRNA~i~ |
| mRNA recognition | SD pairing with 16S rRNA | SD pairing in many mRNAs, plus leaderless | 5′ cap and scanning |
| Initiation factors | IF1, IF2, IF3 | aIF1, aIF1A, aIF2, aIF5B, others | At least 12 eIFs (eIF1 through eIF6, including multi-subunit eIF2, eIF3, eIF4F) |
| Cap-binding | None | None | eIF4E |
| GTPase factors | IF2 | aIF2, aIF5B | eIF2, eIF5B |
| Mechanism of start codon selection | IF3-aided codon–anticodon check in the P site, with SD positioning | Mixed | Scanning with eIF1, eIF1A, eIF5 checking |
| Polycistronic mRNA | Common | Common | Rare (monocistronic) |
| Typical regulation | mRNA structure, sRNAs, riboswitches | Not fully characterized | eIF2α phosphorylation, 4E-BP/mTORC1, uORFs |

### Initiation in Organelles

Mitochondria and chloroplasts have their own translation systems that resemble bacterial ones:

- **Chloroplasts** use 70S ribosomes, fMet-tRNA, SD-like sequences in many mRNAs, and bacterial-like factors (cpIF1, cpIF2, cpIF3).
- **Mammalian mitochondria** use 55S mitoribosomes and mtIF2 and mtIF3, with no SD sequences in most mRNAs (many mRNAs lack or have very short 5′ UTRs). A single initiator tRNA, mt-tRNA^Met^, is formylated for initiation by mitochondrial MTF, and it is also used for elongation. Mitochondrial mRNAs can start with AUG, AUA, or AUU in humans (reported start codon usage varies by transcript).

### Experimental Methods

| Method | What it reveals |
| --- | --- |
| Toeprinting (primer extension inhibition) | Location of ribosomes (30S or 48S complexes) on mRNA, with a signal about 15–17 nucleotides downstream of the P-site codon |
| Polysome profiling | Distribution of mRNAs between monosomes and polysomes, which indicates the average initiation and ribosome loading status |
| Ribosome profiling (Ribo-seq) | Genome-wide positions of ribosomes at nucleotide resolution. Using harringtonine or lactimidomycin to arrest initiating ribosomes maps start sites |
| Reporter assays (luciferase, bicistronic constructs) | Measure translational efficiency and IRES activity (with controls for cryptic promoters and splicing) |
| Cryo-EM | Structures of 43S, 48S, and 70S initiation intermediates |
| Single-molecule fluorescence (smFRET, ZMW) | Real-time kinetics of factor binding, tRNA arrival, and subunit joining |
| Reconstituted in vitro systems (yeast, mammalian, bacterial) | Define minimal factor requirements and kinetics of individual steps |
| Sucrose gradient sedimentation | Separation of 40S, 60S, 80S, and polysomes for assessing complex formation |

**Example**

The script below scores candidate AUG codons in an mRNA by their Kozak context (position −3 and position +4), and identifies the first strong-context AUG that a scanning ribosome would likely use. It illustrates how leaky scanning bypasses weak starts. The scoring rules are simplified, and real efficiency depends on many other features.

```python
def kozak_score(seq, aug_index):
    """Score the context of an AUG (RNA string) found at 0-based position aug_index.
    Returns (score, label) with +1 for each of: purine at -3, G at +4."""
    score = 0
    pos_minus3 = aug_index - 3
    pos_plus4 = aug_index + 3  # first nucleotide after AUG is +4
    if pos_minus3 >= 0 and seq[pos_minus3] in "AG":
        score += 1
    if pos_plus4 < len(seq) and seq[pos_plus4] == "G":
        score += 1
    label = {2: "strong", 1: "adequate", 0: "weak"}[score]
    return score, label


def scan(seq):
    """Simulate scanning: report each AUG, in 5'->3' order, with its context."""
    results = []
    for i in range(len(seq) - 2):
        if seq[i:i + 3] == "AUG":
            score, label = kozak_score(seq, i)
            results.append((i, label))
    return results


mrna = "GGCUACAUGUCAGGCGCCACCAUGGCUGAAUAA"
hits = scan(mrna)
print("AUG positions (0-based) and Kozak context:")
for pos, label in hits:
    print(f"  position {pos:2d}: {label}")

first_strong = next((p for p, l in hits if l == "strong"), None)
print("First strong-context AUG:", first_strong)
```

**Output**



```
AUG positions (0-based) and Kozak context:
  position  6: weak
  position 20: strong
First strong-context AUG: 20
```

The first AUG (position 6) has a pyrimidine at −3 (C) and U at +4, so it is in a weak context, and a scanning 43S complex would often bypass it by leaky scanning. The second AUG (position 20) has A at −3 (from GCCACC**AUG**G, the −3 nucleotide is A) and G at +4, so it is a strong context. The code reports hits purely from sequence, and the actual outcome in cells also depends on the distance from the cap, the structure of the 5′ UTR, and the cellular concentrations of eIFs.

### Diseases and Therapeutic Relevance

| Area | Examples |
| --- | --- |
| Vanishing white matter disease | Mutations in the five subunits of **eIF2B** reduce guanine nucleotide exchange and cause a leukoencephalopathy sensitive to stress |
| Cancer | Dysregulated mTORC1/4E-BP/eIF4E signaling, eIF4E overexpression, and altered eIF3 levels are common in many tumors. Inhibitors of eIF4A (rocaglates, hippuristanol) and mTOR (rapamycin analogs, ATP-site inhibitors) are in preclinical and clinical development |
| Neurodegeneration | Chronic ISR activation has been observed in prion disease and other models. ISRIB and related compounds reduce ISR signaling in preclinical models (clinical relevance is under investigation) |
| Viral infection | Viruses use IRES elements, cleave eIF4G (picornavirus 2A protease), or counteract PKR to gain priority for viral translation |
| Antibacterial targets | Compounds that interfere with the initiation complex include **kasugamycin** (30S, near mRNA path), **edeine** (30S, P site), and **thiostrepton** (L11-binding region, affecting IF2 and elongation factors) |

### Common Misconceptions

- **Not all initiation uses a cap.** IRES elements, leaderless mRNAs, and other cap-independent mechanisms exist, although cap-dependent scanning is the dominant eukaryotic route.
- **Initiator tRNA is not the same as an elongator Met-tRNA.** The two have different sequence and structure features, and bacterial initiator tRNA is formylated.
- **The first AUG is not always the start codon.** In eukaryotes, context and leaky scanning mean that weak AUGs can be skipped, and a minority of mRNAs use near-cognate start codons.
- **The Shine–Dalgarno sequence is not used in eukaryotes.** Eukaryotic ribosomes are recruited by the cap and scanning, and the 18S rRNA does not contain an equivalent anti-SD element used for initiation.
- **The initiation factors do not remain with the ribosome during elongation.** They dissociate when the 70S or 80S initiation complex forms.
- **Phosphorylation of eIF2α does not stop all translation.** It reduces overall initiation, but certain uORF-containing mRNAs such as ATF4 are translated more efficiently.

**Conclusion**

Translation initiation positions the initiator tRNA at the correct start codon and assembles a ribosome ready for elongation. In bacteria, Shine–Dalgarno pairing, IF1, IF2, and IF3 direct the 30S subunit to the start codon and then permit 50S joining. In eukaryotes, the 43S preinitiation complex is recruited by the cap-binding eIF4F machinery and scans the 5′ untranslated region until the Kozak-context AUG is recognized by a multi-factor checkpoint involving eIF1, eIF1A, eIF2, and eIF5, and eIF5B then joins the 60S subunit. Alternative strategies (IRES, leaderless mRNAs, uORF-mediated reinitiation) expand the repertoire of regulation. Because initiation sets the reading frame and controls the rate of protein synthesis, it is the main target of translational control in health and disease and of several classes of antimicrobial and anticancer compounds.

**Related Topics**

- Translation elongation and the role of EF-Tu, EF-G, eEF1A, and eEF2
- Translation termination and ribosome recycling
- Initiator tRNA structure and aminoacylation
- Ribosome structure and decoding center function
- Integrated stress response and eIF2B regulation
- mTOR signaling and translational control
- IRES elements and viral translation strategies
- Upstream open reading frames and translational reinitiation
- Ribosome profiling and translatome analysis
- Mitochondrial translation initiation
- mRNA structure, riboswitches, and sRNA regulation in bacteria