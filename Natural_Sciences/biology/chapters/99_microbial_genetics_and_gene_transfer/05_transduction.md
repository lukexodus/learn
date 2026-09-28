## Transduction

### Definition and Overview

Transduction is the transfer of bacterial DNA from one bacterium (the donor) to another (the recipient) mediated by a bacteriophage (a virus that infects bacteria). The phage acts as an accidental vector, packaging host DNA instead of, or in addition to, its own genome during the lytic cycle, then injecting that DNA into a new host cell upon subsequent infection. Transduction is one of three principal mechanisms of horizontal gene transfer in bacteria, alongside transformation and conjugation.

### Types of Transduction

#### Generalized Transduction

**Key Points**

- Occurs during the lytic cycle of a virulent or temperate phage
- Any fragment of the host chromosome (or plasmid) can potentially be packaged
- Arises from errors in the phage DNA packaging machinery, where host DNA is mistakenly encapsidated instead of phage DNA
- The resulting particle is called a **transducing particle** and contains no phage DNA, only host DNA of a size similar to the phage genome

**Mechanism**

1. Phage infects the donor cell and initiates the lytic cycle.
2. Host chromosomal DNA is degraded into fragments by phage-encoded nucleases.
3. During the packaging phase, the phage's headful packaging mechanism (common in phages using a "pac site" system, such as P22 in *Salmonella* or P1 in *Escherichia coli*) occasionally initiates at a pseudo-*pac* site on host DNA fragments rather than phage DNA.
4. Host DNA is packaged into a phage capsid, producing a transducing particle.
5. Upon cell lysis, this particle is released and can adsorb to and inject its DNA content (host DNA) into a new recipient cell.
6. Because no phage DNA is injected, the recipient is not lysed or lysogenized; instead, the injected DNA can recombine with the recipient's chromosome via homologous recombination (mediated by RecA and related proteins).
7. If recombination occurs, the recipient becomes a stable **transductant**, carrying donor genetic material.

#### Specialized Transduction

**Key Points**

- Restricted to temperate phages capable of lysogeny (e.g., bacteriophage lambda)
- Only genes located adjacent to the phage's specific chromosomal integration (attachment) site can be transferred
- Results from imprecise excision of the prophage during induction

**Mechanism**

1. A temperate phage infects the donor cell and integrates its genome into the host chromosome at a specific attachment site (*attB*), becoming a **prophage**.
2. Upon induction (e.g., triggered by UV light or SOS response activation), the prophage normally excises precisely via site-specific recombination.
3. Occasionally, excision is imprecise: the phage excises along with adjacent host genes, while leaving behind some phage genes in the chromosome.
4. This produces a hybrid DNA molecule containing both phage genes and flanking host genes, which is packaged into the phage capsid. Such particles are typically defective, since they lack part of the phage genome, and are termed **λdgal** or **λdbio** particles depending on which adjacent gene (galactose or biotin operon, respectively) is captured.
5. Upon infection of a new recipient, the hybrid DNA can integrate into the recipient chromosome, often requiring co-infection with a normal helper phage to supply missing lytic functions.
6. The recipient becomes a stable lysogen carrying the transduced host genes.

### Comparison of Transduction Types

| Feature | Generalized Transduction | Specialized Transduction |
| --- | --- | --- |
| Phage type | Virulent or temperate (lytic cycle) | Temperate only (lysogenic cycle) |
| Genes transferred | Any region of the genome | Only genes near the *att* site |
| Packaging basis | Random packaging error (headful mechanism) | Imprecise prophage excision |
| Phage DNA in particle | None (host DNA only) | Hybrid (host + phage DNA) |
| Frequency | Low, but any locus possible | Higher for specific loci, but restricted to few genes |

### Diagram: Generalized Transduction Cycle

```mermaid
flowchart TD
    A[Phage infects donor cell] --> B[Host DNA fragmented by nucleases]
    B --> C[Packaging machinery mistakenly packages host DNA fragment]
    C --> D[Transducing particle released upon lysis]
    D --> E[Transducing particle adsorbs to recipient cell]
    E --> F[Donor DNA injected into recipient]
    F --> G{Homologous recombination with RecA?}
    G -->|Yes| H[Stable transductant formed]
    G -->|No| I[DNA degraded, no transfer]
```

### Diagram: Specialized Transduction (Lambda Phage Model, svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" font-family="Helvetica, Arial, sans-serif">
<text x="380" y="24" font-size="16" font-weight="bold" text-anchor="middle">Specialized Transduction via Imprecise Prophage Excision (svg_diagram)</text>

<line x1="60" y1="80" x2="700" y2="80" stroke="#333" stroke-width="4" />
<rect x="330" y="65" width="100" height="30" fill="#f4a261" stroke="#333" stroke-width="1.5" />
<text x="380" y="85" font-size="12" text-anchor="middle">Prophage</text>
<rect x="300" y="65" width="30" height="30" fill="#90be6d" stroke="#333" stroke-width="1" />
<text x="315" y="85" font-size="10" text-anchor="middle">gal</text>
<rect x="430" y="65" width="30" height="30" fill="#90be6d" stroke="#333" stroke-width="1" />
<text x="445" y="85" font-size="10" text-anchor="middle">bio</text>
<text x="380" y="115" font-size="11" text-anchor="middle" fill="#555">Integrated prophage flanked by host genes (gal, bio)</text>

<line x1="380" y1="130" x2="380" y2="160" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<text x="440" y="150" font-size="11" fill="#555">Induction: imprecise excision</text>

<rect x="300" y="170" width="30" height="30" fill="#90be6d" stroke="#333" stroke-width="1" />
<text x="315" y="190" font-size="10" text-anchor="middle">gal</text>
<rect x="330" y="170" width="70" height="30" fill="#f4a261" stroke="#333" stroke-width="1.5" />
<text x="365" y="190" font-size="10" text-anchor="middle">Phage genes</text>
<text x="450" y="190" font-size="11" fill="#555">(partial, defective particle: λdgal)</text>

<line x1="365" y1="205" x2="365" y2="235" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<text x="440" y="225" font-size="11" fill="#555">Packaged into capsid, injected into recipient</text>

<line x1="60" y1="270" x2="700" y2="270" stroke="#333" stroke-width="4" />
<rect x="300" y="255" width="30" height="30" fill="#90be6d" stroke="#333" stroke-width="1" opacity="0.9" />
<text x="315" y="275" font-size="10" text-anchor="middle">gal</text>
<rect x="330" y="255" width="70" height="30" fill="#f4a261" stroke="#333" stroke-width="1.5" opacity="0.9" />
<text x="365" y="275" font-size="10" text-anchor="middle">Phage</text>
<text x="380" y="305" font-size="11" text-anchor="middle" fill="#555">Recipient chromosome after integration of hybrid DNA (new lysogen)</text>
</svg>

### Abortive Transduction

**Key Points**

- A subtype of generalized transduction in which the injected donor DNA fails to recombine into the recipient chromosome
- The DNA persists in the cytoplasm as a non-replicating fragment
- Because it does not replicate, only one daughter cell inherits the fragment at each division, producing a **unilinear inheritance pattern**
- On selective media, this manifests as a small, faint trail of minimal growth from a single transductant cell (a "minor colony" trail), rather than a normal-sized colony
- The transferred gene can still be transiently expressed (transcribed and translated) if it carries its own promoter, even without stable integration

### Experimental and Historical Significance

- Generalized transduction (via phage P22) was central to classic **Salmonella** fine-structure mapping and gene linkage studies by Norton Zinder and Joshua Lederberg in 1952, which first demonstrated transduction as a distinct mechanism from conjugation.
- Cotransduction frequency (the frequency at which two genetic markers are transferred together in the same transducing particle) is used to estimate physical distance between genes on a bacterial chromosome: genes closer together are more frequently co-packaged and co-transferred. [Inference: exact cotransduction frequencies are phage- and strain-specific and require empirical calibration for each system.]
- Transducing phages are widely used as laboratory tools for strain construction, allowing precise movement of a single mutation or marker between bacterial strains without the need for whole-genome mating (as in conjugation).

### Practical Example

**Example: P22-Mediated Generalized Transduction Protocol (Conceptual Outline)**

1. Grow a lytic P22 phage stock on a donor *Salmonella* strain carrying a selectable marker (e.g., an antibiotic resistance cassette linked to a gene of interest).
2. Harvest and filter the resulting phage lysate to remove residual bacterial cells.
3. Mix the phage lysate with a recipient strain culture at an appropriate multiplicity of infection.
4. Plate the mixture on selective medium (e.g., containing the corresponding antibiotic).
5. Surviving colonies represent transductants in which the donor marker recombined into the recipient chromosome.
6. Confirm successful transduction via PCR or phenotypic assay to rule out spontaneous resistance mutants.

[Behavior in step 3–4 may vary depending on phage titer, host restriction-modification systems, and recipient strain background.]

### Distinction from Related Processes

- **Transformation**: uptake of naked, extracellular DNA directly from the environment, without any viral vector.
- **Conjugation**: direct cell-to-cell DNA transfer through a physical connection (pilus), typically mediated by a conjugative plasmid.
- Transduction differs from both in that DNA transfer is entirely dependent on a bacteriophage particle as the delivery vehicle, and the donor and recipient cells need not be in direct contact or share an extracellular environment simultaneously.

**Related Topics**

- Bacteriophage lytic and lysogenic cycles
- Bacterial conjugation and F-plasmid transfer
- Natural and artificial transformation
- Homologous recombination (RecA/RecBCD pathway)
- Phage-mediated horizontal gene transfer and antibiotic resistance spread
- Cotransduction mapping and genetic linkage analysis
- Site-specific recombination (integrase/attP-attB systems)