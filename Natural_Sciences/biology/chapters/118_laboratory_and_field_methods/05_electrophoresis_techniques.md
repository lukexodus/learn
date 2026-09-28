## Electrophoresis Techniques


### Definition and Scope

Electrophoresis is a laboratory technique that separates charged macromolecules (nucleic acids, proteins) based on their migration through a supporting matrix under an applied electric field. Migration rate depends on molecular size, shape, and net charge, making electrophoresis a foundational tool for analyzing, identifying, and purifying biomolecules across molecular biology and biochemistry.

**Key Points**

- Charged molecules migrate toward the electrode of opposite charge when placed in an electric field, with the supporting gel matrix acting as a molecular sieve that impedes movement based on size
- Nucleic acid electrophoresis exploits the uniform negative charge of the phosphate backbone, making separation primarily size-dependent
- Protein electrophoresis requires additional steps (e.g., denaturation with charge-normalizing detergents) to achieve size-based separation, since native proteins vary in both size and intrinsic charge

### Fundamental Principle

**Electrophoretic Mobility**

The rate of migration of a charged molecule through a gel matrix under an electric field is described conceptually by:

$$v = \mu E$$

where $v$ is migration velocity, $\mu$ is electrophoretic mobility (a property of the molecule and gel system), and $E$ is the applied electric field strength. Mobility is influenced by the molecule's charge-to-mass ratio, size, shape, and the pore size of the gel matrix.

**Gel Matrix as Molecular Sieve**

The gel's cross-linked polymer network creates pores through which molecules must navigate. Smaller molecules pass through more readily and migrate faster; larger molecules are impeded and migrate more slowly, producing size-based separation over a fixed run time and voltage.

### Agarose Gel Electrophoresis (Nucleic Acids)

**Principle and Setup**

Agarose gel electrophoresis is the standard method for separating, identifying, and purifying DNA and RNA fragments ranging from approximately 100 bp to over 25 kb, depending on agarose concentration. DNA's uniformly negative phosphate backbone causes it to migrate toward the anode (positive electrode) regardless of sequence, making separation almost purely a function of fragment size (and, to a lesser extent, conformation).

**Agarose Concentration and Resolution**

| Agarose % (w/v) | Effective Resolution Range | Typical Application |
| --- | --- | --- |
| 0.5% | 1–30 kb | Large fragments, genomic DNA |
| 1.0% | 0.5–10 kb | Standard PCR products, plasmid digests |
| 1.5–2.0% | 0.1–3 kb | Small fragments, short PCR products |
| 3.0%+ | <0.5 kb | Very small fragments, microRNA-range |

[Inference] Higher agarose percentages create smaller pore sizes, improving resolution of small fragments at the cost of resolving larger fragments effectively, which is why agarose concentration is generally selected based on the expected size range of the fragments being analyzed.

**DNA Conformation Effects**

Plasmid DNA of identical molecular weight can migrate differently depending on conformation: supercoiled circular DNA typically migrates fastest, linear DNA migrates at an intermediate rate, and nicked/relaxed circular DNA migrates slowest, due to differences in the molecule's effective hydrodynamic shape rather than differences in size.

### Illustration: Agarose Gel Electrophoresis Setup

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" font-family="sans-serif">
<text x="350" y="28" text-anchor="middle" font-size="18" font-weight="bold">Agarose Gel Electrophoresis (svg_diagram)</text>
<rect x="100" y="60" width="500" height="150" rx="6" fill="#eef6ff" stroke="#4a90d9" stroke-width="2" />
<rect x="120" y="80" width="20" height="30" fill="#999" />
<rect x="160" y="80" width="20" height="30" fill="#999" />
<rect x="200" y="80" width="20" height="30" fill="#999" />
<text x="170" y="70" text-anchor="middle" font-size="10">Wells</text>
<rect x="120" y="130" width="20" height="8" fill="#d9534f" />
<rect x="120" y="150" width="20" height="8" fill="#d9534f" />
<rect x="160" y="140" width="20" height="8" fill="#4caf7d" />
<rect x="200" y="160" width="20" height="8" fill="#e0a800" />
<text x="60" y="135" text-anchor="middle" font-size="12">(−)</text>
<text x="640" y="135" text-anchor="middle" font-size="12">(+)</text>
<line x1="80" y1="135" x2="600" y2="135" stroke="none" />
<text x="350" y="240" text-anchor="middle" font-size="12">DNA migrates from cathode (−) toward anode (+)</text>
<text x="350" y="260" text-anchor="middle" font-size="12">Smaller fragments migrate farther in a fixed run time</text>
</svg>

### Polyacrylamide Gel Electrophoresis (PAGE)

**Native PAGE**

Separates proteins or nucleic acids in their native, folded conformation without denaturation, preserving biological activity and quaternary structure. Migration depends on a combination of size, shape, and native charge, making native PAGE useful for studying protein-protein interactions or enzyme activity in-gel, but less straightforward for pure size-based comparison.

**SDS-PAGE (Denaturing Protein Electrophoresis)**

SDS-PAGE (sodium dodecyl sulfate polyacrylamide gel electrophoresis) is the standard method for size-based protein separation. SDS is an anionic detergent that:

1. Denatures proteins by disrupting non-covalent interactions, unfolding tertiary/quaternary structure
2. Coats the unfolded polypeptide backbone with a uniform negative charge roughly proportional to protein length, masking the protein's intrinsic native charge

This charge normalization means migration becomes primarily size-dependent, analogous to nucleic acid electrophoresis. Reducing agents (e.g., β-mercaptoethanol, DTT) are typically included to break disulfide bonds, ensuring full denaturation into constituent polypeptide chains.

**Stacking and Resolving Gel System**

Standard SDS-PAGE uses a discontinuous buffer system with two gel layers:

- **Stacking gel**: low percentage acrylamide, lower pH, concentrates all protein species into a thin, sharp band before entering the resolving gel
- **Resolving gel**: higher percentage acrylamide, higher pH, where actual size-based separation occurs

| Acrylamide % (Resolving Gel) | Effective Protein Size Range |
| --- | --- |
| 7.5% | 40–200 kDa |
| 10% | 20–100 kDa |
| 12% | 15–70 kDa |
| 15% | 10–45 kDa |

### Illustration: SDS-PAGE Workflow

```mermaid
flowchart TD
    A[Sample preparation: add SDS + reducing agent] --> B[Heat sample to denature protein]
    B --> C[Load samples and molecular weight ladder into wells]
    C --> D[Apply electric field]
    D --> E[Proteins stack in stacking gel]
    E --> F[Proteins separate by size in resolving gel]
    F --> G[Stain gel: Coomassie or silver stain]
    G --> H[Visualize bands and compare to ladder for size estimation]
```

### Specialized Electrophoresis Variants

**Pulsed-Field Gel Electrophoresis (PFGE)**

Uses alternating, periodically changing electric field orientations to resolve very large DNA fragments (up to several megabases) that would otherwise co-migrate in standard agarose gels, commonly applied in bacterial strain typing and large genomic fragment analysis.

**Two-Dimensional Gel Electrophoresis (2D-PAGE)**

Combines isoelectric focusing (separating proteins in the first dimension by isoelectric point, $pI$) with SDS-PAGE (separating by size in the second dimension), producing high-resolution separation of complex protein mixtures (e.g., whole-cell proteomes) into individual spots.

**Capillary Electrophoresis**

Performs electrophoretic separation within a narrow capillary tube rather than a slab gel, offering high resolution, automation, and reduced sample/reagent volume; widely used in automated DNA sequencing and fragment analysis platforms.

**Western Blotting (Downstream of SDS-PAGE)**

Not itself an electrophoresis technique, but a common downstream application: proteins separated by SDS-PAGE are electrophoretically transferred ("blotted") onto a membrane, then probed with specific antibodies for detection of a target protein.

### Worked Example

**Example**

A researcher runs a PCR product expected to be 500 bp alongside a 100 bp DNA ladder on a 1.5% agarose gel, and separately runs a cell lysate on 10% SDS-PAGE expecting to detect a 45 kDa protein.

- **Agarose gel choice**: 1.5% agarose is well-suited for resolving a 500 bp fragment, falling within the 0.1–3 kb effective resolution range for that gel percentage
- **Expected result**: the 500 bp PCR product should migrate to a position between the 400 bp and 600 bp bands of the ladder, allowing size confirmation by comparison
- **SDS-PAGE gel choice**: 10% acrylamide resolving gel is appropriate for a 45 kDa target, falling within its effective 20–100 kDa range
- **Interpretation caveat**: [Inference] apparent molecular weight on SDS-PAGE is generally a reliable but not perfectly exact size estimate, since some proteins (e.g., those with unusual amino acid composition, extensive post-translational modification, or incomplete SDS binding) can migrate anomalously relative to their true molecular weight

### Common Sources of Error

| Issue | Possible Cause | Mitigation |
| --- | --- | --- |
| Smeared bands | DNA/protein degradation, overloaded well | Verify sample integrity; reduce loading amount |
| No migration/bands at origin | Incorrect electrode orientation, aggregated sample | Confirm anode/cathode orientation; ensure complete denaturation |
| Uneven "smiling" band pattern | Uneven heat distribution during run | Run at recommended voltage; ensure adequate buffer cooling |
| Missing expected band | Insufficient sample, degraded target, wrong primer/antibody | Verify sample prep and reagent specificity |

### Related Topics

- SDS-PAGE gel staining methods (Coomassie Blue, silver stain, fluorescent stains)
- Western blotting and antibody-based protein detection
- Isoelectric focusing and two-dimensional gel electrophoresis
- DNA fragment size estimation using molecular weight ladders
- Pulsed-field gel electrophoresis in microbial strain typing
- Capillary electrophoresis in automated DNA sequencing platforms
- Gel extraction and DNA/protein purification from electrophoretic gels