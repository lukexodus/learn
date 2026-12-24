## Cholesterol Biosynthesis and Regulation

### Overview

Cholesterol is an amphipathic sterol lipid synthesized primarily in the liver, intestine, adrenal cortex, and gonads, with essentially all nucleated mammalian cells retaining some synthetic capacity. It serves as a membrane fluidity modulator, a precursor for steroid hormones, bile acids, and vitamin D, and a component of lipid rafts. Biosynthesis occurs mainly in the cytosol and smooth endoplasmic reticulum (SER), consuming acetyl-CoA, ATP, and NADPH in a pathway of roughly 30 enzymatic steps.

**Key Points**

- Carbon skeleton derives entirely from acetyl-CoA (2-carbon units)
- Rate-limiting enzyme: HMG-CoA reductase (HMGR)
- Pathway is compartmentalized: cytosol → SER
- Heavily regulated at transcriptional, post-translational, and allosteric levels
- Major target of statin drugs

---

### Stage 1: Synthesis of Mevalonate (Cytosol)

**Step 1 — Acetoacetyl-CoA formation**

Two molecules of acetyl-CoA condense via thiolase (acetyl-CoA acetyltransferase):

$$2\ \text{Acetyl-CoA} \rightarrow \text{Acetoacetyl-CoA} + \text{CoA-SH}$$

**Step 2 — HMG-CoA synthesis**

Acetoacetyl-CoA condenses with a third acetyl-CoA via cytosolic HMG-CoA synthase:

$$\text{Acetoacetyl-CoA} + \text{Acetyl-CoA} + H_2O \rightarrow \text{HMG-CoA} + \text{CoA-SH}$$

This produces 3-hydroxy-3-methylglutaryl-CoA (HMG-CoA), a 6-carbon compound. Note: mitochondrial HMG-CoA synthase instead feeds ketogenesis — the cytosolic isoform is dedicated to cholesterol synthesis.

**Step 3 — Committed, rate-limiting step**

HMG-CoA reductase (HMGR), an SER-integral membrane enzyme, catalyzes the two-step reduction of HMG-CoA to mevalonate, consuming 2 NADPH:

$$\text{HMG-CoA} + 2\ NADPH + 2H^+ \rightarrow \text{Mevalonate} + 2\ NADP^+ + CoA\text{-}SH$$

This is irreversible and the primary control point of the entire pathway.

---

### Stage 2: Activation of Mevalonate to Isoprenoid Units

Mevalonate undergoes three sequential phosphorylations/decarboxylation (all cytosolic, ATP-dependent):

1. **Mevalonate kinase** → mevalonate-5-phosphate
2. **Phosphomevalonate kinase** → mevalonate-5-pyrophosphate
3. **Mevalonate-5-pyrophosphate decarboxylase** → isopentenyl pyrophosphate (IPP), with loss of CO₂ and Pi

IPP (a $C_5$ isoprenoid unit) isomerizes via IPP isomerase to its allylic isomer, dimethylallyl pyrophosphate (DMAPP). IPP and DMAPP are the universal 5-carbon building blocks for all isoprenoids (cholesterol, dolichol, ubiquinone, prenylated proteins).

---

### Stage 3: Squalene Formation

- **Head-to-tail condensations**: DMAPP + IPP → geranyl pyrophosphate ($C_{10}$); + another IPP → farnesyl pyrophosphate (FPP, $C_{15}$), catalyzed by prenyltransferase (geranyl transferase)
- **Tail-to-tail condensation**: Two FPP molecules condense reductively (NADPH-dependent) via **squalene synthase** (SER membrane-bound) to form **squalene** ($C_{30}$), a linear triterpene

$$2\ \text{FPP} \rightarrow \text{Squalene} + 2\ PPi$$

FPP is also a branch point: it is diverted for dolichol synthesis, ubiquinone side chains, and protein prenylation (farnesylation of Ras-family GTPases).

---

### Stage 4: Cyclization to Lanosterol and Conversion to Cholesterol

**Squalene epoxidase** (SER, O₂- and NADPH-dependent) converts squalene to squalene-2,3-epoxide.

**Oxidosqualene cyclase (lanosterol synthase)** cyclizes the epoxide into **lanosterol**, the first sterol intermediate, forming the characteristic four fused rings (steroid nucleus).

Conversion of lanosterol to cholesterol requires ~19 additional reactions (removal of three methyl groups, saturation of one double bond, migration of another) via two parallel routes:

- **Bloch pathway** (via desmosterol)
- **Kandutsch-Russell pathway** (via 7-dehydrocholesterol, also the precursor to vitamin D₃ upon UV exposure in skin)

Both converge on cholesterol, the end product.

```mermaid
flowchart TD
    A[Acetyl-CoA x2] --> B[Acetoacetyl-CoA]
    B --> C[HMG-CoA]
    C -->|HMG-CoA reductase - rate-limiting| D[Mevalonate]
    D --> E[Isopentenyl Pyrophosphate - IPP]
    E --> F[Dimethylallyl Pyrophosphate - DMAPP]
    E --> G[Farnesyl Pyrophosphate - FPP]
    F --> G
    G --> H[Squalene]
    H --> I[Squalene Epoxide]
    I --> J[Lanosterol]
    J --> K[Cholesterol]
    G -.branch.-> L[Dolichol, Ubiquinone, Prenylated Proteins]
```

---

### Regulation of HMG-CoA Reductase

Regulation converges on HMGR through four coordinated mechanisms:

**1. Transcriptional control — SREBP pathway**

- Low intracellular cholesterol → SREBP cleavage-activating protein (SCAP) escorts SREBP-2 from ER to Golgi
- Site-1 and Site-2 proteases cleave SREBP-2, releasing the active transcription factor fragment
- SREBP-2 translocates to nucleus, binds sterol regulatory elements (SREs), upregulating HMGR, LDL receptor, and other pathway genes
- High cholesterol retains SCAP-SREBP in ER (via INSIG binding), blocking activation

**2. Translational control**

Oxysterols (e.g., 25-hydroxycholesterol) suppress HMGR mRNA translation.

**3. Post-translational degradation**

Accumulating sterols promote HMGR binding to INSIG, triggering ubiquitination and proteasomal degradation — HMGR has one of the shortest half-lives of any regulated enzyme (~2–4 hours vs. days for most enzymes).

**4. Covalent modification (short-term, allosteric-adjacent)**

- AMP-activated protein kinase (AMPK) phosphorylates and inactivates HMGR during low-energy states (high AMP/ATP)
- Protein phosphatase 2A reactivates it
- Insulin promotes dephosphorylation (activation); glucagon/epinephrine promote phosphorylation (inhibition) — mirroring reciprocal control seen in other lipid pathways

**Example**

$$\text{[Cholesterol]}_{high} \rightarrow \text{INSIG binds SCAP} \rightarrow \text{SREBP-2 retained in ER} \rightarrow \downarrow \text{HMGR transcription} \rightarrow \downarrow \text{Cholesterol synthesis}$$



---

### Whole-Body Cholesterol Homeostasis

Beyond de novo synthesis, cholesterol levels are integrated with:

- **Dietary absorption**: NPC1L1 transporter in enterocytes; ezetimibe blocks this
- **LDL receptor-mediated uptake**: SREBP-2 also upregulates LDLR, increasing plasma LDL clearance when cell cholesterol is low
- **Efflux**: ABCA1/ABCG1 transporters export cholesterol to nascent HDL (reverse cholesterol transport)
- **Excretion**: conversion to bile acids (via 7α-hydroxylase, CYP7A1 — itself feedback-inhibited by bile acids) and biliary cholesterol secretion via ABCG5/G8

[Inference] The relative contribution of hepatic versus intestinal synthesis to total body cholesterol pool varies by species and dietary state, and precise flux distribution is difficult to generalize without patient- or model-specific data.

---

### Pharmacological Relevance

**Statins** (e.g., atorvastatin, simvastatin) are competitive inhibitors of HMG-CoA reductase, structurally mimicking HMG-CoA. Inhibition:

1. Lowers intracellular cholesterol
2. Activates SREBP-2 → upregulates LDL receptors
3. Increases hepatic LDL-C clearance from plasma

This dual effect (reduced synthesis + increased clearance) underlies their clinical efficacy in hypercholesterolemia.

**PCSK9 inhibitors** act downstream, preventing LDL receptor degradation, complementing statin therapy.

Behavioral/clinical response to statins may vary between individuals due to genetic polymorphisms (e.g., SLCO1B1 variants affecting hepatic uptake) and should not be generalized as uniform across all patients.

---

### Structure of Cholesterol (SVG Diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 420 260">
<text x="10" y="20" font-size="14" font-family="sans-serif" fill="#222">Cholesterol Steroid Nucleus (svg_diagram)</text>
<g stroke="#333" stroke-width="2" fill="none">

<polygon points="60,140 90,120 120,140 120,170 90,190 60,170" />

<polygon points="120,140 150,120 180,140 180,170 150,190 120,170" />

<polygon points="180,140 210,120 240,140 240,170 210,190 180,170" />

<polygon points="240,145 270,130 295,150 285,175 250,175" />
</g>

<path d="M295,150 L320,135 L340,145 L360,130 L378,140" stroke="#333" stroke-width="2" fill="none" />

<line x1="60" y1="140" x2="40" y2="128" stroke="#333" stroke-width="2" />
<text x="18" y="126" font-size="12" font-family="sans-serif" fill="#c0392b">OH</text>

<line x1="150" y1="120" x2="120" y2="140" stroke="#333" stroke-width="2" />
<line x1="153" y1="126" x2="126" y2="144" stroke="#333" stroke-width="2" />

<line x1="150" y1="120" x2="150" y2="100" stroke="#333" stroke-width="2" />
<text x="143" y="95" font-size="11" font-family="sans-serif" fill="#222">CH3</text>
<line x1="240" y1="140" x2="240" y2="118" stroke="#333" stroke-width="2" />
<text x="233" y="112" font-size="11" font-family="sans-serif" fill="#222">CH3</text>
<text x="10" y="240" font-size="11" font-family="sans-serif" fill="#555">Rings A-B-C (six-membered), Ring D (five-membered), C3-OH, C5-C6 double bond, C8 isooctyl side chain</text>
</svg>

---

### Common Errors and Clarifications

- HMG-CoA reductase is **not** the same enzyme as mitochondrial HMG-CoA synthase's partner in ketogenesis — the cytosolic and mitochondrial HMG-CoA pools are functionally separate
- Cholesterol synthesis does **not** occur in the mitochondria (only the first two steps forming HMG-CoA have a mitochondrial counterpart used for ketone bodies, not cholesterol)
- Squalene cyclization requires molecular oxygen, making cholesterol biosynthesis strictly aerobic

**Related Topics**

- Bile Acid Synthesis and Enterohepatic Circulation
- Lipoprotein Metabolism (Chylomicrons, VLDL, LDL, HDL)
- Steroid Hormone Biosynthesis (Pregnenolone, Cortisol, Sex Steroids)
- Ketogenesis and Mitochondrial HMG-CoA Pathway
- Statin Pharmacology and Lipid-Lowering Therapeutics
- Vitamin D Synthesis from 7-Dehydrocholesterol
- Protein Prenylation and Isoprenoid Utilization
- SREBP/SCAP/INSIG Regulatory Network in Lipid Metabolism