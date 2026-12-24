## Mismatch Repair

### Overview

Mismatch repair (MMR) is a post-replicative surveillance pathway that identifies and corrects base-base mismatches and small insertion/deletion loops that escape DNA polymerase proofreading during replication. MMR provides an additional layer of fidelity beyond nucleotide selection and exonucleolytic proofreading, and its integrity is critical for genome stability, with defects strongly linked to hereditary and sporadic cancers.

### Substrates for Mismatch Repair

**Key Points**

- **Base-base mismatches**: incorrectly paired nucleotides (e.g., G-T, A-C) that result from replication errors escaping polymerase proofreading.
- **Insertion/deletion loops (IDLs)**: small loops formed when the nascent strand and template strand become misaligned, typically at repetitive sequences, producing an unpaired bulge of one or a few nucleotides.
- MMR does not typically address larger structural lesions or bulky adducts, which are handled by nucleotide excision repair, nor does it address the small, non-distorting base lesions handled by base excision repair; its primary substrates are the byproducts of imperfect replication fidelity.

### Bacterial Mismatch Repair (E. coli Methyl-Directed MMR)

**Function**

In *E. coli*, MMR relies on a well-characterized set of proteins — MutS, MutL, and MutH — along with a strand-discrimination mechanism based on DNA methylation.

**Key Points**

- **MutS** recognizes and binds mismatches or small IDLs on newly replicated DNA.
- **MutL** is recruited to the MutS-DNA complex, acting as a molecular coordinator that links mismatch recognition to downstream excision.
- **MutH** is an endonuclease that nicks the unmethylated (newly synthesized) strand at a nearby hemimethylated GATC sequence; strand discrimination is possible because the parental strand is methylated by Dam methyltransferase at GATC sites shortly after replication, while the new strand remains transiently unmethylated.
- Following the MutH-generated nick, an exonuclease (the specific exonuclease used depends on the direction of excision relative to the mismatch) degrades the newly synthesized strand from the nick toward and past the mismatch.
- **DNA polymerase III** resynthesizes the excised region using the correct (parental, methylated) strand as template.
- **DNA ligase** seals the remaining nick, completing repair.

**Mechanism (Step-by-Step)**

1. MutS detects and binds a mismatch or small IDL on newly replicated DNA.
2. MutL is recruited, bridging MutS to MutH.
3. MutH is activated and nicks the unmethylated (nascent) strand at a nearby hemimethylated GATC site.
4. An exonuclease degrades the nascent strand from the nick through the mismatch.
5. DNA Pol III resynthesizes the degraded region using the correct parental strand as template.
6. DNA ligase seals the final nick, restoring an intact, correctly paired duplex.

### Eukaryotic Mismatch Repair

**Key Points**

- Eukaryotic MMR uses homologs of the bacterial MutS and MutL proteins, functioning as heterodimeric complexes rather than the homodimeric/monomeric bacterial forms:
  - **MutSα** (MSH2-MSH6 heterodimer): primarily recognizes single base-base mismatches and very small IDLs (1–2 nucleotides).
  - **MutSβ** (MSH2-MSH3 heterodimer): primarily recognizes larger IDLs.
  - **MutLα** (MLH1-PMS2 heterodimer): the principal MutL homolog complex, possessing latent endonuclease activity important for strand incision.
- Eukaryotes lack a direct MutH homolog and a Dam-methylation-based strand discrimination system; instead, strand discrimination is thought to rely on features of the newly synthesized strand associated with ongoing replication, such as pre-existing nicks in the lagging strand (e.g., at Okazaki fragment junctions) or interactions with PCNA, which retains directional/orientation information about the newly synthesized strand.
- PCNA plays a coordinating role in eukaryotic MMR, helping direct MutLα's endonuclease activity to nick the correct (newly synthesized) strand.
- Following strand nicking, exonuclease 1 (EXO1) and associated factors degrade the nascent strand through the mismatch, and DNA polymerase δ (with PCNA) resynthesizes the gap, followed by ligation.

### Mismatch Repair Pathway Diagram

```mermaid
flowchart TD
    A[Mismatch or small IDL escapes proofreading] --> B{Organism}
    B -->|Bacteria| C[MutS binds mismatch]
    C --> D[MutL recruited, bridges to MutH]
    D --> E[MutH nicks unmethylated nascent strand at GATC]
    E --> F[Exonuclease degrades nascent strand through mismatch]
    F --> G[Pol III resynthesizes using parental strand template]
    G --> H[Ligase seals nick]
    B -->|Eukaryote| I[MutSalpha or MutSbeta binds mismatch/IDL]
    I --> J[MutLalpha recruited]
    J --> K[PCNA-directed nicking of nascent strand]
    K --> L[EXO1 degrades nascent strand through mismatch]
    L --> M[Pol delta with PCNA resynthesizes gap]
    M --> N[Ligase seals nick]
```

### Comparative Summary

| Feature | Bacteria (E. coli) | Eukaryotes |
| --- | --- | --- |
| Mismatch recognition | MutS | MutSα (MSH2-MSH6) or MutSβ (MSH2-MSH3) |
| Coordinator protein | MutL | MutLα (MLH1-PMS2) |
| Strand-nicking mechanism | MutH at hemimethylated GATC | MutLα endonuclease, PCNA-directed |
| Strand discrimination basis | Dam methylation (parental strand methylated) | Nascent-strand features (nicks, PCNA orientation) |
| Excision exonuclease | Direction-dependent exonuclease | EXO1 |
| Resynthesis polymerase | Pol III | Pol δ (with PCNA) |

### Contribution to Overall Replication Fidelity

**Key Points**

- MMR operates as the third major layer of replication fidelity, following nucleotide selection at the polymerase active site and 3'→5' exonucleolytic proofreading.
- MMR is estimated to improve overall replication fidelity by an additional 100- to 1,000-fold beyond proofreading alone, contributing to the very low overall mutation rates characteristic of most organisms.
- Beyond correcting replication errors, MMR proteins also participate in other cellular processes, including certain aspects of homologous recombination fidelity (suppressing recombination between divergent sequences) and triggering apoptotic or checkpoint responses to some types of DNA damage.

### Clinical Relevance: Lynch Syndrome and Microsatellite Instability

**Key Points**

- Germline mutations in MMR genes (most commonly MLH1, MSH2, and less frequently MSH6 or PMS2) cause **Lynch syndrome** (hereditary nonpolyposis colorectal cancer), a hereditary condition conferring substantially increased risk of colorectal, endometrial, and several other cancers.
- Because IDLs at repetitive microsatellite sequences are a natural MMR substrate, MMR-deficient tumors frequently exhibit **microsatellite instability (MSI)** — a pattern of altered repeat lengths at microsatellite loci, used clinically as a diagnostic marker for MMR deficiency.
- MMR-deficient/MSI-high tumors often respond favorably to immune checkpoint inhibitor therapy, reflecting the high mutational burden and resulting neoantigen load generated by defective mismatch correction, an area of significant clinical relevance in modern oncology.

### Example

Consider a replication event in a human cell where DNA polymerase δ misincorporates a G opposite a template T, creating a G-T mismatch that escapes proofreading:

1. MutSα (MSH2-MSH6) recognizes and binds this G-T mismatch shortly after replication.
2. MutLα (MLH1-PMS2) is recruited to the MutSα-DNA complex.
3. With PCNA marking strand orientation, MutLα's endonuclease activity nicks the newly synthesized strand (the one carrying the erroneous G) at an appropriate site.
4. EXO1 degrades the nascent strand from this nick through and past the mismatch, removing the incorrect G.
5. Pol δ, using the correct template (parental T-containing) strand, resynthesizes the excised region, correctly inserting an A opposite the template T.
6. DNA ligase seals the remaining nick, restoring the correct A-T base pair.

### Conclusion

Mismatch repair provides essential post-replicative correction of base mismatches and small insertion/deletion loops that escape polymerase proofreading, substantially enhancing overall replication fidelity. While bacterial and eukaryotic systems differ in their specific strand-discrimination mechanisms — methylation-based in bacteria versus nascent-strand feature-based in eukaryotes — both rely on homologous MutS/MutL-family proteins to recognize, excise, and correct replication errors. Defects in this pathway, particularly in humans, are strongly linked to hereditary cancer predisposition and microsatellite instability.

**Related Topics**

- Proofreading and Fidelity in DNA Replication
- Lynch Syndrome and Hereditary Cancer Predisposition
- Microsatellite Instability as a Clinical Biomarker
- Immune Checkpoint Inhibitor Therapy in MMR-Deficient Tumors
- Base Excision Repair and Nucleotide Excision Repair Comparison
- PCNA's Multiple Roles in Replication and Repair