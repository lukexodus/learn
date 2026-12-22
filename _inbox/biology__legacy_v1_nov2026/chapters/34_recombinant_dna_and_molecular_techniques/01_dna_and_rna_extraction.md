## DNA and RNA Extraction


### Overview and Goals

**Nucleic acid extraction** is the set of procedures that release DNA or RNA from cells or tissues and separate it from proteins, lipids, polysaccharides, salts, and other macromolecules. It is the first step in almost every molecular biology workflow, including PCR, cloning, sequencing, qPCR, RT-qPCR, microarrays, and genotyping.

Every extraction method balances five goals:

1. **Yield:** recovering as much of the target nucleic acid as possible.
2. **Purity:** removing contaminants that inhibit enzymes (proteins, phenol, guanidine salts, ethanol, polysaccharides, humic acids, heme, heparin).
3. **Integrity:** preserving fragment length (essential for long-read sequencing) and preventing enzymatic or chemical degradation (essential for RNA).
4. **Representativeness:** lysing all cell types in a mixed sample equally, which matters for microbiomes and metagenomes.
5. **Throughput and safety:** manual, spin-column, or automated formats, and reduced exposure to hazardous reagents.

The universal sequence of steps is:

1. Collect and stabilize the sample.
2. Disrupt cells and nuclei (lysis).
3. Inactivate nucleases.
4. Separate nucleic acids from other components (purification).
5. Concentrate and recover (precipitation or elution).
6. Quantify and assess quality.
7. Store.

```mermaid
flowchart LR
    A["Sample collection"] --> B["Stabilization: freeze, RNAlater, Shield, PAXgene"]
    B --> C["Lysis: chemical, enzymatic, mechanical"]
    C --> D["Nuclease inactivation: chaotropes, EDTA, SDS, proteinase K"]
    D --> E["Purification: organic, silica, beads, anion exchange"]
    E --> F["Concentration: precipitation or elution"]
    F --> G["Quality control: A260 ratios, fluorometry, gel, RIN, DIN"]
    G --> H["Storage: 4 C, minus 20 C, minus 80 C"]
```

### Chemical Properties That Drive Extraction Design

| Property | DNA | RNA |
| --- | --- | --- |
| Sugar | 2′-deoxyribose | Ribose (reactive 2′-OH) |
| Typical form | Double-stranded, very long (kb to Mb) | Mostly single-stranded, shorter, structured |
| Chemical stability | Stable at neutral to alkaline pH; acid depurinates slowly | Hydrolyzed by alkali and divalent cations through 2′-OH attack on the phosphodiester backbone |
| Main enzymatic threat | DNases (generally require Mg²⁺ or Ca²⁺, so EDTA inhibits them) | RNases (ubiquitous, secreted by skin and bacteria, often heat-stable, no cofactor required) |
| Mechanical fragility | High molecular weight (HMW) DNA shears under pipetting, vortexing, and freeze–thaw | Short enough to resist shear, but cleaved by RNases |
| Relative abundance in cells | Fixed genome copy number | Total RNA is roughly 80% rRNA, about 15% tRNA, and about 1–5% mRNA (approximate) |

Two consequences follow:

- **RNA work requires immediate, irreversible inhibition of RNases.** Strong chaotropes such as guanidinium thiocyanate (GTC) or guanidinium hydrochloride denature RNases on contact. EDTA alone is insufficient.
- **DNA work tolerates mild lysis and enzymatic digestion.** Proteinase K and SDS are standard, and EDTA is a sufficient defense against most DNases.

### Pre-Analytical Handling: Collection, Stabilization, and Storage

Sample handling before lysis often determines quality more than the extraction chemistry does.

| Strategy | Mechanism | Notes |
| --- | --- | --- |
| **Flash freezing** (liquid nitrogen) then −80 °C | Halts enzymatic activity | Do not thaw before lysis. Pulverize frozen tissue and add lysis buffer directly to the frozen powder. |
| **RNAlater** or similar salt-based stabilizers | High-salt solution (ammonium sulfate-based) permeates tissue and precipitates and inactivates RNases | Tissue pieces should be small (about 0.5 cm in one dimension). Samples remain extractable after storage at 4 °C or −20 °C for periods defined by the manufacturer. |
| **DNA/RNA Shield**, **PAXgene**, **Streck tubes** | Lysis-compatible stabilization at collection | Common for blood, stool, saliva, swabs, and field sampling. Ambient transport is possible for defined periods. |
| **Ethanol (95–100%)** | Dehydrates tissue and inactivates nucleases | Cheap and effective for DNA (insects, plants, tissue). Less reliable for RNA. |
| **Silica gel desiccation** | Rapid drying of plant leaves | Widely used for field plant sampling for DNA. |
| **FFPE** (formalin-fixed paraffin-embedded) | Formaldehyde crosslinks nucleic acids to proteins | Yields fragmented and chemically modified nucleic acids. See the sample-type table. |
| **EDTA anticoagulant tubes** (blood) | Chelates Ca²⁺ and Mg²⁺ | Preferred for DNA. **Heparin** inhibits PCR and reverse transcriptase, so avoid it or remove it explicitly. |

General rules:

- Minimize time between collection and stabilization.
- Avoid repeated freeze–thaw cycles, which fragment HMW DNA and increase RNA degradation.
- Record sample type, storage time, and storage conditions as metadata. They strongly predict RNA integrity.

### Cell Lysis and Disruption

Lysis methods are chosen according to cell wall and tissue structure, and are often combined.

#### Chemical Lysis

| Reagent | Function |
| --- | --- |
| **Ionic detergents (SDS, sarkosyl)** | Solubilize membranes and denature proteins |
| **Non-ionic detergents (Triton X-100, NP-40, Tween 20)** | Gentler solubilization. Used to lyse plasma membranes while keeping nuclei intact (nuclei isolation). |
| **CTAB** (cetyltrimethylammonium bromide) | Cationic detergent used for plants and polysaccharide-rich samples |
| **Chaotropic salts** (guanidinium thiocyanate, guanidinium HCl, urea) | Disrupt hydrogen bonding and hydrophobic interactions, denature proteins including nucleases, and enable silica binding |
| **Alkali (NaOH) with SDS** | Alkaline lysis for plasmid DNA from bacteria |
| **Reducing agents (β-mercaptoethanol, DTT, TCEP)** | Break disulfide bonds, which helps inactivate RNases (disulfide-rich) and aids lysis of keratinized and tough samples |
| **Chelators (EDTA)** | Inhibit Mg²⁺-dependent DNases |
| **PVP / PVPP** | Bind polyphenols in plant extracts, preventing oxidation and co-precipitation |

#### Enzymatic Lysis

| Enzyme | Target |
| --- | --- |
| **Proteinase K** | Broad-spectrum serine protease. Digests nucleases and histones and works in the presence of SDS and EDTA. Typical working concentration is about 100–200 µg/mL at 50–60 °C. |
| **Lysozyme** | Cleaves peptidoglycan in Gram-positive bacteria and, with EDTA, helps lyse Gram-negative bacteria |
| **Lysostaphin / mutanolysin** | Specific cell wall enzymes (*Staphylococcus*; Gram-positive organisms such as *Lactobacillus* and *Streptococcus*) |
| **Lyticase / zymolyase** | Digest yeast cell wall glucans to produce spheroplasts |
| **Cellulase / pectinase / macerozyme** | Plant cell wall digestion (protoplast preparation) |
| **RNase A** | Digests RNA in DNA preparations |
| **DNase I** | Digests DNA in RNA preparations |

#### Mechanical Disruption

| Method | Typical use | Considerations |
| --- | --- | --- |
| **Mortar and pestle under liquid nitrogen** | Plant and animal tissue | Gold standard for brittle frozen tissue. Prevents thawing. |
| **Bead beating** (zirconia/silica/glass beads) | Bacteria, yeast, spores, soil, fungi, tough tissue | Very effective for robust cells but shears DNA. Unsuitable for HMW DNA. Bead size and duration influence bias in mixed communities. |
| **Rotor–stator homogenization** | Soft tissues (liver, spleen), cell pellets | Keep samples cold. Heat generated can degrade RNA. |
| **Dounce / Potter-Elvehjem homogenizer** | Gentle disruption, nuclei isolation | Good for preserving nuclei and HMW DNA |
| **Sonication** | Bacteria, small volumes | Shears DNA. Heating can degrade RNA. |
| **Needle/syringe passage** | Cell lysates | Reduces viscosity from genomic DNA in RNA/protein work, but shears DNA |
| **French press / high-pressure homogenization** | Large bacterial/yeast cultures | Efficient. Requires dedicated equipment. |
| **Freeze–thaw cycles** | Supplementary | Mild. Can contribute to degradation. |

[Inference] Because different cell types lyse at different efficiencies, bead-beating intensity can shift the apparent composition of mixed microbial communities. Include mock-community controls when quantitative comparisons matter.

### Inhibiting Nucleases and Maintaining an RNase-Free Environment

For RNA extraction:

- Wear gloves and change them frequently. Skin and saliva are major RNase sources.
- Use certified RNase-free plastics, filter tips, and dedicated reagents and pipettes.
- Treat surfaces and equipment with commercial RNase decontaminants or 0.1 M NaOH/1 mM EDTA, followed by RNase-free water rinses.
- Bake glassware at high temperature (for example ≥180 °C for several hours, following local protocol).
- **DEPC (diethyl pyrocarbonate)** at about 0.1% (v/v) inactivates RNases in water and some solutions after incubation, and must then be destroyed by autoclaving. DEPC reacts with primary amines, so it cannot be used to treat Tris buffers. Many labs use commercially certified nuclease-free water instead.
- Add **RNase inhibitor proteins** (for example, recombinant RNasin-type inhibitors) to downstream enzymatic reactions. They are not substitutes for chaotropic lysis.
- Keep samples on ice during non-denaturing steps. Work quickly. Never leave RNA in non-denaturing buffer at room temperature for long periods.

For DNA extraction:

- Include EDTA (typically 1–25 mM) in lysis and storage buffers.
- Proteinase K digestion removes DNases and histones.
- Use sterile, nuclease-free consumables when working with low-input or ancient DNA.

### Purification Chemistries

#### Organic Extraction (Phenol–Chloroform)

**Principle:** Phenol denatures proteins, and chloroform enhances phase separation and removes lipids and residual phenol. Isoamyl alcohol reduces foaming. After centrifugation, denatured proteins collect at the interface or in the organic phase, and nucleic acids remain in the aqueous phase.

**Critical variable: pH.**

- **Phenol buffered at pH ~8.0 (Tris-saturated):** both DNA and RNA partition into the aqueous phase. Used for DNA.
- **Acidic phenol (pH ~4.3–4.7) with chaotropic reagent:** under acidic conditions DNA is retained at the interphase or organic phase, while RNA remains in the aqueous phase. This is the basis of RNA-selective extraction.

Standard mixture: phenol:chloroform:isoamyl alcohol, 25:24:1.

#### Single-Step Acid Guanidinium Thiocyanate–Phenol–Chloroform (AGPC) Extraction

Introduced by Chomczynski and Sacchi in 1987, and commercialized as TRIzol, TRI Reagent, QIAzol, and related products. The monophasic lysis solution contains guanidinium thiocyanate and phenol. After adding chloroform and centrifuging, three phases form:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" role="img">
<title>(svg_diagram) Phase separation after acid phenol-chloroform extraction</title>
<text x="360" y="30" text-anchor="middle" font-size="16" font-family="sans-serif" fill="currentColor">(svg_diagram) Phase separation after acid phenol-chloroform extraction</text>
<rect x="120" y="90" width="100" height="140" fill="#a9d1f0" clip-path="url(#tubeClip)" />
<rect x="120" y="230" width="100" height="20" fill="#dcdcdc" clip-path="url(#tubeClip)" />
<rect x="120" y="250" width="100" height="135" fill="#f0b3a8" clip-path="url(#tubeClip)" />
<path d="M120 70 L120 330 Q120 380 170 380 Q220 380 220 330 L220 70" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="220" y1="160" x2="260" y2="160" stroke="currentColor" stroke-width="1.5" />
<text x="270" y="150" font-size="13" font-family="sans-serif" fill="currentColor" font-weight="bold">Upper aqueous phase</text>
<text x="270" y="168" font-size="13" font-family="sans-serif" fill="currentColor">Contains RNA (about 60% of reagent volume)</text>
<text x="270" y="186" font-size="13" font-family="sans-serif" fill="currentColor">Recover and precipitate with isopropanol</text>
<line x1="220" y1="240" x2="260" y2="240" stroke="currentColor" stroke-width="1.5" />
<text x="270" y="232" font-size="13" font-family="sans-serif" fill="currentColor" font-weight="bold">Interphase</text>
<text x="270" y="250" font-size="13" font-family="sans-serif" fill="currentColor">Genomic DNA and denatured protein</text>
<line x1="220" y1="315" x2="260" y2="315" stroke="currentColor" stroke-width="1.5" />
<text x="270" y="305" font-size="13" font-family="sans-serif" fill="currentColor" font-weight="bold">Lower organic phase</text>
<text x="270" y="323" font-size="13" font-family="sans-serif" fill="currentColor">Phenol-chloroform, protein, lipids</text>
<text x="270" y="341" font-size="13" font-family="sans-serif" fill="currentColor">DNA and protein can be recovered if needed</text>
<text x="170" y="405" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Tube after centrifugation</text>
</svg>

#### Ethanol and Isopropanol Precipitation

**Principle:** Nucleic acids carry a negatively charged phosphate backbone. In the presence of monovalent cations that neutralize this charge, and in a solvent of reduced dielectric constant (ethanol or isopropanol), they aggregate and precipitate.

| Component | Typical condition |
| --- | --- |
| Sodium acetate | 0.3 M final, pH 5.2 |
| Ammonium acetate | 2–2.5 M final. Leaves small oligonucleotides and dNTPs in solution. Avoid when the product is used with T4 polynucleotide kinase. |
| Sodium chloride | 0.2 M final. Keeps SDS soluble. |
| Lithium chloride | 2–2.5 M final. Selectively precipitates large RNA while leaving DNA, tRNA, and small RNAs largely soluble. |
| Ethanol | 2–2.5 volumes (final ~70% when diluted) |
| Isopropanol | 0.6–1 volume. Precipitates at room temperature but co-precipitates more salt. |
| Carriers | Glycogen (20 µg/mL), linear polyacrylamide, or tRNA for low-concentration samples |
| Wash | 70–75% ethanol to remove residual salt |

Pellets should be air-dried only briefly. Over-drying makes nucleic acids, especially RNA and HMW DNA, hard to resuspend.

#### Silica-Based Spin Columns

**Principle:** In the presence of high concentrations of chaotropic salts (and, for RNA, ethanol), nucleic acids bind to silica membranes. Chaotropes dehydrate both the silica surface and the nucleic acid and disrupt the water shell that would otherwise prevent adsorption. Proteins and many contaminants flow through. Ethanol-based wash buffers remove salts, and a low-ionic-strength buffer or water elutes the nucleic acids.

Common commercial examples include DNeasy, RNeasy, miRNeasy, Monarch, and Zymo-Spin systems. Specific formulations differ between vendors.

Practical points:

- Binding is sensitive to salt and alcohol concentration, so volumes should not be modified casually.
- Residual ethanol carryover inhibits downstream enzymes. Perform a dry spin before elution.
- Elution with slightly alkaline buffer (about 10 mM Tris-HCl, pH 8.0–8.5) usually improves DNA recovery compared with water of uncertain pH.
- Column capacity is limited. Overloading reduces purity and yield.
- Many columns are poorly suited to very large DNA because shearing occurs during binding and elution.

#### Magnetic Bead Methods

- **Silica-coated magnetic beads** bind nucleic acids under chaotrope/alcohol conditions and are compatible with robotic and high-throughput systems (for example KingFisher- or Maxwell-type platforms).
- **SPRI (Solid Phase Reversible Immobilization) beads** use carboxyl-coated paramagnetic particles in a PEG/NaCl solution. DNA binds in a size-dependent manner determined by the bead:sample ratio, which makes them useful for cleanup and size selection in library preparation. Lower ratios exclude smaller fragments; exact cutoffs depend on the formulation.
- **Advantages:** no centrifugation or vacuum, easy automation, scalable volumes, good for low-input and cell-free DNA.

#### Anion-Exchange Chromatography

Nucleic acids bind through their phosphate backbone to positively charged resins (such as DEAE) at low-to-moderate salt, and are eluted with increasing salt concentrations. RNA, DNA, proteins, and small metabolites elute at different salt concentrations. Used for plasmid midi- and maxi-preps and for endotoxin-reduced DNA for transfection.

#### Cesium Chloride Density Gradient Centrifugation

Historically used for highly pure plasmid DNA with ethidium bromide. Supercoiled plasmid DNA, nicked/linear DNA, RNA, and protein separate by buoyant density. It is slow and hazardous (ethidium bromide, ultracentrifuge), and has largely been replaced by anion-exchange and silica methods.

#### Salting-Out

Proteins are precipitated with high-concentration salt (for example saturated NaCl or ammonium acetate), leaving DNA in the supernatant for alcohol precipitation. This is a low-cost, non-toxic method frequently used for blood and large-scale genomic DNA.

#### Chelex-100 Resin

Chelex is a chelating resin. Boiling a sample with Chelex produces crude single-stranded DNA suitable for PCR. It is fast and cheap (common in forensics and field work), but the DNA is impure and is not suitable for long-term storage or for applications requiring double-stranded, high-purity DNA.

#### CTAB Method (Plants, Fungi, and Polysaccharide-Rich Samples)

CTAB complexes with nucleic acids, polysaccharides, and proteins in a salt-dependent way. At high NaCl concentration (typically ≥1 M), many polysaccharides and proteins are removed by chloroform extraction, while nucleic acids remain in the aqueous phase. Polyphenol contamination is controlled with PVP and β-mercaptoethanol.

#### Comparison of Methods

| Method | Strengths | Limitations | Typical use |
| --- | --- | --- | --- |
| Phenol–chloroform | High yield, handles large amounts, inexpensive | Hazardous, labor-intensive, risk of phenol carryover | Genomic DNA from tissue; reference method |
| AGPC (TRIzol-type) | Strong RNase inactivation, co-isolation of RNA, DNA, and protein | Phenol hazards, carryover of guanidine/phenol possible | Total RNA from cells and tissue |
| Silica spin column | Fast, convenient, consistent purity | Cost per sample, limited capacity, DNA shearing, size bias for small RNA unless adapted | Routine DNA/RNA preparation |
| Magnetic beads | Automation, scalable, low-input friendly | Equipment and reagent costs, bead carryover | High-throughput and clinical labs |
| Anion exchange | High-purity plasmid DNA, low endotoxin options | Cost, time | Plasmid preparations, transfection grade DNA |
| CTAB | Handles polysaccharides and polyphenols | Hazardous reagents, multiple steps | Plants, fungi |
| Salting-out | Non-toxic, cheap | Lower purity than organic extraction in some cases | Blood, large cohort studies |
| Chelex | Very fast | Impure ssDNA | Forensic and field PCR screens |
| CsCl gradient | Very high-purity plasmid | Slow, hazardous | Historical, specialist use |

```mermaid
flowchart TD
    S["Start: sample type and downstream application"] --> Q1{"Target nucleic acid"}
    Q1 -->|"RNA"| R1{"Need intact small RNA or total RNA?"}
    R1 -->|"Total RNA, tissue"| R2["AGPC reagent or silica column with chaotrope"]
    R1 -->|"Small RNA included"| R3["Use small-RNA-compatible kit or AGPC without size-excluding steps"]
    R1 -->|"Low input or single cell"| R4["Magnetic beads or specialized low-input kit with carrier"]
    Q1 -->|"DNA"| D1{"Fragment size requirement"}
    D1 -->|"Standard PCR, short-read"| D2["Silica column or magnetic beads"]
    D1 -->|"HMW for long reads"| D3["Gentle lysis, nuclei isolation, low-shear HMW kit or agarose plugs"]
    D1 -->|"Plasmid"| D4["Alkaline lysis spin column, or anion exchange for large scale"]
    D2 --> E1{"Inhibitor-rich sample?"}
    E1 -->|"Plants"| E2["CTAB with PVP"]
    E1 -->|"Soil or stool"| E3["Bead beating plus inhibitor removal step"]
    E1 -->|"No"| E4["Standard protocol"]
```

### Core Protocols

All protocols below are generic templates. Volumes, times, and speeds vary between reagent lots and manufacturer instructions, so follow validated lab SOPs and kit manuals where applicable.

#### Centrifugation Parameters

Protocols specify relative centrifugal force (RCF), not rpm, because rpm depends on rotor radius:

$$RCF = 1.118 \times 10^{-5} \times r \times (\text{rpm})^2$$

where $r$ is the rotor radius in cm. For a target of $12{,}000 \times g$ and $r = 8.4$ cm:

$$\text{rpm} = \sqrt{\frac{12000}{1.118 \times 10^{-5} \times 8.4}} \approx 11{,}300$$

#### Protocol A: Genomic DNA by Proteinase K and Phenol–Chloroform

**Example**

```text
Reagents
  Lysis buffer: 100 mM Tris-HCl pH 8.0, 5 mM EDTA, 0.2% SDS, 200 mM NaCl
  Proteinase K: 20 mg/mL stock (use ~100-200 ug/mL final)
  RNase A: 10 mg/mL, DNase-free (optional)
  Buffer-saturated phenol:chloroform:isoamyl alcohol (25:24:1), pH ~8.0
  3 M sodium acetate pH 5.2, ice-cold 100% ethanol, 70% ethanol
  TE buffer: 10 mM Tris-HCl pH 8.0, 1 mM EDTA

Steps
  1. Homogenize or mince 10-25 mg tissue (or pellet 1-5 x 10^6 cells).
  2. Add 500 uL lysis buffer + proteinase K. Incubate 55 C, 2 h to overnight with gentle agitation.
  3. (Optional) Add RNase A to 20 ug/mL; incubate 37 C for 30 min.
  4. Add an equal volume of phenol:chloroform:isoamyl alcohol. Mix by gentle inversion
     for 2-5 min (avoid vortexing if long DNA is needed).
  5. Centrifuge 12,000 x g, 5-10 min, room temperature.
  6. Transfer the upper aqueous phase to a fresh tube. Avoid the interphase.
  7. Repeat extraction once if the interphase was heavy. Then extract once with chloroform
     to remove residual phenol.
  8. Add 0.1 volume 3 M sodium acetate (pH 5.2) and 2-2.5 volumes cold ethanol.
     Mix gently; DNA may form a visible precipitate.
  9. Collect DNA by centrifugation (12,000 x g, 15 min, 4 C), or spool with a sealed glass rod.
 10. Wash pellet with 70% ethanol; centrifuge 5 min; remove supernatant.
 11. Air-dry briefly (5-10 min); dissolve in TE or 10 mM Tris pH 8.0.
     Allow several hours at 4 C for HMW DNA to dissolve fully.
```

**Output**

Genomic DNA that is typically high molecular weight (tens of kb or more if handled gently), with A260/A280 near 1.8. Yield depends on tissue.

#### Protocol B: Total RNA by AGPC (TRIzol-Type) Extraction

**Example**

```text
Steps (per 1 mL of AGPC reagent)
  1. Homogenize 50-100 mg tissue (or 5-10 x 10^6 cells) in 1 mL reagent. Incubate 5 min, RT.
  2. Add 0.2 mL chloroform. Shake vigorously for 15 s. Incubate 2-3 min.
  3. Centrifuge 12,000 x g, 15 min, 4 C. Three phases form.
  4. Transfer the colorless upper aqueous phase (about 60% of the reagent volume)
     to a fresh RNase-free tube without touching the interphase.
  5. Add 0.5 mL isopropanol (optionally with 1 uL glycogen for low input).
     Incubate 10 min at RT (or longer at -20 C for dilute samples).
  6. Centrifuge 12,000 x g, 10 min, 4 C. A gel-like pellet forms.
  7. Wash with 1 mL 75% ethanol. Centrifuge 7,500 x g, 5 min, 4 C. Repeat if needed.
  8. Air-dry 5-10 min; do not over-dry.
  9. Dissolve in 20-50 uL RNase-free water; heat at 55-60 C for 10 min to aid dissolution.
 10. Store at -80 C.
```

**Output**

Total RNA with A260/A280 near 2.0. For intact mammalian RNA, the 28S rRNA band is about twice the intensity of the 18S band on a denaturing agarose gel, and RIN is typically at or above 8 for healthy fresh tissue.

Optional recovery of DNA and protein from the interphase and organic phase: add 100% ethanol (about 0.3 mL per mL reagent) to precipitate DNA from the interphase, then isopropanol to precipitate protein from the supernatant. Exact volumes are specified in manufacturer manuals.

#### Protocol C: Silica Spin-Column Purification (Generic)

**Example**

```text
  1. Lyse sample in chaotrope-containing lysis buffer (add beta-mercaptoethanol or DTT to RNA lysis buffers
     if specified). Include proteinase K for DNA from tissue.
  2. Clear the lysate (centrifuge or pass through a homogenizer column) to reduce viscosity and debris.
  3. Add ethanol (or the specified alcohol) to the lysate to promote binding. Mix thoroughly.
  4. Load onto the silica column. Centrifuge ~8,000-11,000 x g, 15-60 s. Discard flow-through.
  5. (RNA) Perform on-column DNase digestion if required, following the manufacturer's instructions.
  6. Wash with the supplied wash buffers (a chaotrope-containing wash, then an ethanol-based wash).
  7. Perform an empty "dry" spin (about 1 min at maximum speed) to remove residual ethanol.
  8. Transfer the column to a clean collection tube. Add 30-100 uL pre-warmed
     elution buffer (10 mM Tris pH 8.0-8.5 for DNA; RNase-free water for RNA) directly to the membrane.
  9. Incubate 1-5 min; centrifuge to elute. A second elution can increase recovery at lower concentration.
```

#### Protocol D: CTAB Extraction from Plant Tissue

**Example**

```text
CTAB buffer (typical): 2% (w/v) CTAB, 100 mM Tris-HCl pH 8.0, 20 mM EDTA, 1.4 M NaCl,
                       1% (w/v) PVP-40; add 0.2% (v/v) beta-mercaptoethanol just before use.

  1. Grind 50-100 mg leaf tissue to a fine powder in liquid nitrogen.
  2. Add 600-1000 uL pre-warmed (65 C) CTAB buffer. Mix thoroughly.
  3. Incubate at 65 C for 30-60 min, inverting occasionally.
  4. Cool to room temperature. Add an equal volume chloroform:isoamyl alcohol (24:1).
     Mix by inversion for 5-10 min.
  5. Centrifuge 12,000 x g, 10 min. Transfer aqueous phase to a new tube.
  6. Add 0.7-1 volume isopropanol (or 2 volumes ethanol). Incubate 30 min at RT or -20 C.
  7. Centrifuge 12,000 x g, 10-15 min; wash pellet with 70% ethanol.
  8. Air-dry and dissolve in TE. Add RNase A (e.g., 10-50 ug/mL) and incubate at 37 C for 30 min.
  9. If the sample is viscous or brown, perform an additional chloroform extraction or column cleanup.
```

#### Protocol E: Plasmid DNA by Alkaline Lysis (Birnboim–Doly)

**Principle:** Strong alkali (NaOH) with SDS lyses bacteria and denatures both chromosomal and plasmid DNA. Neutralization with acidic potassium acetate allows the small, covalently closed plasmid strands to renature quickly. Chromosomal DNA, which is too large to renature properly, precipitates with SDS and proteins (potassium dodecyl sulfate) and is removed by centrifugation.

**Example**

```text
Solution I (resuspension): 50 mM glucose, 25 mM Tris-HCl pH 8.0, 10 mM EDTA (+ RNase A, 100 ug/mL)
Solution II (lysis):       0.2 M NaOH, 1% SDS (prepare fresh)
Solution III (neutralize): 3 M potassium acetate, adjusted with glacial acetic acid (final pH ~5)

  1. Pellet 1.5-5 mL overnight bacterial culture; remove medium.
  2. Resuspend pellet thoroughly in 250 uL Solution I.
  3. Add 250 uL Solution II. Invert gently 4-6 times. Do not vortex. Do not exceed ~5 min.
  4. Add 350 uL Solution III. Invert immediately; a white precipitate forms.
  5. Centrifuge 12,000 x g, 10 min. Transfer clear supernatant to a new tube.
  6. Purify on a silica column (add binding buffer; wash; elute), or precipitate
     with 0.6-0.7 volume isopropanol, wash with 70% ethanol, and dissolve in TE.
```

**Output**

Supercoiled plasmid DNA, typically suitable for restriction digestion, Sanger sequencing, and cloning. Transfection-grade plasmid generally requires an endotoxin-removal step or anion-exchange resin.

#### Protocol F: High-Molecular-Weight DNA for Long-Read Sequencing

HMW DNA (often >50–100 kb, and in specialized workflows into the megabase range) is fragile. General principles:

- **Start with fresh or flash-frozen, high-quality tissue.** Avoid repeated freeze–thaw.
- **Isolate nuclei** (Dounce homogenization in non-ionic detergent buffer) before lysis for tissues with high cytoplasmic contaminants or for organisms with high metabolite content.
- **Use gentle lysis** (proteinase K plus detergent) at moderate temperature. Avoid bead beating and sonication.
- **Handle with wide-bore tips**, minimize pipetting, mix by inversion or slow rotation, and avoid vortexing.
- **Use low-shear purification:** glass-fiber-disk-based or magnetic-disk-based HMW kits, agarose plug lysis and electroelution, or careful ethanol precipitation with spooling.
- **Resuspend slowly:** allow the DNA to dissolve over many hours at 4 °C or at room temperature with gentle rotation. Do not heat aggressively.
- **Optionally remove short fragments** (for example, size-selective bead or precipitation approaches) to enrich long molecules before library preparation.
- **Assess size** with pulsed-field gel electrophoresis or an automated pulsed-field capillary system. Standard agarose gels cannot resolve very large fragments. Check purity by absorbance and quantify by fluorometry. Polysaccharide, phenol, or salt contamination commonly impairs nanopore and single-molecule sequencing performance.

### RNA-Specific Considerations

#### Types of RNA Preparations

| Target | Approach |
| --- | --- |
| **Total RNA** | AGPC reagent, silica columns with chaotrope and ethanol, or magnetic beads |
| **Small RNA (miRNA, siRNA, piRNA)** | Methods that retain RNAs below about 200 nt. Many standard columns discard them unless adapted by adjusting the ethanol concentration in the binding step. AGPC with isopropanol precipitation typically retains small RNAs. |
| **Poly(A)+ RNA (mRNA)** | Oligo(dT) selection (cellulose or magnetic beads). Biased toward polyadenylated transcripts and toward 3′ ends if RNA is degraded. |
| **rRNA-depleted RNA** | Probe hybridization followed by RNase H digestion or bead capture. Retains non-polyadenylated RNAs and works better on degraded or bacterial RNA. |
| **Nuclear or cytoplasmic RNA fractions** | Differential lysis (gentle NP-40 lysis releases cytoplasm; nuclei pelleted) |
| **Ribosome-associated RNA** | Polysome profiling or ribosome footprinting workflows with RNase and cycloheximide-based protocols |
| **Cell-free RNA** | Plasma/serum extraction with carrier and short-fragment-compatible chemistry |

#### Genomic DNA Removal

Residual gDNA is a frequent confounder for RT-qPCR and RNA-seq. Options:

- **On-column DNase I digestion** during silica purification.
- **In-solution DNase treatment** (for example a recombinant DNase), followed by inactivation (EDTA with mild heat, or a removal resin) or a re-purification step.
- **gDNA-eliminating columns** that selectively retain DNA.
- **Primer design** across exon–exon junctions or intron-spanning amplicons for eukaryotic qPCR.
- **No-RT controls** in every RT-qPCR experiment. Amplification in the no-RT control indicates DNA contamination.

Treatment with DNase can slightly reduce RNA recovery and, if DNase is not completely inactivated, can damage later DNA templates.

#### Co-Extraction of DNA and RNA

Sequential or parallel purification from a single sample (for example, AllPrep-type kits or AGPC-based fractionation) is useful when limited material is available and when matched DNA and RNA are needed for integrative analysis, for example in tumor biopsies.

### Sample-Specific Considerations

| Sample type | Key challenges | Recommended adaptations |
| --- | --- | --- |
| **Cultured mammalian cells** | Few; high yield | Lyse directly in plate or pellet in lysis buffer. Scale reagent volume to cell number to avoid overloading. |
| **Whole blood** | Hemoglobin/heme, anticoagulants, abundant RBCs (no nuclei in mammalian RBCs) | Lyse RBCs first (hypotonic or ammonium chloride lysis), pellet leukocytes, then extract. Use EDTA tubes for DNA. Use stabilization tubes for RNA. Remove globin mRNA for blood transcriptomics if required. |
| **Plasma/serum (cell-free DNA)** | Very low concentration, short fragments (a dominant peak near 167 bp is typical of nucleosome-protected cfDNA), contamination from lysed blood cells | Double centrifugation of plasma, EDTA or cell-stabilizing tubes, process quickly, silica membrane or magnetic bead kits optimized for short fragments, carrier-free low-volume elution |
| **FFPE tissue** | Formaldehyde crosslinks, fragmentation, cytosine deamination artifacts | Deparaffinize (xylene, mineral oil, or commercial reagent), extended proteinase K digestion at 56 °C then higher temperature (for example 80 °C) to reverse crosslinks, interpret quality by DV200 rather than RIN, use libraries designed for degraded input |
| **Fatty tissue (brain, adipose)** | Lipid contamination | Extra chloroform step or centrifugation to remove the lipid layer, TRIzol-type reagents |
| **Fibrous or muscle tissue** | Dense proteins, collagen, low cell density | Powder frozen tissue, extend proteinase K digestion, use reagent designed for fibrous tissue |
| **Gram-negative bacteria** | Generally easy to lyse | Detergent, lysozyme and EDTA, or alkaline lysis for plasmid |
| **Gram-positive bacteria and spores** | Thick peptidoglycan, spores | Lysozyme, lysostaphin or mutanolysin, plus bead beating |
| **Mycobacteria** | Waxy mycolic acid envelope | Mechanical disruption, extended enzymatic treatment, appropriate biosafety containment |
| **Yeast and fungi** | Glucan/chitin walls | Zymolyase or lyticase, or bead beating with glass beads |
| **Plants** | Polysaccharides, polyphenols, secondary metabolites, nucleases, cell wall | CTAB, PVP, β-mercaptoethanol, liquid nitrogen grinding. Specialized RNA protocols with LiCl precipitation for polysaccharide-rich species. |
| **Soil, sediment, stool** | Humic acids, bile salts, polysaccharides, mixed community, strong PCR inhibitors | Bead beating, inhibitor-removal steps (for example, flocculation reagents or PVPP), dilution of templates, BSA in PCR. Match lysis intensity to the community. |
| **Insects and small organisms** | Chitin, small mass | Whole-organism homogenization, protocols tuned for low input, carrier if needed |
| **Viruses and viral RNA** | Low copy number, biosafety | Chaotrope inactivation at sample receipt (confirm validated protocols and biosafety level), carrier RNA to improve recovery, internal extraction controls (for example an exogenous RNA phage) |
| **Ancient or degraded DNA** | Extremely short fragments, damage, contamination | Dedicated clean-room facilities, silica binding in high-volume guanidine/isopropanol buffers optimized for short fragments, blanks and authenticity assessment |
| **Single cells and low input** | Stochastic loss, contamination dominates | Direct lysis into reverse transcription or whole-genome amplification buffers, carrier use, minimal transfers |

Typical yields vary widely. As an approximate reference, a diploid human cell contains about 6–7 pg of DNA, so $10^6$ cells hold at most about 6–7 µg of genomic DNA. Total RNA content for cultured mammalian cells is commonly in the range of roughly 10–30 pg per cell, but it depends strongly on cell type and proliferation state.

### Quantification and Quality Assessment

#### UV Absorbance Spectrophotometry

Nucleic acids absorb maximally near 260 nm. Using the Beer–Lambert law, concentration (for a 1 cm path) is:

$$C = A_{260} \times k \times DF$$

where $k$ is the conversion factor and $DF$ is the dilution factor. Conventional factors for $A_{260} = 1.0$ are:

| Analyte | $k$ (ng/µL per absorbance unit) |
| --- | --- |
| Double-stranded DNA | 50 |
| Single-stranded DNA | 33 |
| RNA | 40 |

Purity ratios:

| Ratio | Interpretation (guidelines) |
| --- | --- |
| $A_{260}/A_{280}$ | About 1.8 for pure DNA and about 2.0 for pure RNA. A lower ratio suggests protein or phenol contamination. A higher DNA ratio may indicate RNA contamination. |
| $A_{260}/A_{230}$ | Typically 2.0–2.2 for clean samples. Lower values suggest guanidine salts, phenol, carbohydrates, EDTA, or other organic contaminants. |

Limitations:

- Absorbance does not distinguish DNA from RNA from free nucleotides. Contaminating RNA inflates DNA concentration.
- The $A_{260}/A_{280}$ ratio is pH- and ionic-strength-dependent. Measure in a buffered solution (for example 10 mM Tris-HCl pH 8.0) and blank with the same buffer.
- Absorbance is insensitive below about 2 ng/µL and does not report integrity.
- Particulates and turbidity increase baseline absorbance. Some workflows subtract $A_{320}$.

#### Fluorometric Quantification

Fluorescent dyes specific for dsDNA (for example PicoGreen-type dyes), ssDNA, or RNA, read in a fluorometer, are more sensitive and more selective than absorbance. Fluorometric concentration is generally preferred for library preparation input. The calibration uses standards of the same type of nucleic acid.

#### Molar Conversions

For dsDNA with an average mass of about 660 g/mol per base pair:

$$\text{pmol/µL} = \frac{C\ (\text{ng/µL}) \times 10^{3}}{660 \times L\ (\text{bp})}$$

For example, 1 µg of a 1,000 bp fragment is approximately 1.5 pmol.

#### Integrity Assessment

| Method | Output | Notes |
| --- | --- | --- |
| **Agarose gel electrophoresis** | Visual size distribution | HMW genomic DNA appears as a tight high band with minimal smear. For RNA on denaturing gels, intact eukaryotic total RNA shows sharp 28S and 18S rRNA bands. |
| **RNA Integrity Number (RIN)** | 1 (degraded) to 10 (intact) | Algorithm applied to the electropherogram (Bioanalyzer-type systems). Developed for eukaryotic RNA with clear 18S/28S peaks. Plant tissue with chloroplast rRNA and bacterial RNA need adapted interpretation. |
| **RINe** (TapeStation) | Similar scale | Not numerically identical to RIN from other instruments. |
| **DV200** | Percentage of RNA fragments longer than 200 nucleotides | Used for FFPE and other degraded RNA when RIN is unreliable |
| **DNA Integrity Number (DIN)** | 1–10 | Automated electrophoresis of genomic DNA |
| **Genomic Quality Number (GQN) and pulsed-field methods** | Size distribution of HMW DNA | Required to confirm fragments >50 kb |
| **qPCR-based integrity** | Ratio of long to short amplicons | Useful for FFPE and cfDNA |
| **Inhibition test** | Spike-in control amplification | A delayed Cq for a spiked control indicates inhibitors |

**Example**

A Python utility to compute concentration, total yield, and purity flags from absorbance readings:

```python
from dataclasses import dataclass

K = {"dsDNA": 50.0, "RNA": 40.0, "ssDNA": 33.0}  # ng/uL per A260 unit (1 cm path)

@dataclass
class Reading:
    a230: float
    a260: float
    a280: float
    analyte: str = "dsDNA"
    dilution: float = 1.0
    path_cm: float = 1.0
    a320: float = 0.0   # optional baseline/turbidity correction

def evaluate(r: Reading, volume_ul: float) -> dict:
    a260 = r.a260 - r.a320
    a280 = r.a280 - r.a320
    a230 = r.a230 - r.a320
    conc = (a260 / r.path_cm) * K[r.analyte] * r.dilution   # ng/uL
    r280 = a260 / a280
    r230 = a260 / a230
    lo, hi = (1.9, 2.1) if r.analyte == "RNA" else (1.7, 2.0)
    flags = []
    if not lo <= r280 <= hi:
        flags.append(f"A260/A280={r280:.2f} outside {lo}-{hi}: possible protein/phenol (low) "
                     f"or RNA in DNA prep (high)")
    if r230 < 1.8:
        flags.append(f"A260/A230={r230:.2f} low: possible guanidine, phenol, carbohydrate, or EDTA carryover")
    return {
        "conc_ng_ul": round(conc, 1),
        "yield_ug": round(conc * volume_ul / 1000, 2),
        "A260/A280": round(r280, 2),
        "A260/A230": round(r230, 2),
        "flags": flags,
    }

dna = Reading(a230=0.22, a260=0.50, a280=0.27)
rna = Reading(a230=0.38, a260=0.80, a280=0.40, analyte="RNA", dilution=10.0)
print("DNA:", evaluate(dna, volume_ul=50))
print("RNA:", evaluate(rna, volume_ul=30))
```

**Output**

```text
DNA: {'conc_ng_ul': 25.0, 'yield_ug': 1.25, 'A260/A280': 1.85, 'A260/A230': 2.27, 'flags': []}
RNA: {'conc_ng_ul': 320.0, 'yield_ug': 9.6, 'A260/A280': 2.0, 'A260/A230': 2.11, 'flags': []}
```

The thresholds in the code are conventional guidelines. Fit-for-purpose acceptance criteria should be defined per application and validated empirically.

### Controls, Contamination, and Reproducibility

- **Extraction blank (reagent-only negative control):** processed alongside samples to detect reagent or environmental contamination. Essential for low-biomass work (cfDNA, ancient DNA, low-biomass microbiomes), where reagent-derived contaminants can dominate the signal.
- **Positive controls and mock communities:** known cell or nucleic acid mixtures for assessing lysis bias and recovery.
- **Exogenous spike-ins:** a known quantity of foreign cells, DNA, or RNA added at lysis to estimate recovery efficiency and detect inhibition.
- **No-RT control:** for any RT-qPCR assay, to reveal gDNA carryover.
- **Batch effects:** extraction batch, reagent lot, operator, and bead or kit type can introduce systematic biases. Randomize samples across batches and record metadata.
- **Cross-contamination prevention:** unidirectional workflow (pre- and post-PCR separation), filter tips, aerosol-resistant practices, and routine surface decontamination.
- **Documentation:** record lysis method, input mass, elution volume, QC metrics, and storage conditions, since all of them influence interpretation of downstream results.

### Troubleshooting

| Problem | Likely causes | Possible remedies |
| --- | --- | --- |
| Low yield | Incomplete lysis, overloaded or under-loaded column, tissue degraded before extraction, loss during precipitation, insufficient elution | Extend lysis or use mechanical disruption, scale reagent volume to input, repeat elution, use carrier for low input |
| Degraded RNA (low RIN) | Delayed stabilization, RNase contamination, thawing before lysis, aggressive homogenization heating | Stabilize immediately, keep samples frozen until lysis, use RNase-free technique, homogenize in short bursts on ice |
| Degraded or sheared DNA | Vortexing, bead beating, repeated freeze–thaw, old samples, DNase activity | Gentle handling, wide-bore tips, fresh tissue, EDTA, aliquot samples |
| Low $A_{260}/A_{280}$ | Protein or phenol carryover | Additional proteinase K digestion or chloroform extraction, re-purify by column or beads |
| High DNA $A_{260}/A_{280}$ (>2.0) | RNA contamination | RNase A treatment and cleanup |
| Low $A_{260}/A_{230}$ | Guanidine, phenol, carbohydrates, EDTA, or ethanol carryover | Extra wash steps, dry spin before elution, re-precipitation or bead cleanup |
| DNA contamination in RNA | Incomplete DNase digestion, AGPC phase carryover | On-column or in-solution DNase, careful aqueous phase transfer, leave some aqueous behind |
| PCR/RT inhibition | Humic acids, polyphenols, heme, heparin, residual ethanol or salts | Dilute template, add BSA, use inhibitor-removal column, repurify, avoid heparin |
| Pellet will not dissolve | Over-dried, very high molecular weight, residual salts | Longer incubation at moderate temperature or 4 °C, gentle mixing, wide-bore pipetting |
| Brown or colored extract (plants) | Oxidized polyphenols | Add PVP, β-mercaptoethanol, ascorbic acid or antioxidants, work quickly |
| Viscous lysate | High genomic DNA content | Dilute, reduce input, shear gently for RNA/protein workflows, use DNase for RNA |
| Gel smear below expected band | Nuclease activity or physical shearing | Improve inactivation, reduce mechanical force |
| Inconsistent yield between samples | Variable lysis efficiency or input mass | Standardize homogenization, weigh or count input, use internal standards |

### Storage and Stability

| Material | Recommended storage |
| --- | --- |
| Genomic DNA (working) | TE (10 mM Tris-HCl pH 8.0, 1 mM EDTA) at 4 °C for weeks to months |
| Genomic DNA (long term) | −20 °C or −80 °C in TE, in aliquots. Avoid repeated freeze–thaw, especially for HMW DNA. |
| Plasmid DNA | TE or 10 mM Tris at −20 °C |
| RNA | −80 °C in RNase-free water, or in mildly acidic buffered storage solutions (for example, citrate buffer near pH 6.4). Aliquot to limit freeze–thaw. Alkaline conditions and divalent cations accelerate hydrolysis. |
| RNA in ethanol precipitate | −20 °C or −80 °C as a stable form for transport and long-term storage |
| Lysates in chaotropic buffers | Stable for days to longer, depending on the product and temperature. Follow manufacturer limits. |
| Tissue in stabilizer | See the product's documented temperature/time specifications. |

Unbuffered water can have acidic pH, which over time contributes to DNA depurination, so buffered storage is preferred for DNA archives. EDTA-containing buffers can inhibit enzymes that need Mg²⁺ (including some polymerases and restriction enzymes), so adjust downstream reaction conditions or use low-EDTA TE when necessary.

### Safety and Waste Handling

- **Phenol:** corrosive and toxic, absorbed through skin. Use gloves and a fume hood. Dispose of as hazardous organic waste.
- **Chloroform:** volatile, hepatotoxic, suspected carcinogen. Use only in a fume hood.
- **Guanidinium salts (GTC, GuHCl):** irritants. **Do not mix guanidine-containing waste with bleach or acids**, because hazardous gases can be released. Follow institutional waste guidance.
- **β-Mercaptoethanol:** toxic with strong odor. Use in a fume hood.
- **CTAB, SDS, NaOH:** irritants or corrosive. Wear eye protection.
- **Liquid nitrogen:** cryogenic burns and asphyxiation hazard in poorly ventilated spaces.
- **Pathogens and human samples:** perform extractions under the biosafety level appropriate to the material. Validate that lysis conditions inactivate the agent before handling outside containment, and follow institutional and regulatory requirements for consent, privacy, and data management.

Behavior of extraction chemistries, yields, and quality metrics can vary with reagent lot, instrument, sample matrix, and operator technique. Validate any protocol on the actual sample type and downstream application before using it at scale.

**Key Points**

- Extraction consists of sample stabilization, lysis, nuclease inactivation, purification, concentration, QC, and storage.
- RNA's 2′-OH group and the ubiquity of RNases make rapid denaturing lysis (guanidinium salts) and RNase-free technique essential. DNA is chemically more stable but physically fragile when large.
- The pH of phenol-based extractions determines whether RNA, DNA, or both remain in the aqueous phase. Acidic phenol with a chaotrope selectively retains RNA in the aqueous phase.
- Silica spin columns, magnetic beads, organic extraction, CTAB, salting-out, and anion exchange each suit different sample types and scales.
- Mechanical lysis improves recovery from tough cells but shears DNA and can bias community profiles.
- Spectrophotometric purity ratios, fluorometric quantification, and integrity metrics (RIN, DV200, DIN, GQN, pulsed-field sizing) each report different aspects of quality, and none alone is sufficient.
- Extraction blanks, spike-ins, mock communities, and no-RT controls detect contamination, inhibition, and bias.
- Inhibitor-rich matrices (plants, soil, stool, blood) and degraded materials (FFPE, ancient DNA) require tailored chemistry and quality criteria.

**Conclusion**

DNA and RNA extraction converts a heterogeneous biological sample into a purified nucleic acid preparation suitable for enzymatic and sequencing-based analysis. The right method depends on the target molecule, the sample matrix, the required fragment length and purity, and the intended downstream application. Understanding the underlying chemistry (chaotropic denaturation, pH-dependent phase partitioning, salt-mediated precipitation, silica adsorption, and detergent-based lysis) allows protocols to be selected, adapted, and troubleshot rationally rather than followed mechanically. Rigorous pre-analytical handling, appropriate controls, and fit-for-purpose quality assessment determine whether extraction results are reliable and reproducible.

**Related Topics**

- Reverse transcription and cDNA synthesis
- PCR, qPCR, and RT-qPCR inhibitor effects
- Agarose and polyacrylamide gel electrophoresis
- Pulsed-field gel electrophoresis and long-read library preparation
- Plasmid purification and endotoxin removal
- Library preparation for next-generation sequencing
- RNA-seq: poly(A) selection and rRNA depletion strategies
- Cell-free DNA and liquid biopsy workflows
- Microbiome and metagenome DNA extraction bias
- FFPE nucleic acid recovery and degradation metrics
- Nuclei isolation and single-cell/single-nucleus sample preparation
- Laboratory biosafety and nucleic acid contamination control