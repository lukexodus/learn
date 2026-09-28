## Three Point Testcross

### Overview

A three-point testcross is a genetic mapping technique that simultaneously tracks three linked genes to determine their relative order on a chromosome and calculate the map distances between them. It is an extension of the two-point testcross, offering greater efficiency and the unique ability to detect **double crossovers**, which two-point crosses cannot reveal.

A **testcross** itself involves crossing a heterozygous individual (for the traits under study) with a fully homozygous recessive individual, allowing the genotype of gametes produced by the heterozygote to be directly inferred from the phenotype of the offspring.

### Key Points

- Requires an individual heterozygous for **three linked genes** (a trihybrid, e.g., *AaBbCc*), crossed with a triple homozygous recessive tester (*aabbcc*).
- Offspring phenotypes directly reveal the gametes produced by the trihybrid parent.
- Offspring fall into **8 phenotypic classes** (2³ combinations for three gene pairs).
- The two smallest classes (rarest phenotypes) represent **double crossover (DCO)** products.
- The two largest classes represent **parental (non-recombinant)** types.
- Gene order is determined by comparing the DCO phenotypes to the parental phenotypes — the gene that "switches place" identifies the **middle gene**.

### Setup and Procedure

**Step 1: Establish the Trihybrid Cross**

Cross two pure-breeding lines differing at three loci to generate a trihybrid F1 (e.g., *AaBbCc*), then testcross this F1 to the recessive tester (*aabbcc*).

**Step 2: Classify and Count Offspring**

Tabulate all 8 phenotypic classes and their observed frequencies (counts).

**Step 3: Identify Class Categories**

| Class Type | Frequency | Description |
| --- | --- | --- |
| Parental (P) | Highest (2 classes) | No crossover; matches original chromosome arrangement |
| Double Crossover (DCO) | Lowest (2 classes) | Crossovers occurred in both intervals |
| Single Crossover Region 1 (SCO-1) | Intermediate (2 classes) | Crossover between gene 1 and gene 2 |
| Single Crossover Region 2 (SCO-2) | Intermediate (2 classes) | Crossover between gene 2 and gene 3 |

### Determining Gene Order

The middle gene is identified by comparing the **DCO phenotype** to the **parental phenotype**. Since a double crossover flips the allele of only the middle gene relative to the parental arrangement, whichever gene's allele differs between the parental and DCO classes must be located in the middle.

```mermaid
flowchart TD
    A["Trihybrid: A B C / a b c (parental arrangement)"] --> B["List Parental Classes<br/>(most frequent)"]
    A --> C["List DCO Classes<br/>(least frequent)"]
    B --> D["Compare allele-by-allele<br/>Parental vs DCO"]
    C --> D
    D --> E["Gene whose allele differs<br/>= Middle Gene"]
    E --> F["Reorder loci accordingly"]
```

### Calculating Map Distances

**Step 1: Recalculate Recombination Frequencies for Each Interval**

Once gene order is established (say, order is Gene1 – Gene3 – Gene2, with Gene3 in the middle), recombinant classes for each interval must be reassigned using the corrected order.

$$\text{RF (interval)} = \frac{\text{(SCOs for that interval)} + \text{(DCOs)}}{\text{Total offspring}} \times 100$$

Critically, **DCO individuals must be added to both adjacent interval calculations**, since a double crossover represents a recombination event in *each* of the two regions.

**Step 2: Construct the Genetic Map**

Map distances are expressed in **map units (mu)** or **centimorgans (cM)**, where 1 mu = 1% recombination frequency.

$$\text{Total map distance} = \text{RF}_{1-3} + \text{RF}_{3-2}$$

### Example

Suppose a *Drosophila* trihybrid testcross for body color (*b*), eye color (*vg* wing), and bristle shape (*e*) yields 1000 offspring in 8 classes. (Simplified illustrative data.)

| Phenotype Class | Count | Category |
| --- | --- | --- |
| + + + | 420 | Parental |
| b vg e | 410 | Parental |
| + vg e | 65 | SCO |
| b + + | 60 | SCO |
| + + e | 35 | SCO |
| b vg + | 40 | SCO |
| + vg + | 5 | DCO |
| b + e | 5 | DCO |

**Step 1 — Identify Gene Order:**

Compare parental (+ + +) to DCO (+ vg +): the middle allele (position 2, *vg*) differs while positions 1 and 3 (+ and +) remain the same order relative to each other. This places the second gene (originally in position 2) as the one whose flip defines it as the **middle gene** — confirming the true order relative to the assumed sequence.

**Step 2 — Calculate RF for Each Interval:**

$$RF_{1-2} = \frac{65+60+5+5}{1000} \times 100 = 13.5 \text{ mu}$$



$$RF_{2-3} = \frac{35+40+5+5}{1000} \times 100 = 8.5 \text{ mu}$$

**Step 3 — Total Map Distance:**

$$13.5 + 8.5 = 22 \text{ mu}$$

Note the observed *b*-*e* recombination frequency without DCO correction would underestimate the true distance, since double crossovers restore the parental combination for the outer genes and are miscounted as non-recombinant if only a two-point analysis is used.

### Coefficient of Coincidence and Interference

Double crossover frequency can be compared to the frequency *expected* by chance to measure **interference** — the phenomenon where one crossover reduces the likelihood of another nearby.

$$\text{Expected DCO frequency} = RF_{1-2} \times RF_{2-3}$$



$$\text{Coefficient of Coincidence (C.O.C.)} = \frac{\text{Observed DCO frequency}}{\text{Expected DCO frequency}}$$



$$\text{Interference (I)} = 1 - \text{C.O.C.}$$

- **I = 1**: complete interference (no double crossovers occur).
- **I = 0**: no interference (crossovers are independent).
- **I < 0** (negative interference): observed DCOs exceed expected — rare, but reported in some systems. [Unverified — organism-dependent and not universally observed]

### Linkage Map Diagram

The final gene map, drawn as an ordered arrangement with distances **(svg_diagram)**:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 160">
<text x="300" y="25" text-anchor="middle" font-size="16" font-weight="bold">Three-Point Linkage Map (svg_diagram)</text>
<line x1="80" y1="90" x2="520" y2="90" stroke="black" stroke-width="3" />
<circle cx="100" cy="90" r="6" fill="#2266cc" />
<circle cx="300" cy="90" r="6" fill="#cc4422" />
<circle cx="480" cy="90" r="6" fill="#22aa66" />

<text x="100" y="70" text-anchor="middle" font-size="13">Gene 1</text>

<text x="300" y="70" text-anchor="middle" font-size="13">Gene 3 (middle)</text>

<text x="480" y="70" text-anchor="middle" font-size="13">Gene 2</text>

<text x="200" y="115" text-anchor="middle" font-size="12">13.5 mu</text>

<text x="390" y="115" text-anchor="middle" font-size="12">8.5 mu</text>

<text x="300" y="145" text-anchor="middle" font-size="12" fill="#555">Total distance: 22 mu</text>

</svg>

### Advantages Over Two-Point Testcrosses

- **Efficiency:** Determines order and distance for three genes in a single cross, rather than requiring three separate two-point crosses.
- **Detects double crossovers:** Two-point crosses cannot distinguish DCO offspring from parental types, causing systematic underestimation of map distance across larger intervals.
- **Establishes gene order directly:** No ambiguity in sequence, unlike inferring order indirectly from pairwise distances.

### Conclusion

The three-point testcross is a foundational technique in classical genetics for constructing linkage maps. By tracking three linked genes simultaneously, it reveals gene order through the identification of double-crossover classes and yields more accurate map distances than pairwise analysis, while also enabling quantification of crossover interference.

**Next Steps**

- Two-Point Testcross and Basic Recombination Frequency
- Interference and the Coefficient of Coincidence (extended problems)
- Constructing Genetic Linkage Maps from Multiple Testcrosses
- Cytological Evidence for Crossing Over (Creighton and McClintock experiment)
- Tetrad Analysis in Fungal Genetics