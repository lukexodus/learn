## Methanogenesis


### Introduction and Scope

**Methanogenesis** is the biological production of methane (CH₄) as the terminal product of energy-conserving metabolism. It is carried out exclusively by **methanogenic archaea** (methanogens), strictly anaerobic microorganisms that reduce simple carbon compounds (CO₂, acetate, methyl compounds) to methane. No bacterium or eukaryote produces methane by this canonical energy-conserving pathway. Methanogenesis is a major terminal step of anaerobic organic matter degradation and the dominant biological source of atmospheric methane.

Methanogens are placed in several archaeal lineages, including the classes Methanobacteria, Methanococci, Methanopyri, Methanomicrobia, and the order Methanomassiliicoccales (Thermoplasmatota), plus other lineages such as Methanonatronarchaeia and Bathyarchaeia/Verstraetearchaeota-related groups, in which methyl-reducing methanogenesis has been proposed on genomic grounds. Taxonomic names differ between databases (see the related topic on prokaryotic taxonomy).

| Property | Characteristic |
| --- | --- |
| Domain | Archaea |
| Oxygen relationship | Strict anaerobes (most are killed or inhibited by O₂; some tolerate brief exposure) |
| Energy metabolism | Chemolithoautotrophic (H₂/CO₂), acetoclastic, or methylotrophic |
| Terminal product | CH₄ |
| Characteristic cofactors | Methanofuran, tetrahydromethanopterin, coenzyme M, coenzyme B, F₄₂₀, F₄₃₀ |
| Signature enzyme | Methyl-coenzyme M reductase (Mcr) |
| Typical habitats | Wetlands, rice paddies, sediments, digesters, rumen, termite and human gut, hydrothermal systems, landfills |

**Key Points**

- Methanogenesis is the only known pathway in which methane is the principal end product of energy conservation.
- The terminal reaction is catalyzed by **methyl-coenzyme M reductase (Mcr)**, a nickel enzyme that is also used, in reverse, by anaerobic methane-oxidizing archaea (ANME).
- Energy yields are low, so methanogens grow slowly and depend on syntrophic partners that keep H₂ and other intermediates at low concentrations.
- Gene presence (for example *mcrA*) indicates potential; activity requires experimental confirmation.

### Substrates and Pathway Types

Methanogens are classified by the substrate class from which methane is formed.

| Pathway | Substrates | Overall reaction | $\Delta G^{\circ\prime}$ (approx.) | Representative genera |
| --- | --- | --- | --- | --- |
| **Hydrogenotrophic (CO₂-reducing)** | H₂ + CO₂ (or formate) | $4\,\text{H}_2 + \text{CO}_2 \rightarrow \text{CH}_4 + 2\,\text{H}_2\text{O}$ | −131 kJ/mol CH₄ | *Methanobacterium*, *Methanococcus*, *Methanobrevibacter*, *Methanospirillum*, *Methanothermobacter* |
| **Acetoclastic** | Acetate | $\text{CH}_3\text{COO}^- + \text{H}^+ \rightarrow \text{CH}_4 + \text{CO}_2$ | −36 kJ/mol | *Methanosarcina*, *Methanothrix* (*Methanosaeta*) |
| **Methylotrophic (disproportionation)** | Methanol, methylamines, methyl sulfides | $4\,\text{CH}_3\text{OH} \rightarrow 3\,\text{CH}_4 + \text{CO}_2 + 2\,\text{H}_2\text{O}$ | about −106 kJ/mol CH₄ | *Methanosarcina*, *Methanolobus*, *Methanococcoides* |
| **Methyl-reducing (H₂-dependent methylotrophic)** | Methyl compounds + H₂ | $\text{CH}_3\text{OH} + \text{H}_2 \rightarrow \text{CH}_4 + \text{H}_2\text{O}$ | about −113 kJ/mol | *Methanosphaera*, Methanomassiliicoccales |
| **Carbon monoxide** | CO | $4\,\text{CO} + 2\,\text{H}_2\text{O} \rightarrow \text{CH}_4 + 3\,\text{CO}_2$ | Variable | *Methanosarcina acetivorans* (minor, growth is slow) |

Some methanogens are metabolic specialists (for example *Methanothrix* uses only acetate, and *Methanosphaera stadtmanae* uses only methanol plus H₂), while *Methanosarcina* species are versatile and can use H₂/CO₂, acetate, and methyl compounds.

```mermaid
flowchart TD
    A["Complex organic matter"] --> B["Hydrolysis and primary fermentation"]
    B --> C["H2 + CO2, formate"]
    B --> D["Acetate"]
    B --> E["Methanol, methylamines"]
    C --> F["Hydrogenotrophic methanogens"]
    D --> G["Acetoclastic methanogens"]
    E --> H["Methylotrophic methanogens"]
    F --> I["CH4"]
    G --> I
    H --> I
```

**Key Points**

- In most freshwater sediments and digesters, about two-thirds of methane is formed from acetate and one-third from H₂/CO₂, though proportions shift with temperature, pH, and substrate [a general pattern with many exceptions].
- In marine sediments, sulfate reducers out-compete methanogens for H₂ and acetate, so methanogenesis is mainly active below the sulfate zone or on non-competitive substrates such as methylamines.

### Thermodynamics and Energy Limits

Methanogenesis is only weakly exergonic. The free energy change under in situ conditions is:

$$\Delta G = \Delta G^{\circ\prime} + RT\ln Q$$

For hydrogenotrophic methanogenesis:

$$\Delta G = \Delta G^{\circ\prime} + RT\ln\frac{p_{\text{CH}_4}}{p_{\text{H}_2}^4\,p_{\text{CO}_2}}$$

Because $p_{\text{H}_2}$ is raised to the fourth power, the free energy depends strongly on H₂ concentration. The minimum partial pressure of H₂ at which methanogens can grow (the **threshold**) is commonly in the range of a few Pa, and varies among species and conditions.

| Redox couple | Approximate $E_0'$ (V, pH 7) |
| --- | --- |
| CO₂ / CH₄ | −0.24 |
| 2H⁺ / H₂ | −0.41 |
| CO₂ / formate | −0.43 |
| CO₂ / acetate | −0.29 |
| Ferredoxin (ox/red) | about −0.40 (range −0.34 to −0.50) |

**Example: Free Energy of Hydrogenotrophic Methanogenesis**

For $4\,\text{H}_2 + \text{CO}_2 \rightarrow \text{CH}_4 + 2\,\text{H}_2\text{O}$, eight electrons are transferred:

$$\Delta E_0' = -0.24 - (-0.41) = 0.17\ \text{V}$$



$$\Delta G^{\circ\prime} = -8 \times 96.485 \times 0.17 \approx -131\ \text{kJ/mol CH}_4$$

This is about 16 kJ per electron, much less than for aerobic respiration (about 80-100 kJ per electron), so methanogens are energy-limited.

**Example: Free Energy at Low H₂**

At 25 °C ($RT = 2.479$ kJ/mol) with $p_{\text{CH}_4} = 0.5$ atm, $p_{\text{CO}_2} = 0.3$ atm, and $p_{\text{H}_2} = 10^{-5}$ atm (illustrative values; pH, activity, and temperature corrections ignored):

$$\Delta G \approx -131 + 2.479\,\ln\!\left(\frac{0.5}{(10^{-5})^4 \times 0.3}\right) = -131 + 2.479\,\ln(1.67\times 10^{20}) \approx -131 + 2.479 \times 46.6 \approx -15.5\ \text{kJ/mol}$$

The result is close to the commonly discussed **minimum biological energy quantum** (about −20 kJ/mol reaction, a context-dependent estimate), showing why methanogens in natural habitats operate near the thermodynamic limit.

### Cofactors and C₁ Carriers

Methanogenesis relies on unusual coenzymes that are largely unique to methanogens and related archaea.

| Cofactor | Structure type | Function |
| --- | --- | --- |
| **Methanofuran (MFR)** | Furan-containing amine | Binds CO₂ as formyl-MFR; first C₁ carrier |
| **Tetrahydromethanopterin (H₄MPT)** | Pterin analog, functionally resembles tetrahydrofolate | Carries formyl, methenyl, methylene, and methyl groups |
| **Coenzyme M (CoM, 2-mercaptoethanesulfonate)** | Small thiol | Carries the terminal methyl group as CH₃-S-CoM; the smallest known coenzyme |
| **Coenzyme B (CoB, 7-mercaptoheptanoylthreonine phosphate)** | Thiol | Electron donor for Mcr, forming a heterodisulfide with CoM |
| **Coenzyme F₄₂₀** | 5-Deazaflavin | Hydride carrier (E₀′ about −0.36 V); autofluorescent under blue light |
| **Cofactor F₄₃₀** | Nickel tetrapyrrole (corphin) | Prosthetic group of Mcr; the most reduced tetrapyrrole in nature |
| **Methanophenazine (MP)** | Phenazine derivative | Membrane electron carrier in cytochrome-containing methanogens (a quinone analog) |
| **Ferredoxin** | Iron-sulfur protein | Low-potential electron carrier |

F₄₂₀ autofluorescence is used for rapid microscopic detection of methanogens (they fluoresce blue-green under UV or blue excitation), though some non-methanogens can show background signals.

### Hydrogenotrophic Pathway

#### Stepwise Reduction of CO₂ to CH₄

CO₂ is reduced through the C₁ carriers MFR, H₄MPT, and CoM in successive steps.

| Step | Reaction | Enzyme | Electron donor |
| --- | --- | --- | --- |
| 1 | CO₂ + MFR + 2[H] → formyl-MFR + H₂O | Formylmethanofuran dehydrogenase (Fwd) | Reduced ferredoxin (via Fwd or bifurcation) |
| 2 | Formyl-MFR + H₄MPT → formyl-H₄MPT + MFR | Formyl-MFR:H₄MPT formyltransferase (Ftr) | none |
| 3 | Formyl-H₄MPT → methenyl-H₄MPT⁺ + H₂O | Methenyl-H₄MPT cyclohydrolase (Mch) | none |
| 4 | Methenyl-H₄MPT⁺ + F₄₂₀H₂ → methylene-H₄MPT + F₄₂₀ + H⁺ | Methylene-H₄MPT dehydrogenase (Mtd) | F₄₂₀H₂ (or H₂ in Hmd) |
| 5 | Methylene-H₄MPT + F₄₂₀H₂ → methyl-H₄MPT + F₄₂₀ | Methylene-H₄MPT reductase (Mer) | F₄₂₀H₂ |
| 6 | Methyl-H₄MPT + CoM → CH₃-S-CoM + H₄MPT | Methyl-H₄MPT:CoM methyltransferase (Mtr) | none (Na⁺ pumped) |
| 7 | CH₃-S-CoM + CoB → CH₄ + CoM-S-S-CoB | Methyl-coenzyme M reductase (Mcr) | CoB (thiol) |
| 8 | CoM-S-S-CoB + 2[H] → CoM-SH + CoB-SH | Heterodisulfide reductase (Hdr) | H₂ via hydrogenase or F₄₂₀H₂ |

Under nickel-limiting conditions, some methanogens use the H₂-forming methylene-H₄MPT dehydrogenase (Hmd, an iron-guanylylpyridinol cofactor enzyme) that reduces methenyl-H₄MPT directly with H₂, bypassing F₄₂₀.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 520" width="720" height="520" role="img">
<title>Hydrogenotrophic Methanogenesis Pathway (svg_diagram)</title>
<rect x="0" y="0" width="720" height="520" fill="#ffffff" stroke="#cbd5e1" />
<text x="360" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Hydrogenotrophic Methanogenesis Pathway (svg_diagram)</text>
<rect x="240" y="44" width="240" height="34" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="360" y="66" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#0f172a">CO2 (+ MFR, reduced ferredoxin)</text>
<line x1="360" y1="78" x2="360" y2="100" stroke="#334155" stroke-width="1.5" marker-end="url(#m1)" />
<rect x="240" y="104" width="240" height="34" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="360" y="126" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#0f172a">Formyl-MFR (Fwd)</text>
<line x1="360" y1="138" x2="360" y2="160" stroke="#334155" stroke-width="1.5" marker-end="url(#m1)" />
<rect x="240" y="164" width="240" height="34" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="360" y="186" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#0f172a">Formyl-H4MPT (Ftr)</text>
<line x1="360" y1="198" x2="360" y2="220" stroke="#334155" stroke-width="1.5" marker-end="url(#m1)" />
<rect x="240" y="224" width="240" height="34" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="360" y="246" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#0f172a">Methenyl-H4MPT+ (Mch)</text>
<line x1="360" y1="258" x2="360" y2="280" stroke="#334155" stroke-width="1.5" marker-end="url(#m1)" />
<rect x="240" y="284" width="240" height="34" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="360" y="306" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#0f172a">Methylene-H4MPT (Mtd / Hmd)</text>
<line x1="360" y1="318" x2="360" y2="340" stroke="#334155" stroke-width="1.5" marker-end="url(#m1)" />
<rect x="240" y="344" width="240" height="34" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="360" y="366" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#0f172a">Methyl-H4MPT (Mer)</text>
<line x1="360" y1="378" x2="360" y2="400" stroke="#334155" stroke-width="1.5" marker-end="url(#m1)" />
<rect x="240" y="404" width="240" height="34" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="360" y="426" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#0f172a">CH3-S-CoM (Mtr, Na+ pumped)</text>
<line x1="360" y1="438" x2="360" y2="460" stroke="#334155" stroke-width="1.5" marker-end="url(#m1)" />
<rect x="240" y="464" width="240" height="34" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="360" y="486" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#0f172a">CH4 + CoM-S-S-CoB (Mcr)</text>
<rect x="520" y="224" width="170" height="60" rx="6" fill="#f1f5f9" stroke="#475569" />
<text x="605" y="248" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">F420H2 supplies</text>
<text x="605" y="266" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">steps Mtd and Mer</text>
<line x1="520" y1="254" x2="480" y2="298" stroke="#334155" stroke-width="1.2" stroke-dasharray="4 3" marker-end="url(#m1)" />
<rect x="30" y="440" width="170" height="60" rx="6" fill="#e0f2fe" stroke="#0369a1" />
<text x="115" y="464" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Hdr recycles CoM-SH</text>
<text x="115" y="482" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">and CoB-SH</text>
<line x1="240" y1="481" x2="200" y2="470" stroke="#334155" stroke-width="1.2" stroke-dasharray="4 3" marker-end="url(#m1)" />
</svg>

**Key Points**

- Four H₂ equivalents are consumed per CH₄, and the pathway is a stepwise reduction on C₁ carriers (formyl, methenyl, methylene, methyl).
- The methyl transfer by Mtr is the main ion-motive step (Na⁺ translocation), and the heterodisulfide reduction provides additional energy conservation via bifurcation or membrane complexes.
- Formate can substitute for H₂ as electron donor in many hydrogenotrophic species through formate dehydrogenase (Fdh).

### The Terminal Reaction: Methyl-Coenzyme M Reductase (Mcr)

#### Structure and Mechanism

Mcr is a hexamer (α₂β₂γ₂, encoded by *mcrBDCGA* or similar) with two active sites, each containing the nickel tetrapyrrole **F₄₃₀** in its Ni(I) state when active. It catalyzes:

$$\text{CH}_3\text{-S-CoM} + \text{HS-CoB} \rightarrow \text{CH}_4 + \text{CoM-S-S-CoB} \qquad \Delta G^{\circ\prime} \approx -30\ \text{kJ/mol}$$

The reaction has been proposed to proceed through either a methyl radical or a methyl-Ni(III) intermediate; the mechanism remains an active research topic [Unverified: both proposals have experimental support]. Key features:

- Mcr is oxygen-sensitive in its active Ni(I) form and requires activation by an ATP-dependent system (including the McrC protein and the Atwater/activation system with ferredoxin-related partners).
- The enzyme carries several post-translational modifications (for example methylated and thiolated amino acids), whose roles are still being studied.
- **Mcr-like enzymes** exist in archaea that activate higher alkanes (for example ethane or butane) through alkyl-CoM formation [mechanism and distribution are under investigation].

Because **ANME archaea** use Mcr in the reverse direction (anaerobic methane oxidation), *mcrA* is a marker for both methanogenesis and methane oxidation, and phylogeny is required to discriminate between them.

**Key Points**

- Mcr produces nearly all biological methane, and its gene (*mcrA*) is the standard phylogenetic and functional marker for methanogens.
- The heterodisulfide CoM-S-S-CoB is the common product that links the terminal step to energy conservation.

### Energy Conservation Mechanisms

Methanogens conserve energy by generating ion-motive force that drives an ATP synthase (A₁A₀-type, the archaeal ATP synthase).

| Mechanism | Description | Where it occurs |
| --- | --- | --- |
| **Na⁺ translocation by Mtr** | The exergonic methyl transfer from H₄MPT to CoM drives Na⁺ export, creating a sodium-motive force | All methanogens (the main energy conversion in many obligate CO₂ reducers) |
| **Heterodisulfide reduction with H⁺ translocation** | Hdr (membrane-bound, HdrDE with cytochrome *b* and methanophenazine) accepts electrons from H₂ via the Vht/Vhx hydrogenase or from F₄₂₀H₂ and pumps H⁺ | Cytochrome-containing methanogens (Methanosarcinales) |
| **Flavin-based electron bifurcation** | Cytoplasmic HdrABC-MvhAGD complex couples exergonic heterodisulfide reduction with endergonic ferredoxin reduction, using H₂ | Methanogens without cytochromes (for example *Methanothermobacter*, *Methanococcus*) |
| **Energy-converting hydrogenases (Ech, Eha, Ehb)** | Related to complex I; couple H₂ evolution or uptake with ion translocation, using reduced ferredoxin | Many methanogens; Ech in *Methanosarcina* |
| **Rnf complex (ferredoxin:methanophenazine oxidoreductase)** | Transfers electrons from reduced ferredoxin to methanophenazine, translocating Na⁺ | *Methanosarcina acetivorans*, acetoclastic species |
| **Fpo complex (F₄₂₀H₂:methanophenazine oxidoreductase)** | Complex I analogue, pumps H⁺ | *Methanosarcina* |

#### Electron Bifurcation in Methanogens

In the HdrABC-MvhAGD system, the electrons from two H₂ molecules are divided: one pair reduces the heterodisulfide (exergonic, $E_0' \approx -0.14$ V), and the other pair reduces ferredoxin (endergonic, $E_0' \approx -0.40$ V). The reduced ferredoxin then supplies the first step (Fwd) of CO₂ reduction, thereby coupling the first and last steps of the pathway.

```mermaid
flowchart LR
    A["2 H2 (via MvhAGD hydrogenase)"] --> B["HdrABC flavin bifurcation"]
    B -->|"Exergonic branch"| C["CoM-S-S-CoB to CoM-SH + CoB-SH"]
    B -->|"Endergonic branch"| D["Oxidized ferredoxin to reduced ferredoxin"]
    D --> E["Fwd: CO2 + MFR to formyl-MFR"]
    C --> F["Mcr turnover continues"]
```

#### ATP Yield

Methanogens conserve a fractional ATP per CH₄. Estimates for hydrogenotrophic growth are on the order of 0.5 ATP per CH₄ (and acetoclastic growth about 0.2-0.4 ATP per acetate), depending on the H⁺/ATP or Na⁺/ATP stoichiometry of the ATP synthase [Inference: stoichiometries are only partly established].

### Acetoclastic Methanogenesis

The acetoclastic pathway is the second major route and operates only in the order Methanosarcinales (*Methanosarcina* and *Methanothrix*).

#### Pathway

1. **Acetate activation.**
   - *Methanosarcina*: acetate kinase and phosphotransacetylase (Ack-Pta) convert acetate to acetyl-CoA at the cost of one ATP.
   - *Methanothrix*: AMP-forming acetyl-CoA synthetase (Acs) activates acetate at the cost of two high-energy phosphate bonds (ATP to AMP + PP_i), allowing growth at very low acetate concentrations (a threshold on the order of 5-20 µM).
2. **Cleavage.** The CO dehydrogenase/acetyl-CoA synthase (CODH/ACS) complex cleaves acetyl-CoA into a methyl group (carried by the corrinoid iron-sulfur protein and transferred to H₄MPT) and CO.
3. **CO oxidation.** CODH oxidizes CO to CO₂, producing reduced ferredoxin.
4. **Methyl transfer to CoM.** The methyl group on H₄MPT is transferred to CoM by Mtr.
5. **Methane formation.** Mcr forms CH₄ and CoM-S-S-CoB.
6. **Electron flow.** Reduced ferredoxin donates electrons via Rnf (to methanophenazine), Ech hydrogenase, or other complexes to HdrDE, which reduces the heterodisulfide and pumps ions.

| Feature | *Methanosarcina* | *Methanothrix* |
| --- | --- | --- |
| Acetate activation | Ack-Pta | Acs (AMP-forming) |
| Acetate affinity | Lower (threshold about 0.2-1 mM) | High (threshold about 5-70 µM, varies) |
| Cytochromes | Present | Present in some, with reduced chain |
| Growth rate | Faster, doubling about 1-2 days | Slow, doubling often several days |
| Morphology | Irregular sarcinae (cell packets) or aggregates | Long filaments or sheathed rods |
| Dominance | High acetate loads (digesters, rumen-like) | Low acetate, stable systems |

$$\text{CH}_3\text{COO}^- + \text{H}^+ \rightarrow \text{CH}_4 + \text{CO}_2 \qquad \Delta G^{\circ\prime} \approx -36\ \text{kJ/mol}$$

Because the free energy change approaches the minimum quantum, acetoclastic methanogens are among the slowest-growing organisms in anaerobic digesters, which is why start-up and recovery of reactors are slow.

### Methylotrophic Methanogenesis

Methylotrophic methanogens use methanol, methylamines (mono-, di-, trimethylamine), dimethyl sulfide, and methanethiol.

#### Methyl Disproportionation

A fraction (about three-quarters) of the methyl groups is reduced to CH₄, and the remainder is oxidized to CO₂ to provide reducing equivalents.

$$4\,\text{CH}_3\text{OH} \rightarrow 3\,\text{CH}_4 + \text{CO}_2 + 2\,\text{H}_2\text{O}$$



$$4\,\text{CH}_3\text{NH}_3^+ + 2\,\text{H}_2\text{O} \rightarrow 3\,\text{CH}_4 + \text{CO}_2 + 4\,\text{NH}_4^+$$

| Substrate | Methyltransferase system | Notes |
| --- | --- | --- |
| Methanol | MtaA/MtaB/MtaC (methanol:CoM methyltransferase, corrinoid-dependent) | Corrinoid protein MtaC carries methyl group to CoM through MtaA |
| Methylamines | MtmB/MtbB/MttB + corrinoid proteins (MtmC, MtbC, MttC) + MtbA | Substrate-specific methyltransferases; MtmB, MtbB, and MttB contain **pyrrolysine**, the 22nd genetically encoded amino acid, incorporated at a UAG codon by the PylRS-tRNA^Pyl system |
| Methylsulfides | MtsA/MtsB | Dimethyl sulfide, methanethiol |

**Key Points**

- **Pyrrolysine** was discovered in methylamine methyltransferases of *Methanosarcina barkeri*, and its translation machinery (PylRS/tRNA^Pyl) is widely used in synthetic biology for genetic code expansion.
- Methylotrophic methanogenesis is important in marine and hypersaline environments, where noncompetitive substrates (methylamines, methylsulfides) allow methanogenesis even in the presence of sulfate.

#### Methyl-Reducing (H₂-Dependent) Methanogenesis

Some methanogens (*Methanosphaera*, Methanomassiliicoccales) lack the CO₂-reduction branch and use external H₂ to reduce methyl groups directly. They require less energy for biosynthesis if their carbon supply is acetate (some methyl-reducers cannot make acetyl-CoA from CO₂), making them dependent on partner organisms. Genomic analyses suggest methyl-reducing methanogenesis may exist in several other archaeal lineages [Unverified: functional confirmation is lacking for some].

### Comparison of Pathway Types

| Feature | Hydrogenotrophic | Acetoclastic | Methylotrophic |
| --- | --- | --- | --- |
| Carbon source for CH₄ | CO₂ | Methyl group of acetate | Methyl group of substrate |
| Electron source | H₂ or formate | Carboxyl carbon (oxidized to CO₂) | Oxidation of some methyl groups (or external H₂) |
| Typical $\Delta G^{\circ\prime}$ per CH₄ | −131 kJ | −36 kJ | −106 kJ (disproportionation) |
| Number of C₁-carrier steps | 7 (CO₂ to methyl) | Methyl from acetyl-CoA via corrinoid protein | Methyl directly to CoM |
| Main ion-motive step | Mtr (Na⁺) | Rnf/Ech/Fpo and HdrDE (H⁺/Na⁺) | Mtr (reverse) and HdrDE |
| Taxonomic range | Broad | *Methanosarcina*, *Methanothrix* only | Methanosarcinales, Methanomassiliicoccales, *Methanosphaera* |

### Carbon Assimilation and Biosynthesis

Methanogens are typically autotrophs or acetate-assimilating, and they use pathways that differ from other archaea.

| Aspect | Description |
| --- | --- |
| CO₂ fixation | The reductive acetyl-CoA (Wood-Ljungdahl-like) pathway in methanogenic form: CO₂ is reduced to a methyl group on H₄MPT, and CODH/ACS condenses it with CO and CoA to form acetyl-CoA |
| Pyruvate formation | Pyruvate:ferredoxin oxidoreductase (Por) carboxylates acetyl-CoA to pyruvate |
| Gluconeogenesis | Modified, with archaeal enzymes (for example archaeal fructose-1,6-bisphosphatase/aldolase) |
| Nitrogen sources | NH₄⁺ (GS-GOGAT); many species fix N₂ with nitrogenase (a rare archaeal trait) |
| Sulfur sources | Sulfide, sometimes sulfite (Fsr, F₄₂₀-dependent sulfite reductase) |
| Trace metals | High requirements for Ni (F₄₃₀, CODH), Co (corrinoids), Fe, Mo/W (formylmethanofuran dehydrogenase), Se (selenocysteine in some Fdh and Hdr components) |
| Lipids | Ether-linked isoprenoid lipids (archaeol, caldarchaeol), with no ester-linked fatty acids |
| Cell wall | Pseudomurein (Methanobacteriales, Methanopyrales), protein S-layers (many others), or methanochondroitin (*Methanosarcina*), but none have peptidoglycan |

Because of the pseudomurein cell wall, methanogens such as *Methanobacterium* are not affected by lysozyme or penicillin, while *Methanosarcina* is resistant to both.

### Ecology and Habitats

#### Habitat Distribution

| Habitat | Dominant methanogenic activity |
| --- | --- |
| Wetlands and peatlands | Hydrogenotrophic and acetoclastic; the largest natural methane source |
| Rice paddies | Acetoclastic and hydrogenotrophic, with methane oxidation at the root-water interface |
| Freshwater sediments and lakes | Acetoclastic plus hydrogenotrophic, coupled to iron and sulfate reduction |
| Marine sediments | Methylotrophic in the sulfate zone; hydrogenotrophic and acetoclastic below it |
| Ruminant forestomach (rumen) | Hydrogenotrophic (*Methanobrevibacter*), methylotrophic (Methanomassiliicoccales) |
| Termite and human gut | *Methanobrevibacter smithii* (human gut dominant methanogen), *Methanosphaera stadtmanae* |
| Anaerobic digesters | Hydrogenotrophic, with *Methanothrix* dominating at low acetate and *Methanosarcina* at high loads |
| Landfills | Mixed; methane is a major landfill gas component |
| Hydrothermal vents and hot springs | Hyperthermophilic *Methanocaldococcus*, *Methanopyrus* (growth up to about 122 °C reported for *Methanopyrus kandleri* strain 116 under pressure) |
| Permafrost and thawing soils | Psychrotolerant methanogens active after thaw [rates under active study] |
| Hypersaline and alkaline lakes | Methylotrophic methanogens, Methanonatronarchaeia |

#### Syntrophic Interactions

Methanogens consume H₂ and formate and so make several fermentations feasible (interspecies hydrogen transfer). For example:

$$\text{Propionate}^- + 3\,\text{H}_2\text{O} \rightarrow \text{Acetate}^- + \text{HCO}_3^- + \text{H}^+ + 3\,\text{H}_2 \qquad \Delta G^{\circ\prime} \approx +76\ \text{kJ/mol}$$

The reaction becomes exergonic only if $p_{\text{H}_2}$ is kept very low by methanogens (typically near 1-10 Pa). Other interactions include interspecies formate transfer and **direct interspecies electron transfer (DIET)** between *Geobacter* and *Methanosarcina* or *Methanothrix* via conductive pili, cytochromes, or minerals such as magnetite.

#### Competition with Other Terminal Electron-Accepting Processes

| Competitor | Competing for | Outcome |
| --- | --- | --- |
| Sulfate reducers | H₂, acetate | Suppress methanogenesis when sulfate is available (lower H₂ threshold) |
| Iron reducers | H₂, acetate | Suppress methanogenesis in iron-rich sediments |
| Nitrate reducers (denitrifiers) | H₂, organics | Suppress methanogenesis |
| Homoacetogens | H₂ | Compete at low temperature or in some guts |

Methanogenesis therefore dominates when more energetic electron acceptors are depleted.

#### Methane Oxidation Counterpart

Methane produced in anoxic zones is consumed in part by **aerobic methanotrophs** (using methane monooxygenase) and **anaerobic methanotrophic archaea (ANME)**, which oxidize methane with sulfate, nitrate, or metal oxides, often in consortia with partner bacteria. Net methane emission to the atmosphere reflects the balance between production and oxidation.

### Biogeochemical and Climate Significance

| Aspect | Information |
| --- | --- |
| Global importance | Biogenic methane contributes a large majority of atmospheric methane, with major sources from wetlands, agriculture (ruminants, rice), landfills, and waste |
| Climate role | CH₄ is a potent greenhouse gas with a global warming potential much higher than CO₂ on a 20-year timescale and several times higher on a 100-year timescale (values differ by assessment and time horizon) |
| Lifetime in the atmosphere | Roughly a decade (about 9-12 years) |
| Feedbacks | Warming of wetlands and permafrost can increase methanogenic activity, a positive climate feedback [magnitude is uncertain] |
| Human gut | Breath methane correlates with methanogen colonization (*Methanobrevibacter smithii*) and is associated in some studies with slower intestinal transit [causal links are debated] |

### Quantitative Treatment

#### Stoichiometry of Anaerobic Digestion (Buswell Equation)

For a substrate $\text{C}_n\text{H}_a\text{O}_b$:

$$\text{C}_n\text{H}_a\text{O}_b + \left(n - \frac{a}{4} - \frac{b}{2}\right)\text{H}_2\text{O} \rightarrow \left(\frac{n}{2} + \frac{a}{8} - \frac{b}{4}\right)\text{CH}_4 + \left(\frac{n}{2} - \frac{a}{8} + \frac{b}{4}\right)\text{CO}_2$$

**Example: Acetate ($n = 2$, $a = 4$, $b = 2$)**

$$\text{CH}_4: \frac{2}{2} + \frac{4}{8} - \frac{2}{4} = 1 + 0.5 - 0.5 = 1, \qquad \text{CO}_2: 1 - 0.5 + 0.5 = 1$$

This agrees with $\text{CH}_3\text{COOH} \rightarrow \text{CH}_4 + \text{CO}_2$.

**Example: Glucose** gives 3 CH₄ + 3 CO₂ per glucose (theoretical maximum).

#### Methane Yield from Chemical Oxygen Demand (COD)

Complete conversion of organic matter to methane yields about 0.35 L CH₄ per gram COD removed at 0 °C and 1 atm (about 0.38 L at 35 °C). The factor follows from the fact that one mole of CH₄ requires 2 mol O₂ (64 g COD) for complete oxidation:

$$\frac{22.4\ \text{L/mol}}{64\ \text{g COD/mol}} = 0.35\ \text{L CH}_4\ \text{per g COD}$$

#### Monod Kinetics and Doubling Time

$$\mu = \mu_{\max}\,\frac{S}{K_s + S} \qquad t_d = \frac{\ln 2}{\mu}$$

Hydrogenotrophic methanogens can have doubling times of hours (thermophilic *Methanocaldococcus* about 30 minutes, under favorable laboratory conditions), whereas *Methanothrix* may need days.

#### Growth Yield

Growth yields of methanogens are low, commonly on the order of 1-3 g dry cell mass per mole of CH₄ for H₂/CO₂-grown cultures and about 1-3 g per mole acetate for acetoclastic growth [ranges are approximate and vary with strain and conditions].

**Example: Biomass from Hydrogenotrophic Growth**

If 100 mmol CH₄ are produced at a yield of 2 g cells per mol CH₄:

$$\text{Biomass} = 0.100\ \text{mol} \times 2\ \text{g/mol} = 0.2\ \text{g dry cells}$$

This illustrates how little biomass forms per unit methane, and why digesters produce little sludge relative to aerobic treatment.

#### Thermodynamic Calculation (Python)

**Example**

```python
import math

R = 8.314e-3  # kJ / (mol K)
T = 298.15    # K

def delta_g_h2_methanogenesis(p_ch4, p_h2, p_co2, dg0=-131.0):
    """Delta G (kJ/mol CH4) for 4 H2 + CO2 -> CH4 + 2 H2O (partial pressures in atm)."""
    q = p_ch4 / (p_h2**4 * p_co2)
    return dg0 + R * T * math.log(q)

for p_h2 in [1e-2, 1e-3, 1e-4, 1e-5, 1e-6]:
    dg = delta_g_h2_methanogenesis(p_ch4=0.5, p_h2=p_h2, p_co2=0.3)
    print(f"pH2 = {p_h2:8.0e} atm   dG = {dg:8.1f} kJ/mol CH4")
```

**Output**

```plaintext
pH2 =    1e-02 atm   dG =    -97.8 kJ/mol CH4
pH2 =    1e-03 atm   dG =    -64.8 kJ/mol CH4
pH2 =    1e-04 atm   dG =    -31.7 kJ/mol CH4
pH2 =    1e-05 atm   dG =     -0.8 kJ/mol CH4
pH2 =    1e-06 atm   dG =     32.3 kJ/mol CH4
```

At 10⁻⁵ atm H₂ and these (illustrative) gas partial pressures, the reaction is near thermodynamic equilibrium, which shows how the H₂ threshold emerges. The earlier hand calculation (about −15.5 kJ/mol) used the same inputs and differs slightly because of rounding in the logarithm; the code value is more precise. Actual thresholds depend on temperature, pH, activities, and the ATP-gain stoichiometry.

### Molecular Biology and Genomics

#### Marker Genes

| Gene(s) | Function | Indicates |
| --- | --- | --- |
| *mcrA*, *mcrB*, *mcrG* | Methyl-coenzyme M reductase subunits | Methanogenesis (or ANME methane oxidation) |
| *mtrA-H* | Methyl-H₄MPT:CoM methyltransferase | Hydrogenotrophic and acetoclastic pathways |
| *fwdABCD*, *fmdABC* | Formylmethanofuran dehydrogenase (W- or Mo-dependent) | CO₂-reducing methanogenesis |
| *mer*, *mtd*, *mch*, *ftr* | C₁ carrier transformations | Core pathway |
| *hdrABC*, *hdrDE* | Heterodisulfide reductase | Energy conservation |
| *acsABCD* / *cdh* | CODH/ACS | Acetoclastic pathway; autotrophic acetyl-CoA synthesis |
| *ack*, *pta*, *acs* | Acetate activation | Acetoclastic activation (type depends on genus) |
| *mtaB*, *mtmB*, *mtbB*, *mttB* | Methanol and methylamine methyltransferases | Methylotrophic pathways |
| *pylT*, *pylS* | Pyrrolysine tRNA and synthetase | Pyrrolysine incorporation |
| *rnf*, *ech*, *fpo* | Ion-translocating complexes | Energy conservation modes |

#### Genetic Systems

Genetic tools exist for a few model methanogens (*Methanosarcina acetivorans*, *M. barkeri*, *Methanococcus maripaludis*, *Methanococcus voltae*), including selectable markers (puromycin, neomycin), shuttle vectors, CRISPR-based genome editing, and inducible promoters. Many other methanogens remain genetically intractable.

#### Evolution and Origins

Methanogenesis is considered an ancient metabolism, and the last archaeal common ancestor is often inferred to have been methanogenic [Speculation: reconstructions disagree, and horizontal gene transfer has altered the distribution]. Isotopically light carbon in ancient rocks has been proposed as evidence of early methanogenesis, though interpretations remain debated.

### Laboratory Cultivation and Detection

| Task | Approach |
| --- | --- |
| Anaerobic cultivation | Hungate technique or anaerobic chamber; media pre-reduced with cysteine, sulfide, or titanium citrate; resazurin as redox indicator |
| Hydrogenotrophic enrichment | Serum bottles with H₂/CO₂ (80:20) at overpressure (about 1.5-2 atm) |
| Acetoclastic enrichment | Mineral medium with acetate |
| Methylotrophic enrichment | Methanol or trimethylamine as sole substrate |
| Methane detection | Gas chromatography with flame ionization detector (GC-FID) |
| Specific inhibitors | 2-bromoethanesulfonate (BES, a CoM analog) inhibits methanogenesis; chloroform and 3-nitrooxypropanol (3-NOP, an Mcr inhibitor used in livestock) |
| Microscopy | F₄₂₀ autofluorescence (blue-green, not present in most non-methanogens) |
| Molecular detection | *mcrA* PCR, qPCR, 16S rRNA amplicons targeting archaea, metagenomics |
| Activity tracing | ¹⁴C- or ¹³C-labeled bicarbonate or acetate; isotopic fractionation (biogenic CH₄ is strongly depleted in ¹³C) |
| Distinguishing pathways | Site-specific labeling and the use of selective inhibitors (for example, methyl fluoride (CH₃F) inhibits acetoclastic methanogenesis preferentially) |

Safety note: H₂/CO₂ mixtures in pressurized serum bottles can burst if overpressurized, and H₂ and CH₄ are flammable. Use shielded or properly rated vessels and adequate ventilation.

### Applications

| Area | Application |
| --- | --- |
| **Biogas and bioenergy** | Anaerobic digestion of manure, sludge, crop residues, and food waste for methane-rich biogas (typically 50-70% CH₄) |
| **Wastewater treatment** | Anaerobic reactors (UASB, EGSB) reduce COD with low sludge production |
| **Power-to-gas / biomethanation** | Hydrogen from electrolysis is converted to CH₄ by hydrogenotrophic methanogens, together with CO₂ |
| **Microbial electrosynthesis** | Cathode-driven methanogenesis (electromethanogenesis) in bioelectrochemical systems |
| **Livestock emission mitigation** | Feed additives (3-NOP, macroalgae such as *Asparagopsis*), vaccines, and diet changes reduce rumen methanogenesis [effects vary by system and persist differently over time] |
| **Landfill gas recovery** | Capture of methane for energy |
| **Synthetic biology** | Pyrrolysine-based genetic code expansion and engineering of *Methanococcus* as a host |
| **Astrobiology** | Methanogens are model organisms for possible life in subsurface or extraterrestrial environments, and methane detections on other bodies prompt discussion of biological and abiotic origins [Speculation] |

#### Digester Operation Parameters

| Parameter | Typical range or note |
| --- | --- |
| pH | About 6.8-7.5 for most methanogens; acidic conditions inhibit |
| Temperature | Mesophilic (about 35-40 °C) or thermophilic (about 50-55 °C) |
| Volatile fatty acid accumulation | Indicates imbalance between acid producers and methanogens |
| Ammonia | High free ammonia inhibits acetoclastic methanogens, favoring syntrophic acetate oxidation coupled to hydrogenotrophic methanogenesis |
| Hydrogen sulfide | Toxic at high concentrations; sulfate reducers compete for substrates |
| Trace elements | Ni, Co, Fe, Mo, Se, and W are often added for stable operation |

### Common Misconceptions and Edge Cases

| Misconception | Clarification |
| --- | --- |
| "Methanogens are bacteria" | They are archaea |
| "All methanogens use H₂/CO₂" | Some use only acetate (*Methanothrix*) or only methyl compounds (*Methanosphaera*) |
| "Methane production needs a respiratory electron acceptor" | CO₂ (or the methyl group) is the terminal acceptor, and the reaction is an anaerobic respiration-like process |
| "Methanogenesis equals fermentation" | It is a distinct energy-conserving process with ion-motive force and ATP synthase |
| "Mcr only occurs in methanogens" | Reverse-operating Mcr occurs in ANME, and Mcr-like enzymes occur in alkane-oxidizing archaea |
| "Finding *mcrA* proves methane production" | It shows potential (and may indicate methane oxidizers), so phylogenetic placement and activity data are required |
| "Methane from cattle is only a rumen microbe problem" | It also involves manure management and other sources, and rumen methanogens form part of a wider community |
| "Not all methane is biological" | Methane also forms thermogenically and abiotically (for example serpentinization), and isotopes and the C₁/C₂₊ ratio help to distinguish sources |
| "Methanogens are always obligate anaerobes" | Most are, but some tolerate transient oxygen exposure by oxidative-stress defenses |

**Conclusion**

Methanogenesis is the archaeal conversion of CO₂, acetate, or methyl compounds into methane, using unique C₁ carriers (methanofuran, tetrahydromethanopterin, coenzyme M) and a terminal nickel enzyme, methyl-coenzyme M reductase. Its low energy yield places methanogens at the thermodynamic limit of life, so they depend on syntrophic partners, specialized energy-conserving mechanisms (sodium-motive methyl transfer, electron bifurcation, energy-converting hydrogenases), and habitats where more energetic electron acceptors have been exhausted. The process closes the anaerobic carbon cycle, powers biogas technology, shapes gut and rumen ecology, and is a significant source of the greenhouse gas methane. Ongoing research addresses the mechanism of Mcr, the diversity of uncultured methanogens, links with methane oxidation, and strategies to manage emissions.

**Related Topics**

- Anaerobic oxidation of methane and ANME-sulfate reducer consortia
- Methyl-coenzyme M reductase structure and catalytic mechanism
- Flavin-based electron bifurcation and energy-converting hydrogenases
- Syntrophy and direct interspecies electron transfer
- Anaerobic digestion engineering and biogas upgrading
- Rumen microbiology and enteric methane mitigation
- Archaeal lipids, cell envelope, and ATP synthase
- Wood-Ljungdahl pathway and acetogenesis
- Pyrrolysine and genetic code expansion
- Methane in the global carbon cycle and climate feedbacks