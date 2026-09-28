## Intrinsic Apoptosis Pathway

### Overview

The intrinsic (mitochondrial) apoptosis pathway is a form of programmed cell death triggered by internal cellular stress signals — including DNA damage, oxidative stress, growth factor withdrawal, and ER stress — that converge on mitochondrial outer membrane permeabilization (MOMP). Unlike the extrinsic pathway, which is initiated by extracellular death ligands binding cell-surface receptors, the intrinsic pathway is governed centrally by the **BCL-2 family** of proteins, which set a threshold determining whether a stressed cell commits to death.

**Key Points**

- The decisive, largely irreversible commitment step is **mitochondrial outer membrane permeabilization (MOMP)**, mediated by the pro-apoptotic effectors **BAX** and **BAK**.
- BCL-2 family proteins fall into three functional classes — anti-apoptotic, pro-apoptotic effectors, and pro-apoptotic BH3-only sensors — whose relative balance determines cell fate.
- MOMP releases cytochrome c into the cytosol, which nucleates formation of the **apoptosome**, activating the caspase cascade.

---

### The BCL-2 Family

| Class | Members (examples) | Function |
| --- | --- | --- |
| Anti-apoptotic (guardians) | BCL-2, BCL-XL, MCL-1, BCL-W | Bind and sequester BAX/BAK and BH3-only proteins, preventing MOMP |
| Pro-apoptotic effectors | BAX, BAK | Oligomerize in the mitochondrial outer membrane to form pores, directly executing MOMP |
| BH3-only sensors (activators) | BID, BIM, PUMA | Directly activate BAX/BAK upon binding |
| BH3-only sensors (sensitizers) | BAD, NOXA, BIK | Bind and neutralize anti-apoptotic proteins, indirectly freeing BAX/BAK-activating capacity |

All family members share at least one **BH (BCL-2 homology) domain**; BH3-only proteins contain solely the BH3 domain, which mediates their interactions with the multi-domain family members.

---

### Signal Integration: Stress to BH3-Only Induction

Diverse cellular stresses converge on BH3-only protein activation or induction:

| Stress Signal | BH3-Only Protein Involved | Mechanism |
| --- | --- | --- |
| DNA damage | PUMA, NOXA | p53-dependent transcriptional induction |
| Growth factor withdrawal | BIM | Released from cytoskeletal sequestration; transcriptionally upregulated (e.g., via FOXO) |
| Death receptor crosstalk | BID (cleaved to tBID) | Proteolytic cleavage by caspase-8, linking extrinsic and intrinsic pathways |
| ER stress | PUMA, BIM | Induced via the unfolded protein response (e.g., CHOP-dependent transcription) |

---

### Mechanism of MOMP

1. BH3-only "activator" proteins (BIM, PUMA, tBID) directly bind and conformationally activate **BAX** and **BAK**.
2. Activated BAX/BAK undergo a conformational change, exposing domains that drive their insertion into the mitochondrial outer membrane and subsequent **oligomerization**.
3. BAX/BAK oligomers form large proteolipidic pores in the outer mitochondrial membrane, permeabilizing it (MOMP).
4. This permeabilization is opposed by anti-apoptotic proteins (BCL-2, BCL-XL, MCL-1), which sequester activated BAX/BAK or BH3-only activators; BH3-only "sensitizer" proteins tip this balance by neutralizing the anti-apoptotic guardians.
5. The relative stoichiometry of pro- versus anti-apoptotic signals at the mitochondrial membrane functions as a rheostat determining whether MOMP occurs — described conceptually as the **"BCL-2 rheostat" model**.

**Example**

A cell experiencing moderate, repairable DNA damage induces some PUMA via p53, but anti-apoptotic BCL-2/BCL-XL levels remain sufficient to sequester the resulting pro-apoptotic signal, and MOMP does not occur — the cell instead arrests and attempts repair. If damage is severe or repair fails, sustained PUMA induction (along with other p53 targets) eventually saturates the buffering capacity of anti-apoptotic proteins, tipping the balance toward BAX/BAK activation and committing the cell to apoptosis. This illustrates the threshold-based, rheostat-like nature of the intrinsic pathway's decision-making.

---

### Post-MOMP Events: Apoptosome Formation and Caspase Activation

1. MOMP releases several proteins from the mitochondrial intermembrane space into the cytosol, most critically **cytochrome c**.
2. Cytosolic cytochrome c binds **Apaf-1 (Apoptotic protease-activating factor 1)**, inducing a conformational change and ATP/dATP-dependent oligomerization of Apaf-1 into a heptameric wheel-shaped structure — the **apoptosome**.
3. The apoptosome recruits and activates **procaspase-9** via proximity-induced dimerization, generating active initiator caspase-9.
4. Active caspase-9 cleaves and activates downstream **executioner caspases (caspase-3, caspase-7)**.
5. Executioner caspases cleave hundreds of cellular substrates (structural proteins, DNA repair enzymes, nucleases' inhibitory partners), producing the characteristic morphological features of apoptosis: chromatin condensation, DNA fragmentation, membrane blebbing, and formation of apoptotic bodies.

Additional released mitochondrial factors include **SMAC/DIABLO**, which antagonizes **IAPs (Inhibitor of Apoptosis Proteins)** such as XIAP that would otherwise restrain caspase activity, further tipping the balance toward death execution once MOMP has occurred.

---

### Amplification Loop with the Extrinsic Pathway

- In "Type II" cells, extrinsic pathway signaling (via death receptors and caspase-8) is insufficient alone to fully activate executioner caspases.
- Caspase-8 cleaves the BH3-only protein **BID** into truncated **tBID**, which translocates to mitochondria and activates BAX/BAK, engaging the intrinsic pathway as an amplification loop.
- This crosstalk links extracellular death signals to the mitochondrial apoptotic machinery, reinforcing commitment to cell death.

---

### Diagram: Intrinsic Apoptosis Signaling Cascade (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 420">
<text x="310" y="22" font-size="16" font-weight="bold" text-anchor="middle" fill="#222">Intrinsic Apoptosis Pathway (svg_diagram)</text>
<rect x="30" y="50" width="150" height="40" rx="6" fill="#c94f4f" />
<text x="105" y="75" font-size="12" text-anchor="middle" fill="#fff" font-weight="bold">Cell Stress Signal</text>
<line x1="105" y1="90" x2="105" y2="125" stroke="#333" stroke-width="2" marker-end="url(#i1)" />
<rect x="30" y="125" width="150" height="40" rx="6" fill="#e8a33d" />
<text x="105" y="150" font-size="12" text-anchor="middle" fill="#fff" font-weight="bold">BH3-only activation</text>
<line x1="180" y1="145" x2="250" y2="145" stroke="#333" stroke-width="2" marker-end="url(#i1)" />
<rect x="250" y="120" width="140" height="50" rx="6" fill="#7ac36a" />
<text x="320" y="141" font-size="12" text-anchor="middle" fill="#fff" font-weight="bold">BAX/BAK</text>
<text x="320" y="157" font-size="10" text-anchor="middle" fill="#fff">activated, oligomerize</text>
<rect x="450" y="120" width="130" height="50" rx="6" fill="#4a90d9" />
<text x="515" y="141" font-size="11" text-anchor="middle" fill="#fff" font-weight="bold">BCL-2/BCL-XL</text>
<text x="515" y="157" font-size="10" text-anchor="middle" fill="#fff">opposes activation</text>
<line x1="450" y1="145" x2="392" y2="145" stroke="#333" stroke-width="2" stroke-dasharray="4,3" marker-end="url(#i1)" />
<line x1="320" y1="170" x2="320" y2="210" stroke="#333" stroke-width="2" marker-end="url(#i1)" />
<rect x="240" y="210" width="160" height="45" rx="6" fill="#8b5fbf" />
<text x="320" y="238" font-size="12" text-anchor="middle" fill="#fff" font-weight="bold">MOMP</text>
<line x1="320" y1="255" x2="320" y2="290" stroke="#333" stroke-width="2" marker-end="url(#i1)" />
<rect x="230" y="290" width="180" height="45" rx="6" fill="#c94f4f" />
<text x="320" y="318" font-size="12" text-anchor="middle" fill="#fff" font-weight="bold">Cytochrome c release</text>
<line x1="320" y1="335" x2="320" y2="370" stroke="#333" stroke-width="2" marker-end="url(#i1)" />
<rect x="200" y="370" width="240" height="45" rx="6" fill="#333" />
<text x="320" y="393" font-size="11" text-anchor="middle" fill="#fff" font-weight="bold">Apoptosome to Caspase-9</text>
<text x="320" y="408" font-size="10" text-anchor="middle" fill="#fff">to Caspase-3/7 to Apoptosis</text>
</svg>

---

### Diagram: BCL-2 Rheostat Logic

```mermaid
flowchart TD
    Stress[Cellular Stress: DNA damage, GF withdrawal, ER stress] --> BH3[BH3-only sensor proteins]
    BH3 -->|Activators: BIM, PUMA, tBID| DirectActivate[Direct activation of BAX/BAK]
    BH3 -->|Sensitizers: BAD, NOXA| Neutralize[Neutralize anti-apoptotic proteins]

    AntiApop[BCL-2, BCL-XL, MCL-1] -.sequesters.-> DirectActivate
    Neutralize -.frees.-> DirectActivate

    DirectActivate --> Balance{Pro- exceeds anti-apoptotic buffering?}
    Balance -->|No| Survive[Cell survives / arrests / repairs]
    Balance -->|Yes| BAXBAK[BAX/BAK oligomerize in outer mitochondrial membrane]

    BAXBAK --> MOMP[Mitochondrial Outer Membrane Permeabilization]
    MOMP --> CytC[Cytochrome c released]
    MOMP --> Smac[SMAC/DIABLO released: inhibits IAPs]

    CytC --> Apaf1[Apaf-1 binds cytochrome c]
    Apaf1 --> Apoptosome[Apoptosome forms]
    Apoptosome --> Casp9[Caspase-9 activated]
    Casp9 --> Casp37[Caspase-3/7 activated]
    Casp37 --> Apoptosis[Apoptotic execution]

    Extrinsic[Extrinsic Pathway: Caspase-8] -.cleaves.-> BID[BID to tBID]
    BID -.amplifies.-> DirectActivate
```

---

### Clinical / Applied Relevance

- **BCL-2 family-targeted therapeutics**, such as the BH3-mimetic venetoclax, inhibit BCL-2 to lower the apoptotic threshold in cancer cells (notably in certain leukemias), promoting MOMP and cell death [Unverified: specific indications, dosing, and current approval status should be confirmed against current pharmacology and oncology references].
- Overexpression of anti-apoptotic BCL-2 family members is a common mechanism by which cancer cells evade apoptosis despite oncogenic or genotoxic stress.
- Excessive intrinsic apoptosis has been implicated in neurodegenerative contexts, while insufficient apoptosis contributes to tumorigenesis and autoimmunity [Inference: relative contribution varies substantially by specific disease context].

---

**Next Steps**

- The Extrinsic Apoptosis Pathway: Death Receptors and Caspase-8
- Caspase Structure, Activation, and Substrate Specificity
- p53-Mediated Apoptosis and the DNA Damage Response
- BH3-Mimetic Drugs in Cancer Therapy
- Apoptosis vs. Necroptosis vs. Pyroptosis: Comparative Cell Death Pathways