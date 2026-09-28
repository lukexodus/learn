## Necrosis and Necroptosis


### Overview

Necrosis and necroptosis are forms of cell death characterized by loss of plasma membrane integrity, cellular swelling, and release of intracellular contents — in contrast to the controlled dismantling and membrane-intact fragmentation seen in apoptosis. **Necrosis** in its classical sense refers to unregulated, "accidental" cell death resulting from overwhelming physical, chemical, or ischemic insult. **Necroptosis** is a distinct, molecularly **programmed** form of necrotic-like death, executed through a defined signaling pathway (RIPK1-RIPK3-MLKL) that can be triggered by many of the same upstream signals as apoptosis when caspase-8 activity is compromised.

**Key Points**

- Necrosis is generally considered passive/unregulated, whereas necroptosis is an actively executed, genetically programmed cell death pathway.
- Necroptosis functions as a **backup death pathway** engaged specifically when caspase-8 activity is inhibited or absent, most notably during certain viral infections that encode caspase-8 inhibitors.
- Both necrosis and necroptosis result in plasma membrane rupture and release of **damage-associated molecular patterns (DAMPs)**, triggering inflammation — a key distinction from the traditionally "immunologically silent" nature of apoptosis.

---

### Classical Necrosis

**Triggers:**

- Severe ischemia/hypoxia
- Physical trauma
- Extreme temperature exposure
- Toxin or chemical exposure
- Complement-mediated membrane attack

**Morphological and biochemical features:**

- ATP depletion disables ion pumps (e.g., Na⁺/K⁺-ATPase), causing osmotic imbalance and cellular/organelle swelling (**oncosis**).
- Plasma membrane rupture occurs relatively early and uncontrolled.
- Release of cytoplasmic contents (including DAMPs such as HMGB1, ATP, and uric acid) into the extracellular space triggers local inflammatory responses.
- Chromatin undergoes irregular, non-specific degradation, in contrast to the ordered internucleosomal fragmentation of apoptosis.
- Historically viewed as a purely passive, unregulated process, though it is now recognized that some forms of "necrosis" observed in tissue pathology are in fact executed through regulated pathways (necroptosis, pyroptosis, ferroptosis) rather than truly accidental failure [Inference: the proportion of pathologically observed necrosis attributable to regulated pathways versus genuinely unregulated necrosis is an active area of research and likely varies by tissue and insult type].

---

### Necroptosis: A Regulated Necrotic Pathway

#### Core Signaling Components

| Component | Role |
| --- | --- |
| RIPK1 (Receptor-Interacting Protein Kinase 1) | Scaffold and kinase; nucleates signaling complex formation |
| RIPK3 (Receptor-Interacting Protein Kinase 3) | Forms the necrosome with RIPK1; phosphorylates MLKL |
| MLKL (Mixed Lineage Kinase Domain-Like) | Pseudokinase effector; executes membrane permeabilization once phosphorylated |
| Caspase-8 | Normally cleaves and inactivates RIPK1/RIPK3, suppressing necroptosis |
| cFLIP | Modulates caspase-8 activity at the same signaling complex |

#### Mechanism

1. Death receptor engagement (e.g., TNFR1 by TNF-α) or other upstream triggers (e.g., TLR3/TLR4 via TRIF, or intracellular pathogen sensing) initiates RIPK1 recruitment to a signaling complex.
2. Under normal conditions, **caspase-8** (often in complex with c-FLIP) cleaves and inactivates RIPK1 and RIPK3, suppressing necroptosis and favoring either survival signaling or apoptosis.
3. When caspase-8 activity is **absent or pharmacologically/virally inhibited**, RIPK1 and RIPK3 are not cleaved and instead interact via their **RHIM (RIP homotypic interaction motif)** domains.
4. RIPK1-RIPK3 interaction nucleates formation of an amyloid-like signaling platform termed the **necrosome**.
5. Within the necrosome, RIPK3 autophosphorylates and then phosphorylates **MLKL**.
6. Phosphorylated MLKL undergoes a conformational change, oligomerizes, and translocates to the plasma membrane.
7. Oligomerized MLKL directly permeabilizes the plasma membrane (through mechanisms proposed to include direct membrane insertion and/or recruitment of ion channels), causing osmotic swelling and membrane rupture — morphologically resembling necrosis but through a defined molecular sequence.

**Example**

Certain viruses (e.g., some herpesviruses) encode caspase-8 inhibitory proteins as an immune evasion strategy, since apoptotic death of infected cells would limit viral replication. In caspase-8-inhibited, virally infected cells, TNFR1 or TLR3 signaling that would normally proceed toward apoptosis instead defaults to necroptosis via RIPK1-RIPK3-MLKL signaling. Because necroptosis causes membrane rupture and release of pro-inflammatory DAMPs, this shift serves as a host countermeasure — infected cells still die and alert the immune system through inflammation, even when the virus has successfully blocked the apoptotic pathway. This illustrates necroptosis's proposed role as a fail-safe host defense mechanism against viral suppression of apoptosis [Inference: the precise evolutionary and immunological significance is supported by multiple studies but remains an active research area].

---

### Comparison: Apoptosis vs. Necrosis vs. Necroptosis

| Feature | Apoptosis | Necrosis (classical) | Necroptosis |
| --- | --- | --- | --- |
| Regulation | Highly regulated | Generally unregulated | Highly regulated (molecular pathway) |
| Membrane integrity | Preserved until late (apoptotic bodies) | Ruptures early | Ruptures (MLKL-mediated) |
| Cell/organelle size | Shrinkage | Swelling (oncosis) | Swelling |
| Inflammation | Minimal ("immunologically silent") | Pro-inflammatory (DAMP release) | Pro-inflammatory (DAMP release) |
| Key executioners | Caspases (-3, -6, -7, -8, -9) | None (passive failure) | RIPK1, RIPK3, MLKL |
| Chromatin | Ordered internucleosomal fragmentation | Irregular/random degradation | Not the primary defining feature |
| Caspase-8 status | Active (extrinsic) or not required (intrinsic) | N/A | Inhibited/absent |

---

### Diagram: Necroptosis Signaling Switch (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 340">
<text x="310" y="22" font-size="16" font-weight="bold" text-anchor="middle" fill="#222">Necroptosis as a Backup Pathway (svg_diagram)</text>
<rect x="220" y="50" width="180" height="40" rx="6" fill="#4a90d9" />
<text x="310" y="75" font-size="12" text-anchor="middle" fill="#fff" font-weight="bold">TNFR1/TLR signaling</text>
<line x1="310" y1="90" x2="310" y2="125" stroke="#333" stroke-width="2" marker-end="url(#n1)" />
<rect x="220" y="125" width="180" height="40" rx="6" fill="#7ac36a" />
<text x="310" y="150" font-size="12" text-anchor="middle" fill="#fff" font-weight="bold">RIPK1 recruited</text>
<line x1="270" y1="165" x2="180" y2="205" stroke="#333" stroke-width="2" marker-end="url(#n1)" />
<rect x="60" y="205" width="200" height="50" rx="6" fill="#e8a33d" />
<text x="160" y="227" font-size="11" text-anchor="middle" fill="#fff" font-weight="bold">Caspase-8 active</text>
<text x="160" y="243" font-size="10" text-anchor="middle" fill="#fff">cleaves RIPK1/RIPK3</text>
<text x="160" y="285" font-size="11" text-anchor="middle" fill="#333">Apoptosis or survival</text>
<line x1="350" y1="165" x2="440" y2="205" stroke="#333" stroke-width="2" marker-end="url(#n1)" />
<rect x="360" y="205" width="200" height="50" rx="6" fill="#c94f4f" />
<text x="460" y="227" font-size="11" text-anchor="middle" fill="#fff" font-weight="bold">Caspase-8 inhibited</text>
<text x="460" y="243" font-size="10" text-anchor="middle" fill="#fff">RIPK1-RIPK3 necrosome</text>
<text x="460" y="285" font-size="11" text-anchor="middle" fill="#333">MLKL to Necroptosis</text>
</svg>

---

### Diagram: Necroptosis Pathway Logic

```mermaid
flowchart TD
    Trigger[TNFR1, TLR3/4, or pathogen sensing] --> RIPK1[RIPK1 recruited to signaling complex]
    RIPK1 --> Check{Caspase-8 active?}

    Check -->|Yes| Cleave[Caspase-8 cleaves RIPK1/RIPK3]
    Cleave --> AltFate[Apoptosis or NF-kB survival signaling]

    Check -->|No: inhibited or absent| RHIM[RIPK1-RIPK3 RHIM interaction]
    RHIM --> Necrosome[Necrosome assembles]
    Necrosome --> RIPK3P[RIPK3 autophosphorylates]
    RIPK3P --> MLKLp[MLKL phosphorylated]
    MLKLp --> Oligomer[MLKL oligomerizes]
    Oligomer --> Translocate[Translocates to plasma membrane]
    Translocate --> Rupture[Membrane permeabilization]
    Rupture --> DAMP[DAMP release]
    DAMP --> Inflammation[Inflammatory response]
```

---

### Clinical / Applied Relevance

- **Necrostatins** (e.g., necrostatin-1), which inhibit RIPK1 kinase activity, have been used experimentally to demonstrate the contribution of necroptosis to tissue injury in models of ischemia-reperfusion injury and neurodegeneration [Unverified: specific compounds, mechanisms of injury, and current research status should be confirmed against recent primary literature].
- Necroptosis has been implicated in various inflammatory and degenerative pathologies where excessive DAMP release and inflammation contribute to tissue damage, though the precise contribution relative to other death modalities in human disease remains under active investigation [Inference: clinical translational significance is an evolving area of research].
- Viral inhibition of caspase-8 as an immune evasion strategy, and the corresponding host necroptotic countermeasure, represent an active area of host-pathogen interaction research.

---

**Related Topics**

- The Extrinsic Apoptosis Pathway and Caspase-8 Regulation
- Pyroptosis and Inflammasome Signaling
- DAMPs and Innate Immune Activation
- Ferroptosis: Iron-Dependent Regulated Cell Death
- Host-Pathogen Interactions in Programmed Cell Death Evasion