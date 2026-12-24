## Gibberellins


### Overview

Gibberellins (GAs) are a large family of plant hormones, chemically diterpenoid acids, best known for their role in promoting stem elongation and seed germination. First identified through the study of a fungal pathogen (*Gibberella fujikuroi*, later reclassified as *Fusarium fujikuroi*) causing abnormal, excessive stem elongation ("foolish seedling" disease) in rice, gibberellins are now recognized as central regulators of numerous developmental transitions throughout the plant life cycle, including germination, stem growth, flowering time, and fruit development.

### Key Points

- Gibberellins comprise a large chemical family (over 130 identified forms across plants, fungi, and bacteria), though only a small subset are biologically active in any given species.
- Gibberellin signaling operates through the GID1-DELLA pathway, in which GA binding promotes degradation of DELLA growth-repressor proteins, structurally analogous in logic to the auxin TIR1/AFB-Aux/IAA pathway despite distinct molecular components.
- Gibberellins are essential for the transition from seed dormancy to germination, mediating mobilization of stored seed reserves.
- Gibberellin-deficient or GA-signaling-deficient dwarf mutants underlie some historically significant agricultural developments, including "Green Revolution" semi-dwarf cereal varieties.

### Gibberellin Chemistry and Diversity

Gibberellins are diterpenoid compounds, biosynthesized via the terpenoid biosynthetic pathway, ultimately derived from the universal isoprenoid precursor geranylgeranyl diphosphate (GGPP). Individual gibberellins are numbered sequentially in order of discovery (e.g., GA1, GA3, GA4, GA20), reflecting the large number of structurally related forms identified across plants, fungi, and even some bacteria. Despite this chemical diversity, only a relatively small number of gibberellins (commonly GA1, GA3, GA4, and GA7, though the specific bioactive forms vary by species) are directly biologically active as hormones; many other identified forms function as biosynthetic precursors or inactive catabolic products.

### Gibberellin Biosynthesis

Gibberellin biosynthesis proceeds through a multi-step pathway involving three major enzymatic stages:

1. **Terpenoid backbone formation**: GGPP is cyclized via terpene synthase enzymes (ent-copalyl diphosphate synthase and ent-kaurene synthase) to form ent-kaurene, the basic diterpenoid precursor.
2. **Oxidation by cytochrome P450 enzymes**: ent-kaurene undergoes a series of oxidation steps (via ent-kaurene oxidase and ent-kaurenoic acid oxidase) to form GA12, the first gibberellin-class intermediate.
3. **Formation of bioactive GAs by dioxygenase enzymes**: GA12 is further modified by two key enzyme families — **GA 20-oxidases**, which catalyze several sequential oxidation steps toward bioactive precursor forms, and **GA 3-oxidases**, which catalyze the final activation step producing bioactive gibberellins (e.g., GA20 to GA1, or GA9 to GA4).

Gibberellin levels are further regulated by **GA 2-oxidases**, which catabolize active gibberellins and their immediate precursors into inactive forms, providing a key mechanism for fine-tuning bioactive GA concentration in response to developmental and environmental signals.

### Gibberellin Signal Transduction: The GID1-DELLA Pathway

Gibberellin perception and signaling proceed through a mechanism structurally analogous to auxin signaling, involving hormone-promoted degradation of a transcriptional growth repressor:

1. In the absence of sufficient gibberellin, **DELLA proteins** (named for a conserved amino acid sequence motif) accumulate and repress growth-promoting gene expression by binding to and inhibiting the activity of growth-promoting transcription factors (including certain PIF, or Phytochrome Interacting Factor, family members).
2. Gibberellin binds to its soluble nuclear receptor, **GID1 (GIBBERELLIN INSENSITIVE DWARF1)**.
3. The GA-GID1 complex undergoes a conformational change that promotes direct binding to DELLA proteins.
4. This GA-GID1-DELLA complex is recognized by an **SCF-type E3 ubiquitin ligase** (incorporating an F-box protein, e.g., SLY1/GID2), leading to polyubiquitination of the DELLA protein.
5. Polyubiquitinated DELLA is degraded via the 26S proteasome, releasing the growth-promoting transcription factors from DELLA-mediated repression and allowing gibberellin-responsive, growth-promoting gene expression to proceed.

$$\text{GA} + \text{GID1} \rightarrow \text{GA-GID1-DELLA complex} \rightarrow \text{DELLA ubiquitination and degradation} \rightarrow \text{Growth-promoting gene expression}$$

Because DELLA proteins function as growth repressors, and gibberellin signaling acts specifically by promoting their removal, gibberellin is often conceptually described as a hormone that "de-represses" growth, rather than directly activating growth-promoting machinery itself.

### Major Physiological and Developmental Roles

**Seed Germination**

Gibberellins are essential for breaking seed dormancy and promoting germination in many species. In cereal grains, gibberellin produced by the embryo diffuses to the **aleurone layer**, a specialized tissue surrounding the endosperm, where it triggers synthesis and secretion of hydrolytic enzymes, most notably **$\alpha$-amylase**, which breaks down stored starch reserves in the endosperm into soluble sugars to fuel early seedling growth. This gibberellin-aleurone-amylase system is one of the most thoroughly characterized model systems in plant hormone physiology.

**Stem Elongation**

Gibberellins promote stem (internode) elongation, primarily through stimulating cell elongation and, in many species, cell division within elongating internodes. This role was central to the hormone's initial discovery via the abnormal elongation phenotype caused by *Fusarium* infection in rice, and remains among the most visually prominent effects of gibberellin application or deficiency across many species.

**Flowering Time**

In many species, particularly certain long-day plants and rosette-forming species, gibberellins promote the transition from vegetative to reproductive (flowering) growth, in some cases substituting for or interacting with photoperiod-dependent flowering pathways.

**Fruit Development**

Gibberellins contribute to fruit set and growth in many species, and synthetic gibberellin application is used commercially in some horticultural contexts (e.g., promoting larger berry size in certain seedless grape varieties).

**Bolting**

In many rosette-forming biennial and some annual species, gibberellin, often in response to a period of cold exposure (vernalization) or specific photoperiod cues, triggers **bolting**, the rapid elongation of an otherwise compressed stem prior to flowering.

### DELLA Mutants and Agricultural Significance

Mutations affecting DELLA protein function or gibberellin biosynthesis/signaling have substantial historical and practical agricultural significance:

- **Semi-dwarf "Green Revolution" cereal varieties**: certain high-yielding wheat and rice varieties developed in the mid-20th century carry mutations resulting in constitutively stabilized (degradation-resistant) DELLA proteins, producing shorter, sturdier stems that resist lodging (falling over) under the weight of heavier grain yields, contributing substantially to global staple crop productivity gains during the Green Revolution.
- **GA-deficient or GA-insensitive dwarf mutants**: widely used as classical genetic tools in plant hormone research, helping establish the physiological roles of gibberellin through comparison of mutant and gibberellin-treated phenotypes.

### Diagram: GID1-DELLA Signaling Pathway

```mermaid
flowchart TD
    A[Low gibberellin] --> B[DELLA proteins accumulate]
    B --> C[Growth-promoting transcription factors repressed]
    C --> D[Growth restrained]
    E[Gibberellin present] --> F[GA binds GID1 receptor]
    F --> G[GA-GID1-DELLA complex forms]
    G --> H[SCF E3 ligase - DELLA ubiquitination]
    H --> I[26S proteasome degrades DELLA]
    I --> J[Growth-promoting transcription factors released]
    J --> K[Growth-promoting gene expression]
```

### Diagram: Gibberellin Action in Cereal Grain Germination (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 340" font-family="sans-serif">
<text x="300" y="24" font-size="16" font-weight="bold" text-anchor="middle">Gibberellin in Cereal Germination (svg_diagram)</text>

<ellipse cx="150" cy="180" rx="70" ry="60" fill="#a8d8a0" stroke="#333" stroke-width="2" />
<text x="150" y="175" font-size="13" text-anchor="middle">Embryo</text>
<text x="150" y="192" font-size="12" text-anchor="middle">produces GA</text>

<line x1="220" y1="180" x2="320" y2="180" stroke="#333" stroke-width="2" marker-end="url(#g1)" />
<text x="270" y="165" font-size="11" text-anchor="middle">GA diffuses</text>

<rect x="320" y="130" width="60" height="100" fill="#f2c14e" stroke="#333" stroke-width="2" />
<text x="350" y="120" font-size="12" text-anchor="middle">Aleurone</text>
<text x="350" y="185" font-size="11" text-anchor="middle">alpha-amylase</text>
<text x="350" y="200" font-size="11" text-anchor="middle">synthesized</text>

<line x1="380" y1="180" x2="460" y2="180" stroke="#333" stroke-width="2" marker-end="url(#g1)" />

<rect x="460" y="130" width="100" height="100" fill="#e8dcc0" stroke="#333" stroke-width="2" />
<text x="510" y="120" font-size="12" text-anchor="middle">Endosperm</text>
<text x="510" y="175" font-size="11" text-anchor="middle">Starch broken</text>
<text x="510" y="190" font-size="11" text-anchor="middle">down to sugars</text>

<text x="300" y="290" font-size="12" text-anchor="middle">Sugars fuel embryo growth during germination</text>

</svg>

### Example

A barley seed imbibing water activates its embryo, which begins synthesizing and secreting gibberellin toward the surrounding aleurone layer. In response, aleurone cells synthesize and release $\alpha$-amylase into the starchy endosperm, hydrolyzing stored starch into soluble sugars that are absorbed by the growing embryo to fuel early seedling establishment — a process now widely exploited commercially, as this same gibberellin-triggered enzymatic pathway underlies the industrial malting process used in beer and whisky production.

### Related Topics

- Auxin
- Cytokinins
- Seed Dormancy and Germination
- Abscisic Acid Signaling and Drought Response
- Plant Hormone Crosstalk and Signaling Networks
- Green Revolution Crop Genetics