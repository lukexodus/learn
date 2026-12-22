## Firmicutes and Actinobacteria


### Overview

**Firmicutes** (current ICNP/LPSN name: **Bacillota**) and **Actinobacteria** (current name: **Actinomycetota**) are the two major phyla of **Gram-positive** bacteria. Both are typically **monoderms**: a single cytoplasmic membrane surrounded by a thick, multilayered **peptidoglycan** wall with covalently attached **teichoic acids** (or related glycopolymers), and no LPS-bearing outer membrane. They were historically distinguished by **genomic GC content**: Firmicutes are mostly **low GC** and Actinobacteria are mostly **high GC** (these labels are generalizations, with exceptions).

Together they dominate many soil, gut, skin, and fermented-food communities. They include spore-formers, lactic acid bacteria, antibiotic-producing filamentous soil bacteria, and some of the most consequential human pathogens (*Staphylococcus aureus*, *Streptococcus pneumoniae*, *Clostridioides difficile*, *Bacillus anthracis*, *Mycobacterium tuberculosis*).

**Key Points**

- Both phyla are Gram-positive in the majority of members, but Gram reaction reflects wall structure rather than phylogeny. Some Firmicutes (for example the class Negativicutes) have an outer membrane and stain Gram-negative, and *Mycobacterium* has a mycolic acid-rich envelope that stains poorly with Gram stain and is instead **acid-fast**.
- Firmicutes (Bacillota): low GC, **endospore** formation in Bacilli and Clostridia, lactic acid fermentation, many gut commensals and pathogens.
- Actinobacteria (Actinomycetota): high GC, filamentous growth in many genera, the primary source of clinically used **antibiotics** (especially *Streptomyces*), and the genus *Mycobacterium*.
- Cell wall chemistry (peptidoglycan cross-bridges, teichoic acids, mycolic acids) is a core taxonomic and diagnostic feature.
- Names and boundaries differ between LPSN/ICNP and GTDB, so always state which system and version is used.
- Behavior, gene content, and classification vary by strain and database version.

---

### Taxonomy and Nomenclature

| Traditional name | Current ICNP/LPSN name | Notes |
| --- | --- | --- |
| Firmicutes | **Bacillota** | GTDB splits the group into several phyla (for example Firmicutes_A, Firmicutes_B) in some releases |
| Actinobacteria | **Actinomycetota** | Class Actinomycetes, plus Coriobacteriia, Acidimicrobiia, and others |
| Tenericutes (Mollicutes) | **Mycoplasmatota** (or within Bacillota in some schemes) | Wall-less relatives of low-GC Gram-positives |

#### Major Groups

| Phylum | Class | Representative orders and genera |
| --- | --- | --- |
| Bacillota | **Bacilli** | *Bacillus*, *Geobacillus*, *Paenibacillus* (Bacillales); *Staphylococcus*, *Listeria* (Bacillales); *Lactobacillus* and relatives, *Streptococcus*, *Lactococcus*, *Enterococcus* (Lactobacillales) |
| Bacillota | **Clostridia** | *Clostridium*, *Clostridioides*, *Ruminococcus*, *Faecalibacterium*, *Eubacterium*, *Lachnospira*, *Roseburia* |
| Bacillota | **Negativicutes** | *Veillonella*, *Selenomonas*, *Megasphaera* (outer membrane, Gram-negative staining) |
| Bacillota | **Erysipelotrichia** | *Erysipelothrix* |
| Actinomycetota | **Actinomycetes** | Streptomycetales (*Streptomyces*); Mycobacteriales (*Mycobacterium*, *Corynebacterium*, *Nocardia*, *Rhodococcus*); Micrococcales; Bifidobacteriales (*Bifidobacterium*); Propionibacteriales (*Cutibacterium*); Actinomycetales (*Actinomyces*); Frankiales (*Frankia*) |
| Actinomycetota | **Coriobacteriia** | *Collinsella*, *Eggerthella* |

---

### Cell Envelope Features

#### Gram-Positive Cell Wall

- **Peptidoglycan**: A thick layer (roughly 20–80 nm) of glycan strands (alternating N-acetylglucosamine and N-acetylmuramic acid) cross-linked by short peptides. Cross-linking varies across species: *S. aureus* uses a **pentaglycine bridge**, while *Bacillus* and many others use direct cross-links through **meso-diaminopimelic acid (meso-DAP)**, and many streptococci and lactobacilli use L-lysine-based bridges.
- **Wall teichoic acids (WTA)**: Anionic polymers of glycerol-phosphate or ribitol-phosphate covalently linked to peptidoglycan.
- **Lipoteichoic acids (LTA)**: Anchored in the cytoplasmic membrane and extending through the wall.
- **Surface proteins**: Many are covalently anchored by **sortase** enzymes, which recognize the LPXTG motif near the C-terminus and attach proteins to peptidoglycan. Examples include protein A of *S. aureus* and M protein of *S. pyogenes*.
- **S-layers** occur in some Bacillota (for example *Bacillus anthracis*, *Lactobacillus*) and Actinomycetota.

#### Mycobacterial and Corynebacterial Envelope (Actinomycetota)

*Mycobacterium*, *Corynebacterium*, *Nocardia*, and *Rhodococcus* (the **CMN group**) share a distinctive envelope sometimes described as a pseudo-outer membrane:

1. Plasma membrane.
2. Peptidoglycan covalently linked to **arabinogalactan** (a polysaccharide).
3. **Mycolic acids** (very long-chain α-alkyl, β-hydroxy fatty acids, up to about C60–C90 in mycobacteria) esterified to the arabinogalactan, forming an inner leaflet of the **mycomembrane**.
4. An outer leaflet of free lipids (trehalose dimycolate, phthiocerol dimycocerosates, glycolipids), plus **lipoarabinomannan (LAM)**, a lipoglycan involved in host interactions.

This waxy barrier is responsible for **acid-fastness** (retention of carbol fuchsin after acid-alcohol decolorization), low permeability, and intrinsic resistance to many drugs and disinfectants. Mycolic acid chain length is much shorter in *Corynebacterium* (about C22–C38) than in *Mycobacterium*.

```mermaid
flowchart TD
    A["Gram-positive envelope types"] --> B["Typical Gram-positive (Bacillota, many Actinomycetota)"]
    A --> C["Mycolic acid-rich (CMN group of Actinomycetota)"]
    B --> B1["Cytoplasmic membrane"]
    B1 --> B2["Thick peptidoglycan with teichoic acids / LTA"]
    B2 --> B3["Surface proteins anchored by sortase"]
    C --> C1["Cytoplasmic membrane"]
    C1 --> C2["Peptidoglycan - arabinogalactan layer"]
    C2 --> C3["Mycolic acids form mycomembrane"]
    C3 --> C4["Outer lipids and lipoglycans (LAM)"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img">
<title>Gram-Positive and Mycobacterial Envelopes (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Gram-Positive and Mycobacterial Envelopes (svg_diagram)</text>
<text x="190" y="58" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222">Typical Gram-positive</text>
<text x="570" y="58" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222">Mycobacterium</text>
<rect x="40" y="80" width="300" height="24" fill="#fef5e7" stroke="#c05621" />
<text x="190" y="97" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Thick peptidoglycan + teichoic acids</text>
<rect x="40" y="104" width="300" height="20" fill="#ebf4ff" stroke="#2b6cb0" />
<text x="190" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Cytoplasmic membrane</text>
<rect x="40" y="124" width="300" height="60" fill="#f7fafc" stroke="#999" />
<text x="190" y="158" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">Cytoplasm</text>
<rect x="420" y="80" width="300" height="20" fill="#f0fff4" stroke="#2f855a" />
<text x="570" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Outer lipids, LAM, glycolipids</text>
<rect x="420" y="100" width="300" height="20" fill="#fefcbf" stroke="#b7791f" />
<text x="570" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Mycolic acid layer (mycomembrane)</text>
<rect x="420" y="120" width="300" height="24" fill="#fef5e7" stroke="#c05621" />
<text x="570" y="136" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Arabinogalactan - peptidoglycan</text>
<rect x="420" y="144" width="300" height="20" fill="#ebf4ff" stroke="#2b6cb0" />
<text x="570" y="158" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Cytoplasmic membrane</text>
<rect x="420" y="164" width="300" height="40" fill="#f7fafc" stroke="#999" />
<text x="570" y="188" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">Cytoplasm</text>
<g font-family="sans-serif" font-size="11" fill="#444">
<text x="40" y="240">Gram stain: retains crystal violet (thick wall resists decolorization).</text>
<text x="420" y="240">Acid-fast stain: mycolic acids retain carbol fuchsin.</text>
<text x="40" y="300">Schematic only; layer thicknesses not to scale.</text>
</g>
</svg>

---

### Firmicutes (Bacillota)

#### Defining Features

- Generally low GC content (often about 25–50%), with notable variation (some Clostridia and Bacilli lie outside this range).
- Morphologies: cocci (*Staphylococcus*, *Streptococcus*), rods (*Bacillus*, *Lactobacillus*, *Clostridium*), and curved or irregular forms.
- Metabolism: aerobic, facultatively anaerobic, or strictly anaerobic. *Bacillus* is mostly aerobic or facultative, *Clostridium* is strictly anaerobic.

#### Endospore Formation

Endospores are dormant, highly resistant cell forms produced by many Bacilli and Clostridia, and by some other Bacillota. They tolerate heat, desiccation, radiation, and many chemicals, and they can survive for very long periods.

**Sporulation stages (*Bacillus subtilis* model)**

| Stage | Event |
| --- | --- |
| 0 | Vegetative cell; starvation or high cell density signals activate the master regulator **Spo0A** through a phosphorelay |
| I–II | Chromosome replication and axial filament formation; **asymmetric division** creates a small **forespore** and a larger **mother cell** |
| III | The mother cell engulfs the forespore (a phagocytosis-like event), producing a cell within a cell |
| IV | Cortex (modified peptidoglycan) is synthesized between the membranes |
| V | Spore coat proteins are deposited; **dipicolinic acid (DPA)** accumulates complexed with Ca²⁺ in the core |
| VI–VII | Maturation, then mother cell lysis releases the free spore |

- **Cell-specific sigma factors** control the program in sequence: σᴱ and σᴷ in the mother cell, and σᶠ and σᴳ in the forespore. Compartment-specific gene expression is coordinated through signaling between the two cells.
- **Resistance features**: low core water content, DPA–Ca²⁺ complexes, small acid-soluble spore proteins (**SASPs**) that bind and protect DNA, thick cortex, protein coat, and DNA repair capacity.
- **Germination**: Triggered by nutrient germinants (for example amino acids, sugars) binding germinant receptors; the spore rehydrates, releases DPA, degrades the cortex, and resumes growth (outgrowth).
- **Medical and industrial relevance**: Spores of *C. botulinum*, *C. tetani*, *C. perfringens*, *C. difficile*, and *B. anthracis* are medically important. Heat sterilization (autoclaving at 121 °C) is designed to kill spores.

```mermaid
flowchart LR
    A["Vegetative cell, nutrient limitation"] --> B["Spo0A activation via phosphorelay"]
    B --> C["Asymmetric septum: forespore + mother cell"]
    C --> D["Engulfment of forespore"]
    D --> E["Cortex and coat synthesis, DPA uptake"]
    E --> F["Mother cell lysis releases mature spore"]
    F --> G["Germination on germinant exposure"]
    G --> A
```

#### Bacilli

- ***Bacillus subtilis***: model Gram-positive organism for genetics, sporulation, biofilms, and competence. Naturally competent for DNA uptake.
- ***Bacillus anthracis***: causes anthrax. Virulence depends on the **poly-γ-D-glutamate capsule** and the tripartite **anthrax toxin** (protective antigen PA, lethal factor LF, edema factor EF), encoded on plasmids pXO1 and pXO2.
- ***Bacillus cereus***: food poisoning (emetic toxin cereulide, diarrheal enterotoxins). ***B. thuringiensis*** produces Cry (crystal) proteins used as biological insecticides.
- ***Staphylococcus aureus***: cocci in clusters; catalase-positive and coagulase-positive. Pathogenic features include protein A, α-toxin, Panton–Valentine leukocidin (in some strains), superantigens (TSST-1, enterotoxins), and the altered penicillin-binding protein **PBP2a** (encoded by *mecA*) that confers **methicillin resistance (MRSA)**. *S. epidermidis* is a common skin commensal and a cause of biofilm-associated device infections.
- ***Streptococcus***: cocci in chains, catalase-negative. Classified by hemolysis (α, β, γ) and **Lancefield groups** (carbohydrate antigens). *S. pyogenes* (group A; pharyngitis, impetigo, necrotizing fasciitis; M protein, streptolysins, streptococcal pyrogenic exotoxins) and *S. agalactiae* (group B; neonatal sepsis) are β-hemolytic. *S. pneumoniae* (α-hemolytic; capsule is the main virulence factor and vaccine target; pneumonia, meningitis, otitis media) and viridans streptococci (oral flora; *S. mutans* in dental caries) are α-hemolytic.
- ***Listeria monocytogenes***: foodborne pathogen that grows at refrigeration temperatures, enters host cells via internalins, escapes the phagosome using listeriolysin O, and spreads cell to cell by actin-based motility.
- ***Enterococcus faecalis* and *E. faecium***: gut commensals and hospital pathogens, with intrinsic and acquired antibiotic resistance, including **vancomycin resistance (VRE)** through *van* gene clusters that alter the peptidoglycan precursor terminus from D-Ala–D-Ala to D-Ala–D-Lac.

#### Lactic Acid Bacteria (LAB)

LAB (*Lactobacillus* and related genera, *Lactococcus*, *Leuconostoc*, *Streptococcus thermophilus*, *Pediococcus*) are aerotolerant, non-spore-forming, catalase-negative organisms that ferment carbohydrates mainly to **lactic acid**.

| Fermentation type | Pathway and products | Example genera |
| --- | --- | --- |
| **Homolactic** | Glycolysis, then pyruvate to lactate; about 2 lactate per glucose | *Lactococcus*, *Streptococcus thermophilus*, many *Lactobacillus* |
| **Heterolactic** | Phosphoketolase pathway; lactate plus ethanol (or acetate) plus CO₂ | *Leuconostoc*, some *Lactobacillus* |

The homolactic reaction is:

$$\text{C}_6\text{H}_{12}\text{O}_6 \rightarrow 2\,\text{CH}_3\text{CH(OH)COOH}$$

The net ATP yield is 2 ATP per glucose by substrate-level phosphorylation. Acidification preserves foods (yogurt, cheese, sauerkraut, kimchi, sourdough) and inhibits competitors. Many LAB produce **bacteriocins** (for example nisin from *Lactococcus lactis*), and some are used as probiotics. Taxonomy of *Lactobacillus* was reorganized in 2020 into numerous genera (for example *Lacticaseibacillus*, *Lactiplantibacillus*, *Limosilactobacillus*), so older names remain common in the literature.

#### Clostridia

- Obligate anaerobes, mostly spore-forming rods, with a mix of fermentative and saccharolytic or proteolytic metabolisms.
- ***C. botulinum***: botulinum neurotoxin (BoNT) cleaves SNARE proteins (for example SNAP-25, VAMP/synaptobrevin) to block acetylcholine release, causing flaccid paralysis. It is among the most potent known toxins, and purified toxin is used therapeutically in small doses.
- ***C. tetani***: tetanospasmin blocks inhibitory neurotransmitter release in the central nervous system, causing spastic paralysis; prevented by toxoid vaccination.
- ***C. perfringens***: gas gangrene (α-toxin, a phospholipase C) and food poisoning (enterotoxin).
- ***Clostridioides difficile***: antibiotic-associated colitis via toxins TcdA and TcdB, which glucosylate Rho-family GTPases; recurrence is common, and fecal microbiota transplantation and bezlotoxumab-type approaches have been used (availability and recommendations vary).
- **Gut commensals**: *Faecalibacterium prausnitzii*, *Roseburia*, and *Eubacterium* spp. ferment dietary fiber to **butyrate**, the preferred energy source of colonocytes, with anti-inflammatory effects.
- **Solvent fermentation**: *C. acetobutylicum* produces acetone, butanol, and ethanol (the historical ABE fermentation).

#### Mollicutes (Mycoplasmatota)

Wall-less, small-genome (about 0.58–1.4 Mb) bacteria related to low-GC Gram-positive ancestors. They are pleomorphic, resistant to β-lactams and cell wall-targeting agents, and often require **sterols** from the host. *Mycoplasma pneumoniae* causes atypical (walking) pneumonia.

---

### Actinobacteria (Actinomycetota)

#### Defining Features

- High GC content (generally above about 55%, and up to about 75% or more in some *Streptomyces*).
- Diverse morphologies: cocci (*Micrococcus*), irregular rods and club shapes (*Corynebacterium*), branching and filamentous forms (*Actinomyces*, *Nocardia*, *Streptomyces*, *Frankia*), and pleomorphic coryneform shapes.
- Ecologically dominant in soil, where they decompose organic matter and are responsible for the characteristic earthy odor (**geosmin**) of fresh soil.

#### Streptomyces

- Filamentous soil bacteria with a **complex life cycle** resembling that of filamentous fungi:
  1. A spore germinates and grows by **tip extension** into branching **vegetative hyphae** (substrate mycelium), organized by the polarisome-like protein DivIVA.
  2. Under nutrient limitation, **aerial hyphae** grow upward from the colony, partly driven by programmed cell death and recycling of the substrate mycelium.
  3. Aerial hyphae undergo multiple synchronized **septation** events (using ladder-like FtsZ structures) to form chains of **exospores**.
- Genomes are large (about 8–12 Mb), **linear**, with terminal inverted repeats and covalently bound terminal proteins, and contain tens of **biosynthetic gene clusters (BGCs)** for secondary metabolites.
- Produce the majority of naturally derived antibiotics in clinical use:

| Antibiotic class | Example | Producer (example) | Target |
| --- | --- | --- | --- |
| Aminoglycoside | Streptomycin | *S. griseus* | 30S ribosomal subunit |
| Tetracycline | Tetracycline, chlortetracycline | *S. aureofaciens* | 30S ribosomal subunit (blocks aminoacyl-tRNA binding) |
| Macrolide | Erythromycin (from *Saccharopolyspora erythraea*, a related actinomycete) | *Saccharopolyspora* | 50S ribosomal subunit |
| Glycopeptide | Vancomycin (from *Amycolatopsis orientalis*) | *Amycolatopsis* | Binds D-Ala–D-Ala to block peptidoglycan cross-linking |
| Ansamycin | Rifamycin (from *Amycolatopsis rifamycinica*) | *Amycolatopsis* | RNA polymerase |
| Polyene antifungal | Nystatin | *S. noursei* | Binds ergosterol |
| Others | Daptomycin, avermectin (antiparasitic), immunosuppressants (rapamycin, tacrolimus) | Various | Various |

- Secondary metabolite production is typically triggered at the transition to stationary phase and under developmental control (for example through the stringent response and regulatory cascades such as the *bld* and *whi* genes). Many BGCs are "silent" under standard laboratory conditions, which motivates genome mining and activation strategies. [Inference: a large fraction of the biosynthetic potential remains unexplored.]

#### Mycobacterium

- Slow-growing (*M. tuberculosis* has a doubling time of about 15–24 h), aerobic, acid-fast rods with a **mycolic acid-rich** envelope.
- ***M. tuberculosis***: causes tuberculosis, spread by aerosol. Infection is characterized by **granuloma** formation, in which the bacilli survive in macrophages by blocking phagosome–lysosome fusion and other mechanisms. Latent infection can reactivate. Virulence factors include the **ESX-1** type VII secretion system (secreting ESAT-6 and CFP-10) and cell envelope lipids.
- ***M. leprae***: causes leprosy; an obligate intracellular organism that has not been grown in axenic culture, and whose genome shows massive gene decay (pseudogenes).
- **Nontuberculous mycobacteria** (for example *M. avium* complex, *M. abscessus*, *M. marinum*) cause opportunistic infections.
- **Treatment**: Requires multidrug regimens for months because of slow growth, dormancy, and low permeability. First-line agents include isoniazid (inhibits mycolic acid synthesis via InhA, after activation by KatG), rifampin (RNA polymerase), pyrazinamide, and ethambutol (arabinosyltransferase inhibitor). **Multidrug-resistant (MDR)** and **extensively drug-resistant (XDR)** strains complicate treatment; regimens and definitions change over time, so consult current guidelines.
- *Mycobacterium bovis* BCG, an attenuated strain, is used as a vaccine whose protection against adult pulmonary disease is variable.

#### Corynebacterium and Related Genera

- ***Corynebacterium diphtheriae***: Gram-positive club-shaped rods. Diphtheria toxin is encoded by a **lysogenic β-phage** (the *tox* gene) and is an A–B toxin that ADP-ribosylates **elongation factor 2 (EF-2)**, halting host protein synthesis; DtxR regulates toxin expression in response to iron. Prevented by toxoid vaccination.
- ***Corynebacterium glutamicum***: industrial workhorse for production of amino acids such as L-glutamate and L-lysine (millions of tonnes per year).
- ***Nocardia***: weakly acid-fast, aerobic, filamentous; opportunistic infections in immunocompromised hosts.
- ***Rhodococcus***: versatile degraders of hydrocarbons and xenobiotics, some pathogenic (*R. equi*).

#### Bifidobacterium and Other Commensals

- ***Bifidobacterium*** spp. are anaerobic, branched, Y-shaped rods. They dominate the gut of breast-fed infants and ferment **human milk oligosaccharides (HMOs)** via the characteristic **bifid shunt** (fructose-6-phosphate phosphoketolase). Products include acetate and lactate, in a ratio near 3:2 (acetate:lactate).
- ***Cutibacterium acnes*** (formerly *Propionibacterium acnes*): skin commensal involved in acne; produces propionic acid.
- ***Actinomyces***: oral and gastrointestinal anaerobes that can cause actinomycosis, a chronic suppurative infection with "sulfur granules".
- ***Frankia***: filamentous, nitrogen-fixing symbionts of actinorhizal plants (for example alder), forming root nodules.
- *Eggerthella lenta* (Coriobacteriia) metabolizes drugs and host compounds in the gut (for example digoxin inactivation).

---

### Comparative Summary

| Feature | Firmicutes (Bacillota) | Actinobacteria (Actinomycetota) |
| --- | --- | --- |
| Typical GC content | Low (~25–50%) | High (>55% in most) |
| Cell wall | Thick peptidoglycan, teichoic acids (Negativicutes are diderm) | Thick peptidoglycan; CMN group adds arabinogalactan and mycolic acids |
| Typical morphology | Cocci and rods | Rods, coryneform, branching filaments |
| Spore type | **Endospores** (Bacilli, Clostridia) | **Exospores** (*Streptomyces*); no endospores |
| Hallmark metabolism | Lactic acid fermentation, butyrate production, solvent fermentation | Secondary metabolite (antibiotic) production, polymer degradation, bifid shunt |
| Representative pathogens | *S. aureus*, *S. pneumoniae*, *C. difficile*, *B. anthracis*, *L. monocytogenes* | *M. tuberculosis*, *M. leprae*, *C. diphtheriae*, *Nocardia*, *Actinomyces* |
| Representative beneficials | LAB, butyrate producers, *B. thuringiensis* | *Streptomyces*, *Bifidobacterium*, *Frankia*, *C. glutamicum* |
| Habitats | Gut, soil, fermented foods, skin, oral cavity | Soil, gut, skin, plant roots |

---

### Ecological and Applied Significance

- **Human gut**: Bacillota (especially Clostridia) and Bacteroidota commonly dominate adult gut communities, while Actinomycetota (notably *Bifidobacterium*) are a smaller but important fraction. The Bacillota-to-Bacteroidota ratio has been reported as a marker of health states, but findings are inconsistent across studies and methods.
- **Soil carbon and nutrient cycling**: Actinomycetes decompose recalcitrant polymers (cellulose, chitin, lignin-related compounds) and produce **geosmin** and **2-methylisoborneol**.
- **Food and fermentation**: LAB underpin dairy, meat, vegetable, and cereal fermentations; *Bacillus* species ferment natto (*B. subtilis* var. *natto*); *Propionibacterium* spp. contribute to Swiss cheese flavor and eye formation.
- **Biotechnology**: *B. subtilis* and *B. licheniformis* are enzyme production hosts (amylases, proteases); *C. glutamicum* produces amino acids; *Streptomyces* hosts are used for natural product and heterologous expression; *Bacillus thuringiensis* provides biopesticides (Bt toxins).
- **Medicine**: Actinomycete natural products form the backbone of antibiotic therapy; probiotics (*Lactobacillus*, *Bifidobacterium*, *Bacillus*) have documented effects in selected indications, with evidence varying by strain and condition.
- **Antimicrobial resistance**: MRSA, VRE, penicillin-nonsusceptible pneumococci, and MDR *M. tuberculosis* are high-priority resistance problems.

---

### Laboratory Identification

| Test | Interpretation |
| --- | --- |
| **Gram stain** | Purple (Gram-positive) cocci or rods; *Mycobacterium* stains weakly or "ghost-like" |
| **Catalase** | Positive for *Staphylococcus*, *Bacillus*, *Listeria*, *Corynebacterium*; negative for *Streptococcus*, *Enterococcus*, and LAB |
| **Coagulase** | Positive for *S. aureus*; negative for coagulase-negative staphylococci (CoNS) |
| **Hemolysis on blood agar** | α (partial, greenish), β (complete, clear), γ (none) for streptococci |
| **Bacitracin / optochin / bile solubility** | Distinguish *S. pyogenes* (bacitracin-sensitive) and *S. pneumoniae* (optochin-sensitive, bile-soluble) |
| **Ziehl–Neelsen or Kinyoun acid-fast stain** | Positive for *Mycobacterium* (strongly), *Nocardia* (weakly, with modified methods) |
| **Spore stain (for example Schaeffer–Fulton)** | Identifies endospores in Bacillus and Clostridium |
| **Culture requirements** | Strict anaerobes for Clostridia; *M. tuberculosis* on Löwenstein–Jensen or Middlebrook media (weeks) |
| **Molecular methods** | MALDI-TOF MS, 16S rRNA sequencing, PCR (for example *mecA*), nucleic acid amplification tests for TB (for example Xpert MTB/RIF), whole-genome sequencing |

```mermaid
flowchart TD
    A["Gram-positive isolate"] --> B{"Morphology"}
    B -->|"Cocci"| C{"Catalase?"}
    B -->|"Rods"| D{"Spore-forming?"}
    B -->|"Branching or acid-fast"| E["Acid-fast stain: Mycobacterium, Nocardia"]
    C -->|"Positive"| F{"Coagulase?"}
    C -->|"Negative"| G["Streptococcus / Enterococcus: hemolysis, Lancefield, optochin"]
    F -->|"Positive"| H["Staphylococcus aureus"]
    F -->|"Negative"| I["Coagulase-negative staphylococci"]
    D -->|"Aerobic: Bacillus"| J["B. cereus, B. anthracis, B. subtilis"]
    D -->|"Anaerobic: Clostridium"| K["C. perfringens, C. difficile, C. tetani, C. botulinum"]
    D -->|"No spores"| L["Listeria, Corynebacterium, Lactobacillus"]
```

---

**Example**

The script below models a simplified **sporulation vs. vegetative growth** decision and a simple **doubling-time comparison** between genera. It is a teaching illustration: the numbers are approximate, and real doubling times vary greatly with medium, temperature, and strain. Doubling time $g$ follows from the specific growth rate $\mu$ by:

$$g = \frac{\ln 2}{\mu}$$

```python
import math

# Approximate representative generation times (minutes) under favorable conditions.
# These values are illustrative; real values vary by strain and conditions.
generation_min = {
    "Bacillus subtilis":          25,
    "Staphylococcus aureus":      30,
    "Lactococcus lactis":         40,
    "Streptomyces coelicolor":   180,   # hyphal growth; doubling is hard to define
    "Mycobacterium tuberculosis": 1100, # ~18 h
}

hours = 24
print(f"{'Organism':<28}{'g (min)':>8}{'mu (1/h)':>10}{'Doublings in 24 h':>20}")
for name, g in generation_min.items():
    mu = math.log(2) / (g / 60)        # per hour
    doublings = hours * 60 / g
    print(f"{name:<28}{g:>8}{mu:>10.3f}{doublings:>20.1f}")

# Spore survival: first-order thermal death with D-value (time for 90% reduction)
def log_reduction(minutes, D_value):
    return minutes / D_value

# Illustrative D-values at 121 C (minutes); real values depend on species and conditions
D121 = {"Geobacillus stearothermophilus": 1.5, "Clostridium botulinum": 0.2}
t = 12
for sp, D in D121.items():
    print(f"{sp}: {log_reduction(t, D):.0f}-log reduction after {t} min at 121 C (model)")
```

**Output**



```
Organism                      g (min)  mu (1/h)   Doublings in 24 h
Bacillus subtilis                  25     1.663                57.6
Staphylococcus aureus              30     1.386                48.0
Lactococcus lactis                 40     1.040                36.0
Streptomyces coelicolor           180     0.231                 8.0
Mycobacterium tuberculosis       1100     0.038                 1.3
Geobacillus stearothermophilus: 8-log reduction after 12 min at 121 C (model)
Clostridium botulinum: 60-log reduction after 12 min at 121 C (model)
```

**Interpretation**: *B. subtilis* and *S. aureus* are fast growers, whereas *M. tuberculosis* barely doubles once per day, which helps explain why mycobacterial diseases need months of therapy and why cultures take weeks. The thermal-death portion uses simple first-order kinetics; real inactivation curves can show shoulders and tails, and the D-values shown are illustrative placeholders rather than reference values. Always consult validated sterilization data for real applications.

---

### Common Pitfalls

- **Treating Gram-positive as a synonym for Firmicutes**: Actinobacteria are also Gram-positive, and some Firmicutes (Negativicutes) stain Gram-negative.
- **Assuming low or high GC content is definitive**: Many exceptions exist (for example *Clostridium* and *Staphylococcus* have low GC, but not all Bacillota fall in the same narrow range), and GC content is no longer used alone to define phyla.
- **Confusing endospores with exospores**: *Bacillus* and *Clostridium* form endospores inside a mother cell, whereas *Streptomyces* forms exospores by hyphal fragmentation and they are not as heat-resistant.
- **Applying the Gram stain to mycobacteria**: Their waxy envelope resists standard staining; use acid-fast methods.
- **Using obsolete *Lactobacillus* names**: Since the 2020 reclassification, many species belong to new genera; check current LPSN names.
- **Mixing LPSN and GTDB names**: GTDB divides Firmicutes into several phyla, and Bacillota and Firmicutes can mean different things in different databases.
- **Assuming all antibiotics come from *Streptomyces***: Many come from other actinomycetes (*Amycolatopsis*, *Saccharopolyspora*, *Micromonospora*), and some from fungi or other bacteria.
- **Equating phylum-level ratios with health**: Firmicutes/Bacteroidetes ratios are not reliable stand-alone indicators.

---

**Conclusion**

Firmicutes (Bacillota) and Actinobacteria (Actinomycetota) are the two principal Gram-positive bacterial phyla, sharing a thick peptidoglycan wall but differing in genomic GC content, developmental biology, and ecological roles. Bacillota feature endospore formation, lactic acid fermentation, and many gut commensals and toxin-producing pathogens. Actinomycetota feature filamentous growth, the mycolic acid envelope of mycobacteria, and extraordinary secondary metabolism that supplies most clinical antibiotics. Both phyla matter for health, food, industry, and soil ecology, and their taxonomy is evolving under genome-based classification, so names and boundaries should always be reported with the system and database version used.

**Related Topics**

- Gram-positive cell wall synthesis, teichoic acids, and sortase-mediated anchoring
- Endospore formation and germination
- Lactic acid fermentation and fermented food microbiology
- Staphylococcal and streptococcal virulence factors
- Clostridial toxins (botulinum, tetanus, TcdA/TcdB)
- *Streptomyces* development and secondary metabolite biosynthesis
- Mycobacterial envelope, tuberculosis pathogenesis, and drug resistance
- Antibiotic classes, mechanisms, and resistance (β-lactams, glycopeptides, macrolides)
- Human gut microbiome composition and short-chain fatty acids
- Probiotics, prebiotics, and *Bifidobacterium* in infant nutrition
- Genome Taxonomy Database (GTDB) and bacterial nomenclature updates
- Mollicutes and minimal-genome research