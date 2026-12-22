## Lectins and Carbohydrate Recognition


### Prerequisites

Each term below is defined in brief, because later sections build on them.

| Prerequisite | Short refresher |
| --- | --- |
| **Monosaccharide** | A single sugar unit such as glucose, galactose, mannose, or fucose. Sugars of the same formula can differ in the orientation of a single hydroxyl (epimers), which changes how proteins recognize them. |
| **Glycan** | A carbohydrate chain. It may be free or attached to a protein (glycoprotein, proteoglycan) or a lipid (glycolipid). |
| **Glycoconjugate** | A carbohydrate covalently linked to a protein or lipid. The sugar-bearing surface of a cell is called its **glycocalyx**. |
| **Sialic acid** | A family of nine-carbon acidic sugars, most commonly N-acetylneuraminic acid (Neu5Ac), often found at the outer ends of glycans. |
| **Non-covalent interactions** | Hydrogen bonds, van der Waals contacts, hydrophobic (CH–π) interactions, and electrostatic attraction. Each is individually weak, so strong binding needs many of them acting together. |
| **Equilibrium dissociation constant ($K_d$)** | A measure of binding strength. Lower $K_d$ means tighter binding. $K_d$ equals the ligand concentration at which half of the binding sites are occupied. |
| **Divalent cation** | An ion with a charge of 2+, such as Ca²⁺. Several lectins require Ca²⁺ in order to bind sugar. |
| **Enzyme versus binding protein** | Enzymes chemically modify their substrates. Lectins bind carbohydrate without changing it. |
| **Antibody** | An immune protein that binds an antigen. Lectins differ because they are not products of the adaptive immune response and they bind carbohydrate through a distinct set of protein folds. |

If any of these is unfamiliar, review it first. Lectin biology rests on one central fact: individual sugar contacts are weak, so biological recognition depends on shape complementarity, clustering, and multivalency.

### Overview

**Lectins** are proteins that **bind carbohydrates specifically and reversibly**, without being enzymes that modify the sugar and without being antibodies. The name comes from the Latin *legere* (to select). They are found in all domains of life: plants, animals, fungi, bacteria, and viruses.

Carbohydrate recognition refers to the molecular process by which a lectin identifies a particular glycan structure among the vast number of glycans in its environment.

**Key Points**

- Lectins read the **glycan code**: the sequence, linkage, branching, and modification pattern of sugars on cell surfaces and secreted molecules.
- A single sugar contact is weak (millimolar $K_d$ is typical), but lectins reach biologically useful strength through **multivalency**.
- Lectins mediate cell adhesion, immune recognition, protein trafficking, quality control, pathogen attachment, and signalling.
- Many lectins are tools in the laboratory for detecting and purifying glycoproteins and typing cells.

**Terms and boundaries**

- **Agglutinin:** a lectin that clumps cells (for example red blood cells) by cross-linking surface glycans. Some older literature defines lectins by agglutination, though modern usage is broader.
- **Hemagglutinin:** an agglutinin that clumps red blood cells, including viral proteins such as influenza hemagglutinin.
- **Glycan-binding protein (GBP):** a broader term that includes lectins and other carbohydrate-binding proteins such as glycosaminoglycan-binding proteins.
- **Carbohydrate-binding module (CBM):** a non-catalytic domain found within enzymes that targets the enzyme to a polysaccharide substrate.
- **Galectin, selectin, siglec, and others** are family names (covered below).

### Why Carbohydrates Are Good Recognition Molecules

Carbohydrates carry information in ways that are different from proteins and nucleic acids.

| Property | Consequence for recognition |
| --- | --- |
| **Many hydroxyl groups** | Large numbers of potential hydrogen bonds with the protein |
| **Stereochemical diversity** | Epimers (for example glucose, galactose, mannose) present different 3-D patterns of hydroxyls |
| **Anomeric configuration (α or β)** | Same sugar, different linkage geometry |
| **Multiple linkage positions** | Two sugars can connect through different carbons (1→2, 1→3, 1→4, 1→6), giving distinct shapes |
| **Branching** | Unlike proteins and nucleic acids, glycans can be branched, adding 3-D complexity |
| **Modifications** | Sulfation, acetylation, and phosphorylation add chemical variety |
| **Dense, tissue-specific display** | Cells present their own glycan patterns, changing during development, immune activation, and disease |

**Counting the possibilities (illustrative)**

For a short chain, the number of possible isomeric structures grows quickly. A frequently cited comparison:

- Four different amino acids can form $4! = 24$ distinct tetrapeptides (each residue used once).
- Four different hexoses can form a very large number of distinct tetrasaccharides, a figure often quoted in the thousands, because each linkage can occur at several positions and in α or β form, and branching is possible.

The exact number depends on which constraints are applied, but the qualitative point stands: carbohydrates encode much more structural information per residue than a linear polymer with a single type of linkage.

### The Molecular Basis of Recognition

#### The Carbohydrate-Recognition Domain (CRD)

Most lectins have one or more **carbohydrate-recognition domains (CRDs)**, a compact protein fold containing a sugar-binding site. A single polypeptide may contain one CRD or several, and the protein often assembles into dimers, trimers, or larger oligomers.

#### Forces at the Binding Site

Sugars bind to a **shallow, often solvent-exposed pocket or groove** on the protein surface. Four kinds of contact usually act together:

1. **Hydrogen bonds** between sugar hydroxyls and polar side chains (Asp, Glu, Asn, Gln, Arg, His, Ser) or backbone atoms. Often a hydroxyl forms bonds with two protein groups simultaneously (bidentate).
2. **Metal coordination** in Ca²⁺-dependent lectins: sugar hydroxyls coordinate the metal directly while also hydrogen bonding to nearby residues.
3. **CH–π (stacking) interactions:** the nonpolar face of a sugar ring (a patch of C–H bonds, for example the B-face of galactose) packs against an aromatic ring such as Trp, Tyr, or Phe. These contacts are considered important in many lectins, including galectins.
4. **Water-mediated contacts:** bound water molecules can bridge sugar and protein. Release of ordered water on binding can also contribute to the energy.

#### Specificity Through Shape

Different lectins can discriminate between nearly identical sugars:

- **Galactose versus glucose** differ only at C4. A pocket that accommodates an axial C4–OH (galactose) while a different arrangement is needed for the equatorial C4–OH (glucose) can tell them apart.
- **Mannose versus glucose** differ at C2.
- **α versus β linkage** changes the direction the next sugar projects.
- Specificity may extend beyond a monosaccharide to a **di-, tri-, or tetrasaccharide**, with extended binding subsites.

Specificity is rarely absolute. Lectins are normally described as having a *preferred* ligand together with weaker binding to related structures.

#### Affinity and Multivalency

The affinity of a single CRD for a single sugar is usually **low**, with $K_d$ commonly in the micromolar to millimolar range (values depend on lectin, ligand, and method). Strong biological binding comes from **multivalency**.

- **Avidity** is the overall strength of a multivalent interaction, which can greatly exceed the strength of any single contact.
- A lectin with several CRDs binds a surface that displays many glycans (a **cluster**) at once.

The effect is often called the **cluster glycoside effect**. A simple illustration:

$$K_{d,\text{apparent}} \approx \frac{K_{d,\text{monovalent}}}{N_{\text{eff}}}$$

or even stronger than a linear improvement if binding is cooperative. Here $N_{\text{eff}}$ is the effective number of simultaneous contacts. This is an idealized estimate. Real systems depend on geometry, spacing, flexibility, and rebinding, so the actual enhancement can be larger or smaller.

**Example**

Suppose a single CRD binds a sugar with $K_d = 1\ \text{mM}$. If a trimeric lectin engages a glycan cluster with effective multivalency $N_{\text{eff}} = 3$:

$$K_{d,\text{apparent}} \approx \frac{1\ \text{mM}}{3} \approx 0.33\ \text{mM}$$

This simple model gives only a modest improvement. In practice, well-matched geometry between the spacing of CRDs and the spacing of sugars can produce enhancements of several orders of magnitude, because once one site binds, others are held near their targets (an effective local concentration effect).

**Conclusion**

Weak individual contacts plus precise multivalent presentation give recognition that is both strong enough to be useful and readily reversible, which suits dynamic processes such as cell rolling and immune surveillance.

#### Thermodynamics (Concise Treatment)

Binding free energy is related to $K_d$ by:

$$\Delta G^{\circ} = RT \ln K_d$$

where $R$ is the gas constant and $T$ is temperature in kelvin. Binding free energy has an enthalpic part (favourable contacts) and an entropic part (loss of freedom of the sugar and protein, offset by release of water).

**Example**

At $T = 298\ \text{K}$, with $R = 8.314\ \text{J mol}^{-1}\text{K}^{-1}$, a $K_d$ of $1\ \text{mM}$ ($10^{-3}$ M) gives:

$$\Delta G^{\circ} = (8.314)(298)\ln(10^{-3}) \approx 2478 \times (-6.91) \approx -17.1\ \text{kJ/mol}$$

A $K_d$ of $1\ \mu\text{M}$ ($10^{-6}$ M) gives:

$$\Delta G^{\circ} \approx 2478 \times (-13.8) \approx -34.2\ \text{kJ/mol}$$

**Output**

Going from millimolar to micromolar affinity requires only about 17 kJ/mol of additional binding energy, comparable to a few additional hydrogen bonds or a favourable CH–π contact.

### Structural Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 360" width="740" height="360" font-family="sans-serif" font-size="13" fill="currentColor">
<title>Multivalent lectin-glycan recognition (svg_diagram)</title>
<text x="370" y="24" text-anchor="middle" font-size="16" font-weight="bold">Multivalent Lectin-Glycan Recognition (svg_diagram)</text>
<text x="370" y="44" text-anchor="middle" font-size="11">Schematic only, not to scale. Each CRD binds one terminal sugar; clustering gives strong overall binding.</text>

<g stroke="currentColor" stroke-width="1.5" fill="none">
<line x1="30" y1="290" x2="330" y2="290" />
<line x1="90" y1="290" x2="90" y2="250" />
<polygon points="90,230 78,250 102,250" />
<line x1="180" y1="290" x2="180" y2="250" />
<polygon points="180,230 168,250 192,250" />
<line x1="270" y1="290" x2="270" y2="250" />
<polygon points="270,230 258,250 282,250" />
<rect x="60" y="130" width="60" height="50" rx="8" />
<path d="M80,180 L90,200 L100,180" />
</g>
<text x="90" y="160" text-anchor="middle" font-size="11">Lectin</text>
<text x="90" y="170" text-anchor="middle" font-size="10">(1 CRD)</text>
<text x="180" y="110" text-anchor="middle" font-size="11">Weak, transient binding</text>
<text x="180" y="330" text-anchor="middle" font-weight="bold">Monovalent</text>

<g stroke="currentColor" stroke-width="1.5" fill="none">
<line x1="400" y1="290" x2="710" y2="290" />
<line x1="440" y1="290" x2="440" y2="250" />
<polygon points="440,230 428,250 452,250" />
<line x1="520" y1="290" x2="520" y2="250" />
<polygon points="520,230 508,250 532,250" />
<line x1="600" y1="290" x2="600" y2="250" />
<polygon points="600,230 588,250 612,250" />
<line x1="680" y1="290" x2="680" y2="250" />
<polygon points="680,230 668,250 692,250" />
<rect x="430" y="130" width="260" height="50" rx="8" />
<path d="M440,180 L440,225" />
<path d="M520,180 L520,225" />
<path d="M600,180 L600,225" />
<path d="M680,180 L680,225" />
</g>
<text x="560" y="160" text-anchor="middle" font-size="11">Oligomeric lectin (4 CRDs)</text>
<text x="560" y="110" text-anchor="middle" font-size="11">Strong binding through avidity</text>
<text x="555" y="330" text-anchor="middle" font-weight="bold">Multivalent</text>
</svg>

### Lectin Families and Structural Folds

Lectins are classified in several ways. A common one is by **fold and family**, which groups proteins with similar CRDs regardless of species.

#### Plant Lectins (Phytohemagglutinins and Relatives)

| Lectin (source) | Preferred specificity | Notes |
| --- | --- | --- |
| **Concanavalin A (ConA)** (jack bean) | α-Mannose and α-glucose, with higher affinity for the trimannosyl core of N-glycans | Legume lectin; tetramer at neutral pH; requires Mn²⁺ and Ca²⁺ |
| **Peanut agglutinin (PNA)** | Galβ1,3GalNAc (the T antigen) | Used to label cells with exposed core-1 O-glycans |
| **Wheat germ agglutinin (WGA)** | GlcNAc and sialic acid | Chitin-binding lectin; stains many cell surfaces |
| **Phytohemagglutinin (PHA-E, PHA-L)** (red kidney bean) | Complex-type N-glycans | Used as a T-cell mitogen in research |
| **Ricin (RCA-II)** (castor bean) | Galactose | A type 2 ribosome-inactivating protein with a toxic A chain and a lectin B chain |
| **Soybean agglutinin (SBA)** | GalNAc | Legume lectin |
| **Ulex europaeus agglutinin I (UEA-I)** | α-L-Fucose | Labels H-antigen and endothelial cells |
| **Snowdrop lectin (GNA)** | Terminal mannose | Monocot mannose-binding lectin |

**Possible plant functions:** defence against herbivores and pathogens, storage proteins, and symbiosis signalling in legumes. [Inference] The defence role is widely proposed from toxicity and insecticidal activity of many lectins, but the natural function of each individual plant lectin is not always established.

**Food and safety note:** raw or undercooked kidney beans contain high levels of phytohemagglutinin and can cause acute gastrointestinal illness. Thorough boiling inactivates it.

#### C-Type Lectins (Calcium-Dependent)

**C-type lectins** share a CRD fold (the C-type lectin domain, CTLD) and generally need **Ca²⁺** to bind sugar. They form a large and diverse superfamily.

- **Ca²⁺ coordination:** in classic C-type lectin sugar-binding sites, the sugar's adjacent hydroxyls (usually 3- and 4-OH of mannose, fucose, or galactose) coordinate a Ca²⁺ ion and also hydrogen bond to side chains from conserved motifs such as **EPN** (Glu-Pro-Asn, favouring mannose-type ligands) or **QPD** (Gln-Pro-Asp, favouring galactose-type ligands).
- Not all CTLD proteins bind sugars; some bind proteins or lipids instead.

| Sub-group | Examples | Roles |
| --- | --- | --- |
| **Collectins** | Mannose-binding lectin (MBL), surfactant proteins A and D | Soluble innate immune pattern recognition; MBL activates the **lectin pathway of complement** |
| **Selectins** | E-selectin, P-selectin, L-selectin | Leukocyte rolling and homing (see below) |
| **Endocytic receptors** | Asialoglycoprotein receptor (ASGPR), macrophage mannose receptor (MRC1) | Clearance of glycoproteins; uptake of microbes |
| **Dendritic-cell receptors** | DC-SIGN, Langerin, Dectin-1 and Dectin-2, Mincle | Pathogen recognition and antigen capture |

**Collectins and complement:** MBL binds mannose, fucose, and GlcNAc arrays spaced as on many microbial surfaces. It associates with serine proteases (MASPs), which activate complement and promote opsonization and lysis. Host cells are protected partly because their glycans usually end in sialic acid and galactose rather than exposed mannose.

#### Selectins

Selectins mediate **transient adhesion of leukocytes to endothelium** during inflammation and lymphocyte homing.

| Selectin | Expressed on | Typical role |
| --- | --- | --- |
| **L-selectin** | Leukocytes | Homing of lymphocytes to lymph nodes; initial leukocyte capture |
| **E-selectin** | Endothelial cells (induced by cytokines) | Rolling of leukocytes at inflamed sites |
| **P-selectin** | Platelets and endothelial cells (stored in granules, rapidly displayed) | Rapid early rolling |

- **Ligand:** the tetrasaccharide **sialyl Lewis x** (sLeˣ, Neu5Acα2,3Galβ1,4[Fucα1,3]GlcNAc) displayed on glycoproteins such as PSGL-1, with sulfation contributing to binding in some cases.
- **Mechanism:** selectin–ligand bonds have fast on- and off-rates and show **catch-bond** behaviour, in which force can transiently lengthen bond lifetime. This supports **rolling** under blood flow rather than firm attachment.

**The leukocyte adhesion cascade (simplified)**

1. **Tethering and rolling** (selectins binding sLeˣ ligands)
2. **Activation** (chemokines)
3. **Firm adhesion** (integrins binding ICAMs)
4. **Transmigration** across the vessel wall

```mermaid
flowchart LR
    A["Inflammation signals: cytokines"] --> B["Endothelium displays E- and P-selectin"]
    B --> C["Leukocyte sialyl Lewis x ligands bind selectins"]
    C --> D["Rolling along vessel wall"]
    D --> E["Chemokine activation of integrins"]
    E --> F["Firm adhesion via integrin and ICAM"]
    F --> G["Transmigration into tissue"]
```

**Clinical relevance:** leukocyte adhesion deficiency type II (a disorder of fucose metabolism) impairs sLeˣ formation and selectin-mediated rolling. Selectin pathways are also studied in cancer metastasis, where tumour cells can use selectin ligands to adhere to vessels.

#### Galectins (S-Type, β-Galactoside-Binding)

Galectins are a family of soluble lectins that bind **β-galactosides** such as lactose and N-acetyllactosamine. They do **not require calcium**.

- **Structure:** a conserved CRD of about 130 amino acids with a β-sandwich fold. Residues such as Arg, His, Asn, Trp, and Glu in a conserved motif contact the galactose and the neighbouring sugar. A Trp residue packs against the nonpolar face of galactose (CH–π interaction).
- **Subtypes:** **prototype** galectins (one CRD; for example galectin-1, -2, -7) usually form dimers. **Tandem-repeat** galectins (two CRDs on one chain; for example galectin-4, -8, -9). **Chimera** type galectin-3 has one CRD plus a collagen-like N-terminal region that supports oligomerization on binding.
- **Locations and secretion:** made in the cytoplasm and secreted by a non-classical pathway (not through the ER and Golgi), acting both inside and outside the cell.
- **Functions:** cross-link glycoproteins on cell surfaces to form **lattices**, regulate receptor residence time and signalling, modulate T-cell survival and activity (for example galectin-1 and galectin-9), take part in cell adhesion and migration, and respond to damaged vesicle membranes (galectin-3 and others detect exposed glycans on damaged endosomes and lysosomes).
- **Disease links:** altered galectin expression is reported in cancer, fibrosis, and inflammation, and galectin inhibitors are under clinical investigation. [Unverified] Specific therapeutic benefits are still being evaluated.

**Galectin lattice concept:** multivalent galectins bind branched complex N-glycans on several surface receptors at once, forming a network that restricts receptor movement and endocytosis. The strength of the lattice depends on **N-glycan branching**, which in turn depends on the Golgi enzyme MGAT5 and the availability of UDP-GlcNAc. [Inference] This is a proposed mechanism linking metabolism to receptor signalling, supported by cell-based experiments but still being refined.

#### I-Type Lectins and Siglecs

I-type lectins have **immunoglobulin-like** domains. The best-studied are the **siglecs** (sialic acid-binding immunoglobulin-type lectins).

- **Specificity:** sialic acids, with different siglecs preferring different linkages (α2,3, α2,6, or α2,8) and underlying structures.
- **Distribution:** mostly on immune cells (siglec-1 on macrophages, CD22/siglec-2 on B cells, siglec-7 and -9 on NK cells and myeloid cells, siglec-10 and others).
- **Function:** many siglecs carry **ITIM** (immunoreceptor tyrosine-based inhibitory motif) sequences that recruit phosphatases and dampen immune activation. They help the immune system recognize "self" sialic acids as a signal not to attack.
- **cis and trans binding:** siglecs can bind sialic acids on the same cell surface (cis) as well as on other cells (trans). Cis binding can mask the siglec until a high-affinity ligand competes.
- **Disease links:** some tumours and pathogens display dense sialic acid and may exploit inhibitory siglecs to dampen immune responses. [Inference] This "sialic acid mimicry" idea is widely discussed and is being tested in therapeutic approaches.

#### P-Type Lectins

**P-type lectins** bind **mannose-6-phosphate (M6P)**.

- The two receptors (cation-dependent and cation-independent M6P receptors) deliver newly made lysosomal enzymes from the trans-Golgi network to lysosomes.
- Failure to add M6P tags (as in I-cell disease) causes lysosomal enzymes to be secreted.

#### Calnexin and Calreticulin (ER Lectin Chaperones)

- These ER lectins bind **monoglucosylated N-glycans** (Glc₁Man₉GlcNAc₂) on newly made glycoproteins, helping folding and retention.
- Related ER lectins such as **EDEM** and **OS-9/XTP3-B** recognize trimmed mannose structures on terminally misfolded proteins and direct them to ER-associated degradation.

Together these form the **glycan-based quality-control system** of the ER.

#### Other Lectin Groups

| Group | Features | Examples |
| --- | --- | --- |
| **F-type lectins** | Bind fucose | Found in fish, other vertebrates, and invertebrates |
| **R-type lectins** | Share a fold with ricin B chain | Ricin B chain, some enzymes, mannose receptor (domain) |
| **L-type lectins** | Resemble legume lectins | ER-Golgi cargo receptors such as ERGIC-53 (binds mannose), VIP36 |
| **Fibrinogen-type lectins** | Fibrinogen-like domain | Ficolins (innate immune sensors that bind acetylated sugars and activate complement) |
| **Intelectins** | Bind galactofuranose and other microbial sugars | Possible roles in innate immunity |
| **Hyaluronan-binding proteins (hyaladherins)** | Link module | CD44, aggrecan, link protein |
| **Chitin-binding lectins** | Hevein-like domains | Plant defence proteins |

### Microbial Lectins and Pathogen Attachment

Many pathogens use lectins (called **adhesins**) to attach to host glycans, and many host lectins in turn recognize microbial glycans.

| Pathogen or toxin | Lectin or adhesin | Host glycan target (examples) |
| --- | --- | --- |
| **Influenza A virus** | **Hemagglutinin (HA)** | Sialic acids; human-adapted strains prefer α2,6-linked, many avian strains prefer α2,3-linked [Inference] this receptor preference is considered a factor in host range, together with other determinants |
| **Influenza** | **Neuraminidase** (an enzyme, not a lectin) | Cleaves sialic acid to release new virions; targeted by oseltamivir and related drugs |
| ***E. coli* (uropathogenic)** | **FimH** at the tip of type 1 fimbriae | Mannosylated glycoproteins on urothelium; mannose analogues are explored as anti-adhesion therapeutics |
| ***Helicobacter pylori*** | **BabA, SabA** | Lewis b blood group antigen (BabA) and sialyl Lewis x (SabA) in gastric epithelium |
| **Cholera toxin** | B subunit (pentamer) | Ganglioside GM1 |
| **Shiga toxin** | B subunit | Globotriaosylceramide (Gb3) |
| **HIV-1** | Envelope protein gp120 is heavily glycosylated | Host DC-SIGN binds its high-mannose glycans; the glycan shield limits antibody access |
| **SARS-CoV-2** | Spike protein | Binds ACE2 protein; heavily glycosylated, and glycans interact with host lectins [Unverified] The extent to which host lectins contribute to infection varies between studies |
| **Pseudomonas aeruginosa** | LecA (galactose) and LecB (fucose) | Contributes to biofilm and host attachment |

**Example: Why a type 1 fimbrial adhesin is a drug target**

1. FimH sits at the tip of fimbriae, so it contacts host cells first.
2. It binds mannosylated surface glycoproteins on bladder cells.
3. A soluble mannose analogue that fits the FimH pocket with higher affinity could compete with host glycans.
4. Such an inhibitor could prevent attachment without killing the bacterium, in principle reducing selective pressure for resistance. [Speculation] Whether this theoretical advantage will hold up in clinical use is not yet established.

### Functions of Carbohydrate Recognition in Biology

| Process | Lectin examples | Mechanism summary |
| --- | --- | --- |
| **Protein folding and quality control** | Calnexin, calreticulin, EDEM | Read N-glycan processing state |
| **Intracellular trafficking** | M6P receptors, ERGIC-53 | Sort cargo to lysosomes or from ER to Golgi |
| **Cell adhesion and migration** | Selectins, galectins | Transient and lattice-based interactions |
| **Innate immunity** | MBL, ficolins, collectins, Dectin-1, DC-SIGN | Detect microbial glycans; trigger complement or phagocytosis |
| **Immune regulation** | Siglecs, galectins | Control activation thresholds and cell survival |
| **Clearance of serum glycoproteins** | Asialoglycoprotein receptor, mannose receptor | Remove proteins with exposed galactose or mannose |
| **Fertilization** | Sperm–egg binding proteins | Carbohydrate-protein recognition contributes in several species [Unverified] Details differ across species and remain under study |
| **Development and signalling** | Galectins, glycan modification of Notch | Modulate receptor activity |
| **Host–pathogen interaction** | Bacterial adhesins, viral hemagglutinins, toxin B subunits | Attachment and entry |
| **Symbiosis** | Plant lectins and Nod factor signalling in legumes | Host-microbe specificity |

### Worked Examples

#### Example 1: Identifying a Lectin's Specificity by Inhibition

**Goal:** determine which sugar a new lectin binds, using **hapten inhibition** of hemagglutination.

1. Mix the lectin with red blood cells in a series of wells. At sufficient lectin concentration, cells clump (agglutination).
2. In parallel wells, add increasing concentrations of a candidate free sugar (for example glucose, mannose, galactose, fucose, GlcNAc) to the lectin before adding cells.
3. Record the **lowest sugar concentration that prevents clumping**.

**Output (hypothetical data)**

| Inhibitor sugar | Minimum inhibitory concentration |
| --- | --- |
| Glucose | No inhibition at 200 mM |
| Mannose | 3 mM |
| Galactose | No inhibition at 200 mM |
| Fucose | 100 mM |
| GlcNAc | 50 mM |

**Conclusion**

Mannose is the most potent inhibitor, so the lectin has mannose-type specificity. Weak inhibition by fucose and GlcNAc suggests partial tolerance for related structures. The lack of inhibition by glucose or galactose shows discrimination at C2 and C4. This is a simplified illustration, and published specificity would be confirmed with glycan arrays or binding assays.

#### Example 2: Avidity from Clustering

A monovalent sugar binds a lectin with $K_d = 2\ \text{mM}$. A synthetic polymer displaying the same sugar binds the lectin with $K_d \approx 2\ \mu\text{M}$.

The enhancement factor is:

$$\frac{2\times10^{-3}\ \text{M}}{2\times10^{-6}\ \text{M}} = 1000$$

If the polymer carries many sugars, the enhancement per sugar is:

$$\beta = \frac{\text{enhancement}}{\text{number of sugars}}$$

For a polymer with 50 sugar units, $\beta = 1000 / 50 = 20$. A $\beta$ greater than 1 indicates a **cluster glycoside effect** beyond simple statistical addition, typically attributed to chelation, rebinding, and cross-linking.

#### Example 3: Interpreting ABO Typing with Lectins

Some plant lectins serve as reagents for blood-group antigens:

| Lectin | Binds | Use |
| --- | --- | --- |
| *Dolichos biflorus* agglutinin (DBA) | GalNAc (A antigen, A1 subtype) | Distinguishing A subgroups |
| UEA-I | α-L-Fucose (H antigen) | Detecting H antigen on O red cells |

Cells agglutinated by DBA carry terminal GalNAc, consistent with A1 type. Cells agglutinated by UEA-I carry exposed H antigen, as in type O. Modern clinical typing uses antibodies, so lectins are used as research or supplementary reagents.

### Laboratory Methods for Studying Lectins

| Method | What it measures |
| --- | --- |
| **Hemagglutination and hapten inhibition** | Simple assay of lectin activity and sugar specificity |
| **Affinity chromatography** | Purify lectins on immobilized sugar (for example mannose-agarose for ConA), or purify glycoproteins on immobilized lectin columns |
| **Glycan microarrays** | Many glycans immobilized on a slide to profile binding preferences (used by consortia and core facilities) |
| **Lectin microarrays** | Many lectins printed to profile glycans on a sample |
| **Isothermal titration calorimetry (ITC)** | Direct measurement of $K_d$, stoichiometry, and enthalpy |
| **Surface plasmon resonance (SPR)** | Binding kinetics ($k_{on}$, $k_{off}$) and affinity |
| **Biolayer interferometry** | Label-free kinetics |
| **Fluorescence polarization or FRET assays** | Competition and inhibitor screening |
| **X-ray crystallography and cryo-EM** | Atomic-level view of sugar-binding sites |
| **NMR (saturation-transfer difference, chemical shift perturbation)** | Mapping contacts, weak binding |
| **Lectin histochemistry and flow cytometry** | Labelled lectins to stain tissues or sort cells |
| **Lectin blotting** | Detect glycoprotein subsets on membranes |
| **Cell-based reporter assays** | Test signalling effects of lectin binding |

**Example: Purifying a glycoprotein with a ConA column (outline)**

1. Equilibrate a ConA-agarose column with buffer containing Ca²⁺ and Mn²⁺ (ConA needs these metal ions).
2. Load the sample, allowing glycoproteins with accessible mannose or glucose residues to bind.
3. Wash with buffer to remove unbound proteins.
4. Elute with a competing sugar such as methyl-α-D-mannopyranoside (or methyl-α-D-glucopyranoside).

**Output**

The eluate is enriched in ConA-binding glycoproteins. Not every glycoprotein binds, because binding depends on the glycan type and its exposure, so absence from the eluate does not prove the protein is unglycosylated.

### Therapeutic and Biotechnological Relevance

| Area | Approach |
| --- | --- |
| **Anti-adhesion therapy** | Soluble sugar analogues compete with host glycans (for example FimH antagonists, selectin antagonists) |
| **Antivirals** | Neuraminidase inhibitors target sialic acid processing in influenza; lectin-based antivirals such as **griffithsin** (an algal lectin that binds high-mannose glycans) are under study |
| **Immunotherapy** | Targeting siglecs or galectins; using lectin receptors on dendritic cells for antigen delivery |
| **Cancer biology** | Tumour-associated glycans (for example sialyl-Tn, altered branching) as biomarkers; lectin-based diagnostics |
| **Targeted delivery** | Ligands for ASGPR to direct drugs to hepatocytes |
| **Diagnostics** | Lectin arrays for glycan profiling of serum or tissue |
| **Biotechnology** | Lectin affinity chromatography for glycoprotein purification |

Many of these applications are at research or early clinical stages, so claims about efficacy should be checked against current literature.

### Comparison of Major Lectin Families

| Family | Ca²⁺ needed | Typical ligand | Location | Main role |
| --- | --- | --- | --- | --- |
| **Legume (plant) lectins** | Often metal ions (Ca²⁺, Mn²⁺) | Mannose, glucose, galactose, GalNAc | Seeds | Plant defence and laboratory tools |
| **C-type lectins** | Yes | Mannose, fucose, galactose; sLeˣ for selectins | Soluble and membrane-bound | Immunity, adhesion, clearance |
| **Galectins** | No | β-Galactosides | Cytosol, secreted | Lattices, immune regulation |
| **Siglecs** | No | Sialic acids | Immune cell surface | Inhibitory signalling |
| **P-type lectins** | Variable | Mannose-6-phosphate | Golgi, endosomes | Lysosomal targeting |
| **Calnexin and calreticulin** | Ca²⁺ is bound in structure | Glc₁Man₉GlcNAc₂ | ER | Folding quality control |
| **Ficolins** | Variable | Acetylated sugars | Plasma | Complement activation |

### Common Misconceptions

- **"Lectins are all toxic."** Many lectins are harmless, and some are essential human proteins. Toxic examples such as ricin and raw bean phytohemagglutinin are specific cases.
- **"Lectins are the same as antibodies."** Both bind specifically, but lectins are not made by the adaptive immune system's gene rearrangement and use different folds.
- **"A lectin binds one exact sugar and nothing else."** Specificity is graded, and affinity depends on context, including neighbouring sugars and presentation.
- **"Weak binding means unimportant binding."** Weak single contacts are normal and give useful reversibility, and multivalency provides strength.
- **"All C-type lectins bind carbohydrate."** The C-type lectin domain fold also occurs in proteins that bind proteins or lipids.
- **"Lectins digest or modify sugars."** They bind without chemical change. Enzymes that act on sugars (glycosidases, neuraminidase) are not lectins, although some enzymes carry lectin-like domains.
- **"Dietary lectins are broadly harmful."** Claims about harm from everyday cooked foods are often overstated. Established harm comes from specific uncooked foods such as raw kidney beans, and cooking largely inactivates most dietary lectins.
- **"Galectins need calcium like C-type lectins."** They do not.

### Checkpoints

Try these before moving on. Answers follow.

1. What does it mean to say that a lectin is not an enzyme and not an antibody?
2. Why is a single lectin-sugar contact usually weak, and how do biological systems still get strong binding?
3. A lectin loses its ability to bind sugar when Ca²⁺ is removed with a chelator. Which broad family does this suggest?
4. What is the ligand of the selectins, and why does the interaction support rolling rather than firm attachment?
5. How do galectins form a lattice at the cell surface?
6. Why do siglecs often inhibit immune activation?
7. Convert a $K_d$ of 10 µM to $\Delta G^{\circ}$ at 298 K (use $R = 8.314\ \text{J mol}^{-1}\text{K}^{-1}$).
8. How does the human-adapted influenza hemagglutinin preference differ from many avian strains?

**Answers**

1. A lectin binds carbohydrate reversibly without chemically changing it (unlike an enzyme) and is not a product of antibody gene rearrangement in adaptive immunity (unlike an antibody).
2. Binding sites contact sugars through a limited number of hydrogen bonds, metal coordination, and CH–π contacts, giving millimolar to micromolar affinity. Multivalency (several CRDs binding a glycan cluster) raises overall avidity.
3. C-type lectins, whose sugar binding depends on Ca²⁺. (Other metal-dependent lectins also exist, so this is suggestive, not conclusive.)
4. Sialyl Lewis x and related structures on ligands such as PSGL-1. The bonds form and break quickly and show catch-bond behaviour, favouring rolling under flow.
5. Multivalent galectins cross-link branched complex N-glycans on several glycoproteins at once, creating a network that restricts receptor movement.
6. Many siglecs contain ITIM motifs that recruit phosphatases when they bind sialic acids, dampening signalling. Sialic acids act as a "self" signal.
7. $\Delta G^{\circ} = RT\ln K_d = (8.314)(298)\ln(10^{-5}) \approx 2478 \times (-11.51) \approx -28.5\ \text{kJ/mol}$.
8. Human-adapted strains generally prefer α2,6-linked sialic acids, and many avian strains prefer α2,3-linked sialic acids.

### Key Points

- Lectins are carbohydrate-binding proteins that are neither enzymes acting on the sugar nor antibodies, found in all kingdoms of life.
- Recognition depends on shape-complementary pockets using hydrogen bonds, metal coordination, CH–π stacking, and water-mediated contacts.
- Single contacts are weak ($K_d$ often micromolar to millimolar); multivalency and clustering give high avidity and readily reversible binding.
- Major families include plant lectins, C-type lectins (including selectins and collectins), galectins, siglecs, P-type lectins, and ER lectin chaperones.
- Lectins direct immune recognition, adhesion, protein folding quality control, trafficking, and clearance of glycoproteins.
- Pathogens exploit host glycans through lectin-like adhesins, and hosts detect microbial glycans through lectin receptors.
- Laboratory tools such as hapten inhibition, affinity chromatography, glycan arrays, ITC, and SPR reveal specificity and affinity.
- Lectin biology underpins diagnostics, anti-adhesion strategies, antivirals, and targeted delivery, many still in development.

### Conclusion

Carbohydrate recognition links the chemistry of sugars to cell biology. Because glycans can encode information through stereochemistry, linkage, branching, and modification, lectins can read patterns on cell surfaces and secreted proteins and convert them into actions: a protein is folded or degraded, a leukocyte rolls or stops, a microbe is attacked or a host is infected. Weak individual contacts made strong through multivalency give recognition that is both selective and reversible, which fits the dynamic nature of immune responses and development. Understanding lectin structure, specificity, and thermodynamics provides the basis for using lectins as research tools and for targeting glycan-recognition processes in disease.

### Related Topics

- Glycoproteins and proteoglycans
- Glycolipids and gangliosides
- Complement system and innate immunity
- Leukocyte adhesion and inflammation
- Protein folding and ER quality control
- Viral entry and glycan shields
- Blood group antigens and transfusion biology
- Glycan microarray and glycomics methods
- Binding thermodynamics and kinetics
- Carbohydrate-active enzymes and carbohydrate-binding modules