## Sphingolipids and Glycolipids


### Overview

**Sphingolipids** are lipids built on a **sphingoid base**, a long-chain amino alcohol, instead of a glycerol backbone. Attaching a fatty acid to the base through an amide bond gives **ceramide**, the structural and metabolic hub of the family. Substituting the C1 hydroxyl of ceramide with phosphocholine, a monosaccharide, or an oligosaccharide produces sphingomyelin, cerebrosides, globosides, and gangliosides.

**Glycolipids** are lipids with one or more covalently attached carbohydrate residues. They are defined by a chemical feature, not a single backbone. They include glycosphingolipids (ceramide-based), glyceroglycolipids (diacylglycerol-based, abundant in photosynthetic membranes), glycosylphosphatidylinositol (GPI) anchors, and bacterial lipids such as lipopolysaccharide and mycobacterial trehalose lipids. **Glycosphingolipids (GSLs)** belong to both families.

An **amphiphile** is a molecule with both hydrophilic and hydrophobic regions. A **leaflet** is one monolayer of a bilayer. In eukaryotic membranes, GSLs and sphingomyelin sit mainly in the exoplasmic (outer or luminal) leaflet. Their carbohydrates face the extracellular space or the lumen of organelles.

**Key Points**

- Ceramide (N-acylsphingosine) is the common precursor of all complex sphingolipids. It is made de novo in the endoplasmic reticulum (ER) and modified in the Golgi apparatus.
- The saturated, long acyl chains and the amide/hydroxyl hydrogen-bonding groups of sphingolipids favor tight packing and, together with cholesterol, the formation of liquid-ordered (raft-like) membrane domains.
- GSLs are classified by their carbohydrate series (ganglio, globo, lacto/neolacto, isoglobo, galacto) and by charge (neutral vs. acidic through sialic acid or sulfate).
- Ceramide, sphingosine, sphingosine-1-phosphate (S1P), and ceramide-1-phosphate are bioactive signaling lipids, not just structural components.
- Genetic defects in lysosomal degradation enzymes cause the sphingolipidoses, a group of storage disorders. Examples are Gaucher, Fabry, Tay–Sachs, Krabbe, and Niemann–Pick A/B disease.
- Outside animals, glycolipids include plant and cyanobacterial galactolipids (MGDG, DGDG, SQDG), GPI protein anchors, bacterial lipid A, and mycobacterial cord factor.

### Classification

```mermaid
flowchart LR
    SPH["Sphingolipids"] --> CER["Ceramide and acylceramides"]
    SPH --> BAS["Free bases and phosphates: Sph, S1P, C1P"]
    SPH --> SM["Phosphosphingolipids: sphingomyelin, CPE, IPC"]
    SPH --> GSL["Glycosphingolipids"]
    GLY["Glycolipids"] --> GSL
    GLY --> GGL["Glyceroglycolipids: MGDG, DGDG, SQDG"]
    GLY --> GPI["GPI anchors"]
    GLY --> MIC["Microbial glycolipids: lipid A, TDM, PIMs"]
    GSL --> NEU["Neutral: cerebrosides, globosides, lacto-series"]
    GSL --> ACI["Acidic: gangliosides, sulfatides"]
```

The two families overlap in glycosphingolipids. Sphingomyelin is a sphingolipid but not a glycolipid. MGDG is a glycolipid but not a sphingolipid.

### Structural Foundations

#### Sphingoid Bases

The principal mammalian sphingoid base is **sphingosine**, systematically (2S,3R,4E)-2-aminooctadec-4-ene-1,3-diol. It has:

- an 18-carbon chain,
- a C1 primary hydroxyl (the attachment point for headgroups),
- a C2 amino group (the attachment point for the N-acyl chain),
- a C3 secondary hydroxyl,
- a trans double bond between C4 and C5.

Variants occur by species and tissue:

| Base | Features | Occurrence |
| --- | --- | --- |
| Sphinganine (dihydrosphingosine) | No C4=C5 double bond | De novo biosynthetic intermediate |
| Sphingosine (d18:1) | 4E double bond | Dominant in mammals |
| Phytosphingosine (t18:0) | Extra C4 hydroxyl, no double bond | Plants, yeast, mammalian skin, intestine, kidney |
| d20:1 sphingosine | 20-carbon chain | Neuronal gangliosides (increases with age) |
| 1-Deoxysphingolipids (m18:1) | Lack the C1 hydroxyl, so they cannot be headgroup-modified or degraded by the normal pathway | Formed when alanine or glycine replaces serine in the first biosynthetic step; neurotoxic |
| Branched or odd-chain bases | iso/anteiso methyl branches, odd carbon number | Insects, bacteria (Sphingomonas, Bacteroides), minor in mammals |

#### Ceramide and the Acyl Chain

**Ceramide** is a sphingoid base N-acylated with a fatty acid. N-acyl chains typically range from C14 to C26 and may be saturated, monounsaturated (for example 24:1), or hydroxylated. The 2-hydroxy fatty acids are common in galactosylceramide of myelin. The ω-hydroxy ultra-long-chain fatty acids (C30 or longer) esterified with linoleate give **acylceramides**, which are essential for the skin permeability barrier.

The molecular formula of a d18:1 ceramide with an N-acyl chain of $n$ carbons and $k$ double bonds is:

$$\text{C}_{18+n}\text{H}_{35+2n-2k}\text{NO}_3$$

For example, Cer d18:1/16:0 is $\text{C}_{34}\text{H}_{67}\text{NO}_3$.

**Shorthand notation** (LIPID MAPS style): "d" denotes two hydroxyl groups, "t" three, and "m" one, followed by chain length:double bonds. The sphingoid base and N-acyl chain are separated by a slash. Cer d18:1/24:0 is a dihydroxy 18-carbon monounsaturated base with a saturated 24-carbon acyl chain.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 370" width="780" height="370" role="img">
<title>Ceramide Core and Headgroup Variants (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Ceramide Core and Headgroup Variants (svg_diagram)</text>
<rect x="20" y="115" width="150" height="70" rx="8" fill="#3b82f6" opacity="0.25" stroke="#1d4ed8" stroke-width="1.5" />
<text x="95" y="146" text-anchor="middle" font-size="13" fill="currentColor">Headgroup (R)</text>
<text x="95" y="166" text-anchor="middle" font-size="11" fill="currentColor">attached at C1-O</text>
<line x1="170" y1="150" x2="198" y2="150" stroke="currentColor" stroke-width="2" />
<text x="205" y="155" text-anchor="middle" font-size="12" fill="currentColor">O</text>
<line x1="212" y1="150" x2="240" y2="150" stroke="currentColor" stroke-width="2" />
<polyline points="240,150 270,170 300,150 330,170 360,150 390,170 420,150 450,170 480,150 510,170 540,150 570,170 600,150 630,170 660,150" fill="none" stroke="#f59e0b" stroke-width="2.5" stroke-linejoin="round" />
<polyline points="660,150 690,170 720,150" fill="none" stroke="#f59e0b" stroke-width="2.5" stroke-dasharray="4 4" />
<line x1="333" y1="174" x2="363" y2="154" stroke="#f59e0b" stroke-width="2.5" />
<line x1="300" y1="150" x2="300" y2="120" stroke="currentColor" stroke-width="2" />
<text x="300" y="112" text-anchor="middle" font-size="12" fill="currentColor">OH</text>
<line x1="270" y1="170" x2="270" y2="196" stroke="currentColor" stroke-width="2" />
<text x="270" y="210" text-anchor="middle" font-size="12" fill="currentColor">NH</text>
<line x1="274" y1="216" x2="300" y2="236" stroke="currentColor" stroke-width="2" />
<line x1="300" y1="236" x2="300" y2="266" stroke="currentColor" stroke-width="2" />
<line x1="306" y1="236" x2="306" y2="266" stroke="currentColor" stroke-width="2" />
<text x="303" y="282" text-anchor="middle" font-size="12" fill="currentColor">O</text>
<polyline points="300,236 330,216 360,236 390,216 420,236 450,216 480,236 510,216 540,236 570,216 600,236" fill="none" stroke="#8b5cf6" stroke-width="2.5" stroke-linejoin="round" />
<polyline points="600,236 630,216 660,236" fill="none" stroke="#8b5cf6" stroke-width="2.5" stroke-dasharray="4 4" />
<text x="236" y="140" font-size="11" fill="currentColor">C1</text>
<text x="250" y="182" font-size="11" fill="currentColor">C2</text>
<text x="314" y="146" font-size="11" fill="currentColor">C3</text>
<text x="345" y="196" font-size="11" fill="currentColor">trans C4=C5</text>
<text x="520" y="134" text-anchor="middle" font-size="12" fill="currentColor">Sphingoid base (sphingosine, d18:1)</text>
<text x="520" y="262" text-anchor="middle" font-size="12" fill="currentColor">N-acyl chain (typically C16 to C26)</text>
<text x="390" y="314" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Headgroup (R) at C1 defines the class</text>
<text x="390" y="334" text-anchor="middle" font-size="12" fill="currentColor">H = ceramide | phosphocholine = sphingomyelin | Glc or Gal = cerebroside</text>
<text x="390" y="354" text-anchor="middle" font-size="12" fill="currentColor">oligosaccharide (± sialic acid) = neutral GSL or ganglioside | sulfated Gal = sulfatide</text>
</svg>

### Sphingolipid Classes

| Class | Substituent at C1-OH | Representative | Notes |
| --- | --- | --- | --- |
| Ceramide | H | Cer d18:1/16:0 | Central intermediate; signaling; forms gel domains |
| Sphingomyelin (SM) | Phosphocholine | SM d18:1/16:0 | Most abundant mammalian sphingolipid; outer leaflet of the plasma membrane; abundant in myelin |
| Ceramide phosphoethanolamine (CPE) | Phosphoethanolamine | CPE | Major in insects; trace in mammals |
| Ceramide-1-phosphate (C1P) | Phosphate | C1P | Signaling; interacts with cytosolic phospholipase A2 |
| Cerebrosides | Glucose or galactose | GlcCer, GalCer | GlcCer is the precursor of most GSLs; GalCer is a major myelin lipid |
| Sulfatide | 3-O-sulfogalactose | Sulfatide | Myelin, kidney, gastrointestinal tract |
| Globosides | Neutral oligosaccharide with a Galα1-4Gal unit | Gb3, Gb4 | Erythrocytes, kidney; receptors for toxins |
| Gangliosides | Sialylated oligosaccharide | GM1, GM3, GD1a, GT1b | Neurons and many cell types |
| Inositol phosphoceramides | Inositol phosphate (± mannose) | IPC, MIPC | Yeast and fungi; in plants, glycosylated forms (GIPCs) are abundant |
| Free sphingoid bases | None; C1-OH free or phosphorylated | Sph, S1P | Signaling |

In mammalian plasma membranes, sphingomyelin often accounts for roughly 5–25% of phospholipids depending on cell type [approximate; varies with tissue and method].

### Glycolipid Classes

| Class | Lipid backbone | Carbohydrate | Typical occurrence |
| --- | --- | --- | --- |
| Glycosphingolipids | Ceramide | Glc, Gal, GalNAc, GlcNAc, Fuc, sialic acid | Animal plasma membranes, myelin, erythrocytes |
| Galactolipids (MGDG, DGDG) | sn-1,2-diacylglycerol | 1 or 2 galactose units | Chloroplast thylakoids, cyanobacteria |
| Sulfoquinovosyldiacylglycerol (SQDG) | Diacylglycerol | Sulfoquinovose (6-deoxy-6-sulfoglucose) | Chloroplasts, cyanobacteria, many photosynthetic bacteria |
| GPI anchors | Phosphatidylinositol (or inositol-ceramide in yeast) | Glucosamine, three mannoses, ethanolamine phosphate | Outer leaflet of eukaryotic plasma membranes; protein anchors |
| Lipid A / LPS | Glucosamine disaccharide with acyl chains | Core oligosaccharide, O-antigen | Outer membrane of Gram-negative bacteria |
| Mycobacterial glycolipids | Mycolic acids, phthiocerol esters | Trehalose, arabinose, mannose | Mycobacterial cell envelope |
| Glycosyl diacylglycerols | Diacylglycerol | Glucose or galactose | Gram-positive bacteria, mycoplasmas, lipoteichoic acid anchors |

### Glycosphingolipids

#### Carbohydrate Series

Most GSLs are built on lactosylceramide (LacCer, Galβ1-4Glc-Cer), which is extended by glycosyltransferases. The galacto series is built on galactosylceramide instead.

| Series | Core structure (non-reducing end to ceramide) | Examples |
| --- | --- | --- |
| Ganglio | Galβ1-3GalNAcβ1-4Galβ1-4Glc-Cer | GM1, GD1a, GT1b, asialo-GM1 (Gg4) |
| Globo | GalNAcβ1-3Galα1-4Galβ1-4Glc-Cer | Gb3, Gb4 (globoside), Gb5 (SSEA-3), SSEA-4 |
| Isoglobo | GalNAcβ1-3Galα1-3Galβ1-4Glc-Cer | iGb3 |
| Lacto | Galβ1-3GlcNAcβ1-3Galβ1-4Glc-Cer | Lewis a/b antigens |
| Neolacto | Galβ1-4GlcNAcβ1-3Galβ1-4Glc-Cer | Lewis x, sialyl Lewis x, ABO histo-blood-group antigens on type 2 chains |
| Galacto | Galβ1-1'Cer | GalCer, sulfatide, seminolipid (an alkylacylglycerol analog) |

Gb3 is globotriaosylceramide (Galα1-4Galβ1-4Glc-Cer). Gb4 is globoside (GalNAcβ1-3Gb3). The ABO and Lewis blood-group determinants are carbohydrate epitopes found on glycolipids, as well as on glycoproteins.

#### Ganglioside Nomenclature (Svennerholm)

A **ganglioside** is a GSL containing one or more sialic acid residues. The letter G is followed by M, D, T, or Q for mono-, di-, tri-, or tetra-sialo. The number gives the neutral carbohydrate backbone:

$$n = 5 - N_{neutral}$$

where $N_{neutral}$ is the number of neutral (non-sialic) sugar residues. Lowercase letters (a, b, c) distinguish isomers by the position or number of sialic acids.

| Ganglioside | Structure | $N_{neutral}$ | $n$ |
| --- | --- | --- | --- |
| GM3 | Neu5Acα2-3Galβ1-4Glc-Cer | 2 | 3 |
| GM2 | GalNAcβ1-4(Neu5Acα2-3)Galβ1-4Glc-Cer | 3 | 2 |
| GM1 | Galβ1-3GalNAcβ1-4(Neu5Acα2-3)Galβ1-4Glc-Cer | 4 | 1 |
| GD1a | Neu5Acα2-3Galβ1-3GalNAcβ1-4(Neu5Acα2-3)Galβ1-4Glc-Cer | 4 | 1 |
| GT1b | Neu5Acα2-3Galβ1-3GalNAcβ1-4(Neu5Acα2-8Neu5Acα2-3)Galβ1-4Glc-Cer | 4 | 1 |

**Sialic acids** are nine-carbon acidic sugars. In humans the predominant form is N-acetylneuraminic acid (Neu5Ac). Humans lack functional CMAH and therefore cannot synthesize N-glycolylneuraminic acid (Neu5Gc), although dietary Neu5Gc can be incorporated.

In the adult brain, GM1, GD1a, GD1b, and GT1b make up the majority of gangliosides. Neuronal membranes are especially rich in gangliosides.

### Biosynthesis

Biosynthesis is compartmentalized: de novo ceramide synthesis occurs in the ER, and headgroup addition occurs mainly in the Golgi. Enzyme and gene names below follow human nomenclature, and details can vary by species.

```mermaid
flowchart TD
    A["L-serine + palmitoyl-CoA"] -->|"SPT, ER"| B["3-ketodihydrosphingosine"]
    B -->|"KDSR"| C["Sphinganine"]
    C -->|"CerS1-6 + acyl-CoA"| D["Dihydroceramide"]
    D -->|"DEGS1"| E["Ceramide"]
    E -->|"CERT transfer, SMS1 in trans-Golgi"| F["Sphingomyelin"]
    E -->|"UGCG, UDP-Glc, cytosolic Golgi face"| G["Glucosylceramide"]
    G -->|"B4GALT5/6, UDP-Gal"| H["Lactosylceramide"]
    H -->|"ST3GAL5, CMP-Neu5Ac"| I["GM3"]
    I --> J["Higher gangliosides: GD3, GM2, GM1, GD1a, GT1b"]
    H -->|"A4GALT"| K["Gb3 and globo-series"]
    E -->|"UGT8, UDP-Gal, ER lumen"| L["Galactosylceramide"]
    L -->|"GAL3ST1, PAPS"| M["Sulfatide"]
    E -->|"CERK, ATP"| N["Ceramide-1-phosphate"]
    E -->|"Ceramidases"| O["Sphingosine"]
    O -->|"SphK1 or SphK2, ATP"| P["Sphingosine-1-phosphate"]
    P -->|"SGPL1, irreversible"| Q["Phosphoethanolamine + 2-trans-hexadecenal"]
```

#### Key Enzymes

| Step | Enzyme (gene) | Location | Notes |
| --- | --- | --- | --- |
| Serine + palmitoyl-CoA condensation | Serine palmitoyltransferase (SPTLC1, SPTLC2/3; small subunits ssSPTa/b) | ER membrane | Pyridoxal-phosphate-dependent; rate-limiting; releases CO₂; regulated by ORMDL proteins in response to ceramide |
| Reduction of 3-keto base | 3-Ketodihydrosphingosine reductase (KDSR) | ER | NADPH-dependent |
| N-acylation | Ceramide synthases CerS1–6 | ER | Chain-length specific (see below) |
| 4,5-Desaturation | Dihydroceramide desaturase (DEGS1) | ER | Forms the 4E double bond; DEGS2 makes phytoceramide |
| SM synthesis | Sphingomyelin synthase SMS1 (trans-Golgi lumen), SMS2 (plasma membrane) | Golgi, plasma membrane | Transfers phosphocholine from phosphatidylcholine to ceramide, releasing diacylglycerol |
| Glucosylation | Glucosylceramide synthase (UGCG) | Cytosolic face of the Golgi | Uses UDP-glucose; GlcCer is then moved to the lumenal side for elongation |
| Galactosylation | Ceramide galactosyltransferase (UGT8) | ER lumen | Prefers 2-hydroxy fatty acid ceramides |
| Sulfation | Cerebroside sulfotransferase (GAL3ST1) | Golgi | PAPS as sulfate donor |
| Lactosylceramide | LacCer synthase (B4GALT5/6) | Golgi lumen | Branch point for GSL series |
| Ganglioside initiation | GM3 synthase (ST3GAL5); GD3 synthase (ST8SIA1) | Golgi | Define the a-, b-series |
| Ganglioside extension | B4GALNT1, B3GALT4, ST3GAL2 | Golgi | Build GM2/GD2, GM1/GD1b, GD1a/GT1b |
| Globoside | Gb3 synthase (A4GALT), Gb4 synthase (B3GALNT1) | Golgi | Globo-series |

**Ceramide synthase specificity.** The six mammalian CerS isoforms differ in acyl-CoA preference (approximate):

| Isoform | Preferred acyl chain length |
| --- | --- |
| CerS1 | C18 |
| CerS2 | C22–C24 (very long chain) |
| CerS3 | ≥C26 (ultra-long chain; skin, testis) |
| CerS4 | C18–C20 |
| CerS5, CerS6 | C14–C16 |

**Intracellular transport.** The ceramide transfer protein **CERT** carries ceramide from the ER to the trans-Golgi at membrane contact sites, where it feeds SM synthesis. GlcCer reaches the lumenal side of the Golgi by transporter-mediated flipping or protein-assisted routes (for example, via FAPP2). **Glycolipid transfer proteins (GLTP)** can move glycolipids between membranes in vitro and in cells. Behavior varies by cell type.

### Degradation and Salvage

Glycosphingolipids are degraded in the **lysosome** by sequential exohydrolases acting from the non-reducing end. Short-headgroup lipids (GM2, GlcCer, GalCer, sulfatide, Gb3) require small sphingolipid activator proteins (**saposins A–D**, derived from prosaposin, and the **GM2 activator protein**) to extract them from membranes and present them to the water-soluble enzymes.

```mermaid
flowchart TD
    A["GM1 ganglioside"] -->|"GLB1 beta-galactosidase"| B["GM2"]
    B -->|"Hexosaminidase A + GM2 activator protein"| C["GM3"]
    C -->|"NEU1 sialidase"| D["Lactosylceramide"]
    D -->|"Beta-galactosidase"| E["Glucosylceramide"]
    E -->|"GBA1 glucocerebrosidase + saposin C"| F["Ceramide"]
    F -->|"ASAH1 acid ceramidase + saposin D"| G["Sphingosine + fatty acid"]
    G -->|"Exit lysosome"| H["Salvage: re-acylation by CerS or phosphorylation by SphK"]
    D1["GM1 gangliosidosis"] -.- A
    D2["Tay-Sachs, Sandhoff, GM2 activator deficiency"] -.- B
    D3["Sialidosis"] -.- C
    D4["Gaucher disease"] -.- E
    D5["Farber disease"] -.- F
```

Other lysosomal and non-lysosomal degradation enzymes include:

- **Sphingomyelinases**: acid SMase (SMPD1, lysosomal), neutral SMases (plasma membrane/Golgi), and alkaline SMase (intestine). Each hydrolyzes SM to ceramide and phosphocholine.
- **Ceramidases** (acid, neutral, alkaline): ceramide to sphingosine and free fatty acid.
- **Galactosylceramidase (GALC)** with saposin A, **arylsulfatase A (ARSA)** with saposin B (sulfatide), and **α-galactosidase A (GLA)** (Gb3).
- **S1P lyase (SGPL1)**: the only irreversible exit from the pathway, cleaving S1P to phosphoethanolamine and 2-trans-hexadecenal.

**Salvage pathway.** Sphingosine released from lysosomal degradation is re-acylated by ceramide synthases, which recycles a large share of sphingoid bases in many cell types.

### Signaling Sphingolipids

| Molecule | Generated by | Cellular effects (representative) |
| --- | --- | --- |
| Ceramide | De novo synthesis; SM hydrolysis by SMases | Cell-cycle arrest, apoptosis, stress responses; alters membrane order and can form ceramide-rich platforms |
| Sphingosine | Ceramidase | Often growth-inhibitory; PKC inhibition in vitro |
| Sphingosine-1-phosphate (S1P) | Sphingosine kinases SphK1/SphK2 | Binds GPCRs S1PR1–5; promotes survival, migration, vascular development, lymphocyte egress; intracellular targets exist |
| Ceramide-1-phosphate (C1P) | Ceramide kinase (CERK) | Inflammation, cell survival, activation of cytosolic phospholipase A2 |
| Glucosylceramide / gangliosides | Glycosyltransferases | Modulate growth-factor receptors, adhesion, and neural signaling |

The **sphingolipid rheostat** is the concept that the relative level of pro-apoptotic ceramide and pro-survival S1P helps determine cell fate. This is a simplification, because ceramide species with different chain lengths and subcellular pools have distinct, sometimes opposing, effects.

**S1P gradient and lymphocyte trafficking.** S1P is high in blood and lymph and low in tissues. Lymphocytes follow this gradient out of lymphoid organs through S1PR1. The drug **fingolimod** (phosphorylated in vivo by SphK2) is a functional S1PR1 antagonist that traps lymphocytes in lymph nodes and is used in multiple sclerosis. Related S1P receptor modulators exist, and regulatory approvals vary by region.

### Membrane Biophysics

#### Packing and Phase Behavior

Sphingolipids differ from typical unsaturated glycerophospholipids in several physical features:

- Mostly saturated, long acyl chains (up to C24 and beyond), which pack tightly.
- A **secondary amide NH and a C3-OH** that can act as hydrogen-bond donors and acceptors. This allows intermolecular hydrogen bonding at the interface, which glycerophospholipids lack.
- Higher gel-to-fluid transition temperatures. For example, N-palmitoyl sphingomyelin has a main transition near 41 °C, while many unsaturated phosphatidylcholines melt well below 0 °C [approximate; depends on hydration and method].
- Chain-length asymmetry: the sphingoid base (C18) and N-acyl chain (up to C24) differ greatly in length, which promotes interdigitation of the long acyl chain across the bilayer midplane.

With the critical packing parameter $P = v/(a_0 l_c)$ (hydrocarbon volume $v$, optimal headgroup area $a_0$, critical chain length $l_c$):

- **Ceramide** has a very small headgroup (a hydroxyl), so $P$ is large (cone-shaped). Ceramide tends to form gel-like domains, promotes negative curvature, and can induce non-lamellar phases or membrane permeabilization at high concentrations. Pure N-palmitoyl ceramide melts near 90 °C [approximate]. Ceramide also flip-flops across the bilayer much faster than phospholipids.
- **Sphingomyelin and monoglycosylceramides** have $P$ near 1 and pack into bilayers.
- **Gangliosides** have large, hydrated headgroups. Pure gangliosides tend to form micelles in water, with critical micelle concentrations on the order of $10^{-8}$ M [approximate]. In mixed membranes they are accommodated by neighboring cylindrical lipids and contribute positive spontaneous curvature.

#### Lipid Rafts and Ordered Domains

Mixtures of high-melting lipids (sphingomyelin, saturated glycerophospholipids, GSLs), low-melting unsaturated glycerophospholipids, and cholesterol separate into a **liquid-ordered ($L_o$)** phase and a **liquid-disordered ($L_d$)** phase in model membranes. $L_o$ is enriched in sphingolipids and cholesterol. Chains in $L_o$ are extended and ordered like a gel phase but diffuse laterally like a fluid.

In cells, **lipid rafts** are small, dynamic, cholesterol- and sphingolipid-enriched assemblies. They are proposed to concentrate GPI-anchored proteins, some signaling proteins, and glycolipids. Their size, lifetime, and prevalence in living cell membranes remain debated, and the evidence differs across systems.

#### Asymmetry and the Glycocalyx

- SM and GSLs are enriched in the outer plasma-membrane leaflet. Their carbohydrate headgroups extend into the extracellular space as part of the **glycocalyx**.
- Epithelial cells enrich sphingolipids at the apical membrane.
- GSL headgroups can interact with lectins, other carbohydrates (carbohydrate–carbohydrate interactions), and with receptors in the same membrane (*cis* interactions). For example, GM3 can modulate the activity of the insulin receptor and the EGF receptor in model systems.

#### Representative Physical Parameters (approximate)

| Property | Typical value |
| --- | --- |
| Area per lipid (SM, fluid phase) | ~0.55–0.65 nm² |
| Area per ceramide (gel phase) | ~0.40–0.45 nm² |
| Bilayer thickness of $L_o$ vs. $L_d$ domains | $L_o$ is ~0.5–1 nm thicker, driving hydrophobic mismatch effects |
| Tm of N-palmitoyl SM | ~41 °C |

### Biological Functions and Tissue Distribution

| Tissue or structure | Key sphingolipids | Role |
| --- | --- | --- |
| Myelin sheath | GalCer, sulfatide, SM | Compact, insulating membrane stacks; stability of axon–glia contacts |
| Neuronal membranes | GM1, GD1a, GD1b, GT1b | Neuronal development, synaptic function, interaction with myelin-associated glycoprotein (MAG), neuroprotection |
| Skin stratum corneum | Acylceramides, ceramides, free fatty acids, cholesterol | Lamellar permeability barrier against water loss |
| Erythrocytes | Gb4, glycolipid-based ABO and P blood-group antigens | Blood group determinants |
| Intestinal epithelium | Glycolipids at the apical membrane | Barrier and protection |
| Stem cells and embryonic tissue | SSEA-3, SSEA-4 (globo-series) | Markers of pluripotent human cells |
| Tumor cells | GD2, GD3, Globo H | Tumor-associated antigens; **anti-GD2 antibodies** (dinutuximab, naxitamab) are used in neuroblastoma |
| Immune system | CD1d-presented glycolipids | α-Galactosylceramide (from a marine sponge) is a potent iNKT cell agonist |

**Pathogen and toxin recognition.** Many pathogens exploit host glycolipids as receptors:

- **GM1**: cholera toxin B-subunit; also some polyomaviruses (for example SV40).
- **Gb3**: Shiga toxins (Stx1 and Stx2); Stx2e prefers Gb4.
- **GT1b and GD1b**: botulinum and tetanus neurotoxins (together with protein receptors).
- **Sialylated glycans**: influenza hemagglutinin binds sialic acid residues on glycoconjugates.

### Glyceroglycolipids

**Galactolipids** are the dominant lipids of chloroplast thylakoid membranes and make photosynthetic membranes among the most abundant membrane systems on Earth.

| Lipid | Structure | Packing/Shape | Approximate share of thylakoid lipids |
| --- | --- | --- | --- |
| MGDG | β-Galactose on diacylglycerol (sn-3) | Cone-shaped, $P>1$; non-bilayer forming on its own | ~50% |
| DGDG | α-Gal-(1→6)-β-Gal on diacylglycerol | Cylindrical, $P\approx 1$; bilayer forming | ~30% |
| SQDG | 6-sulfo-α-quinovose on diacylglycerol | Anionic; bilayer forming | ~5–10% |
| PG | Phosphatidylglycerol | Anionic phospholipid | ~5–10% |

Percentages are approximate and vary by species, tissue, and growth conditions.

**Biosynthesis in plants:** MGD1 (an MGDG synthase) transfers galactose from UDP-galactose to diacylglycerol. DGD1 and DGD2 add a second galactose to MGDG to produce DGDG. SQD1 synthesizes UDP-sulfoquinovose and SQD2 transfers sulfoquinovose to diacylglycerol.

**Phosphate limitation.** In many plants and cyanobacteria, DGDG and SQDG partly substitute for phospholipids under phosphate starvation, sparing phosphorus.

**Stress remodeling.** Plants also produce oligogalactolipids, for example through the galactolipid:galactolipid galactosyltransferase SFR2, under freezing stress.

The MGDG-rich, non-bilayer-prone composition is thought to support the packing of photosynthetic protein complexes and the dynamics of thylakoid membranes. Detailed mechanisms remain under study.

### Glycosylphosphatidylinositol Anchors

A **GPI anchor** is a glycolipid that is covalently attached to the C-terminus of many cell-surface proteins, tethering them to the outer leaflet of the plasma membrane.

Core structure of a typical protein GPI anchor:

```text
Protein-C(=O)-NH-CH2CH2-O-PO3-6-Man(α1-2)Man(α1-6)Man(α1-4)GlcN(α1-6)myo-inositol-1-PO4-[diacylglycerol / alkylacylglycerol / ceramide]
```

The ethanolamine phosphate bridges the protein C-terminus to the glycan. Side-chain modifications (additional sugars, extra ethanolamine phosphates) vary by species and tissue.

**Biosynthesis.** GPIs are assembled in the ER:

1. GlcNAc is transferred from UDP-GlcNAc to phosphatidylinositol by the GPI-GlcNAc transferase complex (catalytic subunit PIGA) on the cytosolic face. PIGL then de-N-acetylates it to GlcN-PI.
2. The intermediate is flipped into the ER lumen.
3. Mannoses (from dolichol-phosphate-mannose) and ethanolamine phosphate groups are added.
4. A **GPI transamidase** complex (including PIGK, GPAA1, PIGS, PIGT, PIGU) replaces the C-terminal signal peptide of the protein with the preformed GPI.
5. Lipid remodeling (for example, PGAP1 inositol deacylation and PGAP2/PGAP3 fatty-acid remodeling) typically yields saturated, raft-compatible lipid moieties.

**Examples of GPI-anchored proteins:** alkaline phosphatase, Thy-1, CD55 and CD59 (complement regulators), the prion protein, and the variant surface glycoprotein (VSG) of *Trypanosoma brucei*.

**Disease link.** Somatic mutations in *PIGA* in hematopoietic stem cells cause **paroxysmal nocturnal hemoglobinuria**. Affected red cells lack the GPI-anchored complement inhibitors CD55 and CD59 and are hemolyzed by complement. Inherited GPI biosynthesis defects cause a spectrum of neurodevelopmental disorders.

### Bacterial and Microbial Glycolipids

- **Lipid A / LPS.** Lipid A is the hydrophobic anchor of lipopolysaccharide in Gram-negative outer membranes. In *E. coli* it is a bisphosphorylated β(1→6) glucosamine disaccharide with six acyl chains (hexa-acylated). It is linked to a core oligosaccharide containing Kdo (3-deoxy-D-manno-oct-2-ulosonic acid), then to the O-antigen polysaccharide. The Raetz pathway (LpxA, LpxC, LpxD, LpxH, LpxB, LpxK, then Kdo transfer and late acylation by LpxL/LpxM) builds it. LpxC, which catalyzes the committed step, is an antibacterial drug target. Hexa-acylated lipid A is a potent agonist of the host TLR4–MD-2 receptor, while under-acylated variants are much weaker agonists.
- **Mycobacterial glycolipids.** Trehalose 6,6'-dimycolate (cord factor) is a major virulence-associated glycolipid recognized by the host receptor Mincle. Other examples are phenolic glycolipids, phosphatidylinositol mannosides (PIMs), and lipoarabinomannan (LAM).
- **Gram-positive bacteria.** Glycosyl diacylglycerols (for example, diglucosyl diacylglycerol) anchor lipoteichoic acids in the membrane.
- **Bacterial sphingolipids.** Some bacteria (for example *Sphingomonas* and *Bacteroides*) make sphingolipids. Bacteroides sphingolipids can be taken up by host cells and affect host sphingolipid metabolism and immune signaling.

### Sphingolipid and Glycolipid Disorders

#### Lysosomal Sphingolipidoses

A **sphingolipidosis** is a lysosomal storage disorder caused by deficiency of an enzyme (or activator protein) in sphingolipid catabolism. The substrate accumulates in lysosomes, impairing cellular function. Most are autosomal recessive. Fabry disease is X-linked.

| Disease | Gene / protein | Main accumulating lipid | Hallmarks | Representative therapies |
| --- | --- | --- | --- | --- |
| Gaucher | *GBA1* / glucocerebrosidase | Glucosylceramide | Hepatosplenomegaly, anemia, thrombocytopenia, bone disease; neuronopathic types 2 and 3 | Enzyme replacement (imiglucerase, velaglucerase, taliglucerase); substrate reduction (eliglustat, miglustat) |
| Fabry | *GLA* / α-galactosidase A | Gb3 and lyso-Gb3 | Acroparesthesia, angiokeratomas, kidney, heart, and stroke involvement; X-linked | Enzyme replacement (agalsidase alfa/beta); chaperone migalastat for amenable variants |
| Tay–Sachs | *HEXA* / β-hexosaminidase α-subunit | GM2 ganglioside | Neurodegeneration, cherry-red macular spot | Supportive care |
| Sandhoff | *HEXB* / β-hexosaminidase β-subunit | GM2 and globoside | Similar to Tay–Sachs, with visceral involvement | Supportive care |
| GM1 gangliosidosis | *GLB1* / β-galactosidase | GM1 ganglioside | Neurodegeneration, skeletal changes | Supportive care |
| Krabbe (globoid cell leukodystrophy) | *GALC* / galactosylceramidase | Galactosylceramide, toxic psychosine | Demyelination, globoid cells | Hematopoietic stem-cell transplantation in presymptomatic infants |
| Metachromatic leukodystrophy | *ARSA* / arylsulfatase A (or *PSAP* for saposin B) | Sulfatide | Demyelination in CNS and peripheral nerves | Gene therapy (atidarsagene autotemcel) has been approved in some regions |
| Niemann–Pick A/B (acid sphingomyelinase deficiency) | *SMPD1* / acid sphingomyelinase | Sphingomyelin | Hepatosplenomegaly, lung disease; neurodegeneration in type A | Olipudase alfa for non-CNS manifestations |
| Farber | *ASAH1* / acid ceramidase | Ceramide | Painful joint swelling, subcutaneous nodules, hoarse voice | Supportive; experimental approaches |

Therapy approvals, indications, and availability vary by region and change over time. Niemann–Pick disease type C (*NPC1/NPC2*) is a cholesterol-trafficking disorder with secondary sphingolipid accumulation, not a primary sphingolipid-hydrolase deficiency.

**Threshold model of residual activity.** A simplified model treats lysosomal substrate influx $J_{in}$ against a saturable catabolic capacity:

$$\frac{d[S]}{dt} = J_{in} - \frac{V_{max}^{res}[S]}{K_m + [S]}$$

Steady-state turnover is possible only if $J_{in} < V_{max}^{res}$. When residual enzyme activity ($V_{max}^{res}$) drops below the substrate load, storage accumulates without limit. Clinical severity correlates with residual activity, and critical thresholds are often cited in the range of roughly 5–15% of normal for many lysosomal enzymes [approximate; disease-, substrate-, and tissue-specific].

#### Other Disorders

- **Hereditary sensory and autonomic neuropathy type 1 (HSAN1):** missense mutations in *SPTLC1* or *SPTLC2* change SPT substrate specificity so that alanine or glycine is used instead of serine. This produces neurotoxic 1-deoxysphingolipids.
- **Ichthyoses and skin barrier defects:** mutations in *CERS3* and genes needed for acylceramide synthesis impair the stratum corneum barrier.
- **Autoimmune neuropathies:** autoantibodies against gangliosides (for example anti-GM1 in motor axonal Guillain–Barré variants, anti-GQ1b in Miller Fisher syndrome) are associated with nerve injury.
- **Toxin-associated disease:** Shiga toxin binding to Gb3 contributes to hemolytic uremic syndrome in infections with Shiga toxin-producing *E. coli*.
- **Synucleinopathy risk:** heterozygous *GBA1* variants are a recognized genetic risk factor for Parkinson disease.

### Pharmacological and Experimental Tools

| Compound | Target | Use or effect |
| --- | --- | --- |
| Myriocin (ISP-1) | Serine palmitoyltransferase | Blocks de novo sphingolipid synthesis |
| Fumonisin B1 | Ceramide synthases | Blocks ceramide synthesis; causes sphinganine accumulation |
| Fenretinide | Dihydroceramide desaturase (DEGS1) (among other actions) | Dihydroceramide accumulation |
| Eliglustat, miglustat, D-PDMP/PPMP (research) | Glucosylceramide synthase | Substrate reduction; depletes GSLs |
| GW4869 | Neutral sphingomyelinase | Reduces ceramide generation from SM (research) |
| Aureobasidin A | Fungal inositol phosphorylceramide synthase | Antifungal (research and development) |
| Fingolimod (FTY720) | S1P receptors (after phosphorylation) | Immunomodulation |
| Cholera toxin B subunit | GM1 | Labeling GM1-rich domains |

Specificity and off-target effects vary by compound and concentration.

### Analytical Methods

| Technique | Application |
| --- | --- |
| Solvent extraction (Folch, Bligh–Dyer, methanol-based protocols) | Lipid recovery; gangliosides partition into the upper aqueous-methanol phase of a Folch partition |
| Thin-layer chromatography (TLC) | Class separation. Neutral GSLs: chloroform/methanol/water about 65:25:4. Gangliosides: chloroform/methanol/0.25% aqueous KCl or CaCl₂ about 60:35:8. Detection by orcinol (sugars), resorcinol (sialic acid), primuline |
| HPLC / HILIC / reversed-phase LC–MS/MS | Molecular species profiling. HILIC separates by headgroup class and reversed-phase by acyl chain |
| Multiple reaction monitoring (MRM) | Targeted quantification. In positive mode, SM gives a phosphocholine fragment at m/z 184.07; ceramides and many GSLs with a d18:1 base give a sphingoid fragment at m/z 264.27 |
| Mild alkaline methanolysis | Removes ester-linked glycerolipids and leaves amide-linked sphingolipids |
| Enzymatic digestion (e.g., sialidase, endoglycoceramidase) | Structural analysis of headgroups |
| Immunostaining and lectins (e.g., cholera toxin B subunit) | Cell and tissue localization of specific GSLs |
| Isotope labeling (¹³C/²H-serine, alkyne or ²H-labeled sphingosine) | Metabolic flux analysis |
| NMR and MALDI/ESI mass spectrometry | Glycan sequence, linkage, and acyl composition |

Odd-chain internal standards (for example, d17:1 sphingoid base or C17-acyl species) are widely used because odd-chain sphingolipids are rare in mammalian samples. Fragment m/z values depend on instrument, ionization mode, and adduct.

**Example** (enrichment and analysis of sphingolipids from tissue)

1. Homogenize the tissue in chloroform/methanol 2:1 (v/v) and add internal standards (for example, Cer d18:1/12:0 or SM d18:1/12:0) before extraction.
2. Add about 0.2 volume of 0.9% NaCl or water, vortex, and centrifuge. The lower organic phase holds ceramides, SM, neutral GSLs, and glycerophospholipids. The upper phase holds gangliosides.
3. Optionally treat the lower phase with mild alkaline methanolysis (for example, 0.1–0.5 M KOH in methanol, 37 °C, 1–2 h) to degrade ester-linked glycerolipids. Neutralize with acetic acid and desalt.
4. Desalt the upper phase on a C18 solid-phase extraction cartridge (load aqueous, wash with water, elute with methanol) to recover gangliosides.
5. Analyze by LC–MS/MS with MRM and quantify against the internal standards.

Conditions should be optimized for each tissue and lipid class.

### Computational Example: Masses and Diagnostic Fragments

This Python script computes the monoisotopic mass and $[M+H]^+$ ion of selected sphingolipid species from their elemental formulas, plus two diagnostic fragment ions. It uses the ceramide formula $\text{C}_{18+n}\text{H}_{35+2n-2k}\text{NO}_3$, the addition of $\text{C}_6\text{H}_{10}\text{O}_5$ for one hexose, and the addition of $\text{C}_5\text{H}_{12}\text{NO}_3\text{P}$ for phosphocholine.

```python
ELEMENT_MASS = {"C": 12.000000, "H": 1.00782503, "N": 14.0030740,
                "O": 15.9949146, "P": 30.9737620}
PROTON = 1.00727646
ELECTRON = 0.00054858
ORDER = "CHNOP"

def add(*formulas):
    total = {}
    for f in formulas:
        for el, n in f.items():
            total[el] = total.get(el, 0) + n
    return total

def mass(f):
    return sum(ELEMENT_MASS[el] * n for el, n in f.items())

def formula_string(f):
    return "".join(el + (str(f[el]) if f[el] > 1 else "") for el in ORDER if el in f)

def ceramide_d18_1(n_c, n_db):
    # sphingosine C18H37NO2 + fatty acid CnH(2n-2k)O2 - H2O
    return {"C": 18 + n_c, "H": 35 + 2 * n_c - 2 * n_db, "N": 1, "O": 3}

HEXOSE = {"C": 6, "H": 10, "O": 5}                    # one glycosidic Glc or Gal
PHOSPHOCHOLINE = {"C": 5, "H": 12, "N": 1, "O": 3, "P": 1}

species = {
    "Cer d18:1/16:0":    ceramide_d18_1(16, 0),
    "Cer d18:1/24:0":    ceramide_d18_1(24, 0),
    "Cer d18:1/24:1":    ceramide_d18_1(24, 1),
    "SM d18:1/16:0":     add(ceramide_d18_1(16, 0), PHOSPHOCHOLINE),
    "SM d18:1/24:0":     add(ceramide_d18_1(24, 0), PHOSPHOCHOLINE),
    "GlcCer d18:1/16:0": add(ceramide_d18_1(16, 0), HEXOSE),
}

print("Monoisotopic masses")
for name, f in species.items():
    m = mass(f)
    print(f"{name:<18}{formula_string(f):<14}M = {m:.4f}   [M+H]+ = {m + PROTON:.4f}")

sphingoid_ion = {"C": 18, "H": 34, "N": 1}                    # C18H34N+
choline_ion = {"C": 5, "H": 15, "N": 1, "O": 4, "P": 1}      # C5H15NO4P+

print()
print("Diagnostic fragment ions (positive mode)")
print(f"Sphingosine d18:1 backbone ion  {formula_string(sphingoid_ion)}+   "
      f"m/z = {mass(sphingoid_ion) - ELECTRON:.4f}")
print(f"Phosphocholine headgroup ion    {formula_string(choline_ion)}+   "
      f"m/z = {mass(choline_ion) - ELECTRON:.4f}")
```

**Output**



```
Monoisotopic masses
Cer d18:1/16:0    C34H67NO3     M = 537.5121   [M+H]+ = 538.5194
Cer d18:1/24:0    C42H83NO3     M = 649.6373   [M+H]+ = 650.6446
Cer d18:1/24:1    C42H81NO3     M = 647.6216   [M+H]+ = 648.6289
SM d18:1/16:0     C39H79N2O6P   M = 702.5676   [M+H]+ = 703.5749
SM d18:1/24:0     C47H95N2O6P   M = 814.6928   [M+H]+ = 815.7001
GlcCer d18:1/16:0 C40H77NO8     M = 699.5649   [M+H]+ = 700.5722

Diagnostic fragment ions (positive mode)
Sphingosine d18:1 backbone ion  C18H34N+   m/z = 264.2686
Phosphocholine headgroup ion    C5H15NO4P+   m/z = 184.0733
```

Adding the hexose to ceramide shifts the mass by 162.0528. The phosphocholine group shifts it by 165.0555. The characteristic fragments are shared by all species of a class, so a precursor-ion scan or MRM on m/z 264.27 (d18:1 backbone) or m/z 184.07 (SM) selectively detects the whole class, regardless of acyl chain length.

**Conclusion**

Sphingolipids and glycolipids form a chemically diverse set of amphiphiles united by saturated, tightly packing hydrophobic domains and, for glycolipids, extended carbohydrate headgroups. Ceramide, made in the ER, is the precursor of sphingomyelin, cerebrosides, and the large families of globo-, ganglio-, and lacto-series glycosphingolipids built in the Golgi. These lipids organize the outer leaflet of cell membranes, form ordered domains with cholesterol, build the myelin sheath and skin barrier, serve as receptors for toxins and pathogens, and generate potent signaling molecules such as ceramide and S1P. Non-sphingolipid glycolipids (plant galactolipids, GPI anchors, bacterial lipid A) extend the same principle of lipid-linked carbohydrates to photosynthesis, protein anchoring, and host–pathogen interaction. Disorders of their synthesis and lysosomal degradation, such as Gaucher, Fabry, and Tay–Sachs disease, show how tightly cellular function depends on sphingolipid homeostasis.

**Related Topics**

- Ceramide synthase isoforms and chain-length-specific functions
- Lipid rafts, liquid-ordered phases, and membrane domain models
- Sphingosine-1-phosphate receptors and S1P-targeted therapeutics
- Lysosomal storage disorders: enzyme replacement, substrate reduction, and gene therapy
- Gangliosides in neural development, myelin maintenance, and neurodegeneration
- Skin barrier lipids: acylceramides and the stratum corneum
- GPI-anchored proteins: biosynthesis, remodeling, and trafficking
- Glycolipid recognition by lectins, toxins, and the immune system (CD1d, iNKT cells)
- Plant and cyanobacterial lipid metabolism: galactolipids and thylakoid biogenesis
- Lipopolysaccharide biosynthesis and the Raetz pathway as antibiotic targets
- Mass spectrometry lipidomics for sphingolipids