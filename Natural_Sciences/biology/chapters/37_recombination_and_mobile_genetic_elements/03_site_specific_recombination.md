## Site Specific Recombination

### Overview

**Key Points**

- Site-specific recombination (SSR) is a mechanism of DNA rearrangement in which recombination occurs at specific, short DNA sequences recognized by dedicated recombinase enzymes, rather than at sites of extensive sequence homology as in homologous recombination.
- The reaction requires little or no sequence homology beyond the short recognition/crossover sites themselves.
- SSR is used biologically for integration and excision of mobile genetic elements (bacteriophage lambda), resolution of multimeric chromosomes/plasmids, inversion of DNA segments controlling gene expression (phase variation), and, in biotechnology, for genome engineering (Cre-lox, FLP-FRT systems).

### Mechanistic Classes of Recombinases

Site-specific recombinases fall into two structurally and mechanistically distinct superfamilies, distinguished by the catalytic amino acid used to attack the DNA backbone and by the nature of the covalent protein-DNA intermediate.

#### Tyrosine Recombinases

- Use an active-site **tyrosine** residue as the nucleophile.
- Form a **3′-phosphotyrosine** covalent intermediate with the cleaved DNA strand.
- Cleave strands sequentially (one pair, then the other), proceeding through a **Holliday junction** intermediate.
- Examples: **Cre** recombinase (bacteriophage P1), **FLP** recombinase (*Saccharomyces cerevisiae* 2μ plasmid), **Integrase (Int)** of bacteriophage lambda, **XerC/XerD** (E. coli chromosome dimer resolution).

#### Serine Recombinases

- Use an active-site **serine** residue as the nucleophile.
- Form a **5′-phosphoserine** covalent intermediate.
- Cleave **all four strands simultaneously**, generating a double-strand break intermediate, then the recombinase subunits rotate to exchange partners before religation.
- Examples: **Hin invertase** (Salmonella phase variation), **Gin invertase** (phage Mu), **Tn3 resolvase**, **γδ resolvase**, and large serine integrases such as **phiC31 integrase**.

$$\text{Recombinase} + \text{DNA-OH} \rightarrow \text{Recombinase-DNA (covalent)} + \text{DNA-OH (new strand)}$$

### The Core Reaction: Strand Exchange at *att* Sites

Recombination occurs at specific loci termed **att** (attachment) sites, minimally consisting of:

- A **core region** (crossover region, typically 6–8 bp for tyrosine recombinases) where strand cleavage and rejoining occur; the core sequence must be identical (or complementary) between the two participating sites for religation to proceed.
- Flanking **recombinase-binding arms** (inverted or direct repeats) that position the enzyme.

**Tyrosine recombinase mechanism (Cre-lox as example):**

1. Two Cre monomers bind each 34 bp *loxP* site (13 bp inverted repeats flanking an 8 bp asymmetric spacer).
2. A synaptic complex forms between two *loxP* sites, bringing four Cre monomers together.
3. One pair of Cre monomers becomes catalytically active, each cleaving one strand at the spacer boundary via nucleophilic attack of Tyr324 on the phosphodiester backbone, forming a 3′-phosphotyrosine linkage and freeing a 5′-OH.
4. The freed 5′-OH strands attack the phosphotyrosine bonds on the partner site, forming a **Holliday junction**.
5. Isomerization of the Holliday junction activates the second pair of Cre monomers, which cleave and exchange the remaining two strands.
6. Resolution of the junction yields two recombinant duplexes.

Because the 8 bp spacer is asymmetric, *loxP* sites have directionality; recombination between two *loxP* sites in the **same orientation** on one molecule causes **excision** (deletion) of the intervening sequence as a circle, while sites in **inverted orientation** cause **inversion** of the intervening segment. Recombination between sites on two separate molecules causes **integration** (intermolecular fusion).

```mermaid
sequenceDiagram
    participant S1 as Site 1 (loxP)
    participant S2 as Site 2 (loxP)
    Note over S1,S2: Synapsis: 4 Cre monomers assemble
    S1->>S1: Strand pair 1 cleaved (Tyr-3'P)
    S2->>S2: Strand pair 1 cleaved (Tyr-3'P)
    S1-->>S2: Strand exchange (pair 1)
    Note over S1,S2: Holliday junction formed
    S1->>S1: Strand pair 2 cleaved
    S2->>S2: Strand pair 2 cleaved
    S1-->>S2: Strand exchange (pair 2)
    Note over S1,S2: Junction resolved -> recombinant products
```

**Serine recombinase mechanism (resolvase/invertase):**

1. Recombinase dimers bind two sites (*res* sites for resolvases, arranged as directly repeated sites on the same molecule).
2. All four strands are cleaved simultaneously across both sites, each 5′ end covalently linked to a serine, generating a fully double-strand-broken synaptic intermediate held together by protein-protein contacts.
3. A **180° rotation** of one pair of subunits relative to the other exchanges the DNA ends.
4. Religation seals the new strand combinations.

This concerted double-strand cleavage explains why serine recombinases do not require strict homology at the crossover point beyond what allows correct base-pairing after rotation, and why many serine recombinases (e.g., phiC31) are **unidirectional**, requiring accessory host or phage factors (RDF, recombination directionality factor) to reverse the reaction.

### Biological Roles

#### Integration and Excision of Bacteriophage Lambda

- Lambda integrase (Int), a tyrosine recombinase, mediates site-specific recombination between the phage attachment site **attP** and the bacterial attachment site **attB**, integrating the phage genome into the *E. coli* chromosome to form a prophage flanked by hybrid sites **attL** and **attR**.
- Integration requires Int plus the host protein **IHF** (integration host factor) to bend DNA and assemble the intasome.
- Excision (attL × attR → attP + attB) additionally requires the phage-encoded **Xis** protein and, again, IHF; Xis biases the reaction toward excision by destabilizing the intasome conformation needed for integration.
- This is a classic example of **directionality control** in site-specific recombination, governed by accessory protein cofactors rather than the recombinase alone.

#### Chromosome/Plasmid Dimer Resolution

- Homologous recombination during replication can convert circular chromosomes or plasmids into dimers, which cannot segregate properly at cell division.
- In *E. coli*, the tyrosine recombinases **XerC and XerD** act at a site called ***dif***, located in the replication terminus region, to resolve dimers back to monomers. This reaction requires the septum-associated protein **FtsK**, which translocates along DNA and activates XerD-mediated strand exchange, coupling resolution to cell division.
- Many plasmids (e.g., ColE1) encode their own resolvase systems for the same purpose.

#### Programmed DNA Inversion (Phase Variation)

- Serine invertases flip a DNA segment to alternate gene expression states.
- **Hin invertase** in *Salmonella* inverts a segment containing a promoter, alternating expression between two flagellin genes (*fliC*/*fljB*), allowing **phase variation** that evades host antibody responses. The reaction requires the **Fis** protein and a *recombinational enhancer* sequence acting in cis.
- **Gin invertase** of phage Mu inverts a segment encoding tail fiber genes, altering host range.

#### Transposition-Associated Resolution

- Replicative transposons (e.g., **Tn3**) generate a cointegrate intermediate (fused donor-target replicon with two copies of the transposon). **Tn3 resolvase**, a serine recombinase, acts at internal **res** sites to resolve the cointegrate into two separate replicons, each with one transposon copy.

### Comparison of Recombinase Families

| Feature | Tyrosine Recombinases | Serine Recombinases |
| --- | --- | --- |
| Catalytic residue | Tyrosine | Serine |
| Covalent intermediate | 3′-phosphotyrosine | 5′-phosphoserine |
| Strand cleavage | Sequential (pairs) | Concerted (all four) |
| Intermediate structure | Holliday junction | Double-strand break, subunit rotation |
| Examples | Cre, FLP, λ Int, XerC/D | Hin, Gin, Tn3 resolvase, phiC31 |
| Typical directionality | Often reversible | Often unidirectional (large serine integrases) |

### Biotechnological Applications

**Example**

- **Cre-lox system**: widely used for conditional gene knockouts in mice. A gene of interest flanked by *loxP* sites ("floxed") is excised only in cells expressing Cre recombinase, which can be placed under a tissue-specific or inducible promoter.
- **FLP-FRT system**: analogous yeast-derived system, often used to remove selection marker cassettes (e.g., antibiotic resistance genes) after their use in constructing knock-in/knockout alleles, leaving a single FRT "scar."
- **phiC31 and Bxb1 integrases**: large serine recombinases used for stable, unidirectional integration of transgenes at defined genomic *attB*/*attP*-like pseudosites, useful for landing-pad genome engineering strategies without requiring homologous recombination machinery.
- **Recombinase-based genetic logic gates**: serine recombinases (e.g., in synthetic biology "Boolean logic gates," BLADE systems) are used to build stable, heritable digital memory and logic circuits in living cells, since inversion/excision states are binary and stably inherited after the recombinase is removed.

`[Inference]` The efficiency and specificity of engineered recombinases at non-native pseudosites can vary substantially depending on genomic context and chromatin state, so predicted target sites should be experimentally validated rather than assumed from sequence similarity alone.

### Site-Specific Recombination Illustration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" font-family="Helvetica, Arial, sans-serif">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Cre-lox Excision vs Inversion (svg_diagram)</text>


<text x="20" y="60" font-size="13" font-weight="bold">Direct repeats -&gt; Excision</text>

<line x1="20" y1="90" x2="360" y2="90" stroke="#333" stroke-width="2" />

<polygon points="80,80 100,90 80,100" fill="`#2a6fdb`" />

<text x="70" y="115" font-size="11">loxP</text>

<polygon points="260,80 280,90 260,100" fill="`#2a6fdb`" />

<text x="250" y="115" font-size="11">loxP</text>

<text x="170" y="80" font-size="11" text-anchor="middle">gene of interest</text>

<line x1="20" y1="180" x2="120" y2="180" stroke="#333" stroke-width="2" />
<polygon points="80,170 100,180 80,190" fill="#2a6fdb" />
<text x="130" y="184" font-size="11">chromosome (retained)</text>
<circle cx="290" cy="200" r="35" fill="none" stroke="#c0392b" stroke-width="2" />
<polygon points="280,192 300,200 280,208" fill="#c0392b" />
<text x="245" y="245" font-size="11">excised circle (lost)</text>


<text x="420" y="60" font-size="13" font-weight="bold">Inverted repeats -&gt; Inversion</text>

<line x1="420" y1="90" x2="740" y2="90" stroke="#333" stroke-width="2" />

<polygon points="470,80 490,90 470,100" fill="`#27ae60`" />

<text x="460" y="115" font-size="11">loxP</text>

<polygon points="620,100 600,90 620,80" fill="`#27ae60`" />

<text x="600" y="115" font-size="11">loxP</text>

<text x="555" y="80" font-size="11" text-anchor="middle">segment</text>

<line x1="420" y1="200" x2="740" y2="200" stroke="#333" stroke-width="2" />
<polygon points="470,190 490,200 470,210" fill="#27ae60" />
<text x="460" y="225" font-size="11">loxP</text>
<polygon points="620,210 600,200 620,190" fill="#27ae60" />
<text x="600" y="225" font-size="11">loxP</text>
<text x="555" y="245" font-size="11" text-anchor="middle" font-style="italic">segment (flipped orientation)</text>
<line x1="380" y1="150" x2="380" y2="150" stroke="none" />
</svg>

### Common Pitfalls and Clarifications

- Site-specific recombination is mechanistically distinct from **homologous recombination**, which requires extensive sequence identity and uses RecA/Rad51-family strand-invasion machinery; SSR requires only short, defined recognition sequences.
- It is also distinct from **transposition**, although transposases and serine/tyrosine recombinases share some mechanistic logic; classic "cut-and-paste" DNA transposons use transposase, not a site-specific recombinase, although replicative transposition intermediates are often resolved by dedicated resolvases (an SSR reaction).
- Directionality of a reaction (integration vs. excision, or inversion vs. no reaction) is frequently controlled not by the recombinase alone but by **accessory host or phage factors** (IHF, Xis, Fis, FtsK, RDFs), and by the architecture (order, orientation, and identity) of the recombination sites.

### Related Topics

- Homologous recombination and the RecA/RecBCD pathway
- Transposable elements: DDE transposases and mechanisms of transposition
- Bacteriophage lambda lysogeny/lysis decision circuit
- CRISPR-associated genome editing versus recombinase-based genome engineering
- Integron systems and site-specific gene cassette recombination
- Retroviral integrase mechanism (a DDE-family enzyme distinct from SSR recombinases)
- Synthetic biology applications: recombinase-based cellular memory and logic circuits