## Spliceosome and Splicing Mechanisms


### Overview

Pre-mRNA splicing is the process by which introns are removed from precursor mRNA and exons are ligated together, carried out by a large, dynamic ribonucleoprotein machine called the spliceosome. Splicing is essential for generating mature, translatable mRNA and is a major source of proteomic diversity through alternative splicing.

### Key cis-Acting Sequence Elements

**Key Points**

- **5' splice site (donor site)**: located at the exon-intron boundary; consensus in metazoans is approximately `(exon)AG | GURAGU(intron)`, with the intron almost always beginning with **GU** (the "GU-AG rule").
- **3' splice site (acceptor site)**: located at the intron-exon boundary; the intron ends in **AG**, preceded by a **polypyrimidine tract** (a stretch rich in C/U) and, further upstream, the **branch point sequence**.
- **Branch point sequence (BPS)**: typically 18–40 nucleotides upstream of the 3' splice site, containing a conserved adenosine (the branch point A) that performs the first catalytic step; consensus in mammals is loosely `YNYURAC` (Y = pyrimidine).
- **Exonic/intronic splicing enhancers and silencers (ESE, ESS, ISE, ISS)**: auxiliary regulatory sequences bound by splicing factors (e.g., SR proteins, hnRNPs) that promote or repress use of nearby splice sites.

### The Five Core snRNPs

**Key Points**

The spliceosome is built from five small nuclear ribonucleoproteins (snRNPs), each composed of a small nuclear RNA (snRNA) plus associated proteins (including the common heptameric Sm protein ring for U1, U2, U4, U5, and the related Lsm ring for U6).

| snRNP | snRNA Role |
| --- | --- |
| U1 | Base-pairs with the 5' splice site during early recognition |
| U2 | Base-pairs with the branch point sequence, bulging out the branch adenosine |
| U4 | Base-pairs with U6 in the tri-snRNP; acts as a chaperone/inhibitor of U6 until catalytic activation |
| U5 | Aligns the exons via conserved loop interactions with exonic sequences at both splice sites |
| U6 | Directly involved in catalysis; forms critical intramolecular and intermolecular RNA structures at the active site after U4 release |

### Stepwise Spliceosome Assembly

**Key Points**

Assembly proceeds through a series of defined, ATP-dependent complexes:

1. **E complex (early/commitment complex)**
   - U1 snRNP base-pairs with the 5' splice site.
   - SF1 (splicing factor 1) binds the branch point; U2AF (U2AF65/U2AF35 heterodimer) binds the polypyrimidine tract and 3' splice site AG.
2. **A complex (pre-spliceosome)**
   - U2 snRNP (ATP-dependent) displaces SF1 and base-pairs with the branch point sequence, bulging the branch adenosine into a reactive conformation.
3. **B complex (pre-catalytic spliceosome)**
   - The **U4/U6.U5 tri-snRNP** joins, forming a complete but catalytically inactive spliceosome.
4. **B* complex (activated spliceosome)**
   - Major conformational rearrangement: U1 and U4 snRNPs are destabilized and released.
   - U6 snRNA base-pairs with the 5' splice site (replacing U1) and with U2 snRNA, forming the catalytic core.
   - This remodeling is driven by the DEAH/DEAD-box ATPase **Brr2** (releases U4/U6 duplex) and other spliceosomal ATPases.
5. **C complex (catalytic step 1)**
   - **First transesterification (branching reaction)**: the 2'-OH of the branch point adenosine attacks the 5' splice site phosphate, cleaving the 5' exon from the intron and forming a **lariat intermediate** (a 2'-5' phosphodiester bond at the branch point) plus a free 5' exon.
6. **C* complex (catalytic step 2)**
   - **Second transesterification**: the 3'-OH of the freed 5' exon attacks the 3' splice site phosphate, ligating the two exons and releasing the intron as a **lariat structure**.
7. **P complex / disassembly**
   - The spliceosome releases the mature mRNA (exons joined) and the excised intron lariat.
   - The lariat intron is subsequently debranched (by the debranching enzyme DBR1) and degraded.
   - snRNPs are recycled for further rounds of splicing.

$$\text{E} \rightarrow \text{A} \rightarrow \text{B} \rightarrow \text{B}^{*} \rightarrow \text{C} \rightarrow \text{C}^{*} \rightarrow \text{P (mRNA + released lariat intron)}$$

### Catalytic Chemistry: Two Sequential Transesterifications

**Key Points**

- Splicing proceeds through two SN2-type transesterification reactions, with no net change in the number of phosphodiester bonds (a phosphoester bond is broken and a new one formed in each step), making the reaction chemically economical.
- **Step 1 (branching)**: 2'-OH of branch point A attacks the phosphate at the 5' splice site, generating a 2'-5' phosphodiester linkage (the "lariat" branch) and freeing the 5' exon (with a free 3'-OH).
- **Step 2 (exon ligation)**: 3'-OH of the free 5' exon attacks the phosphate at the 3' splice site, joining the two exons and releasing the intron lariat.
- The spliceosome is now understood to be a **ribozyme**, meaning catalysis is performed primarily by RNA (U2/U6 snRNA interactions coordinating catalytic metal ions, typically two Mg²⁺ ions in a two-metal-ion mechanism), with proteins playing structural, regulatory, and ATPase roles rather than being directly catalytic. [Well-supported by cryo-EM and biochemical/genetic studies]

### Diagram: Two-Step Transesterification Chemistry

```mermaid
flowchart LR
    A["Exon1-5'SS...BranchA...3'SS-Exon2"] -->|"Step 1: Branch A 2'-OH attacks 5'SS"| B["Free Exon1 (3'-OH) + Lariat intron-Exon2"]
    B -->|"Step 2: Exon1 3'-OH attacks 3'SS"| C["Ligated Exon1-Exon2 mRNA + Released Lariat Intron"]
```

### Alternative Splicing

**Key Points**

Alternative splicing generates multiple mRNA isoforms from a single pre-mRNA, greatly expanding proteomic diversity (a majority of human multi-exon genes undergo alternative splicing).

**Common patterns:**

- **Exon skipping (cassette exon)**: an exon is included in some transcripts and excluded in others; the most common alternative splicing event in mammals.
- **Mutually exclusive exons**: exactly one of two (or more) exons is retained, never both.
- **Alternative 5' splice site**: use of different donor sites, altering the 3' boundary of the upstream exon.
- **Alternative 3' splice site**: use of different acceptor sites, altering the 5' boundary of the downstream exon.
- **Intron retention**: an intron is retained in the mature mRNA rather than being excised.

**Regulation:**

- **SR proteins** (serine/arginine-rich proteins) generally promote exon inclusion by binding ESEs and recruiting spliceosomal components.
- **hnRNPs** (heterogeneous nuclear ribonucleoproteins) generally promote exon exclusion by binding ESSs/ISSs.
- Combinatorial binding of multiple regulators, along with their tissue-specific expression levels, determines splicing outcome at a given exon. [Behavior may vary by cell type, developmental stage, and specific gene context]

### Splicing and the Exon Junction Complex (EJC)

**Key Points**

- After splicing, a multi-protein **Exon Junction Complex (EJC)** is deposited approximately 20–24 nucleotides upstream of each exon-exon junction.
- The EJC influences downstream processes:
  - **Nonsense-mediated decay (NMD)**: an EJC positioned downstream of a premature termination codon during the pioneer round of translation triggers degradation of the transcript.
  - Enhances mRNA export, stability, and translational efficiency.

### Splicing Fidelity and Disease Relevance

**Key Points**

- Mutations in splice sites, branch points, or splicing regulatory elements can cause exon skipping, intron retention, or cryptic splice site activation, contributing to genetic disease (e.g., certain forms of spinal muscular atrophy involve SMN2 exon 7 splicing regulation).
- Mutations in core spliceosomal components themselves (e.g., **SF3B1**, part of U2 snRNP) are recurrently found in certain cancers, particularly myelodysplastic syndromes and some leukemias, and are associated with aberrant branch point selection. [Established in cancer genomics literature; specific mechanistic consequences can vary by mutation and cellular context]
- Antisense oligonucleotide (ASO) therapeutics (e.g., nusinersen for spinal muscular atrophy) work by modulating splice site selection to correct or compensate for disease-causing splicing defects.

### Example: Predicting the Effect of a Branch Point Mutation

**Example**

A point mutation converts the invariant branch point adenosine to a guanosine in a given intron.

**Expected outcomes:**

- U2 snRNP base-pairing with the branch point sequence would be destabilized, since the specific 2'-OH chemistry and bulged conformation of the branch A is required for the first transesterification step.
- The most likely outcomes are: (a) use of a nearby cryptic branch point adenosine if one exists nearby, or (b) intron retention or exon skipping if no suitable alternative branch point is available.
- [Inference] The precise outcome depends on the local sequence context and presence of cryptic branch sites, and would typically require experimental validation (e.g., RT-PCR or RNA-seq analysis of the resulting transcript).

### Related Topics

- **Related Topics**:
  - U2 snRNP structure and SF3B1-associated cancer mutations
  - Nonsense-mediated decay (NMD) and the Exon Junction Complex
  - Alternative splicing regulatory networks (SR proteins vs. hnRNPs)
  - Antisense oligonucleotide (ASO) splice-modulating therapeutics
  - Spliceosome cryo-EM structural studies and the RNA-catalysis (ribozyme) model
  - Co-transcriptional splicing and coupling to Pol II elongation rate
  - Minor spliceosome (U12-type introns)