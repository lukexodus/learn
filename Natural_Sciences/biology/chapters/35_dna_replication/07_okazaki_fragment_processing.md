## Okazaki Fragment Processing

### Overview

Okazaki fragment processing (maturation) is the set of enzymatic steps that convert the discontinuous, RNA-primed fragments of the lagging strand into a single continuous, entirely DNA phosphodiester backbone. This involves primer removal, gap filling, flap resolution, and ligation, and it must be coordinated with ongoing replication fork progression.

### Why Processing Is Necessary

**Key Points**

- Each Okazaki fragment begins with an RNA primer (~5–10 nucleotides in bacteria, ~10 nucleotides in eukaryotes) synthesized by primase, later extended with DNA.
- RNA is chemically less stable than DNA (the 2'-OH group makes RNA more prone to hydrolysis) and must not remain in the final genome.
- Each fragment is synthesized independently, leaving nicks (nascent, unsealed) between adjacent fragments after primer removal and gap filling.
- Without processing, the lagging strand would consist of disconnected fragments interspersed with RNA, which is nonfunctional as a stable genetic molecule.

### Bacterial Okazaki Fragment Processing

**Key Enzymes**

- **DNA Polymerase III**: synthesizes the DNA portion of each Okazaki fragment, extending from the RNA primer.
- **DNA Polymerase I**: possesses three enzymatic activities relevant here — 5'→3' polymerase activity, 5'→3' exonuclease activity, and 3'→5' proofreading exonuclease activity.
- **DNA Ligase**: seals the final phosphodiester bond between adjacent fragments.

**Mechanism (Step-by-Step)**

1. Pol III extends each Okazaki fragment from its RNA primer until it reaches the 5' end of the previously synthesized fragment (which begins with RNA).
2. Pol I binds at the RNA-DNA junction and uses its 5'→3' exonuclease activity to remove RNA primer nucleotides one at a time.
3. Simultaneously, Pol I uses its 5'→3' polymerase activity to fill in the resulting gap with DNA nucleotides, a process called **nick translation** (the nick moves forward as RNA is removed and DNA is added).
4. Once all RNA has been replaced with DNA, a nick remains: a break in the phosphodiester backbone with a free 3'-OH (upstream fragment) and 5'-phosphate (downstream fragment), but no covalent bond between them.
5. DNA Ligase (NAD⁺-dependent in bacteria) catalyzes formation of the phosphodiester bond, sealing the nick and producing a continuous strand.

### Eukaryotic Okazaki Fragment Processing

**Key Enzymes**

- **DNA Polymerase α–primase complex**: synthesizes the RNA primer and a short initial DNA stretch (RNA-DNA primer).
- **DNA Polymerase δ**: takes over from Pol α (via polymerase switching, facilitated by PCNA and RFC) and extends the fragment, displacing the downstream RNA-DNA primer as a 5' flap.
- **FEN1 (Flap Endonuclease 1)**: cleaves displaced single-stranded flaps.
- **RNase H2**: removes most of the RNA primer prior to flap formation/cleavage.
- **DNA Ligase I**: seals the final nick.
- **PCNA (Proliferating Cell Nuclear Antigen)**: sliding clamp that tethers Pol δ, FEN1, and Ligase I to the DNA, increasing processivity and coordinating handoffs.

**Mechanism (Step-by-Step)**

1. Pol α–primase synthesizes an RNA primer followed by a short DNA segment on the lagging-strand template.
2. PCNA is loaded by the clamp loader RFC (Replication Factor C), and Pol δ replaces Pol α at the primer terminus (polymerase switching).
3. Pol δ extends the fragment with strand-displacement activity, pushing the 5' end of the previous fragment's RNA-DNA primer into a single-stranded flap.
4. RNase H2 cleaves within the RNA portion of the primer, and FEN1 removes the remaining flap (including any displaced DNA) by cleaving it near the base, generating a ligatable nick.
5. Repeated cycles of limited strand displacement and flap cleavage (sometimes called "flap processing" or iterative nick translation) ensure complete RNA removal.
6. DNA Ligase I, recruited via PCNA, seals the nick, joining the 3'-OH of the downstream fragment to the 5'-phosphate of the upstream fragment.

### Comparative Summary

| Feature | Bacteria | Eukaryotes |
| --- | --- | --- |
| Primer synthesis | DnaG primase | Pol α–primase complex |
| Extension polymerase | Pol III | Pol δ |
| Primer removal mechanism | Pol I 5'→3' exonuclease (nick translation) | RNase H2 + FEN1 (flap cleavage) |
| Processivity factor | β clamp | PCNA |
| Final sealing enzyme | DNA Ligase (NAD⁺-dependent) | DNA Ligase I (ATP-dependent) |
| Fragment length | ~1,000–2,000 nt | ~100–200 nt |

### Flap Processing Detail

**Key Points**

- Strand displacement by Pol δ creates a single-stranded 5' flap containing the old primer (RNA + some DNA).
- Short flaps are cleaved efficiently by FEN1 at their base, restoring a nick.
- If flaps grow too long (due to excessive strand displacement), they can be bound by RPA and require the helicase/nuclease **Dna2** to trim them to a length FEN1 can process — a backup pathway ensuring flaps of variable length are still resolved.
- Failure to properly process flaps can lead to duplications or genomic instability, linking this pathway to broader genome stability mechanisms.

### Process Flow Diagram

```mermaid
flowchart TD
    A[RNA primer + Okazaki fragment synthesized] --> B[Next fragment synthesis begins downstream]
    B --> C[Polymerase reaches 5' end of previous fragment]
    C --> D[Strand displacement creates flap / nick translation begins]
    D --> E{Flap length}
    E -->|Short flap| F[FEN1 cleaves flap directly]
    E -->|Long flap| G[Dna2 trims flap, then FEN1 cleaves]
    F --> H[Ligatable nick remains]
    G --> H
    H --> I[DNA Ligase seals nick]
    I --> J[Continuous DNA strand]
```

### Example

Consider a lagging strand region with two adjacent Okazaki fragments, Fragment A (upstream, already primed and extended) and Fragment B (downstream, currently being synthesized):

1. Pol δ extends Fragment B and reaches the RNA primer at the 5' end of Fragment A.
2. Continued synthesis displaces this primer as a flap.
3. RNase H2 and FEN1 remove the flap, leaving a nick between Fragment B's 3'-OH and Fragment A's first DNA nucleotide's 5'-phosphate.
4. DNA Ligase I seals this nick, fusing Fragment A and Fragment B into one continuous strand.
5. This process repeats at each fragment junction along the entire lagging strand.

### Conclusion

Okazaki fragment processing ensures that the discontinuously synthesized lagging strand is converted into a seamless, all-DNA duplex. Though the specific enzymes differ between bacteria (Pol I-mediated nick translation) and eukaryotes (Pol δ strand displacement with RNase H2/FEN1 flap cleavage), both systems achieve the same outcome: complete removal of RNA primers, gap filling, and ligation into a continuous backbone.

**Related Topics**

- Leading and Lagging Strand Synthesis
- DNA Ligase Mechanism and Cofactor Requirements (NAD⁺ vs. ATP)
- PCNA and the Sliding Clamp/Clamp Loader System (RFC)
- Dna2 Nuclease-Helicase in Long-Flap Processing
- Replication-Coupled Nucleosome Assembly
- Genomic Instability from Defective Flap Processing (e.g., FEN1 mutations and cancer)