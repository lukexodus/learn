## Helicase, Primase, and Single-Strand Binding Proteins

### Overview

DNA replication initiation and fork progression depend on a coordinated set of proteins that unwind the double helix, stabilize the resulting single strands, and lay down short RNA primers to license DNA polymerase activity. Helicase, primase, and single-strand binding (SSB) proteins act together at the replication fork to convert double-stranded DNA (dsDNA) into a template accessible for synthesis.

### Helicase

**Function**

Helicase is a motor enzyme that unwinds the parental DNA duplex ahead of the replication fork by breaking the hydrogen bonds between complementary base pairs. It translocates along one strand of the DNA using energy derived from ATP hydrolysis.

**Key Points**

- In bacteria (e.g., *E. coli*), the primary replicative helicase is DnaB, a hexameric ring-shaped protein.
- DnaB is loaded onto the lagging-strand template at the origin (oriC) with the help of the loader protein DnaC.
- Eukaryotic replicative helicase activity is provided by the CMG complex (Cdc45–MCM2-7–GINS), with MCM2-7 forming the core hexameric motor.
- Helicases are directional: DnaB translocates 5'→3' on its bound strand, while the eukaryotic MCM complex also tracks 3'→5' relative to the leading-strand template, encircling it.
- Unwinding generates positive supercoiling ahead of the fork, which is relieved by topoisomerases (e.g., DNA gyrase in bacteria).
- ATP hydrolysis drives conformational changes in the hexameric ring that pull DNA through the central channel, physically separating the two strands.

**Mechanism (Step-by-Step)**

1. Helicase is loaded at the origin as a pre-replication complex assembles.
2. The ring-shaped hexamer encircles one strand of DNA (the strand it will track along).
3. ATP binding and hydrolysis cycle through the subunits, producing a translocation motion.
4. As helicase moves forward, it acts as a wedge, sterically excluding the complementary strand and breaking base-pairing hydrogen bonds.
5. Two replication forks move bidirectionally away from the origin, each driven by its own helicase.

### Primase

**Function**

DNA polymerases cannot initiate synthesis de novo; they require a free 3'-OH group to extend. Primase is an RNA polymerase that synthesizes short RNA primers (typically 5–10 nucleotides in bacteria, ~10 nucleotides in eukaryotes) complementary to the template strand, providing this starting point.

**Key Points**

- In *E. coli*, primase is the protein DnaG.
- Primase transiently associates with helicase to form a functional unit sometimes called the **primosome**.
- Primase does not require a pre-existing primer itself (unlike DNA polymerase), since RNA polymerase-type enzymes can initiate synthesis on a bare template.
- On the leading strand, primase acts once per replication fork (a single priming event).
- On the lagging strand, primase acts repeatedly, synthesizing a new RNA primer for each Okazaki fragment.
- In eukaryotes, primase exists as a complex with DNA polymerase α (the Pol α–primase complex), which synthesizes the RNA primer and then extends it briefly with DNA before handoff to Pol δ or Pol ε.

**Mechanism (Step-by-Step)**

1. Primase binds transiently to single-stranded template exposed by helicase.
2. It synthesizes a short RNA primer in the 5'→3' direction, base-pairing with the template.
3. The RNA primer's free 3'-OH end serves as the substrate for DNA polymerase to begin extending with deoxyribonucleotides.
4. On the lagging strand, this process repeats at intervals as the fork progresses, initiating each new Okazaki fragment.
5. RNA primers are later removed and replaced with DNA (via RNase H and/or DNA Pol I in bacteria, or FEN1 and Pol δ in eukaryotes), followed by ligation.

### Single-Strand Binding Proteins (SSB)

**Function**

Once helicase separates the two DNA strands, the exposed single-stranded regions are thermodynamically unstable and prone to re-annealing, forming secondary structures (hairpins), or being degraded by nucleases. SSB proteins coat this single-stranded DNA (ssDNA) to prevent these problems.

**Key Points**

- In *E. coli*, SSB protein functions as a homotetramer that binds ssDNA cooperatively.
- In eukaryotes, the analogous protein is Replication Protein A (RPA), a heterotrimeric complex.
- SSB/RPA binding is sequence-nonspecific but structurally selective for single-stranded (not double-stranded) DNA.
- Binding is cooperative: once one SSB tetramer binds, additional SSB molecules bind more readily to adjacent ssDNA.
- SSB proteins protect ssDNA without fully covering the bases needed for template reading by polymerase and primase; they are displaced or repositioned as synthesis proceeds.
- SSB also plays a role in coordinating downstream repair and recombination pathways by recruiting or interacting with other proteins (RPA in eukaryotes interacts extensively with checkpoint and repair machinery).

**Mechanism (Step-by-Step)**

1. As helicase unwinds the duplex, ssDNA is transiently exposed on both template strands.
2. SSB tetramers (or RPA complexes) bind rapidly and cooperatively along this ssDNA.
3. Bound SSB prevents intrastrand base pairing (hairpins) and protects against nuclease attack.
4. SSB is displaced locally as primase and DNA polymerase engage the template to synthesize primers and new DNA strands.
5. SSB is recycled and rebinds newly exposed ssDNA as the fork continues to progress.

### Coordination at the Replication Fork

```mermaid
flowchart LR
    A[Origin of Replication] --> B[Helicase unwinds dsDNA]
    B --> C[SSB proteins coat exposed ssDNA]
    C --> D[Primase synthesizes RNA primer]
    D --> E[DNA Polymerase extends primer]
    E --> F[Leading strand: continuous synthesis]
    E --> G[Lagging strand: Okazaki fragments]
    G --> H[Primer removal and ligation]
```

**Key Points**

- Helicase, primase, and SSB function as a coordinated unit often referred to as the **primosome** (in bacterial systems, this term specifically denotes the helicase-primase complex plus accessory loading factors).
- The lagging strand is synthesized discontinuously because DNA polymerase can only extend in the 5'→3' direction, while the exposed template runs antiparallel to fork movement; primase must re-initiate synthesis repeatedly to accommodate this.
- Physical and functional coupling between helicase and primase ensures that RNA primers are laid down just ahead of the polymerase, minimizing exposure of unprotected ssDNA.

### Example

Consider a single replication fork moving through 2,000 base pairs of DNA:

- Helicase unwinds the duplex, generating two ssDNA templates.
- SSB proteins immediately coat both templates to prevent re-annealing.
- On the leading strand, primase lays down one RNA primer near the origin; DNA polymerase then synthesizes continuously toward the fork.
- On the lagging strand, primase synthesizes a new primer roughly every 1,000–2,000 nucleotides (in bacteria) or every 100–200 nucleotides (in eukaryotes), initiating each Okazaki fragment.
- As the fork advances, SSB proteins are continuously displaced and rebound to newly exposed ssDNA.

### Conclusion

Helicase, primase, and SSB proteins form an integrated system that converts double-stranded DNA into a replication-competent template. Helicase provides the mechanical force to separate strands, SSB stabilizes the resulting ssDNA, and primase supplies the RNA primers required for DNA polymerase to begin synthesis. Their coordinated activity at the replication fork underlies both leading- and lagging-strand synthesis.

**Related Topics**

- DNA Polymerase III Holoenzyme and Processivity (Sliding Clamp/Clamp Loader)
- Okazaki Fragment Maturation (RNase H, FEN1, DNA Ligase)
- Origin Recognition and Pre-Replication Complex Assembly (ORC, Cdc6, Cdt1, MCM Loading)
- Topoisomerases and Supercoiling Resolution During Replication
- Replication Fork Stalling and the DNA Damage Response
- Telomere Replication and the End-Replication Problem