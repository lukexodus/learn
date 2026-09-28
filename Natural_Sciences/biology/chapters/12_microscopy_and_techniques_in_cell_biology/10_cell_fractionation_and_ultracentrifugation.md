## Cell Fractionation and Ultracentrifugation

### Overview

Cell fractionation is a laboratory technique used to separate cellular components — organelles, membranes, and macromolecular complexes — based on physical properties such as size, density, and shape, enabling their isolation for biochemical, structural, and functional study outside the intact cell. Ultracentrifugation, the application of extremely high centrifugal forces, is the central technology underlying most cell fractionation protocols, allowing separation of cellular components that could not otherwise be physically isolated given their small size and similar densities.

### Cell Disruption (Homogenization)

**Key Points**

- Before fractionation can occur, cells must first be broken open (lysed) to release their internal contents while ideally preserving the structural integrity of the organelles and complexes being studied.
- Common disruption methods include mechanical homogenization (e.g., Dounce homogenizers, which use a tight-fitting pestle in a glass tube to shear cells via mechanical force), sonication (high-frequency sound waves), osmotic lysis (exploiting osmotic pressure differences to rupture the plasma membrane), and enzymatic digestion of cell walls (for plant cells, fungi, or bacteria) prior to mechanical lysis.
- Disruption is typically performed in a cold, isotonic (or otherwise carefully buffered) solution to minimize protease/nuclease activity and prevent osmotic damage to released organelles, preserving them in as close to their native functional state as possible.

#### The Resulting Homogenate

The crude mixture produced by cell disruption, called a **homogenate**, contains a complex mixture of organelles, membrane fragments, cytosolic proteins, and macromolecular complexes suspended in the homogenization buffer. This homogenate is the starting material for subsequent centrifugation-based fractionation.

### Principles of Centrifugation

**Key Points**

- Centrifugation separates particles suspended in a liquid medium by applying centrifugal force, which causes particles to sediment (move outward/downward relative to the rotor's axis) at a rate dependent on their size, shape, and density relative to the surrounding medium.
- The sedimentation rate of a particle under centrifugal force is commonly expressed using the **sedimentation coefficient**, measured in Svedberg units (S), reflecting the particle's size, shape, and density.
- Modern ultracentrifuges can generate centrifugal forces exceeding 100,000 times the force of gravity ($\times g$), enabling separation of particles as small as ribosomes, viruses, and even large macromolecules.

$$\text{Relative Centrifugal Force (RCF)} = 1.118 \times 10^{-5} \times r \times N^2$$

where $r$ is the radius (in cm) from the center of the rotor to the sample, and $N$ is the rotor speed in revolutions per minute (RPM). This relationship shows that centrifugal force scales with the square of rotational speed, meaning modest increases in RPM produce substantial increases in applied force.

### Differential Centrifugation

**Key Points**

- Differential centrifugation is the most basic and widely used cell fractionation strategy, separating organelles based primarily on differences in size and density by applying sequentially increasing centrifugal forces and durations.
- After each centrifugation step, the resulting **pellet** (sedimented material at the bottom of the tube) is collected, and the remaining **supernatant** (liquid containing not-yet-sedimented material) is subjected to a subsequent, higher-speed centrifugation step, progressively isolating smaller and less dense components.
- The general order of sedimentation, from fastest/lowest-speed to slowest/highest-speed required, reflects decreasing particle size and density: nuclei and unbroken cells sediment first at low speed, followed by mitochondria/chloroplasts/lysosomes/peroxisomes at intermediate speed, then microsomes (fragmented endoplasmic reticulum vesicles) and small vesicles at higher speed, and finally ribosomes and large macromolecular complexes at the highest speeds.

#### Typical Differential Centrifugation Sequence

```mermaid
flowchart TD
    A["Cell homogenate"] --> B["Low speed spin (~1,000 x g, 10 min)"]
    B --> C["Pellet: nuclei, unbroken cells, cytoskeletal debris"]
    B --> D["Supernatant 1"]
    D --> E["Medium speed spin (~20,000 x g, 20 min)"]
    E --> F["Pellet: mitochondria, chloroplasts, lysosomes, peroxisomes"]
    E --> G["Supernatant 2"]
    G --> H["High speed spin (~80,000-100,000 x g, 1 hour)"]
    H --> I["Pellet: microsomes (ER fragments), plasma membrane fragments, small vesicles"]
    H --> J["Supernatant 3"]
    J --> K["Ultra-high speed spin (~150,000-300,000 x g, several hours)"]
    K --> L["Pellet: ribosomes, large macromolecular complexes"]
    K --> M["Final supernatant: soluble cytosolic proteins"]
```

#### Differential Centrifugation Concept (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 300" font-family="Arial, sans-serif">
<text x="300" y="20" text-anchor="middle" font-size="14" font-weight="bold">Differential Centrifugation Sequence (svg_diagram)</text>
<g>
<rect x="40" y="50" width="60" height="100" fill="none" stroke="#333" stroke-width="1.5" />
<rect x="40" y="130" width="60" height="20" fill="#78716c" />
<text x="70" y="165" text-anchor="middle" font-size="8">Low speed</text>
<text x="70" y="177" text-anchor="middle" font-size="8">Nuclei</text>
</g>
<line x1="115" y1="100" x2="155" y2="100" stroke="#333" stroke-width="1.5" marker-end="url(#arrow4)" />
<g>
<rect x="170" y="50" width="60" height="100" fill="none" stroke="#333" stroke-width="1.5" />
<rect x="170" y="120" width="60" height="30" fill="#a16207" />
<text x="200" y="165" text-anchor="middle" font-size="8">Medium speed</text>
<text x="200" y="177" text-anchor="middle" font-size="8">Mitochondria</text>
</g>
<line x1="245" y1="100" x2="285" y2="100" stroke="#333" stroke-width="1.5" marker-end="url(#arrow4)" />
<g>
<rect x="300" y="50" width="60" height="100" fill="none" stroke="#333" stroke-width="1.5" />
<rect x="300" y="110" width="60" height="40" fill="#0369a1" />
<text x="330" y="165" text-anchor="middle" font-size="8">High speed</text>
<text x="330" y="177" text-anchor="middle" font-size="8">Microsomes</text>
</g>
<line x1="375" y1="100" x2="415" y2="100" stroke="#333" stroke-width="1.5" marker-end="url(#arrow4)" />
<g>
<rect x="430" y="50" width="60" height="100" fill="none" stroke="#333" stroke-width="1.5" />
<rect x="430" y="95" width="60" height="55" fill="#166534" />
<text x="460" y="165" text-anchor="middle" font-size="8">Ultra-high speed</text>
<text x="460" y="177" text-anchor="middle" font-size="8">Ribosomes</text>
</g>
<text x="300" y="220" text-anchor="middle" font-size="10" fill="#555">Increasing centrifugal force and duration -&gt; progressively smaller/less dense pellets</text>

</svg>

### Density Gradient Centrifugation

**Key Points**

- Density gradient centrifugation provides higher-resolution separation than differential centrifugation alone, using a pre-formed density gradient medium (commonly sucrose or, for very high-resolution separations, cesium chloride) within the centrifuge tube.
- Two principal variants exist: **rate-zonal centrifugation**, which separates particles primarily by size (sedimentation rate) through a gradient, and **isopycnic (equilibrium) centrifugation**, which separates particles strictly by their buoyant density, independent of size or shape.

#### Rate-Zonal Centrifugation

In rate-zonal centrifugation, a sample is layered on top of a pre-formed density gradient (e.g., a sucrose gradient increasing in concentration from top to bottom) that is less dense than any of the particles being separated. Under centrifugal force, particles migrate through the gradient at rates determined primarily by their size and shape (larger/denser particles moving faster), and centrifugation is stopped before particles reach equilibrium, so that particles form distinct bands ("zones") at different positions based on their sedimentation rate.

#### Isopycnic (Equilibrium) Centrifugation

In isopycnic centrifugation, particles are subjected to centrifugal force within a density gradient that spans a range of densities exceeding those of the particles themselves. Regardless of starting position, each particle migrates until it reaches the position in the gradient where the surrounding medium's density exactly matches its own buoyant density, at which point net movement ceases (equilibrium is reached) — meaning particles are separated purely by density, independent of size, shape, or how long centrifugation continues beyond reaching equilibrium.

```mermaid
flowchart TD
    A["Sample layered on density gradient"] --> B{"Rate-zonal or Isopycnic?"}
    B -->|Rate-zonal| C["Particles separate by sedimentation rate (size/shape dependent)"]
    C --> D["Centrifugation stopped before equilibrium - bands reflect size/shape"]
    B -->|Isopycnic| E["Particles migrate to position matching their own buoyant density"]
    E --> F["Equilibrium reached - bands reflect density only, independent of size/shape"]
```

**Example**

Isopycnic centrifugation using a cesium chloride gradient was historically central to the Meselson-Stahl experiment, which distinguished DNA of differing density (based on nitrogen isotope composition, $^{15}N$ vs. $^{14}N$) to experimentally confirm the semi-conservative model of DNA replication — illustrating how density-based separation can resolve subtle molecular differences beyond simple organelle isolation.

### Verifying Fraction Purity

**Key Points**

- Because no fractionation method achieves perfect separation, isolated fractions are typically assessed for purity and identity using **marker enzyme assays** — biochemical assays for enzymes known to be specifically and predominantly localized to a particular organelle.
- Common organelle marker enzymes include cytochrome c oxidase (mitochondrial inner membrane), acid phosphatase (lysosomes), catalase (peroxisomes), and glucose-6-phosphatase (endoplasmic reticulum).
- Electron microscopy of isolated fractions is also commonly used to directly visualize and confirm the morphological identity and relative purity of the isolated organelles.

### Comparative Summary

| Method | Separation Basis | Resolution | Typical Application |
| --- | --- | --- | --- |
| Differential centrifugation | Size and density (sequential speeds) | Lower (broad organelle classes) | Initial bulk fractionation into major organelle classes |
| Rate-zonal centrifugation | Sedimentation rate (size/shape dependent) | Higher | Separating particles of similar density but different size |
| Isopycnic centrifugation | Buoyant density only | Highest (density-based) | Separating particles of similar size but different density; DNA/RNA density separations |

### Limitations and Practical Considerations

**Key Points**

- Cell fractionation can disrupt native organelle-organelle contacts and interactions that exist in the intact cell, so isolated fractions may not fully represent in-vivo organelle behavior or association.
- Mechanical disruption can fragment larger organelles (e.g., endoplasmic reticulum) into smaller vesicles (microsomes) that do not exist as discrete entities in living cells, meaning some fractionated components represent artifacts of the preparation process rather than direct native structures.
- Cross-contamination between fractions is common to some degree in differential centrifugation due to overlapping size/density ranges among different organelles, which is why marker enzyme validation of fraction purity is standard practice.

[Unverified] The specific degree of cross-contamination or organelle fragmentation in any given fractionation protocol depends heavily on cell type, homogenization method, and buffer conditions, and cannot be generalized as a fixed percentage applicable across all experimental systems.

### Conclusion

Cell fractionation and ultracentrifugation provide the foundational methodology for physically isolating cellular components for detailed biochemical and structural study, transforming the intact cell's complex internal organization into separable, individually analyzable fractions. Differential centrifugation offers a straightforward, widely applicable approach to bulk organelle separation, while density gradient techniques — rate-zonal and isopycnic centrifugation — provide higher-resolution separation based on sedimentation rate or buoyant density, respectively. Despite inherent limitations regarding native organelle disruption and cross-contamination, these techniques remain central to cell biology, historically enabling landmark discoveries (including confirmation of DNA's semi-conservative replication) and continuing to underpin organelle-specific biochemical and proteomic research today.

**Related Topics**

- Organelle structure and function (mitochondria, ER, lysosomes, peroxisomes)
- Meselson-Stahl experiment and DNA replication models
- Marker enzyme assays for organelle identification
- Transmission electron microscopy (fraction purity verification)
- Sucrose and cesium chloride gradient preparation
- Proteomics and organelle-specific protein analysis
- Cell disruption and homogenization methods