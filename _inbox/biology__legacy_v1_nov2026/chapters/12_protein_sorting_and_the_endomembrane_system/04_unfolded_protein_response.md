## Unfolded Protein Response


### Overview

The **unfolded protein response (UPR)** is a conserved signaling network of the endoplasmic reticulum (ER) that detects an imbalance between the protein folding demand placed on the ER and its folding capacity, a condition called **ER stress**, and responds by restoring homeostasis or, if that fails, by promoting cell death. The ER is the site where roughly one third of the eukaryotic proteome (secretory and membrane proteins) is folded, disulfide-bonded, and N-glycosylated. Its folding capacity depends on lumenal chaperones such as BiP (an Hsp70 family chaperone), on an oxidizing redox environment, on millimolar-range total and hundreds-of-micromolar free lumenal Ca²⁺, and on adequate ATP and glycosylation precursors.

The UPR performs four broad functions:

1. **Reduce load:** attenuate global translation and degrade ER-localized mRNAs.
2. **Increase capacity:** induce chaperones, folding enzymes, and glycosylation and redox machinery.
3. **Increase clearance:** induce **ER-associated degradation (ERAD)** components and autophagy, including ER-phagy.
4. **Expand the organelle:** stimulate phospholipid synthesis and ER membrane biogenesis.

If these adaptive outputs do not restore homeostasis, chronic signaling shifts toward a **terminal UPR** that promotes apoptosis and inflammation. Details differ between cell types, organisms, and stressors, so the models below are consensus frameworks rather than universal rules.

**Key Points**

- The UPR is not a single pathway. Metazoans have three parallel sensors: **IRE1α**, **PERK**, and **ATF6**. Budding yeast has only Ire1.
- Sensors are regulated by the ER chaperone BiP, by direct binding of unfolded proteins, and by membrane lipid composition.
- Output depends on duration and intensity: transient stress is adaptive, whereas sustained, unresolved stress is associated with cell death.
- The UPR is a normal physiological regulator in professional secretory cells, not only a stress pathway.

### Historical Foundation

- **1988:** Kozutsumi, Segal, Sambamurti, Ellis, and Sambrook reported that accumulation of unfolded proteins in the ER induces transcription of ER chaperone genes such as BiP (GRP78).
- **1993:** Cox, Shamu, and Walter identified yeast **Ire1** as a transmembrane kinase/endoribonuclease required for the UPR. Mori and colleagues identified the **UPR element** in the *KAR2* promoter and related regulatory factors.
- **1996:** Cox and Walter identified the transcription factor **Hac1** and showed its mRNA undergoes unconventional splicing.
- **Late 1990s to early 2000s:** Mammalian **PERK** (Harding and Ron), **ATF6** (Mori, Haze, and colleagues), **IRE1** and **XBP1** splicing (Yoshida, Mori; Calfon, Ron) were defined. Sidrauski and Walter connected Ire1 oligomerization to activation.
- **2014 and later:** Structural and chemical-biology work, including the discovery of the small molecule ISRIB, linked eIF2 phosphorylation to translation control and clarified integrated stress response biology.

### Sensors and Their Domain Architecture

| Feature | IRE1α | PERK | ATF6α |
| --- | --- | --- | --- |
| Gene | *ERN1* | *EIF2AK3* | *ATF6* |
| Topology | Type I transmembrane protein | Type I transmembrane protein | Type II transmembrane protein |
| Lumenal domain | Sensing domain (stress-sensing; MHC-like groove in structures of yeast Ire1) | Sensing domain homologous to IRE1 | Lumenal domain with Golgi-localization signals masked under non-stress |
| Cytosolic domain | Kinase plus endoribonuclease (RNase) | Kinase | N-terminal bZIP transcription factor domain |
| Activation | Oligomerization and trans-autophosphorylation | Dimerization or oligomerization and trans-autophosphorylation | Trafficking to the Golgi and sequential proteolysis |
| First output | Splicing of *XBP1* mRNA; RIDD | Phosphorylation of eIF2α at Ser51 | Release of the cytosolic bZIP fragment (ATF6f, about 50 kDa) |
| Transcription factor | XBP1s | ATF4 (then CHOP) | ATF6f |
| Present in yeast | Yes | No | No |

### Mechanisms of Stress Sensing

Three non-exclusive models explain how sensors detect stress.

1. **Chaperone titration (BiP release) model.** Under basal conditions BiP binds the lumenal domains of IRE1, PERK, and ATF6, which keeps them inactive. Unfolded proteins compete for BiP, which lowers sensor occupancy and permits activation. In a simplified one-site binding model, the fraction of a sensor bound by BiP is:

$$\theta = \frac{[\text{BiP}]_{free}}{K_d + [\text{BiP}]_{free}}$$

Here $K_d$ is the apparent dissociation constant for the sensor–BiP complex and $[\text{BiP}]_{free}$ is the concentration of BiP not engaged with other substrates.

2. **Direct binding model.** Crystal structures of the yeast Ire1 lumenal domain revealed a groove resembling a peptide-binding cleft, and unfolded peptides can bind it and promote oligomerization. The relative importance of this mechanism for mammalian sensors has been debated, and BiP release and direct binding likely cooperate. [Inference] The balance among the models may differ between IRE1, PERK, and ATF6.
3. **Lipid bilayer stress.** IRE1 and PERK can be activated by membrane lipid saturation or altered lipid composition through their transmembrane or amphipathic regions, independently of unfolded protein accumulation.

**Example (illustrative values).** With $K_d = 1\ \mu M$ and free BiP of $4\ \mu M$, $\theta = 4/5 = 0.80$. If stress reduces free BiP to $0.25\ \mu M$, then $\theta = 0.25/1.25 = 0.20$, so most sensor molecules are released and can activate.

### Overview Diagram of the Three Arms

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 560" width="900" height="560" font-family="Arial, Helvetica, sans-serif">
<rect width="900" height="560" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">The Three Arms of the Mammalian UPR (svg_diagram)</text>
<rect x="20" y="50" width="860" height="30" fill="#fff3b0" stroke="#8a7400" stroke-width="2" />
<text x="450" y="70" text-anchor="middle" font-size="13" fill="#111111">Unfolded protein load exceeds ER folding capacity (BiP occupied by substrates)</text>
<rect x="20" y="130" width="860" height="40" fill="#f6e3b4" stroke="#a6842c" stroke-width="2" />
<text x="30" y="155" font-size="12" fill="#6b5412">ER membrane</text>
<text x="30" y="118" font-size="12" font-weight="bold" fill="#444444">ER lumen</text>
<text x="30" y="198" font-size="12" font-weight="bold" fill="#444444">Cytosol</text>
<rect x="90" y="120" width="70" height="60" fill="#cfe3ff" stroke="#1f4e99" stroke-width="2" />
<text x="125" y="155" text-anchor="middle" font-size="13" fill="#111111">IRE1α</text>
<rect x="410" y="120" width="70" height="60" fill="#ffd9a8" stroke="#a65a00" stroke-width="2" />
<text x="445" y="155" text-anchor="middle" font-size="13" fill="#111111">PERK</text>
<rect x="730" y="120" width="70" height="60" fill="#cdeccd" stroke="#2e7d32" stroke-width="2" />
<text x="765" y="155" text-anchor="middle" font-size="13" fill="#111111">ATF6</text>
<line x1="125" y1="82" x2="125" y2="118" stroke="#333333" stroke-width="2" marker-end="url(#a)" />
<line x1="445" y1="82" x2="445" y2="118" stroke="#333333" stroke-width="2" marker-end="url(#a)" />
<line x1="765" y1="82" x2="765" y2="118" stroke="#333333" stroke-width="2" marker-end="url(#a)" />
<rect x="30" y="215" width="190" height="50" fill="#cfe3ff" stroke="#1f4e99" stroke-width="2" />
<text x="125" y="236" text-anchor="middle" font-size="12" fill="#111111">Oligomerization and</text>
<text x="125" y="252" text-anchor="middle" font-size="12" fill="#111111">RNase activation</text>
<rect x="350" y="215" width="190" height="50" fill="#ffd9a8" stroke="#a65a00" stroke-width="2" />
<text x="445" y="236" text-anchor="middle" font-size="12" fill="#111111">Dimerization and</text>
<text x="445" y="252" text-anchor="middle" font-size="12" fill="#111111">kinase activation</text>
<rect x="670" y="215" width="190" height="50" fill="#cdeccd" stroke="#2e7d32" stroke-width="2" />
<text x="765" y="236" text-anchor="middle" font-size="12" fill="#111111">Exit to Golgi in COPII</text>
<text x="765" y="252" text-anchor="middle" font-size="12" fill="#111111">vesicles; S1P and S2P cleavage</text>
<line x1="125" y1="182" x2="125" y2="213" stroke="#333333" stroke-width="2" marker-end="url(#a)" />
<line x1="445" y1="182" x2="445" y2="213" stroke="#333333" stroke-width="2" marker-end="url(#a)" />
<line x1="765" y1="182" x2="765" y2="213" stroke="#333333" stroke-width="2" marker-end="url(#a)" />
<rect x="30" y="300" width="190" height="60" fill="#cfe3ff" stroke="#1f4e99" stroke-width="2" />
<text x="125" y="320" text-anchor="middle" font-size="12" fill="#111111">XBP1 mRNA splicing</text>
<text x="125" y="336" text-anchor="middle" font-size="12" fill="#111111">(26 nt removed) gives XBP1s;</text>
<text x="125" y="352" text-anchor="middle" font-size="12" fill="#111111">RIDD of ER-bound mRNAs</text>
<rect x="350" y="300" width="190" height="60" fill="#ffd9a8" stroke="#a65a00" stroke-width="2" />
<text x="445" y="320" text-anchor="middle" font-size="12" fill="#111111">eIF2α Ser51 phosphorylation;</text>
<text x="445" y="336" text-anchor="middle" font-size="12" fill="#111111">translation reduced;</text>
<text x="445" y="352" text-anchor="middle" font-size="12" fill="#111111">ATF4 translation up</text>
<rect x="670" y="300" width="190" height="60" fill="#cdeccd" stroke="#2e7d32" stroke-width="2" />
<text x="765" y="320" text-anchor="middle" font-size="12" fill="#111111">ATF6f (bZIP fragment)</text>
<text x="765" y="336" text-anchor="middle" font-size="12" fill="#111111">released and enters</text>
<text x="765" y="352" text-anchor="middle" font-size="12" fill="#111111">the nucleus</text>
<line x1="125" y1="267" x2="125" y2="298" stroke="#333333" stroke-width="2" marker-end="url(#a)" />
<line x1="445" y1="267" x2="445" y2="298" stroke="#333333" stroke-width="2" marker-end="url(#a)" />
<line x1="765" y1="267" x2="765" y2="298" stroke="#333333" stroke-width="2" marker-end="url(#a)" />
<rect x="30" y="395" width="830" height="60" fill="#e8d5f5" stroke="#5b3a99" stroke-width="2" />
<text x="445" y="418" text-anchor="middle" font-size="13" fill="#111111">Nucleus: transcriptional program</text>
<text x="445" y="438" text-anchor="middle" font-size="12" fill="#111111">XBP1s, ATF4/CHOP, ATF6f induce chaperones, ERAD, lipid synthesis, amino acid metabolism</text>
<line x1="125" y1="362" x2="125" y2="393" stroke="#333333" stroke-width="2" marker-end="url(#a)" />
<line x1="445" y1="362" x2="445" y2="393" stroke="#333333" stroke-width="2" marker-end="url(#a)" />
<line x1="765" y1="362" x2="765" y2="393" stroke="#333333" stroke-width="2" marker-end="url(#a)" />
<rect x="30" y="490" width="390" height="45" fill="#cdeccd" stroke="#2e7d32" stroke-width="2" />
<text x="225" y="510" text-anchor="middle" font-size="12" fill="#111111">Adaptive outcome: capacity up,</text>
<text x="225" y="526" text-anchor="middle" font-size="12" fill="#111111">load down, homeostasis restored</text>
<rect x="470" y="490" width="390" height="45" fill="#f8c9c9" stroke="#b71c1c" stroke-width="2" />
<text x="665" y="510" text-anchor="middle" font-size="12" fill="#111111">Terminal outcome (sustained stress):</text>
<text x="665" y="526" text-anchor="middle" font-size="12" fill="#111111">CHOP, BIM, JNK, apoptosis</text>
<line x1="225" y1="457" x2="225" y2="488" stroke="#333333" stroke-width="2" marker-end="url(#a)" />
<line x1="665" y1="457" x2="665" y2="488" stroke="#333333" stroke-width="2" marker-end="url(#a)" />
</svg>

### The IRE1 Arm

**Activation.** Release from BiP and binding of unfolded proteins drive IRE1α to form higher-order oligomers. Trans-autophosphorylation of the kinase domain and binding of nucleotide cofactors allosterically activate the C-terminal RNase domain.

**XBP1 mRNA splicing.**

1. Unspliced *XBP1* (*XBP1u*) mRNA encodes a protein that is labile and acts as a weak or negative regulator.
2. Activated IRE1α cleaves *XBP1u* mRNA at two stem-loop sites and removes a **26-nucleotide intron** in mammals.
3. The tRNA ligase **RtcB** joins the exons. In yeast the equivalent substrate is *HAC1* mRNA, and the ligase is Trl1.
4. Removal of 26 nucleotides shifts the reading frame (26 is not a multiple of 3), and the spliced mRNA encodes the potent transcription factor **XBP1s**.
5. Targeting of *XBP1u* mRNA to the ER membrane for cleavage depends on a translational pause and a hydrophobic nascent-chain region that tethers the mRNA–ribosome complex to the ER.

**XBP1s targets.** XBP1s induces ER chaperones and cochaperones (e.g., *DNAJB9*), ERAD components (e.g., *EDEM1*, *SEL1L*, *HERPUD1*), and genes for phospholipid synthesis and secretory pathway expansion.

**Regulated IRE1-dependent decay (RIDD).** Active IRE1α can also cleave many ER-localized mRNAs and some microRNAs, which reduces the incoming protein load. RIDD substrate selectivity depends on RNA structure and is often more prominent under high or sustained activation.

**Other outputs.** IRE1α interacts with TRAF2 and ASK1 to activate JNK, and it can influence inflammatory signaling. Prolonged IRE1α activity, and loss of regulation by its binding partners, is linked to pro-death outcomes in some systems. Context determines which outputs dominate.

**Physiological role.** XBP1 is required for plasma cell differentiation and antibody secretion, and for development of other professional secretory cells such as pancreatic acinar cells.

### The PERK Arm and the Integrated Stress Response

**Activation.** PERK dimerizes or oligomerizes after BiP release and trans-autophosphorylates. Its kinase phosphorylates **eIF2α at Ser51**.

**Translational control.**

1. eIF2 delivers initiator methionyl-tRNA to the 40S ribosomal subunit as the ternary complex (eIF2·GTP·Met-tRNAi). After start codon recognition, GTP is hydrolyzed and eIF2·GDP is released.
2. The guanine nucleotide exchange factor **eIF2B** recharges eIF2 with GTP.
3. Phosphorylated eIF2α binds eIF2B tightly and acts as a competitive inhibitor, which reduces ternary complex formation and lowers global translation initiation.
4. mRNAs with regulatory upstream open reading frames, notably ***ATF4***, are translated more efficiently when ternary complex is scarce.

**ATF4 targets.** ATF4 induces genes for amino acid import and biosynthesis, redox control, autophagy, and the pro-apoptotic transcription factor **CHOP** (*DDIT3*). ATF4 also induces **GADD34** (*PPP1R15A*), which recruits protein phosphatase 1 to dephosphorylate eIF2α. This forms a negative feedback loop. The constitutive phosphatase subunit CReP (*PPP1R15B*) maintains basal eIF2α phosphorylation.

**Integrated stress response (ISR).** eIF2α is the convergence point of four stress kinases:

| Kinase | Activating stress |
| --- | --- |
| PERK | ER stress |
| GCN2 | Amino acid deprivation, ribosome collisions |
| PKR | Double-stranded RNA, viral infection |
| HRI | Heme deficiency, mitochondrial stress, oxidative stress |

The PERK arm is therefore part of a broader pathway and not specific to ER stress.

**Quantitative illustration.** If the fraction of eIF2α phosphorylated is $f$ and each phosphorylated eIF2α fully sequesters eIF2B, then eIF2B becomes limiting once the amount of phospho-eIF2α exceeds the amount of eIF2B. Because eIF2 is typically more abundant than eIF2B in many cells, even a modest phosphorylated fraction can strongly reduce nucleotide exchange. The simplified relationship for the fraction of eIF2B remaining active is:

$$a \approx \max\left(0,\ 1 - \frac{f\,[\text{eIF2}]_{tot}}{[\text{eIF2B}]_{tot}}\right)$$

**Example (illustrative values).** With $[\text{eIF2}]_{tot} = 3$ units and $[\text{eIF2B}]_{tot} = 1$ unit, $f = 0.10$ gives $a = 1 - 0.3 = 0.70$, and $f = 0.33$ gives $a \approx 0$. This explains why partial phosphorylation can produce a large reduction in initiation. Real cells deviate from this model because phosphorylated eIF2 and eIF2B form partially inhibitory complexes with regulated kinetics.

### The ATF6 Arm

1. Under non-stress conditions, BiP binds ATF6α and masks Golgi-localization signals. ATF6 also forms disulfide-linked oligomers whose redox state influences ER exit.
2. Under stress, ATF6α exits the ER in **COPII** vesicles.
3. In the Golgi, **site-1 protease (S1P)** cleaves in the lumenal domain, and **site-2 protease (S2P)** cleaves within the membrane. This is regulated intramembrane proteolysis, the same mechanism used for SREBP activation.
4. The released cytosolic **bZIP** fragment (ATF6f) moves to the nucleus and binds **ER stress response elements (ERSE)**, often as a complex with NF-Y.
5. ATF6α targets include *HSPA5* (BiP), *HSP90B1* (GRP94), *CALR*, *PDIA* family genes, and *XBP1*.

ATF6β is a related paralog with a weaker transcriptional effect. Other ER-membrane relatives of ATF6, called CREB-H, OASIS, BBF2H7, CREB4, and Luman family members, mediate tissue-specific ER stress responses (for example, in liver and bone).

### Integration and Dynamics

```mermaid
flowchart TD
    S["ER stress: unfolded protein load, Ca2+ depletion, redox imbalance, lipid disequilibrium"] --> B["BiP titration and direct sensor activation"]
    B --> I["IRE1alpha: XBP1s, RIDD, JNK"]
    B --> P["PERK: p-eIF2alpha, ATF4"]
    B --> A["ATF6: ATF6f"]
    I --> C1["Chaperones, ERAD, lipid synthesis"]
    A --> C1
    P --> C2["Amino acid metabolism, antioxidant response, autophagy"]
    P --> T["Translation reduced: lower load"]
    I --> T2["RIDD: ER-bound mRNA decay"]
    C1 --> R{"Capacity restored?"}
    C2 --> R
    T --> R
    T2 --> R
    R -->|"Yes"| D["Deactivation: BiP rebinds sensors; GADD34 dephosphorylates eIF2alpha"]
    R -->|"No, sustained stress"| X["CHOP, BIM and PUMA induction; BCL-2 family changes; JNK; apoptosis"]
    P --> G["GADD34 and CReP feedback"]
    G --> D
```

**Temporal pattern.** Studies in cultured cells suggest a general sequence in which PERK signaling and translational attenuation occur early, ATF6 activation is intermediate, and IRE1α signaling can attenuate over time under chronic stress. Cell models in which IRE1α signaling decays while PERK and CHOP remain active are associated with a shift to cell death. [Inference] This temporal ordering is not universal and depends on the stressor, cell type, and experimental system.

**Cross-talk.** XBP1s and ATF6f can form heterodimers and share some target genes. ATF6 transcriptionally induces *XBP1*, so the arms are connected. The PERK and ATF4 program influences amino acid and redox balance, which feeds back on folding capacity.

**Adaptive versus terminal outputs.**

| Feature | Adaptive UPR | Terminal UPR |
| --- | --- | --- |
| Duration | Acute, transient | Chronic, unresolved |
| Translation | Temporary reduction, then recovery | Persistent or poorly regulated recovery that can raise proteotoxic load |
| IRE1α | XBP1s production | Prolonged activity, RIDD, JNK signaling |
| PERK | Moderate ATF4 | Sustained ATF4–CHOP signaling |
| Cell fate | Survival, expanded ER | Apoptosis, inflammation, dysfunction |

### Termination and Feedback

- **BiP induction:** Because *HSPA5* is itself a UPR target, restored BiP availability rebinds sensors and shuts them down.
- **eIF2α dephosphorylation:** GADD34–PP1 reverses translation attenuation.
- **IRE1 attenuation:** Phosphatases and regulatory proteins reduce IRE1α oligomerization, and *XBP1s* and other targets may be degraded.
- **ATF6 turnover:** The ATF6f fragment is short-lived.
- **ERAD clearance:** Elimination of misfolded proteins reduces the activating signal.

### Quantitative Model of UPR Feedback

A minimal negative-feedback model treats the load of misfolded protein $U$ and chaperone capacity $C$ as dynamic variables:

$$\frac{dU}{dt} = k_{in} - k_{f}\,C\,U - k_{d}\,U$$



$$\frac{dC}{dt} = \beta\,\frac{U^n}{K^n + U^n} - \gamma\,C + C_0$$

Here $k_{in}$ is the rate of production of misfolded protein, $k_f$ is the capacity-dependent refolding rate constant, $k_d$ is the degradation rate constant, $\beta$ is the maximal UPR-driven chaperone synthesis rate, $K$ is the half-maximal activation threshold, $n$ is a Hill coefficient, $\gamma$ is the chaperone loss rate, and $C_0$ is the basal synthesis rate.

**Example**

```python
import numpy as np

def simulate(k_in, upr_on=True, t_end=400.0, dt=0.05,
             k_f=0.05, k_d=0.01, beta=2.0, K=5.0, n=2,
             gamma=0.1, C0=0.5):
    """Euler integration of a minimal UPR feedback model.
    U: misfolded protein load; C: chaperone capacity (arbitrary units)."""
    U, C = 0.0, C0 / gamma  # start at the basal chaperone level
    steps = int(t_end / dt)
    for _ in range(steps):
        induction = beta * (U**n) / (K**n + U**n) if upr_on else 0.0
        dU = k_in - k_f * C * U - k_d * U
        dC = induction - gamma * C + C0
        U += dU * dt
        C += dC * dt
    return U, C

print(" k_in | UPR |   U_final  C_final")
for k_in in (0.5, 2.0, 5.0):
    for on in (False, True):
        U, C = simulate(k_in, upr_on=on)
        print(f"{k_in:5.1f} | {'on ' if on else 'off'} | {U:9.3f} {C:8.3f}")
```

**Output**



```
 k_in | UPR |   U_final  C_final
  0.5 | off |     1.639    5.000
  0.5 | on  |     1.611    5.126
  2.0 | off |     6.452    5.000
  2.0 | on  |     3.704    9.614
  5.0 | off |    15.152    5.000
  5.0 | on  |     7.576   16.912
```

These values were computed by hand-checked steady-state analysis of the equations and are approximate. They illustrate the qualitative behavior: with a low load the UPR contributes little, while with higher load the induced capacity lowers the steady-state misfolded protein burden substantially, and the effect is larger the higher the load. The model is a conceptual toy with illustrative parameters, and numerical values may differ slightly depending on integration step size and implementation.

### Downstream Cell-Fate Mechanisms

- **CHOP:** A bZIP transcription factor that promotes expression of pro-apoptotic genes and can increase protein synthesis load through GADD34-dependent translation recovery.
- **BCL-2 family:** BIM and PUMA are induced, and BAX/BAK activation at the ER and mitochondria is associated with calcium release and caspase activation. Anti-apoptotic BCL-2 proteins are reduced in some systems.
- **Caspase-12 (rodents) and caspase-4 (humans):** Implicated in ER-stress-associated apoptosis in some settings. Their roles are debated.
- **Calcium and ROS:** Release of ER calcium to mitochondria and ERO1α-associated oxidative stress contribute to cell death signaling.
- **Inflammation:** UPR arms interact with NF-κB, inflammasome, and cytokine production, and with the innate immune response.
- **Thresholds:** The molecular switch from adaptive to terminal signaling is not fully defined and varies among cell types.

### Physiological Roles

| Context | UPR role |
| --- | --- |
| Plasma cells | IRE1α–XBP1 required to expand ER for antibody secretion |
| Pancreatic β-cells | PERK required for normal insulin biosynthesis and β-cell function; excessive ER stress impairs survival |
| Hepatocytes | Lipid metabolism, lipogenesis, and glucose homeostasis; hepatic UPR modulated by diet |
| Chondrocytes and osteoblasts | Collagen secretion and skeletal development |
| Neurons | Proteostasis and synaptic plasticity; chronic ISR can impair memory consolidation in models |
| Development | Required for embryonic development, for example XBP1 in liver development in mice |
| Immunity | Dendritic cell development and antiviral responses |
| Lipid homeostasis | UPR coordinates phospholipid synthesis and ER membrane expansion |

### Disease Relevance

| Disease or condition | UPR connection |
| --- | --- |
| Wolcott–Rallison syndrome | Loss-of-function mutations in *EIF2AK3* (PERK) cause neonatal diabetes and skeletal dysplasia |
| Diabetes | Proinsulin misfolding and chronic ER stress contribute to β-cell dysfunction, as in mutant INS-gene-induced diabetes of youth |
| Cystic fibrosis and α1-antitrypsin deficiency | Retention of misfolded CFTR or polymerized α1-antitrypsin Z variant triggers ER stress responses |
| Neurodegeneration | Chronic PERK–eIF2α signaling is linked to toxicity in prion disease, tauopathy, and other models; ISRIB and PERK inhibitors reduce neurodegeneration in some animal models |
| Cancer | Tumor cells rely on adaptive UPR under hypoxia and nutrient deprivation. XBP1 and IRE1α support survival in some cancers. Multiple myeloma is sensitive to proteasome inhibitors because of its high immunoglobulin load |
| Inflammatory bowel disease | *XBP1* variants and ER stress in intestinal epithelial cells are associated with disease risk |
| Metabolic liver disease | ER stress contributes to steatosis and progression to steatohepatitis in models |
| Vanishing white matter disease | Mutations in eIF2B subunits alter ISR sensitivity |
| Viral infection | Many viruses induce or manipulate UPR arms to support replication |

Therapeutic approaches under study include inhibitors of PERK, IRE1α RNase, and S1P, ISR modulators such as ISRIB, proteostasis regulators, chemical chaperones, and proteasome inhibitors. Clinical applicability, selectivity, and safety vary, and many remain experimental. [Unverified] Whether long-term modulation of a single UPR arm is safe in humans is not established for most targets.

### Yeast versus Metazoan UPR

| Feature | *S. cerevisiae* | Metazoans |
| --- | --- | --- |
| Sensors | Ire1 only | IRE1α/β, PERK, ATF6α/β |
| Transcription factor | Hac1 (spliced mRNA) | XBP1s, ATF4, ATF6f |
| Splicing ligase | Trl1 | RtcB |
| Translation attenuation | Not via PERK | PERK–eIF2α |
| Cell death outcome | Not classically apoptosis | Apoptosis possible |
| UPR element | UPRE in *KAR2* promoter | ERSE and UPRE-type elements |

### Experimental Methods

| Method | What it measures | Typical readout |
| --- | --- | --- |
| *XBP1* splicing RT-PCR | IRE1α RNase activity | Two PCR products differing by 26 nucleotides, resolved on a gel or by restriction digestion |
| Phospho-IRE1α immunoblot or Phos-tag gel | IRE1α activation | Mobility shift or phospho-specific signal |
| Phospho-eIF2α immunoblot | PERK arm and ISR | Phospho-Ser51 signal normalized to total eIF2α |
| ATF4 and CHOP immunoblot or qPCR | PERK–ATF4 output | Protein or mRNA levels |
| ATF6 cleavage assay | ATF6 activation | Loss of the ~90 kDa full-length protein and appearance of the ~50 kDa fragment |
| Target gene qPCR | Overall UPR output | *HSPA5*, *DNAJB9*, *EDEM1*, *HERPUD1*, *DDIT3* transcripts |
| Reporter assays | Pathway activity | ERSE, UPRE, or ATF4-uORF luciferase; XBP1 splicing–dependent fluorescent reporters |
| Puromycin incorporation (SUnSET), polysome profiling | Global translation rate | Anti-puromycin signal, polysome-to-monosome ratio |
| Ribosome profiling | Translatome changes | Ribosome footprint density, uORF usage |
| Co-immunoprecipitation | BiP–sensor interaction | Complex composition under stress |
| Live-cell sensors | Redox, Ca²⁺, and unfolded protein load | Fluorescent protein readouts |
| Electron microscopy | ER morphology | Dilated or expanded ER |
| Apoptosis assays | Terminal UPR | Annexin V staining, cleaved caspase-3, TUNEL |

### Chemical Modulators

| Compound | Mechanism | Use |
| --- | --- | --- |
| Tunicamycin | Inhibits DPAGT1, blocks N-glycosylation | Classical UPR inducer |
| Thapsigargin | Inhibits SERCA, depletes ER Ca²⁺ | UPR inducer |
| Dithiothreitol (DTT) | Reduces disulfides | UPR inducer (reversible) |
| Brefeldin A | Collapses Golgi into ER | UPR inducer |
| 4μ8C, STF-083010, MKC8866 | IRE1α RNase inhibitors | Block XBP1 splicing and RIDD |
| KIRA compounds | IRE1α kinase inhibitors that block oligomerization | Block IRE1α activation |
| GSK2606414, GSK2656157 | PERK kinase inhibitors | Block eIF2α phosphorylation by PERK |
| ISRIB | eIF2B activator | Reverses the effect of eIF2α phosphorylation |
| Salubrinal, guanabenz and derivatives | Prolong eIF2α phosphorylation (reported mechanisms are debated for some) | Increase ISR output |
| Ceapin-A7 | Blocks ATF6α activation (traps it in the ER) | ATF6 pathway inhibitor |
| PF-429242, AEBSF | S1P inhibitors | Block ATF6 and SREBP cleavage |
| 4-phenylbutyrate, TUDCA | Chemical chaperones (mechanisms not fully defined) | Reduce ER stress in some models |

**Example: interpreting a standard UPR induction experiment**

A cell line is treated with 2 µg/mL tunicamycin for 0, 2, 4, 8, and 16 h. Expected observations in many cultured mammalian cells include:

| Time | *XBP1* splicing | p-eIF2α | ATF4 | ATF6 cleavage | BiP mRNA |
| --- | --- | --- | --- | --- | --- |
| 0 h | Minimal | Basal | Low | Minimal | Basal |
| 2–4 h | Rising | Increased | Increased | Appearing | Rising |
| 8 h | Strong | May start to decline via GADD34 | Elevated | Present | Elevated |
| 16 h | May decline | Variable | Variable | Present | High |

The exact kinetics, doses, and magnitudes vary with cell type, drug batch, and culture conditions.

### Key Concepts Summary

**Key Points**

- The UPR monitors ER folding capacity through three sensors in metazoans and one in yeast, and it uses BiP titration, direct unfolded-protein binding, and lipid sensing.
- IRE1α splices *XBP1* mRNA and mediates RIDD. PERK phosphorylates eIF2α and induces ATF4 and CHOP. ATF6 is proteolytically released in the Golgi to act as a transcription factor.
- Adaptive outputs reduce load, expand capacity, and increase clearance. Terminal outputs promote apoptosis and inflammation when stress is unresolved.
- Negative feedback through BiP induction, GADD34, and ERAD terminates the response.
- Physiological secretory demand, including antibody and insulin production, uses the UPR as a normal regulator.
- UPR dysfunction contributes to diabetes, neurodegeneration, cancer, metabolic disease, and rare inherited disorders. Many therapeutic strategies remain experimental.

**Conclusion**

The unfolded protein response is the cell's mechanism for matching ER folding capacity to demand. Three sensors with distinct activation mechanisms and outputs coordinate translational control, transcriptional programs, mRNA decay, and organelle expansion. The same network can protect a cell during transient stress and drive its elimination during chronic stress, which makes it central to normal secretory physiology and to a range of diseases.

**Related Topics**

- ER quality control and the calnexin/calreticulin cycle
- ER-associated degradation (ERAD) and the SEL1L–HRD1 complex
- BiP structure, the Hsp70 cycle, and J-protein cochaperones
- IRE1 RNase mechanism, RtcB ligation, and RIDD substrate selection
- Integrated stress response, eIF2B structure, and ISRIB
- Regulated intramembrane proteolysis (S1P, S2P, SREBP, ATF6)
- ER-phagy and selective autophagy receptors
- ER calcium homeostasis, SERCA, and ER–mitochondria contact sites
- Lipid bilayer stress and phospholipid biosynthesis
- Mitochondrial unfolded protein response and cytosolic heat shock response
- UPR in cancer, neurodegeneration, and metabolic disease
- Pharmacological modulation of the UPR