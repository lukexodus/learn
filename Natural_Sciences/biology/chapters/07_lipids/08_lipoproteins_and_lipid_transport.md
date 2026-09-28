## Lipoproteins and Lipid Transport


### The Transport Problem: Lipid Insolubility in Plasma

Triglycerides, cholesterol, and cholesteryl esters are hydrophobic and cannot dissolve or travel freely in aqueous blood plasma. Lipoproteins solve this problem by packaging lipids into spherical particles with a hydrophilic exterior compatible with the aqueous plasma environment.

**Key Points:**

- Lipoproteins are macromolecular complexes of lipids and specialized proteins called apolipoproteins
- Apolipoproteins serve structural, solubilizing, enzyme-activating, and receptor-recognition roles
- Lipoprotein classes are distinguished by their density, which reflects their relative proportions of lipid (lower density) versus protein (higher density)

### General Lipoprotein Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 260" font-family="Helvetica, Arial, sans-serif">
<text x="20" y="20" font-size="13" font-weight="bold">Lipoprotein Particle Structure (svg_diagram)</text>
<circle cx="300" cy="140" r="100" fill="none" stroke="black" stroke-width="2" />
<circle cx="300" cy="140" r="70" fill="none" stroke="black" stroke-width="1" stroke-dasharray="3,3" />

<text x="250" y="140" font-size="10">Core:</text>

<text x="230" y="155" font-size="9">Triglycerides +</text>

<text x="230" y="170" font-size="9">Cholesteryl esters</text>

<text x="230" y="185" font-size="9">(neutral lipids)</text>


<circle cx="300" cy="40" r="6" fill="none" stroke="black" stroke-width="1.5" />
<circle cx="380" cy="70" r="6" fill="none" stroke="black" stroke-width="1.5" />
<circle cx="220" cy="70" r="6" fill="none" stroke="black" stroke-width="1.5" />
<circle cx="380" cy="210" r="6" fill="none" stroke="black" stroke-width="1.5" />
<circle cx="220" cy="210" r="6" fill="none" stroke="black" stroke-width="1.5" />
<circle cx="300" cy="240" r="6" fill="none" stroke="black" stroke-width="1.5" />

<text x="410" y="100" font-size="9">Surface: phospholipid</text>

<text x="410" y="112" font-size="9">monolayer + free cholesterol</text>


<path d="M 220 70 Q 180 50 160 80" fill="none" stroke="black" stroke-width="2" />
<text x="60" y="70" font-size="9">Apolipoprotein</text>
<text x="60" y="82" font-size="9">(surface-embedded)</text>

<text x="20" y="250" font-size="10">Single phospholipid layer (not a bilayer) surrounds a neutral lipid core</text>

</svg>

**Key Points:**

- The outer shell is a single phospholipid monolayer (not a bilayer), with polar head groups facing outward toward plasma and hydrophobic tails facing the particle's interior
- Free (unesterified) cholesterol is interspersed within the surface monolayer
- The hydrophobic core contains triglycerides and cholesteryl esters (cholesterol esterified to a fatty acid, which is more hydrophobic than free cholesterol)
- Apolipoproteins are embedded in or associated with the surface monolayer

### Classification by Density

| Lipoprotein | Density | Primary Lipid Cargo | Major Apolipoproteins | Origin |
| --- | --- | --- | --- | --- |
| Chylomicrons | Lowest (~0.93 g/mL) | Dietary triglycerides | ApoB-48, ApoC-II, ApoE | Intestine |
| VLDL | Very low (~0.95–1.006 g/mL) | Endogenous triglycerides | ApoB-100, ApoC-II, ApoE | Liver |
| IDL | Intermediate (~1.006–1.019 g/mL) | Triglycerides + cholesteryl esters | ApoB-100, ApoE | VLDL remnant |
| LDL | Low (~1.019–1.063 g/mL) | Cholesteryl esters | ApoB-100 | IDL remnant |
| HDL | High (~1.063–1.210 g/mL) | Cholesteryl esters (acquired) | ApoA-I, ApoA-II | Liver, intestine |

**Key Points:**

- Density is inversely related to lipid-to-protein ratio: particles with more lipid and less protein float at lower density (e.g., chylomicrons), while protein-rich particles are denser (e.g., HDL)
- This density-based classification is the basis for laboratory separation via ultracentrifugation

### Apolipoprotein Functions

| Apolipoprotein | Associated Particle(s) | Function |
| --- | --- | --- |
| ApoB-48 | Chylomicrons | Structural component; synthesized via intestinal mRNA editing of the ApoB gene |
| ApoB-100 | VLDL, IDL, LDL | Structural component; ligand recognized by the LDL receptor |
| ApoC-II | Chylomicrons, VLDL | Activates lipoprotein lipase (LPL) |
| ApoE | Chylomicron remnants, VLDL, IDL | Ligand for hepatic remnant receptor uptake |
| ApoA-I | HDL | Activates lecithin-cholesterol acyltransferase (LCAT); structural component of HDL |

### Exogenous Lipid Transport Pathway (Dietary Fat)

```mermaid
flowchart TD
    A[Dietary Fat] --> B[Intestinal Absorption]
    B --> C[Chylomicron Assembly - ApoB-48]
    C --> D[Lymphatic System]
    D --> E[Bloodstream]
    E -->|Lipoprotein Lipase, activated by ApoC-II| F[Peripheral Tissue Uptake: Muscle, Adipose]
    F --> G[Chylomicron Remnant]
    G -->|ApoE-mediated uptake| H[Liver]
```

**Key Points:**

- Dietary triglycerides are packaged into chylomicrons within intestinal enterocytes and secreted into the lymphatic system, bypassing the liver initially and entering the bloodstream via the thoracic duct
- In peripheral capillaries, lipoprotein lipase (LPL), anchored to capillary endothelium and activated by ApoC-II, hydrolyzes chylomicron triglycerides, releasing free fatty acids for tissue uptake (muscle for oxidation, adipose for storage)
- The resulting cholesterol-enriched chylomicron remnant is cleared by the liver via ApoE-mediated receptor recognition

### Endogenous Lipid Transport Pathway (Hepatic Lipids)

```mermaid
flowchart TD
    A[Liver: Synthesized Triglycerides + Cholesterol] --> B[VLDL Assembly - ApoB-100]
    B --> C[Bloodstream]
    C -->|Lipoprotein Lipase| D[Peripheral Tissue Uptake]
    D --> E[IDL]
    E -->|Partial hepatic uptake via ApoE| F[Liver]
    E -->|Further triglyceride removal, Hepatic Lipase| G[LDL]
    G -->|LDL Receptor, ApoB-100 recognition| H[Peripheral Tissue and Liver Uptake]
```

**Key Points:**

- The liver assembles VLDL particles (carrying ApoB-100) to export endogenously synthesized triglycerides to peripheral tissues
- As VLDL loses triglyceride content via LPL action, it is progressively converted to IDL, then further processed by hepatic lipase to become LDL, which is enriched in cholesteryl esters
- LDL particles are cleared from circulation via receptor-mediated endocytosis, primarily through the LDL receptor, which recognizes ApoB-100

### LDL Receptor-Mediated Endocytosis

1. LDL particle binds the LDL receptor on the cell surface (clathrin-coated pit region)
2. The receptor-LDL complex is internalized via endocytosis, forming an endosome
3. Acidification of the endosome causes the LDL particle to dissociate from the receptor
4. The receptor recycles back to the cell surface; the LDL particle is delivered to the lysosome, where cholesteryl esters are hydrolyzed to free cholesterol
5. Released free cholesterol downregulates HMG-CoA reductase and LDL receptor expression via the SREBP pathway (feedback regulation), and can be used for membrane synthesis or steroid hormone production

### Reverse Cholesterol Transport (HDL Pathway)

HDL performs the physiologically protective function of transporting excess cholesterol from peripheral tissues back to the liver.

**Key Points:**

- Nascent (discoidal) HDL is secreted by the liver and intestine, containing primarily ApoA-I and phospholipid with little cholesterol
- ABCA1 transporters on peripheral cells (including macrophages) efflux free cholesterol and phospholipid onto nascent HDL
- Lecithin-cholesterol acyltransferase (LCAT), activated by ApoA-I, esterifies free cholesterol on the HDL surface to cholesteryl esters, which migrate into the particle core — converting discoidal HDL into mature spherical HDL
- Mature HDL delivers cholesteryl esters to the liver directly (via the scavenger receptor SR-BI) or indirectly by transferring cholesteryl esters to VLDL/LDL in exchange for triglycerides, mediated by cholesteryl ester transfer protein (CETP)

```mermaid
flowchart LR
    A[Peripheral Tissue/Macrophage Cholesterol] -->|ABCA1 efflux| B[Nascent HDL - ApoA-I]
    B -->|LCAT esterification| C[Mature Spherical HDL]
    C -->|SR-BI uptake| D[Liver]
    C -->|CETP exchange| E[VLDL/LDL]
```

### Clinical Significance

- **Atherosclerosis risk:** elevated LDL cholesterol promotes lipid deposition and oxidative modification within arterial intima, triggering macrophage foam cell formation and plaque development; elevated HDL is generally associated with reduced risk, reflecting its role in reverse cholesterol transport
- **Familial hypercholesterolemia:** LDL receptor mutations impair receptor-mediated LDL clearance, causing markedly elevated plasma LDL and early cardiovascular disease
- **Familial chylomicronemia / LPL deficiency:** loss of functional lipoprotein lipase (or its activator ApoC-II) prevents chylomicron and VLDL triglyceride hydrolysis, causing severe hypertriglyceridemia
- **Statins:** as covered in Sterols and Cholesterol, reduce hepatic cholesterol synthesis, upregulating LDL receptor expression and increasing LDL clearance
- [Unverified] The precise atheroprotective mechanisms of HDL beyond reverse cholesterol transport (e.g., antioxidant and anti-inflammatory properties) remain subjects of ongoing research, and clinical trials raising HDL pharmacologically have not consistently shown reduced cardiovascular events

### Comparison of Major Lipoprotein Classes

| Property | Chylomicrons | VLDL | LDL | HDL |
| --- | --- | --- | --- | --- |
| Main cargo | Dietary triglycerides | Endogenous triglycerides | Cholesteryl esters | Cholesteryl esters (acquired) |
| Density | Lowest | Very low | Low | High |
| Key apolipoprotein | ApoB-48 | ApoB-100 | ApoB-100 | ApoA-I |
| Clinical shorthand | — | — | "Bad cholesterol" | "Good cholesterol" |
| Direction of cholesterol flow | Liver-bound (remnants) | Liver to periphery | Liver to periphery | Periphery to liver |

**Related Topics:**

- Atherosclerosis Pathophysiology and Foam Cell Formation
- LDL Receptor Structure and Familial Hypercholesterolemia
- Lipoprotein Lipase Regulation and Genetic Deficiencies
- HDL Function and Cardiovascular Risk Assessment
- Apolipoprotein Genetics and Cardiovascular Disease Risk
- Statin Pharmacology and LDL Receptor Upregulation