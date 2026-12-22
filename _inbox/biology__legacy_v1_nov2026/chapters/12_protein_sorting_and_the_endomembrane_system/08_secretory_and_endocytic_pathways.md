## Secretory and Endocytic Pathways


### Overview

The **secretory pathway** exports newly synthesized proteins and lipids from the endoplasmic reticulum (ER) through the Golgi apparatus to the plasma membrane, the extracellular space, or the lysosome. The **endocytic pathway** brings material in from the cell surface through early endosomes to recycling compartments, late endosomes and lysosomes. The two pathways exchange cargo and membrane at the trans-Golgi network (TGN), endosomes and the plasma membrane. Together they make up the **endomembrane system**.

Both pathways rely on the same logic:

1. **Cargo selection** by sorting signals and adaptor or coat proteins.
2. **Carrier formation** (vesicles or tubules) driven by small GTPases and coat or scaffold proteins.
3. **Transport and tethering** along cytoskeletal tracks, with Rab GTPases and tethering complexes marking destinations.
4. **Fusion** with the target membrane, driven by SNAREs (Soluble N-ethylmaleimide-sensitive factor Attachment protein REceptors). SNAREs are membrane proteins whose helical motifs on opposing membranes zipper into a four-helix bundle and pull the bilayers together.
5. **Recycling** of machinery so each compartment keeps its identity.

**Key Points**

- Secretory flow runs ER → ER–Golgi intermediate compartment (ERGIC) → cis, medial and trans Golgi → TGN → destination. Endocytic flow runs plasma membrane → early endosome → late endosome (or multivesicular body) → lysosome, with recycling back to the surface and retrograde transport to the TGN.
- Coat complexes define transport steps: COPII (ER → ERGIC/Golgi), COPI (Golgi/ERGIC → ER and intra-Golgi retrograde), and clathrin with adaptor proteins AP-1, AP-2, AP-3 and GGAs (TGN, endosome and plasma membrane).
- Compartment identity is encoded by small GTPases (Sar1, Arf1, Rab5, Rab7, Rab11) and phosphoinositide lipids (PI(4,5)P2 at the plasma membrane, PI3P on early endosomes, PI4P at the Golgi, PI(3,5)P2 on late endosomes).
- Progressive acidification (from about pH 7.2 in the ER to about pH 4.5–5.0 in lysosomes) powers cargo release, receptor recycling and enzyme activation.
- Receptors at endosomes can be recycled, degraded or transcytosed. The decision depends on sorting signals, ubiquitination and ligand state.

### Compartment Map

| Compartment | Main role | Approximate lumenal pH | Key markers |
| --- | --- | --- | --- |
| Rough ER | Folding, N-glycosylation, quality control | ~7.2 | BiP, calnexin, PDI |
| ERGIC | Sorting station, concentration of cargo | ~6.5–7.0 | ERGIC-53 |
| cis-Golgi | Entry face; early glycan trimming, M6P tagging | ~6.7 | GM130, GRASP65 |
| medial-Golgi | Complex N-glycan elaboration | ~6.5 | Mannosidase II, GlcNAc transferase I |
| trans-Golgi / TGN | Exit sorting, sialylation, sulfation | ~6.0–6.3 | TGN46, AP-1, GGAs |
| Secretory granule (mature) | Regulated storage of hormones and neuropeptides | ~5.0–5.5 | Chromogranins, Rab3, Rab27 |
| Early / sorting endosome | Sorting of internalized cargo | ~6.0–6.5 | Rab5, EEA1, PI3P |
| Recycling endosome | Return of receptors to the surface | ~6.4–6.5 | Rab11, Rab4, EHD1 |
| Late endosome / MVB | Degradative sorting, ILV formation | ~5.0–5.5 | Rab7, LBPA, PI(3,5)P2 |
| Lysosome | Terminal degradation | ~4.5–5.0 | LAMP1/2, cathepsins, V-ATPase |

Lumenal pH values are approximate and vary by cell type and method. Treat them as representative ranges.

### Secretory Pathway

#### Entry into the ER and quality control

Secretory and membrane proteins enter the ER co-translationally through the Sec61 translocon, guided by a signal peptide or transmembrane segment that is recognized by the signal recognition particle (SRP). In the ER lumen:

- The oligosaccharyltransferase (OST) adds a preassembled $\mathrm{Glc_3Man_9GlcNAc_2}$ glycan to Asn residues in N-X-S/T sequons (X is any amino acid except Pro).
- Glucosidases I and II trim glucose residues. Monoglucosylated glycans bind the lectin chaperones **calnexin** and **calreticulin**, which retain folding intermediates.
- UDP-glucose:glycoprotein glucosyltransferase (UGGT) reglucosylates incompletely folded proteins to return them to the calnexin/calreticulin cycle.
- Terminally misfolded proteins are recognized (partly through mannose trimming and the lectins EDEM and OS-9), retrotranslocated through the HRD1–SEL1L complex, ubiquitinated, extracted by the AAA+ ATPase p97/VCP and degraded by the proteasome. This is **ER-associated degradation (ERAD)**.
- Accumulation of unfolded proteins activates the **unfolded protein response (UPR)** through IRE1, PERK and ATF6.

#### ER export by COPII

At ER exit sites (ERES), organized by Sec16, the COPII coat assembles in a defined sequence:

1. **Sec12**, an ER membrane guanine nucleotide exchange factor (GEF), activates the small GTPase **Sar1** (GDP → GTP).
2. Sar1-GTP inserts an amphipathic helix into the ER membrane and recruits the **Sec23/Sec24** inner coat. Sec24 binds cargo-sorting signals.
3. **Sec13/Sec31** forms the outer coat cage, which polymerizes and deforms the membrane. Sec31 also stimulates Sec23's GTPase-activating (GAP) activity toward Sar1.
4. After scission, GTP hydrolysis by Sar1 leads to uncoating and allows the carrier to fuse with the ERGIC or cis-Golgi.

Cargo selection uses:

- **ER exit signals** such as di-acidic motifs (for example DxE) and hydrophobic motifs recognized by Sec24 isoforms.
- **Cargo receptors** for soluble cargo, including ERGIC-53 (a mannose-binding lectin for certain glycoproteins) and the p24 family.
- **Large cargo carriers**: procollagen (about 300 nm rods) cannot fit in standard 60–90 nm COPII vesicles. Export depends on TANGO1 and associated proteins, and on ubiquitination of Sec31 by the CUL3–KLHL12 ligase, which allows larger carriers to form.

#### Retrieval by COPI

**COPI** is built from the small GTPase **Arf1** (activated by the GEF GBF1) and the seven-subunit **coatomer** complex. It carries cargo backward, including:

- Escaped ER residents carrying a C-terminal **KDEL** motif, bound by the **KDEL receptor** in the more acidic Golgi and released in the ER at neutral pH. [Mechanistic detail: binding is pH-dependent and the receptor cycles between Golgi and ER.]
- ER membrane proteins carrying C-terminal **KKXX** motifs, which bind coatomer directly.
- Golgi-resident enzymes and SNAREs that must be returned to earlier cisternae.

The fungal metabolite **brefeldin A** inhibits certain Arf GEFs (GBF1 and BIG1/2). This collapses the Golgi into the ER, which makes it a classic experimental tool.

#### The Golgi apparatus

The Golgi is a polarized stack of cisternae. It processes cargo, adds and trims glycans and serves as the major sorting hub.

**N-glycan processing**

1. In the cis-Golgi, α-mannosidase I trims high-mannose glycans toward $\mathrm{Man_5GlcNAc_2}$.
2. In the medial Golgi, GlcNAc transferase I adds GlcNAc, α-mannosidase II trims further, and further GlcNAc transferases build branched structures.
3. In the trans-Golgi, galactosyltransferases and sialyltransferases complete **complex** glycans.

Other Golgi modifications include O-glycosylation, glycosaminoglycan chain assembly on proteoglycans, tyrosine sulfation, and proteolytic maturation of prohormones.

**Models of intra-Golgi transport**

| Model | Idea | Notes |
| --- | --- | --- |
| Cisternal maturation | Cisternae mature from cis to trans while COPI vesicles recycle resident enzymes backward | Supported by imaging of yeast Golgi and by transit of cargo too large for vesicles (such as algal scales and procollagen aggregates) |
| Stable compartments | Cisternae are fixed; cargo moves forward in vesicles | Historically important; evidence is mainly indirect |
| Rim progression / tubular continuity | Cargo moves through tubular connections between cisternae | Proposed to explain rapid transit of some cargo |

The cisternal maturation model is the most widely supported framework for large cargo, but the field still debates how much each mechanism contributes in different cell types and cargoes.

**Mannose 6-phosphate (M6P) tagging of lysosomal hydrolases**

1. In the cis-Golgi, **GlcNAc-1-phosphotransferase** recognizes a conformational patch on soluble lysosomal hydrolases and attaches GlcNAc-1-phosphate to mannose residues.
2. In the TGN, the **uncovering enzyme** removes GlcNAc and exposes **M6P**.
3. M6P receptors (the cation-independent and the cation-dependent forms) bind hydrolases in the TGN and package them into **AP-1/GGA clathrin-coated carriers**.
4. In acidic late endosomes, hydrolases dissociate from the receptors. The receptors return to the TGN, partly through **retromer**.

Loss of GlcNAc-1-phosphotransferase causes **I-cell disease** (mucolipidosis II), in which hydrolases are secreted instead of delivered to lysosomes and cells accumulate undegraded material.

#### Sorting at the TGN

The TGN sorts cargo into several routes:

| Route | Carrier / machinery | Typical cargo |
| --- | --- | --- |
| Constitutive secretion | Tubulovesicular carriers; exocyst for tethering at the surface | Extracellular matrix components, serum proteins, many soluble cargo |
| Regulated secretion | Dense-core granules; Rab3/Rab27; Ca²⁺-triggered fusion | Insulin, neuropeptides, digestive zymogens |
| Lysosomal delivery | Clathrin, AP-1, GGAs, M6P receptors | Soluble lysosomal hydrolases |
| Lysosome-related organelles | AP-3, BLOC complexes | Lysosomal membrane proteins, melanosomal enzymes |
| Polarized delivery (epithelial cells) | Apical and basolateral carriers | Apical and basolateral membrane proteins |

**Regulated secretory granules** form when cargo proteins (for example prohormones with chromogranins) aggregate in the mildly acidic TGN lumen and are packaged into immature granules. These then mature by acidification, removal of non-granule proteins and **proteolytic processing** by prohormone convertases (PC1/3 and PC2). For instance, proinsulin is cleaved to insulin and C-peptide. Exocytosis of the mature granule is triggered by a rise in cytosolic $\mathrm{Ca^{2+}}$, which engages synaptotagmin-type sensors and SNARE-mediated fusion.

**Constitutive secretion** continues without a trigger. Historically it was considered a "default" bulk-flow route for soluble proteins lacking sorting signals. Some evidence suggests that cargo receptors and exit signals also contribute, so the strict bulk-flow view is a simplification [Inference].

**Polarized epithelial sorting**

Epithelial cells sort proteins to distinct **apical** and **basolateral** surfaces separated by tight junctions.

- **Basolateral** targeting commonly uses cytoplasmic signals such as tyrosine-based (YXXΦ) and dileucine motifs. These are decoded by adaptors including **AP-1B** (the epithelial-specific μ1B subunit) in recycling endosomes.
- **Apical** targeting often depends on luminal or membrane-anchored determinants: GPI anchors, N- and O-glycans, and association with sphingolipid/cholesterol-rich microdomains.
- **Transcytosis** moves cargo from one surface to the other. An example is the polymeric immunoglobulin receptor (pIgR), which carries dimeric IgA from the basolateral to the apical surface, where the receptor ectodomain is cleaved to release secretory component with IgA.

**Unconventional secretion**

Some proteins reach the extracellular space without passing through the ER–Golgi route. Examples include leaderless cytokines such as interleukin-1β (released through gasdermin-D pores or secretory autophagy in some contexts) and fibroblast growth factor 2 (direct translocation across the plasma membrane). Some membrane proteins, including mutant forms of CFTR, can reach the surface by routes that bypass the Golgi under stress. Mechanistic details are still being worked out and vary by cell type.

### Endocytic Pathway

#### Entry routes

| Route | Key machinery | Size / features | Typical cargo |
| --- | --- | --- | --- |
| Clathrin-mediated endocytosis (CME) | AP-2, clathrin, FCHo, epsin, amphiphysin/endophilin, dynamin, auxilin/Hsc70 | Pits ~100 nm; PI(4,5)P2-dependent | Transferrin receptor, LDL receptor, many RTKs and GPCRs |
| Caveolar | Caveolin-1, cavins, EHD2, dynamin | Flask-shaped invaginations ~50–80 nm; cholesterol-rich | Some lipids, albumin, certain signaling receptors |
| Clathrin-independent carriers (CLIC/GEEC) | Cdc42, GRAF1, Arf1 | Tubular carriers | GPI-anchored proteins, fluid phase |
| Fast endophilin-mediated endocytosis (FEME) | Endophilin A2, ligand-activated receptors | Rapid, ligand-triggered | Certain GPCRs and RTKs |
| Macropinocytosis | Ras, Rac1, PI3K, actin ruffles | Macropinosomes ~0.2–5 µm | Fluid, nutrients, some pathogens |
| Phagocytosis | Fc and complement receptors, actin | Particles larger than ~0.5 µm | Bacteria, apoptotic cells, debris |

**Clathrin-mediated endocytosis, step by step**

1. **Initiation**: PI(4,5)P2 and FCHo/AP-2 nucleate a pit and select cargo.
2. **Cargo capture**: AP-2 recognizes YXXΦ (via μ2) and [D/E]XXXL[L/I] dileucine motifs; accessory adaptors such as ARH bind **NPXY** motifs (for example in the LDL receptor).
3. **Coat assembly and curvature**: clathrin triskelions polymerize into a lattice. Actin helps in many cell types.
4. **Scission**: BAR-domain proteins (endophilin, amphiphysin) help form the neck, and the GTPase **dynamin** polymerizes there and drives fission through GTP hydrolysis.
5. **Uncoating**: synaptojanin dephosphorylates PI(4,5)P2, and auxilin plus Hsc70 disassemble the clathrin coat.

#### Early endosomes and sorting

Newly uncoated vesicles fuse homotypically to form **early (sorting) endosomes**, which are identified by:

- **Rab5** (activated by the GEF Rabex-5 together with Rabaptin-5).
- **PI3P**, produced by the class III PI 3-kinase VPS34.
- **EEA1**, a tether that binds both Rab5 and PI3P.

Early endosomes are mildly acidic (about pH 6.0–6.5) and have a tubulovesicular architecture. The tubules, with high surface-to-volume ratio, collect membrane proteins and soluble ligands that dissociate from receptors and are destined for return. The vacuolar domain, rich in luminal volume, retains material that continues toward degradation.

**Recycling routes**

- **Fast recycling** directly from sorting endosomes, regulated by Rab4.
- **Slow recycling** through the perinuclear **Rab11-positive recycling endosome**, using EHD1 and Rab11 effectors.
- **Retrograde transport** to the TGN, mediated by **retromer** (VPS26–VPS29–VPS35 plus sorting nexins), which retrieves cargo such as M6P receptors. Related complexes (such as Retriever/Commander with SNX17) recycle other cargo to the surface.

#### Late endosomes and lysosomes

As early endosomes mature, **Rab conversion** occurs. Rab5 is replaced by **Rab7** through the Mon1–Ccz1 GEF complex. The phosphoinositide switches from PI3P to PI(3,5)P2, and the lumen acidifies further (about pH 5.0–5.5).

**Multivesicular body (MVB) formation**

Membrane proteins marked with ubiquitin are recognized by the **ESCRT** (Endosomal Sorting Complex Required for Transport) machinery:

- **ESCRT-0** (HRS/STAM) binds ubiquitin and PI3P and concentrates cargo.
- **ESCRT-I and ESCRT-II** continue cargo recognition and membrane shaping.
- **ESCRT-III** (CHMP proteins) assembles into polymers that drive inward budding and scission of **intraluminal vesicles (ILVs)**.
- The AAA+ ATPase **VPS4** disassembles ESCRT-III for reuse.

An example is the activated, ligand-bound epidermal growth factor receptor (EGFR). It is ubiquitinated by the E3 ligase Cbl, sorted into ILVs, and degraded in the lysosome, which downregulates signaling.

**Lysosomal fusion and degradation**

Late endosomes fuse with lysosomes (or form hybrid organelles) through a process requiring Rab7, the **HOPS** tethering complex and SNAREs. Lysosomes contain about 60 acid hydrolases (proteases such as cathepsins, lipases, glycosidases, nucleases and sulfatases). They are protected from the hydrolases by a heavily glycosylated lysosomal membrane (LAMP1 and LAMP2). The **V-ATPase** pumps protons into the lumen to maintain acidity. Lysosomes also export products through specific transporters (for example NPC1 for cholesterol), act as a signaling platform (mTORC1), and can undergo calcium-triggered exocytosis to repair the plasma membrane.

#### Fates of internalized receptors

| Receptor / ligand | Event in endosome | Final fate |
| --- | --- | --- |
| Transferrin receptor (iron-loaded transferrin) | Iron dissociates at acidic pH; apotransferrin remains bound to the receptor | Complex recycles to the surface; apotransferrin dissociates at neutral extracellular pH |
| LDL receptor (LDL particle) | LDL dissociates at acidic pH; receptor recycles | LDL goes to lysosomes (cholesterol esters hydrolyzed by lysosomal acid lipase); receptor returns to the surface |
| LDL receptor with PCSK9 bound | PCSK9 prevents normal recycling | Receptor is diverted to lysosomal degradation |
| EGFR (EGF) | Ligand-activated, ubiquitinated | Sorted into ILVs, degraded in lysosome |
| pIgR (dimeric IgA) | Carried across polarized cell | Transcytosis to apical surface |
| M6P receptors | Release hydrolases at acidic pH | Retrograde return to TGN via retromer |

### Integrated View

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 430" width="920" height="430" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="920" height="430" fill="#ffffff" />
<text x="460" y="26" text-anchor="middle" font-size="17" font-weight="bold" fill="#222222">Secretory and Endocytic Pathways (svg_diagram)</text>
<text x="347" y="82" text-anchor="middle" font-size="11" fill="#555555">Golgi stack</text>
<rect x="20" y="90" width="80" height="50" rx="8" fill="#dbe9fb" stroke="#3b7dd8" stroke-width="1.5" />
<text x="60" y="120" text-anchor="middle" font-size="12" fill="#222222">ER</text>
<rect x="125" y="90" width="80" height="50" rx="8" fill="#e6f3e6" stroke="#3a9a5b" stroke-width="1.5" />
<text x="165" y="120" text-anchor="middle" font-size="12" fill="#222222">ERGIC</text>
<rect x="235" y="90" width="65" height="50" rx="8" fill="#fdf0d9" stroke="#d9822b" stroke-width="1.5" />
<text x="267" y="120" text-anchor="middle" font-size="12" fill="#222222">cis</text>
<rect x="315" y="90" width="65" height="50" rx="8" fill="#fdf0d9" stroke="#d9822b" stroke-width="1.5" />
<text x="347" y="120" text-anchor="middle" font-size="12" fill="#222222">medial</text>
<rect x="395" y="90" width="65" height="50" rx="8" fill="#fdf0d9" stroke="#d9822b" stroke-width="1.5" />
<text x="427" y="120" text-anchor="middle" font-size="12" fill="#222222">trans</text>
<rect x="490" y="90" width="80" height="50" rx="8" fill="#efe3f7" stroke="#8e6bbf" stroke-width="1.5" />
<text x="530" y="120" text-anchor="middle" font-size="12" fill="#222222">TGN</text>
<line x1="100" y1="115" x2="125" y2="115" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="205" y1="115" x2="235" y2="115" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="300" y1="115" x2="315" y2="115" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="380" y1="115" x2="395" y2="115" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="460" y1="115" x2="490" y2="115" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<path d="M165 90 C150 60 75 60 60 90" stroke="#444444" stroke-width="1.5" fill="none" stroke-dasharray="4 3" marker-end="url(#arr)" />
<text x="112" y="58" text-anchor="middle" font-size="10" fill="#444444">COPI</text>
<text x="112" y="158" text-anchor="middle" font-size="10" fill="#444444">COPII</text>
<text x="267" y="158" text-anchor="middle" font-size="10" fill="#666666">pH ~6.7</text>
<text x="530" y="158" text-anchor="middle" font-size="10" fill="#666666">pH ~6.0-6.3</text>
<line x1="570" y1="115" x2="666" y2="115" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<circle cx="690" cy="115" r="24" fill="#efe3f7" stroke="#8e6bbf" stroke-width="1.5" />
<text x="690" y="119" text-anchor="middle" font-size="10" fill="#222222">granule</text>
<line x1="714" y1="115" x2="858" y2="115" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="788" y="107" text-anchor="middle" font-size="10" fill="#444444">regulated (Ca2+)</text>
<path d="M570 100 C650 40 780 40 858 100" stroke="#444444" stroke-width="1.5" fill="none" marker-end="url(#arr)" />
<text x="715" y="48" text-anchor="middle" font-size="10" fill="#444444">constitutive secretion</text>
<rect x="860" y="50" width="14" height="380" fill="#3b7dd8" />
<text transform="translate(897,240) rotate(-90)" text-anchor="middle" font-size="12" fill="#222222">Plasma membrane</text>
<rect x="730" y="215" width="100" height="50" rx="8" fill="#e6f3e6" stroke="#3a9a5b" stroke-width="1.5" />
<text x="780" y="236" text-anchor="middle" font-size="11" fill="#222222">Recycling</text>
<text x="780" y="251" text-anchor="middle" font-size="11" fill="#222222">endosome</text>
<line x1="830" y1="240" x2="858" y2="240" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="844" y="232" text-anchor="middle" font-size="9" fill="#444444">Rab11</text>
<rect x="700" y="320" width="110" height="50" rx="8" fill="#e6f3e6" stroke="#3a9a5b" stroke-width="1.5" />
<text x="755" y="342" text-anchor="middle" font-size="11" fill="#222222">Early endosome</text>
<text x="755" y="358" text-anchor="middle" font-size="10" fill="#555555">Rab5, PI3P</text>
<line x1="858" y1="345" x2="810" y2="345" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="834" y="338" text-anchor="middle" font-size="10" fill="#444444">uptake</text>
<line x1="770" y1="320" x2="770" y2="266" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="790" y="295" text-anchor="start" font-size="9" fill="#444444">Rab4</text>
<rect x="520" y="320" width="110" height="50" rx="8" fill="#fbe0e0" stroke="#c0504d" stroke-width="1.5" />
<text x="575" y="342" text-anchor="middle" font-size="11" fill="#222222">Late endosome</text>
<text x="575" y="358" text-anchor="middle" font-size="10" fill="#555555">Rab7, MVB</text>
<line x1="700" y1="345" x2="630" y2="345" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="665" y="337" text-anchor="middle" font-size="9" fill="#444444">Rab5 to Rab7</text>
<rect x="340" y="320" width="100" height="50" rx="8" fill="#f6cfcf" stroke="#a63b38" stroke-width="1.5" />
<text x="390" y="342" text-anchor="middle" font-size="11" fill="#222222">Lysosome</text>
<text x="390" y="358" text-anchor="middle" font-size="10" fill="#555555">LAMP1/2</text>
<line x1="520" y1="345" x2="440" y2="345" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="480" y="337" text-anchor="middle" font-size="9" fill="#444444">HOPS</text>
<line x1="540" y1="140" x2="540" y2="320" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="530" y="235" text-anchor="end" font-size="10" fill="#444444">M6P-hydrolases</text>
<path d="M715 320 C695 250 600 200 566 142" stroke="#444444" stroke-width="1.5" fill="none" stroke-dasharray="4 3" marker-end="url(#arr)" />
<text x="655" y="190" text-anchor="start" font-size="10" fill="#444444">retromer</text>
<text x="755" y="388" text-anchor="middle" font-size="10" fill="#666666">pH ~6.0-6.5</text>
<text x="575" y="388" text-anchor="middle" font-size="10" fill="#666666">pH ~5.0-5.5</text>
<text x="390" y="388" text-anchor="middle" font-size="10" fill="#666666">pH ~4.5-5.0</text>
</svg>

```mermaid
flowchart LR
    subgraph S["Secretory pathway"]
        ER["ER"] -->|"COPII"| ERGIC["ERGIC"]
        ERGIC --> CG["cis-Golgi"]
        CG --> MG["medial-Golgi"]
        MG --> TG["trans-Golgi"]
        TG --> TGN["TGN"]
        ERGIC -.->|"COPI"| ER
        CG -.->|"COPI"| ERGIC
    end
    TGN --> CV["Constitutive carriers"]
    TGN --> SG["Secretory granules"]
    TGN -->|"AP-1, GGAs, M6P receptors"| LE["Late endosome"]
    CV --> PM["Plasma membrane"]
    SG -->|"Ca2+ trigger"| PM
    subgraph E["Endocytic pathway"]
        EE["Early endosome"] -->|"Rab5 to Rab7"| LE
        LE -->|"HOPS"| LY["Lysosome"]
        EE -->|"Rab4 or Rab11"| RE["Recycling endosome"]
    end
    PM -->|"CME, caveolar, CIE"| EE
    RE --> PM
    EE -.->|"retromer"| TGN
```

### Cargo Sorting Signals

| Signal | Recognized by | Outcome |
| --- | --- | --- |
| N-terminal signal peptide / transmembrane segment | SRP and Sec61 | ER entry |
| Di-acidic (DxE) and hydrophobic ER exit motifs | Sec24 isoforms | COPII export from ER |
| KDEL (C-terminal, soluble) | KDEL receptor | Retrieval to ER |
| KKXX (C-terminal, membrane) | Coatomer (COPI) | Retrieval to ER |
| Mannose 6-phosphate | M6P receptors | TGN → late endosome |
| YXXΦ | AP-1, AP-2, AP-3, AP-4 μ subunits | Endocytosis; TGN and endosome sorting; basolateral targeting |
| [D/E]XXXL[L/I] | AP complexes (σ and large subunits) | Endocytosis; lysosomal targeting |
| NPXY | PTB-domain adaptors (ARH, Dab2) | Clathrin-mediated endocytosis |
| Ubiquitin (mono- or multi-) | ESCRT-0 and other ubiquitin-binding adaptors | ILV sorting and degradation |
| GPI anchor / glycan determinants | Lipid-raft clustering and lectins | Apical delivery in epithelia |

### Experimental Approaches

| Method | Principle | Information gained |
| --- | --- | --- |
| Pulse-chase with radiolabeled amino acids | Label a cohort of proteins and follow its processing | Kinetics of folding, glycosylation and secretion |
| Endo H / PNGase F digestion | Endo H cleaves high-mannose and hybrid N-glycans but not complex glycans; PNGase F removes essentially all N-glycans | Endo H resistance indicates arrival at the medial Golgi or later |
| Temperature-sensitive VSV-G (ts045) | The protein is held in the ER at 40 °C, in the Golgi at 20 °C and released at 32 °C | Synchronized transport through the secretory pathway |
| RUSH (Retention Using Selective Hooks) | A reporter is retained by a hook and released by biotin | Synchronized, live-cell tracking of any cargo |
| Brefeldin A | Blocks Arf1 activation | Tests Golgi dependence of a process |
| Fluorescent transferrin / EGF / LDL uptake | Ligand binding at 4 °C, uptake at 37 °C | Rates and routes of endocytosis and recycling |
| Surface biotinylation and acid stripping | Tag or remove surface-bound protein | Quantifying internalization and recycling |
| Dynamin or clathrin perturbation (inhibitors, siRNA, dominant-negative constructs) | Block specific steps | Dependence on CME; inhibitor specificity can be limited, so confirm with genetic methods |
| pH-sensitive fluorophores (such as pHluorin) | Fluorescence changes with pH | Visualizing exocytosis and endosomal acidification |
| Electron microscopy, tomography, cryo-ET | High-resolution ultrastructure | Coat architecture, MVB morphology, Golgi organization |

### Practical Example: Receptor Trafficking Steady State

A simple two-pool model captures how rate constants set the distribution of a recycling receptor. Let $R_s$ be the surface pool and $R_i$ the internal (endosomal) pool, with:

- $k_s$: delivery of new receptors to the surface (per minute)
- $k_e$: internalization rate constant
- $k_r$: recycling rate constant
- $k_d$: rate constant for degradation from the internal pool

The rate equations are:

$$\frac{dR_s}{dt} = k_s + k_r R_i - k_e R_s$$



$$\frac{dR_i}{dt} = k_e R_s - (k_r + k_d) R_i$$

At steady state both derivatives are zero, which gives:

$$R_i = \frac{k_e R_s}{k_r + k_d}, \qquad R_s = \frac{k_s (k_r + k_d)}{k_e k_d}$$

Half-times follow from $t_{1/2} = \ln 2 / k$ for first-order processes. The model assumes first-order, non-saturable steps and ignores ligand binding, so real systems deviate from it.

**Example**

```python
import math

def steady_state(ks, ke, kr, kd):
    """Two-pool model: surface (Rs) <-> internal (Ri), degradation from Ri."""
    Rs = ks * (kr + kd) / (ke * kd)
    Ri = ke * Rs / (kr + kd)
    return Rs, Ri

ks = 10.0   # delivery of new receptors, arbitrary units per minute
ke = 0.30   # internalization rate constant, 1/min

print(f"t1/2 internalization = {math.log(2) / ke:.2f} min")
print(f"t1/2 recycling       = {math.log(2) / 0.10:.2f} min")

scenarios = {
    "Baseline":           (0.10, 0.01),
    "Ligand-driven loss": (0.10, 0.10),
    "Recycling block":    (0.01, 0.01),
}

for name, (kr, kd) in scenarios.items():
    Rs, Ri = steady_state(ks, ke, kr, kd)
    total = Rs + Ri
    print(f"{name:<20} Rs={Rs:8.2f}  Ri={Ri:8.2f}  total={total:8.2f}  surface={100 * Rs / total:6.2f}%")
```

**Output**

```text
t1/2 internalization = 2.31 min
t1/2 recycling       = 6.93 min
Baseline             Rs=  366.67  Ri= 1000.00  total= 1366.67  surface= 26.83%
Ligand-driven loss   Rs=   66.67  Ri=  100.00  total=  166.67  surface= 40.00%
Recycling block      Rs=   66.67  Ri= 1000.00  total= 1066.67  surface=  6.25%
```

Interpretation:

- At baseline, most receptors sit inside the cell at steady state because internalization is faster than recycling. This pattern resembles receptors such as the transferrin receptor, though the exact parameters differ by cell type.
- Increasing degradation (a stand-in for ligand-induced ubiquitination and lysosomal sorting) lowers the total pool sharply, which is the logic of **receptor downregulation**.
- Blocking recycling shifts receptors into the intracellular pool and depletes the surface pool about 5.5-fold relative to baseline, even though total receptor number barely changes. This explains how defects in recycling machinery (for example retromer-related or Rab11-related defects) can impair surface signaling without changing total protein levels.

### Disease Connections

| Condition | Defect | Pathway affected |
| --- | --- | --- |
| Cystic fibrosis (ΔF508 CFTR) | Misfolded CFTR recognized by ER quality control | ER retention and ERAD |
| α1-Antitrypsin deficiency (Z variant) | Polymerization in the ER | ER retention; liver injury from accumulation |
| Familial hypercholesterolemia | LDL receptor mutations (including internalization-defective forms) | Clathrin-mediated uptake of LDL |
| I-cell disease (mucolipidosis II) | GlcNAc-1-phosphotransferase deficiency | M6P tagging; hydrolases secreted instead of delivered |
| Lysosomal storage disorders (Gaucher, Tay–Sachs, Niemann–Pick C) | Defective hydrolases or lysosomal transporters | Lysosomal degradation and export |
| Cranio-lenticulo-sutural dysplasia | SEC23A mutation | COPII-dependent collagen export |
| Hermansky–Pudlak syndrome | AP-3 or BLOC complex defects | Lysosome-related organelle biogenesis |
| Parkinson's disease (VPS35 D620N) | Retromer dysfunction | Endosomal recycling and retrograde sorting |
| Cholera and Shiga toxin intoxication | Toxins exploit endocytosis and retrograde transport to the ER | Endosome → Golgi → ER trafficking |

Pathogens also use these pathways. Influenza virus relies on endosomal acidification to trigger fusion, and diphtheria toxin depends on endosomal pH for translocation into the cytosol. Disease associations vary in strength and mechanism, and many are active research areas.

### Common Misconceptions

- **The Golgi is not a static set of vesicle-linked compartments.** For many cargoes, evidence favors cisternal maturation, with COPI recycling resident enzymes backward, though the contribution of other mechanisms is debated.
- **Constitutive secretion is not purely passive.** It involves sorting machinery, tethers and SNAREs, even if it lacks a stimulus-regulated step.
- **Early endosomes are not a single fixed organelle.** They mature into late endosomes by Rab conversion and phosphoinositide switching.
- **Endocytosis is not only clathrin-mediated.** Several clathrin-independent routes, including macropinocytosis and caveolar and CLIC/GEEC pathways, carry substantial cargo flux in many cells.
- **Acidification is not just for degradation.** It also drives ligand–receptor dissociation, coupled transport and fusion competence.
- **Receptors are not consumed after one trip.** Many recycling receptors (such as the LDL and transferrin receptors) make numerous round trips over their lifetimes.

**Conclusion**

The secretory and endocytic pathways form a continuous, dynamic membrane network. COPII, COPI and clathrin coats, Rab GTPases, phosphoinositide codes and SNAREs let cells move cargo precisely while maintaining the distinct identities of ER, Golgi, endosomes and lysosomes. Sorting signals, glycan modifications, pH gradients and ubiquitin decide whether a given protein is folded and exported, retrieved, recycled, secreted on demand or degraded. Failures in individual steps underlie many inherited and acquired diseases.

**Related Topics**

- Signal peptides, SRP and co-translational translocation
- ER quality control, ERAD and the unfolded protein response
- COPII and COPI coat structure and regulation
- Golgi organization, glycosylation enzymes and maturation models
- Mannose 6-phosphate pathway and lysosomal storage disorders
- Clathrin adaptors, dynamin and mechanics of vesicle scission
- Caveolae, clathrin-independent endocytosis and macropinocytosis
- Rab GTPases, effectors and Rab conversion
- Retromer, sorting nexins and endosomal recycling
- ESCRT machinery and multivesicular body biogenesis
- Lysosome biology, TFEB and mTORC1 signaling
- Autophagy and its fusion with lysosomes
- Epithelial polarity and transcytosis
- Unconventional protein secretion and extracellular vesicles