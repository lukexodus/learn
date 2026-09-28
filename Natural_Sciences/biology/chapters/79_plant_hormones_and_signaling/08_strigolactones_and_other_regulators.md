## Strigolactones and Other Regulators


### Overview

Strigolactones (SLs) are a class of carotenoid-derived phytohormones that regulate shoot branching, root architecture, secondary growth, and interactions with soil microbes and parasitic plants. Alongside SLs, this section covers several other regulatory signaling molecules that do not fit into the classical five/seven-hormone framework: brassinosteroids (briefly, for cross-talk context), peptide hormones, and small signaling molecules such as nitric oxide (NO) and reactive oxygen species (ROS) acting as hormone-adjacent regulators.

### Strigolactone Biosynthesis

Strigolactones are synthesized from β-carotene through a conserved core pathway localized partly in plastids and partly in the cytosol/endoplasmic reticulum.

**Key Points**

- **D27 (β-carotene isomerase)**: Converts all-trans-β-carotene to 9-cis-β-carotene; an iron-containing plastid protein.
- **CCD7 (carotenoid cleavage dioxygenase 7)**: Cleaves 9-cis-β-carotene to produce 9-cis-β-apo-10′-carotenal.
- **CCD8 (carotenoid cleavage dioxygenase 8)**: Converts the CCD7 product into carlactone (CL), the central mobile intermediate.
- **MAX1 (cytochrome P450, CYP711 family)**: Oxidizes carlactone into carlactonoic acid (CLA) and, in a species-dependent manner, further into canonical strigolactones (e.g., orobanchol, 5-deoxystrigol).
- **LBO (LATERAL BRANCHING OXIDOREDUCTASE)**: Acts downstream of MAX1 in Arabidopsis, converting CLA into a biologically active methyl ester derivative.

Carlactone itself has some signaling activity, but most physiological effects are attributed to downstream oxidized derivatives.

### Strigolactone Perception and Signal Transduction

Unlike auxin or gibberellin, SL perception involves a receptor that also acts catalytically on its ligand — a mechanism sometimes described as "single-turnover" or hydrolysis-coupled signaling.

**Key Points**

- **D14 (DWARF14)**: An α/β-hydrolase fold receptor that binds and hydrolyzes SL. Hydrolysis produces a covalently modified D14 intermediate (CLIM, covalently linked intermediate molecule) that remains bound to the enzyme's catalytic triad.
- **D3/MAX2 (F-box protein)**: Part of an SCF (Skp1–Cullin–F-box) E3 ubiquitin ligase complex. The conformational change in D14 after hydrolysis creates a surface recognized by MAX2.
- **D53/SMXL6,7,8 (SMAX1-LIKE proteins)**: Transcriptional co-repressors. In the absence of SL signaling, D53/SMXL proteins repress branching-related transcription factors. Upon SL perception, D53/SMXL proteins are ubiquitinated by the SCF^MAX2 complex and degraded via the 26S proteasome, de-repressing downstream genes.

$$\text{SL} + \text{D14} \rightarrow \text{D14-CLIM (hydrolyzed, conformationally active)}$$

This is mechanistically distinct from the TIR1-auxin or GID1-GA systems, where the intact hormone remains bound throughout signaling; here the receptor is also the catabolic enzyme.

### Strigolactone Signaling Pathway (Mermaid Diagram)

```mermaid
flowchart TD
    A["Beta-carotene"] --> B["D27: isomerization"]
    B --> C["CCD7: cleavage"]
    C --> D["CCD8: carlactone synthesis"]
    D --> E["MAX1: oxidation to CLA"]
    E --> F["LBO: further oxidation"]
    F --> G["Active Strigolactone"]
    G --> H["D14 receptor: hydrolysis"]
    H --> I["D14-CLIM conformational change"]
    I --> J["SCF-MAX2 complex recruitment"]
    J --> K["Ubiquitination of D53/SMXL6,7,8"]
    K --> L["Proteasomal degradation"]
    L --> M["De-repression of branching-inhibitory genes"]
    M --> N["Suppressed axillary bud outgrowth"]
```

### Physiological Roles of Strigolactones

**Shoot Branching Inhibition**

SLs act as a systemic, root-to-shoot (and locally within the shoot) signal that suppresses axillary bud outgrowth, working alongside auxin in the "second messenger" model of apical dominance. Apical auxin does not travel to axillary buds directly; instead, it upregulates SL biosynthesis genes in the stem, and SL then acts locally at the bud to reinforce dormancy, partly by downregulating the expression of *BRC1* (BRANCHED1), a TCP-family transcription factor that itself suppresses bud outgrowth.

**Root Architecture**

- Inhibit adventitious root formation in some species.
- Promote root hair elongation and primary root growth under certain nutrient conditions.
- Modulate lateral root density.

**Nutrient-Deficiency Responses**

SL biosynthesis and exudation into the rhizosphere are strongly upregulated under phosphate (Pi) starvation and, to a lesser extent, nitrogen deficiency. This serves two purposes:

1. **Internal signaling**: reduces shoot branching to conserve resources under nutrient stress.
2. **External signaling**: recruits beneficial arbuscular mycorrhizal fungi (AMF).

**Arbuscular Mycorrhizal Symbiosis**

Root-exuded SLs are perceived by AMF (e.g., *Rhizophagus irregularis*) as a pre-symbiotic signal, triggering hyphal branching and metabolic activation, which increases the chance of successful root colonization and improves Pi uptake for the plant.

**Parasitic Plant Germination Stimulants**

Strigolactones were originally isolated as germination stimulants for root-parasitic plants of the genera *Striga*, *Orobanche*, and *Phelipanche* (witchweed, broomrape). These parasites have evolved to detect host-exuded SLs as a cue that a host root is nearby, triggering seed germination. This is agronomically significant in cereal and legume production in Sub-Saharan Africa and the Mediterranean basin, motivating research into SL analogs for "suicidal germination" strategies (inducing germination in the absence of a host).

**Secondary Growth**

SLs promote cambium activity and secondary xylem formation in some woody and herbaceous species, interacting with auxin gradients that pattern vascular tissue.

### Example: Interpreting a Branching Phenotype

Given a mutant with:

- Increased shoot branching
- Reduced primary shoot height
- Normal auxin transport and normal auxin response

**Diagnostic reasoning:**

1. Normal auxin response rules out canonical auxin-signaling mutants (e.g., *axr1*).
2. Increased branching despite normal auxin points toward a defect downstream of or parallel to auxin — consistent with SL-pathway disruption.
3. Candidate loci: *MAX1–MAX4* (Arabidopsis), *RMS1–RMS5* (pea), *D10, D17, D27, D3, D14* (rice), *DAD1* (petunia) — orthologous SL biosynthesis/signaling genes across species.
4. A grafting experiment distinguishes biosynthesis mutants from signaling mutants: grafting wild-type rootstock onto a biosynthesis-mutant scion (e.g., *max4*) rescues the branching phenotype, because SL is graft-transmissible. Signaling mutants (e.g., *max2*) are not rescued by wild-type rootstock, since the defect is cell-autonomous in the receptor/signaling machinery.

### Other Regulators: Peptide Hormones

Peptide hormones are small, often post-translationally processed signaling peptides perceived by leucine-rich repeat receptor-like kinases (LRR-RLKs) at the plasma membrane.

| Peptide Family | Representative Members | Receptor(s) | Function |
| --- | --- | --- | --- |
| CLE (CLAVATA3/ESR-related) | CLV3 | CLV1, CLV2/CORYNE | Shoot apical meristem stem-cell homeostasis |
| CLE | CLE41/44, TDIF | PXY/TDR | Vascular cambium proliferation, xylem differentiation |
| RALF (Rapid Alkalinization Factor) | RALF1, RALF23 | FERONIA (FER) | Cell wall integrity sensing, pollen tube reception, immunity |
| Systemin | Systemin (tomato) | SYR1 | Wound response, jasmonate pathway amplification |
| IDA (INFLORESCENCE DEFICIENT IN ABSCISSION) | IDA | HAE/HSL2 | Floral organ abscission |
| PSK (Phytosulfokine) | PSK | PSKR1 | Cell proliferation, stress tolerance modulation |

**CLV3–WUSCHEL Feedback Loop (Key Example)**

CLV3 peptide is secreted from the central zone of the shoot apical meristem, diffuses to the underlying organizing center, and binds CLV1, restricting expression of the homeodomain transcription factor *WUSCHEL (WUS)*. WUS itself non-cell-autonomously promotes *CLV3* expression, forming a negative feedback loop that maintains a stable stem-cell pool size.

$$\text{WUS} \uparrow \Rightarrow \text{CLV3} \uparrow \Rightarrow \text{CLV1 signaling} \uparrow \Rightarrow \text{WUS} \downarrow$$

### Other Regulators: Nitric Oxide (NO)

NO is a gaseous free-radical signaling molecule, not a classical hormone, but functionally integrated into hormone networks.

**Key Points**

- Synthesized via nitrate reductase-dependent pathways and non-enzymatic reduction of nitrite; a dedicated plant NO-synthase analogous to the mammalian enzyme has not been definitively confirmed [Unverified — debated in the literature].
- Modifies protein function via **S-nitrosylation** (addition of NO to cysteine thiols) and **tyrosine nitration**.
- Promotes stomatal closure downstream of ABA signaling by acting on guard cell ion channels.
- Interacts antagonistically and synergistically with auxin depending on tissue: NO can inhibit auxin transport at high concentrations while also being required for auxin-induced lateral/adventitious root formation at lower concentrations.
- Involved in the hypersensitive response during pathogen defense, often alongside ROS.

### Other Regulators: Reactive Oxygen Species (ROS) as Signals

While ROS (superoxide $O_2^-$, hydrogen peroxide $H_2O_2$, hydroxyl radical) are classically framed as damaging byproducts of metabolism, they also function as dose-dependent second messengers.

**Key Points**

- **RBOH (Respiratory Burst Oxidase Homolog)** NADPH oxidases at the plasma membrane generate apoplastic ROS in a regulated manner in response to hormone and stress signals.
- Low, localized ROS bursts propagate the **ROS wave**, a rapid systemic signal (distinct from but interacting with electrical and Ca²⁺ waves) that contributes to systemic acquired acclimation to abiotic stress.
- ROS signaling intersects with ABA in guard cell closure, with jasmonate/salicylic acid in defense, and with auxin in root gravitropism and root hair growth.

### Cross-Talk Summary Table

| Regulator | Primary Domain | Key Cross-Talk Partner | Mechanism |
| --- | --- | --- | --- |
| Strigolactone | Shoot branching, root architecture, symbiosis | Auxin | SL biosynthesis induced by auxin; SL degrades D53/SMXL to derepress *BRC1* |
| CLE peptides | Meristem maintenance | Cytokinin | CLV3–WUS loop intersects with cytokinin-driven meristem activity |
| RALF peptides | Cell wall integrity, immunity | Brassinosteroid, auxin | FER modulates BR and auxin receptor complex stability |
| Nitric oxide | Stomatal closure, defense, rooting | ABA, auxin | S-nitrosylation of signaling proteins; required for auxin-induced rooting |
| ROS | Systemic stress signaling | ABA, JA/SA | RBOH-generated apoplastic ROS propagates the ROS wave |

### Strigolactone vs. Auxin vs. Cytokinin in Branching Control (SVG Diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340">
<text x="360" y="24" font-size="16" font-weight="bold" text-anchor="middle">Bud Outgrowth Regulatory Network (svg_diagram)</text>
<rect x="40" y="60" width="150" height="50" rx="6" fill="none" stroke="black" stroke-width="1.5" />
<text x="115" y="90" font-size="13" text-anchor="middle">Apical Auxin (IAA)</text>
<rect x="290" y="60" width="150" height="50" rx="6" fill="none" stroke="black" stroke-width="1.5" />
<text x="365" y="82" font-size="13" text-anchor="middle">Stem SL Biosynthesis</text>
<text x="365" y="98" font-size="11" text-anchor="middle">(MAX3/MAX4)</text>
<rect x="540" y="60" width="150" height="50" rx="6" fill="none" stroke="black" stroke-width="1.5" />
<text x="615" y="90" font-size="13" text-anchor="middle">Strigolactone (SL)</text>
<line x1="190" y1="85" x2="285" y2="85" stroke="black" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="440" y1="85" x2="535" y2="85" stroke="black" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="540" y="150" width="150" height="50" rx="6" fill="none" stroke="black" stroke-width="1.5" />
<text x="615" y="172" font-size="13" text-anchor="middle">D14 Receptor</text>
<text x="615" y="188" font-size="11" text-anchor="middle">Hydrolysis at Bud</text>
<line x1="615" y1="110" x2="615" y2="145" stroke="black" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="540" y="240" width="150" height="50" rx="6" fill="none" stroke="black" stroke-width="1.5" />
<text x="615" y="262" font-size="13" text-anchor="middle">D53/SMXL Degraded</text>
<text x="615" y="278" font-size="11" text-anchor="middle">BRC1 Expression Up</text>
<line x1="615" y1="200" x2="615" y2="235" stroke="black" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="290" y="240" width="150" height="50" rx="6" fill="none" stroke="black" stroke-width="1.5" />
<text x="365" y="262" font-size="13" text-anchor="middle">Axillary Bud</text>
<text x="365" y="278" font-size="11" text-anchor="middle">Growth Suppressed</text>
<line x1="535" y1="265" x2="445" y2="265" stroke="black" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="40" y="240" width="150" height="50" rx="6" fill="none" stroke="black" stroke-width="1.5" />
<text x="115" y="262" font-size="13" text-anchor="middle">Cytokinin (from root)</text>
<text x="115" y="278" font-size="11" text-anchor="middle">Antagonizes SL</text>
<line x1="190" y1="265" x2="285" y2="265" stroke="black" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#arrow)" />
</svg>

### Agricultural and Biotechnological Applications

- **Synthetic SL analogs** (e.g., GR24) are used experimentally to study SL signaling and are being explored for "suicidal germination" control of *Striga*.
- **SL biosynthesis mutants** (e.g., high-branching *max* mutants) inform breeding for tillering in cereals, where branching architecture affects yield.
- **AMF inoculant compatibility**: understanding SL exudation profiles helps optimize mycorrhizal biofertilizer strategies in low-phosphate soils.
- **CLE peptide engineering**: CLV3-pathway components are studied for modulating meristem size to increase organ number (e.g., grain row number in maize, tomato fruit locule number via *CLV3*/*WUS* ortholog variation, a mechanism relevant to domestication genetics).

**Related Topics**

- Auxin transport and the canalization hypothesis
- Cytokinin biosynthesis and two-component signaling (AHK–AHP–ARR)
- Jasmonate signaling and the COI1–JAZ module
- Root system architecture under phosphate starvation
- Arbuscular mycorrhizal symbiosis signaling (Myc factors, SYM pathway)
- Systemic acquired resistance and the salicylic acid pathway
- Shoot apical meristem stem cell niche maintenance