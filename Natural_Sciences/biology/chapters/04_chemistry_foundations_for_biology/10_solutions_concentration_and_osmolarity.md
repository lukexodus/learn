## Solutions, Concentration, and Osmolarity


### Overview

Solutions are homogeneous mixtures of a solute dissolved in a solvent. In biological systems, water is the near-universal solvent, and the concentration of dissolved solutes governs critical processes including diffusion, osmosis, membrane transport, and cellular homeostasis.

### Basic Solution Terminology

- **Solvent**: the substance present in greater quantity that dissolves the solute (typically water in biological contexts, making solutions "aqueous")
- **Solute**: the substance dissolved in the solvent
- **Solubility**: the maximum amount of solute that can dissolve in a given amount of solvent at a specified temperature
- **Hydrophilic** solutes ("water-loving") dissolve readily in water due to polar or charged character (e.g., ions, sugars)
- **Hydrophobic** solutes ("water-fearing") do not dissolve well in water due to nonpolar character (e.g., lipids)

### Measures of Concentration

**Molarity (M)** expresses concentration as moles of solute per liter of solution:

$$M = \frac{\text{moles of solute}}{\text{liters of solution}}$$

**Example**

Dissolving 1 mole of glucose ($\text{C}_6\text{H}_{12}\text{O}_6$, molar mass ≈ 180 g/mol) in enough water to make 1 liter of solution produces a 1 M glucose solution.

**Molality (m)** expresses concentration as moles of solute per kilogram of solvent (rather than total solution volume), useful when temperature-related volume changes must be avoided:

$$m = \frac{\text{moles of solute}}{\text{kilograms of solvent}}$$

**Percent concentration (% w/v or % v/v)** expresses mass or volume of solute per 100 units of solution, common in clinical and laboratory contexts (e.g., a 0.9% saline solution).

**Key Points**

- Molarity is temperature-dependent (volume changes slightly with temperature); molality is not, since mass is temperature-independent
- Biological reagent concentrations are most often expressed in molarity for consistency in reaction stoichiometry

### Osmolarity and Osmotic Concentration

**Osmolarity** measures the total concentration of all osmotically active solute particles in a solution, expressed as osmoles per liter (Osm/L or mOsm/L for the more common millimolar range in biology). Unlike molarity, osmolarity accounts for the fact that some solutes dissociate into multiple particles in solution.

$$\text{Osmolarity} = M \times i$$

where $i$ is the **van't Hoff factor**, representing the number of particles a solute dissociates into.

**Example**

- 1 M glucose (does not dissociate): osmolarity = 1 Osm/L
- 1 M NaCl (dissociates into $\text{Na}^+$ and $\text{Cl}^-$): osmolarity = 2 Osm/L
- 1 M $\text{CaCl}_2$ (dissociates into $\text{Ca}^{2+}$ and 2 $\text{Cl}^-$): osmolarity = 3 Osm/L

### Osmosis

**Osmosis** is the net movement of water across a selectively permeable membrane from a region of lower solute concentration (higher water concentration) to a region of higher solute concentration (lower water concentration), driven by the tendency toward equilibrium.

**Key Points**

- Water moves down its own concentration gradient, which is inversely related to solute concentration
- Osmosis requires a selectively permeable membrane that allows water but restricts solute passage
- The osmotic pressure required to prevent net water movement is calculated as:

$$\pi = MRT$$

where $\pi$ is osmotic pressure, $M$ is molar concentration of solute particles, $R$ is the gas constant, and $T$ is absolute temperature.

### Tonicity and Cell Behavior

**Tonicity** describes the relative solute concentration of two solutions separated by a membrane, specifically in terms of its effect on cell volume through osmosis.

| Solution type | Solute concentration (external, relative to cell) | Effect on animal cell | Effect on plant cell |
| --- | --- | --- | --- |
| **Hypotonic** | Lower | Swells, may lyse | Swells, becomes turgid (wall prevents lysis) |
| **Isotonic** | Equal | No net change | No net change (flaccid) |
| **Hypertonic** | Higher | Shrinks (crenation) | Shrinks, plasmolysis (membrane pulls from wall) |

```mermaid
flowchart TD
    A[Cell placed in solution] --> B{Compare external vs internal solute concentration}
    B -- External lower: hypotonic --> C[Water enters cell, cell swells]
    B -- Equal: isotonic --> D[No net water movement]
    B -- External higher: hypertonic --> E[Water exits cell, cell shrinks]
```

**Key Points**

- Red blood cells lyse in hypotonic solutions and crenate in hypertonic solutions due to lack of a cell wall
- Plant cells rely on turgor pressure (from being in a hypotonic environment) to maintain structural rigidity; wilting occurs when plant cells lose turgor in hypertonic or dry conditions
- Isotonic saline (0.9% NaCl) is used medically to match blood plasma osmolarity, preventing damage to red blood cells during intravenous administration

### Osmoregulation in Organisms

Organisms actively regulate internal osmolarity to maintain homeostasis despite external osmotic challenges.

**Key Points**

- **Osmoconformers** (e.g., many marine invertebrates) match their internal osmolarity to that of their environment
- **Osmoregulators** (e.g., freshwater fish, mammals) actively maintain internal osmolarity different from their surroundings, expending energy to do so
- Freshwater fish are hypertonic relative to their environment and must actively excrete excess water and retain ions
- Marine bony fish are hypotonic relative to seawater and must actively drink water and excrete excess salt
- The mammalian kidney nephron uses osmotic gradients (e.g., the loop of Henle's countercurrent multiplier) to concentrate urine and conserve water

### Diagram: Osmosis Across a Selectively Permeable Membrane

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280">
<text x="320" y="24" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Osmosis Across a Membrane (svg_diagram)</text>
<rect x="60" y="60" width="220" height="180" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="170" y="50" font-size="12" text-anchor="middle" font-family="sans-serif">Low Solute (Hypotonic)</text>
<rect x="360" y="60" width="220" height="180" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="470" y="50" font-size="12" text-anchor="middle" font-family="sans-serif">High Solute (Hypertonic)</text>
<rect x="280" y="60" width="80" height="180" fill="#eeeeee" stroke="#333" stroke-width="2" stroke-dasharray="3,3" />
<text x="320" y="255" font-size="11" text-anchor="middle" font-family="sans-serif">Membrane</text>
<circle cx="100" cy="100" r="4" fill="#1565c0" />
<circle cx="130" cy="140" r="4" fill="#1565c0" />
<circle cx="90" cy="180" r="4" fill="#1565c0" />
<circle cx="150" cy="200" r="4" fill="#1565c0" />
<circle cx="400" cy="90" r="6" fill="#ef6c00" />
<circle cx="440" cy="120" r="6" fill="#ef6c00" />
<circle cx="410" cy="160" r="6" fill="#ef6c00" />
<circle cx="460" cy="190" r="6" fill="#ef6c00" />
<circle cx="520" cy="140" r="6" fill="#ef6c00" />
<circle cx="500" cy="210" r="6" fill="#ef6c00" />
<line x1="270" y1="150" x2="370" y2="150" stroke="#1565c0" stroke-width="3" marker-end="url(#arrow2)" />
<text x="320" y="140" font-size="11" text-anchor="middle" fill="#1565c0" font-family="sans-serif">Net water flow</text>
</svg>

### Common Misconceptions

- **Misconception**: Molarity and osmolarity are the same. **Reality**: Osmolarity accounts for dissociation into multiple particles; a 1 M solution of an ionic compound has a higher osmolarity than 1 Osm/L unless it is a non-dissociating solute like glucose.
- **Misconception**: Solutes "move" during osmosis. **Reality**: Osmosis specifically refers to water movement; solute movement (if it occurs) is governed by separate diffusion or active transport mechanisms depending on membrane permeability.
- **Misconception**: Isotonic means identical solute composition. **Reality**: Isotonic solutions have equal *total* osmotic concentration but may differ in the specific solutes present. [Inference — this distinction, while chemically accurate, depends on the specific membrane's permeability properties to individual solutes.]

**Related Topics**

- Diffusion and Membrane Transport
- Cell Membrane Structure (Fluid Mosaic Model)
- Active Transport and the Sodium-Potassium Pump
- Kidney Function and Osmoregulation
- Water Potential in Plants
- Acid-Base Chemistry and pH
- Colligative Properties of Solutions