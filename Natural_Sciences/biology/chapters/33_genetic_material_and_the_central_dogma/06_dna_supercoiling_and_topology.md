## DNA Supercoiling and Topology


### Overview

DNA topology describes the three-dimensional geometric and topological properties of DNA molecules — particularly closed-circular or constrained linear DNA — that persist independently of sequence and cannot be altered without breaking a strand. **Supercoiling** is the primary topological state of interest in vivo: the over- or under-winding of the double helix relative to its relaxed (B-form) state, which compacts DNA and mechanically influences replication, transcription, and recombination.

**Key Points**

- Topology is defined by properties invariant under continuous deformation without strand breakage
- The linking number ($Lk$) is the fundamental topological invariant of closed-circular or constrained DNA
- Supercoiling is partitioned between twist ($Tw$) and writhe ($Wr$)
- Topoisomerases are the enzymes that alter DNA topology by transiently breaking and rejoining strands
- Negative supercoiling predominates in bacterial chromosomes and is actively maintained

---

### Fundamental Topological Parameters

#### The Linking Number ($Lk$)

For a closed-circular double-stranded DNA molecule (or a linear molecule with fixed/constrained ends, e.g., anchored to a protein scaffold or nuclear matrix), the **linking number** is the number of times one strand crosses the other in a planar projection — equivalently, the number of times the two single strands are topologically interlinked.

- $Lk$ is an **integer** and is **topologically invariant**: it cannot change without breaking at least one phosphodiester backbone.
- $Lk_0$ denotes the linking number of the relaxed, unconstrained molecule, calculated as:

$$Lk_0 = \frac{N}{h}$$

where $N$ is the number of base pairs and $h$ is the helical repeat (≈10.5 bp/turn for B-DNA in solution).

#### Twist ($Tw$) and Writhe ($Wr$)

The linking number decomposes into two geometric (non-topological, freely interconverting) components:

$$Lk = Tw + Wr$$

- **Twist ($Tw$)**: The local winding of the two strands around the helical axis — i.e., the helical duplex turns themselves.
- **Writhe ($Wr$)**: The coiling of the helical axis in three-dimensional space (the molecule's superhelical path) — visualized as the DNA axis itself looping or crossing over itself.

Because $Tw$ and $Wr$ can interconvert while $Lk$ stays fixed, a change in supercoiling (writhe) can be locally absorbed by, or converted from, changes in helical twist — this interconversion underlies phenomena such as localized DNA unwinding during transcription initiation.

#### Specific Linking Difference ($\sigma$)

The degree of supercoiling is normalized as the **superhelical density**:

$$\sigma = \frac{\Delta Lk}{Lk_0} = \frac{Lk - Lk_0}{Lk_0}$$

- $\sigma < 0$: **negatively supercoiled** (underwound relative to relaxed state) — the physiological state of most bacterial and much eukaryotic DNA
- $\sigma > 0$: **positively supercoiled** (overwound)
- $\sigma = 0$: relaxed
- [Unverified] Typical physiological $\sigma$ in bacteria is commonly cited in the range of approximately $-0.05$ to $-0.07$, though the precise value is condition- and organism-dependent.

---

### Diagram: Twist–Writhe Partition

```mermaid
graph LR
    A["Linking Number (Lk) — topological invariant"] --> B["Twist (Tw) — local helical winding"]
    A --> C["Writhe (Wr) — axis coiling in 3D space"]
    B <--> C
    D["Lk = Tw + Wr"]
    style D fill:#f9f9f9,stroke:#333
```

---

### Positive vs. Negative Supercoiling

| Property | Negative Supercoiling ($\sigma < 0$) | Positive Supercoiling ($\sigma > 0$) |
| --- | --- | --- |
| Relation to $Lk_0$ | $Lk < Lk_0$ (underwound) | $Lk > Lk_0$ (overwound) |
| Effect on helix | Favors local strand separation / unwinding | Resists strand separation; further overwinds |
| Physiological context | Predominant state in bacterial chromosomes; facilitates replication origin melting and transcription bubble formation | Generated transiently ahead of replication forks and transcribing RNA polymerases (per the twin-supercoiled-domain model) |
| Common in vivo source | Maintained by DNA gyrase (bacteria); constrained by nucleosome wrapping (eukaryotes) | Relieved by topoisomerases (e.g., Topo I, Topo IV, gyrase) |

#### The Twin Supercoiled Domain Model

As RNA polymerase (or a replisome) translocates along DNA, it must rotate relative to the helix (or the DNA must rotate around the enzyme). If the complex's rotation is topologically constrained (e.g., by other bound proteins, large size, chromosomal attachment), rotational drag generates:

- **Positive supercoiling ahead** of the translocating complex
- **Negative supercoiling behind** it

This model, formalized by Liu and Wang (1987), explains why active transcription and replication generate local topological stress requiring topoisomerase resolution.

---

### Biological Consequences of Supercoiling

#### Effects on DNA Structure and Accessibility

- **Facilitates strand separation**: Negative supercoiling lowers the energetic cost of locally unwinding the duplex, promoting formation of open complexes at replication origins (e.g., *oriC* in *E. coli*) and transcription start sites.
- **Compaction**: Supercoiling condenses DNA, contributing substantially to fitting genomic DNA within the cell (particularly critical in bacteria lacking a nuclear envelope, and in eukaryotic chromatin organization).
- **Alternative DNA structures**: Sufficient negative supercoiling can promote formation of non-B-DNA structures such as cruciforms (at inverted repeats), Z-DNA (in alternating purine-pyrimidine tracts), and triplex DNA, since these structures locally absorb underwinding.
- **Nucleosome interaction**: In eukaryotes, wrapping of DNA around histone octamers constrains approximately one negative superhelical turn per nucleosome, linking chromatin structure directly to global DNA topology.

#### Physiological Regulation

- Bacteria actively regulate $\sigma$ in response to environmental stress (osmotic shock, temperature, growth phase, oxygen availability) via the relative activities of gyrase and Topo I, using supercoiling as a global gene-regulatory signal — a mechanism sometimes termed "supercoiling-sensitive" gene regulation.
- [Inference] Because promoter melting efficiency and certain regulatory protein–DNA interactions are sensitive to local superhelicity, global shifts in $\sigma$ can act as a coarse-grained transcriptional regulatory layer affecting many genes simultaneously, though the magnitude of this effect varies by promoter and organism.

---

### Topoisomerases: Enzymatic Control of Topology

Topoisomerases resolve topological problems by transiently cleaving one or both DNA strands, allowing controlled passage, and resealing the break — changing $Lk$ in discrete steps without net chemical alteration of the DNA.

#### Type I Topoisomerases

- Cleave **one** strand of the duplex, forming a transient covalent enzyme–DNA (5'- or 3'-phosphotyrosine) intermediate.
- Allow the intact strand to pass through the break (or allow controlled rotation), then reseal.
- Change $Lk$ in increments of **±1** per catalytic cycle.
- **ATP-independent** (with some subtype exceptions).
- Subtypes:
  - **Type IA** (e.g., bacterial Topo I, Topo III): act via a strand-passage mechanism through the break, generally relax negative supercoils only; require a single-stranded region as substrate.
  - **Type IB** (e.g., eukaryotic Topo I): act via a "controlled rotation" mechanism, relax both positive and negative supercoils.

#### Type II Topoisomerases

- Cleave **both** strands of one DNA duplex simultaneously, forming a double-strand break intermediate, and pass a second intact DNA duplex through the gap.
- Change $Lk$ in increments of **±2** per catalytic cycle.
- **ATP-dependent** (hydrolysis drives the strand-passage/resealing cycle and enzyme turnover).
- Key members:
  - **DNA gyrase** (Type IIA, bacteria-specific): uniquely capable of introducing **negative** supercoils using ATP hydrolysis, in addition to relaxing positive supercoils — essential for maintaining bacterial chromosome underwinding. Target of fluoroquinolone antibiotics (e.g., ciprofloxacin).
  - **Topo IV** (bacteria): primarily responsible for **decatenation** of interlinked daughter chromosomes following replication.
  - **Topo II (α/β)** (eukaryotes): relaxes both positive and negative supercoils and performs decatenation; essential for chromosome segregation during mitosis. Target of anticancer agents (e.g., etoposide, doxorubicin).

#### Comparison Table

| Feature | Type I | Type II |
| --- | --- | --- |
| Strand breaks | Single-strand | Double-strand |
| $\Delta Lk$ per cycle | $\pm 1$ | $\pm 2$ |
| ATP requirement | No (generally) | Yes |
| Can introduce negative supercoils de novo | No | Yes (gyrase only) |
| Can decatenate linked circles | No | Yes |
| Representative enzyme | Eukaryotic Topo I, bacterial Topo III | DNA gyrase, Topo IV, eukaryotic Topo II |

---

### Diagram: Topoisomerase Mechanisms

```mermaid
graph TD
    A["Overwound / Underwound DNA (topological stress)"] --> B{"Topoisomerase class"}
    B -->|"Type I"| C["Cleave ONE strand"]
    C --> D["Pass intact strand through break"]
    D --> E["Reseal: ΔLk = ±1"]
    B -->|"Type II (ATP-dependent)"| F["Cleave BOTH strands of duplex #1"]
    F --> G["Pass duplex #2 through the gap"]
    G --> H["Reseal: ΔLk = ±2"]
    H --> I["Also enables decatenation of linked circles"]
```

---

### Catenanes and Knots: Related Topological Problems

- **Catenanes**: Two or more circular DNA molecules topologically interlinked (like chain links), arising naturally as a replication intermediate when circular chromosomes/plasmids are duplicated. Resolved by Type II topoisomerases (Topo IV in bacteria, Topo II in eukaryotes) prior to chromosome segregation.
- **Knots**: A single circular DNA molecule with self-entanglement, which can arise from replication, recombination, or packaging errors. Also resolved by Type II topoisomerases.
- Both catenanes and knots, like supercoiling, are topological states describable using invariants from knot theory (e.g., crossing number), and their resolution is essential — unresolved catenation or knotting at cell division causes chromosome segregation failure and genome instability.

---

### Experimental Methods for Assessing Topology

- **Agarose gel electrophoresis of topoisomers**: Different $Lk$ values (topoisomers) of the same circular DNA migrate at distinct rates through agarose gels (more compact, highly supercoiled forms migrate faster than relaxed circles), allowing visualization of a topoisomer distribution/ladder.
- **Two-dimensional (2D) gel electrophoresis**: Resolves topoisomers that co-migrate in one dimension by adding an intercalating agent (e.g., chloroquine) between dimensions, shifting migration based on supercoiling.
- **Chloroquine/ethidium bromide titration**: Intercalators unwind the duplex locally, progressively converting negative supercoils to positive ones as concentration increases, useful for determining absolute $Lk$ and $\sigma$.
- [Unverified] Single-molecule techniques such as magnetic tweezers and optical tweezers are used in modern research to directly measure torque, extension, and real-time topological transitions on individual DNA molecules, though specific protocols vary substantially by lab and instrument.

---

**Related Topics**

- DNA gyrase mechanism and fluoroquinolone antibiotic action
- Nucleosome structure and chromatin-level supercoiling constraint
- Twin supercoiled domain model in transcription
- Z-DNA and cruciform structure formation under torsional stress
- Chromosome decatenation and mitotic segregation fidelity
- Replication fork topology and precatenane resolution
- Single-molecule biophysics: magnetic and optical tweezers in DNA mechanics