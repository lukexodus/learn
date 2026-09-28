## Micelles, Liposomes, and Bilayers

### Shared Foundation: Amphipathic Self-Assembly

Micelles, bilayers, and liposomes are all structures that arise spontaneously when amphipathic lipids are placed in an aqueous environment, driven by the hydrophobic effect (see Phospholipids and Amphipathic Behavior). Which structure forms depends primarily on the geometric shape of the individual lipid molecule.

**Key Points:**

- The **critical packing parameter (CPP)**, a geometric ratio comparing the effective cross-sectional area of the hydrophobic tail region to the polar head group, predicts which aggregate shape a given lipid favors
- Cone-shaped molecules (large head, single/narrow tail) favor curved structures like micelles
- Cylindrical molecules (head and tail cross-sections roughly equal, typically two tails) favor flat structures like bilayers

$$\text{CPP} = \frac{v}{a_0 \cdot l_c}$$

where $v$ is the hydrophobic tail volume, $a_0$ is the head group area, and $l_c$ is the tail length. [Unverified — exact CPP threshold values distinguishing micelle vs. bilayer formation vary slightly by source and are typically covered in physical biochemistry references]

### Micelles

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 260" font-family="Helvetica, Arial, sans-serif">
<text x="20" y="20" font-size="13" font-weight="bold">Micelle Cross-Section (svg_diagram)</text>
<circle cx="200" cy="150" r="90" fill="none" stroke="black" stroke-width="1" stroke-dasharray="2,2" />

<circle cx="200" cy="60" r="10" fill="none" stroke="black" stroke-width="2" />
<circle cx="270" cy="90" r="10" fill="none" stroke="black" stroke-width="2" />
<circle cx="290" cy="150" r="10" fill="none" stroke="black" stroke-width="2" />
<circle cx="270" cy="210" r="10" fill="none" stroke="black" stroke-width="2" />
<circle cx="200" cy="240" r="10" fill="none" stroke="black" stroke-width="2" />
<circle cx="130" cy="210" r="10" fill="none" stroke="black" stroke-width="2" />
<circle cx="110" cy="150" r="10" fill="none" stroke="black" stroke-width="2" />
<circle cx="130" cy="90" r="10" fill="none" stroke="black" stroke-width="2" />

<line x1="200" y1="70" x2="200" y2="120" stroke="black" stroke-width="1.5" />
<line x1="262" y1="97" x2="225" y2="130" stroke="black" stroke-width="1.5" />
<line x1="280" y1="150" x2="230" y2="150" stroke="black" stroke-width="1.5" />
<line x1="262" y1="203" x2="225" y2="170" stroke="black" stroke-width="1.5" />
<line x1="200" y1="230" x2="200" y2="180" stroke="black" stroke-width="1.5" />
<line x1="138" y1="203" x2="175" y2="170" stroke="black" stroke-width="1.5" />
<line x1="120" y1="150" x2="170" y2="150" stroke="black" stroke-width="1.5" />
<line x1="138" y1="97" x2="175" y2="130" stroke="black" stroke-width="1.5" />

<text x="150" y="150" font-size="9">Solid hydrophobic</text>

<text x="150" y="163" font-size="9">core (no water)</text>

</svg>

**Key Points:**

- Typically formed by single-tailed amphipathic molecules (e.g., free fatty acids/soaps, bile salts, detergents, lysophospholipids) with cone-shaped geometry
- Small in size (generally a few nanometers in diameter), with a solid hydrophobic core — no internal aqueous compartment
- Form spontaneously above a threshold concentration called the critical micelle concentration (CMC); below the CMC, amphipathic molecules remain as free monomers in solution
- **Biological example:** bile salts form mixed micelles with dietary fats and monoglycerides in the small intestine, increasing the effective surface area of lipid droplets and facilitating their access to pancreatic lipase, as well as aiding absorption across the intestinal brush border

### Bilayers

**Key Points:**

- Formed by cylindrically-shaped amphipathic lipids, typically two-tailed molecules such as glycerophospholipids and sphingolipids
- Consist of two opposing leaflets, tails facing inward toward each other (excluded from water), heads facing outward toward the aqueous environment on both sides
- Can exist as extended flat sheets or, when a bilayer edge closes upon itself, as a curved/closed structure
- Function as the foundational architecture of all cellular membranes (see Phospholipids and Amphipathic Behavior for detailed bilayer properties, fluidity, and asymmetry)

```mermaid
flowchart TD
    A[Amphipathic Lipid in Water] --> B{Molecular Geometry}
    B -->|Cone-shaped, single tail| C[Micelle]
    B -->|Cylindrical, two tails| D[Planar Bilayer]
    D -->|Edges close/self-seal| E[Liposome]
```

### Liposomes

A liposome is a spherical vesicle formed when a lipid bilayer closes upon itself, enclosing an aqueous compartment within an outer bilayer shell.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 260" font-family="Helvetica, Arial, sans-serif">
<text x="20" y="20" font-size="13" font-weight="bold">Liposome Cross-Section (svg_diagram)</text>
<circle cx="200" cy="150" r="95" fill="none" stroke="black" stroke-width="2" />
<circle cx="200" cy="150" r="75" fill="none" stroke="black" stroke-width="2" />

<text x="170" y="150" font-size="9">Aqueous</text>

<text x="160" y="163" font-size="9">interior compartment</text>

<text x="290" y="90" font-size="9">Outer leaflet</text>

<text x="290" y="200" font-size="9">Inner leaflet</text>

<text x="20" y="250" font-size="10">Bilayer shell encloses a separate aqueous space from the external medium</text>

</svg>

**Key Points:**

- Structurally analogous to a simplified cell membrane enclosing an internal aqueous volume, separate from the external aqueous medium
- Can be unilamellar (single bilayer shell) or multilamellar (multiple concentric bilayer shells, like an onion), depending on preparation method
- The aqueous interior can encapsulate water-soluble molecules, while the bilayer itself can incorporate lipid-soluble molecules within its hydrophobic core

### Liposome Applications

| Application | Mechanism/Rationale |
| --- | --- |
| Drug delivery vehicles | Encapsulate hydrophilic drugs in the aqueous core or hydrophobic drugs within the bilayer; can improve solubility, reduce systemic toxicity, and enable targeted delivery |
| mRNA vaccine delivery | Lipid nanoparticles (a related but distinct engineered lipid structure) protect mRNA from degradation and facilitate cellular uptake |
| Cosmetic formulations | Encapsulate active ingredients for controlled release through skin layers |
| Model membrane systems | Used experimentally to study membrane protein function, permeability, and biophysical properties in a simplified, controlled bilayer system |

**Example:**

Doxorubicin, a chemotherapy agent, is formulated in liposomal form (e.g., pegylated liposomal doxorubicin) to reduce cardiotoxicity compared to the free drug, by altering the drug's pharmacokinetic distribution and reducing accumulation in cardiac tissue. [Inference] The precise degree of toxicity reduction and efficacy trade-offs are drug- and formulation-specific and are established through clinical pharmacology data rather than the structural principle alone.

### Structural Comparison

| Property | Micelle | Bilayer (planar) | Liposome |
| --- | --- | --- | --- |
| Favored lipid shape | Cone (single tail) | Cylinder (two tails) | Cylinder (two tails) |
| Interior | Solid hydrophobic core | N/A (extended sheet) | Aqueous compartment |
| Encloses aqueous space | No | No (unless closed) | Yes |
| Typical size | ~5–100 nm | Variable/extended | ~20 nm to several micrometers |
| Biological/applied example | Bile salt micelles, detergents | Plasma membrane | Drug delivery vesicles, model membranes |

### Formation Conditions Summary

- **Micelles** form above the critical micelle concentration (CMC), a threshold specific to each amphipathic molecule's structure
- **Bilayers/liposomes** form when two-tailed amphipathic lipids are hydrated in excess water; mechanical agitation (e.g., sonication, extrusion through defined pore-size membranes) is commonly used experimentally to control liposome size and lamellarity
- [Unverified] Precise laboratory protocols for liposome size control (extrusion pore size, sonication duration) are method-dependent and are typically detailed in specialized biophysical/pharmaceutical methods literature rather than general biology coursework

**Related Topics:**

- Critical Micelle Concentration and Surfactant Behavior
- Bile Acid Function in Lipid Digestion
- Liposomal Drug Delivery Systems and Lipid Nanoparticles
- Membrane Model Systems for Biophysical Research
- Fluid Mosaic Model and Membrane Protein Incorporation
- mRNA Vaccine Lipid Nanoparticle Technology