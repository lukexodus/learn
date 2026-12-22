## Protein Purification and Characterization


### Overview

Most biochemical, structural, and biophysical studies of a protein require it in a form that is sufficiently **pure**, **active**, **homogeneous**, and **stable**. **Protein purification** is the series of steps that separates a target protein from all other cellular components (other proteins, nucleic acids, lipids, carbohydrates, and small molecules). **Protein characterization** is the set of analyses used to establish the purity, identity, quantity, size, structure, modifications, stability, and activity of the purified product.

- **Source material**: native tissue or cells, or (more commonly) recombinant expression in a host such as *E. coli*, yeast, insect cells, or mammalian cells.
- **Purification strategy**: an ordered sequence of separation steps that exploit differences in size, charge, hydrophobicity, binding specificity, and solubility.
- **Quality attributes**: purity, yield, specific activity, monodispersity, conformational integrity, and absence of contaminants (endotoxin, nucleic acids, proteases).

**Key Points**

- No single method gives pure protein; purification is a multi-step process in which each step uses a different physical property (**orthogonal** separation).
- Every step should be tracked with a **purification table** (total protein, total activity, specific activity, yield, and purification fold).
- Characterization is not optional: a band on a gel does not guarantee that the protein is folded, active, or correctly modified.
- Protein stability governs every decision: temperature, pH, ionic strength, reducing agents, protease inhibitors, and avoidance of freeze-thaw damage.
- The required purity depends on the application (enzyme assays, crystallography, therapeutics, and NMR each have different standards).

### General Workflow

```mermaid
flowchart TD
    A["Source: native tissue or recombinant host"] --> B["Cell lysis and homogenization"]
    B --> C["Clarification: centrifugation or filtration"]
    C --> D["Capture: precipitation or affinity or ion exchange chromatography"]
    D --> E["Intermediate purification: ion exchange or hydrophobic interaction"]
    E --> F["Polishing: size-exclusion chromatography"]
    F --> G["Buffer exchange, concentration, and storage"]
    G --> H["Characterization: purity, identity, activity, structure, stability"]
    H --> I{"Meets specification?"}
    I -->|Yes| J["Use in downstream applications"]
    I -->|No| K["Optimize or add steps"]
    K --> D
```

The common three-stage strategy is **Capture, Intermediate purification, Polishing (CIPP)**:

| Stage | Goal | Typical methods |
| --- | --- | --- |
| Capture | Isolate, concentrate, and stabilize the target; remove bulk contaminants | Affinity chromatography, ion exchange, ammonium sulfate precipitation |
| Intermediate purification | Remove most remaining host proteins, nucleic acids, endotoxin | Ion exchange, hydrophobic interaction, hydroxyapatite |
| Polishing | Remove trace contaminants, aggregates, and variants; buffer exchange | Size-exclusion chromatography, high-resolution ion exchange |

### Source Material and Expression Systems

| Host | Advantages | Limitations |
| --- | --- | --- |
| *E. coli* | Fast, cheap, high yield, easy genetics | No eukaryotic PTMs, frequent inclusion bodies, disulfide formation limited in cytoplasm |
| Yeast (*Saccharomyces*, *Pichia*) | Secretion, some glycosylation, high density | Hyperglycosylation, slower than bacteria |
| Insect cells (baculovirus) | Many eukaryotic PTMs, good for large and multi-subunit proteins | More costly and slower |
| Mammalian cells (HEK293, CHO) | Human-like PTMs and folding, secretion | Expensive, lower yield, longer timelines |
| Cell-free systems | Rapid, tolerates toxic proteins, allows labeling | Small scale, cost |
| Native tissue | Native PTMs and complexes | Low abundance, heterogeneity, ethical and supply limits |

Choices that affect purification include expression temperature, induction conditions, codon optimization, fusion partners, and secretion versus intracellular accumulation.

#### Affinity and Solubility Tags

| Tag | Size | Ligand or resin | Elution | Notes |
| --- | --- | --- | --- | --- |
| His-tag (6xHis) | About 0.8 kDa | Immobilized metal (Ni²⁺, Co²⁺) | Imidazole or low pH | Works under denaturing conditions; metal leaching and co-purifying host proteins possible |
| GST | About 26 kDa | Glutathione | Reduced glutathione | Promotes solubility; forms dimers |
| MBP | About 42 kDa | Amylose | Maltose | Strong solubility enhancer |
| Strep-tag II | About 1 kDa | Strep-Tactin | Desthiobiotin | Mild, high specificity |
| FLAG | About 1 kDa | Anti-FLAG antibody | FLAG peptide or low pH | Gentle elution with peptide |
| SUMO | About 11 kDa | Often used with His-tag | SUMO protease | Enhances solubility; protease leaves native N-terminus |
| Avi-tag | 15 residues | Streptavidin after biotinylation | Harsh (very tight binding) | Used for biotinylation |

Tags can be removed with site-specific proteases such as TEV, 3C (PreScission), thrombin, or SUMO protease. Because a tag can affect structure, oligomerization, and activity, the effect should be tested [Inference: effects of tags are protein-dependent and unpredictable in general].

### Cell Lysis and Extract Preparation

#### Lysis Methods

| Method | Mechanism | Typical use |
| --- | --- | --- |
| Sonication | Ultrasonic cavitation | Bacteria, small volumes (heat generation requires cooling) |
| High-pressure homogenization (French press, microfluidizer) | Shear through a narrow orifice | Bacteria, yeast, larger scale |
| Bead beating | Mechanical disruption with glass or ceramic beads | Yeast, tough cells |
| Enzymatic lysis (lysozyme, zymolyase) | Cell wall digestion | Gentle bacterial or yeast lysis |
| Detergent lysis | Membrane solubilization | Mammalian and insect cells |
| Freeze-thaw | Ice crystal damage | Mild, small scale |
| Dounce or Potter-Elvehjem homogenization | Mechanical shearing | Tissues, organelle isolation |

#### Lysis Buffer Components

| Component | Purpose | Typical concentration |
| --- | --- | --- |
| Buffer (Tris, HEPES, phosphate, MES) | Maintain pH, chosen with a pKa within about 1 unit of the target pH | 20–50 mM |
| NaCl or KCl | Ionic strength, reduces nonspecific interactions | 100–500 mM |
| Reducing agent (DTT, β-mercaptoethanol, TCEP) | Prevent unwanted disulfides; TCEP is stable and compatible with metal affinity | 1–5 mM |
| Protease inhibitors (PMSF, AEBSF, cocktails, EDTA) | Prevent proteolysis | Per manufacturer; EDTA is avoided with Ni-NTA |
| Glycerol | Stabilizer | 5–10% (v/v) |
| DNase I, benzonase | Reduce viscosity from nucleic acids | Small amounts, with Mg²⁺ |
| Detergents (for membrane proteins) | Solubilize membranes | Above the critical micelle concentration |
| Cofactors, metal ions | Maintain activity | Protein-specific |

Buffer pH must be chosen with temperature in mind, since some buffers (notably Tris) change pH substantially with temperature (about −0.03 pH units per °C, approximate).

#### Clarification

Centrifugation (for example 20,000–40,000 × g for 20–60 min at 4 °C) removes debris, insoluble aggregates, and inclusion bodies. Filtration (0.22 or 0.45 μm) further protects chromatography columns. Keep samples cold and work quickly to limit proteolysis and denaturation.

### Fractionation by Solubility

#### Ammonium Sulfate Precipitation

Salting out uses high concentrations of a kosmotropic salt that compete for water and promote protein-protein association and precipitation. Different proteins precipitate at different salt concentrations, enabling stepwise fractionation (for example, 0–30% saturation, 30–50%, 50–70%).

- Advantages: inexpensive, scalable, stabilizes many proteins, concentrates the sample.
- Limitations: low resolution, residual salt must be removed by dialysis or desalting, and some proteins are damaged.

#### Other Precipitation and Partitioning Methods

- **Isoelectric precipitation**: solubility is lowest at the isoelectric point (pI), where net charge is zero.
- **Organic solvent precipitation** (cold ethanol, acetone): can denature proteins, so it is used cautiously.
- **Polyethylene glycol (PEG) precipitation**: gentle crowding agent.
- **Trichloroacetic acid (TCA) precipitation**: denaturing, used for analysis rather than activity recovery.
- **Aqueous two-phase partitioning**: PEG and dextran or salt phases.
- **Heat treatment**: useful for thermostable proteins, where host proteins are denatured and removed.

### Chromatography

Column chromatography separates molecules between a **stationary phase** (resin) and a **mobile phase** (buffer). Common column formats are gravity flow, FPLC (fast protein liquid chromatography), and HPLC.

#### Ion-Exchange Chromatography (IEX)

IEX separates proteins by **net surface charge**.

- **Anion exchangers** (positively charged groups, such as quaternary ammonium Q, DEAE) bind negatively charged proteins. They are used at pH values **above** the protein pI.
- **Cation exchangers** (negatively charged groups, such as sulfopropyl SP, carboxymethyl CM) bind positively charged proteins. They are used at pH values **below** the protein pI.
- **Strong exchangers** (Q, SP) are charged over a wide pH range; **weak exchangers** (DEAE, CM) have pH-dependent charge.

Binding occurs at low ionic strength, and elution is carried out by raising the salt concentration (linear or step gradient of NaCl) or by changing pH.

A protein's net charge at a given pH follows from the Henderson-Hasselbalch relationship. For an ionizable group:

$$\text{pH} = \text{p}K_a + \log\frac{[\text{A}^-]}{[\text{HA}]}$$

At pH = pI, the net charge is zero. A rule of thumb is to choose a buffer pH about 0.5–1.0 unit away from the pI. Buffer ions should not carry the same charge as the exchanger (for example, use Tris, a cation, with an anion exchanger).

#### Size-Exclusion Chromatography (SEC, Gel Filtration)

SEC separates by **hydrodynamic radius** (apparent size and shape). Porous beads exclude large molecules (which elute first, in the void volume), while smaller molecules enter the pores and elute later.

$$K_{av} = \frac{V_e - V_0}{V_t - V_0}$$

where $V_e$ is the elution volume, $V_0$ is the void volume, and $V_t$ is the total column volume. For globular proteins, $K_{av}$ is approximately linear with $\log M_r$ for a given resin:

$$K_{av} = a - b\log M_r$$

A calibration with standards of known mass (for example thyroglobulin, ferritin, aldolase, conalbumin, ovalbumin, ribonuclease A) allows estimation of apparent molecular weight. Elongated or disordered proteins elute earlier than globular proteins of the same mass, so SEC gives an apparent mass, not an exact one.

- Resolution is best with small sample volumes (about 0.5–4% of the column volume).
- SEC is gentle and is used as a polishing step, for buffer exchange, and for assessing oligomeric state and aggregation.
- Flow rate is limited, and samples become diluted.

#### Affinity Chromatography

Affinity chromatography exploits specific, reversible biological interactions and can often achieve very high purification in a single step.

| Type | Ligand | Example |
| --- | --- | --- |
| Immobilized metal affinity (IMAC) | Ni²⁺ or Co²⁺ chelated by NTA or IDA | His-tagged proteins |
| Glutathione resin | Glutathione | GST fusion proteins |
| Antibody (immunoaffinity) | Immobilized antibody | FLAG, HA, or native antigen |
| Protein A and Protein G | Bacterial Fc-binding proteins | Antibodies (IgG) |
| Lectin affinity | Concanavalin A, wheat germ agglutinin | Glycoproteins |
| Substrate, inhibitor, or cofactor analog | Immobilized small molecule (Blue Sepharose, ATP-agarose, heparin) | Dehydrogenases, kinases, DNA-binding proteins |
| Streptavidin or avidin | Biotin | Biotinylated proteins |
| Calmodulin | Calmodulin | CBP-tagged proteins (Ca²⁺-dependent) |

**IMAC practical points**:

- Include low imidazole (about 10–20 mM) in lysis and wash buffers to reduce binding of host proteins with surface histidines.
- Elute with higher imidazole (about 150–500 mM) or with a gradient.
- Avoid strong chelators (EDTA) and high concentrations of reducing agents such as DTT that can strip or reduce nickel; TCEP at low concentration is often used instead [Inference: tolerance varies by resin brand].
- Imidazole absorbs at 280 nm, so it should be removed or accounted for before concentration measurement.

#### Hydrophobic Interaction Chromatography (HIC)

HIC separates proteins by **surface hydrophobicity** under non-denaturing conditions. Proteins bind to weakly hydrophobic ligands (butyl, phenyl, octyl) in **high salt** (for example 1–2 M ammonium sulfate), which promotes hydrophobic interactions, and are eluted by **decreasing** salt concentration. It pairs well after ammonium sulfate precipitation or before IEX steps.

#### Reversed-Phase Chromatography (RPC)

RPC uses a strongly hydrophobic stationary phase (C4, C8, C18) with an organic solvent gradient (acetonitrile with trifluoroacetic acid or formic acid). It offers high resolution but is generally **denaturing**, so it is used for peptides, analytical separations, and mass spectrometry sample preparation rather than for recovering active proteins.

#### Mixed-Mode and Other Methods

- **Hydroxyapatite chromatography**: separates through calcium and phosphate interactions; useful for proteins and nucleic acids.
- **Chromatofocusing**: separates according to pI using a pH gradient generated on the column.
- **Mixed-mode (multimodal) resins**: combine ionic and hydrophobic interactions.
- **Immobilized dye ligand chromatography**: dyes mimic nucleotides or other cofactors.

#### Comparison of Chromatographic Methods

| Method | Separates by | Binding condition | Elution | Common stage |
| --- | --- | --- | --- | --- |
| Affinity | Specific binding | Physiological buffer | Competitor, pH change | Capture |
| IEX | Net charge | Low salt, pH away from pI | Increasing salt or pH change | Capture or intermediate |
| HIC | Surface hydrophobicity | High salt | Decreasing salt | Intermediate |
| SEC | Size and shape | Isocratic | None (isocratic) | Polishing and analysis |
| RPC | Hydrophobicity | Aqueous | Organic solvent | Analysis |
| Hydroxyapatite | Mixed (Ca²⁺ and PO₄³⁻ interactions) | Low phosphate | Increasing phosphate | Intermediate |

#### Chromatographic Performance Parameters

Resolution between two peaks depends on efficiency, selectivity, and retention:

$$R_s = \frac{2(V_{e,2} - V_{e,1})}{w_1 + w_2}$$

where $V_{e,1}$ and $V_{e,2}$ are elution volumes of the two peaks and $w_1$ and $w_2$ are their baseline widths. $R_s \ge 1.5$ indicates baseline resolution.

Column efficiency is described by the number of theoretical plates $N$:

$$N = 16\left(\frac{V_e}{w}\right)^2 = 5.54\left(\frac{V_e}{w_{1/2}}\right)^2$$

where $w_{1/2}$ is the peak width at half height.

**Binding capacity** (mg of protein per mL of resin) determines resin volume. A typical approach is to use a resin volume that gives some excess capacity (for example 20–50% above the expected load) and to optimize flow rate for contact time.

### Dialysis, Desalting, and Concentration

- **Dialysis**: diffusion of small molecules across a semipermeable membrane with a molecular-weight cutoff (MWCO) chosen at about one-third to one-half of the molecular weight of the protein or smaller. The dialysis buffer is changed several times, with volumes much larger than the sample.
- **Desalting columns (size-exclusion, for example Sephadex G-25)**: quick buffer exchange.
- **Ultrafiltration (centrifugal concentrators)**: concentrates protein while retaining it above the MWCO. Concentration to high levels can cause aggregation, so the protein should be mixed gently and monitored for precipitation.
- **Lyophilization**: freeze-drying, used for some stable proteins; can cause irreversible denaturation for others.
- **Tangential flow filtration (TFF)**: scalable buffer exchange and concentration for larger volumes.

### Special Cases

#### Inclusion Bodies

Overexpressed proteins in *E. coli* can form insoluble aggregates. A typical workflow is:

1. Isolate inclusion bodies by centrifugation and wash with mild detergent (for example Triton X-100) and low concentrations of urea to remove contaminants.
2. Solubilize in strong denaturants (6–8 M urea or 6 M guanidine hydrochloride) with a reducing agent.
3. **Refold** by dilution, dialysis, or on-column methods, with attention to protein concentration, redox buffer (for example reduced and oxidized glutathione), additives (L-arginine, glycerol, nondetergent sulfobetaines), and temperature.
4. Purify and verify folding by activity and spectroscopic assays.

Refolding yields are protein-specific and often low. Alternatives include lowering the expression temperature, using solubility tags, co-expressing chaperones, or switching hosts.

#### Membrane Proteins

Membrane proteins require **detergents** or other membrane-mimetic systems to extract them from lipid bilayers while maintaining native structure.

| System | Description |
| --- | --- |
| Detergent micelles (DDM, LMNG, OG, LDAO) | Common solubilizing agents; the choice affects stability and activity |
| Nanodiscs (MSP or SMA-based) | Protein in a lipid bilayer patch surrounded by a scaffold |
| Amphipols | Amphipathic polymers replacing detergent |
| Liposomes and proteoliposomes | Reconstitution into vesicles for functional assays |
| Lipidic cubic phase | Crystallization matrix for membrane proteins |

Detergents are used above the critical micelle concentration (CMC). Detergent exchange is typically done on column, and purification buffers contain detergent in all steps.

#### Protein Complexes

Purifying native complexes requires gentle conditions that preserve noncovalent interactions. Tandem affinity purification (TAP) uses two successive tags to enrich complexes with low background. Co-expression of subunits, mild salt, and avoidance of harsh elution conditions help.

#### Intrinsically Disordered Proteins

Many disordered proteins are heat-stable and acid-soluble, so boiling or perchloric acid precipitation of structured contaminants can enrich them. They are prone to proteolysis and typically show anomalous behavior in SDS-PAGE and SEC.

### Tracking Purification: The Purification Table

For each step, measure total volume, protein concentration, and activity.

$$\text{Specific activity} = \frac{\text{Total activity (units)}}{\text{Total protein (mg)}}$$



$$\text{Purification fold} = \frac{\text{Specific activity at step}}{\text{Specific activity of crude extract}}$$



$$\text{Yield (\%)} = \frac{\text{Total activity at step}}{\text{Total activity in crude extract}} \times 100$$

**Example**

| Step | Total protein (mg) | Total activity (units) | Specific activity (units/mg) | Yield (%) | Purification (fold) |
| --- | --- | --- | --- | --- | --- |
| Crude extract | 8000 | 40000 | 5 | 100 | 1 |
| Ammonium sulfate (30–60%) | 2000 | 36000 | 18 | 90 | 3.6 |
| Anion exchange (Q) | 300 | 30000 | 100 | 75 | 20 |
| Affinity | 25 | 24000 | 960 | 60 | 192 |
| Size exclusion | 12 | 21600 | 1800 | 54 | 360 |

A step that increases the specific activity without large yield loss is efficient. Declines in total activity indicate losses, inhibitors, or instability; unexpectedly increased activity after a step can indicate removal of an inhibitor.

A *unit* of enzyme activity is conventionally the amount that converts 1 μmol of substrate per minute under defined conditions. The SI unit is the katal (mol/s).

### Protein Quantification

| Method | Principle | Range (approximate) | Notes |
| --- | --- | --- | --- |
| UV absorbance at 280 nm | Absorbance by Trp, Tyr, and (weakly) disulfides | About 0.1–100 μM depending on the extinction coefficient | Requires a calculated extinction coefficient; nucleic acids interfere |
| A205 / peptide bond | Absorbance by peptide bonds | Low μg/mL range | Less dependent on composition; buffer interference |
| Bradford | Coomassie dye shift on binding | About 1–20 μg/mL (micro) to higher | Fast; response varies by protein; detergents interfere |
| BCA | Cu²⁺ reduction and bicinchoninic acid complexation | About 20–2000 μg/mL | Compatible with many detergents; reducing agents interfere |
| Lowry | Biuret reaction plus Folin reagent | About 1–100 μg/mL | Sensitive to many substances |
| Amino acid analysis | Hydrolysis and quantification | Absolute, high accuracy | Costly, slow |
| Fluorescence-based dyes (for example NanoOrange, Qubit) | Dye binding | ng range | Sensitive |

The **Beer-Lambert law** gives concentration from absorbance:

$$A = \varepsilon\, c\, l$$

where $A$ is absorbance, $\varepsilon$ is the molar extinction coefficient ($\text{M}^{-1}\text{cm}^{-1}$), $c$ is the concentration (M), and $l$ is the path length (cm).

The extinction coefficient at 280 nm can be estimated from the sequence (Pace method):

$$\varepsilon_{280} \approx n_{Trp}(5500) + n_{Tyr}(1490) + n_{Cys\text{-}Cys}(125)\ \ \text{M}^{-1}\text{cm}^{-1}$$

where $n_{Cys\text{-}Cys}$ is the number of cystine (disulfide) bonds. The A260/A280 ratio helps detect nucleic acid contamination (pure protein is about 0.57, while pure DNA is about 1.8–2.0, approximate).

#### Example: Computing Extinction Coefficient, Molecular Weight, and pI

```python
from Bio.SeqUtils.ProtParam import ProteinAnalysis

# Illustrative sequence (not a real protein)
seq = "MKWVTFISLLFLFSSAYSRGVFRRDTHKSEIAHRFKDLGEEHFKGLVLIAFSQYLQQCPFDEHVKLVNELTEFAKTCVADESHAGCEKSLHTLFGDELCKVASLRETYGDMADCCEKQEPERNECFLSHKDDSPDLPKLKPDPNTLCDEFKADEKKFWGKYLYEIARRHPYFYAPELLYYANKYNGVFQECCQAEDKGACLLPKIETMREKVLASSARQRLRCASIQKFGERALKAWSVARLSQKFPKAEFVEVTKLVTDLTKVHKECCHGDLLECADDRADLAKYICDNQDTISSKLKECCDKPLLEKSHCIAEVEKDAIPENLPPLTADFAEDKDVCKNYQEAKDAFLGSFLYEYSRRHPEYAVSVLLRLAKEYEATLEECCAKDDPHACYSTVFDKLKHLVDEPQNLIKQNCDQFEKLGEYGFQNALIVRYTRKVPQVSTPTLVEVSRSLGKVGTRCCTKPESERMPCTEDYLSLILNRLCVLHEKTPVSEKVTKCCTESLVNRRPCFSALTPDETYVPKAFDEKLFTFHADICTLPDTEKQIKKQTALVELLKHKPKATEEQLKTVMENFVAFVDKCCAADDKEACFAVEGPKLVVSTQTALA"

pa = ProteinAnalysis(seq)
n_trp = seq.count("W")
n_tyr = seq.count("Y")
n_cys = seq.count("C")
n_cystine = n_cys // 2  # assumes all cysteines are paired in disulfides

eps_reduced = n_trp * 5500 + n_tyr * 1490
eps_oxidized = eps_reduced + n_cystine * 125

mw_da = pa.molecular_weight()
print(f"Length            : {len(seq)} aa")
print(f"Molecular weight  : {mw_da:,.0f} Da")
print(f"Theoretical pI    : {pa.isoelectric_point():.2f}")
print(f"Epsilon280 (red.) : {eps_reduced:,} M^-1 cm^-1")
print(f"Epsilon280 (ox.)  : {eps_oxidized:,} M^-1 cm^-1")

# Concentration from an A280 reading of 0.65 in a 1 cm cuvette
a280 = 0.65
conc_M = a280 / (eps_oxidized * 1.0)
print(f"Concentration     : {conc_M * 1e6:.1f} uM = {conc_M * mw_da:.2f} mg/mL")
```

The exact output depends on the sequence and library version. Tools such as ExPASy ProtParam apply the same approach. Calculated values assume a correctly folded, fully processed protein with no additional chromophores (cofactors, tags, or modifications), and experimental values should be confirmed where precision matters.

### Assessing Purity and Homogeneity

#### Gel Electrophoresis

**SDS-PAGE** separates proteins by apparent molecular weight. SDS binds at about 1.4 g per g of protein and gives an approximately uniform negative charge-to-mass ratio, so mobility depends mainly on polypeptide length. Heating with a reducing agent (β-mercaptoethanol or DTT) breaks disulfides.

$$\log M_r \approx m \cdot R_f + b$$

where $R_f$ is the relative mobility (distance migrated by the protein divided by the dye front) and $m$ and $b$ are fitted from molecular weight standards.

- Staining: Coomassie Brilliant Blue (about 0.1–0.5 μg per band), silver stain (about 1–10 ng), fluorescent stains (SYPRO Ruby), and stain-free gels.
- Anomalous migration occurs for highly charged, glycosylated, proline-rich, membrane, or disordered proteins, as well as for those that remain folded under SDS.
- A single band on a Coomassie gel does not prove purity: contaminants may co-migrate or fall below detection.

**Native PAGE** separates proteins in their folded form according to charge, size, and shape, retaining oligomers and activity. **Blue native PAGE** uses Coomassie G-250 to give charge to complexes and is used for membrane protein complexes.

**Isoelectric focusing (IEF)** separates by pI in a pH gradient. **Two-dimensional gel electrophoresis** combines IEF and SDS-PAGE and resolves thousands of species in complex mixtures.

**Capillary electrophoresis (CE-SDS)** gives quantitative, high-resolution purity data and is common in biopharmaceutical analysis.

#### Western Blotting

Proteins separated on a gel are transferred to a membrane (nitrocellulose or PVDF) and detected with a specific primary antibody and a labeled secondary antibody (enzyme or fluorophore). This confirms identity by epitope recognition and can detect low-abundance species, but it only reports on what the antibody sees.

#### Chromatographic and Other Purity Assessments

- **Analytical SEC**: reveals aggregates, fragments, and oligomers. It is often combined with multi-angle light scattering (SEC-MALS).
- **Analytical IEX and RP-HPLC**: detect charge and hydrophobicity variants.
- **Dynamic light scattering (DLS)**: gives hydrodynamic radius and polydispersity index; sensitive to a small proportion of large aggregates.
- **Mass spectrometry**: assesses intact mass and sequence coverage.
- **Endotoxin testing (LAL assay)**: needed for proteins used in cells or animals, particularly when expressed in *E. coli*.
- **Nucleic acid contamination**: A260/A280 ratio or dye-based assays.

### Characterization of Identity and Primary Structure

#### Mass Spectrometry

Mass spectrometry (MS) measures mass-to-charge ratio ($m/z$) of ionized molecules.

| Technique | Use |
| --- | --- |
| Intact protein MS (ESI-MS, MALDI-TOF) | Verify molecular weight (within about 0.01% for good ESI data), detect PTMs and truncations |
| Peptide mass fingerprinting | Identify protein from tryptic peptide masses by database search |
| Tandem MS (MS/MS) | Peptide sequencing by fragmentation (CID, HCD, ETD) |
| Bottom-up proteomics | Digest with protease (usually trypsin), analyze peptides by LC-MS/MS |
| Top-down proteomics | Fragment intact proteins; preserves proteoform information |
| Native MS | Analyze intact noncovalent complexes, stoichiometry, and ligand binding |
| Hydrogen-deuterium exchange MS (HDX-MS) | Solvent accessibility and conformational dynamics |
| Cross-linking MS (XL-MS) | Distance restraints between residues |

In electrospray ionization, multiple protonation states produce a charge-state envelope. The mass is calculated from adjacent peaks:

$$\frac{m}{z} = \frac{M + z\,m_H}{z}$$

where $M$ is the neutral mass, $z$ is the charge, and $m_H$ is the mass of a proton (about 1.00728 Da). Deconvolution software converts the multiply charged series into a zero-charge mass.

**Trypsin** cleaves on the C-terminal side of Lys and Arg except before Pro. Peptide coverage and the sequences identified provide confirmation of identity.

#### Edman Degradation and Amino Acid Analysis

- **Edman degradation**: sequential removal and identification of N-terminal residues with phenyl isothiocyanate. It is used less often today but remains useful for N-terminal verification of purified proteins; blocked N-termini (for example acetylated) cannot be read.
- **Amino acid analysis**: acid hydrolysis followed by chromatography quantifies composition and provides an accurate concentration measurement.

#### Post-Translational Modifications

| PTM | Typical detection |
| --- | --- |
| Phosphorylation | MS/MS with phosphopeptide enrichment (TiO₂, IMAC), phospho-specific antibodies, Phos-tag gels |
| Glycosylation | Mobility shift after PNGase F or Endo H digestion, lectin blots, glycopeptide MS |
| Disulfide bonds | Non-reducing versus reducing SDS-PAGE, Ellman's reagent for free thiols, MS of non-reduced digests |
| Acetylation, methylation, ubiquitination | MS/MS, specific antibodies |
| Proteolytic processing | N-terminal sequencing, intact mass |
| Deamidation and oxidation | Peptide mapping (mass shifts of about +0.984 Da for deamidation and +15.995 Da for oxidation) |

### Characterization of Structure and Conformation

| Method | Information | Sample needs and notes |
| --- | --- | --- |
| UV absorbance spectrum | Aromatic content, cofactors, light scattering baseline | Simple; baseline rise at 320–350 nm suggests scattering from aggregates |
| Intrinsic fluorescence | Trp environment, unfolding, ligand binding | Emission maximum shifts (about 330–340 nm buried, about 350 nm exposed Trp) |
| Circular dichroism (CD) | Secondary structure (far-UV, 190–260 nm), tertiary packing (near-UV, 250–320 nm) | Buffers with low UV absorbance are required (avoid high chloride, Tris at low wavelengths) |
| FTIR spectroscopy | Secondary structure (amide I band) | Water absorbs strongly, so D₂O or ATR methods are often used |
| NMR spectroscopy | Atomic-resolution structure and dynamics in solution | Isotopic labeling (¹⁵N, ¹³C), typically proteins below about 40 kDa for classic methods |
| X-ray crystallography | Atomic structure | Requires diffraction-quality crystals |
| Cryo-electron microscopy | Structure of large complexes and membrane proteins | Requires homogeneous sample on grids |
| SAXS | Low-resolution shape, $R_g$, flexibility | Needs monodisperse sample |
| Small-angle neutron scattering, EPR, smFRET | Additional distance and dynamic information | Specialized |
| AlphaFold and related prediction | Structural model for comparison | Not a substitute for experimental confirmation of a specific construct |

**Circular dichroism** far-UV spectra have characteristic features:

| Structure | Characteristic CD signal |
| --- | --- |
| α-Helix | Negative bands near 208 and 222 nm, positive near 192 nm |
| β-Sheet | Negative band near 215–218 nm, positive near 195 nm |
| Random coil | Strong negative band near 195–200 nm |

The mean residue ellipticity normalizes the signal per residue:

$$[\theta]_{MRW} = \frac{\theta_{obs} \cdot \text{MRW}}{10\, c\, l}$$

where $\theta_{obs}$ is the observed ellipticity (degrees), MRW is the mean residue weight (molecular weight divided by number of residues minus one), $c$ is concentration (g/mL), and $l$ is path length (cm). The approximate helical content can be estimated from $[\theta]_{222}$, but deconvolution programs (such as BeStSel, DichroWeb) are more reliable [Inference: accuracy depends on the reference dataset and protein class].

### Characterization of Oligomeric State and Hydrodynamic Properties

| Method | Measured quantity |
| --- | --- |
| SEC with calibration | Apparent mass from elution volume |
| **SEC-MALS** | Absolute molar mass from light scattering and concentration (independent of shape) |
| Analytical ultracentrifugation (AUC) | Sedimentation velocity gives $s$ and shape; sedimentation equilibrium gives molar mass and association constants |
| Native MS | Stoichiometry of complexes |
| DLS | Hydrodynamic radius, polydispersity |
| Mass photometry | Single-molecule mass of complexes in solution |
| Cross-linking followed by SDS-PAGE | Approximate oligomeric state |

The Svedberg equation relates sedimentation to mass:

$$s = \frac{M(1 - \bar{v}\rho)}{N_A f}$$

where $s$ is the sedimentation coefficient, $M$ is the molar mass, $\bar{v}$ is the partial specific volume, $\rho$ is the solvent density, $N_A$ is Avogadro's number, and $f$ is the frictional coefficient. The Stokes-Einstein relation connects diffusion to hydrodynamic radius:

$$D = \frac{k_B T}{6\pi\eta R_h}$$

where $D$ is the translational diffusion coefficient, $k_B$ is the Boltzmann constant, $T$ is temperature, $\eta$ is viscosity, and $R_h$ is the hydrodynamic radius.

### Characterization of Stability

| Method | Description |
| --- | --- |
| Thermal shift assay (differential scanning fluorimetry, DSF) | Environment-sensitive dye (SYPRO Orange) fluoresces upon binding exposed hydrophobic regions during unfolding; gives apparent $T_m$ |
| Differential scanning calorimetry (DSC) | Directly measures heat capacity during unfolding; gives $T_m$, $\Delta H$ |
| nanoDSF | Intrinsic fluorescence ratio (350/330 nm) as a function of temperature |
| CD thermal melts | Monitors secondary structure loss |
| Chemical denaturation (urea, guanidinium) | Monitored by fluorescence or CD, yields $\Delta G_{unf}$ |
| Long-term stability studies | Activity, aggregation, and chemical changes over time and with freeze-thaw |
| Limited proteolysis | Susceptibility to proteases reports on folding |

For a two-state unfolding transition, the fraction unfolded and the equilibrium constant are:

$$K_{unf} = \frac{f_U}{1 - f_U}, \qquad \Delta G_{unf} = -RT\ln K_{unf}$$

In chemical denaturation, a linear extrapolation model is commonly used:

$$\Delta G_{unf}([D]) = \Delta G_{unf}^{H_2O} - m[D]$$

where $[D]$ is the denaturant concentration and $m$ is a measure of the dependence of $\Delta G$ on denaturant (related to the change in solvent-accessible surface area on unfolding). The midpoint concentration $C_m$ occurs where $\Delta G = 0$.

A thermal shift screen with a library of buffers, salts, and additives helps identify conditions that raise $T_m$ and improve stability and crystallization [Inference: increased $T_m$ often, but not always, correlates with better stability and crystallizability].

### Functional Characterization

Purity and structure alone do not show activity. Functional assays should be performed under defined conditions.

- **Enzyme assays**: measure initial velocities as a function of substrate concentration to determine kinetic parameters. For Michaelis-Menten kinetics:

$$v = \frac{V_{max}[S]}{K_m + [S]}, \qquad k_{cat} = \frac{V_{max}}{[E]_T}$$

The **specificity constant** $k_{cat}/K_m$ describes catalytic efficiency. Diffusion-limited enzymes approach about $10^{8}$–$10^{9}\ \text{M}^{-1}\text{s}^{-1}$ (approximate).

- **Binding assays**: ITC, SPR, bio-layer interferometry, fluorescence polarization, MST, and electrophoretic mobility shift assays (for nucleic acid binding) determine affinity ($K_d$) and kinetics.
- **Active-site titration**: determines the fraction of active protein.
- **Cell-based assays**: confirm activity in a physiological context.
- **Cofactor and metal content**: UV-vis spectra, ICP-MS, colorimetric assays.
- **Specific activity tracking** across lots ensures reproducibility.

### Storage and Handling

| Parameter | Guideline |
| --- | --- |
| Temperature | Many proteins are stored at 4 °C for days, at −20 °C with 25–50% glycerol, or at −80 °C or in liquid nitrogen for long term |
| Freeze-thaw | Aliquot to avoid repeated cycles, which can cause aggregation or denaturation |
| Flash freezing | Snap-freeze in liquid nitrogen instead of slow freezing for many proteins |
| Cryoprotectants | Glycerol, sucrose, trehalose |
| Concentration | Higher concentrations are often more stable but can promote aggregation; some proteins are stored in the presence of carrier protein (such as BSA) at low concentration, if compatible with the application |
| Additives | Reducing agents, metal ions or chelators, ligands, detergents, and protease inhibitors as required |
| Sterility | Filtration or sodium azide (not compatible with all downstream uses) |
| Container | Low-binding plastic, siliconized tubes to reduce adsorption losses at low concentration |

The optimal conditions must be determined empirically for each protein.

### Practical Example: A Complete Purification of a His-Tagged Recombinant Protein

**Example**

1. **Expression**: *E. coli* BL21(DE3) transformed with a pET-based plasmid; grow in LB at 37 °C to an OD₆₀₀ of about 0.6, cool to 18 °C, induce with 0.2–0.5 mM IPTG, and express overnight.
2. **Harvest and lysis**: centrifuge cells (for example 5,000 × g, 15 min, 4 °C), resuspend in lysis buffer (50 mM Tris pH 8.0, 300 mM NaCl, 10 mM imidazole, 1 mM TCEP, protease inhibitors, 5% glycerol, DNase I), and lyse by sonication on ice.
3. **Clarification**: centrifuge at about 30,000 × g for 30–45 min at 4 °C and filter the supernatant through 0.45 μm.
4. **Capture (IMAC)**: load onto a Ni-NTA column equilibrated in lysis buffer; wash with 20–40 mM imidazole; elute with a gradient to 300 mM imidazole.
5. **Tag removal (optional)**: dialyze against low-imidazole buffer with TEV protease; pass through Ni-NTA again to remove the cleaved tag, uncleaved protein, and His-tagged TEV (the "reverse IMAC" step).
6. **Intermediate step (IEX)**: select anion or cation exchange according to the calculated pI; elute with a salt gradient.
7. **Polishing (SEC)**: Superdex 200 or similar in the final storage buffer (for example 20 mM HEPES pH 7.5, 150 mM NaCl, 1 mM TCEP).
8. **Quality control**: SDS-PAGE (reducing and non-reducing), intact mass by ESI-MS, A260/A280, analytical SEC or SEC-MALS, DLS, CD, thermal shift, activity assay, and endotoxin test if required.
9. **Concentrate, aliquot, flash freeze, and store at −80 °C.**

**Output** (illustrative SDS-PAGE interpretation)



```
Lane 1: Molecular weight markers
Lane 2: Total lysate          -> many bands, strong band at the expected size
Lane 3: Soluble fraction      -> target present in supernatant
Lane 4: Flow-through          -> little target (good binding)
Lane 5: Wash (20 mM imid.)    -> some contaminants removed
Lane 6: Elution               -> dominant band at the expected size, minor contaminants
Lane 7: After TEV and reverse IMAC -> band slightly lower (tag removed)
Lane 8: Pooled SEC peak       -> single band; >95% purity by densitometry
```

#### Example: Estimating Molecular Weight from SEC Calibration

```python
import numpy as np

# Illustrative calibration data: standards with known mass (kDa) and elution volume (mL)
standards = {
    "Thyroglobulin": (669.0, 10.5),
    "Ferritin":      (440.0, 12.0),
    "Aldolase":      (158.0, 14.5),
    "Conalbumin":    (75.0,  16.0),
    "Ovalbumin":     (44.0,  17.0),
    "Ribonuclease A": (13.7, 20.5),
}

V0 = 8.0    # void volume (mL), determined with blue dextran
Vt = 24.0   # total column volume (mL)

mass = np.array([m for m, _ in standards.values()])
Ve = np.array([v for _, v in standards.values()])
Kav = (Ve - V0) / (Vt - V0)

# Linear fit: Kav = a - b * log10(M)
slope, intercept = np.polyfit(np.log10(mass), Kav, 1)

def estimate_mass(ve):
    kav = (ve - V0) / (Vt - V0)
    return 10 ** ((kav - intercept) / slope)

sample_ve = 15.2
print(f"Estimated apparent mass at Ve={sample_ve} mL: {estimate_mass(sample_ve):.0f} kDa")
```

The values are illustrative. A sample eluting at an apparent mass of roughly twice the monomer mass may be a dimer, but also may be an elongated monomer, so confirm with SEC-MALS, AUC, or native MS.

### Troubleshooting

| Problem | Possible causes | Possible solutions |
| --- | --- | --- |
| Low expression | Codon bias, toxicity, plasmid instability | Codon optimization, tighter induction control, different strain or host |
| Insoluble protein | Misfolding, aggregation | Lower temperature, solubility tag, chaperone co-expression, additives, refolding |
| Protein does not bind the column | Tag inaccessible, wrong pH or salt, chelator present, overloaded | Check tag position, denaturing binding, adjust buffer, reduce flow rate |
| Protein elutes with many contaminants | Wash too mild, nonspecific binding | Increase wash imidazole or salt, add a second orthogonal step |
| Proteolysis (smaller bands) | Host proteases, flexible regions | Protease inhibitors, protease-deficient strain, faster workflow, construct redesign |
| Precipitation during concentration | Aggregation, high protein concentration, unsuitable buffer | Change pH or salt, add glycerol or arginine, concentrate more gently |
| Low activity | Misfolding, missing cofactor, oxidation, inhibitors | Check cofactors, reducing agent, fresh protein, activity under different conditions |
| Heterogeneous peaks on SEC | Oligomers, aggregates, conformers | Include reducing agent, adjust conditions, collect specific peaks and test |
| Nucleic acid contamination (high A260/A280) | DNA or RNA bound to the protein | Nuclease treatment, high-salt wash, heparin or IEX step, polyethyleneimine precipitation |
| Co-purifying chaperones (for example DnaK, GroEL) | Substrate misfolding | ATP and Mg²⁺ wash, lower expression, refolding |
| Endotoxin contamination | Gram-negative host | Triton X-114 phase separation, anion exchange, specialized resins, endotoxin-free strains |

### Scale and Regulatory Considerations

- **Laboratory scale** (micrograms to milligrams) focuses on flexibility and speed.
- **Process scale** (grams to kilograms) requires scalable, robust steps, and often replaces centrifugation with depth filtration and chromatography with continuous or multi-column systems.
- **Biopharmaceutical proteins** must meet defined quality attributes for identity, purity, potency, and safety, including host cell protein (HCP), host cell DNA, endotoxin, viral clearance, and process-related impurity limits. Regulatory expectations differ by region and product type and should be checked against current guidance documents (for example ICH Q6B).
- **Design of experiments (DoE)** and quality-by-design (QbD) approaches are used to optimize steps systematically.

### Illustrations

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img" aria-labelledby="chrom-title">
<title id="chrom-title">Principles of Four Chromatography Modes (svg_diagram)</title>
<rect x="0" y="0" width="760" height="340" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Principles of Four Chromatography Modes (svg_diagram)</text>
<rect x="20" y="50" width="170" height="240" rx="8" fill="#f9fafb" stroke="#6b7280" stroke-width="1.5" />
<text x="105" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Size exclusion</text>
<circle cx="60" cy="130" r="14" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<circle cx="105" cy="130" r="14" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<circle cx="150" cy="130" r="14" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<circle cx="105" cy="200" r="22" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<circle cx="105" cy="200" r="8" fill="#ffffff" stroke="#92400e" stroke-width="1" />
<text x="105" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">small molecules enter pores</text>
<text x="105" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">large molecules elute first</text>
<text x="105" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">(by size and shape)</text>
<rect x="200" y="50" width="170" height="240" rx="8" fill="#f9fafb" stroke="#6b7280" stroke-width="1.5" />
<text x="285" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Ion exchange</text>
<circle cx="285" cy="170" r="16" fill="#bfdbfe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="285" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">-</text>
<rect x="215" y="205" width="140" height="22" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="285" y="221" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">+ + + + + resin</text>
<text x="285" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">bind at low salt</text>
<text x="285" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">elute by raising salt</text>
<text x="285" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">(by net charge)</text>
<rect x="380" y="50" width="170" height="240" rx="8" fill="#f9fafb" stroke="#6b7280" stroke-width="1.5" />
<text x="465" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Affinity</text>
<path d="M440 215 L440 190 L455 190 L465 205 L475 190 L490 190 L490 215 Z" fill="#bbf7d0" stroke="#15803d" stroke-width="1.5" />
<circle cx="465" cy="170" r="12" fill="#fecaca" stroke="#b91c1c" stroke-width="1.5" />
<text x="465" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">tag or ligand binds</text>
<text x="465" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">immobilized partner</text>
<text x="465" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">elute with competitor</text>
<text x="465" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">(by specific binding)</text>
<rect x="560" y="50" width="180" height="240" rx="8" fill="#f9fafb" stroke="#6b7280" stroke-width="1.5" />
<text x="650" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Hydrophobic interaction</text>
<path d="M615 215 Q650 175 685 215" fill="#fed7aa" stroke="#c2410c" stroke-width="1.5" />
<circle cx="650" cy="165" r="14" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="650" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">bind in high salt</text>
<text x="650" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">elute by lowering salt</text>
<text x="650" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">(by surface hydrophobicity)</text>

<text x="380" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Schematic only; not to scale</text>

</svg>

```mermaid
flowchart TD
    A["Purified protein sample"] --> B["Purity"]
    A --> C["Identity"]
    A --> D["Quantity"]
    A --> E["Structure and folding"]
    A --> F["Oligomeric state"]
    A --> G["Stability"]
    A --> H["Function"]
    B --> B1["SDS-PAGE, analytical SEC, CE-SDS, RP-HPLC"]
    C --> C1["Intact mass MS, peptide mapping, Western blot, Edman"]
    D --> D1["A280, BCA, Bradford, amino acid analysis"]
    E --> E1["CD, fluorescence, NMR, X-ray, cryo-EM"]
    F --> F1["SEC-MALS, AUC, native MS, DLS"]
    G --> G1["DSF, DSC, nanoDSF, chemical denaturation"]
    H --> H1["Enzyme assays, binding assays, cell-based assays"]
```

### Best Practices Summary

1. **Plan the strategy** from the properties of the target (size, pI, hydrophobicity, tags, cofactors, stability, and intended use), and use orthogonal steps.
2. **Keep everything cold, fast, and buffered**, and include appropriate protease inhibitors and reducing agents.
3. **Track every step** with a purification table, and save aliquots of each fraction for gel analysis.
4. **Test early for activity** so that unfolded or inactive material is not carried forward.
5. **Characterize the final product** with at least purity, identity (intact mass), concentration, oligomeric state, and function.
6. **Document conditions** (buffers, resins, lot numbers, and storage) for reproducibility.
7. **Validate controls**: tag-free protein, catalytically dead mutants, and buffer-only controls where applicable.

### Pitfalls and Misconceptions

- **"One band means pure"**: SDS-PAGE can hide co-migrating contaminants, degradation, aggregates, and modified forms. Complement it with MS and SEC.
- **"High purity means active"**: protein can be pure but misfolded, oxidized, or lacking cofactors.
- **Extinction coefficient errors**: calculated values ignore ligands, cofactors, or nucleic acid contamination, which can lead to concentration errors of 2-fold or more.
- **Over-reliance on SEC molecular weight**: elution depends on shape and column interactions, not just mass.
- **Ignoring buffer compatibility**: Tris with amine-reactive labels, DTT with Ni-NTA, EDTA with metalloproteins, or imidazole in A280 readings can compromise downstream steps.
- **Freeze-thaw damage and adsorption losses** at low concentrations can silently reduce activity.
- **Overinterpreting tags**: tags can change oligomerization, solubility, and activity.
- **Endotoxin neglect**: *E. coli*-derived proteins may trigger responses in immune cells and invalidate cell-based results.
- **Single-method conclusions**: structure, oligomerization, and stability claims should be supported by at least two independent techniques.

### Review Questions

1. Explain why a purification scheme should combine methods that separate by different physical properties, and give a three-step example.
2. For a protein with a pI of 6.0, which type of ion-exchange resin and what pH range would you use for binding? Why?
3. Why does SEC give apparent rather than exact molecular weight, and which techniques give absolute mass?
4. Calculate the purification fold and yield for a step that changes the specific activity from 5 to 100 units/mg while total activity falls from 40,000 to 30,000 units.
5. How does His-tag IMAC work, and what substances in a buffer can interfere with it?
6. What information do far-UV CD, intrinsic fluorescence, and DSF each provide about a purified protein?
7. List three methods for determining the oligomeric state of a purified protein and one limitation of each.
8. Describe how you would purify a protein expressed in inclusion bodies and what challenges arise during refolding.
9. Why is a membrane protein purification different from a soluble protein purification?
10. What quality tests would you perform on a protein intended for crystallography versus one for cell-based assays?

**Conclusion**

Protein purification and characterization is an integrated, iterative process. Purification combines lysis, fractionation, and orthogonal chromatographic steps (affinity, ion exchange, hydrophobic interaction, and size exclusion), and each step is monitored quantitatively through activity, protein content, and electrophoretic analysis. Characterization then establishes the identity, purity, concentration, conformation, oligomeric state, stability, post-translational modifications, and function of the final product using complementary techniques such as mass spectrometry, SDS-PAGE, SEC-MALS, CD, thermal stability assays, and functional assays. The quality required depends on the downstream use, and careful design, controls, and documentation are what make results reproducible and interpretable.

**Related Topics**

- Recombinant protein expression systems and codon optimization
- Membrane protein biochemistry and detergent selection
- Protein crystallization and X-ray crystallography
- Cryo-electron microscopy sample preparation
- Mass spectrometry-based proteomics
- Enzyme kinetics and inhibition
- Biophysical binding assays (ITC, SPR, MST)
- Protein folding, refolding, and aggregation
- Post-translational modification analysis
- Biopharmaceutical downstream processing and quality control
- Protein engineering and stability design
- Analytical ultracentrifugation and light scattering