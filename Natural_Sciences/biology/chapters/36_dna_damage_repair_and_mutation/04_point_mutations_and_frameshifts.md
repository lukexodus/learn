## Point Mutations and Frameshifts

### Overview

Point mutations and frameshift mutations represent two mechanistically distinct classes of sequence-level DNA change with markedly different consequences for gene function. Point mutations alter single nucleotides without changing overall sequence length, while frameshift mutations involve insertions or deletions that disrupt the triplet reading frame of a coding sequence, typically producing much more extensive downstream effects.

### Point Mutations

**Definition and Mechanism**

A point mutation is a change involving a single nucleotide base pair, most commonly a substitution of one base for another.

**Key Points**

- **Transitions**: substitution between two purines (A↔G) or two pyrimidines (C↔T); generally more common than transversions due to the underlying biochemistry of base mispairing (e.g., tautomeric shifts).
- **Transversions**: substitution between a purine and a pyrimidine (e.g., A↔C, A↔T, G↔C, G↔T).
- Point mutations do not alter the total length of the DNA sequence, distinguishing them fundamentally from indel-based frameshifts.
- Single-nucleotide insertions or deletions are sometimes loosely grouped under "point mutation" in casual usage, but are mechanistically and functionally distinct (see Frameshift Mutations below), since even a single-nucleotide indel shifts the reading frame within coding sequence.

### Functional Categories of Point Mutations (Substitutions)

**Key Points**

- **Silent (synonymous) mutation**: due to codon degeneracy, the substitution does not change the encoded amino acid; generally has minimal effect on the protein, though it can occasionally influence splicing or mRNA stability.
- **Missense mutation**: changes the codon to specify a different amino acid; functional impact ranges from negligible (conservative substitution) to severe (non-conservative substitution altering protein folding or activity).
- **Nonsense mutation**: converts a sense codon into a premature stop codon, truncating translation; effects depend on the position of truncation and often trigger nonsense-mediated mRNA decay.

### Frameshift Mutations

**Definition and Mechanism**

A frameshift mutation results from the insertion or deletion of a number of nucleotides that is not a multiple of three within a coding sequence, shifting the triplet reading frame for all codons downstream of the mutation site.

**Key Points**

- Because the ribosome reads mRNA in fixed, non-overlapping triplets (codons), any indel not divisible by three alters every codon from the mutation site onward.
- This typically produces a completely different amino acid sequence downstream of the mutation and frequently introduces a premature stop codon shortly thereafter, due to the altered frame having different stop codon distribution.
- The resulting protein is usually non-functional or severely truncated, making frameshift mutations generally more disruptive than most point substitutions.
- Common mechanistic origins include replication slippage (particularly at repetitive sequence tracts, such as homopolymer runs or short tandem repeats), errors during non-homologous end joining repair of double-strand breaks, and intercalating agent-induced indels.
- **In-frame indels** — insertions or deletions in multiples of three nucleotides — are a related but distinct category: they add or remove whole amino acids without shifting the downstream reading frame, generally producing a less disruptive (though still potentially significant) change.

### Point Mutation vs. Frameshift Comparison Diagram

```mermaid
flowchart TD
    A[DNA sequence alteration] --> B{Type of change}
    B -->|Substitution, no length change| C[Point mutation]
    C --> C1[Silent: same amino acid]
    C --> C2[Missense: different amino acid]
    C --> C3[Nonsense: premature stop]
    B -->|Indel, length changes| D{Length divisible by 3?}
    D -->|Yes| E[In-frame indel]
    E --> E1[Amino acid(s) added/removed, frame preserved]
    D -->|No| F[Frameshift mutation]
    F --> F1[All downstream codons altered]
    F1 --> F2[Often premature stop codon]
    F1 --> F3[Typically nonfunctional protein]
```

### Comparative Summary

| Feature | Point Mutation (Substitution) | Frameshift Mutation |
| --- | --- | --- |
| Sequence length change | None | Yes (insertion or deletion) |
| Reading frame | Unaffected | Shifted downstream of mutation |
| Scope of protein effect | Typically localized (one codon) | Extensive (all downstream codons) |
| Common causes | Tautomeric mispairing, deamination, mutagen-induced base changes | Replication slippage, NHEJ errors, intercalating agents |
| Typical severity | Variable (silent to severe) | Usually severe/nonfunctional |
| Subtypes | Silent, missense, nonsense | Frameshift (non-multiple of 3), in-frame indel (multiple of 3) |

### Worked Example

Consider the coding sequence: ATG-CAT-CGA-TGA (Met-His-Arg-Stop)

**Point mutation (missense)**: substituting the second position of codon 2 (CAT→CGT) changes His→Arg. Only one amino acid is affected; the rest of the protein sequence is unchanged.

**Point mutation (nonsense)**: substituting CGA→TGA introduces a premature stop codon at position 3, truncating the protein immediately after His.

**Frameshift (single-nucleotide deletion)**: deleting the first nucleotide of CAT shifts the frame for all subsequent codons: ATG-ATC-GAT-GA(+next nucleotides), producing an entirely different amino acid sequence from that point forward, with the original stop codon (TGA) no longer in frame and a new stop codon location determined by chance within the shifted frame.

**In-frame deletion**: deleting all three nucleotides of the CAT codon removes His entirely, giving ATG-CGA-TGA (Met-Arg-Stop) — the reading frame for all remaining codons is preserved.

### Detection and Clinical Relevance

**Key Points**

- Point mutations and frameshift mutations are both routinely identified via DNA sequencing; frameshifts are typically flagged in bioinformatic analysis by their effect on the predicted reading frame rather than by the raw sequence change alone.
- Frameshift mutations are frequently associated with severe genetic disorders when they occur early in a coding sequence, since the resulting protein is often completely nonfunctional (e.g., certain frameshift mutations in the CFTR gene associated with cystic fibrosis, or in BRCA1/BRCA2 associated with hereditary cancer risk).
- Missense and nonsense point mutations vary considerably in clinical severity depending on which residue or exon is affected and the specific amino acid substitution involved.
- [Inference] In general, frameshift and nonsense mutations occurring near the beginning of a coding sequence tend to have more severe functional consequences than those occurring very close to the natural stop codon, though this is not an absolute rule and depends on the specific protein and domain structure involved.

### Conclusion

Point mutations and frameshift mutations differ fundamentally in mechanism and consequence: point mutations substitute single bases without altering sequence length, producing effects ranging from silent to severely disruptive depending on codon context, while frameshift mutations from non-triplet indels disrupt the entire downstream reading frame, typically producing extensively altered or nonfunctional proteins. Both arise from distinct but overlapping sets of mechanisms, including replication errors, repair inaccuracies, and mutagen exposure.

**Related Topics**

- Codon Degeneracy and the Genetic Code
- Nonsense-Mediated mRNA Decay
- Replication Slippage at Repetitive Sequences
- Non-Homologous End Joining and Indel Formation
- Genetic Disorders Caused by Frameshift Mutations (CFTR, BRCA1/2)
- Mutagens and Carcinogens