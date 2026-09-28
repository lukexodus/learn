## Eukaryotic Translation Initiation


### Overview

Eukaryotic translation initiation is substantially more complex than its bacterial counterpart, involving over a dozen eukaryotic initiation factors (eIFs) that coordinate ribosome recruitment, start codon selection via a scanning mechanism, and integration of multiple regulatory signals. Because initiation is the primary control point for gene expression at the translational level, this pathway is a major convergence point for signaling cascades (mTOR, integrated stress response) that adjust global and transcript-specific protein synthesis rates.

### Overall Pathway: The Cap-Dependent Scanning Model

**Key Points**

- Translation begins with assembly of a **43S preinitiation complex**, which is recruited to the 5' 7-methylguanosine (m7G) cap of the mRNA
- The complex then **scans** in the 3' direction along the 5' UTR until it encounters a start codon, typically the first AUG in a favorable sequence context
- Scanning is an ATP-dependent process requiring RNA helicase activity to resolve secondary structure in the 5' UTR

```mermaid
flowchart TD
    A[43S Preinitiation Complex assembles] --> B[eIF4F cap-binding complex<br/>recruits 43S to mRNA 5' cap]
    B --> C[48S complex scans<br/>5' UTR toward 3' direction]
    C --> D[Start codon AUG recognized<br/>in Kozak context]
    D --> E[eIF2-GTP hydrolysis,<br/>Pi release]
    E --> F[60S subunit joins]
    F --> G[80S Initiation Complex]
```

### Step 1: Formation of the Ternary Complex

The **ternary complex** consists of eIF2 (a GTPase), GTP, and initiator Met-tRNA_i (charged, unformylated methionine, distinct from bacterial fMet-tRNA^fMet).

$$\text{eIF2} \cdot \text{GTP} + \text{Met-tRNA}_i \rightarrow \text{Ternary Complex}$$

This ternary complex is the substrate that eIF2 delivers to the small ribosomal subunit, and its availability is a major regulatory checkpoint (see Integrated Stress Response below).

### Step 2: Assembly of the 43S Preinitiation Complex

The 40S ribosomal subunit associates with several factors prior to mRNA engagement:

| Factor | Function |
| --- | --- |
| eIF1 | Promotes open, scanning-competent conformation; enhances start codon fidelity |
| eIF1A | Occupies the A site; stabilizes open conformation; functionally analogous to bacterial IF1 |
| eIF3 | Large multi-subunit scaffold; prevents premature 60S joining; bridges mRNA recruitment factors |
| Ternary complex (eIF2-GTP-Met-tRNA_i) | Delivers initiator tRNA to the P site |

The 40S subunit + eIF1 + eIF1A + eIF3 + ternary complex together constitute the **43S preinitiation complex**.

### Step 3: mRNA Activation and Cap Recognition — eIF4F Complex

The **eIF4F complex** mediates recognition of the 5' m7G cap and recruitment of the 43S complex, and is composed of three subunits:

- **eIF4E**: Directly binds the 5' m7G cap structure; often the rate-limiting subunit and a key target of translational control
- **eIF4G**: Large scaffold protein bridging eIF4E (cap) and eIF3 (43S complex); also interacts with poly(A)-binding protein (PABP), promoting **mRNA circularization** (closed-loop model), which enhances translational efficiency and may facilitate ribosome recycling after termination
- **eIF4A**: An ATP-dependent DEAD-box RNA helicase that unwinds secondary structure in the 5' UTR, assisted by cofactors eIF4B and eIF4H

**Example**: mRNA closed-loop formation:

$$\text{5' cap} \underset{\text{eIF4G}}{\overset{\text{eIF4E}}{\longleftrightarrow}} \text{eIF4G} \longleftrightarrow \text{PABP} \longleftrightarrow \text{Poly(A) tail (3' end)}$$

### Step 4: 48S Complex Formation and Scanning

Once the 43S preinitiation complex is recruited to the capped, activated mRNA (via eIF4F-eIF3 interactions), it forms the **48S complex** and begins linear scanning of the 5' UTR in the 3' direction, powered by eIF4A helicase activity and directional movement mechanisms not fully analogous to processive motor proteins.

#### Start Codon Selection: Kozak Sequence Context

The first AUG encountered is not always the initiation site; recognition efficiency depends on surrounding sequence context, defined by Marilyn Kozak:

**Consensus Kozak sequence**: `gccRccATGG` (where R = purine, A or G)

- **Position -3** (three nucleotides upstream of AUG, a purine) and **position +4** (immediately downstream, typically G) are the most influential positions for strong initiation context
- A "leaky" or weak Kozak context can permit **leaky scanning**, where ribosomes bypass the first AUG and initiate at a downstream AUG instead, allowing production of N-terminally distinct protein isoforms from a single mRNA

**[Inference]** The relative contribution of positions beyond -3 and +4 to overall initiation efficiency is generally considered secondary and context-dependent, though the precise quantitative weighting of each position can vary between reported experimental systems and species.

### Step 5: Start Codon Recognition and GTP Hydrolysis

Upon correct AUG:anticodon base pairing in the P site:

1. **eIF1 is displaced**, permitting a conformational change from the open (scanning-competent) to closed (start-codon-committed) state
2. **eIF5** (a GTPase-activating protein, GAP) stimulates **eIF2 GTP hydrolysis**
3. Inorganic phosphate (Pi) release from eIF2-GDP is delayed until correct codon recognition is confirmed, providing an additional fidelity checkpoint
4. eIF2-GDP has low affinity for Met-tRNA_i and dissociates, along with other 43S-associated factors

### Step 6: 60S Subunit Joining

- **eIF5B** (a GTPase, functionally analogous to bacterial IF2) promotes joining of the 60S large subunit to the 48S complex now committed at the start codon
- GTP hydrolysis by eIF5B, coupled with release of remaining initiation factors (eIF1A, eIF5B-GDP), completes formation of the **80S initiation complex**, with Met-tRNA_i correctly positioned in the P site and an empty A site ready for the first elongator aminoacyl-tRNA

```mermaid
flowchart LR
    A[48S Complex at AUG] --> B[eIF1 displaced]
    B --> C[eIF5 GAP activity:<br/>eIF2-GTP hydrolysis]
    C --> D[eIF2-GDP + factors<br/>dissociate]
    D --> E[eIF5B-GTP promotes<br/>60S joining]
    E --> F[GTP hydrolysis,<br/>eIF5B-GDP release]
    F --> G[80S Initiation Complex]
```

### GTPase Recycling: eIF2B

Because eIF2-GDP cannot rebind Met-tRNA_i, it must be recharged to eIF2-GTP for another round of initiation. This is catalyzed by the guanine nucleotide exchange factor **eIF2B**, a major regulatory control node.

### Regulation: The Integrated Stress Response (ISR)

Phosphorylation of the eIF2 alpha subunit (**eIF2α**) at Serine 51 is a central mechanism for globally downregulating translation initiation under cellular stress, converting eIF2 from a substrate into a competitive inhibitor of its own recycling factor eIF2B.

| Kinase | Stress Trigger |
| --- | --- |
| PERK | ER stress / unfolded protein response |
| PKR | Viral double-stranded RNA detection |
| GCN2 | Amino acid starvation (uncharged tRNA accumulation) |
| HRI | Heme deficiency (notably in erythroid cells) |

Phosphorylated eIF2α-GDP binds eIF2B with high affinity but blocks its catalytic exchange activity, sequestering eIF2B and reducing ternary complex regeneration — thereby lowering global translation while paradoxically permitting **preferential translation of specific stress-response mRNAs** (e.g., ATF4) that contain upstream open reading frames (uORFs) exploiting the reduced ternary complex availability.

### Cap-Independent Initiation: IRES Elements

Some mRNAs, particularly viral RNAs and certain stress-induced cellular transcripts, initiate translation via **Internal Ribosome Entry Sites (IRES)** — structured RNA elements that recruit the ribosome directly, independent of the 5' cap and, in some cases, independent of several canonical eIFs. This mechanism allows continued translation of specific transcripts during conditions (such as picornaviral infection or apoptosis) when cap-dependent initiation is globally suppressed.

### mTOR Pathway Regulation of Initiation

The mTORC1 signaling pathway regulates eIF4E availability via **4E-BP (eIF4E-binding proteins)**:

- Under nutrient-rich, growth-promoting conditions, mTORC1 phosphorylates 4E-BP, releasing it from eIF4E and permitting eIF4F complex assembly
- Under nutrient deprivation, hypophosphorylated 4E-BP sequesters eIF4E, suppressing cap-dependent translation initiation

### Related Topics

- Integrated Stress Response and ATF4 uORF-mediated translational control in detail
- mTOR signaling and 4E-BP/S6K regulation of translation
- IRES-mediated translation in viral infection and apoptosis
- Kozak sequence variation and leaky scanning-generated protein isoforms
- Prokaryotic translation initiation (Shine-Dalgarno mechanism) for comparison
- Elongation cycle mechanics and EF-Tu/eEF1A proofreading
- mRNA closed-loop model and translational efficiency regulation