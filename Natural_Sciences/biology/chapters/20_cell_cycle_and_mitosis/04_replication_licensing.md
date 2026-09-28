## Replication Licensing

### Overview

Replication licensing is the regulatory mechanism that ensures each origin of DNA replication fires **once and only once** per cell cycle. It operates by loading an inactive pre-replication complex (pre-RC) onto chromatin during late mitosis and $G_1$, then converting a subset of these "licensed" origins into active replication forks during S phase, while simultaneously preventing any re-licensing until the next mitosis is complete. This mechanism is fundamental to preventing DNA re-replication, which would otherwise cause genomic instability.

**Key Points**

- Licensing (pre-RC assembly) and firing (origin activation) are temporally separated and mutually exclusive within a single cycle — licensing occurs only when CDK activity is low ($G_1$/telophase), and firing requires high CDK/DDK activity (S phase onward).
- The core licensing factors are **ORC** (Origin Recognition Complex), **Cdc6**, **Cdt1**, and the **MCM2-7 helicase complex**.
- Multiple redundant mechanisms block re-licensing after S phase: CDK-mediated inhibition, geminin binding to Cdt1, and Cdt1/Cdc6 proteolysis.

---

### The Licensing Machinery

| Component | Role |
| --- | --- |
| ORC (Origin Recognition Complex, subunits ORC1–6) | Binds origin DNA sequences; scaffold for pre-RC assembly |
| Cdc6 | ATPase that joins ORC at the origin; recruits Cdt1-MCM2-7 |
| Cdt1 | Chaperone that delivers MCM2-7 hexamer to the origin |
| MCM2-7 | Inactive, loaded as a double hexamer around DNA; becomes the catalytic core of the replicative helicase (CMG complex) upon activation |
| Geminin | Inhibitor that binds and sequesters Cdt1 during S/G2/M, blocking re-licensing |

---

### Step-by-Step Mechanism

#### 1. Licensing (Pre-RC Assembly) — Late M to $G_1$

- Low CDK activity (following APC/C-mediated cyclin destruction in late mitosis) permits licensing factors to act.
- ORC binds origin DNA and remains chromatin-associated through most of the cycle.
- Cdc6 is recruited to ORC, forming a platform for Cdt1.
- Cdt1 delivers one MCM2-7 hexamer; a second hexamer is loaded to form a head-to-head **MCM2-7 double hexamer** encircling double-stranded DNA.
- The origin is now "licensed" but the MCM2-7 helicase remains catalytically inactive.

#### 2. Firing (Origin Activation) — S Phase Entry

- Rising **Cyclin E/A–CDK2** activity and **DDK (Dbf4-dependent kinase, Cdc7-Dbf4)** activity phosphorylate MCM subunits and other factors.
- Additional factors (Cdc45, GINS complex) are recruited to convert MCM2-7 into the active **CMG helicase** (Cdc45-MCM-GINS).
- The CMG helicase unwinds origin DNA, and DNA polymerases are loaded to initiate bidirectional replication forks.
- Not all licensed origins fire; a subset are designated **dormant origins**, held in reserve to rescue replication if nearby forks stall.

#### 3. Prevention of Re-Licensing — S, $G_2$, M

Multiple overlapping mechanisms ensure origins cannot be re-licensed after firing, enforcing the "once per cycle" rule:

| Mechanism | Effect |
| --- | --- |
| CDK-mediated phosphorylation | Phosphorylates ORC and Cdc6, promoting nuclear export or degradation; blocks new pre-RC assembly |
| Geminin | Binds Cdt1, sterically blocking MCM2-7 loading |
| SCF^Skp2-mediated Cdt1 degradation | Ubiquitinates and degrades free Cdt1 during S phase |
| PCNA-CRL4^Cdt2 pathway | Targets chromatin-bound Cdt1 for degradation specifically during active DNA synthesis |

**Example**

If Cdt1 is experimentally overexpressed alongside inactivation of geminin, licensed origins can be re-licensed and re-fired within a single S phase, causing localized DNA re-replication, over-replicated chromosomal segments, and downstream genomic instability. This illustrates why redundant Cdt1-suppressive mechanisms (geminin binding, ubiquitin-mediated degradation) exist rather than relying on a single control point.

---

### Why Licensing and Firing Must Be Temporally Separated

The system exploits the mutual exclusivity of licensing and CDK activity:

- **Licensing requires low CDK activity** (permissive only from late mitosis through $G_1$, before S-phase CDKs rise).
- **Firing requires high CDK/DDK activity** (S phase onward).

Because CDK activity remains elevated continuously from S phase through mitosis (only collapsing after APC/C-driven cyclin destruction at the metaphase-to-anaphase transition and beyond), there is no window in which both licensing and firing conditions are simultaneously met outside of the correct sequence — origins already fired in early S phase cannot be re-licensed later in that same S phase because CDK activity has not yet dropped.

---

### Diagram: Pre-RC Assembly and Firing Cycle (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 380">
<text x="300" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#222">Origin Licensing and Firing Cycle (svg_diagram)</text>
<rect x="30" y="60" width="160" height="50" rx="6" fill="#4a90d9" />
<text x="110" y="90" font-size="13" text-anchor="middle" fill="#fff" font-weight="bold">ORC bound (origin)</text>
<line x1="190" y1="85" x2="250" y2="85" stroke="#333" stroke-width="2" marker-end="url(#arrowRL)" />
<rect x="250" y="60" width="160" height="50" rx="6" fill="#7ac36a" />
<text x="330" y="82" font-size="12" text-anchor="middle" fill="#fff" font-weight="bold">+ Cdc6, Cdt1</text>
<text x="330" y="98" font-size="11" text-anchor="middle" fill="#fff">low CDK (G1)</text>
<line x1="330" y1="110" x2="330" y2="150" stroke="#333" stroke-width="2" marker-end="url(#arrowRL)" />
<rect x="230" y="150" width="200" height="55" rx="6" fill="#e8a33d" />
<text x="330" y="175" font-size="12" text-anchor="middle" fill="#fff" font-weight="bold">MCM2-7 double hexamer</text>
<text x="330" y="192" font-size="11" text-anchor="middle" fill="#fff">"Licensed" origin</text>
<line x1="330" y1="205" x2="330" y2="245" stroke="#333" stroke-width="2" marker-end="url(#arrowRL)" />
<rect x="220" y="245" width="220" height="55" rx="6" fill="#c94f4f" />
<text x="330" y="268" font-size="12" text-anchor="middle" fill="#fff" font-weight="bold">CDK2 + DDK phosphorylation</text>
<text x="330" y="285" font-size="11" text-anchor="middle" fill="#fff">+Cdc45, GINS to CMG</text>
<line x1="330" y1="300" x2="330" y2="335" stroke="#333" stroke-width="2" marker-end="url(#arrowRL)" />
<rect x="230" y="335" width="200" height="40" rx="6" fill="#8b5fbf" />
<text x="330" y="360" font-size="12" text-anchor="middle" fill="#fff" font-weight="bold">Active Replication Fork</text>
<rect x="450" y="150" width="130" height="55" rx="6" fill="#999" />
<text x="515" y="172" font-size="12" text-anchor="middle" fill="#fff" font-weight="bold">Geminin</text>
<text x="515" y="189" font-size="11" text-anchor="middle" fill="#fff">blocks Cdt1</text>
<line x1="450" y1="177" x2="430" y2="177" stroke="#333" stroke-width="2" stroke-dasharray="4,3" marker-end="url(#arrowRL)" />
</svg>

---

### Diagram: Licensing/Firing Control Logic

```mermaid
flowchart TD
    M[Late Mitosis: CDK activity low] --> ORC[ORC remains bound to origin]
    ORC --> Cdc6[Cdc6 recruited]
    Cdc6 --> Cdt1[Cdt1 delivers MCM2-7]
    Cdt1 --> PreRC[Pre-RC formed: origin licensed]

    PreRC --> G1[G1 Phase: origins licensed, CDK still low]
    G1 --> Rise[CDK2/Cyclin E rises, DDK active]
    Rise --> Fire[Origins fire: CMG helicase active]
    Fire --> Fork[Replication forks proceed]

    Fire -.-> Block1[CDK phosphorylates ORC and Cdc6]
    Fire -.-> Block2[Geminin sequesters Cdt1]
    Fire -.-> Block3[SCF and CRL4-Cdt2 degrade Cdt1]
    Block1 --> NoRelicense[Re-licensing blocked through S, G2, M]
    Block2 --> NoRelicense
    Block3 --> NoRelicense

    NoRelicense --> APC[APC/C degrades cyclins at mitotic exit]
    APC --> M
```

---

### Clinical / Applied Relevance

- Mutations or dysregulation in licensing factors (e.g., Cdt1 overexpression, geminin loss) are associated with re-replication and genomic instability implicated in tumorigenesis [Unverified: specific mechanistic links to particular cancers should be confirmed against current primary literature].
- Meier-Gorlin syndrome, a form of primordial dwarfism, has been linked to hypomorphic mutations in pre-RC components including ORC1, ORC4, ORC6, CDT1, and CDC6 [Unverified: confirm current genetic association data against recent clinical genetics sources].

---

**Next Steps**

- The CMG Helicase and Replisome Assembly
- Dormant Origins and Replication Stress Response
- Ubiquitin Ligases in Cell Cycle Control (SCF vs. CRL4-Cdt2 vs. APC/C)
- DNA Replication Fork Structure and Okazaki Fragment Processing
- Re-replication and Genomic Instability in Cancer