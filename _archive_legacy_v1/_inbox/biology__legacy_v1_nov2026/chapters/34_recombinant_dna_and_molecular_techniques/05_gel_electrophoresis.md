## Gel Electrophoresis


### Overview

**Gel electrophoresis** is an analytical and preparative technique that separates charged macromolecules (nucleic acids, proteins) by migration through a porous gel matrix under an applied electric field. Separation depends on molecular size, shape, and charge, and on the pore structure of the gel. In molecular biology, gel electrophoresis is used to analyze restriction digests, verify PCR products, assess nucleic acid integrity, purify fragments for cloning, resolve proteins, and detect specific sequences through blotting.

**Key Points**

- Nucleic acids carry a uniform negative charge from their phosphate backbone, so they migrate toward the **anode (+)**. Their charge-to-mass ratio is roughly constant, so separation is driven mainly by **size** as the gel matrix sieves molecules.
- Smaller fragments move faster through the gel. Migration distance is approximately linear with the logarithm of fragment length within a gel's resolving range.
- **Agarose** gels resolve DNA from roughly 100 bp to over 20 kb in standard formats. **Polyacrylamide** gels resolve small fragments and proteins with single-nucleotide or single-protein resolution at appropriate concentrations.
- Detection relies on intercalating dyes, fluorescent stains, radiolabels, or protein stains, and results are compared against a **size standard (ladder)**.

---

### Physical Principles

#### Forces on a charged molecule

A molecule of net charge $q$ in an electric field of strength $E$ experiences an electrophoretic force $F_e = qE$. This is opposed by a frictional drag force $F_f = f v$, where $f$ is the frictional coefficient and $v$ is velocity. At steady state:

$$v = \frac{qE}{f}$$

The **electrophoretic mobility** is:

$$\mu = \frac{v}{E} = \frac{q}{f}$$

The electric field strength depends on applied voltage $V$ and electrode separation $d$:

$$E = \frac{V}{d}$$

This is why voltage settings for gels are often expressed as **volts per centimeter (V/cm)** of distance between electrodes, not simply total volts.

#### Relationship between size and migration

Within the resolving range of a gel, the distance migrated $D$ is approximately linear in $\log_{10}$ of fragment size:

$$D = a - b \log_{10}(L)$$

where $L$ is fragment length (bp), and $a$ and $b$ are constants fitted from the ladder bands.

**Example**

A ladder shows the 1000 bp band at 3.0 cm and the 100 bp band at 5.0 cm from the well. Fit the two-point line:

$$b = \frac{5.0 - 3.0}{\log_{10}(1000) - \log_{10}(100)} = \frac{2.0}{1} = 2.0\ \text{cm per decade}$$



$$a = 3.0 + 2.0 \times \log_{10}(1000) = 3.0 + 6.0 = 9.0$$

An unknown band migrates 4.0 cm:

$$\log_{10}(L) = \frac{9.0 - 4.0}{2.0} = 2.5 \quad\Rightarrow\quad L = 10^{2.5} \approx 316\ \text{bp}$$

**Output**

The unknown fragment is approximately 316 bp. In practice, a standard curve is fitted using several ladder bands, not two.

#### Factors affecting mobility

| Factor | Effect on migration |
| --- | --- |
| Fragment size | Larger fragments migrate more slowly |
| Gel concentration | Higher percentage gives smaller pores and better resolution of small fragments, but slower migration |
| Voltage | Higher voltage speeds migration but increases heating and band smearing |
| Buffer type and ionic strength | Affects conductivity, heating, and mobility |
| DNA conformation | Supercoiled, linear, and nicked circular forms of the same plasmid migrate differently |
| Presence of intercalating dye | Changes the effective charge and stiffness of DNA, slightly reducing mobility |
| Temperature | Higher temperature lowers buffer viscosity and increases mobility, but excessive heat can melt gels or denature DNA |
| Amount of DNA loaded | Overloading broadens or trails bands |

#### Large DNA and reptation

For linear DNA, small fragments pass through pores like beads. Large fragments behave as snakelike chains moving end-first, a process called **reptation**. Above roughly 20–50 kb under constant field, mobility becomes nearly independent of size, so standard agarose gels cannot resolve very large DNA. Resolution of such molecules requires periodic changes in field direction (see Pulsed-Field Gel Electrophoresis).

---

### Gel Matrices

#### Agarose

**Agarose** is a linear polysaccharide polymer extracted from seaweed, composed of repeating agarobiose units (alternating D-galactose and 3,6-anhydro-L-galactose). When heated in buffer and cooled, agarose forms a gel by hydrogen bonding, producing pores whose size decreases with increasing agarose concentration.

| Agarose concentration (w/v) | Approximate effective separation range for linear dsDNA |
| --- | --- |
| 0.5% | about 1–30 kb |
| 0.7% | about 0.8–12 kb |
| 1.0% | about 0.5–10 kb |
| 1.5% | about 0.2–3 kb |
| 2.0% | about 0.1–2 kb |
| 3.0% or higher (often high-resolution or NuSieve-type agarose) | about 0.05–1 kb |

[Inference] These ranges are approximate and vary by agarose grade, buffer, voltage, and run length. Manufacturer data should guide specific designs.

Types of agarose include standard (general-purpose), low-melting-point (gels at lower temperature, convenient for in-gel enzymatic reactions and recovery of DNA), and high-resolution grades (for small fragments).

#### Polyacrylamide

**Polyacrylamide** gels form through free-radical polymerization of acrylamide monomers cross-linked by *N,N′*-methylenebisacrylamide (bis-acrylamide). Polymerization is initiated by ammonium persulfate (APS) and catalyzed by TEMED.

Pore size depends on total monomer concentration (%T) and cross-linker ratio (%C):

$$\%T = \frac{(a + b)}{V} \times 100 \qquad \%C = \frac{b}{(a + b)} \times 100$$

where $a$ is grams of acrylamide, $b$ is grams of bis-acrylamide, and $V$ is the total volume in mL.

| Acrylamide % (nondenaturing, DNA) | Approximate resolving range |
| --- | --- |
| 3.5% | about 1000–2000 bp |
| 5% | about 80–500 bp |
| 8% | about 60–400 bp |
| 12% | about 40–200 bp |
| 20% | about 6–100 bp |

**Safety:** Unpolymerized acrylamide is a neurotoxin. Wear gloves and avoid inhaling powder. Polymerized gels are considerably less hazardous but should still be handled with gloves.

| Feature | Agarose | Polyacrylamide |
| --- | --- | --- |
| Pore size | Large, tunable | Small, finely tunable |
| Typical use | DNA/RNA fragments (hundreds of bp to tens of kb) | Small DNA/RNA (single-base resolution), proteins |
| Preparation | Melt and cool | Chemical polymerization, often with a casting apparatus |
| Toxicity of components | Low | Acrylamide monomer is toxic |
| Typical orientation | Horizontal submarine | Often vertical, but horizontal possible |

---

### Electrophoresis Buffers

| Buffer | Composition (typical) | Characteristics |
| --- | --- | --- |
| **TAE** | Tris, acetate, EDTA | Lower buffering capacity; fast migration of linear dsDNA; often better resolution of large DNA; preferred for recovery of DNA for enzymatic reactions; can become exhausted in prolonged runs |
| **TBE** | Tris, borate, EDTA | Higher buffering capacity; sharper bands for small fragments; slower migration; borate can inhibit some enzymes and can interact with agarose, so it is less ideal for DNA recovery |
| **SB / LB (sodium or lithium borate)** | Low-conductivity borate buffers | Allow high voltage and fast runs with less heat |
| **MOPS/formaldehyde (RNA)** | MOPS, sodium acetate, EDTA with formaldehyde in the gel | For denaturing RNA gels |
| **Tris-glycine (protein, Laemmli)** | Tris, glycine, SDS | Standard buffer for SDS-PAGE |

**Key Points**

- Always use the **same buffer** in the gel and the running tank. Mismatched buffers cause distortion and heating.
- The gel is submerged by a few millimeters of buffer in a submarine (horizontal) system.
- Reusing buffer many times depletes buffering capacity and shifts pH. Fresh buffer is recommended for important or long runs.

---

### Nucleic Acid Electrophoresis

#### Sample preparation

**Loading dye (6× typical)** contains:

- **Glycerol, Ficoll, or sucrose** to increase density so the sample sinks into the well.
- **Tracking dyes** (bromophenol blue, xylene cyanol FF, orange G) to visualize progress. These co-migrate with DNA of approximate sizes that depend on the gel concentration.
- **EDTA** (in some formulations) to chelate Mg²⁺ and stop enzymatic reactions.
- **SDS** (in some formulations) to dissociate protein-DNA complexes.

| Tracking dye | Approximate co-migration in 1% agarose (TAE) | Approximate co-migration in 2% agarose |
| --- | --- | --- |
| Bromophenol blue | about 300–500 bp | about 100–150 bp |
| Xylene cyanol FF | about 4000–5000 bp | about 1000–1500 bp |
| Orange G | about 50 bp or smaller | about 50 bp or smaller |

[Inference] Co-migration values are approximate and depend on buffer and gel conditions.

#### DNA stains and detection

| Stain | Mechanism | Detection | Notes |
| --- | --- | --- | --- |
| **Ethidium bromide (EtBr)** | Intercalates between base pairs | UV transillumination (about 300 nm), orange fluorescence | Classic stain; mutagenic; requires careful handling and waste disposal |
| **SYBR Safe / SYBR Green I** | Binds dsDNA (intercalation and minor-groove binding) | Blue-light or UV | Lower mutagenic risk than EtBr; widely used; more sensitive for some applications |
| **GelRed / GelGreen** | Cell-impermeant dyes | UV or blue light | Designed for reduced mutagenicity [Inference: safety profile depends on the regulatory assessment and manufacturer data] |
| **Methylene blue** | Binds nucleic acids | Visible light | Less sensitive but avoids UV exposure; suitable for DNA recovery |
| **Silver stain** | Silver ion reduction at nucleic acid or protein | Visible (brown/black bands) | Very sensitive; used for polyacrylamide gels |

**Safety and handling**

- Wear nitrile gloves when working with EtBr or any DNA stain.
- UV light damages eyes and skin. Use a UV-blocking face shield, and keep the transilluminator covered when on.
- **UV exposure damages DNA** by forming thymine dimers, which reduces cloning efficiency when recovering DNA from gels. Using blue-light transillumination or minimizing UV exposure time improves downstream success.
- Dispose of stained gels and buffer according to institutional hazardous waste guidelines.

#### Size standards (DNA ladders)

A DNA ladder is a mixture of DNA fragments of known sizes. Common types:

- **100 bp ladder** (for small fragments, such as PCR products and colony PCR)
- **1 kb ladder** (for larger fragments, such as plasmid digests)
- **Supercoiled ladder** (for plasmid size estimation)
- **Mass ladders** (include known masses per band for approximate quantification)

Ladders should be selected so their fragment sizes bracket the expected sizes of the samples.

#### Quantification by band intensity

Band intensity is roughly proportional to the mass of DNA, since intercalating dye binds in proportion to length (and therefore mass). Comparing a band to a mass-calibrated ladder band gives a rough estimate of quantity.

**Example**

A mass ladder specifies 100 ng for its 1000 bp band. A sample band of 1000 bp has about half the intensity of that ladder band.

$$m_{sample} \approx 0.5 \times 100\ \text{ng} = 50\ \text{ng}$$

**Output**

The sample contains approximately 50 ng of the 1000 bp fragment. Accurate quantification requires fluorometric or spectrophotometric assays.

---

### Protocol: Preparing and Running an Agarose Gel

**Example**

Goal: analyze a restriction digest of a plasmid on a 1% agarose gel.

1. **Weigh agarose.** For 50 mL of 1% gel, weigh 0.5 g agarose.
2. **Dissolve.** Add the agarose to 50 mL of 1× TAE in a flask (use a vessel at least 3–4 times the volume of liquid to prevent boil-over). Heat in a microwave in short intervals, swirling carefully, until the solution is completely clear with no visible particles. Use heat-resistant gloves, since superheated liquid can erupt.
3. **Cool and add stain.** Cool to approximately 50–60°C. Add a DNA stain according to the manufacturer's instructions (for example, a pre-cast stain, or a post-stain after the run).
4. **Cast.** Pour into a gel tray with a comb in place. Remove bubbles. Allow to solidify for about 20–30 min at room temperature.
5. **Set up.** Place the gel in the tank and cover with 1× TAE to a depth of several millimeters over the gel. Gently remove the comb.
6. **Load.** Mix each sample with 6× loading dye to 1× final concentration. Load a ladder in one lane and samples in the others. Typical loads are 10–20 µL for standard combs and about 50–500 ng of DNA per lane for good visualization of single bands.
7. **Run.** Connect the electrodes so that DNA runs from cathode (−, black) toward anode (+, red). A common rule is to run at about 5–10 V/cm of electrode spacing. Run until the tracking dye has migrated an appropriate distance, often about two-thirds to three-quarters of the gel length.
8. **Visualize.** Image the gel using a transilluminator or imaging system appropriate for the stain.
9. **Document and analyze.** Record the image, annotate lanes, and estimate fragment sizes against the ladder.

**Output**

A banding pattern showing the digested fragments, which should match the predicted sizes of the plasmid restriction products.

#### Expected plasmid digest interpretation

**Example**

A 5,000 bp plasmid is digested with an enzyme that cuts twice, producing fragments of 3,500 bp and 1,500 bp. The gel should show two bands at those sizes.

| Lane | Expected pattern |
| --- | --- |
| Undigested plasmid | Typically two or three bands (supercoiled, nicked, sometimes linear or multimeric forms), not matching the linear size |
| Single-cut plasmid | One linear band at about 5,000 bp |
| Double-cut plasmid | Two bands at about 3,500 and 1,500 bp |

---

### Plasmid Conformations

Closed circular plasmid DNA can adopt several topological forms with different mobility:

| Form | Description | Relative mobility (typical, no EtBr in gel) |
| --- | --- | --- |
| **Supercoiled (form I)** | Covalently closed, compact, twisted | Fastest |
| **Linear (form III)** | Double-strand break | Intermediate |
| **Nicked/open circular (form II)** | Single-strand break, relaxed | Slowest |

[Inference] Relative positions can change when intercalating dyes are present during the run, because intercalation alters supercoiling. Confirming forms with controls (an uncut plasmid and a single-cut linear plasmid) is the most reliable approach.

---

### Denaturing and RNA Electrophoresis

RNA forms secondary structure that affects mobility, so analysis of size requires **denaturing** conditions.

- **Formaldehyde agarose gels** (with MOPS buffer) denature RNA by preventing base pairing. Formaldehyde is toxic and volatile, so run and prepare gels in a fume hood.
- **Urea polyacrylamide gels** (often 6–8 M urea) denature RNA or DNA for single-nucleotide resolution, as in sequencing gels.
- **Glyoxal or formamide-based sample buffers** denature RNA before loading. Samples are typically heated (for example, about 65–70°C for a few minutes) and chilled before loading.

Assessing total RNA integrity commonly involves visualizing **18S and 28S rRNA bands** (eukaryotes). Intact total RNA typically shows a 28S band at about twice the intensity of the 18S band, which is a rough indicator of integrity. Microfluidic capillary systems report an RNA integrity number (RIN) for a more quantitative assessment.

---

### Protein Electrophoresis

#### SDS-PAGE

**SDS-PAGE** (sodium dodecyl sulfate polyacrylamide gel electrophoresis) separates proteins by approximate molecular mass.

- **SDS** is an anionic detergent that binds proteins at a roughly constant ratio (about 1.4 g SDS per gram of protein), masking intrinsic charge and imparting a uniform negative charge density.
- **Heat** (about 95°C for a few minutes) and a **reducing agent** (β-mercaptoethanol or DTT) denature proteins and break disulfide bonds.
- Proteins then migrate according to size through the polyacrylamide gel.

Approximate relationship:

$$\log_{10}(M_r) = c - d \cdot R_f$$

where $M_r$ is relative molecular mass, $R_f$ is relative mobility (distance migrated by the protein divided by distance migrated by the dye front), and $c$ and $d$ are fitted constants from molecular weight markers.

#### Discontinuous (Laemmli) system

| Component | Typical pH | Function |
| --- | --- | --- |
| Stacking gel (low %, for example, 4–5%) | about 6.8 | Concentrates proteins into a tight band at the interface between the leading (chloride) and trailing (glycinate) ions |
| Resolving gel (for example, 8–15%) | about 8.8 | Separates proteins by size |
| Running buffer (Tris-glycine-SDS) | about 8.3 | Supplies trailing glycinate ions |

| Resolving gel % | Approximate protein separation range |
| --- | --- |
| 8% | about 25–200 kDa |
| 10% | about 15–100 kDa |
| 12% | about 10–70 kDa |
| 15% | about 5–45 kDa |
| 4–20% gradient | broad range, about 5–200 kDa |

#### Protein stains

| Stain | Sensitivity (approximate) | Notes |
| --- | --- | --- |
| **Coomassie Brilliant Blue** | about 0.1–0.5 µg per band | Simple, quantitative within a range, compatible with mass spectrometry |
| **Silver stain** | about 1–10 ng per band | Very sensitive; less linear; some protocols are not compatible with mass spectrometry |
| **Fluorescent stains (for example, SYPRO Ruby)** | about 1–10 ng per band | Wide linear dynamic range; compatible with mass spectrometry |
| **Stain-free (trihalo compound) gels** | about 10–50 ng per band | Imaged without separate staining steps |

#### Native PAGE

Proteins are separated without SDS or reducing agent, preserving folding, subunit interactions, and activity. Migration depends on charge, size, and shape. Variants include:

- **Blue native PAGE (BN-PAGE)** for membrane protein complexes.
- **Activity gels (zymography)** to detect enzymatic activity in the gel.

#### Isoelectric focusing (IEF) and 2D-PAGE

- **IEF** separates proteins in a pH gradient by their **isoelectric point (pI)**. A protein migrates until it reaches the pH at which its net charge is zero.
- **Two-dimensional (2D) PAGE** combines IEF in the first dimension with SDS-PAGE in the second dimension, resolving thousands of protein spots.

---

### Specialized Techniques

| Technique | Principle | Application |
| --- | --- | --- |
| **Pulsed-field gel electrophoresis (PFGE)** | The electric field direction alternates periodically, forcing large DNA to reorient | Separates DNA from about 50 kb to several Mb; bacterial strain typing, chromosome analysis |
| **Capillary electrophoresis (CE)** | Electrophoresis in a thin capillary filled with polymer or buffer | Automated Sanger sequencing, fragment analysis, genotyping |
| **Denaturing gradient gel electrophoresis (DGGE)** | Gradient of denaturant causes partial melting of DNA fragments at sequence-dependent positions | Detects mutations and community profiling [Inference: sensitivity depends on sequence and fragment design] |
| **Electrophoretic mobility shift assay (EMSA)** | Protein-DNA complexes migrate more slowly than free DNA in a native gel | Detecting DNA-binding proteins and their affinity |
| **Single-strand conformation polymorphism (SSCP)** | Single-stranded DNA conformation depends on sequence | Mutation scanning |
| **Southern, Northern, Western blotting** | Transfer of separated molecules to a membrane followed by specific probing | Detection of specific DNA, RNA, or protein |
| **Microfluidic electrophoresis** | Miniaturized gel-like channels on a chip | Rapid sizing and quality control of DNA, RNA, and protein |

#### Blotting overview

| Blot | Target | Probe |
| --- | --- | --- |
| **Southern** | DNA | Labeled nucleic acid probe |
| **Northern** | RNA | Labeled nucleic acid probe |
| **Western** | Protein | Antibody (primary and labeled secondary) |

**Western blot steps (summary):**

1. Separate proteins by SDS-PAGE.
2. Transfer to a nitrocellulose or PVDF membrane by electroblotting.
3. Block non-specific sites (for example, milk or BSA).
4. Incubate with primary antibody, wash, then incubate with enzyme- or fluorophore-conjugated secondary antibody.
5. Detect by chemiluminescence, colorimetry, or fluorescence.

---

### Preparative Use: Recovering DNA from Gels

DNA fragments can be excised and purified for cloning, sequencing, or other downstream steps.

1. Run the gel using fresh buffer and, ideally, stain with a dye compatible with blue-light visualization.
2. Excise the band with a clean scalpel, minimizing excess gel and UV exposure.
3. Dissolve the gel slice in a chaotropic salt binding buffer (silica column kits) at about 50°C.
4. Bind DNA to a silica membrane, wash, and elute in a low-salt buffer or water.
5. Quantify the recovered DNA.

Alternative recovery methods include electroelution and digestion of low-melting-point agarose with agarase.

---

### Workflow Overview

```mermaid
flowchart TD
    A["Select gel type and concentration based on target size"] --> B["Prepare gel: dissolve, cool, cast with comb"]
    B --> C["Place gel in tank with matching running buffer"]
    C --> D["Prepare samples with loading dye"]
    D --> E["Load ladder and samples into wells"]
    E --> F["Apply voltage: DNA/RNA/SDS-protein migrates toward anode"]
    F --> G["Stop run when dye front reaches target position"]
    G --> H{"Detection method"}
    H -->|Nucleic acid| I["Intercalating stain: UV or blue light imaging"]
    H -->|Protein| J["Coomassie, silver, or fluorescent stain"]
    H -->|Specific target| K["Blot and probe: Southern, Northern, Western"]
    I --> L["Analyze: size by ladder, quantity by intensity"]
    J --> L
    K --> L
    L --> M["Optional: excise band for purification"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="100%" role="img" aria-label="Agarose gel electrophoresis schematic">
<title>Agarose Gel Electrophoresis Setup (svg_diagram)</title>
<rect x="0" y="0" width="640" height="400" fill="#ffffff" />
<text x="320" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Agarose Gel Electrophoresis Setup (svg_diagram)</text>
<rect x="60" y="70" width="520" height="250" rx="6" fill="#eef4ff" stroke="#2b6cb0" stroke-width="2" />
<text x="320" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#2b6cb0">Buffer-filled tank</text>
<rect x="140" y="110" width="360" height="170" fill="#d9e8d4" stroke="#2f855a" stroke-width="2" />
<text x="320" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#2f855a">Agarose gel</text>
<rect x="160" y="120" width="30" height="12" fill="#ffffff" stroke="#333333" />
<rect x="210" y="120" width="30" height="12" fill="#ffffff" stroke="#333333" />
<rect x="260" y="120" width="30" height="12" fill="#ffffff" stroke="#333333" />
<rect x="310" y="120" width="30" height="12" fill="#ffffff" stroke="#333333" />
<rect x="360" y="120" width="30" height="12" fill="#ffffff" stroke="#333333" />
<rect x="410" y="120" width="30" height="12" fill="#ffffff" stroke="#333333" />
<text x="175" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">L</text>
<text x="225" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">1</text>
<text x="275" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">2</text>
<text x="325" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">3</text>
<text x="375" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">4</text>
<text x="425" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">5</text>
<rect x="162" y="160" width="26" height="4" fill="#c05621" />
<rect x="162" y="185" width="26" height="4" fill="#c05621" />
<rect x="162" y="205" width="26" height="4" fill="#c05621" />
<rect x="162" y="230" width="26" height="4" fill="#c05621" />
<rect x="162" y="248" width="26" height="4" fill="#c05621" />
<rect x="212" y="190" width="26" height="4" fill="#c05621" />
<rect x="262" y="215" width="26" height="4" fill="#c05621" />
<rect x="262" y="170" width="26" height="4" fill="#c05621" />
<rect x="312" y="240" width="26" height="4" fill="#c05621" />
<rect x="362" y="200" width="26" height="4" fill="#c05621" />
<rect x="412" y="225" width="26" height="4" fill="#c05621" />
<rect x="62" y="75" width="14" height="240" fill="#111111" />
<text x="69" y="345" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#c53030">Cathode (-)</text>
<rect x="564" y="75" width="14" height="240" fill="#c53030" />
<text x="571" y="345" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#c53030">Anode (+)</text>
<path d="M 200 300 L 460 300" stroke="#111111" stroke-width="2" fill="none" />
<polygon points="460,294 472,300 460,306" fill="#111111" />
<text x="320" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">DNA migrates toward anode</text>

<text x="320" y="380" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">L = ladder; smaller fragments migrate farther from the wells</text>

</svg>

---

### Troubleshooting

| Symptom | Possible causes | Remedies |
| --- | --- | --- |
| No bands visible | Too little DNA; stain missing or degraded; DNA ran off the gel; electrodes reversed | Load more DNA; confirm staining; shorten run; check polarity (DNA moves to the red anode) |
| Smeared bands | Degraded DNA (nuclease contamination); overloading; excessive voltage; salt or protein contamination | Use fresh, nuclease-free reagents; load less; lower voltage; purify DNA |
| Smiling bands (curved) | Uneven heating across the gel; voltage too high | Run at lower voltage; use sufficient buffer depth; run in a cooler environment |
| Fuzzy or diffuse bands | Gel run too long (diffusion); old buffer; low gel concentration | Shorten run; use fresh buffer; increase agarose percentage |
| Bands distorted near the well | Well damaged; sample overloaded; high salt | Cast carefully; reduce sample amount; desalt sample |
| Ladder shows poor separation | Incorrect gel percentage; short run | Match gel percentage to the target size range; run longer |
| Extra faint bands in a digest | Incomplete digestion; star activity; plasmid conformations | Increase enzyme or time; use recommended buffer and conditions; run uncut control |
| Unexpected band sizes | Wrong construct; unexpected sites; partial digest | Verify the sequence and map; repeat digestion; sequence the construct |
| Gel melts or buffer overheats | Voltage too high; wrong buffer concentration (for example, 10× instead of 1×) | Use correct 1× buffer; reduce voltage |
| Protein bands vertically streaked | Particulates; overloading; insoluble aggregates | Centrifuge samples before loading; reduce load |
| Protein bands wavy or smiling | Uneven polymerization; excessive heating | Use fresh APS and TEMED; run at lower voltage or in a cold room |

---

### Quality Control and Good Practice

- Always include a **ladder** and, where relevant, **positive and negative controls** (for example, a known plasmid digest, a no-template PCR control).
- Document run conditions (gel percentage, buffer, voltage, time) for reproducibility.
- Avoid saturation when imaging, because saturated bands cannot be quantified by relative intensity.
- Use fresh buffer for sensitive or long runs, and do not reuse buffer more than recommended.
- Label gel lanes and keep a lab notebook record of sample identity, volume loaded, and expected band sizes.

---

### Safety Summary

| Hazard | Mitigation |
| --- | --- |
| Electrical shock | Turn off power before touching electrodes or opening the tank; use lids with interlocks; keep liquids away from the power supply |
| Ethidium bromide and other intercalating dyes | Wear gloves; consider safer alternatives; dispose of waste per institutional rules |
| UV radiation | Use a shield or enclosed imager; wear appropriate eye and skin protection |
| Acrylamide (monomer) | Use gloves and a mask for powder; buy pre-cast gels or pre-made solutions when possible |
| Formaldehyde | Work in a fume hood |
| Hot agarose | Use heat-resistant gloves; avoid superheating; swirl before removing from the microwave |

---

### Conclusion

Gel electrophoresis separates charged biomolecules by exploiting their differential movement through a porous matrix under an electric field. Agarose gels are the standard tool for analyzing and purifying DNA and RNA fragments, polyacrylamide gels deliver high resolution for small nucleic acids and proteins, and specialized variants (PFGE, native and 2D gels, capillary systems) extend the technique to large DNA, protein complexes, and automated analysis. Reliable results depend on selecting an appropriate gel percentage and buffer, loading suitable amounts, running at moderate voltage, including ladders and controls, and detecting with an appropriate stain or probe. Specific migration distances, resolving ranges, and dye co-migration values vary with the gel, buffer, and instrument, so empirical calibration and manufacturer documentation should guide final protocol decisions.

---

**Related Topics**

- Restriction endonuclease digestion and mapping
- Polymerase chain reaction (PCR) and product analysis
- Southern, Northern, and Western blotting
- SDS-PAGE and protein molecular weight estimation
- Capillary electrophoresis and Sanger sequencing
- DNA and RNA purification and quality assessment
- Pulsed-field gel electrophoresis and genome analysis
- Electrophoretic mobility shift assays
- Two-dimensional gel electrophoresis and proteomics
- Laboratory safety for nucleic acid and acrylamide work
- Image analysis and densitometry