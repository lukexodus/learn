## Phospholipids and Amphipathic Behavior

### Definition and General Structure

Phospholipids are amphipathic lipid molecules that form the structural basis of biological membranes. Each molecule contains a hydrophilic ("water-loving") head group and hydrophobic ("water-fearing") fatty acid tails, joined through a glycerol or sphingosine backbone.

**Key Points:**

- Amphipathic (also "amphiphilic") means possessing both polar and nonpolar regions within the same molecule
- This dual character is the defining property that drives spontaneous membrane formation in aqueous environments
- Most phospholipids are glycerophospholipids, built on a glycerol backbone; sphingolipids use sphingosine instead

### Glycerophospholipid Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 280" font-family="Helvetica, Arial, sans-serif">
<text x="20" y="20" font-size="13" font-weight="bold">Glycerophospholipid Structure (svg_diagram)</text>

<circle cx="90" cy="70" r="30" fill="none" stroke="black" stroke-width="2" />
<text x="60" y="75" font-size="10">Head Group</text>
<text x="55" y="90" font-size="9">(polar, hydrophilic)</text>

<line x1="90" y1="100" x2="90" y2="130" stroke="black" stroke-width="2" />
<text x="100" y="120" font-size="10">Phosphate (P)</text>

<line x1="90" y1="130" x2="90" y2="160" stroke="black" stroke-width="2" />
<text x="100" y="155" font-size="10">Glycerol</text>

<line x1="90" y1="160" x2="90" y2="185" stroke="black" stroke-width="2" />
<line x1="90" y1="185" x2="220" y2="185" stroke="black" stroke-width="2" stroke-dasharray="5,3" />
<line x1="90" y1="185" x2="90" y2="210" stroke="black" stroke-width="2" />
<line x1="90" y1="210" x2="220" y2="235" stroke="black" stroke-width="2" stroke-dasharray="5,3" />

<text x="230" y="190" font-size="9">Fatty Acid Tail 1 (saturated)</text>

<text x="230" y="240" font-size="9">Fatty Acid Tail 2 (unsaturated, kinked)</text>

<text x="20" y="270" font-size="10">Tails: nonpolar, hydrophobic hydrocarbon chains</text>

</svg>

**Structural components:**

1. **Glycerol backbone** — 3-carbon scaffold
2. **Two fatty acid tails** — esterified at sn-1 and sn-2 positions; sn-2 is often unsaturated
3. **Phosphate group** — esterified at the sn-3 position, bearing a negative charge
4. **Head group** — attached to the phosphate, determines the specific phospholipid class

### Major Phospholipid Classes by Head Group

| Head Group | Phospholipid | Charge at Physiological pH | Notable Location/Function |
| --- | --- | --- | --- |
| Choline | Phosphatidylcholine (PC) | Neutral (zwitterionic) | Most abundant membrane phospholipid; outer leaflet |
| Ethanolamine | Phosphatidylethanolamine (PE) | Neutral (zwitterionic) | Inner leaflet; cone shape aids membrane curvature |
| Serine | Phosphatidylserine (PS) | Negative | Inner leaflet normally; externalization signals apoptosis |
| Inositol | Phosphatidylinositol (PI) | Negative | Precursor for signaling molecules (PIP₂, IP₃, DAG) |
| — | Phosphatidic acid (PA) | Negative | Biosynthetic intermediate; signaling |

### Amphipathic Behavior in Water

When phospholipids are introduced into an aqueous environment, the hydrophobic effect drives spontaneous self-assembly to minimize contact between nonpolar tails and water.

**Key Points:**

- Hydrophilic head groups orient outward, interacting with water via hydrogen bonding
- Hydrophobic tails cluster inward, shielded from water
- This self-assembly is thermodynamically favorable — driven primarily by an increase in entropy of surrounding water molecules (the hydrophobic effect), not by strong attractive forces between tails
- [Inference] The process is generally described as spontaneous and does not require energy input once phospholipid concentration exceeds the critical micelle concentration (CMC)

### Resulting Structures

Depending on molecular geometry (shape of head group relative to tail volume) and concentration, phospholipids assemble into distinct structures:

```mermaid
flowchart TD
    A[Phospholipid in Water] --> B{Molecular Shape}
    B -->|Cylindrical: PC-type| C[Bilayer]
    B -->|Cone-shaped: single-tail lipids| D[Micelle]
    C --> E[Liposome: closed bilayer vesicle]
    D --> F[Spherical micelle: tails inward, heads outward]
```

- **Micelle:** small spherical structure; typically formed by single-tailed amphipathic lipids (e.g., fatty acid soaps, lysophospholipids) with cone-shaped geometry; hydrophobic tails point inward with no interior aqueous space
- **Bilayer (lipid bilayer):** two-layered sheet with tails facing each other in the interior and heads facing the aqueous environment on both sides; favored by cylindrically-shaped phospholipids with two tails (e.g., PC, PE)
- **Liposome:** a bilayer that closes upon itself into a spherical vesicle, enclosing an aqueous interior — used experimentally and clinically as drug delivery vehicles

### The Lipid Bilayer as Membrane Foundation

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 220" font-family="Helvetica, Arial, sans-serif">
<text x="20" y="20" font-size="13" font-weight="bold">Lipid Bilayer Cross-Section (svg_diagram)</text>

<circle cx="60" cy="50" r="12" fill="none" stroke="black" stroke-width="2" />
<circle cx="110" cy="50" r="12" fill="none" stroke="black" stroke-width="2" />
<circle cx="160" cy="50" r="12" fill="none" stroke="black" stroke-width="2" />
<circle cx="210" cy="50" r="12" fill="none" stroke="black" stroke-width="2" />
<circle cx="260" cy="50" r="12" fill="none" stroke="black" stroke-width="2" />

<line x1="60" y1="62" x2="60" y2="100" stroke="black" stroke-width="1.5" />
<line x1="110" y1="62" x2="110" y2="100" stroke="black" stroke-width="1.5" />
<line x1="160" y1="62" x2="160" y2="100" stroke="black" stroke-width="1.5" />
<line x1="210" y1="62" x2="210" y2="100" stroke="black" stroke-width="1.5" />
<line x1="260" y1="62" x2="260" y2="100" stroke="black" stroke-width="1.5" />

<line x1="60" y1="100" x2="60" y2="138" stroke="black" stroke-width="1.5" />
<line x1="110" y1="100" x2="110" y2="138" stroke="black" stroke-width="1.5" />
<line x1="160" y1="100" x2="160" y2="138" stroke="black" stroke-width="1.5" />
<line x1="210" y1="100" x2="210" y2="138" stroke="black" stroke-width="1.5" />
<line x1="260" y1="100" x2="260" y2="138" stroke="black" stroke-width="1.5" />

<circle cx="60" cy="150" r="12" fill="none" stroke="black" stroke-width="2" />
<circle cx="110" cy="150" r="12" fill="none" stroke="black" stroke-width="2" />
<circle cx="160" cy="150" r="12" fill="none" stroke="black" stroke-width="2" />
<circle cx="210" cy="150" r="12" fill="none" stroke="black" stroke-width="2" />
<circle cx="260" cy="150" r="12" fill="none" stroke="black" stroke-width="2" />

<text x="290" y="55" font-size="10">Polar heads (outer, face water)</text>

<text x="290" y="105" font-size="10">Nonpolar tails (interior, hydrophobic core)</text>

<text x="290" y="155" font-size="10">Polar heads (inner, face water)</text>

<text x="20" y="190" font-size="10">~5 nm hydrophobic core excludes water and water-soluble solutes</text>

</svg>

**Key Points:**

- The bilayer forms a semipermeable barrier: small nonpolar molecules (O₂, CO₂) and small uncharged polar molecules (water, to a limited degree) can cross by simple diffusion
- Charged ions and large polar molecules (glucose, amino acids) cannot cross the hydrophobic core unaided and require transport proteins
- Bilayers are fluid, not static — described by the fluid mosaic model (Singer & Nicolson, 1972), with lipids and proteins capable of lateral diffusion within the plane of the membrane

### Membrane Fluidity Factors

| Factor | Effect on Fluidity |
| --- | --- |
| Unsaturated fatty acid tails (cis double bonds) | Increases fluidity (kinks prevent tight packing) |
| Saturated fatty acid tails | Decreases fluidity (tighter packing) |
| Shorter fatty acid chains | Increases fluidity (less van der Waals interaction) |
| Cholesterol (in animal membranes) | Modulates fluidity — buffers it, restricting fluidity at high temperatures and preventing rigidity at low temperatures |
| Temperature | Higher temperature increases fluidity |

### Membrane Asymmetry

Phospholipid distribution between the two bilayer leaflets is not random and is actively maintained:

- **Outer leaflet (extracellular-facing):** enriched in phosphatidylcholine (PC) and sphingomyelin
- **Inner leaflet (cytoplasm-facing):** enriched in phosphatidylethanolamine (PE) and phosphatidylserine (PS)
- Maintained by ATP-dependent enzymes: **flippases** (move phospholipids from outer to inner leaflet), **floppases** (inner to outer), and **scramblases** (bidirectional, non-selective, activated in specific signaling contexts)

**Example:**

During apoptosis (programmed cell death), scramblase activity increases and flippase activity is inhibited, causing phosphatidylserine to move from the inner to the outer leaflet. This externalized PS acts as an "eat-me" signal recognized by phagocytic cells such as macrophages.

### Amphipathic Behavior Beyond Membranes

- **Emulsification:** phospholipids (e.g., lecithin, a mixture rich in PC) act as emulsifiers, stabilizing droplets of nonpolar lipid within an aqueous environment — relevant in bile function, where phospholipids and bile salts emulsify dietary fats in the small intestine
- **Surfactants:** pulmonary surfactant (containing dipalmitoylphosphatidylcholine, DPPC) reduces surface tension at the air-liquid interface in alveoli, preventing alveolar collapse
- **Detergents and micelle formation:** amphipathic detergent molecules solubilize membrane proteins for laboratory extraction by forming micelles around hydrophobic protein domains

### Comparison: Micelle vs. Bilayer

| Property | Micelle | Bilayer |
| --- | --- | --- |
| Typical lipid shape | Cone (single tail, large head) | Cylinder (two tails, comparable head/tail cross-section) |
| Interior | Solid hydrophobic core, no water | Hydrophobic core, no water |
| Aqueous compartment | None | Can enclose aqueous space (as liposome) |
| Common examples | Fatty acid soaps, bile salts, detergents | Cell membranes, PC/PE-rich assemblies |

**Next Steps:**

- Fluid Mosaic Model and Membrane Proteins
- Cholesterol's Role in Membrane Fluidity
- Membrane Transport Mechanisms (Passive vs. Active)
- Sphingolipids and Glycolipids
- Signal Transduction via Phosphoinositides (PIP₂/IP₃/DAG)
- Apoptosis Signaling and Phosphatidylserine Externalization