## Tight Junctions

### Overview

Tight junctions (zonulae occludentes) are the most apical intercellular junctions in polarized epithelial and endothelial cells, forming a regulated paracellular diffusion barrier while simultaneously maintaining cell polarity by restricting the lateral diffusion of membrane components between apical and basolateral domains.

- **Barrier function**: Regulates paracellular passage of ions, solutes, and water.
- **Fence function**: Maintains membrane protein/lipid asymmetry between apical and basolateral domains.

### Structural Organization

#### Strand Architecture

**Key Points**

- Tight junctions appear on freeze-fracture electron microscopy as an anastomosing network of intramembranous strands encircling the apical-most portion of the lateral membrane, forming the zonula occludens (a continuous, belt-like structure just apical to the adherens junction).
- Each strand is formed by rows of transmembrane proteins whose extracellular domains meet and interlock with corresponding strands on the adjacent cell membrane, occluding the intercellular space.
- Strand number and complexity correlate with barrier "tightness": epithelia requiring high-resistance barriers (e.g., renal distal tubule) have more numerous, complex strands than "leaky" epithelia (e.g., renal proximal tubule, small intestine).

#### Transmembrane Components

| Protein Family | Representative Members | Function |
| --- | --- | --- |
| Claudins | Claudin-1 through -27 (tissue-specific combinations) | Primary determinants of paracellular permeability and ion selectivity; form the backbone of tight junction strands |
| Occludin | Single gene | Structural/regulatory component; modulates barrier stability, not essential for basic strand formation |
| Junctional adhesion molecules (JAMs) | JAM-A, -B, -C | Immunoglobulin-superfamily proteins; regulate junction assembly and leukocyte transmigration |
| Tricellulin | Single gene | Specialized sealing at tricellular junctions (where three cells meet) |

**Key Points**

- Claudins are now understood to be the principal determinants of both the presence of strands and their ion selectivity: different claudin family members create pores with distinct charge and size selectivity, allowing tissue-specific paracellular transport properties (e.g., claudin-2 forms cation-selective, water-permeable pores in leaky epithelia such as renal proximal tubule).
- Claudin extracellular loops mediate both cis (same-membrane) and trans (opposing-membrane) interactions, analogous conceptually to cadherin cis/trans interactions, though the underlying structural mechanism is distinct (non-Ca²⁺-dependent, β-sheet-based extracellular domain interactions).

#### Cytoplasmic Scaffold

- **ZO-1, ZO-2, ZO-3** (zonula occludens proteins): PDZ-domain-containing scaffold proteins that bind the cytoplasmic tails of claudins, occludin, and JAMs, and link the complex to the underlying perijunctional actin ring.
- This actin linkage allows tight junctions, like adherens junctions, to participate in coordinated cytoskeletal tension and mechanotransduction across epithelial sheets.

```mermaid
flowchart TD
    A[Claudin extracellular loops] -->|cis-oligomerization| B[Claudin strand within one membrane]
    B -->|trans-interaction with opposing cell| C[Paired strands seal paracellular space]
    D[Occludin] --> C
    E[JAMs] --> C
    C --> F[ZO-1/ZO-2/ZO-3 bind cytoplasmic tails]
    F --> G[Linkage to perijunctional actin ring]
    G --> H[Mature Tight Junction - Zonula Occludens]
    H --> I[Paracellular barrier + apical-basolateral fence function]
```

### The Two Core Functions

#### Barrier (Gate) Function

**Key Points**

- Tight junctions regulate paracellular transport — movement of solutes and water through the space between cells, as opposed to transcellular transport through the cells themselves.
- Paracellular permeability has two definable pathways: a high-capacity, charge-selective **pore pathway** (mediated by specific claudin channel-forming pores) for small ions/solutes, and a low-capacity **leak pathway** for larger solutes, thought to reflect transient strand discontinuities.
- Transepithelial electrical resistance (TEER) is commonly used experimentally as a functional readout of tight junction barrier integrity.

$$TEER = \frac{V}{I} \times A$$

where $V$ is transepithelial voltage, $I$ is applied current, and $A$ is membrane area.

#### Fence Function

**Key Points**

- Tight junctions form a physical boundary within the plane of the plasma membrane, preventing free lateral diffusion of apical membrane lipids/proteins into the basolateral domain and vice versa.
- This is essential for maintaining epithelial cell polarity, allowing distinct apical (e.g., microvilli, specific transporters) and basolateral (e.g., Na⁺/K⁺-ATPase) membrane domains required for vectorial transport processes (e.g., directional nutrient absorption in intestinal epithelium).

### Regulation of Tight Junction Permeability

**Example**

- **Physiological regulation**: Cytokines (e.g., IFN-γ, TNF-α) can modulate claudin expression and junction assembly, altering barrier properties during inflammation.
- **Zonula occludens toxin (Zot)**: A *Vibrio cholerae*-derived toxin that reversibly increases intestinal paracellular permeability by disassembling tight junction protein complexes — the physiological basis for the human protein zonulin, which shares functional homology and has been studied in the context of intestinal permeability regulation. [Unverified: the precise physiological role and clinical significance of zonulin-mediated permeability regulation in specific disease contexts remains debated in the literature.]
- **Rho GTPase/actomyosin contractility**: Myosin light chain kinase (MLCK)-mediated contraction of the perijunctional actin ring can transiently increase paracellular permeability, a mechanism implicated in cytokine-driven intestinal barrier dysfunction.

### Comparative Diagram: Apical Junctional Complex Organization (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380">
<text x="350" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Apical Junctional Complex Organization (svg_diagram)</text>


<text x="350" y="55" font-size="11" text-anchor="middle" fill="#555">Apical surface (lumen)</text>

<line x1="100" y1="65" x2="600" y2="65" stroke="#999" stroke-width="2" stroke-dasharray="3,3" />


<line x1="280" y1="70" x2="280" y2="340" stroke="#999" stroke-width="4" />
<line x1="420" y1="70" x2="420" y2="340" stroke="#999" stroke-width="4" />

<rect x="270" y="75" width="160" height="25" fill="#c0392b" opacity="0.15" />
<line x1="280" y1="85" x2="420" y2="85" stroke="#c0392b" stroke-width="4" />
<text x="480" y="90" font-size="11" fill="#c0392b" font-weight="bold">Tight Junction</text>
<text x="480" y="103" font-size="9" fill="#c0392b">(claudins, occludin, ZO proteins)</text>

<rect x="270" y="120" width="160" height="25" fill="#1f4e8c" opacity="0.15" />
<line x1="280" y1="132" x2="420" y2="132" stroke="#1f4e8c" stroke-width="4" />
<text x="480" y="137" font-size="11" fill="#1f4e8c" font-weight="bold">Adherens Junction</text>
<text x="480" y="150" font-size="9" fill="#1f4e8c">(E-cadherin, catenins)</text>

<circle cx="300" cy="200" r="8" fill="#8e44ad" />
<circle cx="400" cy="200" r="8" fill="#8e44ad" />
<text x="480" y="205" font-size="11" fill="#8e44ad" font-weight="bold">Desmosome</text>
<text x="480" y="218" font-size="9" fill="#8e44ad">(desmoglein/desmocollin, keratin IF)</text>

<rect x="285" y="260" width="130" height="15" fill="#2ca02c" opacity="0.2" />
<text x="480" y="272" font-size="11" fill="#2ca02c" font-weight="bold">Gap Junction</text>
<text x="480" y="285" font-size="9" fill="#2ca02c">(connexins - not covered here)</text>

<text x="350" y="360" font-size="11" text-anchor="middle" fill="#555">Basolateral direction</text>

</svg>

### Functional Comparison with Other Junction Types

| Junction Type | Cytoskeletal Link | Primary Function | Key Proteins |
| --- | --- | --- | --- |
| Tight junction | Actin (perijunctional ring) | Paracellular barrier + polarity fence | Claudins, occludin, ZO-1/2/3 |
| Adherens junction | Actin | Mechanical cell-cell cohesion | E-cadherin, catenins |
| Desmosome | Intermediate filaments | High mechanical resilience | Desmoglein/desmocollin, desmoplakin |
| Gap junction | None (channel-forming) | Direct cytoplasmic communication | Connexins |

### Clinical Correlations

**Example**

- **Claudin-16 (paracellin-1) mutations**: Cause familial hypomagnesemia with hypercalciuria and nephrocalcinosis (FHHNC), reflecting claudin-16's specific role in paracellular Mg²⁺/Ca²⁺ reabsorption in the thick ascending limb of the loop of Henle.
- **Claudin-1 mutations**: Cause neonatal ichthyosis-sclerosing cholangitis syndrome, reflecting claudin-1's role in epidermal and biliary epithelial barrier function.
- **Infectious disease exploitation**: Hepatitis C virus uses claudin-1 as a co-receptor for hepatocyte entry; *Clostridium perfringens* enterotoxin binds specific claudins to disrupt intestinal tight junctions.
- **Inflammatory bowel disease**: Altered claudin expression patterns (e.g., increased claudin-2, decreased claudin-3/-5/-8) and cytokine-driven barrier dysfunction are implicated in intestinal permeability changes observed in IBD. [Inference] Whether increased intestinal permeability is a primary driver versus a consequence of mucosal inflammation in IBD remains an area of ongoing investigation.

### Conclusion

Tight junctions constitute the apical-most intercellular junctional complex in polarized epithelia and endothelia, built primarily from claudin family proteins that determine both the physical sealing of the paracellular space and its selective ion/solute permeability. Anchored to the actin cytoskeleton via ZO scaffold proteins, tight junctions serve the dual role of regulated paracellular gatekeeping and maintenance of membrane polarity, and their dysregulation contributes to a range of renal, dermatologic, infectious, and inflammatory conditions.

**Related Topics**

- Gap junctions and connexin-mediated intercellular communication
- Epithelial cell polarity establishment (Par/Crumbs/Scribble complexes)
- Blood-brain barrier tight junction specialization
- Claudin-based paracellular ion channel selectivity
- Intestinal barrier function and inflammatory bowel disease
- Basement membrane and hemidesmosome anchorage
- Apical junctional complex assembly during epithelial polarization