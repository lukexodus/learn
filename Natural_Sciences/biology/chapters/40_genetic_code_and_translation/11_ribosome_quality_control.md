## Ribosome Quality Control


### Overview

Ribosome quality control (RQC) is a surveillance system that detects and resolves stalled or collided ribosomes on aberrant mRNAs, rescuing ribosomal subunits for reuse, degrading the faulty mRNA, and targeting the incomplete nascent polypeptide for proteasomal destruction. Translation can stall for numerous reasons — damaged mRNA, strong secondary structure, rare codon clusters, truncated transcripts lacking a stop codon, or polybasic sequences — and without RQC, such stalls would sequester ribosomes indefinitely and permit accumulation of potentially toxic incomplete protein products.

### Why Ribosomes Stall

**Key Points**

- **mRNA damage**: Oxidative or chemical lesions, abasic sites, or strand breaks in the mRNA template
- **Strong secondary structure**: Stable stem-loops or pseudoknots that resist unwinding by the ribosome and associated helicases
- **Rare codon clusters**: Runs of codons matched to low-abundance tRNAs, increasing ribosome dwell time
- **Non-stop mRNAs**: Transcripts lacking a stop codon (e.g., due to premature polyadenylation or endonucleolytic cleavage), causing the ribosome to translate into and stall within the poly(A) tail
- **Polybasic stretches**: Runs of positively charged residues (e.g., polylysine encoded by poly(A) readthrough) that electrostatically interact with the negatively charged ribosomal exit tunnel, causing intrinsic stalling

```mermaid
flowchart TD
    A[Ribosome stalls on<br/>aberrant mRNA] --> B[Trailing ribosome<br/>collides with stalled one]
    B --> C[Collision interface<br/>recognized by sensors]
    C --> D[mRNA endonucleolytic cleavage]
    C --> E[Ribosome subunit splitting]
    E --> F[60S-nascent chain-tRNA<br/>complex isolated]
    F --> G[RQC pathway:<br/>polypeptide degradation]
    D --> H[No-Go/Non-Stop Decay:<br/>mRNA degradation]
```

### Ribosome Collision as the Triggering Signal

A central insight in RQC biology is that the **primary trigger** for quality control is not the stalled ribosome itself, but the **collision** between a stalled leading ribosome and a trailing ribosome that catches up to it on the same mRNA.

- Collided ribosome pairs form a structurally distinct disome interface, creating a composite surface not present on either ribosome individually
- This collision interface is specifically recognized by dedicated sensor proteins, distinguishing genuine problematic stalls from normal, transient pausing (which occurs frequently during regular translation without triggering quality control)
- **[Inference]** This collision-sensing model is now well supported structurally and genetically in the organisms most extensively studied (notably yeast and mammalian cells), though the complete list of collision-interface-specific sensor proteins and their relative contributions may not be fully characterized across all eukaryotic lineages.

### Key Sensor and Effector Proteins

| Factor | Role |
| --- | --- |
| Hel2 (yeast) / ZNF598 (mammals) | E3 ubiquitin ligase; recognizes collided ribosome interface; ubiquitinates specific small subunit proteins (e.g., eS10, uS10) to mark the complex for downstream processing |
| Pelota (Dom34 in yeast) | Release factor-like protein; structurally mimics eRF1; recognizes empty or aberrant A sites lacking mRNA codon |
| Hbs1 | GTPase partner of Pelota/Dom34; functionally analogous to eRF3, promotes Pelota binding to the stalled ribosome |
| ABCE1 | ATPase; drives splitting of the stalled ribosome into 40S and 60S subunits following Pelota/Hbs1 engagement |
| Rqc2 (yeast) / NEMF (mammals) | Binds the 60S subunit still carrying the peptidyl-tRNA and nascent chain after splitting; recruits downstream ubiquitination machinery |
| Ltn1 (yeast) / Listerin (mammals) | E3 ubiquitin ligase; ubiquitinates the nascent polypeptide still attached to the 60S-tRNA complex, marking it for degradation |

### The RQC Pathway Step by Step

1. **Collision detection**: A trailing ribosome collides with a stalled leading ribosome, forming a recognizable disome interface
2. **Ubiquitination and mRNA cleavage signaling**: Hel2/ZNF598 ubiquitinates specific ribosomal proteins at the collision interface, triggering downstream mRNA endonucleolytic cleavage (linking to No-Go Decay) and RQC pathway engagement
3. **Subunit splitting**: Pelota-Hbs1 (mimicking release factor function at an aberrant, codon-less A site) recruits ABCE1, which splits the stalled ribosome into free 40S and a 60S subunit still bound to the peptidyl-tRNA and nascent chain
4. **60S-nascent chain complex processing**: Rqc2/NEMF binds the isolated 60S complex, stabilizing it and recruiting the E3 ligase Ltn1/Listerin
5. **Nascent chain ubiquitination**: Ltn1/Listerin ubiquitinates the incomplete polypeptide, which remains threaded through the ribosomal exit tunnel, marking it for proteasomal degradation
6. **CAT-tailing**: Rqc2/NEMF can further recruit charged tRNAs (notably Ala and Thr tRNAs) in a non-templated manner, adding a C-terminal Alanine/Threonine tail (**CAT-tail**) to the stalled nascent chain — proposed to help extract the polypeptide from the tunnel and expose it for efficient ubiquitination and proteasomal recognition
7. **Proteasomal degradation**: The ubiquitinated, CAT-tailed nascent chain is extracted (often with assistance from the AAA-ATPase Cdc48/p97 in yeast/mammals, respectively) and degraded by the 26S proteasome
8. **Subunit recycling**: The freed 40S and 60S subunits, along with recycled ABCE1 and associated initiation factors, are returned to the available pool for new rounds of translation initiation

```mermaid
flowchart LR
    A[Collided ribosomes] --> B[Hel2/ZNF598<br/>ubiquitinates 40S proteins]
    B --> C[Pelota-Hbs1 binds<br/>empty A site]
    C --> D[ABCE1 splits subunits]
    D --> E[60S + peptidyl-tRNA<br/>+ nascent chain isolated]
    E --> F[Rqc2/NEMF binds]
    F --> G[Ltn1/Listerin<br/>ubiquitinates nascent chain]
    F --> H[CAT-tail addition]
    G --> I[Cdc48/p97 extraction]
    I --> J[26S Proteasome degradation]
```

### Linkage to mRNA Decay Pathways

RQC does not act in isolation — it is tightly coordinated with pathways that degrade the problematic mRNA itself, preventing repeated futile rounds of ribosome loading and stalling on the same defective transcript.

| Decay Pathway | Trigger | Outcome |
| --- | --- | --- |
| No-Go Decay (NGD) | Ribosome stalling within the coding sequence (secondary structure, damage) | Endonucleolytic cleavage near stall site; exosome and Xrn1 degrade resulting fragments |
| Non-Stop Decay (NSD) | Ribosome translating into poly(A) tail due to missing stop codon | Ski complex recruits cytoplasmic exosome for 3'→5' degradation |

Both pathways converge functionally with RQC: the ribosome rescue machinery (Pelota-Hbs1-ABCE1) that splits stalled ribosomes operates upstream of or in parallel with the endonucleolytic and exonucleolytic mRNA decay events.

### CAT-Tailing: A Distinctive and Unusual Feature

CAT-tailing is mechanistically unusual because it is a form of **template-independent polypeptide extension** occurring directly on the ribosome, using a distinct, non-canonical mode of tRNA selection (favoring Ala and Thr tRNAs regardless of any mRNA template, since the mRNA has typically already been cleaved or is otherwise absent from the isolated 60S complex).

**[Inference]** The precise functional purpose of CAT-tailing — whether primarily to promote extraction and degradation of the stalled nascent chain, or whether it can in some contexts contribute to stress granule targeting or aggregation of persistent RQC substrates — has been proposed based on studies to date, but the full range of physiological consequences of CAT-tailing across different stress conditions and cell types remains an active area of investigation, with some findings suggesting context-dependent or even occasionally protein-aggregation-promoting outcomes rather than purely degradative ones.

### Physiological and Disease Relevance

- **Neurodegeneration models**: Disruption of RQC components (e.g., Listerin mutations) in mouse models causes progressive neurodegeneration, indicating that efficient clearance of stalled translation products is particularly critical in long-lived, post-mitotic neurons
- **General proteostasis**: RQC functions as one layer within the broader cellular proteostasis network, working alongside molecular chaperones and the ubiquitin-proteasome system to prevent accumulation of potentially toxic, incompletely synthesized polypeptides
- **Ribosome recycling efficiency**: Beyond quality control, RQC-associated rescue factors (Pelota-Hbs1-ABCE1) share mechanistic and structural parallels with the normal termination and recycling machinery (eRF1-eRF3-ABCE1), reflecting an evolutionary repurposing of release-factor-like molecular mimicry for surveillance of aberrant, codon-less A sites

### Related Topics

- Termination and normal ribosome recycling (release factor and ABCE1 mechanisms)
- No-Go Decay and Non-Stop Decay mRNA surveillance pathways
- Ubiquitin-proteasome system and E3 ligase specificity
- Ribosome collision sensing and disome structural biology
- Nonsense-mediated decay as a parallel mRNA surveillance pathway
- Cellular proteostasis networks and chaperone-mediated quality control
- Codon usage bias and its relationship to ribosome stalling frequency