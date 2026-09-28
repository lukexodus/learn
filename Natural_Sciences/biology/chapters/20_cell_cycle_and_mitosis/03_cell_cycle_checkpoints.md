## Cell Cycle Checkpoints

### Overview

Cell cycle checkpoints are surveillance mechanisms that monitor the completion and fidelity of critical events before allowing progression to the next phase. They act as quality-control gates, halting the cycle when conditions are unfavorable (DNA damage, incomplete replication, improper chromosome attachment) and allowing time for repair or, if damage is irreparable, triggering apoptosis. Three major checkpoints govern the mammalian cell cycle: the $G_1$/S checkpoint, the $G_2$/M checkpoint, and the spindle assembly checkpoint (SAC).

**Key Points**

- Checkpoints function via sensor–transducer–effector signaling cascades that ultimately modulate cyclin-CDK activity.
- The two principal DNA damage sensor kinases are **ATM** (Ataxia Telangiectasia Mutated, responds mainly to double-strand breaks) and **ATR** (ATM- and Rad3-related, responds mainly to replication stress and single-stranded DNA).
- p53 ("guardian of the genome") is a central effector integrating damage signals into transcriptional outputs controlling arrest, repair, or apoptosis.

---

### $G_1$/S Checkpoint (Restriction Point)

**Function:** Verifies adequate cell size, nutrient availability, favorable extracellular growth signals, and absence of DNA damage before committing to replication. This is often considered the most critical checkpoint, since passage commits the cell to a full division cycle.

**Mechanism of DNA damage response:**

1. ATM/ATR detect DNA lesions and phosphorylate downstream checkpoint kinases **Chk2** (via ATM) and **Chk1** (via ATR).
2. Chk1/Chk2 phosphorylate and stabilize **p53** by preventing its MDM2-mediated ubiquitination and degradation.
3. Stabilized p53 transcriptionally activates **p21^Cip1**, a CDK inhibitor that blocks Cyclin E–CDK2 and Cyclin D–CDK4/6 activity.
4. Rb remains hypophosphorylated and continues to repress E2F, halting the cell in $G_1$.
5. If damage is irreparable, p53 activates pro-apoptotic genes (e.g., *BAX*, *PUMA*), driving the cell toward programmed death.

---

### $G_2$/M Checkpoint

**Function:** Confirms that DNA replication is complete and that any DNA damage has been repaired before mitotic entry, preventing segregation of damaged or incompletely replicated chromosomes.

**Mechanism:**

- ATR/Chk1 (and ATM/Chk2 for double-strand breaks) inhibit **CDC25** phosphatases.
- Without CDC25 activity, the inhibitory Tyr15 phosphate on CDK1 (placed by **Wee1**) is not removed.
- Cyclin B–CDK1 (MPF) remains inactive, blocking mitotic entry.
- Upon resolution of damage, CDC25 is reactivated, dephosphorylating CDK1 and allowing an abrupt, switch-like activation of MPF.

---

### Spindle Assembly Checkpoint (SAC)

**Function:** Operates during metaphase to ensure every kinetochore is properly attached to spindle microtubules from opposite poles (bi-orientation/amphitelic attachment) before sister chromatid separation, preventing aneuploidy.

**Mechanism:**

1. Unattached or improperly attached kinetochores recruit **Mad2**, **BubR1**, **Bub3**, and **Mad1**, forming the **mitotic checkpoint complex (MCC)**.
2. The MCC sequesters and inhibits **Cdc20**, the activating cofactor of the **APC/C** (Anaphase-Promoting Complex/Cyclosome).
3. With APC/C^Cdc20 inhibited, securin remains stable, separase remains inactive, and cohesin holding sister chromatids together is not cleaved — anaphase is blocked.
4. Once all kinetochores achieve proper bi-orientation, MCC signaling ceases, APC/C^Cdc20 is activated, securin is degraded, separase cleaves cohesin, and anaphase proceeds.

**Example**

A cell with one chromosome whose kinetochore has failed to attach to spindle microtubules will generate an unsatisfied SAC signal from that single kinetochore. This is sufficient to inhibit APC/C^Cdc20 cell-wide, delaying anaphase onset for the entire cell until the lagging attachment is corrected — illustrating that the SAC operates as an all-or-none, whole-cell brake triggered by even one unattached kinetochore.

---

### Checkpoint Comparison Table

| Checkpoint | Sensor Kinases | Key Effector(s) | Target Inhibited | Outcome of Failure |
| --- | --- | --- | --- | --- |
| $G_1$/S | ATM, ATR → Chk2, Chk1 | p53 → p21 | Cyclin E/D–CDK2/4/6 | Replication of damaged DNA |
| $G_2$/M | ATM, ATR → Chk2, Chk1 | Wee1 (active), CDC25 (inhibited) | Cyclin B–CDK1 | Mitosis with unrepaired/incomplete DNA |
| Spindle (SAC) | Mad2, BubR1, Bub3 | MCC → Cdc20 inhibition | APC/C^Cdc20 | Chromosome missegregation, aneuploidy |

---

### Diagram: Checkpoint Signaling Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 420">
<text x="310" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#222">DNA Damage Checkpoint Signaling (svg_diagram)</text>
<rect x="20" y="55" width="140" height="40" rx="6" fill="#4a90d9" />
<text x="90" y="80" font-size="13" text-anchor="middle" fill="#fff" font-weight="bold">DNA Damage</text>
<line x1="90" y1="95" x2="90" y2="130" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<rect x="20" y="130" width="140" height="40" rx="6" fill="#7ac36a" />
<text x="90" y="155" font-size="13" text-anchor="middle" fill="#fff" font-weight="bold">ATM / ATR</text>
<line x1="90" y1="170" x2="90" y2="205" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<rect x="20" y="205" width="140" height="40" rx="6" fill="#e8a33d" />
<text x="90" y="230" font-size="13" text-anchor="middle" fill="#fff" font-weight="bold">Chk1 / Chk2</text>
<line x1="160" y1="225" x2="260" y2="150" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="160" y1="225" x2="260" y2="300" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<rect x="260" y="120" width="150" height="60" rx="6" fill="#c94f4f" />
<text x="335" y="145" font-size="13" text-anchor="middle" fill="#fff" font-weight="bold">p53 stabilized</text>
<text x="335" y="165" font-size="11" text-anchor="middle" fill="#fff">(G1/S arrest)</text>
<rect x="260" y="270" width="150" height="60" rx="6" fill="#8b5fbf" />
<text x="335" y="295" font-size="13" text-anchor="middle" fill="#fff" font-weight="bold">CDC25 inhibited</text>
<text x="335" y="315" font-size="11" text-anchor="middle" fill="#fff">(G2/M arrest)</text>
<line x1="410" y1="150" x2="480" y2="150" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<rect x="480" y="120" width="120" height="60" rx="6" fill="#4a90d9" />
<text x="540" y="145" font-size="12" text-anchor="middle" fill="#fff" font-weight="bold">p21 induced</text>
<text x="540" y="165" font-size="11" text-anchor="middle" fill="#fff">CDK2/4/6 off</text>
<line x1="410" y1="300" x2="480" y2="300" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<rect x="480" y="270" width="120" height="60" rx="6" fill="#4a90d9" />
<text x="540" y="295" font-size="12" text-anchor="middle" fill="#fff" font-weight="bold">CDK1 stays</text>
<text x="540" y="315" font-size="11" text-anchor="middle" fill="#fff">Tyr15-P</text>
</svg>

---

### Diagram: Integrated Checkpoint Flow

```mermaid
flowchart TD
    Start[Cell Cycle Entry] --> G1[G1 Phase]
    G1 --> ChkG1{G1/S Checkpoint}
    ChkG1 -->|Damage detected| ArrestG1[p53 to p21 arrest]
    ChkG1 -->|Pass| S[S Phase - DNA Replication]
    ArrestG1 -->|Repaired| G1
    ArrestG1 -->|Irreparable| Apoptosis[Apoptosis]

    S --> G2[G2 Phase]
    G2 --> ChkG2{G2/M Checkpoint}
    ChkG2 -->|Incomplete replication or damage| ArrestG2[Wee1 active, CDC25 inhibited]
    ChkG2 -->|Pass| M[Mitotic Entry]
    ArrestG2 -->|Resolved| G2

    M --> Metaphase[Metaphase]
    Metaphase --> SAC{Spindle Assembly Checkpoint}
    SAC -->|Unattached kinetochore| Wait[MCC inhibits APC/C-Cdc20]
    SAC -->|All bi-oriented| Anaphase[Anaphase Onset]
    Wait -->|Attachment corrected| Metaphase
```

---

### Clinical / Applied Relevance

- Loss of $G_1$/S checkpoint function via *TP53* mutation is one of the most common alterations across human cancers, permitting proliferation despite DNA damage [Unverified: prevalence figures vary by cancer type and dataset and should be confirmed against current literature].
- Chronic SAC dysfunction is associated with chromosomal instability (CIN), a hallmark of many solid tumors.
- Checkpoint kinase inhibitors (e.g., Chk1 inhibitors) are under investigation as agents to sensitize cancer cells lacking functional p53 to DNA-damaging chemotherapy [Speculation: specific compounds and trial status change over time and should be verified against current sources].

---

**Next Steps**

- p53 Structure, Regulation, and the MDM2 Feedback Loop
- The Anaphase-Promoting Complex (APC/C): Cdc20 vs. Cdh1 Specificity
- DNA Repair Pathways: Homologous Recombination vs. NHEJ
- Aneuploidy and Chromosomal Instability in Cancer
- Apoptosis Signaling Pathways (Intrinsic vs. Extrinsic)