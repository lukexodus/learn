## Termination and Ribosome Recycling


### Overview

Translation termination is the process by which the ribosome recognizes a stop codon and releases the completed polypeptide chain, while ribosome recycling subsequently disassembles the post-termination complex into its component parts for reuse in a new round of initiation. Unlike sense codons, stop codons are not recognized by tRNA molecules but instead by protein factors called **release factors**, which trigger hydrolysis of the ester bond linking the completed polypeptide to the final tRNA.

### Stop Codon Recognition

**Key Points**

- Three stop codons exist: **UAA, UAG, UGA** — none are decoded by cognate tRNAs under normal translation
- Stop codons are recognized directly by protein **release factors** occupying the ribosomal A site, mimicking the shape and function of a tRNA-mRNA interaction (molecular mimicry)

```mermaid
flowchart TD
    A[Stop codon enters A site] --> B[Release factor recognizes<br/>stop codon via molecular mimicry]
    B --> C[Conformational signal<br/>relayed to PTC]
    C --> D[Peptidyl-tRNA ester bond<br/>hydrolyzed]
    D --> E[Polypeptide released]
    E --> F[Post-termination complex:<br/>ribosome + mRNA + deacylated tRNA]
    F --> G[Ribosome recycling]
```

### Release Factors: Prokaryotic System

Bacteria use two distinct **class I release factors**, each specific to a subset of stop codons, plus a class II factor that recycles them.

| Factor | Class | Recognizes | Function |
| --- | --- | --- | --- |
| RF1 | Class I | UAA, UAG | Directly recognizes stop codon; triggers hydrolysis |
| RF2 | Class I | UAA, UGA | Directly recognizes stop codon; triggers hydrolysis |
| RF3 | Class II (GTPase) | — | Does not recognize stop codons; promotes RF1/RF2 dissociation after hydrolysis |

- RF1 and RF2 each contain a conserved **tripeptide recognition motif** in the region that inserts into the decoding center: RF1 uses a PxT motif, RF2 uses an SPF motif, contributing to their differential stop codon specificity
- Both RF1 and RF2 carry a universally conserved **GGQ motif** that reaches into the peptidyl transferase center and is essential for catalyzing hydrolysis of the peptidyl-tRNA ester bond
- RF3, a GTPase, binds after peptide release, and its GTP hydrolysis promotes dissociation of RF1/RF2 from the ribosome, accelerating termination turnover

### Release Factors: Eukaryotic System

Eukaryotes use a **single class I release factor** that recognizes all three stop codons, in contrast to the bacterial two-factor system.

| Factor | Class | Function |
| --- | --- | --- |
| eRF1 | Class I | Recognizes all three stop codons (UAA, UAG, UGA); contains GGQ motif for hydrolysis |
| eRF3 | Class II (GTPase) | Stimulates eRF1 activity; GTP hydrolysis accelerates peptide release |

eRF1 achieves recognition of all three stop codons through a more versatile decoding pocket than either individual bacterial RF, using distinct structural elements (notably the NIKS and YxCxxxF motifs) to accommodate the different stop codon sequences.

### The GGQ Motif and Hydrolysis Mechanism

The catalytic core of termination is remarkably conserved across all release factors, prokaryotic and eukaryotic alike:

- The universally conserved **GGQ (Gly-Gly-Gln) motif** inserts into the peptidyl transferase center, positioning a water molecule for nucleophilic attack on the ester bond linking the polypeptide to the P-site tRNA
- This is fundamentally a **hydrolysis reaction** rather than a transfer reaction (unlike the peptidyl transfer step of elongation, which uses an amine nucleophile rather than water)

$$\text{Peptidyl-tRNA} + \text{H}_2\text{O} \xrightarrow{\text{Release Factor GGQ motif}} \text{Free polypeptide} + \text{Deacylated tRNA}$$

**[Inference]** The mechanistic parallel between peptide bond formation (aminolysis, using an amine nucleophile) and termination (hydrolysis, using a water nucleophile) at the same catalytic center is well established structurally, though the complete set of factors that precisely position and activate the water molecule for the hydrolysis step, as opposed to excluding it during normal elongation, is not fully resolved for all ribosome states.

### Ribosome Recycling: Prokaryotic Pathway

After polypeptide release, the **post-termination complex** — consisting of the 70S ribosome, mRNA, and a deacylated tRNA in the P site — must be disassembled before a new round of initiation can occur.

1. **Ribosome Recycling Factor (RRF)** binds the empty A site, mimicking a tRNA shape (similar to release factors)
2. **EF-G**, in its GTP-bound form, cooperates with RRF to catalyze splitting of the 70S ribosome into 30S and 50S subunits
3. **IF3** displaces the deacylated tRNA from the 30S subunit and prevents premature 30S-50S reassociation, effectively recycling the small subunit back into the initiation pathway
4. mRNA is released, and the free 30S and 50S subunits become available for a new round of initiation

```mermaid
flowchart LR
    A[Post-termination 70S complex] --> B[RRF binds A site]
    B --> C[EF-G-GTP cooperates<br/>with RRF]
    C --> D[70S split into<br/>30S + 50S subunits]
    D --> E[IF3 displaces tRNA,<br/>blocks reassociation]
    E --> F[mRNA released]
    F --> G[Free subunits available<br/>for new initiation]
```

### Ribosome Recycling: Eukaryotic Pathway

Eukaryotes lack a direct RRF homolog and instead use a distinct set of factors for recycling:

- **ABCE1** (an ATP-binding cassette family ATPase) is the functional, though structurally distinct, eukaryotic counterpart to bacterial RRF/EF-G-mediated splitting; it uses ATP hydrolysis rather than GTP hydrolysis to drive subunit dissociation
- Following subunit splitting, **eIF3, eIF1, and eIF1A** assist in removing the remaining deacylated tRNA and mRNA fragment from the 40S subunit, again linking recycling directly back into the initiation factor pool
- The recycled 40S subunit can, in some cases, remain associated with initiation factors and re-engage in scanning on the same mRNA (relevant to reinitiation after upstream ORF translation, e.g., in the ATF4 stress-response pathway) or dissociate fully for use on a different transcript

### Comparison Table: Termination and Recycling Machinery

| Feature | Prokaryotic | Eukaryotic |
| --- | --- | --- |
| Stop codon recognition | RF1 (UAA/UAG), RF2 (UAA/UGA) | eRF1 (all three stop codons) |
| Class II GTPase | RF3 | eRF3 |
| Subunit splitting factor | RRF + EF-G (GTP) | ABCE1 (ATP) |
| Small subunit recycling | IF3 | eIF3/eIF1/eIF1A |

### Readthrough and Premature Termination

- **Stop codon readthrough**: Under certain conditions (near-cognate tRNA competition, specific mRNA context, or engineered pseudouridylation of the stop codon), a near-cognate tRNA can occasionally outcompete the release factor, inserting an amino acid and continuing translation into the 3' UTR — exploited in some viral genomes (e.g., certain retroviruses) to produce extended fusion proteins, and of interest therapeutically for treating nonsense mutations in genetic disease
- **Premature termination codons (PTCs)**: Nonsense mutations that introduce a stop codon prematurely within the coding sequence; recognized by cellular surveillance as aberrant if positioned upstream of an exon-exon junction complex (EJC), triggering **nonsense-mediated decay (NMD)** of the transcript rather than production of a truncated, potentially harmful protein

### No-Go and Non-Stop Decay: Related Quality Control Pathways

Distinct from normal stop-codon-triggered termination, ribosomes can stall on aberrant mRNAs lacking proper stop codons or containing strong stalling sequences:

- **No-Go Decay (NGD)**: Triggered by ribosome stalling within the coding sequence (e.g., due to strong secondary structure or damaged mRNA); endonucleolytic cleavage near the stall site recruits decay machinery
- **Non-Stop Decay (NSD)**: Triggered when a ribosome translates into the poly(A) tail due to a missing stop codon, activating factors (e.g., Ski7/Pelota-Hbs1 homologs) that recruit the exosome for mRNA degradation and rescue the stalled ribosome

**[Unverified]** The degree of mechanistic overlap between NGD/NSD rescue factors (Pelota, Hbs1, ABCE1) and canonical termination factors is an active area of structural biology research, and the complete pathway details may differ somewhat between species and specific stalling contexts.

### Related Topics

- Nonsense-mediated decay (NMD) and exon junction complex surveillance
- Ribosome quality control (RQC) pathway and CAT-tailing
- Stop codon readthrough as a therapeutic strategy for nonsense mutations
- Elongation cycle mechanics and the peptidyl transferase center
- Translation initiation and the initiation factor recycling pool
- Pseudouridine-mediated stop codon recoding (epitranscriptomics)
- Viral exploitation of readthrough for polyprotein extension