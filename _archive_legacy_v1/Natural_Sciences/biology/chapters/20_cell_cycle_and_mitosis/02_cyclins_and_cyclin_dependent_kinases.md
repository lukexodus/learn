## Cyclins and Cyclin Dependent Kinases

### Overview

Cyclins and cyclin-dependent kinases (CDKs) form the core regulatory engine driving progression through the cell cycle. CDKs are constitutively expressed serine/threonine kinases that are catalytically inactive alone; cyclins are regulatory subunits whose levels oscillate through the cycle and whose binding activates specific CDKs at specific phases. This pairing converts the cell cycle from a passive sequence into an actively enforced, checkpoint-gated program.

**Key Points**

- CDK protein levels remain relatively constant throughout the cycle; it is cyclin *abundance* (via regulated synthesis and degradation) that oscillates and confers temporal specificity.
- Different cyclin–CDK complexes phosphorylate distinct substrate sets, driving each phase transition.
- Cyclin degradation is mediated primarily by ubiquitin-proteasome pathways (APC/C and SCF complexes), making cyclin destruction as important as its synthesis.

---

### Structural Basis of Activation

A CDK monomer has a flexible **T-loop (activation loop)** that blocks substrate access to the active site. Cyclin binding induces a conformational shift that partially repositions this loop and aligns catalytic residues. Full activation additionally requires phosphorylation of a conserved threonine within the T-loop by **CDK-activating kinase (CAK)**, a complex containing CDK7 and cyclin H.

Regulation also occurs through inhibitory phosphorylation:

- **Wee1** kinase phosphorylates CDK1 at Tyr15 (inhibitory).
- **CDC25** phosphatases remove this inhibitory phosphate, permitting activation — a switch-like mechanism important for the abrupt onset of mitosis.

---

### Major Cyclin–CDK Complexes and Their Roles

| Complex | Phase Driven | Key Substrates / Function |
| --- | --- | --- |
| Cyclin D–CDK4/6 | $G_1$ | Phosphorylates Rb, partially releasing E2F |
| Cyclin E–CDK2 | $G_1$/S transition | Further Rb phosphorylation; licenses replication origins |
| Cyclin A–CDK2 | $S$ phase | Promotes DNA replication; stabilizes S-phase progression |
| Cyclin A–CDK1 | $S$/$G_2$ | Contributes to preparation for mitotic entry |
| Cyclin B–CDK1 (MPF) | $G_2$/M transition, Mitosis | Nuclear envelope breakdown, chromosome condensation, spindle formation |

**Example**

In $G_1$, growth factor signaling upregulates Cyclin D. Cyclin D–CDK4/6 phosphorylates Rb at specific sites, weakening (but not fully eliminating) its repression of E2F. Cyclin E, an E2F target gene, is then transcribed, forming Cyclin E–CDK2, which hyperphosphorylates Rb, fully releasing E2F and committing the cell past the Restriction Point into S phase — a positive feedback loop that makes $G_1$/S commitment switch-like and largely irreversible.

---

### The Rb–E2F Axis

- Hypophosphorylated Rb binds E2F transcription factors, repressing genes needed for S-phase entry (e.g., Cyclin E, DNA polymerase subunits, thymidine kinase).
- Sequential phosphorylation by Cyclin D–CDK4/6 and then Cyclin E–CDK2 inactivates Rb's repressive function.
- Free E2F drives transcription of S-phase genes, reinforcing its own activation via Cyclin E induction.

---

### CDK Inhibitors (CKIs)

Two structurally distinct families restrain CDK activity:

**INK4 family** (p16^INK4a, p15, p18, p19)

- Bind CDK4/6 specifically, preventing cyclin D association.

**Cip/Kip family** (p21^Cip1, p27^Kip1, p57^Kip2)

- Broader inhibitory range across cyclin–CDK complexes.
- p21 is transcriptionally induced by p53 in response to DNA damage, linking the DNA damage response to cell-cycle arrest.
- p27 accumulates in quiescent ($G_0$) cells and is degraded upon mitogenic stimulation via SCF^Skp2-mediated ubiquitination.

---

### Cyclin Degradation Pathways

| Pathway | Targets | Timing |
| --- | --- | --- |
| SCF (Skp1-Cullin-F-box) complex | Cyclin E, p27 | $G_1$/S |
| APC/C^Cdc20 | Securin, Cyclin B | Metaphase-to-anaphase transition |
| APC/C^Cdh1 | Cyclin A, Cyclin B (residual) | Late mitosis, $G_1$ |

The **APC/C^Cdc20**-mediated destruction of securin releases separase to cleave cohesin (triggering anaphase), while concurrent Cyclin B degradation inactivates CDK1, permitting mitotic exit.

---

### Diagram: Cyclin Oscillation Across the Cell Cycle (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 320">
<text x="300" y="22" font-size="16" font-weight="bold" text-anchor="middle" fill="#222">Cyclin Levels Through the Cell Cycle (svg_diagram)</text>
<line x1="60" y1="270" x2="560" y2="270" stroke="#333" stroke-width="1.5" />
<line x1="60" y1="270" x2="60" y2="50" stroke="#333" stroke-width="1.5" />
<text x="10" y="160" font-size="12" fill="#333" transform="rotate(-90 10,160)">Relative Level</text>

<text x="110" y="290" font-size="12" fill="#333">G1</text>

<text x="240" y="290" font-size="12" fill="#333">S</text>

<text x="360" y="290" font-size="12" fill="#333">G2</text>

<text x="480" y="290" font-size="12" fill="#333">M</text>

<line x1="180" y1="55" x2="180" y2="270" stroke="#ccc" stroke-dasharray="4,3" />
<line x1="310" y1="55" x2="310" y2="270" stroke="#ccc" stroke-dasharray="4,3" />
<line x1="440" y1="55" x2="440" y2="270" stroke="#ccc" stroke-dasharray="4,3" />
<path d="M60,240 C120,120 150,100 200,180 C230,230 260,250 300,255" fill="none" stroke="#4a90d9" stroke-width="3" />
<text x="90" y="105" font-size="12" fill="#4a90d9" font-weight="bold">Cyclin D</text>
<path d="M120,260 C170,150 200,90 240,90 C270,90 290,200 320,255" fill="none" stroke="#7ac36a" stroke-width="3" />
<text x="185" y="80" font-size="12" fill="#7ac36a" font-weight="bold">Cyclin E</text>
<path d="M180,265 C230,200 260,80 320,75 C360,72 380,150 400,240" fill="none" stroke="#e8a33d" stroke-width="3" />
<text x="250" y="65" font-size="12" fill="#e8a33d" font-weight="bold">Cyclin A</text>
<path d="M300,265 C350,240 380,60 440,55 C480,52 500,150 530,260" fill="none" stroke="#c94f4f" stroke-width="3" />
<text x="400" y="45" font-size="12" fill="#c94f4f" font-weight="bold">Cyclin B</text>
</svg>

---

### Diagram: Regulatory Network Logic

```mermaid
flowchart TD
    GF[Growth Factor Signal] --> CD[Cyclin D synthesis]
    CD --> CDK46[Cyclin D-CDK4/6]
    CDK46 -->|phosphorylates| Rb1[Rb hypophosphorylated]
    Rb1 --> E2F[E2F released partially]
    E2F --> CE[Cyclin E transcription]
    CE --> CDK2[Cyclin E-CDK2]
    CDK2 -->|hyperphosphorylates| Rb2[Rb fully inactivated]
    Rb2 --> E2Ffull[E2F fully active]
    E2Ffull --> Sgenes[S-phase gene transcription]

    p53[p53 - DNA damage] --> p21[p21 CKI]
    p21 -.inhibits.-> CDK2
    p21 -.inhibits.-> CDK46

    CyclinB[Cyclin B-CDK1] --> Mitosis[Mitotic Entry]
    APC[APC/C-Cdc20] -.degrades.-> CyclinB
    APC -.degrades.-> Securin
    Securin -.releases.-> Separase
    Separase --> Anaphase[Anaphase Onset]
```

---

### Clinical / Applied Relevance

- **CDK4/6 inhibitors** (e.g., palbociclib, ribociclib) are used clinically in certain hormone receptor-positive breast cancers, exploiting dependence on Cyclin D–CDK4/6 signaling for $G_1$ progression [Unverified: specific indications and efficacy vary by clinical context and should be confirmed against current oncology guidelines].
- Loss-of-function mutations in CKIs (e.g., p16^INK4a) or amplification of cyclin genes are common in cancers, reflecting the central role of this machinery in proliferation control.

---

**Next Steps**

- The Anaphase-Promoting Complex (APC/C) in Detail
- p53 and the DNA Damage Response Pathway
- Checkpoint Failure and Oncogenesis
- Comparative Cyclin-CDK Systems: Yeast vs. Mammalian Cells
- Post-Translational Regulation: Ubiquitination and the Proteasome