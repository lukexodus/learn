## Glycosylation


### Overview

**Glycosylation** is the enzymatic attachment of carbohydrate chains (glycans) to proteins and lipids. It is the most structurally diverse and abundant co- and post-translational modification of secretory and membrane proteins. A protein that carries glycans is a **glycoprotein**. A large share of the proteins that traverse the endomembrane system are glycosylated, and the machinery is distributed along the secretory pathway:

- **Cytosol:** synthesis of nucleotide sugar donors, early steps of lipid-linked oligosaccharide (LLO) assembly, and O-GlcNAc modification of cytosolic and nuclear proteins.
- **Endoplasmic reticulum (ER):** en bloc transfer of N-glycans, initial N-glycan trimming, O-mannosylation, O-fucosylation, O-glucosylation, C-mannosylation, and glycosylphosphatidylinositol (GPI) anchor assembly.
- **Golgi apparatus:** N-glycan maturation, mucin-type O-glycosylation, proteoglycan glycosaminoglycan (GAG) chain assembly, terminal capping (sialylation, fucosylation, sulfation), and mannose 6-phosphate tagging of lysosomal enzymes.

Three formal concepts are restated here so the topic is self-contained:

- **Endomembrane secretory pathway:** the ER → Golgi → plasma membrane/lysosome route that processes newly synthesized secretory and membrane proteins. Cargo moves in COPII vesicles from the ER and returns in COPI vesicles.
- **Nucleotide sugar:** an activated monosaccharide donor (for example UDP-GlcNAc or GDP-mannose) that glycosyltransferases use to build glycans.
- **Glycosyltransferase:** an enzyme that transfers a sugar from a donor onto an acceptor (a protein, lipid, or growing glycan) with defined linkage and anomeric specificity.

**Key Points**

- Glycans are assembled by a template-independent process. Their structure depends on enzyme expression, enzyme localization, donor availability, and substrate accessibility, not on a genetic template.
- Glycosylation serves structural, quality-control, trafficking, and recognition roles, so one modification participates in folding, stability, sorting, and cell communication.
- A single glycosylation site can carry many different glycan structures (glycoforms), a property called heterogeneity.
- Mutations in glycosylation genes cause the **congenital disorders of glycosylation (CDG)**, a large group of multisystem diseases.

### Classification of Protein Glycosylation

| Type | Linkage to protein | Site of initiation | Donor | Typical features |
| --- | --- | --- | --- | --- |
| N-linked | GlcNAc-β-N-Asn | ER | Dol-PP-glycan (LLO) | Occurs at N-X-S/T sequons; large pre-assembled 14-sugar precursor |
| Mucin-type O-linked | GalNAc-α-O-Ser/Thr | Golgi (cis to trans) | UDP-GalNAc | Added by up to 20 ppGalNAc-T isoforms in humans; no strict consensus sequence |
| O-GlcNAc | GlcNAc-β-O-Ser/Thr | Cytosol, nucleus, mitochondria | UDP-GlcNAc | Single, reversible sugar; OGT adds, OGA removes |
| O-mannose | Man-α-O-Ser/Thr | ER | Dol-P-Man | Required for α-dystroglycan function |
| O-fucose | Fuc-α-O-Ser/Thr | ER | GDP-Fuc | EGF repeats (POFUT1) and thrombospondin repeats (POFUT2) |
| O-glucose | Glc-β-O-Ser | ER | UDP-Glc | EGF repeats (POGLUT1), e.g., Notch |
| Proteoglycan (xylose-linked) | Xyl-β-O-Ser | ER/cis-Golgi | UDP-Xyl | Elongated into heparan sulfate or chondroitin/dermatan sulfate chains |
| C-mannose | Man-α-C-Trp | ER | Dol-P-Man | Tryptophan in WxxW motifs, added by DPY19 enzymes |
| GPI anchor | Glycan–ethanolamine amide at C-terminus | ER | Multiple | Replaces a C-terminal hydrophobic signal and attaches protein to the outer leaflet |

**Note on terminology:** **Glycation** is the non-enzymatic reaction of reducing sugars with amino groups. It is distinct from enzymatic glycosylation and is not covered here.

### Building Blocks

#### Monosaccharides in Vertebrate Glycoproteins

| Sugar | Abbreviation | Common position |
| --- | --- | --- |
| D-Glucose | Glc | LLO precursor caps; O-glucose |
| D-Mannose | Man | N-glycan core and oligomannose arms; O-mannose |
| D-Galactose | Gal | Antennae of complex N-glycans; O-glycan cores |
| N-Acetylglucosamine | GlcNAc | N-glycan core, antennae, O-GlcNAc |
| N-Acetylgalactosamine | GalNAc | Mucin-type O-glycan initiation; chondroitin sulfate |
| L-Fucose | Fuc | Core and antennary fucosylation; blood group antigens; O-fucose |
| D-Xylose | Xyl | Proteoglycan linker |
| D-Glucuronic acid, L-Iduronic acid | GlcA, IdoA | Glycosaminoglycans |
| N-Acetylneuraminic acid (sialic acid) | Neu5Ac | Terminal capping sugar |

Humans cannot synthesize N-glycolylneuraminic acid (Neu5Gc) because the gene encoding CMP-Neu5Ac hydroxylase (*CMAH*) is inactive. Many other mammals make it.

#### Nucleotide Sugar Donors and Transporters

| Donor | Made in | Used by |
| --- | --- | --- |
| UDP-Glc, UDP-Gal, UDP-GlcNAc, UDP-GalNAc, UDP-GlcA, UDP-Xyl | Cytosol (UDP-Xyl partly in the Golgi lumen) | Golgi and ER glycosyltransferases |
| GDP-Man, GDP-Fuc | Cytosol | Dol-P-Man synthesis; fucosyltransferases |
| CMP-Neu5Ac | Nucleus | Sialyltransferases |
| Dol-P-Man, Dol-P-Glc | Cytosolic face of the ER membrane | Lumenal steps of LLO assembly; O- and C-mannosylation |

Most glycosyltransferases face the ER or Golgi lumen, while donors are made in the cytosol. **Nucleotide sugar transporters (SLC35 family)** are antiporters that move a donor into the lumen in exchange for the corresponding nucleoside monophosphate that is produced when the sugar is transferred. Examples include SLC35A1 (CMP-sialic acid), SLC35A2 (UDP-Gal), and SLC35C1 (GDP-Fuc).

#### The Hexosamine Biosynthetic Pathway

Glucose enters the pathway as fructose 6-phosphate. Glutamine:fructose-6-phosphate amidotransferase (GFAT, encoded by *GFPT1/2*) converts it to glucosamine 6-phosphate, which is acetylated, isomerized, and uridylylated to give **UDP-GlcNAc**. This integrates glucose, amino acid, fatty acid (acetyl-CoA), and nucleotide (UTP) metabolism. Because UDP-GlcNAc supplies both N-glycan branching and O-GlcNAc modification, these processes respond to nutrient state.

### Glycan Nomenclature and Notation

- **Symbol Nomenclature for Glycans (SNFG)** is the standard graphical notation: blue square, GlcNAc; yellow square, GalNAc; green circle, mannose; yellow circle, galactose; blue circle, glucose; red triangle, fucose; purple diamond, sialic acid.
- **Linkage notation** names the donor sugar, anomeric configuration, and carbon positions. For example, Galβ1-4GlcNAc is galactose in β-anomeric linkage from carbon 1 to carbon 4 of GlcNAc (the **LacNAc** unit).
- **Glycoform:** a distinct glycosylated version of the same polypeptide.

### N-Linked Glycosylation

#### The Acceptor Sequon

N-glycosylation occurs on asparagine within the **sequon** N-X-S/T, where X is any amino acid except proline. N-X-C is a rare, less efficient alternative sequon.

- The hydroxyl of Ser or Thr hydrogen-bonds with the Asn side chain and positions it for catalysis. Thr is generally somewhat more efficient than Ser.
- A sequon is necessary but not sufficient. Local conformation, proximity to the C-terminus, and competition with folding determine whether it is occupied.
- Efficient cotranslational glycosylation requires the Asn to emerge into the lumen roughly 12–14 residues beyond the membrane surface (approximate; depends on substrate geometry).

#### Structure of the Precursor Glycan

The precursor transferred to proteins is $\text{Glc}_3\text{Man}_9\text{GlcNAc}_2$, a branched 14-sugar oligosaccharide (3 Glc, 9 Man, 2 GlcNAc).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 440" width="700" height="440" font-family="Arial, Helvetica, sans-serif">
<rect width="700" height="440" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Glc3Man9GlcNAc2 Precursor Glycan Structure (svg_diagram)</text>
<g stroke="#333333" stroke-width="2" fill="none">
<line x1="44" y1="210" x2="79" y2="210" />
<line x1="101" y1="210" x2="139" y2="210" />
<line x1="161" y1="210" x2="199" y2="210" />
<line x1="210" y1="210" x2="280" y2="120" />
<line x1="210" y1="210" x2="280" y2="300" />
<line x1="280" y1="120" x2="630" y2="120" />
<line x1="280" y1="300" x2="350" y2="260" />
<line x1="280" y1="300" x2="350" y2="340" />
<line x1="350" y1="260" x2="420" y2="260" />
<line x1="350" y1="340" x2="420" y2="340" />
</g>

<text x="18" y="215" font-size="13" font-weight="bold" fill="`#111111`">Asn</text>

<rect x="79" y="199" width="22" height="22" fill="`#0072BC`" stroke="`#000000`" stroke-width="1.5" />

<rect x="139" y="199" width="22" height="22" fill="`#0072BC`" stroke="`#000000`" stroke-width="1.5" />

<g fill="#00A651" stroke="#000000" stroke-width="1.5">
<circle cx="210" cy="210" r="11" />
<circle cx="280" cy="120" r="11" />
<circle cx="350" cy="120" r="11" />
<circle cx="420" cy="120" r="11" />
<circle cx="280" cy="300" r="11" />
<circle cx="350" cy="260" r="11" />
<circle cx="350" cy="340" r="11" />
<circle cx="420" cy="260" r="11" />
<circle cx="420" cy="340" r="11" />
</g>
<g fill="#0072BC" stroke="#000000" stroke-width="1.5">
<circle cx="490" cy="120" r="11" />
<circle cx="560" cy="120" r="11" />
<circle cx="630" cy="120" r="11" />
</g>
<g font-size="10" fill="#111111">
<text x="62" y="202" text-anchor="middle">β1-N</text>
<text x="120" y="202" text-anchor="middle">β1,4</text>
<text x="180" y="202" text-anchor="middle">β1,4</text>
<text x="236" y="158" text-anchor="end">α1,3</text>
<text x="236" y="266" text-anchor="end">α1,6</text>
<text x="315" y="112" text-anchor="middle">α1,2</text>
<text x="385" y="112" text-anchor="middle">α1,2</text>
<text x="455" y="112" text-anchor="middle">α1,2</text>
<text x="525" y="112" text-anchor="middle">α1,3</text>
<text x="595" y="112" text-anchor="middle">α1,3</text>
<text x="310" y="272" text-anchor="end">α1,3</text>
<text x="310" y="336" text-anchor="end">α1,6</text>
<text x="385" y="252" text-anchor="middle">α1,2</text>
<text x="385" y="332" text-anchor="middle">α1,2</text>
</g>

<text x="560" y="152" text-anchor="middle" font-size="11" fill="`#111111`">Glc3 cap (removed by glucosidases I and II)</text>

<text x="520" y="300" font-size="12" fill="`#111111`">Man9GlcNAc2 body: core GlcNAc2Man3</text>

<text x="520" y="318" font-size="12" fill="`#111111`">plus six additional mannoses</text>

<rect x="30" y="392" width="22" height="22" fill="#0072BC" stroke="#000000" stroke-width="1.5" />
<text x="60" y="408" font-size="12" fill="#111111">GlcNAc</text>
<circle cx="141" cy="403" r="11" fill="#00A651" stroke="#000000" stroke-width="1.5" />
<text x="159" y="408" font-size="12" fill="#111111">Mannose</text>
<circle cx="251" cy="403" r="11" fill="#0072BC" stroke="#000000" stroke-width="1.5" />
<text x="269" y="408" font-size="12" fill="#111111">Glucose</text>
<text x="370" y="408" font-size="12" fill="#111111">Attached to Asn in N-X-S/T by the OST</text>
</svg>

#### Assembly of the Lipid-Linked Oligosaccharide (LLO)

The precursor is built stepwise on **dolichol pyrophosphate**, a long-chain polyprenol lipid embedded in the ER membrane, by ALG (asparagine-linked glycosylation) glycosyltransferases.

| Step | Compartment face | Enzyme | Reaction |
| --- | --- | --- | --- |
| 1 | Cytosolic | DPAGT1 (ALG7) | GlcNAc-1-P from UDP-GlcNAc to Dol-P gives Dol-PP-GlcNAc (blocked by tunicamycin) |
| 2 | Cytosolic | ALG13/ALG14 | Second GlcNAc (β1,4) |
| 3 | Cytosolic | ALG1 | First Man (β1,4) |
| 4 | Cytosolic | ALG2 | Two Man (α1,3 and α1,6) to give $\text{Man}_3\text{GlcNAc}_2$ |
| 5 | Cytosolic | ALG11 | Two α1,2 Man to give $\text{Man}_5\text{GlcNAc}_2$-PP-Dol |
| 6 | Membrane | Flippase activity | Translocation of $\text{Man}_5\text{GlcNAc}_2$-PP-Dol to the lumenal leaflet (molecular identity debated; RFT1 is required but may not be the flippase itself) |
| 7 | Lumenal | ALG3, ALG9, ALG12 | Four more Man from Dol-P-Man ($\text{Man}_9\text{GlcNAc}_2$) |
| 8 | Lumenal | ALG6, ALG8, ALG10 | Three Glc from Dol-P-Glc (α1,3; α1,3; α1,2) to give $\text{Glc}_3\text{Man}_9\text{GlcNAc}_2$ |

Dol-P-Man (synthesized by DPM1/2/3) and Dol-P-Glc (synthesized by ALG5) are made on the cytosolic face and flipped into the lumen to serve as lumenal donors. The terminal glucoses act as a **maturation signal** that favors efficient recognition and transfer by the OST.

```mermaid
flowchart TD
    A["Cytosol: UDP-GlcNAc and GDP-Man donors"] --> B["DPAGT1 forms Dol-PP-GlcNAc; ALG13/14 and ALG1/2/11 build Man5GlcNAc2-PP-Dol"]
    B --> C["Flippase activity moves LLO to ER lumen"]
    C --> D["ALG3/9/12 add Man from Dol-P-Man to give Man9GlcNAc2-PP-Dol"]
    D --> E["ALG6/8/10 add 3 Glc from Dol-P-Glc to give Glc3Man9GlcNAc2-PP-Dol"]
    E --> F["OST transfers glycan to Asn of N-X-S/T on nascent chain"]
    F --> G["Glucosidase I and II remove Glc; calnexin and calreticulin cycle with UGGT"]
    G --> H{"Folded?"}
    H -->|"No, persistent"| I["ER mannosidase I and EDEM trim Man; OS-9/XTP3-B send to ERAD"]
    H -->|"Yes"| J["COPII export to Golgi as Man8-9GlcNAc2"]
    J --> K["Golgi mannosidase I trims to Man5GlcNAc2"]
    K --> L["GnT-I adds GlcNAc: hybrid glycan"]
    L --> M["Golgi mannosidase II trims to GlcNAcMan3GlcNAc2"]
    M --> N["GnT-II, IV, V, III and FUT8 build branches, bisecting GlcNAc, core fucose"]
    N --> O["Galactosyltransferases, sialyltransferases, sulfotransferases cap antennae"]
    O --> P["Mature complex N-glycan on secreted or surface protein"]
```

#### The Oligosaccharyltransferase (OST)

- The mammalian OST is a multisubunit membrane complex with one of two catalytic subunits: **STT3A** or **STT3B**.
- **STT3A-OST** is positioned next to the Sec61 translocon and glycosylates sequons cotranslationally as they emerge in the lumen.
- **STT3B-OST** acts largely post-translocationally. It glycosylates sequons skipped by STT3A, such as sites near the C-terminus or sites whose modification depends on a disulfide bond. It associates with the oxidoreductases MAGT1 or TUSC3.
- The reaction transfers the whole $\text{Glc}_3\text{Man}_9\text{GlcNAc}_2$ unit from Dol-PP to the Asn amide nitrogen, releasing dolichol pyrophosphate for recycling.
- Because glycosylation is cotranslational and competes with folding, the timing of sequon exposure helps determine site occupancy.

#### ER Processing and Quality Control

Newly transferred glycans act as a time-resolved folding code. The **calnexin/calreticulin cycle** is a lectin-chaperone cycle in which the membrane-bound lectin calnexin and its soluble relative calreticulin bind monoglucosylated glycans, while UDP-glucose:glycoprotein glucosyltransferase (UGGT) re-adds a glucose to non-native proteins so they re-enter the cycle.

1. Glucosidase I removes the outer α1,2-linked glucose.
2. Glucosidase II removes the next α1,3-linked glucose, giving $\text{Glc}_1\text{Man}_9\text{GlcNAc}_2$, the calnexin/calreticulin ligand.
3. Glucosidase II removes the last glucose, releasing the substrate. UGGT re-glucosylates non-native substrates.
4. ER mannosidase I (MAN1B1) and EDEM proteins slowly trim mannose. Glycans trimmed to roughly $\text{Man}_5$–$\text{Man}_7$ are recognized by the lectins OS-9 and XTP3-B and routed to ER-associated degradation (ERAD).

#### Golgi Processing: Oligomannose, Hybrid, and Complex Glycans

Glycoproteins that pass quality control are exported in COPII vesicles. In the Golgi, class I α1,2-mannosidases (MAN1A1, MAN1A2, MAN1C1) trim the glycan to $\text{Man}_5\text{GlcNAc}_2$. Subsequent steps determine the final N-glycan class.

| Enzyme | Gene | Reaction | Effect |
| --- | --- | --- | --- |
| GnT-I | *MGAT1* | Adds β1,2-GlcNAc to the α1,3-Man arm | Committed step to hybrid and complex glycans |
| Golgi α-mannosidase II | *MAN2A1* | Removes two Man from the α1,6 arm | Yields $\text{GlcNAcMan}_3\text{GlcNAc}_2$ |
| GnT-II | *MGAT2* | Adds β1,2-GlcNAc to the α1,6-Man arm | Biantennary glycan |
| GnT-III | *MGAT3* | Adds bisecting β1,4-GlcNAc | Inhibits further branching |
| GnT-IV, GnT-V | *MGAT4A/B/C*, *MGAT5* | Add β1,4- and β1,6-GlcNAc branches | Tri- and tetra-antennary glycans |
| FUT8 | *FUT8* | Core α1,6-fucose on the innermost GlcNAc | Core fucosylation |
| β1,4-Galactosyltransferases | *B4GALT1–6* | Add Gal to GlcNAc | LacNAc antennae |
| Sialyltransferases | *ST6GAL1*, *ST3GAL3/4/6* | Add Neu5Ac in α2,6 or α2,3 linkage | Terminal capping |
| Fucosyltransferases | *FUT1–11* | Add antennary or blood-group fucose | Lewis and ABH antigens |
| Sulfotransferases | *CHST* family | Add sulfate | Charge and recognition |

Antennae can also be extended with repeating LacNAc units (poly-LacNAc), which are binding sites for galectins.

**N-glycan classes**

| Class | Structure | Endo H sensitivity | Typical location |
| --- | --- | --- | --- |
| Oligomannose (high-mannose) | $\text{Man}_{5\text{–}9}\text{GlcNAc}_2$ | Sensitive | ER and cis-Golgi residents; some surface proteins |
| Hybrid | Man on the α1,6 arm, GlcNAc-initiated antenna on the α1,3 arm | Sensitive | Mixed |
| Complex | Two to four GlcNAc-initiated antennae; Gal, sialic acid, and Fuc common | Resistant | Mature secreted and plasma membrane proteins |

All N-glycans share the pentasaccharide core $\text{Man}_3\text{GlcNAc}_2$-Asn.

#### Lysosomal Targeting via Mannose 6-Phosphate

Soluble lysosomal hydrolases receive a mannose 6-phosphate (M6P) tag in the cis-Golgi. GlcNAc-1-phosphotransferase (encoded by *GNPTAB* and *GNPTG*) recognizes a structural signal patch on the folded hydrolase and transfers GlcNAc-1-phosphate to mannose residues. The uncovering enzyme (NAGPA) removes the GlcNAc to expose M6P, and M6P receptors in the trans-Golgi network deliver the hydrolase to endosomes. Loss of phosphotransferase activity causes **mucolipidosis II (I-cell disease)**, in which hydrolases are secreted instead of delivered to lysosomes.

### O-Linked Glycosylation

#### Mucin-Type O-Glycosylation

- **Initiation:** ppGalNAc-transferases (*GALNT1–20* in humans) transfer GalNAc from UDP-GalNAc to Ser or Thr, forming the **Tn antigen**. The enzymes have overlapping but distinct substrate preferences, and there is no strict consensus sequence. Sites cluster in Pro/Ser/Thr-rich mucin domains, and prediction tools are probabilistic.
- **Elongation:** The GalNAc is extended into four core structures.

| Core | Structure | Key enzyme |
| --- | --- | --- |
| Core 1 (T antigen) | Galβ1-3GalNAc | C1GALT1 with its chaperone COSMC (*C1GALT1C1*) |
| Core 2 | GlcNAcβ1-6(Galβ1-3)GalNAc | GCNT1 |
| Core 3 | GlcNAcβ1-3GalNAc | B3GNT6 |
| Core 4 | GlcNAcβ1-6(GlcNAcβ1-3)GalNAc | GCNT3/GCNT4 |

```mermaid
flowchart TD
    A["Ser or Thr on folded protein"] --> B["ppGalNAc-T adds GalNAc: Tn antigen"]
    B --> C["C1GALT1 plus COSMC: Core 1 (T antigen)"]
    B --> D["B3GNT6: Core 3"]
    B --> E["ST6GALNAC1: sialyl-Tn"]
    C --> F["GCNT1: Core 2 branch"]
    C --> G["ST3GAL1: sialyl-T"]
    D --> H["GCNT3: Core 4"]
    F --> I["Elongation by LacNAc, sialylation, fucosylation, sulfation"]
    H --> I
```

Mucins carry dense O-glycans that extend the polypeptide into a rigid, hydrated structure, create the mucus barrier, and shield the protein from proteolysis. Truncated structures (Tn, sialyl-Tn) are associated with several carcinomas. Loss of COSMC function causes exposure of the Tn antigen.

#### O-GlcNAc Modification

- A single β-linked GlcNAc is added to Ser/Thr by **O-GlcNAc transferase (OGT)** and removed by **O-GlcNAcase (OGA)**. Each is encoded by one gene in humans.
- It occurs on thousands of nuclear, cytosolic, and mitochondrial proteins and is not elongated or processed in the Golgi.
- It is dynamic like phosphorylation, competes with phosphorylation at some sites, and tracks UDP-GlcNAc availability, linking nutrient state to transcription, signaling, and stress responses.
- A separate ER enzyme, **EOGT**, adds O-GlcNAc to extracellular EGF-repeat proteins.

#### Other O-Linked and C-Linked Modifications

- **O-mannosylation:** POMT1/POMT2 in the ER add Man from Dol-P-Man. On **α-dystroglycan**, further elongation by POMGNT1 and other enzymes produces **matriglycan**, a repeating xylose–glucuronic acid polymer made by LARGE1 that binds laminin. Defects cause dystroglycanopathies such as Walker–Warburg syndrome.
- **O-fucosylation:** POFUT1 modifies EGF repeats, and POFUT2 modifies thrombospondin type 1 repeats. On Notch EGF repeats, Fringe β1,3-GlcNAc-transferases elongate the fucose and modulate ligand specificity.
- **O-glucosylation:** POGLUT1 modifies EGF repeats at a conserved C-X-S-X-P-C context and is important for Notch signaling.
- **C-mannosylation:** DPY19 enzymes attach Man to the indole C2 of tryptophan in WxxW motifs.

#### Proteoglycans and Glycosaminoglycans

**Proteoglycans** are core proteins carrying one or more GAG chains.

1. **Linker synthesis:** XYLT1/2 add Xyl to Ser, then B4GALT7, B3GALT6, and B3GAT3 complete the tetrasaccharide GlcAβ1-3Galβ1-3Galβ1-4Xyl.
2. **Chain initiation:** Adding GlcNAc (via EXTL3) directs heparan sulfate synthesis. Adding GalNAc directs chondroitin/dermatan sulfate synthesis.
3. **Polymerization:** EXT1/EXT2 build heparan sulfate from alternating GlcNAc and GlcA. Chondroitin synthases build chondroitin from alternating GalNAc and GlcA.
4. **Modification:** Sulfotransferases (NDST, 2-OST, 3-OST, 6-OST, CHST family) and C5-epimerases generate sulfation patterns that encode protein-binding specificity.

**Hyaluronan** is a related GAG, but it is made at the plasma membrane by hyaluronan synthases, is not sulfated, and is not attached to a core protein.

### GPI Anchoring

A **GPI anchor** tethers a protein to the outer leaflet of the membrane through a glycolipid.

- **Core structure:** protein–ethanolamine-phosphate–Man-α1,2–Man-α1,6–Man-α1,4–GlcN-α1,6–myo-inositol–phospholipid (lipid tail embedded in the membrane).
- **Assembly:** built on phosphatidylinositol in the ER, starting with PIGA-dependent GlcNAc addition and then de-N-acetylation, mannosylation, and ethanolamine phosphate additions.
- **Attachment:** the GPI transamidase complex (PIGK, GPAA1, PIGS, PIGT, PIGU) cleaves a C-terminal hydrophobic GPI-signal sequence and joins the new C-terminus to the anchor.
- **Remodeling:** lipid and glycan remodeling in the ER and Golgi supports association with sphingolipid- and cholesterol-rich domains and efficient ER export.
- **Disease:** somatic mutations in *PIGA* in hematopoietic stem cells cause **paroxysmal nocturnal hemoglobinuria (PNH)**, because blood cells lose GPI-anchored complement regulators CD55 and CD59.

### Organization of Glycosylation Along the Golgi

Glycosylation enzymes are arranged roughly in the order in which they act. Early-acting enzymes (mannosidase I, GnT-I) concentrate in cis- and medial-Golgi, galactosyltransferases and sialyltransferases in trans-Golgi and trans-Golgi network (TGN). Mechanisms that maintain this arrangement include transmembrane-domain length and cytosolic-tail interactions, retrograde COPI recycling (for example with the adaptor GOLPH3), and enzyme oligomerization. [Inference] These mechanisms act together and their relative contributions differ among enzymes.

### Glycan Heterogeneity

- **Macroheterogeneity:** variation in which sequons are occupied.
- **Microheterogeneity:** variation in the glycan structures at an occupied site.

If a protein has $n$ glycosylation sites and each can be unoccupied or carry any of $m$ structures, the number of possible glycoforms is:

$$N_{glycoforms} = (m+1)^n$$

**Example:** With $n=3$ sites and $m=10$ structures, $N_{glycoforms} = 11^3 = 1331$.

The mass of a glycopeptide relates to its components by:

$$M_{glycopeptide} = M_{peptide} + M_{glycan} - M_{H_2O}$$

where $M_{glycan}$ is the free-glycan mass. Heterogeneity arises because glycosyltransferases compete for substrates, compartment residence time is finite, and donor supply varies with metabolism and cell type.

### Functions of Glycosylation

| Function | Mechanism | Example |
| --- | --- | --- |
| Folding and quality control | Glycan-based lectin chaperone cycle; solubilization of folding intermediates | Calnexin/calreticulin binding of newly synthesized glycoproteins |
| Stability and half-life | Shielding from proteases; sialylation prevents clearance | Desialylated serum proteins exposing Gal are cleared by the hepatic asialoglycoprotein receptor |
| Protein trafficking | Glycan tags as sorting signals | M6P for lysosomal enzymes |
| Cell adhesion and migration | Selectin–glycan binding | Sialyl Lewis x on leukocytes binds selectins |
| Signaling regulation | Glycan branching controls lattice formation with galectins | β1,6-branched N-glycans (GnT-V) modulate growth factor receptor residence time |
| Immune modulation | Siglec and lectin binding; antibody effector function | IgG Fc glycan at Asn297 affects FcγRIII binding; afucosylated IgG has enhanced ADCC |
| Host–pathogen interaction | Receptors, glycan shields | Influenza hemagglutinin binding to sialic acids; HIV Env and SARS-CoV-2 spike glycan shields |
| Blood groups | Terminal glycan epitopes | ABO antigens |
| Mechanical and barrier properties | Hydrated glycan polymers | Mucins and proteoglycans |

Influenza strains adapted to humans preferentially bind α2,6-linked sialic acids, and avian strains preferentially bind α2,3-linked sialic acids. The HIV envelope glycoprotein is heavily glycosylated, and glycans account for roughly half of its mass. Spike of SARS-CoV-2 carries about 22 predicted N-glycosylation sequons per protomer.

### Comparative Glycosylation

| Organism | Key features |
| --- | --- |
| Yeast (*S. cerevisiae*) | Same LLO core pathway; Golgi adds long α1,6-mannose backbones initiated by Och1 (hypermannosylation); no complex-type glycans or sialic acid |
| Plants | Complex N-glycans with core α1,3-fucose and β1,2-xylose (immunogenic in humans); no sialic acid |
| Insects | Mainly oligomannose and paucimannose structures |
| Bacteria (*C. jejuni*) | Cytoplasmic OST homolog PglB glycosylates a D/E-X-N-X-S/T sequon (X ≠ P); glycans differ from eukaryotic structures |
| Archaea | OST homolog AglB; diverse glycan structures |
| Mammals | Complex, hybrid, and oligomannose N-glycans; extensive O-glycan diversity; Neu5Ac (and Neu5Gc in most non-human species) |

### Computational Example: Sequon Scanning and Glycan Masses

```python
import re

HEX, HEXNAC, WATER = 162.052824, 203.079373, 18.010565  # monoisotopic residue masses (Da)

def find_sequons(seq):
    """Return (valid, blocked) N-X-S/T motifs; overlapping motifs found via lookahead."""
    valid, blocked = [], []
    for m in re.finditer(r"(?=(N[A-Z][ST]))", seq):
        motif, pos = m.group(1), m.start() + 1
        (blocked if motif[1] == "P" else valid).append((pos, motif))
    return valid, blocked

def free_glycan_mass(n_hex, n_hexnac):
    return n_hex * HEX + n_hexnac * HEXNAC + WATER

seq = "MAGNITSAQNPSLKNVTRNGSAANPTK"
valid, blocked = find_sequons(seq)
print("Peptide length:", len(seq))
print("Valid sequons:", valid)
print("Blocked by proline:", blocked)

man9_added = free_glycan_mass(9, 2) - WATER  # attachment releases one water
print(f"Mass added per Man9GlcNAc2 site: {man9_added:.4f} Da")
print(f"All {len(valid)} valid sites occupied: {len(valid) * man9_added:.4f} Da")

print(f"{'Glycan':<16} {'Composition':<12} Free mass (Da)")
for name, n_hex in [("Man5GlcNAc2", 5), ("Man6GlcNAc2", 6), ("Man7GlcNAc2", 7),
                    ("Man8GlcNAc2", 8), ("Man9GlcNAc2", 9), ("Glc3Man9GlcNAc2", 12)]:
    comp = f"Hex{n_hex}HexNAc2"
    print(f"{name:<16} {comp:<12} {free_glycan_mass(n_hex, 2):.4f}")
```

**Output**



```
Peptide length: 27
Valid sequons: [(4, 'NIT'), (15, 'NVT'), (19, 'NGS')]
Blocked by proline: [(10, 'NPS'), (24, 'NPT')]
Mass added per Man9GlcNAc2 site: 1864.6342 Da
All 3 valid sites occupied: 5593.9025 Da
Glycan           Composition  Free mass (Da)
Man5GlcNAc2      Hex5HexNAc2  1234.4334
Man6GlcNAc2      Hex6HexNAc2  1396.4863
Man7GlcNAc2      Hex7HexNAc2  1558.5391
Man8GlcNAc2      Hex8HexNAc2  1720.5919
Man9GlcNAc2      Hex9HexNAc2  1882.6447
Glc3Man9GlcNAc2  Hex12HexNAc2 2368.8032
```

The output was derived by hand calculation and is consistent with the code. Each mannose removed lowers the mass by about 162.05 Da. A sequon is only a candidate site, because actual occupancy depends on local structure and translocon context, and actual behavior may vary by protein.

### Experimental Methods

| Method | What it tests | Typical readout |
| --- | --- | --- |
| Endo H digestion | Oligomannose/hybrid (ER or early Golgi) versus complex glycans | Mobility shift on SDS-PAGE |
| PNGase F digestion | Presence of N-glycans (cleaves between Asn and innermost GlcNAc) | Mobility shift; Asn is converted to Asp (+0.984 Da) |
| O-glycosidase with neuraminidase | Core 1 O-glycans | Mobility shift |
| Site-directed mutagenesis (N→Q or S/T→A) | Occupancy of a specific sequon | Loss of mobility shift, changed folding or trafficking |
| Tunicamycin treatment | Total dependence on N-glycosylation | Faster-migrating non-glycosylated form |
| Lectin blotting and microarrays | Glycan epitope profile | Lectin binding pattern |
| Metabolic labeling with azido sugars (e.g., Ac₄GalNAz) and click chemistry | Newly synthesized glycans | Fluorescent or biotin labeling |
| Mass spectrometry (glycomics and glycoproteomics) | Glycan composition, site occupancy, site-specific glycoforms | m/z of released glycans or glycopeptides |
| Liquid chromatography of labeled glycans (HILIC) | Glycan profile | Retention-time peaks calibrated to a dextran ladder |
| Transferrin isoform analysis | Clinical screening for CDG | Isoelectric focusing or mass spectrometry |
| Genetic perturbation (CRISPR knockout of glycosyltransferases) | Enzyme-specific roles | Changed glycan structures and phenotypes |

**Example: interpreting an Endo H/PNGase F experiment**

| Condition | Result | Interpretation |
| --- | --- | --- |
| Untreated | Band at apparent mass M | Glycosylated protein |
| Endo H | Band shifts to lower mass | Oligomannose or hybrid glycans (not yet processed to complex type) |
| Endo H | No shift | Complex glycans (reached medial Golgi or beyond) or no N-glycans |
| PNGase F | Shifts to lowest mass | Confirms N-linked glycans |
| PNGase F | No shift | No N-glycans (or plant/insect core α1,3-fucose, which blocks PNGase F) |

A common result for a secreted protein is an Endo H-sensitive band at early times after synthesis that becomes Endo H-resistant over time as the protein passes through the Golgi, so the conversion rate reports ER-to-Golgi transport kinetics.

**Lectins as probes**

| Lectin | Preferential ligand |
| --- | --- |
| Concanavalin A (ConA) | Oligomannose and some hybrid glycans |
| Wheat germ agglutinin (WGA) | GlcNAc and sialic acid |
| Peanut agglutinin (PNA) | Core 1 (Galβ1-3GalNAc) |
| *Sambucus nigra* agglutinin (SNA) | α2,6-linked sialic acid |
| *Maackia amurensis* lectin (MAL II) | α2,3-linked sialic acid |
| *Aleuria aurantia* lectin (AAL) | Fucose |
| PHA-L | β1,6-branched complex N-glycans |
| PHA-E | Bisecting GlcNAc structures |

### Chemical and Enzymatic Modulators

| Compound | Target | Effect |
| --- | --- | --- |
| Tunicamycin | DPAGT1 | Blocks N-glycosylation; induces ER stress |
| Castanospermine, deoxynojirimycin | Glucosidases I and II | Prevents glucose trimming and calnexin binding |
| Kifunensine | Class I α-mannosidases | Traps oligomannose glycans |
| Swainsonine | Golgi α-mannosidase II | Produces hybrid-type glycans |
| Benzyl-α-GalNAc | Mucin-type O-glycan elongation | Inhibits O-glycan extension |
| Brefeldin A | Arf GEFs | Collapses Golgi into ER; blocks complex glycan formation |
| OGT and OGA inhibitors | OGT, OGA | Modulate O-GlcNAc levels (research tools) |
| 2-Deoxyglucose | Hexokinase/mannose pathway | Interferes with LLO synthesis at high doses |

### Disease Relevance

#### Congenital Disorders of Glycosylation

CDG are inherited defects in glycosylation. Names combine the gene symbol with "-CDG".

| Disorder | Gene | Defect |
| --- | --- | --- |
| PMM2-CDG | *PMM2* | Phosphomannomutase 2 deficiency; the most common CDG; impaired GDP-Man supply for LLO synthesis |
| MPI-CDG | *MPI* | Mannose phosphate isomerase deficiency; treatable by oral mannose |
| ALG6-CDG | *ALG6* | Loss of the first glucose addition; reduced OST efficiency |
| DPAGT1-CDG | *DPAGT1* | Defect in the first LLO step |
| MGAT2-CDG | *MGAT2* | Loss of GnT-II; impaired complex N-glycan synthesis |
| NGLY1 deficiency | *NGLY1* | Defective cytosolic de-N-glycosylation |
| Mucolipidosis II/III | *GNPTAB*, *GNPTG* | Absent M6P tagging |
| CDG-IIc (LAD II) | *SLC35C1* | GDP-fucose transporter defect; leukocyte adhesion deficiency |
| Dystroglycanopathies | *POMT1*, *POMT2*, *POMGNT1*, *LARGE1* | Defective α-dystroglycan O-mannosyl glycans |
| Tn syndrome | *C1GALT1C1* (COSMC) | Core 1 synthase chaperone defect |

**Screening note:** Transferrin normally carries two sialylated biantennary N-glycans. In **type I CDG** (assembly or transfer defects), whole glycan chains are missing, and in **type II CDG** (processing defects), chains are truncated. Both change the isoelectric profile or mass of transferrin, and this test is widely used for first-line screening.

#### Other Conditions

- **Cancer:** Altered glycosylation is a hallmark of many tumors. Increased β1,6-branching (MGAT5), aberrant sialylation, sialyl Lewis x, and truncated O-glycans (Tn and sialyl-Tn) are associated with invasion, metastasis, and immune evasion. Causal roles vary by tumor type.
- **Infection:** Viral glycan shields hinder antibody access, and pathogen lectins use host glycans as receptors.
- **Autoimmune and inflammatory disease:** Altered IgG Fc glycosylation is associated with several inflammatory conditions.
- **Paroxysmal nocturnal hemoglobinuria:** *PIGA* mutation, as described above.
- **Diabetes and metabolic disease:** Altered O-GlcNAc and hexosamine flux are linked to insulin resistance and complications in model systems.

### Biotechnology and Therapeutics

- **Recombinant protein quality:** The host cell determines glycan structure. CHO cells make human-like complex glycans, including limited Neu5Gc, whereas murine NS0 and SP2/0 lines can add the α-Gal epitope, which is immunogenic in humans.
- **Half-life engineering:** Darbepoetin alfa carries two extra N-glycosylation sites relative to erythropoietin (five N-linked chains versus three), and the added sialylated glycans extend circulating half-life.
- **Antibody engineering:** Afucosylated Fc glycans enhance FcγRIIIa binding and antibody-dependent cellular cytotoxicity, and glycoengineered therapeutic antibodies exploit this.
- **Glycoengineered yeast:** Yeast strains (for example, engineered *Pichia pastoris*) can be modified to produce human-type glycans.
- **Enzyme replacement therapy:** Lysosomal enzyme drugs depend on M6P or mannose-terminated glycans for uptake.
- **Vaccine design:** Glycan shields and glycoconjugates are considered in the design of immunogens and conjugate vaccines.

Glycosylation outcomes depend on cell line, culture conditions, and process parameters, and structural variability is monitored as a critical quality attribute.

### Key Concepts Summary

**Key Points**

- N-glycosylation transfers a 14-sugar precursor ($\text{Glc}_3\text{Man}_9\text{GlcNAc}_2$) from dolichol pyrophosphate to Asn in N-X-S/T sequons, mainly cotranslationally via the OST (STT3A or STT3B).
- ER processing generates a folding code, and Golgi processing converts oligomannose glycans into hybrid and complex structures through trimming, branching, galactosylation, fucosylation, and sialylation.
- Mucin-type O-glycosylation starts in the Golgi with ppGalNAc-Ts. O-GlcNAc is a dynamic cytosolic and nuclear modification that tracks nutrient status.
- Other forms include O-mannose, O-fucose, O-glucose, C-mannose, proteoglycan GAG chains, and GPI anchors.
- Glycan structure arises from enzyme localization, donor supply, and substrate access, and not from a template, which generates microheterogeneity and macroheterogeneity.
- Glycans function in folding, quality control, stability, sorting, recognition, signaling, immunity, and host–pathogen interaction.
- Defects cause CDG and other diseases. Altered glycosylation is also a feature of cancer, and glycan engineering is central to biologic drug design.

**Conclusion**

Glycosylation links the biosynthetic activities of the endomembrane system to the information content of the glycoproteome. A protein enters the ER as a nascent chain and is tagged with a conserved precursor glycan that reports folding status. It is then remodeled in the Golgi into a cell-type-specific structure that determines how it is sorted, how long it persists, and which receptors, pathogens, and immune cells recognize it. Understanding how glycans are built, trimmed, and diversified explains both normal secretory physiology and a broad set of inherited, infectious, metabolic, and malignant diseases.

**Related Topics**

- Dolichol-linked oligosaccharide biosynthesis and the ALG enzymes
- Oligosaccharyltransferase structure and STT3A/STT3B specificity
- Calnexin/calreticulin cycle and UGGT
- Golgi organization, cisternal maturation, and enzyme retention
- Mannose 6-phosphate pathway and lysosomal storage disorders
- Mucin biology and ppGalNAc-transferase specificity
- O-GlcNAc signaling and nutrient sensing
- Proteoglycan and glycosaminoglycan biosynthesis
- GPI anchor biosynthesis and remodeling
- Lectins: galectins, selectins, siglecs, and C-type lectins
- Congenital disorders of glycosylation and diagnostic strategies
- Glycoproteomics and mass spectrometry of glycans
- Glycoengineering of therapeutic proteins and antibodies