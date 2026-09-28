## Jasmonates and Salicylic Acid

### Overview

Jasmonates (JAs) and salicylic acid (SA) are two major classes of plant hormones that coordinate inducible defense responses against biotic stressors. Jasmonates, derived from oxidized fatty acids (oxylipins), primarily mediate responses to necrotrophic pathogens, herbivory, and wounding. Salicylic acid, a phenolic compound, primarily mediates responses to biotrophic and hemibiotrophic pathogens and establishes systemic acquired resistance (SAR). The two pathways engage in extensive antagonistic and synergistic crosstalk that allows plants to prioritize defense resources according to the attacker encountered.

### Jasmonate Biosynthesis

Jasmonic acid (JA) is synthesized from $\alpha$-linolenic acid released from chloroplast membranes.

**Key Points**

- Membrane lipases (e.g., DAD1, DGL) release $\alpha$-linolenic acid from chloroplast membrane lipids.
- Lipoxygenase (LOX) oxygenates $\alpha$-linolenic acid to 13(S)-hydroperoxylinolenic acid.
- Allene oxide synthase (AOS) converts this into an unstable allene oxide.
- Allene oxide cyclase (AOC) cyclizes the product to form 12-oxo-phytodienoic acid (OPDA), the first cyclic intermediate.
- OPDA is transported from the chloroplast to the peroxisome, where OPDA reductase 3 (OPR3) reduces it, followed by three rounds of $\beta$-oxidation to yield jasmonic acid.
- JA can be further conjugated by JAR1 (an amido-synthetase) to isoleucine, forming jasmonoyl-isoleucine (JA-Ile), the principal bioactive form recognized by the receptor complex.

Other derivatives include methyl jasmonate (MeJA, volatile, involved in airborne signaling) and cis-jasmone.

```mermaid
flowchart TD
    A[alpha-Linolenic Acid - chloroplast membrane] --> B[13-HPOT via Lipoxygenase LOX]
    B --> C[Allene Oxide via AOS]
    C --> D[OPDA via AOC]
    D --> E[Transport to Peroxisome]
    E --> F[OPDA Reduction via OPR3]
    F --> G[beta-Oxidation x3]
    G --> H[Jasmonic Acid - JA]
    H --> I[Conjugation via JAR1]
    I --> J[JA-Ile - bioactive hormone]
```

### Jasmonate Perception and Signaling

The JA-Ile receptor complex uses a mechanism analogous to auxin perception, based on hormone-induced degradation of transcriptional repressors.

**Key Points**

- The F-box protein COI1 (CORONATINE INSENSITIVE 1) is the substrate-recognition subunit of an SCF (SKP1-CUL1-F-box) E3 ubiquitin ligase complex: $SCF^{COI1}$.
- In the absence of JA-Ile, JAZ (JASMONATE ZIM-domain) repressor proteins bind transcription factors such as MYC2 and recruit the co-repressor TOPLESS via the adaptor NINJA, silencing JA-responsive genes.
- JA-Ile acts as "molecular glue," binding at the interface between COI1 and a JAZ protein, increasing their affinity for one another.
- COI1-JAZ binding triggers polyubiquitination of JAZ and its degradation via the 26S proteasome.
- JAZ degradation releases MYC2 and related transcription factors (MYC3, MYC4), enabling transcription of JA-responsive genes, including those for defense proteins, secondary metabolite biosynthesis (e.g., glucosinolates, alkaloids), and further JAZ genes (negative feedback loop).

$$\text{JA-Ile} + \text{COI1} + \text{JAZ} \rightarrow [\text{COI1-JA-Ile-JAZ}] \xrightarrow{\text{Ub, 26S proteasome}} \text{JAZ degradation} \rightarrow \text{MYC2 de-repression}$$

**Example**

Herbivore feeding damage triggers rapid, wound-induced JA accumulation, activating MYC2, which upregulates genes encoding proteinase inhibitors that impair the digestive physiology of the attacking insect.

### Salicylic Acid Biosynthesis

SA is synthesized via two convergent pathways originating from chorismate in the plastid.

**Key Points**

- **Isochorismate synthase (ICS) pathway**: Chorismate is converted to isochorismate by ICS1 (the dominant pathway in Arabidopsis, responsible for the majority of pathogen-induced SA), and isochorismate is subsequently converted to SA, involving the pathogenesis-related protein EDS1/PBS3-mediated route producing isochorismoyl-glutamate that spontaneously decomposes to SA.
- **Phenylalanine ammonia-lyase (PAL) pathway**: Chorismate is first converted to phenylalanine, which PAL converts to cinnamic acid; this is further oxidized through benzoic acid intermediates to SA.
- ICS1 (also known as SID2 in Arabidopsis) is transcriptionally induced upon pathogen recognition and is generally considered the primary source of defense-related SA in most well-studied systems.

### Salicylic Acid Perception and Signaling

**Key Points**

- SA is perceived by NPR1 (NONEXPRESSOR OF PR GENES 1), the master regulator of SA signaling, along with paralogs NPR3 and NPR4, which act as SA receptors with differing affinities.
- Under low SA (resting state), NPR1 exists as an oligomer in the cytoplasm, held in an inactive conformation by intermolecular disulfide bonds.
- SA accumulation alters the cellular redox state; thioredoxins reduce the disulfide bonds, allowing NPR1 to monomerize.
- Monomeric NPR1 translocates to the nucleus, where it acts as a transcriptional coactivator, interacting with TGA-family bZIP transcription factors bound to *as-1*-like promoter elements.
- This activates transcription of pathogenesis-related (PR) genes, notably *PR1*, a canonical marker of SA-mediated defense activation.
- NPR3 and NPR4 act partly as adaptors for CUL3-based E3 ubiquitin ligase complexes that regulate NPR1 protein turnover, with NPR4 binding SA at low concentrations to promote NPR1 degradation in uninfected tissue, and NPR3 binding SA at high concentrations near infection sites to target NPR1 for degradation there, sharpening the localized response.

### Systemic Acquired Resistance (SAR)

SAR is a long-lasting, broad-spectrum, whole-plant immune priming response initiated by a local, often necrotizing infection.

**Key Points**

- Following localized pathogen infection (commonly producing a hypersensitive response, HR), mobile signals are generated at the infection site and transported through the phloem to distal, uninfected tissue.
- Proposed mobile signals include methyl salicylate (MeSA, an SA derivative that is phloem-mobile and can be converted back to active SA in distal tissue), azelaic acid, pipecolic acid (and its active derivative N-hydroxypipecolic acid, NHP), and dehydroabietinal.
- NHP is now considered a central and potent mobile signal for SAR in many systems, working alongside SA to establish "primed" defense states.
- In distal tissue, these signals elevate SA levels and NPR1 activity, priming the tissue to mount a faster, stronger defense response upon subsequent pathogen challenge.
- SAR provides protection against a broad range of pathogens, distinguishing it from the more specific effector-triggered immunity (ETI) response that often initiates it.

```mermaid
flowchart LR
    A[Local Infection Site - HR] --> B[SA and NHP Synthesis]
    B --> C[Mobile Signal - MeSA/NHP via Phloem]
    C --> D[Distal Uninfected Tissue]
    D --> E[SA Accumulation]
    E --> F[NPR1 Monomerization]
    F --> G[PR Gene Priming]
    G --> H[Enhanced Resistance to Secondary Infection]
```

### JA-SA Crosstalk and Antagonism

**Key Points**

- The JA and SA pathways are canonically antagonistic: high SA levels suppress JA signaling, and vice versa, allowing the plant to allocate defense resources based on attacker lifestyle (the "decision-making" model of induced defense).
- NPR1 is a key node in this crosstalk; SA-activated NPR1 can suppress JA-responsive gene expression, in part through interactions affecting the TGA transcription factors and modulation of the redox state affecting JAZ/MYC2 activity.
- The bacterial phytotoxin coronatine, produced by *Pseudomonas syringae*, is a structural mimic of JA-Ile. It hijacks the COI1-JAZ perception system to activate JA signaling, which antagonizes SA-mediated defense, thereby suppressing the plant's defense against the biotrophic-phase bacterium itself — a well-documented example of pathogen exploitation of hormone crosstalk. [Unverified: the precise magnitude of coronatine's contribution varies across host-pathogen systems and is subject to ongoing study]
- Crosstalk is not strictly antagonistic in all contexts; synergistic interactions between low concentrations of both hormones have been reported, and outcomes are dose-, timing-, and species-dependent.
- The general framework is: **biotrophic/hemibiotrophic pathogens → SA-dominant response**; **necrotrophic pathogens and chewing herbivores → JA-dominant response**.

### Ethylene Interaction

Ethylene (ET) frequently acts synergistically with JA in defense signaling, particularly against necrotrophic pathogens.

**Key Points**

- Combined JA/ET signaling activates a distinct branch of defense gene expression (e.g., *PDF1.2*, a plant defensin marker gene) via the transcription factor ERF1 (ETHYLENE RESPONSE FACTOR 1), which requires input from both pathways.
- This JA/ET branch is largely independent of and can also antagonize the SA/NPR1 branch, adding a third axis to the crosstalk network.

### Comparative Summary

| Feature | Jasmonates (JA/JA-Ile) | Salicylic Acid (SA) |
| --- | --- | --- |
| Precursor | $\alpha$-linolenic acid (oxylipin) | Chorismate |
| Key biosynthetic enzyme | AOS, AOC, OPR3 | ICS1 (isochorismate synthase) |
| Receptor | COI1 (F-box, SCF complex) | NPR1/NPR3/NPR4 |
| Repressor degraded | JAZ proteins | N/A (redox-regulated oligomer) |
| Master TF | MYC2 | TGA family (via NPR1) |
| Marker gene | *PDF1.2* (with ethylene) | *PR1* |
| Typical target | Necrotrophs, herbivores | Biotrophs, hemibiotrophs |
| Systemic response | Systemic wound response | Systemic Acquired Resistance (SAR) |

### Conclusion

Jasmonates and salicylic acid form the two principal hormonal axes of plant inducible immunity, each built on a conceptually similar "derepression" mechanism — ligand-induced degradation of a transcriptional repressor (JAZ for JA-Ile via COI1; indirectly, redox-controlled release for SA via NPR1) — despite arising from unrelated biosynthetic origins. Their mutual antagonism, mediated substantially through NPR1, allows plants to tailor defense output to the specific lifestyle of an attacking organism, while ethylene adds a third modulatory input to the network.

**Next Topics**

- Ethylene biosynthesis and the triple response pathway
- Auxin (IAA) perception via TIR1/AFB and the SCF-TIR1 complex
- Abscisic acid signaling in stress and stomatal closure
- Pattern-triggered immunity (PTI) vs. effector-triggered immunity (ETI)
- Volatile organic compounds (VOCs) in plant-to-plant signaling