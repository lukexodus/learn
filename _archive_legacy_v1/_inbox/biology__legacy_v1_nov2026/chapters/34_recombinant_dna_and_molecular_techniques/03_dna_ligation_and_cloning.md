## DNA Ligation and Cloning


### Overview

**DNA ligation** is the enzymatic joining of two DNA termini through a phosphodiester bond. **DNA cloning** is the process of inserting a DNA fragment of interest into a replicating vector (such as a plasmid), introducing that recombinant molecule into a host cell, and isolating a population of genetically identical cells (a clone) that each carry the same recombinant molecule. Ligation is the step that makes recombinant DNA physically possible. Cloning is the full workflow that amplifies, selects, and verifies the construct.

**Key Points**

- DNA ligases seal single-strand breaks (nicks) in the sugar-phosphate backbone by joining a 3′-hydroxyl (3′-OH) to an adjacent 5′-phosphate (5′-PO₄).
- Both termini must be correctly positioned (base-paired, or at least abutting) and must carry the right chemistry: 3′-OH and 5′-PO₄.
- Cohesive ("sticky") ends ligate efficiently because their complementary overhangs anneal transiently, holding the termini together. Blunt ends ligate less efficiently and need more enzyme, more DNA, or crowding agents.
- Cloning requires four components: an insert, a vector, a ligation (or assembly) step, and a host plus selection and screening strategy.

---

### Biochemistry of DNA Ligases

#### Ligase families

| Enzyme | Source | Cofactor | Typical use |
| --- | --- | --- | --- |
| T4 DNA ligase | Bacteriophage T4 | ATP, Mg²⁺ | Standard lab ligase for sticky and blunt ends |
| E. coli DNA ligase | *E. coli* | NAD⁺, Mg²⁺ | Sealing nicks; sticky ends only (does not join blunt ends efficiently) |
| Taq DNA ligase | *Thermus aquaticus* | NAD⁺, Mg²⁺ | Thermostable; used in ligase chain reaction, Gibson assembly, SNP detection |
| Human DNA ligases I, III, IV | Eukaryotes | ATP | Replication (I), repair (III), non-homologous end joining (IV) |

#### Three-step reaction mechanism (ATP-dependent ligases)

1. **Enzyme adenylation.** A conserved active-site lysine attacks the α-phosphate of ATP, forming a covalent ligase–AMP intermediate and releasing pyrophosphate (PPᵢ).
2. **AMP transfer to DNA.** The AMP is transferred to the 5′-phosphate of the nick, creating an activated 5′–5′ pyrophosphate "DNA-adenylate" (AppDNA).
3. **Nick sealing.** The adjacent 3′-OH attacks the activated 5′ phosphate, forming a phosphodiester bond and releasing AMP.

NAD⁺-dependent ligases follow the same chemistry but form the enzyme–AMP intermediate using NAD⁺ and release nicotinamide mononucleotide (NMN) instead of PPᵢ.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="100%" role="img" aria-label="Three-step mechanism of ATP-dependent DNA ligase">
<title>ATP-Dependent DNA Ligase Mechanism (svg_diagram)</title>
<rect x="0" y="0" width="780" height="330" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">ATP-Dependent DNA Ligase Mechanism (svg_diagram)</text>
<rect x="20" y="50" width="230" height="200" rx="10" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="135" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Step 1: Enzyme adenylation</text>
<text x="135" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Ligase-Lys + ATP</text>
<text x="135" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">↓</text>
<text x="135" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Ligase-Lys-AMP + PPi</text>
<text x="135" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Covalent enzyme-AMP</text>
<text x="135" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">intermediate forms</text>
<rect x="275" y="50" width="230" height="200" rx="10" fill="#fdf3e1" stroke="#c07a00" stroke-width="2" />
<text x="390" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Step 2: AMP transfer</text>
<text x="390" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Ligase-AMP + 5'-P (nick)</text>
<text x="390" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">↓</text>
<text x="390" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">DNA 5'-App (activated)</text>
<text x="390" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">AMP is attached to the</text>
<text x="390" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">5' phosphate of the nick</text>
<rect x="530" y="50" width="230" height="200" rx="10" fill="#e9f7ec" stroke="#2f855a" stroke-width="2" />
<text x="645" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Step 3: Nick sealing</text>
<text x="645" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">3'-OH attacks 5'-App</text>
<text x="645" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">↓</text>
<text x="645" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Phosphodiester bond + AMP</text>
<text x="645" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Backbone is continuous;</text>
<text x="645" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">enzyme is released</text>

<text x="390" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Requires Mg2+; substrate must have 3'-OH and 5'-phosphate</text>

</svg>

#### Substrate requirements

- **3′-OH and 5′-PO₄** must both be present at the junction. Dephosphorylated DNA (for example, vector treated with alkaline phosphatase) cannot be ligated to itself.
- **Mg²⁺** and **ATP** (for T4 ligase) are required. Excess ATP or repeated freeze-thaw cycles can degrade ATP, so reaction buffer is typically aliquoted.
- **Proximity of ends.** Sticky ends with 4-nt overhangs (for example, EcoRI, BamHI, HindIII) are held together by transient base pairing. This pairing is weak at 37°C and more stable at lower temperatures, which is the traditional rationale for 16°C ligation.
- **Blunt ends** have no annealing to stabilize them, so they need higher enzyme concentration, higher DNA concentration, and often macromolecular crowding agents such as polyethylene glycol (PEG).

---

### Preparing the Insert and Vector

#### Restriction endonuclease digestion (refresher)

A **restriction endonuclease** is a bacterial enzyme that cuts double-stranded DNA at a specific recognition sequence, usually 4–8 bp and often palindromic. Cuts produce either:

- **5′ overhangs** (for example, EcoRI: G^AATTC)
- **3′ overhangs** (for example, KpnI: GGTAC^C)
- **Blunt ends** (for example, SmaI: CCC^GGG, EcoRV: GAT^ATC)

Compatible cohesive ends can be produced by different enzymes (for example, BamHI and BglII both produce 5′-GATC overhangs), which allows hybrid junctions that can no longer be cut by either enzyme.

#### Vector features of a typical cloning plasmid

| Element | Function |
| --- | --- |
| Origin of replication (ori) | Controls replication and copy number in the host (for example, pUC ori gives high copy number) |
| Selectable marker | Confers antibiotic resistance (for example, *bla* for ampicillin, *kan* for kanamycin) so only plasmid-bearing cells grow |
| Multiple cloning site (MCS) | Cluster of unique restriction sites for inserting DNA |
| Screening marker | For example, *lacZα* disrupted by insertion, enabling blue-white screening |
| Promoters / tags (optional) | For expression vectors (for example, T7, lac, CMV) and sequencing primer sites |

#### Directional versus non-directional cloning

- **Single-enzyme (non-directional) cloning:** The vector and insert share identical ends, so the insert can ligate in either orientation, and the vector can re-ligate to itself (recircularization). Vector dephosphorylation is strongly recommended.
- **Double-enzyme (directional) cloning:** Two different, non-compatible enzymes produce distinct ends on the vector and insert, forcing a single orientation and greatly reducing vector self-ligation.

#### Dephosphorylation of the vector

Treatment with a phosphatase (calf intestinal phosphatase, shrimp alkaline phosphatase, or Antarctic phosphatase) removes the 5′-PO₄ from the vector. Dephosphorylated vector ends cannot be joined to each other, but they can ligate to a phosphorylated insert. The result is a recombinant with two nicks (one per junction), which are repaired by host DNA ligase after transformation.

#### Phosphorylating PCR products

Standard PCR primers are synthesized without a 5′-phosphate. A blunt PCR product therefore cannot be ligated into a dephosphorylated vector unless it is phosphorylated with **T4 polynucleotide kinase (PNK)** and ATP, or the primers are ordered with a 5′ phosphate.

---

### Ligation Reaction Design

#### Insert-to-vector molar ratio

Ligation efficiency depends on molar ratios, not mass ratios. The mass of insert required for a given molar ratio is:

$$m_{insert} = R \times m_{vector} \times \frac{L_{insert}}{L_{vector}}$$

where $R$ is the desired insert:vector molar ratio, $m$ is mass (ng), and $L$ is length (bp or kb, with consistent units).

**Example**

A 3.0 kb vector (50 ng) is to be ligated with a 1.0 kb insert at a 3:1 molar ratio:

$$m_{insert} = 3 \times 50 \times \frac{1.0}{3.0} = 50\ \text{ng}$$

**Output**

50 ng of the 1.0 kb insert should be added to the reaction.

Commonly used starting ratios are 3:1 for sticky-end cloning and up to 5:1 or 10:1 for blunt-end or small-insert cloning. Ratios from 1:1 to 10:1 are often tested when optimizing. Very high insert ratios can promote concatemers and multiple inserts.

#### Typical reaction (sticky-end, standard T4 ligase)

| Component | Amount |
| --- | --- |
| Vector DNA (digested, cleaned up) | 50 ng |
| Insert DNA | Calculated for the molar ratio |
| 10× T4 DNA ligase buffer (contains ATP, Mg²⁺, DTT) | 2 µL |
| T4 DNA ligase | 1 µL (about 400 NEB cohesive-end units; vendor unit definitions differ) |
| Nuclease-free water | To 20 µL |

Incubation: 16°C overnight, or room temperature for 10 min to 1 h (rapid "quick ligation" kits with concentrated enzyme and PEG-containing buffer often need only about 5–10 min). Heat inactivation (65°C, 10 min) is used for some downstream workflows, though it is not required before chemical transformation with some kits. Behavior and optimal conditions vary by manufacturer, so follow the supplier's protocol.

#### Controls

| Control | Composition | Interpretation |
| --- | --- | --- |
| Uncut vector | Intact plasmid only | Confirms competent cells and antibiotic plates work |
| Cut vector, no ligase | Digested vector alone | Measures residual uncut vector background |
| Cut vector + ligase, no insert | Vector self-ligation | Measures recircularization background |
| Full ligation | Vector + insert + ligase | The experimental condition |

A good result shows far more colonies on the full ligation plate than on the vector-only plates.

#### Factors affecting efficiency

- **Total DNA concentration.** Higher concentrations favor intermolecular joining (multimers), while lower concentrations favor intramolecular circularization. Total DNA in the range of roughly 1–10 ng/µL is common.
- **Salt and contaminants.** Residual salts, ethanol, EDTA, or silica-column contaminants inhibit the enzyme.
- **ATP integrity.** Degraded buffer lowers efficiency.
- **Temperature.** Lower temperatures stabilize annealed overhangs but slow enzyme kinetics.
- **Star activity.** Some restriction enzymes cut at degenerate sites under suboptimal conditions (high glycerol, excess enzyme, long incubation), generating unexpected ends. [Inference] This is a frequent cause of unexpected cloning results when a digest is over-incubated.

---

### Alternatives to Traditional Restriction-Ligation Cloning

| Method | Principle | Key enzymes | Notable features |
| --- | --- | --- | --- |
| TA cloning | Taq polymerase adds a single 3′ A to PCR products, which anneal to vector with 3′ T overhangs | T4 DNA ligase | Simple; no restriction sites needed; not directional |
| TOPO cloning | Vaccinia topoisomerase I covalently bound to vector's 3′ ends joins the insert | Topoisomerase I | Seconds to minutes; no separate ligase |
| Gibson assembly | Overlapping ends (about 15–40 bp) are chewed back, annealed, filled in, and sealed in a single isothermal (50°C) reaction | T5 exonuclease, high-fidelity polymerase, Taq ligase | Seamless; multiple fragments at once |
| In-Fusion / SLIC / NEBuilder | Homology-based joining with exonuclease or recombinase activity | Exonucleases or an In-Fusion enzyme | Sequence-independent; scarless |
| Golden Gate | Type IIS enzymes cut outside their recognition site, producing user-defined 4-nt overhangs; digestion and ligation occur in one pot | BsaI, BsmBI, or BbsI plus T4 ligase | Modular, scarless, thermal-cycled; ideal for standardized parts |
| Gateway | Site-specific recombination between *att* sites | BP and LR Clonase | Rapid transfer of one insert to many vectors; leaves *att* scars |

**Key Points**

- Type IIS enzymes enable **scarless** assembly because the recognition site is eliminated from the final product.
- Homology-based methods (Gibson, In-Fusion) rely on primer design adding overlapping tails rather than on restriction sites.
- Gibson-type reactions assemble linear fragments with overlaps. Final constructs retain nicks that are repaired in the host.

---

### Introducing the Recombinant DNA into Host Cells

**Transformation** is the uptake of naked DNA by a competent cell.

#### Chemical transformation (heat shock)

1. Thaw chemically competent *E. coli* (for example, DH5α, NEB 5-alpha, TOP10) on ice.
2. Add 1–5 µL of ligation mixture (generally no more than about 10% of the cell volume).
3. Incubate on ice for about 30 min so DNA associates with the cell surface.
4. Heat shock at 42°C for about 30–45 s (strain-dependent).
5. Return to ice for 2 min.
6. Add 250–950 µL of SOC or LB medium and recover at 37°C for about 1 h with shaking. This allows expression of the antibiotic resistance gene.
7. Plate on selective agar.

#### Electroporation

A brief high-voltage pulse (typically in the range of 1.8–2.5 kV depending on cuvette gap) creates transient pores. It gives much higher efficiency (up to about 10⁹–10¹⁰ cfu/µg) but requires **low-salt DNA**. Ligation reactions are often cleaned up (for example, by column purification or dialysis) beforehand to prevent arcing.

#### Transformation efficiency

$$TE = \frac{N_{colonies}}{m_{DNA\ plated\ (\mu g)}} \times \text{dilution factor}$$

**Example**

10 pg (1×10⁻⁵ µg) of control plasmid is transformed, and 1 mL of recovery culture is generated, of which 100 µL is plated. 200 colonies grow.

DNA plated = 1×10⁻⁵ µg × (100 µL / 1000 µL) = 1×10⁻⁶ µg

$$TE = \frac{200}{1 \times 10^{-6}} = 2 \times 10^{8}\ \text{cfu/}\mu g$$

**Output**

The competent cells have an efficiency of 2×10⁸ colony-forming units per µg of DNA.

---

### Selection and Screening

#### Antibiotic selection

Only cells that took up a plasmid carrying a resistance gene survive on the corresponding antibiotic.

| Antibiotic | Typical working concentration (varies by protocol) | Resistance gene |
| --- | --- | --- |
| Ampicillin / carbenicillin | about 100 µg/mL | *bla* (β-lactamase) |
| Kanamycin | about 50 µg/mL | *nptII* / *kan* |
| Chloramphenicol | about 25–34 µg/mL | *cat* |
| Tetracycline | about 10–15 µg/mL | *tet* |

#### Blue-white screening (α-complementation)

The plasmid carries the N-terminal fragment of β-galactosidase (*lacZα*) with the MCS embedded inside it. The host (for example, DH5α, which carries *lacZΔM15*) supplies the C-terminal portion. On plates containing **IPTG** (inducer) and **X-gal** (chromogenic substrate):

- **No insert:** functional β-galactosidase forms, X-gal is cleaved, and the colony is **blue**.
- **Insert present:** *lacZα* is disrupted, no functional enzyme forms, and the colony is **white**.

[Inference] Blue-white screening reduces but does not eliminate false positives. Some white colonies are empty vectors with small deletions or frameshifts, and some blue colonies are weak (pale blue) recombinants with in-frame insertions.

#### Verification of recombinant clones

| Method | What it confirms | Notes |
| --- | --- | --- |
| Colony PCR | Presence and approximate size of insert | Fast; can use vector-flanking primers |
| Diagnostic restriction digest | Insert size, orientation, and identity | Run on agarose gel; compare to predicted pattern |
| Sanger sequencing | Exact sequence, junction integrity, orientation | The definitive confirmation |
| Whole-plasmid sequencing | Entire construct sequence | Useful for complex or repetitive constructs |

---

### End-to-End Workflow

```mermaid
flowchart TD
    A["Define goal and design strategy"] --> B["Prepare insert: PCR or restriction digest"]
    A --> C["Prepare vector: restriction digest"]
    C --> D["Dephosphorylate vector if needed"]
    B --> E["Purify fragments: gel or column cleanup"]
    D --> E
    E --> F["Calculate insert:vector molar ratio"]
    F --> G["Ligation or assembly reaction"]
    G --> H["Transform competent E. coli"]
    H --> I["Plate on selective agar"]
    I --> J["Screen colonies: blue-white, colony PCR"]
    J --> K["Grow positive clones and miniprep plasmid DNA"]
    K --> L["Verify: diagnostic digest and sequencing"]
    L --> M["Glycerol stock and downstream use"]
```

#### Worked protocol example: directional cloning of a PCR product into a plasmid

**Example**

Goal: clone a 1.2 kb gene into a 4.0 kb vector using EcoRI and BamHI.

1. **Design primers.** Add an EcoRI site and a BamHI site to the 5′ ends of the forward and reverse primers, respectively, plus 4–6 extra bases upstream of each site so the enzymes can cut near the end of a PCR product efficiently.
2. **Amplify.** Use a proofreading polymerase to limit PCR errors. Purify the product with a column.
3. **Double digest** the PCR product and the vector with EcoRI and BamHI (typically 1–2 h at 37°C in a compatible buffer). Gel-purify the vector backbone to remove the small excised fragment.
4. **Ligate.** Use 50 ng vector and a 3:1 molar ratio of insert (here, 3 × 50 × 1.2/4.0 = 45 ng). Incubate with T4 DNA ligase as described above.
5. **Transform** 2 µL of ligation into chemically competent cells, recover, and plate on LB-ampicillin (with IPTG/X-gal if using a *lacZα* vector).
6. **Screen** 8–12 colonies by colony PCR, grow overnight cultures of positives, and prepare plasmids.
7. **Confirm** by EcoRI/BamHI digest (expect bands of about 4.0 kb and 1.2 kb) and Sanger sequencing across both junctions.

**Output**

A sequence-verified plasmid containing the 1.2 kb insert in the correct orientation.

---

### Troubleshooting

| Symptom | Likely causes | Possible remedies |
| --- | --- | --- |
| No colonies | Inactive ligase or degraded ATP; poorly competent cells; wrong antibiotic; inhibitors carried over from digestion | Check controls with intact plasmid; use fresh buffer; clean up DNA; confirm antibiotic |
| Many colonies, all without insert (or all blue) | Incomplete digestion; vector self-ligation; insufficient dephosphorylation | Gel-purify vector; dephosphorylate; use directional cloning; reduce vector amount |
| Few white colonies | Poor insert:vector ratio; insert lacks 5′ phosphate; low insert concentration | Quantify DNA accurately; phosphorylate with PNK; adjust ratio |
| Wrong insert size or rearranged plasmid | Star activity; unstable or toxic insert; recombination in host | Use fresh enzymes; lower-copy vector; recombination-deficient strain (for example, *recA*⁻) |
| Multiple inserts (concatemers) | Excess insert ratio or high DNA concentration | Lower ratio or concentration |
| Satellite colonies (ampicillin) | Ampicillin degradation by secreted β-lactamase | Use carbenicillin; do not incubate plates too long |
| Point mutations in the insert | PCR errors; UV-damaged DNA during gel extraction | Use high-fidelity polymerase; minimize UV exposure |

---

### Safety, Containment, and Ethics

- Cloning work is conducted under biosafety guidelines appropriate to the host, insert, and vector. Cloning of toxin genes, oncogenes, or virulence factors requires institutional review.
- Use of antibiotic-resistance markers should be paired with proper disposal (autoclaving) of cultures and plates to limit environmental spread of resistance genes.
- Ethidium bromide and UV light require appropriate handling. Safer DNA stains and blue-light transilluminators are widely used alternatives.

---

### Biological Roles of Ligation (Context)

- **DNA replication:** DNA ligase I seals the nicks between Okazaki fragments on the lagging strand.
- **DNA repair:** Ligase III (with XRCC1) completes base excision repair. Ligase IV (with XRCC4) completes non-homologous end joining of double-strand breaks.
- **Recombination:** Ligases close the junctions formed during homologous recombination and V(D)J recombination.
- **Biotechnology:** The natural nick-sealing activity is repurposed to join foreign DNA into vectors.

---

### Conclusion

DNA ligation provides the covalent chemistry that joins DNA fragments, and cloning wraps that chemistry in a pipeline of vector design, fragment preparation, transformation, selection, and verification. Traditional restriction-ligation remains foundational, while TA, TOPO, Gibson, Golden Gate, and Gateway methods offer faster, seamless, or modular alternatives. Reliable results depend on correct DNA end chemistry (3′-OH and 5′-PO₄), accurate molar ratios, clean DNA, appropriate controls, and rigorous sequence verification. Optimal conditions vary by enzyme, vendor, vector, and insert, so manufacturer protocols and empirical optimization should always guide the final setup.

---

**Related Topics**

- Restriction endonucleases and Type IIS enzymes
- Plasmid vector systems (high-copy, low-copy, shuttle, expression vectors)
- Polymerase chain reaction (PCR) and high-fidelity amplification
- Gibson assembly and Golden Gate assembly design
- Gateway recombination cloning
- Competent cell preparation and transformation efficiency
- Gel electrophoresis and DNA purification
- CRISPR-Cas9 genome editing and homology-directed repair
- DNA sequencing for construct verification
- Recombinant protein expression and purification
- Biosafety levels and recombinant DNA regulations