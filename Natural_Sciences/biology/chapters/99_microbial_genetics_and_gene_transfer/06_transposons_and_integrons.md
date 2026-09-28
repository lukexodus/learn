## Transposons and Integrons


### Overview

Transposons and integrons are mobile genetic elements that contribute to genome plasticity, gene rearrangement, and the horizontal spread of traits such as antibiotic resistance among bacteria. Transposons are DNA segments capable of relocating within or between genomes independent of the host's normal homologous recombination system. Integrons are natural gene-capture systems that acquire, express, and shuffle discrete mobile gene cassettes, frequently found embedded within transposons or conjugative plasmids. Though distinct in mechanism, the two elements are often physically and functionally linked in the dissemination of multidrug resistance.

### Transposons

#### Definition and General Structure

**Key Points**

- A transposon (sometimes called a "jumping gene") is a DNA sequence that can change its position within a genome via a process called transposition
- Transposition does not rely on sequence homology between donor and target sites, distinguishing it from homologous recombination
- Most bacterial transposons are flanked by **inverted repeat (IR)** sequences that are recognized by transposase enzymes
- Movement typically generates short **direct repeats** of target-site DNA flanking the inserted element, a hallmark signature of transposition events

#### Classes of Bacterial Transposons

**Insertion Sequences (IS elements)**

- The simplest transposons, typically 700–2500 bp
- Encode only the transposase gene required for their own mobility, flanked by inverted repeats
- Carry no accessory phenotypic genes (e.g., no antibiotic resistance)
- Named systematically (e.g., IS1, IS10, IS50)

**Composite Transposons**

- Consist of two IS elements flanking a central region containing one or more accessory genes (commonly antibiotic resistance genes)
- Example: Tn10 (tetracycline resistance, flanked by IS10 elements), Tn5 (kanamycin resistance, flanked by IS50 elements)
- The flanking IS elements provide the transposase function; the entire composite unit moves together

**Unit (Complex) Transposons**

- Encode their own transposase and resolvase genes directly, not derived from flanking IS elements
- Typically flanked by short inverted repeats rather than complete IS elements
- Example: Tn3 family, which carries a beta-lactamase gene conferring ampicillin resistance
- Transposition in the Tn3 family proceeds through a cointegrate intermediate resolved by a site-specific resolvase acting at a *res* site

**Conjugative Transposons**

- Excise from the donor chromosome to form a circular (non-replicating) intermediate, then transfer to a recipient cell via conjugation-like mechanisms before reintegrating
- Example: Tn916, which carries tetracycline resistance and is found in various Gram-positive genera
- Blur the distinction between transposition and conjugation, as they combine excision/integration chemistry with intercellular transfer

#### Mechanisms of Transposition

**Replicative Transposition**

1. Transposase nicks the donor and target DNA.
2. The transposon is replicated as part of forming a **cointegrate**, a fused molecule containing two copies of the transposon, one joining donor and target replicons.
3. A resolvase acting at an internal *res* site resolves the cointegrate via site-specific recombination, regenerating two separate replicons, each carrying one copy of the transposon.
4. Net result: the original copy remains at the donor site, and a new copy appears at the target site.
5. Characteristic of the Tn3 family.

**Conservative (Cut-and-Paste) Transposition**

1. Transposase excises the transposon completely from the donor site, leaving a double-strand break.
2. The excised transposon is inserted into a new target site.
3. The donor site is often repaired by host machinery, sometimes imperfectly, or lost if the donor was a non-essential circular molecule.
4. Net result: the transposon appears to "jump" without duplication (in a strict cut-and-paste sense).
5. Characteristic of IS10/Tn10 and IS50/Tn5 systems, though these employ variations (e.g., a "cut-and-paste" mechanism producing a linear excised intermediate with hairpin ends in some IS50 pathways). [Inference: the precise excision chemistry differs slightly between IS families and is under continued mechanistic study for some elements.]

**Retrotransposition (in some replicative variants)**

- A minority pathway distinct from the two above, more prominent in eukaryotic transposable elements, involving an RNA intermediate; less relevant to standard bacterial transposon biology and mentioned here only for contrast. [Unverified as a major bacterial pathway; classical bacterial transposons are overwhelmingly DNA-based, not RNA-intermediate based.]

#### Diagram: Cointegrate Formation and Resolution (Replicative Transposition)

```mermaid
flowchart TD
    A[Donor replicon with transposon] --> B[Transposase nicks donor and target DNA]
    B --> C[Strand transfer forms fusion joints]
    C --> D[Replication of transposon region]
    D --> E[Cointegrate: single fused molecule with two transposon copies]
    E --> F[Resolvase acts at res site]
    F --> G[Donor replicon with original transposon copy]
    F --> H[Target replicon with new transposon copy]
```

### Integrons

#### Definition and General Structure

**Key Points**

- An integron is a genetic platform, not itself a mobile element, that captures and expresses open reading frames embedded in mobile units called **gene cassettes**
- Core components: an *intI* gene encoding a site-specific tyrosine recombinase (integrase), a proximal recombination site (*attI*), and a promoter (P_C) that drives expression of captured cassette genes
- Gene cassettes typically consist of a single open reading frame (often lacking its own promoter) followed by a recombination site called *attC* (also called a 59-base element)
- Integrons themselves are not self-mobile; their mobility across cells depends on being embedded within a transposon or a conjugative plasmid

#### Mechanism of Cassette Capture and Excision

1. The integron-encoded integrase (IntI) recognizes the *attI* site adjacent to the promoter and the *attC* site associated with a free circular gene cassette.
2. IntI catalyzes site-specific recombination between *attI* and *attC*, inserting the cassette into the integron at the *attI* site, immediately downstream of the promoter (P_C).
3. Because most cassettes lack independent promoters, expression of the newly captured gene depends entirely on transcriptional read-through from P_C.
4. Multiple cassettes can be inserted in tandem array; genes closest to the promoter are transcribed most efficiently, while distal cassettes are expressed at progressively lower levels.
5. IntI can also catalyze excision of cassettes via recombination between two *attC* sites (or *attI*-*attC*), allowing cassette shuffling and reordering, which can alter which resistance genes are most highly expressed.

#### Classes of Integrons

**Key Points**

- Classified primarily by the sequence of their integrase gene (*intI1*, *intI2*, *intI3*, etc.)
- **Class 1 integrons** are the most clinically prevalent, frequently associated with the 3' conserved segment containing *qacEΔ1* (disinfectant resistance) and *sul1* (sulfonamide resistance)
- Class 1 integrons are commonly embedded within Tn21-family transposons, which are themselves often carried on conjugative plasmids, creating a nested mobility hierarchy: gene cassette → integron → transposon → plasmid
- **Superintegrons** (chromosomal integrons with large arrays of cassettes, first characterized in *Vibrio cholerae*) are thought to represent a natural reservoir of adaptive gene cassettes, most of which have unknown or non-resistance-related functions [Inference: the majority of superintegron cassette functions remain uncharacterized]

#### Diagram: Class 1 Integron Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 260" font-family="Helvetica, Arial, sans-serif">
<text x="390" y="24" font-size="16" font-weight="bold" text-anchor="middle">Class 1 Integron Structure and Cassette Array (svg_diagram)</text>
<line x1="40" y1="120" x2="740" y2="120" stroke="#333" stroke-width="3" />
<rect x="60" y="100" width="90" height="40" fill="#264653" stroke="#333" />
<text x="105" y="124" font-size="11" fill="white" text-anchor="middle">intI1</text>
<rect x="150" y="100" width="40" height="40" fill="#2a9d8f" stroke="#333" />
<text x="170" y="124" font-size="10" fill="white" text-anchor="middle">attI</text>
<rect x="190" y="100" width="50" height="40" fill="#e9c46a" stroke="#333" />
<text x="215" y="124" font-size="10" text-anchor="middle">P_C</text>
<rect x="240" y="100" width="100" height="40" fill="#f4a261" stroke="#333" />
<text x="290" y="118" font-size="10" text-anchor="middle">Cassette 1</text>
<text x="290" y="132" font-size="9" text-anchor="middle">(high expression)</text>
<rect x="340" y="100" width="30" height="40" fill="#2a9d8f" stroke="#333" />
<text x="355" y="124" font-size="9" fill="white" text-anchor="middle">attC</text>
<rect x="370" y="100" width="100" height="40" fill="#f4a261" stroke="#333" />
<text x="420" y="118" font-size="10" text-anchor="middle">Cassette 2</text>
<text x="420" y="132" font-size="9" text-anchor="middle">(lower expression)</text>
<rect x="470" y="100" width="30" height="40" fill="#2a9d8f" stroke="#333" />
<text x="485" y="124" font-size="9" fill="white" text-anchor="middle">attC</text>
<rect x="500" y="100" width="90" height="40" fill="#8ab17d" stroke="#333" />
<text x="545" y="118" font-size="10" text-anchor="middle">qacEΔ1</text>
<text x="545" y="132" font-size="9" text-anchor="middle">3' conserved</text>
<rect x="590" y="100" width="70" height="40" fill="#8ab17d" stroke="#333" />
<text x="625" y="124" font-size="10" text-anchor="middle">sul1</text>

<text x="105" y="165" font-size="10" text-anchor="middle">Integrase</text>

<text x="215" y="165" font-size="10" text-anchor="middle">Promoter</text>

<text x="290" y="165" font-size="10" text-anchor="middle">Captured ORF</text>

<text x="420" y="165" font-size="10" text-anchor="middle">Captured ORF</text>

<text x="590" y="165" font-size="10" text-anchor="middle">3' conserved segment (sulfonamide resistance)</text>

<line x1="60" y1="190" x2="660" y2="190" stroke="#555" stroke-width="1" stroke-dasharray="4,2" />
<text x="360" y="210" font-size="11" text-anchor="middle" fill="#555">Transcription initiates at P_C and reads through tandem cassettes, with distal cassettes expressed at diminishing levels</text>
</svg>

### Clinical and Evolutionary Significance

- The nested architecture of gene cassette, integron, transposon, and plasmid enables rapid, combinatorial assembly of multidrug resistance phenotypes and their efficient horizontal dissemination across bacterial species and genera.
- Composite transposons carrying resistance genes (e.g., Tn10, Tn5) are foundational tools in molecular biology for insertional mutagenesis and genetic mapping, since transposon insertion can disrupt gene function at essentially random genomic locations, aiding gene identification.
- Because integron cassette arrays can be reordered by IntI-mediated recombination, selective pressure (such as antibiotic exposure) can favor cassette rearrangements that move a relevant resistance gene closer to the P_C promoter, increasing its expression without requiring new gene acquisition. [Inference: the extent to which this rearrangement mechanism operates under real-world selective pressure in clinical settings versus laboratory conditions is an active area of study.]

### Distinction from Other Gene Transfer Elements

- Unlike conjugative plasmids, most transposons cannot independently transfer between cells; they require a replicon vector (plasmid or chromosome) or, in the case of conjugative transposons, their own excision/transfer apparatus.
- Unlike bacteriophages in transduction, transposons move within or between DNA molecules already present in a cell, rather than being packaged into an extracellular viral particle.
- Integrons are not mobile elements themselves but are gene-capture and expression platforms; their spread depends entirely on the mobility of the transposon or plasmid backbone in which they reside.

**Related Topics**

- Insertion sequences and composite transposon structure (Tn5, Tn10)
- Tn3 family replicative transposition and resolvase mechanisms
- Bacterial conjugation and plasmid-mediated gene transfer
- Class 1 integrons and multidrug resistance cassette arrays
- Site-specific recombination (tyrosine and serine recombinase families)
- Insertional mutagenesis as a genetic mapping tool
- Horizontal gene transfer and the mobilome in bacterial evolution