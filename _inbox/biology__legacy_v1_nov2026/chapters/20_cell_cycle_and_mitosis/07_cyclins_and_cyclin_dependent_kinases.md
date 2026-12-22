## Cyclins and Cyclin Dependent Kinases

### Overview

**Cyclin-dependent kinases (CDKs)** are a family of proline-directed serine/threonine protein kinases. They become active only when bound to a regulatory subunit, usually a **cyclin**. Cyclin–CDK complexes phosphorylate hundreds of substrates and drive the cell through the phases of the cell cycle (G1, S, G2, M). Cyclin concentrations rise and fall through synthesis and ubiquitin-mediated proteolysis, whereas the CDK catalytic subunits are present at roughly constant levels. Activity is therefore governed by cyclin availability, by phosphorylation of the CDK itself, and by inhibitory proteins.

Terms used throughout:

- **Rb (retinoblastoma protein, RB1):** a tumor suppressor that binds E2F transcription factors and represses E2F target genes until it is phosphorylated by CDKs.
- **E2F:** a family of transcription factors, partnered with DP proteins, that activates genes needed for S phase.
- **APC/C (anaphase-promoting complex/cyclosome):** a multi-subunit ubiquitin ligase that, with co-activators Cdc20 or Cdh1, targets proteins such as cyclin B and securin for proteasomal degradation.
- **CKI (CDK inhibitor):** a protein that binds a CDK or cyclin–CDK complex and suppresses its activity.
- **Restriction point:** the late-G1 commitment point after which a cell no longer requires mitogenic signaling to complete the cycle.

**Key Points**

- Cyclin–CDK activity requires cyclin binding, activating phosphorylation of the T-loop by CAK, and the absence of inhibitory phosphorylation or CKI binding.
- Human cell-cycle CDKs are CDK1, CDK2, CDK4, and CDK6. Major cell-cycle cyclins are D, E, A, and B types.
- Cyclin D–CDK4/6 and cyclin E–CDK2 phosphorylate Rb and release E2F, driving the G1/S transition. Cyclin A–CDK2 supports S phase. Cyclin B–CDK1 drives mitotic entry.
- Mitotic entry is a bistable, switch-like transition produced by positive feedback loops through Cdc25 phosphatases and Wee1/Myt1 kinases.
- Mitotic exit requires APC/C-dependent destruction of cyclin B and the reversal of CDK phosphorylation by phosphatases.
- Deregulation of the cyclin D–CDK4/6–Rb axis is common in cancer, and CDK4/6 inhibitors are approved drugs.

---

### Historical Background

| Discovery | Contribution |
| --- | --- |
| Maturation-promoting factor (MPF), described in frog oocytes (Masui and Markert, 1971) | Cytoplasmic activity that drives oocytes into M phase |
| *cdc* mutants of budding yeast (Hartwell) | Defined genes controlling cell-cycle transitions, including *CDC28* |
| *cdc2* and *cdc25* in fission yeast (Nurse) | Identified the central cell-cycle kinase; a human homolog (CDK1) was shown to rescue yeast *cdc2* mutants |
| Cyclins in sea urchin embryos (Hunt) | Proteins that accumulate during interphase and are destroyed at each mitosis |
| Purification of MPF (Lohka, Hayes, and Maller, 1988) | MPF identified as a complex of Cdc2 (CDK1) and cyclin B |

Hartwell, Nurse, and Hunt shared the 2001 Nobel Prize in Physiology or Medicine for these discoveries.

---

### Families of Cyclins and CDKs

Humans have about 20 CDKs and roughly 29 cyclins or cyclin-related proteins, depending on classification. Only a subset acts in cell-cycle progression. Others regulate transcription, splicing, or neuronal function.

| CDK | Cyclin or activator partner | Principal function |
| --- | --- | --- |
| CDK1 (CDC2) | Cyclin B1, B2; cyclin A2 | Mitotic entry and progression; MPF |
| CDK2 | Cyclin E1, E2; cyclin A2 | G1/S transition and S phase |
| CDK4, CDK6 | Cyclin D1, D2, D3 | G1 progression; Rb phosphorylation |
| CDK7 | Cyclin H, with MAT1 | CDK-activating kinase (CAK); TFIIH-associated RNA polymerase II CTD phosphorylation |
| CDK8, CDK19 | Cyclin C | Mediator-associated transcriptional regulation |
| CDK9 | Cyclin T1, T2 | P-TEFb; transcription elongation |
| CDK12, CDK13 | Cyclin K | Transcription elongation; expression of DNA damage response genes |
| CDK5 | p35, p39 (non-cyclin activators) | Neuronal functions; not a cell-cycle CDK |
| CDK11 | Cyclin L | Transcription, splicing, and mitotic functions |

Cyclin F is an F-box protein that serves as a substrate receptor for an SCF ubiquitin ligase and has no well-established canonical CDK partner. Cyclin B3 acts mainly in meiosis and certain developmental contexts.

#### Cyclin Structure

All cyclins share a **cyclin box**, a helical fold of about 100 residues that binds the CDK. Cyclin A contains two repeats of this fold, with the N-terminal fold contacting the CDK. Beyond the cyclin box, cyclins carry additional motifs that determine localization, substrate docking, and destruction:

- **Destruction box (D-box, consensus RxxLxxxxN)** and **KEN box:** degrons recognized by APC/C co-activators.
- **Hydrophobic patch (MRAIL motif in the cyclin box):** docks substrates carrying an **RxL (Cy)** motif.
- **PEST sequences:** associated with rapid turnover of G1 cyclins such as cyclin D and cyclin E.

---

### Mechanism of CDK Activation

#### Structure of the CDK

A CDK has the bilobal protein kinase fold: an N-terminal lobe rich in β-sheet that contains the αC helix, and a C-terminal helical lobe. ATP sits in the cleft between them. In CDK1 and CDK2 the αC helix carries the **PSTAIRE** sequence, which contacts the cyclin. In CDK4 and CDK6 the equivalent motifs are PISTVRE and PLSTIRE.

Residue numbers below refer to human proteins.

| Feature | CDK2 | CDK1 | Role |
| --- | --- | --- | --- |
| Catalytic Lys | Lys33 | Lys33 | Positions ATP phosphates |
| αC-helix Glu | Glu51 | Glu51 | Forms a salt bridge with the catalytic Lys when the helix is correctly oriented |
| Activating T-loop Thr | Thr160 | Thr161 | Phosphorylated by CAK; stabilizes the T-loop and substrate-binding groove |
| Inhibitory Thr/Tyr | Thr14, Tyr15 | Thr14, Tyr15 | Phosphorylation in the ATP-binding loop inhibits activity |

CDK4 and CDK6 use Thr172 and Thr177, respectively, as the activating T-loop sites.

#### Steps of Activation

1. **Monomeric CDK is inactive.** The T-loop blocks the substrate-binding site, and the αC helix is displaced so the catalytic Lys–Glu pair cannot form.
2. **Cyclin binding rearranges the active site.** The αC helix rotates into the active position, restoring the Lys–Glu salt bridge. The T-loop is partly displaced, giving the complex low to moderate activity.
3. **CAK phosphorylates the T-loop Thr.** In metazoans the CAK is the CDK7–cyclin H–MAT1 complex. In budding yeast a monomeric kinase, Cak1, performs this role. The phospho-Thr contacts basic residues and locks the T-loop in the active conformation.
4. **Inhibitory phosphorylation may override activation.** Wee1 and Myt1 phosphorylate Thr14 and Tyr15. Wee1 acts mainly on Tyr15 and is largely nuclear. Myt1 phosphorylates both Thr14 and Tyr15 and is membrane-associated. **Cdc25 phosphatases** (Cdc25A, B, C) remove these phosphates.
5. **CKI binding.** INK4 and Cip/Kip proteins inhibit the CDK or the complex.
6. **Dephosphorylation and degradation reset the system.** Phosphatases such as KAP (CDKN3) remove T-loop phosphate on CDK2, and ubiquitin-mediated cyclin degradation returns the CDK to its monomeric state.

```mermaid
flowchart TD
    A["Monomeric CDK: inactive, T-loop blocks substrate site"] -->|"cyclin binding"| B["Cyclin-CDK: alpha-C helix repositioned, partial activity"]
    B -->|"CAK: CDK7-cyclin H-MAT1 phosphorylates T-loop Thr"| C["Fully active cyclin-CDK"]
    B -->|"Wee1 and Myt1 phosphorylate Thr14 and Tyr15"| D["Primed but inhibited complex"]
    D -->|"Cdc25 phosphatases remove phosphates"| C
    C -->|"CKI binding: p21, p27, p57, INK4"| E["Inhibited complex"]
    C --> F["Phosphorylation of S/T-P substrates"]
    C -->|"cyclin ubiquitylation and proteolysis"| G["Free CDK"]
    G --> A
```

#### Quantitative View of Complex Formation

When cyclin is in large excess over CDK, the fraction of CDK that is cyclin-bound at equilibrium is:

$$\theta = \frac{[C]}{K_d + [C]}$$

where $[C]$ is the free cyclin concentration and $K_d$ is the dissociation constant. A conceptual expression for the active fraction of a given complex multiplies independent regulatory layers:

$$f_{\text{active}} \approx \theta \cdot f_{pT} \cdot \left(1 - f_{pY15}\right) \cdot \left(1 - f_{\text{CKI}}\right)$$

Here $f_{pT}$ is the fraction with T-loop phosphate, $f_{pY15}$ the fraction with inhibitory phosphorylation, and $f_{\text{CKI}}$ the fraction bound by an inhibitor. This is a heuristic illustration of how regulatory layers combine, not a fitted model.

---

### Layers of Regulation

| Layer | Mechanism | Key players |
| --- | --- | --- |
| Cyclin transcription | Cell-cycle-regulated gene expression | E2F (cyclin E, cyclin A); B-Myb/FoxM1–MuvB (cyclin B, G2/M genes); mitogen-driven transcription (cyclin D) |
| Cyclin proteolysis | Ubiquitylation and proteasomal degradation | APC/C-Cdc20, APC/C-Cdh1 (cyclins A, B); SCF-Fbxw7 (cyclin E); SCF/CRL4 ligases (cyclin D) |
| Cyclin binding | Assembly of active complexes | Cyclin concentration; chaperones (Hsp90–Cdc37 for CDK4) |
| Activating phosphorylation | T-loop phosphorylation | CAK (CDK7–cyclin H–MAT1) |
| Inhibitory phosphorylation | Thr14/Tyr15 phosphorylation | Wee1, Myt1 |
| Activating dephosphorylation | Removal of Thr14/Tyr15 phosphates | Cdc25A, Cdc25B, Cdc25C |
| CKIs | Stoichiometric inhibitors | INK4 family; Cip/Kip family |
| Subcellular localization | Nuclear import or export, anchoring | Cyclin B1 nuclear accumulation at prophase; cyclin D1 nuclear export during S phase |
| Substrate docking | Cyclin docking motifs, adaptor | Hydrophobic patch (RxL motifs); Cks1/Cks2 |
| Counteracting phosphatases | Dephosphorylation of CDK substrates | PP2A-B55, PP1, Cdc14 (yeast) |

---

### Substrate Recognition

CDKs are **proline-directed**: the minimal consensus phosphorylation site is **S/T-P**. The full consensus site for many CDKs is **S/T-P-x-K/R**. Specificity beyond this arises from several mechanisms:

- **Cyclin-specific docking motifs.** The RxL (Cy) motif binds the hydrophobic patch on cyclins A, B, and E. Cyclin D–CDK4/6 recognizes an **LxCxE-independent** interaction with the Rb C-terminal region, and docking by a helix in the Rb C-terminus has been reported.
- **Cks1/Cks2 adaptors.** These small proteins bind the CDK and recognize phosphothreonine, promoting multisite phosphorylation of substrates.
- **Subcellular targeting.** Different cyclins localize to different compartments, bringing the complex to distinct substrate pools.
- **Multisite phosphorylation.** Many substrates carry numerous CDK sites, so substrate phosphorylation may depend on a threshold of total CDK activity as well as on specific complexes.

---

### Cell-Cycle Complexes in Detail

#### Schematic Cyclin Levels

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="100%" role="img" aria-labelledby="cyc-title">
<title id="cyc-title">Schematic cyclin levels across the cell cycle (svg_diagram)</title>
<text x="450" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Cyclin Levels Across the Cell Cycle (svg_diagram)</text>
<line x1="60" y1="50" x2="60" y2="260" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="260" x2="860" y2="260" stroke="currentColor" stroke-width="1.5" />
<text x="22" y="155" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor" transform="rotate(-90 22 155)">Relative level</text>
<line x1="320" y1="50" x2="320" y2="260" stroke="currentColor" stroke-opacity="0.4" stroke-dasharray="5 4" />
<line x1="520" y1="50" x2="520" y2="260" stroke="currentColor" stroke-opacity="0.4" stroke-dasharray="5 4" />
<line x1="700" y1="50" x2="700" y2="260" stroke="currentColor" stroke-opacity="0.4" stroke-dasharray="5 4" />
<line x1="800" y1="50" x2="800" y2="260" stroke="currentColor" stroke-opacity="0.7" stroke-dasharray="2 3" />
<text x="794" y="44" text-anchor="end" font-family="sans-serif" font-size="11" fill="currentColor">Anaphase (APC/C-Cdc20)</text>
<path d="M 60,250 C 100,250 120,150 180,150 C 400,150 600,165 860,165" fill="none" stroke="#2e86c1" stroke-width="3" />
<path d="M 60,258 L 230,258 C 270,258 285,100 320,100 C 355,100 370,258 410,258 L 860,258" fill="none" stroke="#27ae60" stroke-width="3" />
<path d="M 60,258 L 300,258 C 340,258 380,110 440,110 L 700,110 C 718,110 722,258 740,258 L 860,258" fill="none" stroke="#e67e22" stroke-width="3" />
<path d="M 60,258 L 420,258 C 500,258 560,235 620,200 C 680,165 740,90 795,90 C 800,90 802,258 812,258 L 860,258" fill="none" stroke="#c0392b" stroke-width="3" />
<text x="190" y="282" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">G1</text>
<text x="420" y="282" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">S</text>
<text x="610" y="282" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">G2</text>
<text x="780" y="282" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">M</text>
<line x1="90" y1="320" x2="120" y2="320" stroke="#2e86c1" stroke-width="3" />
<text x="128" y="324" font-family="sans-serif" font-size="12" fill="currentColor">Cyclin D</text>
<line x1="260" y1="320" x2="290" y2="320" stroke="#27ae60" stroke-width="3" />
<text x="298" y="324" font-family="sans-serif" font-size="12" fill="currentColor">Cyclin E</text>
<line x1="430" y1="320" x2="460" y2="320" stroke="#e67e22" stroke-width="3" />
<text x="468" y="324" font-family="sans-serif" font-size="12" fill="currentColor">Cyclin A</text>
<line x1="600" y1="320" x2="630" y2="320" stroke="#c0392b" stroke-width="3" />
<text x="638" y="324" font-family="sans-serif" font-size="12" fill="currentColor">Cyclin B</text>
<text x="450" y="348" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Schematic only. Cyclin D tracks mitogen signaling; phase durations are not to scale.</text>
</svg>

#### Summary Table

| Complex | Phase of main activity | Representative functions | Example substrates | Main route of destruction |
| --- | --- | --- | --- | --- |
| Cyclin D–CDK4/6 | G1 (mitogen-dependent) | Rb phosphorylation; sequestration of p21 and p27 | Rb, p107, p130, FOXM1 | SCF and CRL4 ligases, often after GSK3β phosphorylation |
| Cyclin E–CDK2 | G1/S | Further Rb phosphorylation; origin activation; centrosome duplication | Rb, p27 (Thr187), nucleophosmin, Cdc6 | SCF-Fbxw7 |
| Cyclin A2–CDK2 | S and G2 | DNA replication; E2F inactivation; inhibition of APC/C-Cdh1 | E2F1, DP1, Cdh1, replication factors | APC/C-Cdc20 in prometaphase; APC/C-Cdh1 |
| Cyclin A2–CDK1 | Late G2 and prophase | Contributes to triggering mitotic entry | Bora (reported), others | APC/C-Cdc20 |
| Cyclin B1–CDK1 | G2/M and M | Nuclear envelope breakdown, chromosome condensation, spindle assembly | Lamins, condensin subunits, histone H1, Cdc25, Wee1, Greatwall | APC/C-Cdc20, then APC/C-Cdh1 |
| Cyclin B2–CDK1 | G2/M | Partly redundant with cyclin B1; Golgi-associated roles | Golgi proteins (examples) | APC/C |

---

### G1 Phase and the G1/S Transition

#### The Rb–E2F Axis

In early G1, hypophosphorylated Rb binds the transactivation domain of activating E2Fs (E2F1–3), preventing transcription of S-phase genes. Mitogenic signaling induces cyclin D synthesis, which assembles with CDK4 or CDK6. The active complexes phosphorylate Rb. Cyclin E–CDK2 then adds further phosphorylation. Phosphorylated Rb releases E2F, which activates genes including *CCNE1*, *CCNA2*, *CDC25A*, and many replication genes. The result is a positive feedback loop: E2F raises cyclin E, cyclin E–CDK2 phosphorylates Rb further, and Rb is progressively inactivated.

```mermaid
flowchart TD
    A["Mitogenic signaling"] --> B["Cyclin D synthesis"]
    B --> C["Cyclin D-CDK4/6 active"]
    P16["p16INK4A and other INK4 proteins"] -->|"inhibit"| C
    C -->|"phosphorylates"| D["Rb partially phosphorylated"]
    C -->|"sequesters"| CK["p21 and p27"]
    D --> E["E2F released"]
    E --> F["E2F targets: cyclin E, cyclin A, Cdc25A, replication genes"]
    F --> G["Cyclin E-CDK2 active"]
    CK -->|"titrated away from CDK2"| G
    G -->|"hyperphosphorylates"| H["Rb inactivated"]
    H -->|"more E2F activity"| E
    G -->|"phosphorylates p27 at Thr187"| I["SCF-Skp2 degrades p27"]
    I -->|"relieves inhibition"| G
    P53["DNA damage: p53 induces p21"] -->|"inhibits"| G
    G --> J["Origin firing and S phase entry"]
```

[Inference] The classical model in which cyclin D–CDK4/6 and cyclin E–CDK2 phosphorylate Rb in strict sequence is a simplification. Reported work indicates cyclin D–CDK4/6 can monophosphorylate Rb, with additional phosphorylation by CDK2 and other CDKs. The exact division of labor between the complexes continues to be investigated and may depend on cell type.

#### Replication Licensing and Once-Per-Cycle Replication

Low CDK activity in G1 permits **origin licensing**: the loading of the MCM helicase onto origins by ORC, Cdc6, and Cdt1. In S phase, rising CDK activity (together with Cdc7–Dbf4 kinase, DDK) triggers origin firing by phosphorylating factors such as Treslin (TICRR) in humans and Sld2/Sld3 in yeast. The same high CDK activity phosphorylates and inhibits licensing factors and promotes the destruction of Cdt1, so origins cannot be re-licensed until CDK activity falls at mitotic exit. This reciprocal relationship between low-CDK licensing and high-CDK firing underlies once-per-cycle DNA replication.

#### Control of the Commitment Decision

Several mechanisms contribute to irreversibility of G1/S commitment:

- The Rb–E2F–cyclin E positive feedback loop described above.
- Phosphorylation of p27 by cyclin E–CDK2, followed by SCF-Skp2-mediated destruction.
- Inactivation of APC/C-Cdh1, which otherwise degrades cyclin A and other S-phase proteins. Reported mechanisms include CDK phosphorylation of Cdh1 and accumulation of the APC/C inhibitor Emi1.

---

### S Phase and G2

Cyclin A2 accumulates during S phase and is the main partner of CDK2 in this period. Its functions include phosphorylation of replication machinery components and phosphorylation of E2F1 and DP1, which reduces E2F DNA binding as S phase proceeds and helps switch off the G1/S transcription program. Cyclin E is degraded during S phase by SCF-Fbxw7 after phosphorylation of cyclin E degrons by CDK2 (autophosphorylation) and GSK3.

During G2, cyclin B1 accumulates, largely in the cytoplasm, as inactive, Tyr15-phosphorylated complexes with CDK1. The inhibitory phosphorylation is maintained by Wee1 and Myt1, while Cdc25 phosphatases are held in check. Cyclin A2–associated CDK activity in late G2 has been reported to promote Plk1 activation, which helps tip the balance toward mitosis.

---

### Mitotic Entry: The G2/M Switch

#### Components and Feedback

The G2/M transition is governed by a bistable switch built on feedback loops:

- Active cyclin B–CDK1 phosphorylates and **activates Cdc25**, which dephosphorylates more CDK1 (positive feedback).
- Active cyclin B–CDK1 phosphorylates and **inhibits Wee1 and Myt1** (double-negative feedback, equivalent to positive feedback).
- Active CDK1 activates **Greatwall kinase (MASTL)**, which phosphorylates the proteins ENSA and ARPP19. The phosphorylated forms inhibit **PP2A-B55**, a phosphatase that counteracts CDK1 substrate phosphorylation. This stabilizes the mitotic state.
- Plk1 contributes by phosphorylating Cdc25 and Wee1, and Plk1 itself is activated through an Aurora A–Bora pathway.
- Cyclin B1 nuclear import at prophase is promoted by phosphorylation within its cytoplasmic retention region. Reported work indicates that the first detectable activation of cyclin B1–CDK1 occurs at centrosomes in prophase before spreading to the nucleus.

```mermaid
flowchart TD
    A["Cyclin B accumulates in G2"] --> B["Cyclin B-CDK1 with Thr14 and Tyr15 phosphorylated: inactive"]
    W["Wee1 and Myt1"] -->|"maintain inhibitory phosphorylation"| B
    B -->|"Cdc25 removes phosphates"| C["Active cyclin B-CDK1"]
    C -->|"phosphorylates and activates"| D["Cdc25"]
    D -->|"more dephosphorylation of CDK1"| C
    C -->|"phosphorylates and inhibits"| W
    C -->|"activates"| G["Greatwall kinase"]
    G -->|"phosphorylates ENSA and ARPP19"| H["PP2A-B55 inhibited"]
    H -->|"substrates stay phosphorylated"| M["Mitotic state: nuclear envelope breakdown, condensation, spindle assembly"]
    C --> M
    M -->|"spindle assembly checkpoint satisfied"| X["APC/C-Cdc20 active"]
    X -->|"degrades cyclin B and securin"| Y["CDK1 inactivation and mitotic exit"]
```

#### Ultrasensitivity and Bistability

A single enzymatic step with Michaelis–Menten kinetics has a graded response (effective Hill coefficient $n_H = 1$). A steeper, switch-like (ultrasensitive) response is described by the Hill function:

$$R = \frac{S^{n}}{K^{n} + S^{n}}$$

where $S$ is the input (for example, cyclin B–CDK1 activity), $K$ is the half-maximal input, and $n$ is the Hill coefficient. Mechanisms such as multisite phosphorylation, substrate competition, and zero-order effects can yield $n > 1$ for individual steps. When ultrasensitive steps are embedded in positive feedback loops, the system can exhibit **bistability** and **hysteresis**: the cyclin level needed to switch CDK1 on exceeds the level at which it switches off. Experiments in *Xenopus* egg extracts reported such hysteresis and effective Hill coefficients well above 1 for individual steps. Quantitative values vary among systems and experimental conditions.

#### Mitotic Substrates

CDK1 phosphorylates hundreds of substrates, and proteomic studies support this. Examples:

- **Nuclear lamins:** phosphorylation drives nuclear lamina disassembly and nuclear envelope breakdown.
- **Condensin subunits and histone H1:** support chromosome condensation.
- **Kinesins and microtubule-associated proteins** (for example, Eg5): spindle assembly.
- **Golgi matrix proteins** (for example, GM130): Golgi fragmentation.
- **APC/C subunits and regulators:** control of APC/C activation timing.

---

### Mitotic Exit

At anaphase, once the spindle assembly checkpoint is satisfied, APC/C-Cdc20 ubiquitylates cyclin B1 and securin. Securin destruction releases separase, which cleaves cohesin and allows sister chromatid separation. Cyclin B1 destruction lowers CDK1 activity. Phosphatases, including PP2A-B55 and PP1, then dephosphorylate CDK substrates, and Greatwall is inactivated. In budding yeast the phosphatase Cdc14 plays a central role in this process through the mitotic exit network. Falling CDK activity also allows reactivation of APC/C-Cdh1, which maintains low cyclin levels through G1, and permits licensing of replication origins for the next cycle.

Cyclin A2 is degraded earlier than cyclin B1, during prometaphase, because it can engage APC/C-Cdc20 even while the spindle assembly checkpoint is active.

---

### CDK Inhibitors

| Family | Members | Targets | Mechanism and notes |
| --- | --- | --- | --- |
| **INK4** | p16INK4A (CDKN2A), p15INK4B (CDKN2B), p18INK4C (CDKN2C), p19INK4D (CDKN2D) | CDK4 and CDK6 | Bind the CDK monomer and distort the cyclin-binding region, preventing cyclin D association |
| **Cip/Kip** | p21 (CDKN1A), p27 (CDKN1B), p57 (CDKN1C) | Cyclin–CDK complexes, strongly CDK2 and CDK1 | Bind both cyclin and CDK and insert into the ATP-binding site |

Additional points:

- **p21** is transcriptionally induced by p53 after DNA damage. It is also degraded as cells progress through S phase.
- **p27** is regulated by phosphorylation. Phosphorylation at Thr187 by CDK2 marks it for SCF-Skp2 ubiquitylation. Tyrosine phosphorylation by kinases such as Src family kinases and Abl can reduce its inhibitory activity.
- **Dual roles.** p21 and p27 also act as assembly factors for cyclin D–CDK4/6 complexes, and the net effect of these proteins depends on stoichiometry and phosphorylation state.
- **Tumor suppression.** *CDKN2A* (p16INK4A) is among the most frequently deleted or silenced loci in human cancers.

---

### Control of Cyclin Abundance

| Cyclin | Synthesis | Degradation | Degradation signals |
| --- | --- | --- | --- |
| D-type | Induced by mitogen signaling (for example, Ras–ERK, PI3K–mTOR pathways) | SCF and CRL4 ligases (for example, Fbxo4, AMBRA1-containing CRL4) | GSK3β-mediated phosphorylation of cyclin D1 (Thr286) promotes nuclear export and degradation |
| E-type | E2F-dependent | SCF-Fbxw7 | Phosphodegron created by CDK2 and GSK3 |
| A-type | E2F-dependent | APC/C-Cdc20 (prometaphase); APC/C-Cdh1 (G1) | D-box and associated motifs; Cks involvement |
| B-type | G2/M gene transcription (B-Myb/FoxM1–MuvB) | APC/C-Cdc20 (after checkpoint satisfaction); APC/C-Cdh1 | D-box |

---

### Checkpoint Control of CDKs

| Checkpoint | Sensor and transducer | Effect on CDKs |
| --- | --- | --- |
| G1/S DNA damage | ATM, Chk2, p53 | p53 induces p21, which inhibits cyclin E–CDK2. Cdc25A is degraded after Chk1/Chk2 phosphorylation |
| Intra-S | ATR, Chk1 | Chk1 phosphorylates Cdc25A for degradation, limiting CDK2 activity and slowing origin firing |
| G2/M DNA damage | ATM/ATR, Chk1/Chk2 | Chk1 phosphorylates Cdc25 proteins (creating 14-3-3 binding sites on Cdc25C) and supports Wee1 activity, so CDK1 remains phosphorylated on Tyr15 |
| Spindle assembly checkpoint | Mad1, Mad2, BubR1, Bub1, Mps1 | The mitotic checkpoint complex inhibits APC/C-Cdc20, so cyclin B1 and securin are not degraded until chromosomes are attached to the spindle |

---

### Model Organism Perspectives

| Feature | Budding yeast (*S. cerevisiae*) | Fission yeast (*S. pombe*) | Mammals |
| --- | --- | --- | --- |
| CDK | One CDK: Cdc28 | One CDK: Cdc2 | Multiple CDKs |
| G1 cyclins | Cln1, Cln2, Cln3 | Puc1 (minor) | Cyclin D, cyclin E |
| S-phase cyclins | Clb5, Clb6 | Cig2 | Cyclin A, cyclin E |
| Mitotic cyclins | Clb1–Clb4 | Cdc13 | Cyclin B |
| Rb-like and E2F-like system | Whi5 (functionally analogous to Rb) and SBF/MBF (functionally analogous to E2F) | MBF-related factors | Rb and E2F |
| Mitotic inhibitory kinases | Swe1 (Wee1-like) | Wee1, Mik1 | Wee1, Myt1 |
| Phosphatase gate | Cdc25 | Cdc25 | Cdc25A, B, C |

The yeast systems show that cell-cycle ordering can be achieved with a **single CDK** whose activity rises through the cycle. The **quantitative model** (Stern and Nurse) proposes that distinct CDK activity thresholds order the events:

$$\theta_{S} < \theta_{M}$$

Here $\theta_S$ is the activity needed to initiate DNA replication and $\theta_M$ the higher activity needed to trigger mitosis. Experiments in fission yeast using a single fused Cdc13–Cdc2 complex reported that one cyclin–CDK complex could support an ordered cell cycle. In mammals, multiple cyclins and CDKs coexist with this quantitative principle, and the relative importance of cyclin-specific versus activity-threshold control is still debated.

---

### Genetic Evidence from Mouse Models

| Gene knockout | Reported phenotype |
| --- | --- |
| *Cdk1* | Embryonic lethal at early stages |
| *Cdk2* | Viable; infertile because of meiotic defects |
| *Cdk4* | Viable; smaller animals and endocrine defects |
| *Cdk6* | Viable; mild hematopoietic defects |
| *Cdk4* and *Cdk6* together | Late embryonic lethality with hematopoietic defects |
| *Ccne1* and *Ccne2* together | Embryonic lethality with placental defects |
| *Ccna2* | Early embryonic lethal |
| *Ccnb1* | Embryonic lethal |
| *Ccnb2* | Viable (cyclin B1 can compensate) |

A notable result from conditional knockouts is that cells lacking CDK2, CDK4, and CDK6 can still proliferate for a time, because CDK1 can bind multiple cyclins and drive the cell cycle in these contexts. The embryos develop to mid-gestation before dying. This shows substantial redundancy among cell-cycle CDKs, with CDK1 as the essential one.

---

### Transcriptional CDKs

Several CDKs do not primarily regulate cell-cycle progression but phosphorylate the C-terminal domain (CTD) of RNA polymerase II:

- **CDK7 (with cyclin H and MAT1)** is part of TFIIH and phosphorylates CTD Ser5 and Ser7 at initiation. As the CAK, it also phosphorylates the T-loop of cell-cycle CDKs.
- **CDK9 (P-TEFb, with cyclin T)** phosphorylates CTD Ser2 and pausing factors, releasing paused polymerase into productive elongation.
- **CDK12 and CDK13 (with cyclin K)** support elongation and the expression of long genes, including DNA damage response genes.
- **CDK8 and CDK19 (with cyclin C)** are Mediator-associated kinases that regulate signal-dependent transcription.

---

### Cancer and Therapeutics

#### Deregulation in Cancer

| Alteration | Consequence | Examples |
| --- | --- | --- |
| *CCND1* amplification or translocation | Excess cyclin D1 and Rb inactivation | Mantle cell lymphoma (t(11;14) with the *IGH* locus), breast and other cancers |
| *CDK4* mutation (for example, Arg24Cys) | CDK4 resistant to p16INK4A inhibition | Familial melanoma |
| *CDK4* or *CDK6* amplification | Increased kinase activity | Sarcomas, gliomas, others |
| *CDKN2A* deletion or silencing | Loss of p16INK4A | Melanoma, pancreatic cancer, glioma, many others |
| *CCNE1* amplification or overexpression | Elevated cyclin E–CDK2 activity | High-grade serous ovarian cancer, uterine serous carcinoma, others |
| *FBXW7* mutation | Stabilized cyclin E and other substrates | Multiple tumor types |
| *RB1* loss | Constitutive E2F activity; loss of dependence on cyclin D–CDK4/6 | Retinoblastoma, small-cell lung cancer, others |

#### CDK Inhibitor Drugs

| Agent | Principal targets | Status and notes |
| --- | --- | --- |
| Palbociclib, ribociclib, abemaciclib | CDK4/6 | Approved, in combination with endocrine therapy, for hormone-receptor-positive, HER2-negative breast cancer. Abemaciclib also inhibits other kinases at higher concentrations |
| Trilaciclib | CDK4/6 | Used to transiently arrest hematopoietic stem and progenitor cells and reduce chemotherapy-induced myelosuppression |
| Flavopiridol (alvocidib) | Broad CDK inhibition, notable CDK9 activity | Investigational; the first CDK inhibitor tested clinically |
| Roscovitine (seliciclib) | CDK2, CDK5, CDK7, CDK9 | Investigational |
| Dinaciclib | CDK1, CDK2, CDK5, CDK9 | Investigational |
| RO-3306 | CDK1 | Research tool used to arrest cells at G2/M |
| CDK2-selective, CDK7, and CDK9 inhibitors | Various | Under clinical investigation; the field is evolving |

CDK4/6 inhibitors primarily cause a cytostatic G1 arrest in Rb-proficient cells rather than cell death. Reported resistance mechanisms include *RB1* loss, *CCNE1* amplification or increased cyclin E–CDK2 activity, and *CDK6* amplification. The relative frequency of these mechanisms varies among studies.

---

### Experimental Methods

| Method | Application | Notes |
| --- | --- | --- |
| In vitro kinase assay | Measures activity of immunoprecipitated or recombinant complexes | Substrates such as histone H1 or an Rb C-terminal fragment; radioactive ([γ-32P]ATP) or luminescence-based ADP detection |
| Phospho-specific immunoblotting | Reads CDK pathway activity in cells | Phospho-CDK1 (Tyr15), phospho-Rb (for example, Ser780, Ser807/811), phospho-histone H3 (Ser10) as a mitotic marker |
| Flow cytometry | Cell-cycle profile and phase-specific staining | DNA content (propidium iodide or DAPI), EdU incorporation, cyclin staining |
| FUCCI reporters | Live-cell distinction of G1 versus S/G2/M | Based on fragments of Cdt1 and geminin |
| CDK activity sensors | Live-cell, single-cell CDK2 or CDK1 activity | Translocation reporters based on a CDK substrate fragment (DHB) or FRET biosensors |
| Analog-sensitive CDK alleles | Rapid, selective inhibition of a single CDK | Engineered gatekeeper mutations allow inhibition by bulky ATP analogs (for example, 1-NM-PP1) |
| Synchronization | Enrichment of cells in a phase | Serum starvation (G0/G1); double thymidine block (G1/S); RO-3306 (G2); nocodazole (prometaphase) |
| Co-immunoprecipitation and mass spectrometry | Identify cyclin partners, substrates, and phosphosites | Phos-tag gels resolve phosphorylated species |

Inhibitor concentrations, synchronization times, and reporter behavior depend on the cell line and should be optimized empirically.

---

### Worked Example: Cyclin Dynamics After APC/C Activation

A simple model describes cyclin concentration $C$ with a constant synthesis rate $s$ and first-order degradation rate constant $k$:

$$\frac{dC}{dt} = s - kC$$

At steady state, $C_{ss} = s/k$. If degradation rate switches from $k_{\text{low}}$ to $k_{\text{high}}$ at time zero (as when APC/C becomes active), the solution is:

$$C(t) = C_{ss,\text{new}} + \left(C_0 - C_{ss,\text{new}}\right)e^{-k_{\text{high}}t}$$

where $C_0 = s/k_{\text{low}}$ and $C_{ss,\text{new}} = s/k_{\text{high}}$. The half-life after activation is $t_{1/2} = \ln 2 / k_{\text{high}}$.

**Example**

Assume (hypothetically) $s = 2$ nM/min, $k_{\text{low}} = 0.01$ min⁻¹, and $k_{\text{high}} = 0.35$ min⁻¹.

```python
import math

s = 2.0         # synthesis rate (nM/min)
k_low = 0.01    # degradation rate constant before APC/C activation (1/min)
k_high = 0.35   # degradation rate constant after APC/C activation (1/min)

c0 = s / k_low
c_ss_new = s / k_high

def cyclin_level(t):
    return c_ss_new + (c0 - c_ss_new) * math.exp(-k_high * t)

print(f"Initial steady state: {c0:.2f} nM")
print(f"New steady state: {c_ss_new:.2f} nM")
print(f"Half-life after activation: {math.log(2) / k_high:.2f} min")
for t in (0, 5, 10, 30):
    print(f"t = {t:>2} min: {cyclin_level(t):.2f} nM")
```

**Output**

```text
Initial steady state: 200.00 nM
New steady state: 5.71 nM
Half-life after activation: 1.98 min
t =  0 min: 200.00 nM
t =  5 min: 39.48 nM
t = 10 min: 11.58 nM
t = 30 min: 5.72 nM
```

Interpretation: a modest-looking increase in the degradation rate constant (from 0.01 to 0.35 min⁻¹) lowers cyclin from 200 nM to under 12 nM within 10 minutes. This illustrates how APC/C activation can abruptly inactivate CDK. The parameters are hypothetical, and real cyclin degradation is regulated, often non-exponential, and depends on checkpoint state.

---

### Common Misconceptions

- **"CDK levels oscillate through the cell cycle."** CDK catalytic subunits are present at relatively constant levels. Cyclin levels oscillate, and CDK activity follows them.
- **"Cyclin binding is sufficient for full activity."** Cyclin binding gives partial activation. Full activity requires T-loop phosphorylation by CAK.
- **"Each cyclin–CDK has a unique, non-overlapping role."** Considerable redundancy exists. CDK1 can compensate in the absence of interphase CDKs in mouse models.
- **"CKIs only inhibit CDKs."** p21 and p27 can promote assembly of cyclin D–CDK4/6 complexes, and their effect depends on stoichiometry and modification state.
- **"CDK4/6 inhibitors kill cancer cells directly."** They mainly cause cytostatic G1 arrest in Rb-proficient cells.
- **"Cdc25 phosphatases inhibit CDKs."** Cdc25 removes inhibitory phosphates and therefore activates CDKs. Wee1 and Myt1 add them.

---

**Conclusion**

Cyclins and CDKs form the core oscillator that orders the cell cycle. Cyclin availability, CAK-mediated activation, Wee1/Myt1 and Cdc25 control of inhibitory phosphorylation, CKI binding, localization, and substrate docking together set CDK activity, while transcription and ubiquitin-mediated proteolysis shape the cyclin oscillations. Feedback loops produce irreversible, switch-like transitions at G1/S and G2/M, and APC/C-mediated cyclin destruction returns the system to a low-CDK state that permits licensing for the next cycle. Because proliferation control is central to cancer biology, the cyclin D–CDK4/6–Rb axis has become a therapeutic target, and ongoing work addresses CDK2, CDK7, and CDK9.

**Related Topics**

- Rb–E2F pathway and the restriction point
- APC/C regulation and the spindle assembly checkpoint
- DNA damage response and the p53–p21 axis
- Replication origin licensing and firing
- Greatwall–PP2A-B55 and mitotic phosphatases
- Mitotic exit and cytokinesis
- Quiescence, senescence, and cell fate decisions
- Cell size control in yeast and mammalian cells
- Transcriptional CDKs and RNA polymerase II regulation
- CDK inhibitor drug resistance and combination therapy