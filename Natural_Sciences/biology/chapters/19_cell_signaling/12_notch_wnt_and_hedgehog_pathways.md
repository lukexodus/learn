## Notch, Wnt, and Hedgehog Pathways


### Overview

Notch, Wnt, and Hedgehog constitute three evolutionarily conserved developmental signaling pathways that govern cell fate determination, tissue patterning, stem cell maintenance, and proliferation throughout embryonic development and adult tissue homeostasis. Each employs a distinct molecular logic — direct proteolytic release of a transcriptional regulator (Notch), regulated proteasomal degradation control of a transcriptional coactivator (Wnt), and derepression of a transcription factor via a unique dual-receptor system (Hedgehog) — making them a useful comparative set for understanding non-canonical modes of receptor-to-nucleus signal transduction.

### Notch Signaling

**Key Points**

- Notch signaling is unusual in requiring **direct cell-cell contact**: both the receptor (Notch) and its ligands (Delta-like and Jagged/Serrate family members) are transmembrane proteins, so signaling occurs only between physically adjacent cells.
- The pathway employs a **juxtacrine** mechanism, contrasting with the paracrine/endocrine range of many other signaling systems.

**Mechanism (Sequential Proteolytic Cleavage):**

1. Ligand (Delta/Jagged) on a signal-sending cell binds the Notch receptor's extracellular EGF-repeat domain on an adjacent signal-receiving cell.
2. Ligand binding, combined with endocytic pulling force generated in the ligand-presenting cell, exposes a cleavage site on Notch.
3. **ADAM family metalloprotease** (S2 cleavage) cleaves the Notch extracellular domain, which remains bound to the ligand and is endocytosed into the signal-sending cell (a mechanism termed trans-endocytosis).
4. The remaining membrane-tethered Notch fragment is cleaved by the **gamma-secretase complex** (S3 cleavage), releasing the **Notch intracellular domain (NICD)**.
5. NICD translocates to the nucleus, where it binds the transcription factor **CSL (CBF1/Su(H)/Lag-1)**, displacing corepressors and recruiting the coactivator **Mastermind**, converting CSL from a transcriptional repressor to an activator.
6. Target gene transcription is induced, commonly including **HES/HEY family** genes, which themselves often function as transcriptional repressors mediating lateral inhibition.

**Example**

During neural development, lateral inhibition via Notch-Delta signaling ensures that a cell with slightly higher Delta expression suppresses Notch activation (and thus neural fate) in its neighbors, amplifying an initially small difference into a binary fate decision — a canonical mechanism for generating salt-and-pepper cell fate patterns.

### Diagram: Notch Signaling Trans-Endocytosis Mechanism (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" font-family="sans-serif">
<text x="350" y="24" font-size="16" font-weight="bold" text-anchor="middle">Notch Signaling Mechanism (svg_diagram)</text>
<rect x="30" y="60" width="280" height="220" fill="#eef7ff" stroke="black" stroke-width="1.5" />
<text x="170" y="80" font-size="11" text-anchor="middle" font-weight="bold">Signal-sending cell</text>
<rect x="150" y="120" width="18" height="70" fill="#ffb3b3" stroke="black" />
<text x="159" y="115" font-size="8" text-anchor="middle">Delta</text>
<rect x="390" y="60" width="280" height="220" fill="#f5eeff" stroke="black" stroke-width="1.5" />
<text x="530" y="80" font-size="11" text-anchor="middle" font-weight="bold">Signal-receiving cell</text>
<rect x="470" y="120" width="18" height="70" fill="#a8d8ff" stroke="black" />
<text x="479" y="115" font-size="8" text-anchor="middle">Notch</text>
<path d="M 168 155 L 470 155" stroke="black" stroke-width="1.5" />
<text x="320" y="145" font-size="8" text-anchor="middle">Ligand-receptor binding</text>

<text x="530" y="215" font-size="8" text-anchor="middle">S2 cleavage (ADAM)</text>

<text x="530" y="228" font-size="8" text-anchor="middle">S3 cleavage (gamma-secretase)</text>

<path d="M 489 190 L 489 240" stroke="black" marker-end="url(#arrowNotch)" />

<ellipse cx="489" cy="255" rx="30" ry="16" fill="#c9a8ff" stroke="black" />
<text x="489" y="259" font-size="8" text-anchor="middle">NICD</text>

<text x="200" y="240" font-size="8" text-anchor="middle">Notch ECD trans-endocytosed</text>

<text x="200" y="253" font-size="8" text-anchor="middle">into sending cell</text>

<text x="530" y="310" font-size="9" text-anchor="middle">NICD to nucleus: binds CSL, recruits Mastermind</text>

</svg>

### Wnt Signaling (Canonical Beta-Catenin Pathway)

**Key Points**

- In the **absence of Wnt ligand**, cytoplasmic beta-catenin is continuously captured by the **destruction complex** — composed of **APC, Axin, GSK-3β, and CK1** — which phosphorylates beta-catenin, marking it for ubiquitination (via β-TrCP) and proteasomal degradation, keeping cytoplasmic/nuclear beta-catenin levels low.
- In the **presence of Wnt ligand**, Wnt binds the **Frizzled** receptor (a 7TM receptor structurally related to GPCRs) together with the co-receptor **LRP5/6**, recruiting Axin to the receptor complex and inactivating the destruction complex.
- Stabilized beta-catenin accumulates, translocates to the nucleus, and binds **TCF/LEF** transcription factors, displacing corepressors (e.g., Groucho) and activating Wnt target gene transcription (e.g., MYC, cyclin D1).

**Example**

In the intestinal crypt, sustained Wnt signaling maintains a pool of proliferative stem cells; loss-of-function mutations in APC (a destruction complex component) prevent proper beta-catenin degradation, causing constitutive pathway activation and are a well-characterized early driver event in colorectal cancer.

### Mermaid Diagram: Wnt Beta-Catenin Pathway (Off vs. On State)

```mermaid
flowchart TD
    subgraph Off_State["Wnt absent (pathway OFF)"]
        A["Beta-catenin in cytoplasm"] --> B["Destruction complex: APC, Axin, GSK3b, CK1"]
        B --> C["Beta-catenin phosphorylated"]
        C --> D["Ubiquitination and proteasomal degradation"]
    end
    subgraph On_State["Wnt present (pathway ON)"]
        E["Wnt binds Frizzled and LRP5/6"] --> F["Axin recruited to receptor complex"]
        F --> G["Destruction complex inactivated"]
        G --> H["Beta-catenin accumulates"]
        H --> I["Nuclear translocation"]
        I --> J["Binds TCF/LEF, displaces Groucho corepressor"]
        J --> K["Target gene transcription: MYC, cyclin D1"]
    end
    Off_State -.->|"Wnt ligand binding"| On_State
```

### Hedgehog Signaling

**Key Points**

- Hedgehog signaling employs a distinctive **dual-receptor, derepression** logic rather than direct ligand-activated stimulation.
- In the **absence of Hedgehog ligand**, the receptor **Patched (PTCH1)** actively represses **Smoothened (SMO)**, a GPCR-family signal transducer, keeping the pathway off.
- Downstream, **GLI transcription factors** are processed by partial proteasomal degradation into truncated **repressor forms (GLI-R)**, which enter the nucleus and repress target gene transcription.
- In the **presence of Hedgehog ligand** (Sonic, Indian, or Desert hedgehog), ligand binds Patched, relieving Patched-mediated repression of Smoothened.
- Derepressed Smoothened accumulates in the primary cilium (in vertebrates) and promotes conversion of GLI proteins into their **full-length activator forms (GLI-A)**, which translocate to the nucleus and activate Hedgehog target gene transcription (e.g., PTCH1 itself, forming a negative feedback loop; GLI1; cyclin D).

### Mermaid Diagram: Hedgehog Signaling Derepression Logic

```mermaid
flowchart TD
    subgraph Off_State["Hedgehog absent (pathway OFF)"]
        A["Patched represses Smoothened"] --> B["Smoothened inactive"]
        B --> C["GLI processed to repressor form (GLI-R)"]
        C --> D["Target genes repressed"]
    end
    subgraph On_State["Hedgehog present (pathway ON)"]
        E["Hh ligand binds Patched"] --> F["Patched repression of Smoothened relieved"]
        F --> G["Smoothened active, accumulates in primary cilium"]
        G --> H["GLI converted to activator form (GLI-A)"]
        H --> I["Target gene transcription: PTCH1, GLI1, cyclin D"]
    end
    Off_State -.->|"Hh ligand binding"| On_State
```

### Comparative Summary

| Feature | Notch | Wnt (Canonical) | Hedgehog |
| --- | --- | --- | --- |
| Receptor | Notch (single-pass TM) | Frizzled + LRP5/6 | Patched + Smoothened |
| Ligand range | Juxtacrine (cell-cell contact) | Paracrine/short-range | Paracrine (morphogen gradient) |
| Core regulatory logic | Proteolytic release of NICD | Degradation control of beta-catenin | Derepression of Smoothened, GLI processing |
| Key nuclear effector | NICD-CSL-Mastermind complex | Beta-catenin-TCF/LEF complex | GLI transcription factors |
| Representative target genes | HES/HEY | MYC, cyclin D1 | PTCH1, GLI1 |

### Cross-Pathway Roles in Development and Disease

**Key Points**

- All three pathways function as **morphogen or juxtacrine patterning systems**, often forming concentration gradients (Wnt, Hedgehog) or spatially restricted activation domains (Notch) that specify positional identity during embryogenesis.
- Each pathway is subject to extensive negative feedback (e.g., HES/HEY repression in Notch, Axin/APC turnover regulation in Wnt, PTCH1 induction in Hedgehog) to constrain signaling duration and amplitude.
- Dysregulation of each pathway is implicated in specific cancers: NOTCH1 activating mutations in T-cell acute lymphoblastic leukemia; APC/beta-catenin pathway mutations in colorectal cancer; PTCH1 loss-of-function or SMO activating mutations in basal cell carcinoma and medulloblastoma.

### Clinical and Pharmacological Relevance

- **Gamma-secretase inhibitors** block Notch pathway activation (as well as processing of other gamma-secretase substrates, including amyloid precursor protein) and have been investigated in Notch-driven malignancies.
- **Smoothened inhibitors** (e.g., vismodegib) are used clinically in advanced basal cell carcinoma by blocking derepressed Smoothened signaling.
- **Porcupine inhibitors**, blocking a palmitoyltransferase required for Wnt ligand secretion, represent an investigational approach to Wnt-driven cancers. [Inference: clinical development status of Porcupine inhibitors and other pathway-targeted agents changes over time and should be verified against current sources for up-to-date approval status]

**Related Topics**

- Stem cell niche regulation and tissue homeostasis
- Embryonic pattern formation and morphogen gradients
- Colorectal cancer molecular pathogenesis (APC/beta-catenin)
- Primary cilium structure and signaling function
- Basal cell carcinoma and medulloblastoma molecular drivers