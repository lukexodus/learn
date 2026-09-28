## Angiogenesis

### Definition and Biological Context

Angiogenesis is the formation of new blood vessels from pre-existing vasculature, a physiological process essential for development, wound healing, and reproduction that becomes pathologically co-opted during tumor growth. In cancer, sustained angiogenesis is required once a tumor exceeds approximately 1–2 mm³ in size, beyond which diffusion alone cannot supply adequate oxygen and nutrients.

**Key Points**

- Angiogenesis is one of the original hallmarks of cancer (Hanahan and Weinberg)
- Governed by a balance between pro-angiogenic and anti-angiogenic factors — the "angiogenic switch"
- Tumor vasculature is structurally and functionally abnormal compared to normal vasculature

### The Angiogenic Switch

Tumors transition from a quiescent, avascular state to an angiogenic phenotype through a shift in the local balance of angiogenesis regulators.

$$\text{Angiogenic Balance} = \sum(\text{Pro-angiogenic factors}) - \sum(\text{Anti-angiogenic factors})$$

**Pro-angiogenic factors:**

- VEGF-A (primary driver, binds VEGFR1/VEGFR2)
- Fibroblast growth factor (FGF)
- Platelet-derived growth factor (PDGF)
- Angiopoietin-2 (ANG2)
- Placental growth factor (PlGF)

**Anti-angiogenic factors:**

- Thrombospondin-1 (TSP-1)
- Endostatin
- Angiostatin
- Tumstatin

The switch is triggered by hypoxia, oncogene activation (e.g., RAS, MYC), and loss of tumor suppressors (e.g., p53, VHL), all of which converge on upregulation of pro-angiogenic gene expression, principally via HIF-1$\alpha$.

### The HIF-VEGF Axis

Hypoxia is the central physiological trigger for tumor angiogenesis.

1. Under normoxia, HIF-1$\alpha$ is hydroxylated by prolyl hydroxylases (PHDs), enabling recognition by the von Hippel-Lindau (VHL) protein, leading to ubiquitination and proteasomal degradation
2. Under hypoxia, PHD activity is oxygen-limited, so HIF-1$\alpha$ is stabilized and translocates to the nucleus
3. HIF-1$\alpha$ dimerizes with HIF-1$\beta$ and binds hypoxia-response elements (HREs) to transactivate target genes, including VEGF-A
4. Secreted VEGF-A binds VEGFR2 on endothelial cells, activating downstream PI3K/AKT and MAPK/ERK pathways that drive endothelial proliferation, migration, and survival

```mermaid
flowchart TD
    A[Hypoxia] --> B[HIF-1a Stabilization]
    B --> C[HIF-1a/HIF-1b Dimer]
    C --> D[VEGF-A Transcription]
    D --> E[VEGF-A Secretion]
    E --> F[VEGFR2 Binding on Endothelial Cells]
    F --> G[PI3K/AKT Pathway]
    F --> H[MAPK/ERK Pathway]
    G --> I[Endothelial Survival]
    H --> J[Endothelial Proliferation and Migration]
    I --> K[New Vessel Formation]
    J --> K
```

### Steps of the Angiogenic Process

#### 1. Vessel Destabilization

Angiopoietin-2 (ANG2) antagonizes ANG1-Tie2 signaling, loosening pericyte-endothelial contacts and destabilizing existing vessels.

#### 2. Basement Membrane Degradation

Matrix metalloproteinases (MMP-2, MMP-9) degrade the vascular basement membrane, releasing matrix-bound VEGF and creating space for endothelial migration.

#### 3. Tip Cell Selection and Sprouting

Endothelial cells compete for a "tip cell" phenotype via VEGFR2-Notch-DLL4 lateral inhibition signaling.

- **Tip cells**: lead the sprout, extend filopodia, migrate along VEGF gradients, express high VEGFR2 and low Notch activity
- **Stalk cells**: follow the tip cell, proliferate to extend the sprout, express DLL4-activated Notch signaling that suppresses their own tip-cell phenotype

#### 4. Lumen Formation and Anastomosis

Stalk cells form a lumen through vacuole fusion; sprouts from different vessels connect (anastomose) to establish perfused, functional networks.

#### 5. Vessel Maturation

Recruitment of pericytes and smooth muscle cells (via PDGF-B/PDGFR$\beta$ signaling) stabilizes the nascent vessel and restores ANG1-Tie2 signaling.

### Abnormal Tumor Vasculature

**Key Points**

- Tumor vessels are structurally chaotic: tortuous, dilated, with irregular branching and blind ends
- Basement membranes are often abnormally thick or absent in places; pericyte coverage is loose and irregular
- Vessels are hyperpermeable, leading to elevated interstitial fluid pressure (IFP)
- Blood flow is often chaotic and intermittent rather than continuous, producing regions of cyclic hypoxia

These abnormalities create a self-reinforcing cycle: hypoxia drives further VEGF production, which sustains vascular abnormality rather than resolving it, a phenomenon central to the concept of "vascular normalization" as a therapeutic goal rather than pure vessel destruction.

### Additional Vascularization Mechanisms

Beyond sprouting angiogenesis, tumors employ alternative strategies to acquire blood supply:

- **Vasculogenic mimicry**: aggressive tumor cells form vessel-like channels lined by tumor cells rather than endothelial cells, observed in melanoma and other aggressive cancers
- **Vessel co-option**: tumor cells grow along and hijack pre-existing normal vasculature, particularly noted in highly vascularized organs such as lung, liver, and brain
- **Intussusceptive angiogenesis**: existing vessels split internally via formation of a transluminal tissue pillar, expanding the vascular network without new endothelial sprouting
- **Endothelial progenitor cell (EPC) recruitment**: bone marrow-derived EPCs are recruited to sites of neovascularization and incorporate into nascent vessels [Inference — relative contribution of EPC-derived versus sprouting-derived endothelium remains an area of ongoing investigation]

### Therapeutic Targeting

**Example**

Bevacizumab, a monoclonal antibody against VEGF-A, was among the first approved anti-angiogenic therapies. By sequestering circulating VEGF-A, it reduces VEGFR2 activation, theoretically starving the tumor of its vascular supply. In practice, clinical benefit is often modest and transient, partly because tumors upregulate compensatory pro-angiogenic pathways (FGF, PDGF, ANG2) to bypass VEGF blockade.

**Major therapeutic classes:**

- **Anti-VEGF antibodies**: bevacizumab (targets VEGF-A ligand)
- **VEGFR tyrosine kinase inhibitors (TKIs)**: sunitinib, sorafenib, pazopanib (target the receptor, often multi-targeted)
- **VEGF-Trap fusion proteins**: aflibercept (decoy receptor binding VEGF-A, VEGF-B, PlGF)
- **Anti-angiopoietin agents**: targeting the ANG2-Tie2 axis, often combined with anti-VEGF therapy

**Resistance mechanisms:**

- Upregulation of alternative angiogenic pathways (FGF2, PDGF-C)
- Increased pericyte coverage providing vessel protection independent of VEGF
- Enhanced invasiveness and vessel co-option as an escape route from anti-angiogenic pressure
- Selection for hypoxia-tolerant tumor cell subpopulations

### Conclusion

Angiogenesis transforms a tumor from a dormant, nutrient-limited mass into a vascularized, invasive, and metastatically competent lesion. The process is governed by a quantifiable balance of pro- and anti-angiogenic signals centered on the HIF-VEGF axis, and it produces vasculature that is functionally abnormal in ways that both promote tumor progression and complicate therapeutic delivery. Anti-angiogenic therapy remains clinically important but is constrained by redundant signaling pathways and adaptive resistance mechanisms.

**Related Topics**

- Tumor Microenvironment
- Hypoxia-Inducible Factors and Cellular Oxygen Sensing
- Vascular Normalization Therapy
- Metastatic Cascade and Intravasation
- VEGF Signaling Pathway Biochemistry
- Anti-Angiogenic Drug Resistance Mechanisms