## Spindle Assembly Checkpoint

### Overview

The spindle assembly checkpoint (SAC), also called the mitotic checkpoint, is a surveillance mechanism operating during prometaphase and metaphase that delays anaphase onset until every kinetochore in the cell has achieved proper, stable, bi-oriented attachment to spindle microtubules. It functions as a diffusible "wait anaphase" signal generated at unattached or improperly tensioned kinetochores, converging on inhibition of the Anaphase-Promoting Complex/Cyclosome (APC/C). The SAC is the primary safeguard against chromosome missegregation and aneuploidy.

**Key Points**

- The SAC is satisfied by kinetochore-microtubule attachment status, and in most models is most directly responsive to the absence of proper microtubule occupancy at kinetochores, with tension serving as a downstream correlate that stabilizes correct attachments.
- The effector output of the SAC is the **mitotic checkpoint complex (MCC)**, which sequesters and inhibits Cdc20, the activating cofactor of APC/C.
- A single unattached kinetochore is sufficient to generate a cell-wide inhibitory signal, delaying anaphase for the entire cell.

---

### Core Molecular Components

| Protein | Family/Role |
| --- | --- |
| Mad1 | Scaffold; recruits Mad2 to unattached kinetochores |
| Mad2 (open/closed conformers) | Core signal-generating protein; converts conformation upon kinetochore engagement |
| BubR1 (Mad3 in yeast) | Pseudokinase; core MCC component; also recruits PP2A for error correction |
| Bub1 | Kinase; recruits other SAC components to kinetochores; contributes to MCC assembly |
| Bub3 | Adaptor; partners with Bub1 and BubR1 |
| Cdc20 | APC/C activating cofactor; direct target of MCC inhibition |
| Mps1 kinase | Master upstream kinase; phosphorylates kinetochore substrates to initiate SAC signaling |
| Aurora B (CPC) | Destabilizes erroneous attachments, indirectly sustaining SAC signal until correction |

---

### Mechanism: Signal Generation at Unattached Kinetochores

#### 1. Kinetochore Recruitment and Mps1 Activation

- Unattached or improperly attached kinetochores recruit the **Mps1 kinase**, which phosphorylates the **MELT repeats** of the outer kinetochore scaffold protein **KNL1**.
- Phosphorylated MELT motifs create docking sites for **Bub3-Bub1** and subsequently **Bub3-BubR1** complexes.

#### 2. Mad1-Mad2 Template and the "Mad2 Template Model"

- **Mad1**, bound at unattached kinetochores, recruits **Mad2** in its open (O-Mad2) conformation.
- Mad1-bound Mad2 acts as a catalytic template, converting additional cytosolic O-Mad2 into the closed conformation (C-Mad2), which binds Cdc20.
- This catalytic conversion amplifies the signal, allowing a single unattached kinetochore to generate sufficient C-Mad2-Cdc20 product to inhibit APC/C throughout the cell.

#### 3. Mitotic Checkpoint Complex (MCC) Assembly

- C-Mad2-Cdc20 further associates with **BubR1-Bub3**, forming the complete **MCC** (Mad2-Cdc20-BubR1-Bub3).
- The MCC binds free APC/C and sequesters Cdc20 away from productive substrate engagement, additionally acting as a pseudo-substrate inhibitor of APC/C^Cdc20.
- This effectively blocks APC/C-mediated ubiquitination of securin and cyclin B, preventing both separase activation and mitotic exit.

---

### Checkpoint Silencing (Satisfaction)

Once a kinetochore achieves stable, bi-oriented (amphitelic) microtubule attachment:

- Microtubule occupancy physically displaces Mps1 and other SAC signaling components from the kinetochore outer domain (competition between microtubules and Mps1/Ndc80 binding).
- **Dynein**-mediated stripping actively removes Mad1-Mad2 from attached kinetochores, transporting them poleward along microtubules.
- **p31^comet** promotes disassembly of the MCC and conversion of C-Mad2 back to O-Mad2, recycling checkpoint components.
- **PP1/PP2A phosphatases** reverse Mps1-mediated phosphorylation of KNL1, removing the docking platform for Bub1/BubR1.

Once the last kinetochore in the cell is satisfied, MCC production ceases, existing MCC is disassembled, and free APC/C^Cdc20 becomes active.

**Example**

In a cell where 45 of 46 chromosomes have achieved proper bi-orientation but one chromosome retains an unattached kinetochore, that single kinetochore continues generating MCC via the Mad1-Mad2 template mechanism. Because MCC diffuses and inhibits APC/C globally rather than locally, anaphase is delayed for the entire cell — not merely for the lagging chromosome — until the final kinetochore achieves attachment and its local SAC signal is silenced.

---

### Relationship to Error Correction (Aurora B)

The SAC and the Aurora B-mediated error correction pathway operate as complementary, mechanistically linked systems:

- Aurora B, part of the Chromosomal Passenger Complex (CPC), phosphorylates kinetochore-microtubule attachment factors (e.g., the Ndc80 complex) at kinetochores lacking proper tension.
- This phosphorylation destabilizes low-tension (often erroneous) attachments, detaching the microtubule and regenerating an unattached kinetochore.
- The newly unattached kinetochore then re-engages SAC signaling (via Mps1 recruitment), maintaining the "wait anaphase" signal until a correct, tension-bearing attachment is achieved.
- This creates an integrated feedback loop: error correction generates unattached kinetochores, and the SAC ensures the cell waits for those errors to be resolved.

---

### Diagram: SAC Signal Generation and APC/C Inhibition (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 380">
<text x="310" y="22" font-size="16" font-weight="bold" text-anchor="middle" fill="#222">SAC Signaling at Unattached Kinetochore (svg_diagram)</text>
<circle cx="120" cy="150" r="22" fill="#c94f4f" />
<text x="120" y="190" font-size="11" text-anchor="middle" fill="#333">Unattached</text>
<text x="120" y="204" font-size="11" text-anchor="middle" fill="#333">kinetochore</text>
<line x1="142" y1="145" x2="200" y2="120" stroke="#333" stroke-width="2" marker-end="url(#a1)" />
<rect x="200" y="95" width="110" height="45" rx="6" fill="#4a90d9" />
<text x="255" y="122" font-size="12" text-anchor="middle" fill="#fff" font-weight="bold">Mps1 kinase</text>
<line x1="255" y1="140" x2="255" y2="175" stroke="#333" stroke-width="2" marker-end="url(#a1)" />
<rect x="195" y="175" width="120" height="45" rx="6" fill="#7ac36a" />
<text x="255" y="202" font-size="11" text-anchor="middle" fill="#fff" font-weight="bold">KNL1-MELT-P</text>
<line x1="255" y1="220" x2="255" y2="255" stroke="#333" stroke-width="2" marker-end="url(#a1)" />
<rect x="180" y="255" width="150" height="45" rx="6" fill="#e8a33d" />
<text x="255" y="282" font-size="11" text-anchor="middle" fill="#fff" font-weight="bold">Mad1-Mad2 template</text>
<line x1="330" y1="277" x2="390" y2="277" stroke="#333" stroke-width="2" marker-end="url(#a1)" />
<rect x="390" y="252" width="140" height="50" rx="6" fill="#8b5fbf" />
<text x="460" y="273" font-size="11" text-anchor="middle" fill="#fff" font-weight="bold">MCC formation</text>
<text x="460" y="290" font-size="10" text-anchor="middle" fill="#fff">Mad2-Cdc20-BubR1</text>
<line x1="460" y1="252" x2="460" y2="200" stroke="#333" stroke-width="2" marker-end="url(#a1)" />
<rect x="390" y="150" width="140" height="50" rx="6" fill="#c94f4f" />
<text x="460" y="171" font-size="11" text-anchor="middle" fill="#fff" font-weight="bold">APC/C-Cdc20</text>
<text x="460" y="188" font-size="10" text-anchor="middle" fill="#fff">INHIBITED</text>
</svg>

---

### Diagram: SAC Activation to Silencing Cycle

```mermaid
flowchart TD
    Unattached[Unattached or immature kinetochore] --> Mps1[Mps1 phosphorylates KNL1-MELT]
    Mps1 --> Bub[Bub1/Bub3/BubR1 recruited]
    Mps1 --> Mad1Mad2[Mad1 recruits and templates Mad2]
    Mad1Mad2 --> CMad2[C-Mad2-Cdc20 formed]
    Bub --> MCC[MCC assembled: Mad2-Cdc20-BubR1-Bub3]
    CMad2 --> MCC
    MCC --> InhibitAPC[APC/C-Cdc20 inhibited]
    InhibitAPC --> Block[Securin and Cyclin B not degraded]
    Block --> WaitAnaphase[Anaphase delayed]

    Attach[Microtubule attaches, tension restored] --> Strip[Dynein strips Mad1-Mad2]
    Attach --> PP1[PP1/PP2A dephosphorylate KNL1]
    Strip --> Silence[SAC signal silenced at this kinetochore]
    PP1 --> Silence
    Silence --> AllSatisfied{All kinetochores satisfied?}
    AllSatisfied -->|No| Unattached
    AllSatisfied -->|Yes| p31[p31-comet disassembles MCC]
    p31 --> ActiveAPC[APC/C-Cdc20 active]
    ActiveAPC --> AnaphaseOnset[Anaphase onset]
```

---

### Clinical / Applied Relevance

- Chronic weakening of SAC signaling (e.g., via reduced Mad2 or BubR1 expression) is associated with elevated chromosome missegregation rates and has been studied as a contributor to chromosomal instability (CIN) in tumors [Unverified: causal strength and generalizability across cancer types should be confirmed against current primary literature].
- **Mosaic variegated aneuploidy syndrome** has been linked to biallelic mutations in *BUBR1 (BUB1B)*, underscoring the SAC's role in preventing aneuploidy in normal development [Unverified: confirm current genetic association data against recent clinical genetics sources].
- SAC override by prolonged mitotic arrest (mitotic slippage) is a mechanism of resistance to some antimitotic chemotherapeutics, allowing cells to exit mitosis without proper chromosome segregation.

---

**Next Steps**

- Anaphase-Promoting Complex/Cyclosome (APC/C): Structure and Substrate Specificity
- Aurora B and the Chromosomal Passenger Complex in Error Correction
- Kinetochore Ultrastructure: Outer Plate and Ndc80 Complex
- Mitotic Slippage and Antimitotic Drug Resistance
- Aneuploidy: Origins and Consequences in Development and Cancer