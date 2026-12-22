## Lysosomal Targeting

### Overview

Lysosomes are acidic, membrane-bound organelles that degrade macromolecules using roughly 60 soluble acid hydrolases (proteases, glycosidases, lipases, sulfatases, nucleases, phosphatases). Their limiting membrane carries a few hundred integral and peripheral proteins, including structural glycoproteins (LAMP1, LAMP2), transporters, channels, and the vacuolar H⁺-ATPase (V-ATPase). Because these proteins are synthesized in the endoplasmic reticulum (ER) and Golgi, cells need dedicated sorting machinery to deliver them to the lysosome and keep them out of the secretory pathway.

Three broad strategies exist:

1. **Mannose 6-phosphate (M6P)-dependent sorting** of soluble hydrolases, the dominant pathway.
2. **M6P-independent receptor-mediated sorting** of selected soluble and membrane proteins (for example sortilin and LIMP-2).
3. **Cytosolic signal-based sorting** of lysosomal membrane proteins through adaptor protein (AP) complexes and GGA proteins.

**Key Points**

- Soluble lysosomal hydrolases are recognized by the Golgi enzyme GlcNAc-1-phosphotransferase (GNPT), which recognizes a three-dimensional "signal patch" on the folded protein, not a linear sequence.
- The M6P tag is generated in two enzymatic steps (GNPT, then the uncovering enzyme) and read by two receptors, CI-MPR and CD-MPR.
- Receptor-ligand dissociation in acidic endosomes and receptor recycling let a small pool of receptors serve many rounds of transport.
- Lysosomal membrane proteins use short cytosolic motifs (tyrosine-based and dileucine-based) read by AP-1, AP-2, AP-3, and GGAs.
- Defects in this machinery cause lysosomal storage disorders such as I-cell disease (mucolipidosis II).
- Details vary by cell type, species, and individual cargo; the pathways described are the consensus model.

### Compartment Properties Relevant to Targeting

Targeting depends on a pH gradient along the biosynthetic and endocytic routes. The values below are approximate and vary with cell type and measurement method.

| Compartment | Approximate luminal pH | Role in targeting |
| --- | --- | --- |
| Cytosol | ~7.2 | Site of adaptor and coat protein binding to cytosolic motifs |
| ER | ~7.2 | N-glycosylation, folding, quality control |
| cis-Golgi | ~6.5–6.7 | GNPT acts here |
| trans-Golgi network (TGN) | ~6.0–6.5 | Uncovering enzyme acts; MPRs bind cargo |
| Early endosome | ~6.0–6.5 | Sorting and MPR-ligand dissociation begins |
| Late endosome | ~5.0–5.5 | Complete ligand release; fusion with lysosomes |
| Lysosome | ~4.5–5.0 | Hydrolase activation and substrate degradation |

### Pathway Map

```mermaid
flowchart TD
    A["Newly synthesized lysosomal protein enters ER"] --> B{"Soluble or membrane-bound?"}
    B -->|Soluble hydrolase| C["N-glycosylation on Asn-X-Ser/Thr"]
    C --> D{"Carries signal patch recognized by GNPT?"}
    D -->|Yes| E["GNPT adds GlcNAc-1-phosphate in cis-Golgi"]
    E --> F["UCE removes GlcNAc in TGN, exposing M6P"]
    F --> G["CI-MPR or CD-MPR binds M6P"]
    G --> H["GGA / AP-1 clathrin-coated vesicle"]
    H --> I["Endosome: acidic pH releases enzyme"]
    I --> J["Lysosome: proteolytic maturation and activity"]
    I --> K["MPR recycles to TGN via retromer"]
    K --> G
    D -->|No| L["M6P-independent receptors: sortilin, LIMP-2"]
    L --> H
    B -->|Membrane protein| M["Cytosolic sorting motif: YXXPhi or dileucine"]
    M --> N{"Adaptor complex"}
    N -->|AP-1 / GGA| O["TGN to endosome carriers"]
    N -->|AP-3| P["Direct route to lysosome"]
    N -->|AP-2| Q["Endocytosis from plasma membrane"]
    O --> J
    P --> J
    Q --> J
```

### The Mannose 6-Phosphate Pathway

#### Step 1: Synthesis and N-Glycosylation in the ER

Lysosomal hydrolases are synthesized on ER-bound ribosomes, translocated through the Sec61 translocon, and lose their N-terminal signal peptide. The oligosaccharyltransferase (OST) complex transfers the precursor oligosaccharide $\mathrm{Glc_3Man_9GlcNAc_2}$ en bloc onto Asn residues in Asn-X-Ser/Thr sequons (X is any residue except Pro). Glucosidases I and II trim the glucose residues, the calnexin/calreticulin cycle assists folding, and correctly folded proteins exit the ER in COPII vesicles. Proper folding is essential for the next step, because GNPT recognizes the folded conformation.

#### Step 2: Recognition and Phosphotransfer by GNPT in the cis-Golgi

GlcNAc-1-phosphotransferase (GNPT, also called UDP-N-acetylglucosamine:lysosomal enzyme N-acetylglucosamine-1-phosphotransferase) is a hexamer of subunits $\alpha_2\beta_2\gamma_2$.

- The α and β subunits derive from one precursor encoded by *GNPTAB*. Site-1 protease (S1P, encoded by *MBTPS1*) cleaves the precursor in the Golgi to generate mature α and β.
- The γ subunit is encoded by *GNPTG* and contains an MRH (mannose 6-phosphate receptor homology) domain that enhances phosphorylation efficiency.
- GNPT transfers GlcNAc-1-phosphate from UDP-GlcNAc to carbon 6 of selected terminal α1,2-linked mannose residues on high-mannose N-glycans, forming a phosphodiester (GlcNAc-P-6-Man).

$$\text{UDP-GlcNAc} + \text{Man-(R)} \rightarrow \text{GlcNAc-P-6-Man-(R)} + \text{UMP}$$

**Selectivity.** GNPT distinguishes lysosomal hydrolases from the many other glycoproteins in the Golgi by recognizing a conformation-dependent signal patch, a surface cluster of lysine residues positioned at a characteristic distance (reported ~34 Å between key lysines) from the glycan acceptor site. No single linear sequence defines the patch, which is why it was historically hard to identify. Cryo-EM structures of the GNPT complex have since clarified how the subunits engage substrates, though the details of patch recognition are still an active research area.

#### Step 3: Uncovering by NAGPA in the TGN

In the TGN, N-acetylglucosamine-1-phosphodiester α-N-acetylglucosaminidase, the "uncovering enzyme" (UCE, encoded by *NAGPA*), hydrolyzes the phosphodiester bond and releases GlcNAc. This leaves a terminal mannose 6-phosphate monoester, the functional recognition marker.

$$\text{GlcNAc-P-6-Man-(R)} + \text{H}_2\text{O} \rightarrow \text{GlcNAc} + \text{M6P-(R)}$$

Each hydrolase typically carries several phosphorylated glycans, and multivalent presentation substantially raises binding affinity for the receptors.

#### Step 4: Binding to Mannose 6-Phosphate Receptors

In the TGN lumen (pH ~6.0–6.5), M6P-bearing enzymes bind the two M6P receptors (MPRs), the cation-independent MPR (CI-MPR, also IGF2R) and the cation-dependent MPR (CD-MPR). Both are type I transmembrane proteins with short cytosolic tails that carry sorting motifs.

#### Step 5: Packaging into Clathrin-Coated Vesicles

The cytosolic tails of MPRs contain acidic-cluster dileucine motifs (of the DXXLL type) and tyrosine-based motifs. The tails are recognized by:

- **GGA proteins (GGA1–3):** Golgi-localized, γ-ear-containing, ARF-binding proteins. The VHS domain binds the DXXLL motif, the GAT domain binds active ARF1 (ARF1-GTP), and the hinge region recruits clathrin and accessory factors. Casein kinase 2 (CK2) phosphorylation of a serine in the acidic cluster enhances GGA binding.
- **AP-1:** a heterotetrameric adaptor that also contributes to MPR sorting and clathrin recruitment at the TGN and endosomes.

Clathrin-coated vesicles bud from the TGN, uncoat, and fuse with early or late endosomes.

#### Step 6: Ligand Release in Endosomes

As endosomes acidify (V-ATPase activity), the affinity of the MPRs for M6P drops and the cargo dissociates into the lumen. Free hydrolases are delivered to lysosomes by endosome maturation and by endosome-lysosome fusion, which involves Rab7, the HOPS tethering complex, and SNARE proteins.

#### Step 7: Receptor Recycling

Empty MPRs are retrieved from endosomes to the TGN by retromer (VPS26–VPS29–VPS35) together with sorting nexin (SNX) BAR-domain proteins. TIP47 (PLIN3) and Rab9 have also been implicated in late-endosome-to-TGN return of MPRs, although the precise contribution of each factor remains debated. A fraction of CI-MPR (roughly 10% at steady state) reaches the plasma membrane, where it binds M6P-tagged enzymes that escaped intracellular sorting and endocytoses them through AP-2 and clathrin (the secretion-recapture route).

#### Step 8: Maturation

After delivery, hydrolases are typically proteolytically processed from inactive proenzymes into active mature forms (for example by cathepsins), and some phosphate groups are removed by lysosomal phosphatases. Maturation also confirms arrival in the correct compartment, because processing generally requires the acidic, protease-rich lumen.

### Illustration of the M6P Route

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 350" width="100%" role="img" aria-label="M6P-dependent lysosomal targeting (svg_diagram)">
<title>M6P-Dependent Lysosomal Targeting (svg_diagram)</title>
<rect width="800" height="350" fill="#ffffff" stroke="#d1d5db" />
<text x="400" y="22" font-family="Arial, sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#111827">M6P-Dependent Lysosomal Targeting (svg_diagram)</text>
<rect x="300" y="40" width="300" height="38" rx="8" fill="#f3f4f6" stroke="#6b7280" />
<text x="450" y="64" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111827">Plasma membrane / extracellular space</text>
<rect x="20" y="120" width="110" height="70" rx="10" fill="#dbeafe" stroke="#1d4ed8" />
<text x="75" y="145" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111827">ER</text>
<text x="75" y="163" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">signal peptide,</text>
<text x="75" y="177" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">N-glycosylation</text>
<rect x="170" y="120" width="110" height="70" rx="10" fill="#dcfce7" stroke="#15803d" />
<text x="225" y="145" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111827">cis-Golgi</text>
<text x="225" y="163" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">GNPT adds</text>
<text x="225" y="177" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">GlcNAc-P to Man</text>
<rect x="320" y="120" width="110" height="70" rx="10" fill="#fef9c3" stroke="#a16207" />
<text x="375" y="145" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111827">TGN</text>
<text x="375" y="163" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">UCE exposes M6P;</text>
<text x="375" y="177" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">MPRs bind cargo</text>
<rect x="470" y="120" width="120" height="70" rx="10" fill="#fee2e2" stroke="#b91c1c" />
<text x="530" y="145" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111827">Endosome</text>
<text x="530" y="163" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">pH ~6.0 to 5.0:</text>
<text x="530" y="177" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">ligand release</text>
<rect x="640" y="120" width="130" height="70" rx="10" fill="#ede9fe" stroke="#6d28d9" />
<text x="705" y="145" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111827">Lysosome</text>
<text x="705" y="163" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">pH ~4.5 to 5.0:</text>
<text x="705" y="177" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">mature hydrolases</text>
<line x1="130" y1="155" x2="168" y2="155" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="280" y1="155" x2="318" y2="155" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="430" y1="155" x2="468" y2="155" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="590" y1="155" x2="638" y2="155" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="375" y1="118" x2="375" y2="80" stroke="#374151" stroke-width="2" stroke-dasharray="4 3" marker-end="url(#arr)" />
<line x1="530" y1="80" x2="530" y2="118" stroke="#374151" stroke-width="2" stroke-dasharray="4 3" marker-end="url(#arr)" />
<path d="M 530 192 C 530 270, 375 270, 375 192" fill="none" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="150" y="212" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">COPII</text>
<text x="300" y="212" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">transit</text>
<text x="450" y="212" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">GGA/AP-1/clathrin</text>
<text x="615" y="212" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">fusion/maturation</text>
<text x="383" y="104" font-family="Arial, sans-serif" font-size="11" fill="#111827">missorted: secretion</text>
<text x="538" y="104" font-family="Arial, sans-serif" font-size="11" fill="#111827">endocytosis (AP-2)</text>
<text x="450" y="290" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111827">MPR recycling (retromer, SNX-BAR, Rab9)</text>
<text x="400" y="330" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#374151">M6P = mannose 6-phosphate; GNPT = GlcNAc-1-phosphotransferase; UCE = uncovering enzyme (NAGPA); MPR = M6P receptor</text>
</svg>

### Mannose 6-Phosphate Receptors

| Property | CI-MPR (IGF2R) | CD-MPR |
| --- | --- | --- |
| Size | ~300 kDa | ~46 kDa |
| Extracytoplasmic domains | 15 MRH-type repeats | 1 MRH domain |
| Oligomeric state | Dimer (monomers also reported) | Dimer (higher oligomers reported) |
| M6P-binding sites | Domains 3 and 9 (high affinity), domain 5 (lower affinity) | One per monomer |
| Cation requirement | No | Named for enhanced binding with divalent cations (variable by assay) |
| Other ligands | IGF2 (domain 11), retinoic acid, latent TGF-β, granzyme B, prorenin | Few reported |
| Plasma membrane fraction | Significant; endocytic via AP-2 | Minor |
| Mouse knockout | Perinatal lethality from excess IGF2; rescued by *Igf2* deletion | Mild lysosomal enzyme defects |
| Double knockout | Severe missorting resembling I-cell disease |  |

Monovalent M6P binds with affinity on the order of micromolar, while multivalent, multiply phosphorylated hydrolases bind with much higher apparent (avidity-driven) affinity. CI-MPR is more efficient at binding and endocytosing extracellular ligands, whereas the two receptors partially compensate for each other in the TGN.

### pH-Dependent Ligand Release

The phosphate monoester of M6P has a second ionization with an approximate pKa near 6. The fractional population of the dianionic form follows the Henderson–Hasselbalch relationship:

$$f_{\mathrm{A^{2-}}} = \frac{1}{1 + 10^{\,\mathrm{p}K_a - \mathrm{pH}}}$$

**Example.** Assuming $\mathrm{p}K_a \approx 6.1$ for the free sugar phosphate:

| pH (compartment) | $f_{\mathrm{A^{2-}}}$ |
| --- | --- |
| 7.4 (plasma membrane/extracellular) | 0.95 |
| 6.5 (TGN/early endosome) | 0.72 |
| 6.0 (early/sorting endosome) | 0.44 |
| 5.5 (late endosome) | 0.20 |
| 5.0 (late endosome/lysosome) | 0.07 |

This simple model reproduces the trend that the receptor-preferred ionization state becomes less populated as pH falls. [Inference] The model oversimplifies the mechanism, because receptor residues (including histidines in CD-MPR) also change protonation and conformation, and the pKa of the receptor-bound phosphate differs from the free value. In practice, binding is strong at pH ~6.3–7.4 and weak below approximately pH 5.5–6.0, which matches the endosomal pH range where ligand release occurs.

### M6P-Independent Targeting of Soluble Proteins

Cells lacking GNPT (as in I-cell disease) still maintain some lysosomal enzymes, particularly in hepatocytes and Kupffer cells, demonstrating alternative routes.

| Receptor | Cargo (examples) | Notes |
| --- | --- | --- |
| Sortilin (VPS10-domain receptor) | Prosaposin, GM2 activator protein, acid sphingomyelinase, cathepsins D and H | Binds GGAs and AP-1 through its cytosolic tail |
| LIMP-2 (SCARB2) | β-Glucocerebrosidase (GCase) | Binds GCase at neutral pH in the ER/Golgi and releases it at acidic pH |
| Mannose receptor and related lectins | Exogenous mannose-terminated enzymes in macrophages | Basis for macrophage-targeted enzyme therapy in Gaucher disease |
| LRP1 and others | Prosaposin complexes, other extracellular ligands | Uptake rather than biosynthetic sorting |

Mutations in *SCARB2* cause action myoclonus–renal failure syndrome, and loss of LIMP-2 reduces lysosomal GCase.

### Targeting of Lysosomal Membrane Proteins

Most lysosomal membrane proteins reach their destination by cytosolic sorting motifs, with no M6P involvement. The motifs are short, located in cytosolic tails or loops, and recognized by AP complexes.

| Motif | Consensus | Adaptor subunits | Example |
| --- | --- | --- | --- |
| Tyrosine-based | $\mathrm{YXX\Phi}$ ($\Phi$ = L, I, M, F, V; X = any) | μ subunits of AP-1, AP-2, AP-3, AP-4 | LAMP1 (C-terminus ends GYQTI) |
| Dileucine-based | $[\mathrm{DE}]\mathrm{XXXL}[\mathrm{LI}]$ | γ–σ1 (AP-1), δ–σ3 (AP-3), α–σ2 (AP-2) | LIMP-2 (DERAPLI) |
| Acidic-cluster dileucine | $\mathrm{DXXLL}$ | VHS domain of GGAs | CI-MPR, CD-MPR, sortilin |

Motif position relative to the transmembrane segment and neighboring acidic residues strongly influence adaptor selectivity and efficiency.

| Adaptor | Main compartment | Role in lysosomal targeting |
| --- | --- | --- |
| AP-1 (with clathrin) | TGN and endosomes | TGN-to-endosome transport of MPRs and some membrane proteins |
| AP-2 (with clathrin) | Plasma membrane | Endocytosis of proteins that reached the surface (indirect route), including CI-MPR |
| AP-3 | Endosomes and TGN | Direct delivery of LAMP1, CD63, and LIMP-2 to lysosomes; also lysosome-related organelles (melanosomes) |
| GGA1–3 | TGN | MPR and sortilin sorting through DXXLL signals |

Two routes to the lysosome have been described: a direct route (TGN to endosome to lysosome via AP-1, GGAs, and AP-3) and an indirect route (TGN to plasma membrane to AP-2-mediated endocytosis to lysosome). The relative use of each route differs between proteins and cell types. Defects in AP-3 cause Hermansky–Pudlak syndrome (type 2, *AP3B1*; type 10, *AP3D1*).

### Other Routes Delivering Proteins to Lysosomes

- **Endosomal sorting complexes required for transport (ESCRT) and multivesicular body (MVB) sorting:** ubiquitinated membrane proteins on endosomes are recognized by ESCRT-0 (HRS, STAM), then ESCRT-I, -II, and -III, and packaged into intraluminal vesicles. When the MVB fuses with a lysosome, the vesicles and their cargo are degraded. VPS4 ATPase disassembles ESCRT-III. This route removes receptors (for example activated EGFR) and some surplus membrane proteins.
- **Macroautophagy:** cytosolic material is engulfed by autophagosomes that fuse with lysosomes, delivering substrates for degradation.
- **Chaperone-mediated autophagy (CMA):** cytosolic proteins with a KFERQ-like motif are recognized by HSC70 and translocated across the lysosomal membrane through LAMP-2A.

These pathways deliver substrates for degradation rather than building the lysosome's resident protein set, but they depend on the same lysosomal membrane proteins and hydrolases.

### Regulation of Lysosomal Biogenesis

The transcription factor TFEB (and related MiT/TFE family members) binds CLEAR (Coordinated Lysosomal Expression and Regulation) elements in promoters of many lysosomal genes, including hydrolases, V-ATPase subunits, and LAMP1. Under nutrient-rich conditions, mTORC1 phosphorylates TFEB and retains it in the cytosol; starvation or lysosomal stress releases TFEB, which moves to the nucleus and increases lysosomal capacity. This coordinates the quantity of lysosomal proteins with the cell's degradative demand.

### Clinical Relevance

| Disorder | Gene(s) | Defect | Features |
| --- | --- | --- | --- |
| Mucolipidosis II (I-cell disease) | *GNPTAB* | Severe loss of GNPT activity; hydrolases lack M6P and are secreted | Severe skeletal and developmental disease, cytoplasmic inclusions in fibroblasts, elevated hydrolases in plasma |
| Mucolipidosis III α/β (pseudo-Hurler polydystrophy) | *GNPTAB* | Residual GNPT activity | Milder, later onset |
| Mucolipidosis III γ | *GNPTG* | Defective γ subunit | Mild, slowly progressive |
| *NAGPA* variants | *NAGPA* | Reduced uncovering enzyme function | Association with persistent stuttering was reported; replication has been inconsistent across studies |
| Action myoclonus–renal failure syndrome | *SCARB2* | LIMP-2 deficiency | Reduced lysosomal GCase |
| Hermansky–Pudlak syndrome 2 and 10 | *AP3B1*, *AP3D1* | AP-3 deficiency | Albinism, bleeding defects, immunodeficiency |

In I-cell disease, mesenchymal cells such as fibroblasts are severely affected, while liver and some other tissues retain relatively normal lysosomal enzyme content through M6P-independent pathways. Clinical severity varies with the extent of residual activity.

**Therapeutic implications**

- **Enzyme replacement therapy (ERT)** frequently relies on the same CI-MPR-mediated endocytosis. Recombinant enzymes with M6P-containing glycans are taken up from the circulation and delivered to lysosomes. For Pompe disease, avalglucosidase alfa and cipaglucosidase alfa were engineered with increased M6P content to improve uptake.
- ERT for Gaucher disease (for example imiglucerase) exposes terminal mannose residues to target the macrophage mannose receptor instead.
- The blood-brain barrier limits uptake of intravenous enzymes in central nervous system disease, which motivates alternative delivery strategies such as intrathecal administration.

### Experimental Approaches

| Method | Principle | Typical readout |
| --- | --- | --- |
| Pulse-chase with immunoprecipitation | Metabolic labeling (³⁵S-methionine) followed by chase | Conversion of precursor to mature enzyme; secretion of precursor into medium |
| M6P-agarose or CI-MPR affinity chromatography | Binds M6P-containing glycoproteins | Isolation of M6P-modified proteome |
| Free M6P competition (~5 mM) | Blocks CI-MPR binding | Inhibits uptake of extracellular enzymes (cross-correction assays) |
| Weak bases (NH₄Cl, chloroquine) | Raise endosomal pH, preventing ligand release and receptor recycling | Hypersecretion of lysosomal enzyme precursors |
| Bafilomycin A1 | Inhibits V-ATPase | Loss of acidification, impaired maturation and ligand release |
| Brefeldin A | Blocks ARF1 activation by GBF1/BIG GEFs | Disrupts Golgi/TGN transport and coat recruitment |
| siRNA or CRISPR knockout (GNPTAB, GGA, AP-1, sortilin, LIMP-2) | Removes components | Missorting of specific cargos, lysosomal enzyme activity in cell lysates and medium |
| Immunofluorescence colocalization (LAMP1, cathepsin D, MPRs) | Localization imaging | Lysosomal versus Golgi or secretory localization |

### Example: Tracking Cathepsin D Maturation by Pulse-Chase

**Example**

Cultured human fibroblasts are pulse-labeled with ³⁵S-methionine for 15 minutes and chased in unlabeled medium. Cathepsin D is immunoprecipitated from cell lysate and medium at defined times and resolved by SDS-PAGE. Parallel conditions include untreated wild-type cells, wild-type cells treated with 10 mM NH₄Cl, and fibroblasts from a patient with I-cell disease.

**Output**

Idealized expected pattern (apparent molecular masses and timings vary with cell type and gel conditions):

| Condition | Cell-associated forms | Medium |
| --- | --- | --- |
| Wild-type, chase 0 min | Procathepsin D (~52 kDa) | None |
| Wild-type, chase 60–120 min | Intermediate (~48 kDa) | Little |
| Wild-type, chase 240 min | Mature chains (~34 kDa heavy and ~14 kDa light) | Little |
| Wild-type + NH₄Cl | Mostly precursor | Increased secreted ~52 kDa precursor |
| I-cell disease fibroblasts | Reduced intracellular processing | Large amount of secreted precursor |

Interpretation: the precursor-to-mature conversion marks arrival in acidic endosomal and lysosomal compartments. Weak bases and GNPT deficiency both cause cargo to be secreted but through different mechanisms (blocked receptor recycling versus absent M6P tag).

### Example: Scanning Cytosolic Tails for Sorting Motifs

A simple regular-expression scan highlights candidate adaptor-binding motifs in a cytosolic sequence. Zero-width lookahead is used so overlapping matches are found.

**Example**

```python
import re

# Overlapping-match patterns (lookahead captures overlapping hits)
PATTERNS = {
    "YXXPhi (Phi = L/I/M/F/V)": re.compile(r"(?=(Y..[LIMFV]))"),
    "[DE]XXXL[LI]":             re.compile(r"(?=([DE]...L[LI]))"),
}

tails = {
    "LAMP1 C-terminal tail (human)": "RKRSHAGYQTI",
    "LIMP-2 dileucine region":       "DERAPLI",
    "Synthetic negative control":    "GSGSAAGSGSA",
}

for name, seq in tails.items():
    print(f"{name}: {seq}")
    found = False
    for label, rx in PATTERNS.items():
        for m in rx.finditer(seq):
            found = True
            print(f"  {label:<26} start={m.start(1) + 1:>2}  match={m.group(1)}")
    if not found:
        print("  no canonical motif found")
```

**Output**



```
LAMP1 C-terminal tail (human): RKRSHAGYQTI
  YXXPhi (Phi = L/I/M/F/V)   start= 8  match=YQTI
LIMP-2 dileucine region: DERAPLI
  [DE]XXXL[LI]               start= 2  match=ERAPLI
Synthetic negative control: GSGSAAGSGSA
  no canonical motif found
```

Sequence matches are necessary but not sufficient evidence of function. Real signals also depend on cytosolic topology, distance from the membrane, neighboring acidic or phosphorylatable residues, and experimental validation (for example mutating the motif and testing localization).

**Conclusion**

Lysosomal targeting integrates glycan chemistry, receptor biology, vesicle coat assembly, and compartmental pH. Soluble hydrolases acquire an M6P marker through the conformation-sensing activity of GNPT and the uncovering enzyme, are captured by MPRs in the TGN, and are released in acidified endosomes while the receptors recycle. Membrane proteins depend on cytosolic motifs read by AP complexes and GGAs, and a set of M6P-independent receptors such as sortilin and LIMP-2 covers selected cargos. Failures in these systems explain I-cell disease and related disorders, and the pathway is directly exploited in enzyme replacement therapies.

**Related Topics**

- Mucolipidosis and other lysosomal storage disorders (genetics, biochemistry, and therapies)
- Clathrin-coated vesicle formation and adaptor protein complexes (AP-1 to AP-5)
- Retromer, sorting nexins, and endosomal recycling
- Endosome maturation, Rab conversion (Rab5 to Rab7), and HOPS-mediated lysosome fusion
- ESCRT machinery and multivesicular body biogenesis
- Autophagy and chaperone-mediated autophagy
- TFEB/MiT family regulation and the CLEAR network
- Lysosome-related organelles (melanosomes, platelet dense granules)
- Glycosylation quality control (calnexin/calreticulin cycle, ERAD)
- Enzyme replacement and substrate reduction therapy design