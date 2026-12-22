## Cholesterol Biosynthesis


### Introduction and Biological Significance

Cholesterol ($\text{C}_{27}\text{H}_{46}\text{O}$, molecular weight about 386.7 g/mol) is a 27-carbon sterol made of a rigid four-ring steroid nucleus (rings A, B, C, D), a 3β-hydroxyl group, a Δ5 double bond, and a branched eight-carbon side chain at C17. Animal cells either synthesize it de novo through the **mevalonate pathway** or import it as lipoprotein cholesterol.

Cholesterol serves several roles:

- **Membrane structure:** It orders and condenses phospholipid acyl chains, modulates fluidity and permeability, and helps organize lipid microdomains. The plasma membrane is cholesterol-rich (roughly 20 to 40 mol% of lipids, approximate), whereas the endoplasmic reticulum (ER) holds only a few mol%.
- **Precursor role:** It is the precursor of bile acids, steroid hormones (glucocorticoids, mineralocorticoids, sex steroids), and vitamin D (via 7-dehydrocholesterol).
- **Signaling:** Hedgehog proteins are covalently modified by cholesterol, and cholesterol regulates Smoothened activity. Oxysterols act as ligands of liver X receptors (LXRs) and Insig.
- **Lipoprotein transport:** Cholesteryl esters and free cholesterol are core components of chylomicrons, VLDL, LDL, and HDL.

The same pathway produces **non-sterol isoprenoids**: farnesyl and geranylgeranyl groups for protein prenylation, dolichol for N-glycosylation, the ubiquinone (coenzyme Q) side chain, and the farnesyl group of heme a. This is why pathway regulation and pharmacology (statins) have effects beyond cholesterol itself.

**Key Points**

- All 27 carbons derive from **acetyl-CoA**. It takes 18 acetyl-CoA to make one cholesterol, with 9 carbons lost as CO₂ or formate along the way.
- The pathway has four stages: (1) acetyl-CoA → mevalonate, (2) mevalonate → activated five-carbon isoprene units, (3) condensation of six isoprene units → squalene (C30), (4) cyclization of squalene → lanosterol, then about 19 steps to cholesterol.
- **HMG-CoA reductase (HMGCR)** is the principal rate-controlling enzyme and the target of statins.
- Regulation is multivalent: SREBP-2 transcription, sterol-accelerated degradation of HMGCR, AMPK phosphorylation, and cholesterol-accelerated degradation of squalene monooxygenase.
- The pathway demands large amounts of ATP and NADPH and requires molecular oxygen at several steps.

[Statements describe typical mammalian (human or rodent) biology unless stated; enzyme names, localization details, and quantitative values vary by species, tissue, and physiological state.]

---

### Pathway Architecture

#### Four-Stage Overview

| Stage | Conversion | Carbon count | Key enzymes |
| --- | --- | --- | --- |
| 1 | Acetyl-CoA → mevalonate | C2 → C6 | Thiolase (ACAT2), HMG-CoA synthase 1 (HMGCS1), **HMGCR** |
| 2 | Mevalonate → IPP/DMAPP | C6 → C5 | Mevalonate kinase (MVK), phosphomevalonate kinase (PMVK), mevalonate diphosphate decarboxylase (MVD), IPP isomerase (IDI1) |
| 3 | IPP + DMAPP → FPP → squalene | C5 → C15 → C30 | Farnesyl diphosphate synthase (FDPS), squalene synthase (FDFT1) |
| 4 | Squalene → lanosterol → cholesterol | C30 → C27 | Squalene monooxygenase (SQLE), lanosterol synthase (LSS), CYP51A1, DHCR7, DHCR24, and others |

```mermaid
flowchart TD
    A1["2 Acetyl-CoA"] -->|"Thiolase, ACAT2"| A2["Acetoacetyl-CoA"]
    A2 -->|"HMGCS1, plus Acetyl-CoA"| A3["HMG-CoA"]
    A3 -->|"HMGCR, 2 NADPH, rate-controlling"| A4["Mevalonate, C6"]
    A4 -->|"MVK, ATP"| B1["Mevalonate 5-phosphate"]
    B1 -->|"PMVK, ATP"| B2["Mevalonate 5-diphosphate"]
    B2 -->|"MVD, ATP, CO2 lost"| B3["IPP, C5"]
    B3 <-->|"IDI1"| B4["DMAPP, C5"]
    B4 -->|"FDPS, plus IPP"| C1["GPP, C10"]
    C1 -->|"FDPS, plus IPP"| C2["FPP, C15"]
    C2 -->|"Squalene synthase, NADPH, 2 FPP"| C3["Squalene, C30"]
    C3 -->|"SQLE, O2, NADPH"| D1["2,3-Oxidosqualene"]
    D1 -->|"Lanosterol synthase"| D2["Lanosterol, C30"]
    D2 -->|"About 19 steps, loss of 3 carbons"| D3["Cholesterol, C27"]
    C2 --> E1["Farnesylated proteins, heme a, ubiquinone, dolichol"]
    B3 --> E2["Geranylgeranyl PP, protein prenylation"]
```

#### Carbon Bookkeeping

$$18\ \text{acetyl-CoA}\ (36\ \text{C}) \rightarrow 6\ \text{mevalonate} \rightarrow 6\ \text{C}_5\ \text{units}\ (30\ \text{C}) + 6\ \text{CO}_2 \rightarrow \text{squalene}\ (\text{C}_{30})$$



$$\text{Lanosterol}\ (\text{C}_{30}) \rightarrow \text{cholesterol}\ (\text{C}_{27}) + \text{HCOOH}\ (\text{C14 methyl}) + 2\,\text{CO}_2\ (\text{two C4 methyls})$$



---

### Stage 1: Acetyl-CoA to Mevalonate

#### Supply of Cytosolic Acetyl-CoA

Acetyl-CoA is generated in mitochondria (from pyruvate dehydrogenase and fatty acid β-oxidation) and cannot cross the inner mitochondrial membrane. Two main routes supply the cytosol:

- **Citrate shuttle:** Mitochondrial citrate is exported by the citrate carrier (SLC25A1) and cleaved by **ATP-citrate lyase (ACLY)**: $\text{citrate} + \text{ATP} + \text{CoA} \rightarrow \text{acetyl-CoA} + \text{oxaloacetate} + \text{ADP} + \text{P}_i$.
- **Acetate activation:** Acetyl-CoA synthetase 2 (ACSS2) converts acetate to acetyl-CoA, which matters under hypoxia or nutrient stress in some cells.

**NADPH** is needed in large amounts and comes from the oxidative pentose phosphate pathway (glucose-6-phosphate dehydrogenase and 6-phosphogluconate dehydrogenase), cytosolic malic enzyme, and isocitrate dehydrogenase 1 (IDH1).

#### Enzymatic Steps

| Step | Enzyme | Reaction | Notes |
| --- | --- | --- | --- |
| 1 | **Acetoacetyl-CoA thiolase** (ACAT2, cytosolic; ACAT1 is mitochondrial) | 2 Acetyl-CoA ⇌ acetoacetyl-CoA + CoA | Thermodynamically unfavorable; pulled forward by the next step |
| 2 | **HMG-CoA synthase 1** (HMGCS1) | Acetoacetyl-CoA + acetyl-CoA + H₂O → HMG-CoA + CoA | Cytosolic isoform, a SREBP-2 target |
| 3 | **HMG-CoA reductase** (HMGCR) | HMG-CoA + 2 NADPH + 2 H⁺ → (R)-mevalonate + 2 NADP⁺ + CoA | Rate-controlling, irreversible, ER membrane |

$$\text{HMG-CoA} + 2\,\text{NADPH} + 2\,\text{H}^+ \xrightarrow{\text{HMGCR}} (R)\text{-mevalonate} + 2\,\text{NADP}^+ + \text{CoA-SH}$$

**Compartmentation of HMG-CoA:** The cytosolic HMG-CoA pool, made by HMGCS1, feeds mevalonate and sterol synthesis. The mitochondrial pool, made by the isoform HMGCS2 in liver, is cleaved by HMG-CoA lyase to acetoacetate for **ketogenesis**. Two isozymes with different compartments keep the two fates separate.

#### Structure and Mechanism of HMGCR

- Human HMGCR is an integral ER membrane glycoprotein of about 888 residues. The N-terminal membrane domain has eight transmembrane helices; helices 2 to 6 form the **sterol-sensing domain** that binds Insig. The C-terminal catalytic domain (about 50 kDa) is cytosolic and assembles into tetramers.
- The reaction proceeds in two successive reductions, each using one NADPH. HMG-CoA is reduced to mevaldyl-CoA (a hemithioacetal), which releases CoA to give mevaldehyde. Mevaldehyde is then reduced to mevalonate. Catalysis involves active-site residues such as a glutamate, aspartate, lysine, and histidine acting as general acid or base.
- Eukaryotic and some bacterial enzymes are **class I** HMGCR. Many bacteria carry **class II** HMGCR and have different cofactor preferences, which is exploited for antibacterial drug discovery [mainly experimental].

---

### Stage 2: Mevalonate to Isoprenoid Units

Three sequential ATP-dependent steps convert mevalonate to **isopentenyl diphosphate (IPP)**.

| Step | Enzyme | Reaction |
| --- | --- | --- |
| 4 | **Mevalonate kinase** (MVK) | Mevalonate + ATP → mevalonate 5-phosphate + ADP |
| 5 | **Phosphomevalonate kinase** (PMVK) | Mevalonate 5-phosphate + ATP → mevalonate 5-diphosphate + ADP |
| 6 | **Mevalonate diphosphate decarboxylase** (MVD) | Mevalonate 5-diphosphate + ATP → IPP + CO₂ + ADP + P_i |
| 7 | **IPP isomerase** (IDI1) | IPP ⇌ dimethylallyl diphosphate (DMAPP) |

$$\text{Mevalonate} + 3\,\text{ATP} \rightarrow \text{IPP} + \text{CO}_2 + 3\,\text{ADP} + \text{P}_i$$

- Step 6 is a decarboxylation coupled to ATP-driven phosphorylation of the 3-hydroxyl, which makes the leaving group good enough to eliminate CO₂ and water in an overall anti elimination.
- IDI1 interconverts the two five-carbon building blocks, producing the electrophilic **DMAPP** (the allylic starter unit) from the nucleophilic **IPP** (the chain-extending unit). IDI1 is a SREBP target.
- Subcellular localization of MVK, PMVK, and MVD has been reported in peroxisomes in some studies, in cytosol in others [the extent of peroxisomal involvement is debated].

**Alternative isoprenoid route:** Bacteria, algae, and plant plastids use the **MEP (non-mevalonate, DXP) pathway**, which starts from pyruvate and glyceraldehyde 3-phosphate and also produces IPP and DMAPP. Animals and fungi use only the mevalonate pathway; this difference underlies selective targeting of the MEP pathway as an antimicrobial strategy [largely investigational].

---

### Stage 3: Squalene Synthesis

#### Prenyl Chain Elongation

Prenyltransferase (head-to-tail) condensations extend the chain by one IPP unit per cycle, releasing pyrophosphate:

$$\text{DMAPP} + \text{IPP} \rightarrow \text{GPP}\ (\text{C}_{10}) + \text{PP}_i$$



$$\text{GPP} + \text{IPP} \rightarrow \text{FPP}\ (\text{C}_{15}) + \text{PP}_i$$

Both reactions are catalyzed by **farnesyl diphosphate synthase (FDPS)** through an ionization-condensation-elimination mechanism, with divalent metal ions (Mg²⁺) bound by DDXXD motifs. FDPS is the target of **nitrogen-containing bisphosphonates** (alendronate, zoledronate), which block protein prenylation in osteoclasts.

#### Squalene Synthase (FDFT1)

Squalene synthase is an ER membrane enzyme that performs a head-to-head (1′-1) coupling of two FPP molecules in two stages:

1. Two FPP molecules combine to form **presqualene diphosphate (PSPP)**, a cyclopropylcarbinyl intermediate, releasing PP_i.
2. PSPP rearranges and is reduced by NADPH to give the linear C30 triterpene **squalene**.

$$2\ \text{FPP} + \text{NADPH} + \text{H}^+ \rightarrow \text{squalene} + 2\,\text{PP}_i + \text{NADP}^+$$

#### Branch-Point Role of FPP

FPP is the last common intermediate shared with the non-sterol branches:

| Product | Enzyme / route | Function |
| --- | --- | --- |
| Farnesylated proteins | Farnesyltransferase (FTase) | Membrane anchoring of Ras, nuclear lamins |
| GGPP → geranylgeranylated proteins | GGPPS, GGTase I/II | Rho, Rac, Rab GTPases |
| Dolichol phosphate | cis-Prenyltransferase (DHDDS/NUS1) | N-linked glycosylation |
| Ubiquinone (CoQ10) side chain | Polyprenyl diphosphate synthase (PDSS1/2) | Electron transport, antioxidant |
| Heme a farnesyl | Heme O synthase (COX10) | Cytochrome c oxidase |
| Squalene | Squalene synthase | Sterol branch |

Squalene synthase is a branch-point commitment to sterols. Its inhibition (e.g., by zaragozic acids; lapaquistat reached clinical development but was discontinued) lowers sterol synthesis while preserving non-sterol isoprenoids.

---

### Stage 4: Squalene to Cholesterol

#### Squalene Epoxidation

**Squalene monooxygenase (SQLE; squalene epoxidase)** is an FAD-dependent ER enzyme that works with NADPH-cytochrome P450 reductase and O₂:

$$\text{Squalene} + \text{O}_2 + \text{NADPH} + \text{H}^+ \rightarrow (S)\text{-2,3-oxidosqualene} + \text{NADP}^+ + \text{H}_2\text{O}$$

It is a second flux-controlling point in the pathway, and its stability is regulated by cholesterol (see Regulation). Fungal SQLE is inhibited by **terbinafine** and related allylamines.

#### Lanosterol Cyclization

**Lanosterol synthase (LSS)**, an oxidosqualene cyclase, folds 2,3-oxidosqualene into a chair-boat-chair-boat conformation. Epoxide protonation initiates a concerted cascade of ring closures to a protosteryl cation, followed by a series of 1,2-hydride and 1,2-methyl shifts and loss of a proton from C9 to give **lanosterol**, a tetracyclic C30 sterol. This single enzyme creates four rings and seven stereocenters. Plants instead use cycloartenol synthase to make **cycloartenol**, the precursor of phytosterols.

#### Conversion of Lanosterol to Cholesterol

Lanosterol has three extra methyl groups (one at C14, two at C4) and a Δ8 double bond and Δ24 double bond. Conversion to cholesterol requires about 19 enzymatic steps catalyzed by ER-localized enzymes.

| Transformation | Enzyme (gene) | Cofactors | Comment |
| --- | --- | --- | --- |
| C14α-demethylation (three sequential oxidations; the methyl leaves as formate) | **CYP51A1** (lanosterol 14α-demethylase) | NADPH, O₂, cytochrome P450 reductase | Product FF-MAS; fungal CYP51 is the azole antifungal target |
| Δ14 reduction | **LBR** (lamin B receptor, with sterol reductase activity) and **TM7SF2** | NADPH | Gives T-MAS |
| C4-demethylation (twice): methyl oxidation | **SC4MOL** (C4 methyl sterol oxidase) | NADPH, O₂ | Methyl → carboxylic acid |
| C4-demethylation: oxidative decarboxylation | **NSDHL** (sterol-4α-carboxylate 3-dehydrogenase) | NAD⁺ | Releases CO₂, forms 3-keto sterol |
| C3 keto reduction | **HSD17B7** (3-keto-steroid reductase) | NADPH | Restores 3β-hydroxyl |
| Δ8 → Δ7 isomerization | **EBP** (emopamil-binding protein) | none | Moves the double bond |
| Δ5 desaturation | **SC5D** (lathosterol oxidase) | O₂, NAD(P)H, cytochrome b5 | Forms Δ5,7 sterol |
| Δ7 reduction | **DHCR7** (7-dehydrocholesterol reductase) | NADPH | Final step of Kandutsch-Russell route |
| Δ24 reduction | **DHCR24** (3β-hydroxysterol Δ24-reductase) | NADPH | Final step of Bloch route; can act at multiple earlier steps |

#### Two Routes to Cholesterol

The routes differ in **when the Δ24 double bond in the side chain is reduced** by DHCR24.

| Route | Δ24 reduction | Last intermediate | Terminal enzyme |
| --- | --- | --- | --- |
| **Bloch** | At the end | Desmosterol | DHCR24 |
| **Kandutsch-Russell** | At the start (on lanosterol) | 7-Dehydrocholesterol (7-DHC) | DHCR7 |
| **Modified Kandutsch-Russell** (reported in many tissues) | After a variable number of Bloch steps (e.g., at zymosterol) | 7-DHC | DHCR7 |

Tissues differ in the dominant route; the modified Kandutsch-Russell route has been reported to predominate in several mouse tissues, whereas desmosterol is a prominent end intermediate in others (e.g., developing brain, some cell types) [relative fluxes vary by tissue and condition].

```mermaid
flowchart TD
    L["Lanosterol"] -->|"CYP51A1"| F["FF-MAS"]
    F -->|"LBR or TM7SF2"| T["T-MAS"]
    T -->|"SC4MOL, NSDHL, HSD17B7"| Z["Zymosterol"]
    Z -->|"EBP"| Z2["Cholesta-7,24-dienol"]
    Z2 -->|"SC5D"| Z3["7-Dehydrodesmosterol"]
    Z3 -->|"DHCR7"| D["Desmosterol"]
    D -->|"DHCR24"| C["Cholesterol"]
    L -->|"DHCR24"| DL["24,25-Dihydrolanosterol"]
    DL -->|"CYP51A1 and following steps"| LS["Lathosterol"]
    Z -->|"DHCR24, modified route"| ZN["Zymostenol"]
    ZN -->|"EBP"| LS
    LS -->|"SC5D"| DHC["7-Dehydrocholesterol"]
    DHC -->|"DHCR7"| C
    DHC -->|"UV-B in skin"| VD["Previtamin D3 then vitamin D3"]
```

**Intermediate nomenclature:**

- **Zymosterol** = cholesta-8,24-dien-3β-ol
- **Desmosterol** = cholesta-5,24-dien-3β-ol
- **Lathosterol** = cholest-7-en-3β-ol (serum lathosterol is a marker of whole-body synthesis)
- **7-DHC** = cholesta-5,7-dien-3β-ol

---

### Energetics and Stoichiometry

| Segment | Cost |
| --- | --- |
| Acetyl-CoA supply (ACLY) | 1 ATP per acetyl-CoA exported as citrate |
| Mevalonate formation (HMGCR) | 2 NADPH per mevalonate, so 12 NADPH per cholesterol |
| Mevalonate → IPP | 3 ATP per mevalonate, so 18 ATP per cholesterol |
| Squalene synthase | 1 NADPH per squalene |
| Squalene monooxygenase | 1 NADPH + 1 O₂ per squalene |
| Lanosterol → cholesterol | Multiple NADPH-dependent oxygenations and reductions, plus NAD⁺-dependent steps |

Simplified textbook accounting often states about 18 ATP and about 16 NADPH from mevalonate-derived steps onward, whereas a full step-by-step tally of every reductase and monooxygenase gives a higher NADPH number (in the mid-20s) [counts vary by source and convention; the exact value depends on how cofactor-linked cytochrome b5 and oxygenase steps are counted]. The robust conclusion is that cholesterol synthesis is one of the most reducing-power-intensive biosynthetic pathways in the cell.

**Overall carbon fate:**

$$18\ \text{acetyl-CoA} \rightarrow \text{cholesterol}\ (\text{C}_{27}) + 6\ \text{CO}_2\ (\text{MVD}) + 2\,\text{CO}_2\ (\text{C4}) + \text{HCOOH}\ (\text{C14}) + \text{CoA}\ \text{(recycled)}$$



---

### Regulation

Brown and Goldstein described cholesterol synthesis as being under **multivalent feedback regulation**: several control mechanisms act together, each responding to sterols or non-sterol isoprenoids.

#### Transcriptional Control: The SREBP-2 / SCAP / Insig System

**Refresher:** Sterol regulatory element-binding proteins (SREBPs) are membrane-bound transcription factors synthesized as ER precursors. SREBP-2 preferentially activates cholesterol genes, SREBP-1c fatty acid and triglyceride genes, and SREBP-1a both.

**Components:**

- **SREBP-2:** An ER precursor of about 1,140 residues with two transmembrane segments. The N-terminal domain is a basic helix-loop-helix leucine zipper (bHLH-Zip) transcription factor; the C-terminal regulatory domain binds SCAP.
- **SCAP (SREBP cleavage-activating protein):** Eight transmembrane helices, with a sterol-sensing domain (helices 2 to 6) and a cytosolic WD40 domain that binds SREBP.
- **Insig-1 and Insig-2:** ER retention proteins that bind SCAP (when cholesterol is high) or HMGCR (in the presence of certain sterols).
- **S1P and S2P:** Golgi site-1 and site-2 proteases that release the transcription factor.
- **COPII machinery** (Sar1, Sec23/24): Packages SCAP-SREBP into ER exit vesicles when SCAP is free of Insig.

**Mechanism:**

1. When ER cholesterol is above a threshold (about 5 mol% of ER lipids; the response is switch-like), cholesterol binds SCAP, which then binds Insig and is retained in the ER. SREBP-2 stays inactive.
2. When ER cholesterol falls, SCAP releases Insig and exposes its COPII-binding signal. The SCAP-SREBP-2 complex travels to the Golgi.
3. S1P cleaves SREBP-2 in the luminal loop, then S2P cleaves within the first transmembrane segment.
4. The released **nSREBP-2** enters the nucleus and binds **sterol regulatory elements (SREs)**, with the consensus core around 5′-TCACNCCAC-3′, typically with cofactors (Sp1, NF-Y, CBP).
5. Target genes include *HMGCR*, *HMGCS1*, *MVK*, *MVD*, *FDPS*, *IDI1*, *FDFT1*, *SQLE*, *LSS*, *DHCR7*, *DHCR24*, *LDLR*, *PCSK9*, and *INSIG1*, so cholesterol synthesis and uptake are induced together.

The *SREBF2* gene hosts the microRNA **miR-33a**, which represses the cholesterol exporter ABCA1, coordinating synthesis with efflux.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 540" width="760" height="540" role="img" aria-label="SREBP-2 sterol sensing pathway">
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">SREBP-2 Sterol Sensing Pathway (svg_diagram)</text>

<text x="190" y="62" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">High ER cholesterol</text>

<rect x="30" y="80" width="320" height="64" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="190" y="106" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">ER membrane</text>

<text x="190" y="128" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Cholesterol-SCAP-SREBP-2 bound to Insig</text>

<text x="190" y="176" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Cholesterol binds SCAP, SCAP binds Insig</text>

<text x="190" y="198" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">COPII cannot capture the complex</text>

<text x="190" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">SREBP-2 is retained in the ER</text>

<text x="190" y="256" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">HMGCR also binds Insig (sterol-triggered)</text>

<text x="190" y="278" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Ubiquitination, p97 extraction, proteasome</text>

<text x="190" y="314" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">Result: SRE genes off, HMGCR degraded</text>

<text x="570" y="62" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Low ER cholesterol</text>

<rect x="410" y="80" width="320" height="52" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="570" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">ER: SCAP-SREBP-2 released from Insig</text>

<text x="570" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">COPII packaging</text>

<line x1="570" y1="132" x2="570" y2="172" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />

<text x="582" y="156" font-family="sans-serif" font-size="11" fill="currentColor">vesicle transport</text>

<rect x="410" y="174" width="320" height="52" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="570" y="196" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Golgi: S1P then S2P cleavage</text>

<text x="570" y="214" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">releases nSREBP-2 (bHLH-Zip)</text>

<line x1="570" y1="226" x2="570" y2="266" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />

<text x="582" y="250" font-family="sans-serif" font-size="11" fill="currentColor">nuclear import</text>

<rect x="410" y="268" width="320" height="52" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="570" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Nucleus: nSREBP-2 binds SRE</text>

<text x="570" y="308" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">in target gene promoters</text>

<line x1="570" y1="320" x2="570" y2="360" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />

<rect x="410" y="362" width="320" height="64" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="570" y="384" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Transcription of HMGCR, HMGCS1, FDPS,</text>

<text x="570" y="402" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">SQLE, LDLR, PCSK9, INSIG1</text>

<text x="570" y="418" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Synthesis and LDL uptake increase</text>

<line x1="570" y1="426" x2="570" y2="466" stroke="currentColor" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#arr)" />
<text x="570" y="490" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Rising ER cholesterol returns the system</text>
<text x="570" y="508" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">to the retained state (negative feedback)</text>
</svg>

#### Post-Translational Control of HMGCR

| Mechanism | Description |
| --- | --- |
| **Sterol-accelerated ER-associated degradation (ERAD)** | Sterols (notably lanosterol and 24,25-dihydrolanosterol, and oxysterols such as 25-hydroxycholesterol) induce HMGCR binding to Insig. Insig recruits the ubiquitin ligases **gp78** (with UBE2G2, AUP1) or **TRC8**. Ubiquitinated HMGCR is extracted from the membrane by the p97/VCP ATPase and degraded by the proteasome. Reported half-life shifts from many hours (sterol-depleted) to about an hour or less (sterol-replete) [approximate]. |
| **Non-sterol isoprenoid signaling** | Geranylgeranyl-derived signals (e.g., geranylgeraniol) enhance HMGCR degradation, linking the enzyme to the downstream non-sterol products. |
| **Phosphorylation** | **AMP-activated protein kinase (AMPK)** phosphorylates human HMGCR at Ser872 (Ser871 in rodents), reducing activity when cellular energy is low. |
| **Hormonal modulation** | Insulin promotes HMGCR dephosphorylation and activity and increases SREBP expression; glucagon acts in the opposite direction through cAMP signaling [net effect on flux varies by tissue]. |

#### Regulation of Other Enzymes

- **Squalene monooxygenase (SQLE):** When cholesterol is abundant, a regulatory N-terminal domain of SQLE binds cholesterol and the protein is ubiquitinated by the E3 ligase **MARCH6** and degraded. When cholesterol is low, SQLE is stabilized. This provides a second post-translational feedback point after HMGCR.
- **Other pathway genes:** Most are SREBP-2 targets, so they change in a coordinated fashion with HMGCR.
- **Circadian rhythm:** Hepatic cholesterol synthesis in rodents peaks during the active/feeding phase, with enzyme levels following feeding rhythms [timing differs in humans].

**Example: Cellular Response to Statin Treatment**

1. A statin competitively blocks HMGCR, lowering mevalonate and downstream sterols.
2. ER cholesterol falls, SCAP releases Insig, and SREBP-2 is processed.
3. nSREBP-2 raises transcription of *HMGCR* and *LDLR*, so the cell makes more HMGCR protein (partial compensation) and more LDL receptors.
4. Increased LDLR at the hepatocyte surface clears more LDL from plasma. This is the principal mechanism by which statins lower plasma LDL-cholesterol.
5. Because HMGCR protein also rises, the dose-response curve flattens: doubling a statin dose typically adds only about 6% additional LDL-C lowering (the "rule of 6", approximate).

---

### Tissue and Whole-Body Context

| Aspect | Typical values / description (approximate) |
| --- | --- |
| Whole-body pool | Roughly 100 to 150 g in an adult human |
| De novo synthesis | About 0.7 to 1 g per day (about 10 mg/kg/day), with large inter-individual variation |
| Dietary intake | About 0.2 to 0.5 g per day in typical Western diets |
| Intestinal absorption | About 50% on average (range of about 20 to 80%); mediated by **NPC1L1** and counteracted by ABCG5/ABCG8 efflux |
| Conversion to bile acids | About 0.4 to 0.6 g per day; rate-limiting enzyme **CYP7A1** in the classic pathway |
| Major synthesizing tissues | Liver, intestine, adrenal cortex, gonads, skin; most other nucleated cells can synthesize |
| Brain | Contains a large fraction of body cholesterol, essentially all synthesized locally (blood-brain barrier excludes lipoproteins); astrocytes supply neurons via ApoE-containing particles; excess is exported as **24S-hydroxycholesterol** (CYP46A1) |

**Fates of newly synthesized cholesterol:**

- **Membranes:** Delivered from the ER to the plasma membrane by non-vesicular transport (sterol transfer proteins).
- **Esterification:** ACAT/SOAT enzymes store cholesterol as cholesteryl esters in lipid droplets; LCAT esterifies cholesterol on HDL.
- **Secretion:** Packaged with triglyceride and apolipoprotein B into VLDL by the liver.
- **Conversion:** Bile acids, steroid hormones (StAR-mediated mitochondrial import is rate-limiting in steroidogenic cells), and oxysterols.
- **Reverse cholesterol transport:** Efflux via ABCA1/ABCG1 to HDL, regulated by LXR.

---

### Disorders Linked to the Pathway

#### Inborn Errors of Cholesterol Synthesis

| Disorder | Gene | Biochemical findings | Notable features |
| --- | --- | --- | --- |
| **Mevalonate kinase deficiency** (mevalonic aciduria; hyper-IgD syndrome) | *MVK* | Elevated mevalonic acid in urine (severe form); reduced isoprenoids | Recurrent fever, inflammation (milder form); severe neurodevelopmental disease (severe form) |
| **Smith-Lemli-Opitz syndrome** | *DHCR7* | High 7-DHC (and 8-DHC), low cholesterol | Growth failure, microcephaly, intellectual disability, 2-3 toe syndactyly, craniofacial and genital anomalies; cholesterol supplementation is a common treatment |
| **Desmosterolosis** | *DHCR24* | High desmosterol | Congenital anomalies, developmental delay |
| **Lathosterolosis** | *SC5D* | High lathosterol | Congenital malformations, liver disease |
| **CHILD syndrome** | *NSDHL* (X-linked) | Accumulated C4-methyl sterols | Unilateral skin and limb defects |
| **Conradi-Hünermann-Happle syndrome (CDPX2)** | *EBP* (X-linked) | Accumulated 8(9)-cholestenol and 8-dehydrocholesterol | Chondrodysplasia punctata, skin and eye findings |
| **Greenberg dysplasia** | *LBR* | Accumulated cholesta-8,14-dienol | Severe skeletal dysplasia |

These syndromes illustrate that pathway intermediates and cholesterol itself matter for development, partly through Hedgehog signaling [mechanistic contributions of toxic sterol intermediates versus cholesterol deficiency vary by disorder].

#### Disorders of Cholesterol Homeostasis

| Disorder | Gene(s) | Mechanism |
| --- | --- | --- |
| Familial hypercholesterolemia | *LDLR*, *APOB*, *PCSK9* (gain of function) | Reduced LDL clearance |
| Sitosterolemia | *ABCG5*, *ABCG8* | Excess absorption of plant sterols |
| Cerebrotendinous xanthomatosis | *CYP27A1* | Defective bile acid synthesis, accumulation of cholestanol |
| Niemann-Pick type C | *NPC1*, *NPC2* | Lysosomal cholesterol export defect |

---

### Pharmacology

#### Statins

Statins (lovastatin, simvastatin, pravastatin, fluvastatin, atorvastatin, rosuvastatin, pitavastatin) contain a **3,5-dihydroxy acid** moiety that mimics the HMG portion of HMG-CoA and binds the substrate site of HMGCR.

- **Inhibition type:** Competitive with respect to HMG-CoA; reported K_i values are in the sub-nanomolar to low-nanomolar range, while the K_m for HMG-CoA is in the micromolar range [values vary by statin and assay].
- **Prodrugs:** Lovastatin and simvastatin are administered as inactive lactones hydrolyzed to the active hydroxy acid.
- **Hepatic selectivity:** Hydrophilic statins (pravastatin, rosuvastatin) rely on OATP1B1 uptake into hepatocytes; lipophilic statins diffuse more readily into other tissues.
- **Metabolism:** Simvastatin, lovastatin, and atorvastatin are CYP3A4 substrates, so interactions with CYP3A4 inhibitors raise exposure.
- **Clinical effect:** LDL-C reduction of roughly 30 to 55% depending on agent and dose [approximate]; reduced cardiovascular event risk in primary and secondary prevention.
- **Adverse effects:** Muscle symptoms (myalgia, rarely rhabdomyolysis), modest increases in liver enzymes, small increase in new-onset diabetes risk. A proposed contribution of reduced ubiquinone (CoQ10) or reduced prenylation to myopathy remains debated.

For a competitive inhibitor, the Michaelis-Menten rate is:

$$v = \frac{V_{max}[S]}{K_m\left(1+\frac{[I]}{K_i}\right)+[S]}$$

**Worked illustration:** At $[S]=K_m$ and $[I]/K_i=10$, the relative activity is $v/v_0 = \frac{2}{2+10} \approx 0.17$, meaning about 83% inhibition. The simple model is an approximation, because statins are tight-binding inhibitors and the in vivo enzyme level changes through SREBP-2 feedback.

#### Other Agents Acting on the Pathway or Its Control

| Agent | Target | Comment |
| --- | --- | --- |
| **Bempedoic acid** | ATP-citrate lyase | Prodrug activated mainly in liver by very-long-chain acyl-CoA synthetase 1; lowers LDL-C with less muscle exposure |
| Nitrogen-containing bisphosphonates | FDPS | Osteoporosis and bone metastasis; block prenylation in osteoclasts |
| Zaragozic acids, lapaquistat | Squalene synthase | Experimental or discontinued as lipid-lowering drugs |
| Terbinafine | Fungal squalene monooxygenase | Antifungal |
| Azoles (fluconazole, itraconazole) | Fungal CYP51 | Antifungal; block ergosterol synthesis |
| Triparanol (withdrawn), AY-9944 | DHCR24, DHCR7 | Research tools or historical drugs; used to model sterol-synthesis defects |
| Ezetimibe | NPC1L1 | Reduces absorption, not synthesis, but acts on the same homeostatic system |
| PCSK9 inhibitors | PCSK9 | Increase LDLR recycling; complement statins |

---

### Experimental Approaches

| Technique | Application |
| --- | --- |
| ¹⁴C-acetate or ³H-water incorporation | Measuring sterol synthesis rates in cells and tissues |
| Deuterium oxide (D₂O) labeling with GC-MS | Measuring cholesterol synthesis in vivo in humans and animals |
| HMGCR activity assay (¹⁴C-HMG-CoA → ¹⁴C-mevalonolactone) | Enzyme activity; inhibitor screening |
| GC-MS or LC-MS/MS sterol profiling | Quantifying lanosterol, zymosterol, desmosterol, lathosterol, 7-DHC |
| Serum biomarkers | **Lathosterol:cholesterol ratio** (synthesis); plant sterols such as campesterol and sitosterol (absorption); **7α-hydroxy-4-cholesten-3-one** (bile acid synthesis rate) |
| Sterol depletion protocols | Lipoprotein-deficient serum plus a statin, or methyl-β-cyclodextrin extraction, to activate SREBP-2 |
| SRE-luciferase reporter assays and immunoblotting of precursor vs nuclear SREBP-2 | Monitoring SREBP-2 activation |
| Mevalonate or geranylgeraniol rescue | Distinguishing sterol-dependent from non-sterol isoprenoid effects of statins |
| CRISPR knockout of *INSIG*, *SCAP*, *HMGCR*, *DHCR7* | Pathway dependency and sterol-sensing studies |

---

### Worked Problems

**Problem 1: How many acetyl-CoA molecules are required to synthesize one cholesterol molecule?**

Six mevalonate molecules are needed (one per C5 unit in squalene), and each mevalonate comes from three acetyl-CoA. Therefore $6 \times 3 = 18$ acetyl-CoA.

**Problem 2: How many ATP are consumed in the mevalonate-to-IPP phosphorylations for one cholesterol?**

Three ATP per mevalonate × 6 mevalonate = 18 ATP (excluding ATP for acetyl-CoA supply via ACLY and ATP for other steps).

**Problem 3: Why does a statin lower plasma LDL-C even though the liver compensates by making more HMGCR?**

Statin-induced sterol depletion activates SREBP-2, which increases both HMGCR and LDLR expression. The extra LDL receptors take up more circulating LDL, so plasma LDL-C falls even though intracellular synthesis partly recovers. The simultaneous HMGCR upregulation explains why higher doses give diminishing additional benefit.

**Problem 4: Cells treated with a statin stop proliferating. Adding mevalonate restores growth, but adding cholesterol alone does not. What does this indicate?**

The growth defect depends on non-sterol isoprenoid products (e.g., farnesyl or geranylgeranyl groups for prenylation), not just on cholesterol supply. Testing geranylgeraniol or farnesol in place of mevalonate can narrow down which isoprenoid branch is responsible.

**Problem 5: Predict the sterol profile in a patient with DHCR7 deficiency.**

DHCR7 performs the final Δ7 reduction, so its substrates (7-DHC and its isomer 8-DHC) accumulate while cholesterol is low to low-normal. The serum 7-DHC:cholesterol ratio is elevated, consistent with Smith-Lemli-Opitz syndrome. Dietary cholesterol supplementation is used to supply the missing product.

**Problem 6: How does high intracellular cholesterol shut off both new SREBP-2 activation and existing HMGCR?**

Cholesterol binds SCAP and keeps the SCAP-SREBP-2 complex bound to Insig in the ER, preventing transcriptional activation. Sterol intermediates such as lanosterol and oxysterols promote HMGCR binding to Insig and gp78/TRC8-mediated ubiquitination and degradation. A third effect is destabilization of SQLE via MARCH6.

---

### Conclusion

Cholesterol biosynthesis is a four-stage, ER-centered pathway that converts 18 acetyl-CoA molecules into a C27 sterol through mevalonate, isoprenoid units, squalene, and lanosterol, consuming substantial ATP and NADPH. HMG-CoA reductase is the principal control point, regulated by SREBP-2-driven transcription, Insig-dependent proteasomal degradation, and AMPK phosphorylation, with SQLE providing an additional cholesterol-sensitive checkpoint. Because the same pathway makes non-sterol isoprenoids, its regulation and pharmacology affect prenylation, glycosylation, and electron transport as well as membrane and lipoprotein cholesterol. Statins, bempedoic acid, and related agents exploit this regulation, and inherited defects in the late steps show how essential cholesterol and its intermediates are for development.

---

### Related Topics

- Lipoprotein metabolism (chylomicrons, VLDL, LDL, HDL) and reverse cholesterol transport
- Bile acid synthesis and enterohepatic circulation
- Steroid hormone biosynthesis and steroidogenesis
- Fatty acid synthesis and SREBP-1c regulation
- Protein prenylation and small GTPase signaling
- Ubiquinone and dolichol biosynthesis
- Pentose phosphate pathway and NADPH supply
- Hedgehog signaling and cholesterol modification
- Lipid-lowering pharmacology (statins, ezetimibe, PCSK9 inhibitors, bempedoic acid)
- Sterol biosynthesis in fungi (ergosterol) and plants (phytosterols)