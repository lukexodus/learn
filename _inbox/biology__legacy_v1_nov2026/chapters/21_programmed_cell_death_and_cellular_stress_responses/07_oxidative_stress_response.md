## Oxidative Stress Response


### Overview

**Reactive oxygen species (ROS)** are oxygen-derived molecules that are more chemically reactive than ground-state molecular oxygen. Examples are superoxide, hydrogen peroxide, and the hydroxyl radical. Cells make them continuously as by-products of metabolism and, deliberately, as signaling molecules.

**Oxidative stress** is an imbalance in which oxidants outweigh antioxidant defenses, so that redox signaling and control are disrupted and/or molecules are damaged. The terms **oxidative eustress** (low, controlled oxidant levels that support signaling) and **oxidative distress** (excessive levels that cause damage) separate the useful range from the harmful range.

The **oxidative stress response** is the coordinated set of cellular programs that keeps oxidant levels within a tolerable window. It has five layers:

1. **Chemical buffering** by enzymes (superoxide dismutases, catalase, peroxidases) and small molecules (glutathione, vitamins C and E).
2. **Sensing** by redox-sensitive cysteine residues in proteins.
3. **Transcriptional reprogramming**, led by the KEAP1–NRF2 pathway, which raises antioxidant and detoxification capacity.
4. **Repair and turnover** of damaged DNA, lipids, and proteins.
5. **Fate decisions**: cell-cycle arrest, senescence, or regulated cell death when damage cannot be contained.

The goal of the response is to keep ROS within a functional range, not to eliminate them. Immune defense, hormone synthesis, and growth-factor signaling all depend on controlled ROS production.

### Prerequisites

| Concept | Concise definition | Why it is needed first |
| --- | --- | --- |
| Oxidation and reduction | Oxidation is loss of electrons; reduction is gain of electrons | ROS and antioxidants are defined by electron transfer |
| Free radical | A species with an unpaired electron, usually highly reactive | Superoxide, hydroxyl, and lipid radicals drive chain damage |
| Molecular oxygen chemistry | Ground-state O₂ has two unpaired electrons with parallel spins, so it reacts sluggishly with most organic molecules and is reduced one electron at a time | This explains why partially reduced intermediates (ROS) exist at all |
| Electron transport chain | Mitochondrial protein complexes pass electrons from NADH and FADH₂ to O₂, building a proton gradient | It is the largest source of ROS in many cells |
| Thiol chemistry | Cysteine side chains (–SH) can be ionized to thiolates (–S⁻), which are strong nucleophiles and easily oxidized | Redox sensing, glutathione, and peroxidases all use thiol chemistry |
| NADPH | The reduced phosphate form of nicotinamide adenine dinucleotide; the main electron donor for biosynthesis and antioxidant systems | Every major antioxidant system is ultimately powered by NADPH |
| Enzyme kinetics and rate constants | A second-order rate constant (M⁻¹ s⁻¹) describes how fast two species react; diffusion-limited reactions are about 10⁹–10¹⁰ M⁻¹ s⁻¹ | Biological selectivity of ROS is governed by kinetics, not only thermodynamics |
| Transcription factor and ARE-type response element | A transcription factor binds a short DNA sequence to regulate nearby genes | NRF2 acts through the antioxidant response element |
| Ubiquitin–proteasome system and E3 ligase | An E3 ubiquitin ligase tags a substrate with ubiquitin so that the proteasome degrades it | KEAP1 is a substrate adaptor of a Cullin 3 E3 ligase that degrades NRF2 |
| Regulated cell death basics | Programmed pathways such as apoptosis, necrosis-type deaths, and autophagy-related outcomes | Excess oxidative stress feeds into these pathways |
| Hormesis | A mild stress that triggers adaptive responses and increases later resistance | Low ROS can be beneficial |

**Learning progression:** We need the chemistry of ROS first because "oxidative stress" is meaningless without knowing which oxidants exist and how they differ. We then need their sources and the damage they cause, because the response is defined by what it counters. Defenses come next, since the response regulates them. Only then do we cover signaling and transcriptional control (NRF2), which assume you know what is being controlled. Cell fate and disease close the sequence.

### Concrete Entry Points

**Analogy.** A kitchen needs fire to cook. A flame is useful (signaling) until it spreads (damage). The kitchen has fire extinguishers (enzymes), fire blankets (small-molecule antioxidants), a fuel shut-off (metal sequestration), and a building-wide sprinkler controller (NRF2) that switches on more protection when smoke is detected and switches it off when the air clears.

**Three concrete scenarios.**

1. *Cultured cells treated with sulforaphane, an electrophilic compound from broccoli.* It modifies cysteines on KEAP1, NRF2 accumulates in the nucleus, and genes such as *NQO1*, *HMOX1*, and *GCLC* rise in expression. Cells become more resistant to a later oxidant challenge.
2. *Acetaminophen overdose.* The toxic metabolite NAPQI (N-acetyl-p-benzoquinone imine) is normally neutralized by glutathione. Overdose depletes glutathione, NAPQI binds proteins, mitochondria are damaged, and hepatocytes die. N-acetylcysteine restores the cysteine supply for glutathione synthesis and is the standard antidote.
3. *A neutrophil engulfing bacteria.* The enzyme NADPH oxidase 2 deliberately produces a burst of superoxide in the phagosome, and downstream products such as hypochlorous acid kill the microbe. Here ROS are the weapon, not the problem.

### Part 1: Chemistry of Reactive Species

#### Stepwise Reduction of Oxygen

Ground-state O₂ is reduced to water by four electrons. Taking those electrons one at a time generates the ROS intermediates:

$$\text{O}_2 \xrightarrow{+e^-} \text{O}_2^{\bullet-} \xrightarrow{+e^-,\,+2\text{H}^+} \text{H}_2\text{O}_2 \xrightarrow{+e^-,\,+\text{H}^+} {}^{\bullet}\text{OH} + \text{H}_2\text{O} \xrightarrow{+e^-,\,+\text{H}^+} 2\,\text{H}_2\text{O}$$

Cytochrome c oxidase normally delivers all four electrons to O₂ without releasing intermediates. ROS arise when electrons escape earlier along the pathway.

(svg_diagram) ROS generation and detoxification:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 310" width="780" height="310" role="img" aria-label="ROS generation and detoxification pathway (svg_diagram)">
<title>ROS Generation and Detoxification (svg_diagram)</title>
<rect width="780" height="310" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">ROS Generation and Detoxification (svg_diagram)</text>
<rect x="20" y="95" width="100" height="50" rx="8" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="70" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">O₂</text>
<line x1="120" y1="120" x2="218" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="169" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">e⁻ leak, NOX</text>
<rect x="220" y="95" width="120" height="50" rx="8" fill="#fdf0e0" stroke="#c05621" stroke-width="2" />
<text x="280" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">O₂•⁻</text>
<line x1="340" y1="120" x2="438" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="389" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">SOD</text>
<rect x="440" y="95" width="120" height="50" rx="8" fill="#fdf0e0" stroke="#c05621" stroke-width="2" />
<text x="500" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">H₂O₂</text>
<line x1="560" y1="120" x2="658" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="609" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">CAT, GPX, PRX</text>
<rect x="660" y="95" width="90" height="50" rx="8" fill="#e6f4ea" stroke="#2f855a" stroke-width="2" />
<text x="705" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">H₂O</text>
<line x1="500" y1="145" x2="500" y2="218" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="512" y="187" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#333333">Fe²⁺ (Fenton)</text>
<rect x="440" y="220" width="120" height="50" rx="8" fill="#fde8e8" stroke="#c53030" stroke-width="2" />
<text x="500" y="251" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">•OH</text>
<line x1="560" y1="245" x2="618" y2="245" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="620" y="215" width="150" height="60" rx="8" fill="#fde8e8" stroke="#c53030" stroke-width="2" />
<text x="695" y="241" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">DNA, lipid, protein</text>
<text x="695" y="259" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">damage</text>
<text x="390" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">GSH and thioredoxin systems, powered by NADPH, supply reducing power to PRX and GPX</text>
</svg>

#### The Principal Reactive Species

| Species | Radical? | Typical origin | Reactivity and fate |
| --- | --- | --- | --- |
| Superoxide (O₂•⁻) | Yes | One-electron reduction of O₂ by the electron transport chain, NADPH oxidases, xanthine oxidase | Moderately reactive; damages iron–sulfur clusters (for example aconitase); reacts with nitric oxide; removed by superoxide dismutase |
| Hydrogen peroxide (H₂O₂) | No | Superoxide dismutation; oxidases (monoamine oxidase, ERO1, peroxisomal oxidases); NOX4 and DUOX | Mild two-electron oxidant; reacts selectively with reactive thiolates and metal centers; partly crosses membranes through aquaporins; the main signaling ROS |
| Hydroxyl radical (•OH) | Yes | Fenton chemistry; radiolysis of water by ionizing radiation | Extremely reactive, with rate constants near the diffusion limit, so it reacts within nanometers of where it forms; no enzyme removes it |
| Singlet oxygen (¹O₂) | No (excited state) | Photosensitization; some peroxide decomposition reactions | Oxidizes lipids, proteins, and guanine; quenched by carotenoids and tocopherols |
| Peroxynitrite (ONOO⁻) | No | Superoxide + nitric oxide | Oxidizes and nitrates biomolecules (forming 3-nitrotyrosine) |
| Hypochlorous acid (HOCl) | No | Myeloperoxidase: H₂O₂ + Cl⁻ | Chlorinates and oxidizes thiols and methionine; microbicidal in neutrophils |
| Lipid peroxyl and alkoxyl radicals (LOO•, LO•) | Yes | Chain reactions in polyunsaturated lipids | Propagate damage; terminated by vitamin E and ubiquinol |
| Nitric oxide (NO•) | Yes (a reactive nitrogen species) | Nitric oxide synthases | Signaling molecule; reacts with superoxide at near diffusion-limited rate |

#### Iron and Copper Chemistry

Transition metals convert a relatively mild oxidant into a very reactive one. In the **Fenton reaction**, ferrous iron reduces hydrogen peroxide to the hydroxyl radical:

$$\text{Fe}^{2+} + \text{H}_2\text{O}_2 \rightarrow \text{Fe}^{3+} + {}^{\bullet}\text{OH} + \text{OH}^{-}$$

Superoxide can re-reduce ferric iron, and the net metal-catalyzed process is called the **Haber–Weiss reaction**:

$$\text{O}_2^{\bullet-} + \text{H}_2\text{O}_2 \rightarrow \text{O}_2 + {}^{\bullet}\text{OH} + \text{OH}^{-}$$

The uncatalyzed version is very slow. Cells therefore limit *free* redox-active metals with ferritin, transferrin, and ceruloplasmin, and they restrict free copper through chaperones and metallothioneins.

#### Kinetics Determine Biological Targets

H₂O₂ is thermodynamically a strong oxidant but kinetically sluggish. Its reaction with free glutathione or a typical protein cysteine has a rate constant on the order of 1 M⁻¹ s⁻¹, while peroxiredoxins are reported to react at roughly 10⁵–10⁸ M⁻¹ s⁻¹. This is why a modest H₂O₂ level can selectively oxidize a few specialized cysteines (signaling) without wholesale damage. By contrast, the hydroxyl radical reacts with almost anything near its site of formation, so it cannot serve as a selective signal.

### Part 2: Sources of ROS

| Source | Location | Product | Notes |
| --- | --- | --- | --- |
| Mitochondrial electron transport | Inner mitochondrial membrane and matrix | Mainly O₂•⁻, converted to H₂O₂ | Complex I (flavin and quinone sites) and complex III (outer quinol site) are major sites; numerous additional sites exist in dehydrogenases |
| Reverse electron transport (RET) | Complex I | O₂•⁻ | Occurs with a high proton-motive force and a highly reduced ubiquinone pool, for example when succinate accumulates in ischemia and is re-oxidized on reperfusion |
| NADPH oxidases (NOX1–5, DUOX1–2) | Plasma and endosomal membranes, phagosomes | O₂•⁻ (NOX2), H₂O₂ (NOX4, DUOX) | Dedicated ROS producers. NOX2 drives the neutrophil respiratory burst; DUOX supports thyroid hormone synthesis |
| ER oxidative folding (ERO1–PDI) | ER lumen | H₂O₂ | Forming protein disulfide bonds transfers electrons to O₂ |
| Peroxisomal oxidases | Peroxisomes | H₂O₂ | Fatty acid β-oxidation and amino acid oxidases; catalase is co-located |
| Xanthine oxidoreductase | Cytosol | O₂•⁻, H₂O₂ | Purine catabolism; contributes in ischemia–reperfusion |
| Monoamine oxidases | Outer mitochondrial membrane | H₂O₂ | Neurotransmitter metabolism |
| Cytochromes P450 and microsomal electron transfer | ER | O₂•⁻, H₂O₂ | Uncoupled catalytic cycles |
| Uncoupled nitric oxide synthase | Cytosol | O₂•⁻ | Occurs when the cofactor tetrahydrobiopterin or the substrate arginine is limiting |
| Lipoxygenases and cyclooxygenases | Cytosol and membranes | Lipid radicals and peroxides | Enzymatic lipid oxidation |
| Redox-cycling xenobiotics | Various | O₂•⁻ | Paraquat, menadione, doxorubicin, nitrofurantoin repeatedly accept and donate electrons |
| Radiation | Water throughout the cell | •OH | Ionizing radiation splits water; UV produces additional species |
| Phagocyte peroxidases | Phagosomes, extracellular space | HOCl, other oxidants | Myeloperoxidase and eosinophil peroxidase |

**Quantitative caution.** An older, widely repeated estimate holds that 1–2% of consumed O₂ becomes superoxide. Later work suggests the fraction is lower and varies strongly with tissue, substrate, and respiratory state, so treat any single percentage as approximate.

**Regulation of mitochondrial ROS.** Mild uncoupling by uncoupling proteins lowers the proton-motive force and is reported to reduce superoxide production. Nicotinamide nucleotide transhydrogenase uses the proton gradient to regenerate NADPH in the matrix. Both are examples of coupling energy metabolism to redox control.

### Part 3: Molecular Damage and Reversible Redox Modifications

#### Damage to Major Biomolecules

| Target | Lesions and markers | Consequences | Repair or clearance |
| --- | --- | --- | --- |
| DNA (nuclear and mitochondrial) | 8-oxo-7,8-dihydroguanine (8-oxoG), thymine glycol, abasic sites, strand breaks | 8-oxoG can mispair with adenine, causing G→T transversions; strand breaks activate the DNA damage response | Base excision repair (OGG1 removes 8-oxoG; MUTYH removes adenine opposite 8-oxoG); MTH1 (NUDT1) sanitizes oxidized nucleotides in the free pool |
| Lipids | Peroxidized polyunsaturated phospholipids; breakdown products 4-hydroxynonenal (4-HNE) and malondialdehyde (MDA); F₂-isoprostanes | Altered membrane structure and permeability; reactive aldehydes form protein adducts | Glutathione peroxidase 4 reduces phospholipid hydroperoxides; aldehyde dehydrogenases and glutathione S-transferases detoxify aldehydes |
| Proteins | Carbonylation (irreversible), cysteine and methionine oxidation, tyrosine nitration and dityrosine cross-links, iron–sulfur cluster damage | Loss of function, aggregation, and enzyme inactivation (for example aconitase) | Methionine sulfoxide reductases; proteasomal degradation of oxidized proteins; autophagy |
| Metabolites and cofactors | Oxidized glutathione, oxidized nucleotides, depleted NADPH | Loss of reducing capacity | Glutathione reductase; NADPH regeneration |

Mitochondrial DNA is often described as especially vulnerable because of its proximity to ROS production sites. The degree of this vulnerability is debated.

#### The Cysteine Oxidation Ladder

Cysteine is both the main target and the main sensor of H₂O₂. The extent and reversibility of oxidation determine whether the outcome is signaling or damage.

| Modification | Chemical form | Reversible? | Typical reversal or role |
| --- | --- | --- | --- |
| Thiolate | –S⁻ (the reactive, deprotonated form) | n/a | Starting state; low-pKa cysteines are the reactive sensors |
| Sulfenic acid | –SOH | Yes | Reduced by thioredoxin, glutaredoxin, or glutathione; intermediate in most further reactions |
| Disulfide (intra- or intermolecular) | –S–S– | Yes | Thioredoxin and glutaredoxin systems |
| S-glutathionylation | –S–SG | Yes | Glutaredoxin; protects cysteines from irreversible oxidation |
| S-nitrosylation | –S–NO | Yes | Denitrosylases (for example thioredoxin system); linked to nitric oxide signaling |
| Sulfinic acid | –SO₂H | Mostly irreversible | Exception: sulfiredoxin reduces hyperoxidized 2-Cys peroxiredoxins in an ATP-dependent reaction |
| Sulfonic acid | –SO₃H | Irreversible | Damage marker; protein is usually degraded |

### Part 4: Antioxidant Defense Systems

#### Core Enzymatic Reactions

Superoxide dismutase (SOD):

$$2\,\text{O}_2^{\bullet-} + 2\,\text{H}^+ \rightarrow \text{H}_2\text{O}_2 + \text{O}_2$$

Catalase:

$$2\,\text{H}_2\text{O}_2 \rightarrow 2\,\text{H}_2\text{O} + \text{O}_2$$

Glutathione peroxidase (GPX):

$$\text{H}_2\text{O}_2 + 2\,\text{GSH} \rightarrow 2\,\text{H}_2\text{O} + \text{GSSG}$$

Glutathione reductase (GSR), which regenerates the reduced form using NADPH:

$$\text{GSSG} + \text{NADPH} + \text{H}^+ \rightarrow 2\,\text{GSH} + \text{NADP}^+$$

#### Enzyme Systems

| System | Members | Location | Function |
| --- | --- | --- | --- |
| Superoxide dismutases | SOD1 (Cu/Zn), SOD2 (Mn), SOD3 (extracellular Cu/Zn) | SOD1: cytosol, nucleus, mitochondrial intermembrane space; SOD2: mitochondrial matrix; SOD3: extracellular matrix | Convert O₂•⁻ to H₂O₂ at near diffusion-limited rates. SOD1 needs the copper chaperone CCS |
| Catalase | CAT | Mainly peroxisomes (also abundant in erythrocytes and liver) | Heme enzyme that decomposes H₂O₂ with very high capacity but low affinity, so it matters most at high H₂O₂ |
| Glutathione peroxidases | GPX1–8 | Cytosol, mitochondria, plasma, membranes | Reduce H₂O₂ and organic hydroperoxides using GSH. Several members contain selenocysteine (GPX1–4, and GPX6 in humans). GPX4 reduces phospholipid hydroperoxides in membranes |
| Peroxiredoxins | PRDX1–6 | All compartments | Abundant thiol peroxidases with very fast reactions with H₂O₂. Typical 2-Cys members (PRDX1–4) are reduced by thioredoxin; PRDX6 uses glutathione. Can be hyperoxidized and also act as redox signal relays |
| Thioredoxin system | Thioredoxins (TXN in cytosol, TXN2 in mitochondria), thioredoxin reductases (TXNRD1–3, selenoproteins), NADPH | Cytosol, mitochondria | Reduces peroxiredoxins, ribonucleotide reductase, methionine sulfoxide reductases; binds and regulates the kinase ASK1 |
| Glutathione system | GCLC and GCLM (glutamate–cysteine ligase), GSS, GSR, glutaredoxins (GLRX), glutathione S-transferases (GSTs) | Cytosol and mitochondria | Synthesizes and recycles GSH, deglutathionylates proteins, and conjugates electrophiles for export |
| Heme oxygenase | HMOX1 (inducible), HMOX2 | ER | Converts heme to biliverdin, carbon monoxide, and iron; biliverdin reductase then makes bilirubin, a lipophilic antioxidant. Released iron must be buffered by ferritin |
| NAD(P)H quinone oxidoreductase 1 | NQO1 | Cytosol | Two-electron reduction of quinones, avoiding the semiquinone radicals produced by one-electron reduction |
| Sulfiredoxin | SRXN1 | Cytosol and mitochondria | Reduces hyperoxidized 2-Cys peroxiredoxins |
| Methionine sulfoxide reductases | MSRA, MSRB1–3 | Various | Repair oxidized methionine residues |

#### Glutathione in Detail

- **Structure:** the tripeptide γ-glutamyl-cysteinyl-glycine. Cellular concentrations are commonly reported in the low millimolar range, with the reduced form (GSH) overwhelmingly predominant and oxidized glutathione disulfide (GSSG) usually well below a few percent of the total.
- **Synthesis:** GCL (GCLC catalytic subunit, GCLM modifier subunit) joins glutamate and cysteine and is rate-limiting and feedback-inhibited by GSH; glutathione synthetase (GSS) adds glycine. Cysteine supply is the usual limiting substrate.
- **Cysteine sources:** import of cystine through system xc⁻ (the SLC7A11–SLC3A2 transporter) followed by reduction to cysteine; the transsulfuration pathway in some tissues (for example liver); and breakdown of extracellular glutathione through the γ-glutamyl cycle.
- **Functions:** a substrate for GPX; an electron donor for glutaredoxins and peroxiredoxin 6; a conjugation partner for electrophiles via GSTs (the products are exported, for example by MRP1); a buffer that protects protein thiols through S-glutathionylation.
- **Redox couple:** the 2GSH/GSSG couple is used to estimate the cell's thiol redox state (see Part 10).

#### Sources of NADPH

All reducing systems above depend on NADPH, which cells keep far more reduced than NAD⁺.

| Pathway | Enzymes | Compartment |
| --- | --- | --- |
| Pentose phosphate pathway (oxidative branch) | Glucose-6-phosphate dehydrogenase (G6PD), 6-phosphogluconate dehydrogenase (PGD) | Cytosol |
| Malic enzyme | ME1 | Cytosol |
| Isocitrate dehydrogenases | IDH1 (cytosol, peroxisome), IDH2 (mitochondria) | Cytosol and mitochondria |
| Nicotinamide nucleotide transhydrogenase | NNT | Inner mitochondrial membrane (uses the proton gradient) |
| One-carbon (folate) metabolism | MTHFD1, MTHFD2, ALDH1L2 | Cytosol and mitochondria |

#### Non-Enzymatic Antioxidants

| Compound | Phase | Action |
| --- | --- | --- |
| Ascorbate (vitamin C) | Aqueous | Donates electrons to radicals; regenerates vitamin E; recycled by glutathione and enzymes |
| α-Tocopherol (vitamin E) | Lipid membranes | Chain-breaking antioxidant that donates a hydrogen atom to lipid peroxyl radicals |
| Ubiquinol (reduced coenzyme Q) | Lipid membranes | Radical-trapping antioxidant, also regenerates vitamin E |
| Carotenoids | Lipid | Quench singlet oxygen |
| Uric acid | Plasma | Scavenges radicals; humans lack uricase and have relatively high levels |
| Bilirubin | Lipophilic | Product of heme degradation; reported to scavenge peroxyl radicals |
| Ergothioneine | Various | Dietary thiol imported by the transporter OCTN1; roles are still being defined |

Many dietary polyphenols show strong antioxidant activity in test tubes but low direct activity in tissues. Reported benefits are often attributed to indirect effects such as NRF2 activation, which remains debated.

#### Metal Homeostasis

Ferritin stores iron in a redox-inactive form (ferritin heavy chain has ferroxidase activity); transferrin transports iron; ceruloplasmin oxidizes iron and handles copper; metallothioneins bind zinc and copper; ferroportin exports iron under hepcidin control. Together they limit Fenton chemistry.

#### Compartmentalization of Redox State

Redox conditions differ by organelle. Using genetically encoded roGFP sensors, studies have reported glutathione redox potentials of roughly −320 to −260 mV in the cytosol, somewhat similar values in the mitochondrial matrix, and a much more oxidizing environment in the ER lumen (roughly −230 to −170 mV). [Unverified] These are approximate ranges, and published values depend on the sensor, calibration, and cell type. The more oxidizing ER environment supports disulfide bond formation in secreted and membrane proteins.

### Part 5: Redox Signaling (Eustress)

H₂O₂ acts as a second messenger when produced locally and briefly. Growth factors (EGF, PDGF, insulin) and antigen receptors can activate NADPH oxidases, producing H₂O₂ near the receptor.

**Targets.** The classic targets are protein tyrosine phosphatases and phosphatase-like enzymes whose catalytic cysteine is a low-pKa thiolate:

- PTP1B (catalytic Cys215) is reversibly oxidized, which temporarily inhibits dephosphorylation and thereby amplifies kinase signaling.
- PTEN is inactivated by a disulfide bond between Cys124 and Cys71.
- Kinases and transcription factors with reactive cysteines are also regulated.

**Why specificity is possible.** The reactive cysteines have a locally lowered pKa (for example the catalytic cysteine of PTP1B is reported to be around 5.5, compared with about 8.5 for a typical cysteine) and are positioned to bind H₂O₂. This selectivity is partly kinetic, as described in Part 1.

**Peroxiredoxins as gatekeepers and relays.** Because peroxiredoxins consume most H₂O₂ so quickly, signaling requires local relief of that sink. The **floodgate model** proposes that peroxiredoxin hyperoxidation near an H₂O₂ source transiently inactivates it, permitting local H₂O₂ to accumulate. Peroxiredoxins can also transmit oxidation directly to partner proteins. For example, peroxiredoxin 2 has been reported to form disulfide-linked complexes with the transcription factor STAT3, and in yeast the peroxidase Gpx3 (Orp1) relays H₂O₂ signals to the transcription factor Yap1.

**Thioredoxin–ASK1.** Reduced thioredoxin binds and inhibits the kinase ASK1 (apoptosis signal-regulating kinase 1). When thioredoxin is oxidized, ASK1 is released and activates the JNK and p38 stress kinases, linking oxidative load to stress signaling and cell death decisions.

### Part 6: The KEAP1–NRF2 Pathway

**NRF2** (nuclear factor erythroid 2–related factor 2, gene *NFE2L2*) is a transcription factor of the CNC-bZIP family that is the master regulator of antioxidant and detoxification gene expression. **KEAP1** (Kelch-like ECH-associated protein 1) is its negative regulator.

#### Domain Architecture

| Protein | Domain | Function |
| --- | --- | --- |
| NRF2 (about 600 amino acids) | Neh2 | N-terminal; contains the high-affinity **ETGE** and low-affinity **DLG** motifs that bind KEAP1, and lysines targeted for ubiquitination |
|  | Neh1 | CNC-bZIP; DNA binding and dimerization with small MAF proteins |
|  | Neh3, Neh4, Neh5 | Transactivation domains |
|  | Neh6 | Serine-rich degron recognized by β-TrCP after GSK-3 phosphorylation (KEAP1-independent degradation) |
|  | Neh7 | Binds RXRα, which can repress NRF2 |
| KEAP1 (about 620 amino acids) | BTB | Homodimerization and binding to CUL3 |
|  | Intervening region (IVR) | Cysteine-rich; contains key stress sensors |
|  | Kelch (double glycine repeat) | Binds the ETGE and DLG motifs of NRF2 |

#### Step-by-Step Mechanism

1. **Basal state.** A KEAP1 dimer binds one NRF2 molecule through two sites (the "hinge and latch" model: ETGE binds strongly, DLG binds weakly). This positions NRF2 lysines for ubiquitination by the **CUL3–RBX1** E3 ligase. NRF2 is degraded by the proteasome with a reported half-life of roughly 10–30 minutes, so levels stay low.
2. **Stress sensing.** Electrophiles and oxidants covalently modify reactive cysteines on KEAP1 (frequently cited sensors include C151 in the BTB domain and C273 and C288 in the IVR; the "cysteine code" hypothesis proposes that different stressors modify different cysteines).
3. **Loss of ubiquitination.** The modification alters KEAP1 conformation so that NRF2 is no longer efficiently ubiquitinated. In a commonly described model, KEAP1 is occupied by NRF2 that is not degraded, so newly synthesized NRF2 escapes.
4. **Accumulation and nuclear entry.** NRF2 accumulates and moves into the nucleus.
5. **DNA binding.** NRF2 heterodimerizes with a small MAF protein (MAFF, MAFG, or MAFK) and binds the **antioxidant response element (ARE)**, also called the electrophile response element, with a core sequence approximately 5′-TGACnnnGC-3′ (sequence context varies).
6. **Transcription.** Target genes are activated (see table).
7. **Resolution.** As redox balance returns, KEAP1 cysteines are reduced or KEAP1 is replaced by new protein, and NRF2 degradation resumes. NRF2 also induces negative regulators and competing factors (for example BACH1 is displaced when heme accumulates), contributing to feedback.

```mermaid
flowchart TD
    B["Basal: KEAP1 dimer binds NRF2 through ETGE and DLG motifs"] --> U["CUL3-RBX1 ubiquitinates NRF2"]
    U --> D["Proteasomal degradation, half-life roughly 10-30 min"]
    S["Stress: oxidants or electrophiles modify KEAP1 cysteines (C151, C273, C288)"] --> K["KEAP1 conformation changes, NRF2 ubiquitination impaired"]
    P["Non-canonical: phosphorylated p62 sequesters KEAP1"] --> K
    K --> A["Newly synthesized NRF2 accumulates"]
    A --> N["Nuclear translocation"]
    N --> M["Heterodimer with small MAF protein"]
    M --> ARE["Binds ARE in target gene promoters"]
    ARE --> G["Antioxidant, detoxification, NADPH-generating and iron-handling genes induced"]
    G --> R["Redox balance restored, KEAP1 resumes NRF2 degradation"]
    R --> B
```

#### NRF2 Target Genes

| Functional group | Representative genes | Role |
| --- | --- | --- |
| Glutathione synthesis and use | *GCLC*, *GCLM*, *GSR*, *GPX2*, *GSTA/M/P* family, *SLC7A11* | Raise GSH synthesis and recycling; supply cystine; conjugate electrophiles |
| Thioredoxin system and peroxiredoxins | *TXN*, *TXNRD1*, *PRDX1*, *SRXN1* | Peroxide detoxification and protein repair |
| Detoxification (phase II) | *NQO1*, *UGT1A* family, *AKR1B* and *AKR1C* families | Conjugation and reduction of xenobiotics and reactive aldehydes |
| Heme and iron handling | *HMOX1*, *FTH1*, *FTL* | Heme degradation and iron storage |
| NADPH generation | *G6PD*, *PGD*, *ME1*, *IDH1* | Maintain reducing power |
| Drug and conjugate export | *ABCC1*, *ABCG2* (efflux transporters) | Remove conjugates; also contribute to drug resistance |
| Proteostasis and autophagy | *SQSTM1* (p62), proteasome subunit genes | Clearance of damaged proteins; positive feedback with KEAP1 |

NRF2 also influences inflammation, metabolism, and stem cell function. Several hundred genes are reported as direct or indirect targets, and the program differs by cell type.

#### Additional Regulation of NRF2

- **p62-mediated (non-canonical) activation.** Phosphorylation of p62/SQSTM1 on S349 (human numbering) increases its affinity for the KEAP1 Kelch domain. p62 competes with NRF2 and also directs KEAP1 to autophagic degradation, so NRF2 accumulates. This can occur when autophagy is impaired.
- **Other KEAP1-binding competitors** have been reported (for example PALB2 and DPP3), with context-dependent importance.
- **KEAP1-independent degradation.** GSK-3-phosphorylated NRF2 is recognized by β-TrCP–CUL1 through the Neh6 domain.
- **BACH1** competes with NRF2 for ARE sites and is displaced by heme, allowing *HMOX1* induction.
- **Transcriptional control of NFE2L2.** Oncogenic signaling (reported for KRAS, BRAF, and MYC) increases *NFE2L2* transcription.
- **ER stress link.** The ER stress kinase PERK has been reported to phosphorylate NRF2 and promote its release from KEAP1.

#### Pharmacological and Disease Relevance

| Agent or condition | Notes |
| --- | --- |
| Sulforaphane (dietary isothiocyanate), tert-butylhydroquinone | Widely used experimental electrophilic NRF2 activators |
| Dimethyl fumarate | An electrophile approved for relapsing multiple sclerosis; NRF2 activation is one reported mechanism but not necessarily the only one |
| Omaveloxolone | A semisynthetic triterpenoid NRF2 activator reported to be approved (2023) for Friedreich ataxia |
| Bardoxolone methyl | A related triterpenoid; a phase 3 trial in advanced diabetic kidney disease was stopped early because of increased heart failure events (reported) |
| KEAP1 or *NFE2L2* mutations in cancer | Loss-of-function *KEAP1* and gain-of-function *NFE2L2* mutations occur in a sizable fraction of some lung cancers and lead to constitutive NRF2 activity, which is associated with therapy resistance |
| Fumarate hydratase loss | Accumulated fumarate chemically modifies (succinates) KEAP1 cysteines, activating NRF2 (reported in hereditary leiomyomatosis and renal cell cancer) |

### Part 7: Other Redox-Responsive Pathways

| Pathway | Redox link | Main effects |
| --- | --- | --- |
| FOXO transcription factors (for example FOXO3) | Oxidative stress activates them via JNK and MST1 and through SIRT1 | Induce *SOD2*, *CAT*, and DNA repair and arrest genes |
| p53 | Activated by oxidative DNA damage | Low levels induce antioxidant genes (for example *GPX1*, *SESN1/2*, *TIGAR*); high levels induce pro-oxidant and pro-apoptotic genes. Dual role |
| HIF-1α | ROS can inhibit prolyl hydroxylases that mark HIF for degradation | Metabolic reprogramming and mitophagy gene induction (for example *BNIP3*) |
| NF-κB | IKK and upstream components are redox-sensitive | Pro-survival and inflammatory gene expression; effects of ROS can be activating or inhibitory depending on context |
| ASK1–JNK/p38 | Released from thioredoxin when it is oxidized | Stress kinase signaling that can lead to apoptosis |
| Integrated stress response (ISR) | Kinases (GCN2, PERK, HRI, PKR) phosphorylate eIF2α, reducing general translation and increasing translation of ATF4 | ATF4 induces genes for amino acid transport, glutathione synthesis, and also *CHAC1* (which degrades glutathione) |
| Heat shock factor 1 (HSF1) | Oxidants cause protein misfolding | Induces chaperones that protect oxidized proteins |
| PGC-1α, SIRT3 | Respond to metabolic and ROS signals | Promote mitochondrial biogenesis and antioxidant gene expression; SIRT3 deacetylates and activates SOD2 and IDH2 (reported) |
| NRF1 (NFE2L1) and related CNC factors | Respond to proteotoxic and some oxidative stress | Control proteasome and antioxidant genes |
| Bacterial OxyR and SoxRS | Direct oxidation of the sensor protein | See Part 12 |

### Part 8: Oxidative Stress and Cell Fate

#### Dose–Response Concept

The cellular outcome depends on the *level, duration, location,* and *species* of oxidant relative to defense capacity. This pattern is qualitative, and thresholds vary with cell type, metabolic state, and context.

```mermaid
flowchart TD
    L["Oxidant load relative to defense capacity"] --> E{"Level"}
    E -->|"Low, controlled"| S1["Eustress: redox signaling, proliferation, differentiation"]
    E -->|"Mild increase"| S2["Adaptive response: NRF2, FOXO, hormesis"]
    E -->|"Moderate, damage accumulating"| S3["DNA damage response, cell cycle arrest, senescence, mitophagy"]
    E -->|"High"| S4["Apoptosis: mitochondrial permeabilization, ASK1-JNK/p38, p53"]
    E -->|"Overwhelming or specific context"| S5["Necrosis-type deaths: MPT-driven necrosis, parthanatos, ferroptosis, necroptosis"]
```

#### Crosstalk with Cell Death and Related Programs

Each row includes a short refresher on the death or stress program, since the interactions assume it.

| Program (refresher) | Interaction with oxidative stress |
| --- | --- |
| Intrinsic apoptosis: caspase-dependent death triggered by mitochondrial outer membrane permeabilization and release of cytochrome c | ROS oxidize the mitochondrial lipid cardiolipin, promote permeability transition, and activate ASK1–JNK/p38 and p53, all favoring apoptosis. Very high oxidation can also inactivate caspases (their catalytic cysteine is redox-sensitive), shifting death toward necrosis (reported) |
| Mitochondrial permeability transition (MPT) necrosis: opening of a large inner-membrane pore (regulated by cyclophilin D) after calcium overload, causing energy collapse and swelling | ROS and calcium synergize to open the pore; this is a central mechanism in ischemia–reperfusion injury |
| Parthanatos: cell death driven by overactivation of the DNA repair enzyme PARP1, depleting NAD⁺ and releasing the mitochondrial factor AIF | Oxidative DNA damage is a major trigger of PARP1 hyperactivation |
| Ferroptosis: iron-dependent death from peroxidation of polyunsaturated phospholipids when glutathione and GPX4-based defenses fail | The core of ferroptosis is oxidative: cystine import, glutathione, and GPX4 are central, and NRF2 target genes (*SLC7A11*, *FTH1*, *GCLC*) influence sensitivity |
| Necroptosis: regulated lytic death executed by the kinases RIPK1 and RIPK3 and the pseudokinase MLKL | Mitochondrial ROS have been reported to promote RIPK1 activation in some systems; effects are context-dependent |
| Pyroptosis and inflammasomes: gasdermin-pore death downstream of inflammasome activation, with release of IL-1β | Mitochondrial ROS and oxidized mitochondrial DNA have been reported to promote NLRP3 inflammasome activation, though mechanisms are debated |
| Autophagy and mitophagy: lysosomal degradation of cell components or damaged mitochondria | Oxidative damage induces mitophagy (for example the PINK1–Parkin pathway). H₂O₂ oxidizes the protease ATG4 (reported), which influences LC3 lipidation. p62 links autophagy to NRF2 through KEAP1 |
| Cellular senescence: stable cell-cycle arrest | Persistent ROS and DNA damage reinforce each other and can maintain senescence |
| Unfolded protein response and heat shock response | ER oxidative folding generates H₂O₂, and oxidants cause protein misfolding, linking oxidative stress to proteostasis pathways |

### Part 9: Physiology and Disease

| Context | Summary |
| --- | --- |
| Innate immunity | NADPH oxidase 2 drives the respiratory burst. Loss-of-function mutations in its subunits (for example *CYBB*, *CYBA*, *NCF1*, *NCF2*, *NCF4*) cause chronic granulomatous disease, with recurrent infections, showing that ROS are required for host defense |
| Hemolytic anemia | G6PD deficiency (X-linked) reduces NADPH in red blood cells, limiting glutathione regeneration; oxidants (fava beans, primaquine, some other drugs, infections) can cause hemolysis |
| Drug toxicity | Acetaminophen overdose depletes glutathione, and N-acetylcysteine is the standard antidote |
| Ischemia–reperfusion injury | Succinate accumulates during ischemia, and on reperfusion reverse electron transport at complex I produces a ROS burst (reported); xanthine oxidase and permeability transition contribute. Antioxidant clinical trials have had mixed results |
| Neurodegeneration | Neurons have high oxygen consumption and lipid-rich membranes. *SOD1* mutations cause some familial amyotrophic lateral sclerosis, mainly through a toxic gain of function rather than loss of dismutase activity. *PINK1*, *PRKN*, and *PARK7* (DJ-1) mutations cause Parkinson disease; frataxin deficiency causes Friedreich ataxia with impaired iron–sulfur cluster biogenesis. Whether oxidative damage is a primary cause or a consequence in sporadic disease is debated |
| Cardiovascular disease | Oxidized LDL contributes to atherosclerosis; NADPH oxidases and uncoupled nitric oxide synthase impair vascular function |
| Metabolic disease | Hyperglycemia increases mitochondrial ROS in some models; pancreatic β-cells are reported to have low expression of some antioxidant enzymes. The causal weight of oxidative stress in diabetic complications is debated |
| Cancer | Dual role. Tumor cells often have high ROS (supporting proliferative signaling and mutation) and also upregulate antioxidant and NADPH-producing systems (frequently through NRF2) to survive. Radiotherapy and many chemotherapies work partly by generating ROS. Antioxidant supplements have raised concerns: β-carotene increased lung cancer incidence in smokers in large trials (ATBC and CARET), and vitamin E increased prostate cancer risk in the SELECT trial. In mouse models, antioxidants such as N-acetylcysteine accelerated lung tumor progression and increased melanoma metastasis (reported) |
| Aging | The free radical and mitochondrial theories of aging proposed that accumulated oxidative damage drives aging. The evidence is mixed: some interventions that raise antioxidant enzymes do not extend lifespan, long-lived species can show high oxidative damage, and mild ROS elevations extend lifespan in some model organisms (the mitohormesis idea). [Inference] Altered redox signaling may be as important as accumulated damage |
| Exercise | Exercise generates ROS that function as signals for adaptation; some human studies reported that high-dose antioxidant supplements blunt training adaptations, but results are not consistent |
| Lung and eye | Prolonged hyperoxia in preterm infants contributes to bronchopulmonary dysplasia and retinopathy; cigarette smoke is a source of oxidants in chronic lung disease |
| Radiation | Water radiolysis generates the hydroxyl radical; thiol-containing radioprotectors (for example amifostine) scavenge it |

### Part 10: Quantitative Analysis

#### Glutathione Redox Potential

The reduction potential of the glutathione couple, $E_h$, follows from the Nernst equation:

$$E_h = E_0' - \frac{RT}{2F}\ln\frac{[\text{GSH}]^2}{[\text{GSSG}]}$$

Here $R$ is the gas constant (8.314 J·mol⁻¹·K⁻¹), $T$ is absolute temperature, $F$ is the Faraday constant (96485 C·mol⁻¹), and $E_0'$ is the standard potential of the couple. A commonly cited value is $E_0' = -240$ mV at pH 7.0, and it shifts by roughly −60 mV per unit increase in pH. At 37 °C (310.15 K), $RT/2F \approx 13.36$ mV.

Because [GSH] appears squared, $E_h$ depends more steeply on GSH than on GSSG. A tenfold rise in GSSG at constant GSH shifts $E_h$ by about +30.8 mV, while a tenfold fall in GSH at constant GSSG shifts it by about +61.5 mV.

**Worked example.** Hold total glutathione equivalents ($[\text{GSH}] + 2[\text{GSSG}]$) at 5.0 mM and vary the oxidized fraction (illustrative values, pH 7.0 assumed):

| State | [GSH] (mM) | [GSSG] (mM) | GSH:GSSG | $E_h$ (mV) |
| --- | --- | --- | --- | --- |
| Basal | 5.0 | 0.005 | 1000:1 | −261.5 |
| Mild oxidative stress | 4.8 | 0.1 | 48:1 | −220.4 |
| Severe oxidative stress | 4.0 | 0.5 | 8:1 | −194.0 |

Calculation for the basal row: $[\text{GSH}]^2/[\text{GSSG}] = (5\times10^{-3})^2/(5\times10^{-6}) = 5$ M, so $E_h = -240 - 13.36\times\ln 5 = -240 - 21.5 = -261.5$ mV.

[Unverified] A published hypothesis proposed that approximate $E_h$ values near −240 mV favor proliferation, near −200 mV differentiation, and near −170 mV apoptosis. I cannot verify that these values generalize across cell types, and they should be treated as a conceptual guide, not thresholds.

#### Superoxide Dismutase Efficiency

Spontaneous dismutation of superoxide is second order, with a rate constant on the order of 5×10⁵ M⁻¹ s⁻¹ at neutral pH (approximate). SOD is reported to have a rate constant near 2×10⁹ M⁻¹ s⁻¹.

**Worked example** (illustrative concentrations). Suppose $[\text{O}_2^{\bullet-}] = 1\times10^{-10}$ M and $[\text{SOD}] = 1\times10^{-5}$ M.

- Pseudo-first-order rate of SOD: $k'_{\text{SOD}} = k_{\text{SOD}}[\text{SOD}] = (2\times10^{9})(1\times10^{-5}) = 2\times10^{4}$ s⁻¹, giving a half-life of $\ln 2 / k' \approx 35$ µs.
- Instantaneous apparent first-order rate of spontaneous dismutation: $2k[\text{O}_2^{\bullet-}] = 2(5\times10^{5})(1\times10^{-10}) = 1\times10^{-4}$ s⁻¹, giving a half-life of about 6900 s (roughly 1.9 hours).

SOD therefore accelerates removal by a factor of about $2\times10^{8}$ under these conditions. Together with fast competing reactions (for example with nitric oxide or iron–sulfur clusters), this explains why steady-state superoxide levels are kept very low.

#### Steady-State H₂O₂ and Peroxiredoxin Inactivation

[Inference] A minimal model treats H₂O₂ production as a constant rate $P$ and removal as dominated by peroxiredoxin:

$$[\text{H}_2\text{O}_2]_{ss} = \frac{P}{k\,[\text{PRX}]}$$

**Worked example** (illustrative, not measured): $P = 1\times10^{-6}$ M s⁻¹, $k = 1\times10^{7}$ M⁻¹ s⁻¹, $[\text{PRX}] = 10$ µM. Then $k[\text{PRX}] = 100$ s⁻¹ and $[\text{H}_2\text{O}_2]_{ss} = 1\times10^{-8}$ M = 10 nM. If 90% of the peroxiredoxin is hyperoxidized (leaving 1 µM active), $k[\text{PRX}] = 10$ s⁻¹ and $[\text{H}_2\text{O}_2]_{ss}$ rises to 100 nM. This tenfold change illustrates the floodgate idea. The model ignores other sinks, diffusion, and peroxiredoxin recycling limits, and I cannot verify parameter values for a specific cell.

#### Relative Gene Expression (RT-qPCR)

NRF2 activity is commonly assessed by target gene induction using the comparative cycle-threshold method:

$$\text{Fold change} = 2^{-\Delta\Delta C_t}, \quad \Delta\Delta C_t = (C_{t,\text{target}} - C_{t,\text{ref}})_{\text{treated}} - (C_{t,\text{target}} - C_{t,\text{ref}})_{\text{control}}$$

This assumes roughly 100% amplification efficiency for both primer pairs.

**Example: Analysis Script**

```python
import math

# Part A: glutathione redox potential (Nernst), illustrative concentrations
R, F, T = 8.314, 96485, 310.15   # J/(mol K), C/mol, K (37 C)
E0 = -240.0                      # mV, commonly cited E0' for 2GSH/GSSG at pH 7.0

def eh_mV(gsh_mM, gssg_mM):
    gsh, gssg = gsh_mM * 1e-3, gssg_mM * 1e-3
    return E0 - (R * T / (2 * F)) * 1000 * math.log(gsh**2 / gssg)

states = {
    "Basal":     (5.0, 0.005),
    "Mild OS":   (4.8, 0.1),
    "Severe OS": (4.0, 0.5),
}
for name, (gsh, gssg) in states.items():
    print(f"{name:<10} GSH={gsh:4.1f} mM  GSSG={gssg:5.3f} mM  "
          f"GSH:GSSG={gsh/gssg:6.0f}:1  Eh={eh_mV(gsh, gssg):7.1f} mV")

print()

# Part B: 2^-ddCt for NRF2 target genes after an NRF2 activator (illustrative Ct values)
ref_ctrl, ref_trt = 18.0, 18.1
data = {
    "HMOX1": (27.0, 23.0),
    "NQO1":  (24.0, 21.6),
    "GCLC":  (25.0, 23.4),
}
for gene, (ct_ctrl, ct_trt) in data.items():
    ddct = (ct_trt - ref_trt) - (ct_ctrl - ref_ctrl)
    print(f"{gene:<6} ddCt = {ddct:5.1f}  fold = {2 ** (-ddct):5.1f}")

print()

# Part C: steady-state H2O2 with and without PRX inactivation (illustrative)
P = 1e-6   # M/s production
k = 1e7    # M^-1 s^-1
for label, prx in {"Active PRX": 10e-6, "90% PRX hyperoxidized": 1e-6}.items():
    print(f"{label:<22} [H2O2]ss = {P / (k * prx) * 1e9:6.1f} nM")
```

**Output** (expected, calculated by hand from the formulas, not executed; all input values are illustrative placeholders):

```plaintext
Basal      GSH= 5.0 mM  GSSG=0.005 mM  GSH:GSSG=  1000:1  Eh= -261.5 mV
Mild OS    GSH= 4.8 mM  GSSG=0.100 mM  GSH:GSSG=    48:1  Eh= -220.4 mV
Severe OS  GSH= 4.0 mM  GSSG=0.500 mM  GSH:GSSG=     8:1  Eh= -194.0 mV

HMOX1  ddCt =  -4.1  fold =  17.1
NQO1   ddCt =  -2.5  fold =   5.7
GCLC   ddCt =  -1.7  fold =   3.2

Active PRX             [H2O2]ss =   10.0 nM
90% PRX hyperoxidized  [H2O2]ss =  100.0 nM
```

**Interpretation:** A shift from 1000:1 to 8:1 in the GSH:GSSG ratio raises $E_h$ by roughly 67 mV, even though total glutathione equivalents are unchanged. The NRF2 activator induces *HMOX1* most strongly (about 17-fold), *NQO1* moderately, and *GCLC* weakly, a graded pattern that is common but depends on cell type and compound. Loss of peroxiredoxin activity raises steady-state H₂O₂ proportionally in this simplified model.

### Part 11: Measurement and Experimental Toolkit

#### Assays and Probes

| Method | What it reports | Strengths and limitations |
| --- | --- | --- |
| DCFH-DA / H2DCFDA (dichlorofluorescein) | General oxidant-sensitive fluorescence | Convenient but not specific for H₂O₂: oxidation depends on peroxidases, metals, and light, and the probe itself can redox cycle. Use only as a rough indicator, never as sole evidence |
| Dihydroethidium (DHE) and MitoSOX Red | Superoxide | The specific product (2-hydroxyethidium) overlaps spectrally with non-specific ethidium; HPLC separation is recommended and low probe concentrations reduce artifacts |
| Amplex Red with horseradish peroxidase | Extracellular H₂O₂ release | Sensitive; measures only what leaves cells |
| Genetically encoded sensors (HyPer7, roGFP2-Orp1 for H₂O₂; Grx1-roGFP2 for glutathione redox potential) | Compartment-specific H₂O₂ or glutathione redox state | Ratiometric and targetable to organelles; require calibration with oxidant and reductant, and some sensors (earlier HyPer versions) are pH-sensitive |
| Electron paramagnetic resonance (EPR) with spin traps or probes | Free radicals | Most direct detection of radicals; requires specialized equipment, and spin adducts can decay |
| GSH/GSSG by LC-MS or recycling assay | Glutathione pool and redox state | Samples must be rapidly treated with a thiol-alkylating agent (for example N-ethylmaleimide) to prevent artifactual oxidation during preparation |
| 8-oxo-dG by LC-MS/MS | Oxidative DNA damage | LC-MS/MS is preferred; ELISA methods have reported specificity problems |
| F₂-isoprostanes (GC/LC-MS) | Lipid peroxidation | Considered a reliable in vivo marker of lipid peroxidation |
| TBARS (malondialdehyde) | Lipid peroxidation | Simple but non-specific |
| 4-HNE adducts, protein carbonyls (DNPH derivatization), 3-nitrotyrosine | Protein and lipid damage | Detect accumulated damage, not oxidant flux |
| Redox proteomics (OxICAT, biotin switch, dimedone-based probes for sulfenic acid) | Which cysteines are oxidized | Provides site-specific information; technically demanding |
| Aconitase activity | Superoxide exposure in mitochondria and cytosol | Iron–sulfur cluster is inactivated by superoxide |
| NRF2 activity: nuclear NRF2 (western blot), ARE-luciferase reporter, target gene qPCR (*NQO1*, *HMOX1*, *GCLC*), ChIP-seq | Response magnitude | NRF2 antibodies have well-known specificity problems, and NRF2 migrates at about 95–110 kDa despite a predicted mass near 68 kDa, so validate with knockout or knockdown controls |

#### Common Experimental Manipulations

| Tool | Effect | Notes |
| --- | --- | --- |
| H₂O₂ bolus or glucose oxidase | Exogenous H₂O₂ (glucose oxidase gives a steady flux) | Concentrations and cell density matter because cells consume H₂O₂ quickly |
| Menadione, paraquat, antimycin A, rotenone | Intracellular superoxide or mitochondrial ROS | Each has other effects on metabolism |
| Buthionine sulfoximine (BSO) | Inhibits glutamate–cysteine ligase, depleting GSH | Sensitizes cells to oxidants |
| Auranofin | Inhibits thioredoxin reductase | Also has other targets |
| Sulfasalazine, erastin | Inhibit system xc⁻ | Deplete cystine and glutathione |
| Sulforaphane, tert-butylhydroquinone, dimethyl fumarate | NRF2 activation | Electrophiles with additional effects |
| *NFE2L2* or *KEAP1* knockout or knockdown | Genetic loss or gain of NRF2 activity | Strongest evidence of pathway dependence |
| PEG-catalase | Scavenges extracellular H₂O₂ | Does not enter cells |
| Mitochondria-targeted antioxidants (MitoQ, SkQ1) | Reported to reduce mitochondrial ROS | Can have pro-oxidant and non-antioxidant effects, especially at higher doses |
| SOD mimetics (for example Tempol), N-acetylcysteine, Trolox | Scavenging and reducing agents | Specificity is limited, and N-acetylcysteine has been reported to act partly through sulfur species besides cysteine supply |

#### Pitfalls

- **No single probe is sufficient.** Use at least two independent readouts (oxidant level, redox buffer state, damage markers, response markers) and confirm causality with a genetic or scavenger manipulation.
- **Culture conditions.** Cells grown in air (about 20% O₂) experience higher oxygen than most tissues (roughly 1–10%), which raises baseline ROS. Culture media can generate H₂O₂ on their own (for example through light-exposed components and metal-catalyzed reactions), so include medium-only controls.
- **Sample handling.** Thiols oxidize during extraction unless trapped immediately.
- **Marker versus cause.** Elevated damage markers show that oxidative events occurred, not that they caused a phenotype.
- **Antioxidant specificity.** A scavenger that rescues a phenotype does not prove the involvement of a specific ROS, and an antioxidant that fails to rescue does not exclude it, since delivery and localization matter.
- **Species and cell-type differences** in antioxidant capacity, NRF2 regulation, and sensor expression are substantial.

#### Decision Workflow for Interpreting a Suspected Oxidative Stress Phenotype

```mermaid
flowchart TD
    A["Suspect oxidative stress"] --> B["Measure at least two independent readouts"]
    B --> C["Oxidant level: genetically encoded sensor, HPLC-validated probe, or EPR"]
    B --> D["Redox buffer state: GSH/GSSG with thiol trapping, or roGFP"]
    B --> E["Damage markers: 8-oxo-dG, isoprostanes, 4-HNE, protein carbonyls"]
    B --> F["Response markers: NRF2 targets NQO1, HMOX1, GCLC"]
    C --> G{"Does scavenging or genetic manipulation of the suspected source change the phenotype?"}
    D --> G
    E --> G
    F --> G
    G -->|"Yes"| H["Supports a causal role for the specific oxidant"]
    G -->|"No"| I["Consider off-target effects, compartment mismatch, or a non-redox mechanism"]
```

### Part 12: Comparative Biology

| Organism | Sensor or regulator | Mechanism |
| --- | --- | --- |
| *Escherichia coli* | OxyR (H₂O₂) | Oxidation of cysteines in OxyR forms a disulfide that activates genes such as *katG* (catalase), *ahpCF* (peroxiredoxin), and *dps* (iron sequestration) |
| *E. coli* | SoxR/SoxS (superoxide and redox-cycling compounds) | Oxidation of SoxR's [2Fe–2S] cluster activates *soxS*, which induces *sodA* (SOD), *zwf* (G6PD), and DNA repair genes |
| *Saccharomyces cerevisiae* | Yap1 (with Gpx3/Orp1 relay) and Skn7 | H₂O₂ oxidizes Gpx3, which transfers the oxidation to Yap1; oxidized Yap1 is retained in the nucleus and induces antioxidant genes |
| *Caenorhabditis elegans* | SKN-1 (NRF2 ortholog) | Regulated mainly by WDR-23 and signaling kinases rather than KEAP1 |
| *Drosophila melanogaster* | CncC (NRF2 ortholog) and Keap1 | Conserved CncC–Keap1 regulation |
| Vertebrates | KEAP1–NRF2 | Described in Part 6 |
| Plants | Respiratory burst oxidase homologs (NADPH oxidases), ascorbate–glutathione cycle with ascorbate peroxidase | ROS serve as defense and developmental signals; photosynthesis generates singlet oxygen at photosystem II and superoxide at photosystem I |

The central logic is conserved: thiol-based sensors detect oxidants and trigger transcriptional programs that raise defenses.

### Part 13: Therapeutic Perspectives

- **Replenish glutathione:** N-acetylcysteine for acetaminophen overdose is a well-established use.
- **NRF2 activation:** dimethyl fumarate (multiple sclerosis) and omaveloxolone (Friedreich ataxia, reported approval) are electrophilic activators. Trials of other activators have raised safety questions (for example bardoxolone methyl in advanced diabetic kidney disease, as noted). Direct inhibitors of the KEAP1–NRF2 interaction are under development. I cannot verify the current clinical status.
- **Radical scavenging:** edaravone has been approved in some regions for amyotrophic lateral sclerosis, with modest reported benefit.
- **Pro-oxidant cancer strategies:** radiotherapy, arsenic trioxide, glutathione depletion (for example with BSO), thioredoxin reductase inhibition (auranofin repurposing), and system xc⁻ inhibition. NRF2 inhibition is explored for KEAP1-mutant tumors but lacks selective clinical agents.
- **Antioxidant supplementation:** large trials in the general population largely failed to show benefit, and some showed harm in specific groups (β-carotene in smokers; vitamin E and prostate cancer risk). Success of an antioxidant depends on dose, delivery to the right compartment, the specific oxidant involved, and the disease context.
- **Therapeutic challenge:** because ROS are also signals and weapons, global suppression can impair immunity, adaptation to exercise, and tumor suppression, whereas targeted restoration of a depleted defense (for example glutathione in acetaminophen toxicity) is more successful.

### Open Questions

- Which specific cysteines, proteins, and relays transmit H₂O₂ signals in vivo, and how specificity is maintained in the presence of abundant peroxiredoxins.
- How precisely local ROS concentrations vary within cells and how to measure them without perturbing them.
- The relative contributions of mitochondrial and non-mitochondrial sources in specific diseases.
- Whether oxidative damage is a cause or consequence in aging and in sporadic neurodegenerative disease.
- How to modulate NRF2 safely, given its protective role in normal tissue and its tumor-supporting role in established cancers.
- Why most broad antioxidant interventions have failed clinically, and how to design compartment- and species-specific approaches.
- How redox state couples to metabolism, epigenetics, and circadian rhythms.

### Checkpoints

Before moving on, you should be able to answer these without looking back. If not, revisit the named prerequisite.

1. Why is ground-state O₂ reduced one electron at a time, and what ROS appear along the way? *(prerequisite: molecular oxygen chemistry)*
2. Write the reactions catalyzed by SOD and by catalase. Which one produces H₂O₂?
3. Why does no enzyme directly remove the hydroxyl radical, and what strategies limit its formation?
4. How can H₂O₂, a mild oxidant, act as a *selective* signal? *(prerequisite: thiol chemistry and rate constants)*
5. What happens to NRF2 under basal conditions, and what changes when KEAP1 cysteines are modified? *(prerequisite: ubiquitin–proteasome system)*
6. Name three NRF2 target genes with different functions.
7. If [GSH] is halved while [GSSG] stays constant, by how much does $E_h$ change at 37 °C? *(prerequisite: Nernst equation as given in Part 10)*
8. After drug treatment, DCF fluorescence rises. What can you and can you not conclude, and what would you do next?
9. Explain why a person with G6PD deficiency may develop hemolysis after taking primaquine. *(prerequisite: NADPH and glutathione reduction)*
10. Why might NRF2 activation help a tumor, and why could antioxidant supplements be a concern in that setting?

**Answer key:**

1. Ground-state O₂ has parallel unpaired electron spins, which makes its reactions with most paired-electron molecules slow (spin restriction), so it accepts electrons one at a time. The intermediates are superoxide, hydrogen peroxide, and the hydroxyl radical.
2. SOD: 2 O₂•⁻ + 2 H⁺ → H₂O₂ + O₂ (it produces H₂O₂). Catalase: 2 H₂O₂ → 2 H₂O + O₂.
3. Its reactivity is so high that it reacts within nanometers of formation, so an enzyme cannot capture it in time. Cells prevent formation by removing H₂O₂ and superoxide and by sequestering free iron and copper (ferritin, transferrin, ceruloplasmin).
4. Its reactions with typical thiols are slow, but low-pKa cysteine thiolates positioned to bind H₂O₂ react far faster, so a few proteins (for example phosphatases) are oxidized selectively. Local, transient accumulation (floodgate model) allows signaling despite peroxiredoxins.
5. KEAP1 binds NRF2 and, with CUL3–RBX1, ubiquitinates it for proteasomal degradation (half-life of minutes). Modification of KEAP1 cysteines impairs this, so newly made NRF2 accumulates, enters the nucleus, dimerizes with small MAF proteins, and activates ARE-containing genes.
6. Examples: *GCLC* (glutathione synthesis), *NQO1* (quinone detoxification), *HMOX1* (heme degradation). Others include *TXNRD1*, *FTH1*, *G6PD*, and *SLC7A11*.
7. [GSH]² falls fourfold, so the logarithmic term decreases by ln 4 = 1.386, and $E_h$ increases by 13.36 mV × 1.386 ≈ +18.5 mV (more oxidizing).
8. DCF fluorescence indicates general oxidant-related probe oxidation but is not specific for H₂O₂ and can reflect artifacts (peroxidases, metals, light, probe redox cycling). Next: use a more specific sensor (for example a genetically encoded H₂O₂ sensor or HPLC-validated superoxide measurement), measure GSH/GSSG with thiol trapping, assess damage markers and NRF2 targets, and test whether a scavenger or genetic manipulation alters the phenotype.
9. Primaquine (an oxidant-generating drug) increases the oxidant load on red blood cells. G6PD-deficient cells make too little NADPH through the pentose phosphate pathway, so glutathione reductase cannot regenerate GSH, hemoglobin and membrane proteins are oxidized, and the cells are lysed or cleared.
10. NRF2 raises glutathione, NADPH production, and detoxification capacity, helping tumor cells survive high ROS and chemotherapy, and *KEAP1* or *NFE2L2* mutations make it constitutively active. Antioxidant supplements could further bolster these defenses and, in some mouse models and human trials, have been associated with faster progression or higher cancer incidence in certain populations.

### Summary

**Key Points**

- ROS (superoxide, hydrogen peroxide, hydroxyl radical, and others) are generated by mitochondria, NADPH oxidases, the ER, peroxisomes, and xenobiotics, and they act as both signals and damaging agents.
- The biological effect of an oxidant is governed by kinetics, location, and dose: H₂O₂ can be a selective signal, whereas the hydroxyl radical is indiscriminately destructive.
- Defenses include SOD, catalase, peroxiredoxins, glutathione peroxidases, and the glutathione and thioredoxin systems, all powered by NADPH, plus small-molecule antioxidants, metal sequestration, and repair pathways.
- Cysteine oxidation is the key sensing mechanism, with a ladder from reversible states (sulfenic acid, disulfides, glutathionylation) to irreversible ones (sulfonic acid).
- The KEAP1–NRF2 pathway is the master transcriptional response: KEAP1 and CUL3 continuously degrade NRF2, and cysteine modification of KEAP1 frees NRF2 to activate ARE-driven antioxidant, detoxification, NADPH, and iron-handling genes.
- Cell fate follows a dose–response pattern from eustress through adaptation, senescence, apoptosis, and necrosis-type deaths, and oxidative chemistry is central to ferroptosis and permeability transition necrosis.
- The role of oxidative stress in disease is dual: ROS are required for immunity and signaling, and both their excess and their deficiency (or excessive antioxidant intervention) can be harmful.
- Reliable conclusions require multiple independent measurements, careful sample handling, and genetic or scavenger tests of causality.
- Behavior varies by species, cell type, culture conditions, and stimulus, so conclusions should be validated in the system of interest.

**Conclusion**

The oxidative stress response is a layered homeostatic system. Fast enzymatic and small-molecule buffers handle routine oxidant flux, redox-sensitive cysteines translate local changes into signals, and transcriptional programs led by NRF2 expand defenses when stress persists. When defenses are overwhelmed, damage accumulates and cells commit to arrest or regulated death. Because ROS are essential for signaling and immunity, therapeutic strategies depend on restoring balance in a specific compartment and context rather than suppressing oxidants globally.

**Related Topics**

- Mitochondrial electron transport chain and ROS production sites
- NADPH oxidase family and the phagocyte respiratory burst
- Glutathione metabolism and the transsulfuration pathway
- Thioredoxin system and peroxiredoxin signaling
- Protein cysteine redox modifications and redox proteomics
- Ferroptosis and lipid peroxidation
- DNA damage response and base excision repair
- Cellular senescence and the DNA damage–ROS feedback loop
- Mitophagy and mitochondrial quality control (PINK1–Parkin)
- Heat shock response and the unfolded protein response
- Hormesis and mitohormesis
- Antioxidant clinical trials and dietary supplements
- NRF2 in cancer and KEAP1 mutations