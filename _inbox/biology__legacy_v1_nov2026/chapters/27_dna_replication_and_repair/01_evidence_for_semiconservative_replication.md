## Evidence for Semiconservative Replication

### Overview

DNA replication is the process by which a cell copies its genome before division. The Watson–Crick double helix consists of two antiparallel, complementary strands joined by A–T and G–C base pairs. Because each strand specifies the sequence of its partner, each strand can serve as a template. That structural insight led to three competing hypotheses about how parental DNA is distributed among daughter molecules. The **semiconservative model** proposes that each daughter duplex contains one parental strand and one newly synthesized strand. It was established experimentally between 1957 and 1963 by complementary lines of evidence at the molecular, chromosomal, and whole-genome levels.

**Key Points**

- Three models were tested: conservative, semiconservative, and dispersive.
- The Meselson–Stahl experiment (1958) used $^{15}\text{N}$/$^{14}\text{N}$ density labeling and cesium chloride (CsCl) equilibrium density-gradient centrifugation. It excluded the conservative model after one generation and the dispersive model after two.
- Taylor, Woods, and Hughes (1957) showed the same segregation pattern at the level of whole chromosomes, using tritiated thymidine autoradiography in *Vicia faba*.
- Cairns (1963) visualized the replicating, circular *Escherichia coli* chromosome by autoradiography.
- Later work (sister chromatid differential staining, DNA fiber autoradiography, in vitro polymerase assays) corroborates the model.

### Competing Models of Replication

| Model | Fate of parental duplex | Daughter duplexes after one round |
| --- | --- | --- |
| Conservative | Parental duplex stays intact and acts as a template for an entirely new duplex | One fully parental duplex and one fully new duplex |
| Semiconservative | Parental strands separate, and each is paired with a new complementary strand | Two hybrid duplexes (one old strand and one new strand each) |
| Dispersive | Parental duplex is fragmented, and old and new segments are interspersed in both strands | Two duplexes, each with mixed old and new segments |

The distinguishing prediction is the distribution of parental material among daughter molecules. This requires a method that can physically separate DNA molecules by how much parental versus new material they contain.

### Theoretical Foundations of the Density-Labeling Approach

#### Isotopic Density Labeling

Nitrogen occurs naturally as $^{14}\text{N}$ and as the stable, non-radioactive heavier isotope $^{15}\text{N}$. Cells grown on a nitrogen source containing only $^{15}\text{N}$ (for example, $^{15}\text{NH}_4\text{Cl}$) incorporate it into the purine and pyrimidine bases, so all of their DNA becomes "heavy." Switching the culture to $^{14}\text{N}$ medium means all newly synthesized DNA is "light." Three duplex classes are therefore distinguishable:

- **Heavy:** $^{15}\text{N}/^{15}\text{N}$ (both strands heavy)
- **Hybrid:** $^{14}\text{N}/^{15}\text{N}$ (one strand heavy, one light)
- **Light:** $^{14}\text{N}/^{14}\text{N}$ (both strands light)

#### CsCl Equilibrium Density-Gradient Centrifugation

When a concentrated CsCl solution (about 6 M) is centrifuged at high speed in an analytical ultracentrifuge, the salt redistributes into a stable, continuous density gradient. DNA molecules migrate until they reach the position where the solution density equals their own **buoyant density**, and they accumulate there as a narrow band. DNA buoyant density depends on base composition and isotopic content. For native duplex DNA, the relationship with GC content is approximately:

$$\rho = 1.660 + 0.098\,(G+C)$$

where $\rho$ is buoyant density in $\text{g/cm}^3$ and $(G+C)$ is the mole fraction of guanine plus cytosine. $^{15}\text{N}$ substitution raises the buoyant density of *E. coli* DNA by only about 0.014 $\text{g/cm}^3$ (under 1%), but the technique resolves such differences.

The band is approximately Gaussian, with a width that depends inversely on molecular mass:

$$\sigma^2 = \frac{\rho_0 R T}{M \omega^2 r_0 \left(\dfrac{d\rho}{dr}\right)}$$

Here $\sigma$ is the standard deviation of the band, $\rho_0$ the buoyant density at the band center, $R$ the gas constant, $T$ the absolute temperature, $M$ the DNA molar mass, $\omega$ the angular velocity, $r_0$ the radial position of the band center, and $d\rho/dr$ the density gradient slope. This relationship lets band width serve as a rough check on whether DNA molecules remain intact during the experiment.

### The Meselson–Stahl Experiment (1958)

#### Experimental Design

1. Grow *E. coli* for many generations (about 14 in the original report) in minimal medium whose only nitrogen source is $^{15}\text{NH}_4\text{Cl}$, so that essentially all DNA is $^{15}\text{N}/^{15}\text{N}$.
2. Rapidly shift the culture to medium containing an excess of $^{14}\text{N}$, and define this moment as generation 0.
3. Withdraw samples at timed intervals, and determine the generation number $g$ from the increase in cell number: $g = \log_2(N/N_0)$.
4. Lyse the cells with detergent and load the DNA into a 6 M CsCl solution.
5. Centrifuge to equilibrium (on the order of 20 hours at about 44,000–45,000 rpm) in an analytical ultracentrifuge.
6. Record band positions and intensities by ultraviolet absorption at 260 nm, and quantify them from densitometer traces.
7. Include known heavy and light DNA as internal reference markers.
8. Heat-denature selected samples and re-run them to examine the individual strands.

```mermaid
flowchart TD
    A["Grow E. coli in 15N medium for many generations"] --> B["Shift to 14N medium (generation 0)"]
    B --> C["Sample at timed intervals"]
    C --> D["Lyse cells and extract DNA"]
    D --> E["CsCl equilibrium density-gradient centrifugation"]
    E --> F["UV absorption imaging at 260 nm"]
    F --> G["Densitometer trace: band position and area"]
    G --> H["Compare with model predictions"]
```

#### Observed Results

| Generations in $^{14}\text{N}$ | Observed banding |
| --- | --- |
| 0 | One band at the heavy position |
| About 1.0 | One band at the intermediate (hybrid) position; no heavy band |
| About 1.9 | Two bands of approximately equal intensity: hybrid and light |
| About 3.0 | Hybrid and light bands, with light about three times as intense |
| About 4.1 | Predominantly light, with a weak hybrid band |

The hybrid band sat midway between the heavy and light bands, at a density of roughly 1.717 $\text{g/cm}^3$. When heat-denatured, the hybrid DNA separated into two single-stranded populations, one heavy and one light, in equal amounts. This showed that each hybrid duplex contained one entirely parental strand and one entirely new strand.

#### Logic of Interpretation

- **Generation 1 excludes the conservative model.** That model predicts two bands (one heavy and one light) and no hybrid band. The observed single intermediate band is incompatible with it.
- **Generation 2 excludes the dispersive model.** That model predicts a single band whose density moves closer to the light position. The observed hybrid band persisting alongside a new light band is incompatible with this.
- **Generation 2 and later match the semiconservative model.** The hybrid:light ratio changes in the predicted pattern, and the heat-denaturation result confirms strand-level segregation.

```mermaid
flowchart TD
    A["15N/15N DNA shifted to 14N medium"] --> B["Band pattern after generation 1"]
    B -->|"Heavy band + light band"| X["Conservative model supported"]
    B -->|"Single intermediate band"| C["Conservative model excluded"]
    C --> D["Band pattern after generation 2"]
    D -->|"Single band shifted toward light"| F["Dispersive model supported"]
    D -->|"Hybrid band + light band"| E["Dispersive model excluded; semiconservative supported"]
```

#### Quantitative Predictions

Assume idealized asynchronous, exponential growth with the number of cell generations $g$ measured from the shift. For the **semiconservative** model, once $g \ge 1$ every heavy parental strand sits in a hybrid duplex, and there are $2^g$ duplexes per original duplex. Therefore:

$$f_{\text{hybrid}} = 2^{\,1-g}, \qquad f_{\text{light}} = 1 - 2^{\,1-g} \qquad (g \ge 1)$$

For $0 \le g < 1$, a fraction of the original heavy duplexes has replicated, giving:

$$f_{\text{hybrid}} = 2 - 2^{\,1-g}, \qquad f_{\text{heavy}} = 2^{\,1-g} - 1$$

For the **conservative** model, the parental heavy duplex persists unchanged:

$$f_{\text{heavy}} = 2^{-g}, \qquad f_{\text{light}} = 1 - 2^{-g}, \qquad f_{\text{hybrid}} = 0$$

For the **dispersive** model, all duplexes share one intermediate density that halves its offset from the light position each generation:

$$\rho_g = \rho_L + (\rho_H - \rho_L)\,2^{-g}$$

At $g = 1.9$ the semiconservative formula gives $f_{\text{hybrid}} = 2^{-0.9} \approx 0.54$, which matches the approximately equal hybrid and light bands that were observed.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 350" width="680" height="350" font-family="sans-serif" font-size="13">
<title>Predicted CsCl Band Patterns, Semiconservative Model (svg_diagram)</title>
<text x="340" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Predicted CsCl Band Patterns, Semiconservative Model (svg_diagram)</text>
<text x="200" y="50" text-anchor="middle" fill="currentColor">Light 14N/14N</text>
<text x="320" y="50" text-anchor="middle" fill="currentColor">Hybrid 14N/15N</text>
<text x="440" y="50" text-anchor="middle" fill="currentColor">Heavy 15N/15N</text>
<line x1="200" y1="58" x2="200" y2="300" stroke="currentColor" stroke-opacity="0.3" stroke-dasharray="4 4" />
<line x1="320" y1="58" x2="320" y2="300" stroke="currentColor" stroke-opacity="0.3" stroke-dasharray="4 4" />
<line x1="440" y1="58" x2="440" y2="300" stroke="currentColor" stroke-opacity="0.3" stroke-dasharray="4 4" />
<text x="20" y="87" fill="currentColor">Generation 0</text>
<rect x="422" y="70" width="36" height="24" fill="currentColor" fill-opacity="1" />
<text x="480" y="87" fill="currentColor">100% heavy</text>
<text x="20" y="137" fill="currentColor">Generation 1</text>
<rect x="302" y="120" width="36" height="24" fill="currentColor" fill-opacity="1" />
<text x="480" y="137" fill="currentColor">100% hybrid</text>
<text x="20" y="187" fill="currentColor">Generation 2</text>
<rect x="182" y="170" width="36" height="24" fill="currentColor" fill-opacity="0.5" />
<rect x="302" y="170" width="36" height="24" fill="currentColor" fill-opacity="0.5" />
<text x="480" y="187" fill="currentColor">50% hybrid, 50% light</text>
<text x="20" y="237" fill="currentColor">Generation 3</text>
<rect x="182" y="220" width="36" height="24" fill="currentColor" fill-opacity="0.75" />
<rect x="302" y="220" width="36" height="24" fill="currentColor" fill-opacity="0.25" />
<text x="480" y="237" fill="currentColor">25% hybrid, 75% light</text>
<text x="20" y="287" fill="currentColor">Generation 4</text>
<rect x="182" y="270" width="36" height="24" fill="currentColor" fill-opacity="0.875" />
<rect x="302" y="270" width="36" height="24" fill="currentColor" fill-opacity="0.125" />
<text x="480" y="287" fill="currentColor">12.5% hybrid, 87.5% light</text>
<text x="320" y="328" text-anchor="middle" fill="currentColor">Buoyant density increases from left to right (band darkness is proportional to DNA fraction)</text>
</svg>

**Example**

The following Python script computes the idealized predictions of the three models at the generation times sampled in the Meselson–Stahl experiment. The density values are approximate, and the formulas assume idealized exponential growth, so real band intensities can deviate.

```python
RHO_L = 1.710  # approx. buoyant density of 14N/14N E. coli DNA in CsCl (g/cm^3)
RHO_H = 1.724  # approx. buoyant density of 15N/15N DNA (g/cm^3)

def semiconservative(g):
    """Return (heavy, hybrid, light) fractions."""
    if g < 1:
        return 2 ** (1 - g) - 1, 2 - 2 ** (1 - g), 0.0
    hybrid = 2 ** (1 - g)
    return 0.0, hybrid, 1 - hybrid

def conservative(g):
    heavy = 2 ** (-g)
    return heavy, 0.0, 1 - heavy

def dispersive_density(g):
    return RHO_L + (RHO_H - RHO_L) * 2 ** (-g)

for g in [0.0, 1.0, 1.9, 3.0, 4.1]:
    sc = semiconservative(g)
    cons = conservative(g)
    print(
        f"g={g:.1f}  "
        f"SC(H/Hy/L)={sc[0]:.4f}/{sc[1]:.4f}/{sc[2]:.4f}  "
        f"CONS(H/Hy/L)={cons[0]:.4f}/{cons[1]:.4f}/{cons[2]:.4f}  "
        f"DISP rho={dispersive_density(g):.6f}"
    )
```

**Output**

```text
g=0.0  SC(H/Hy/L)=1.0000/0.0000/0.0000  CONS(H/Hy/L)=1.0000/0.0000/0.0000  DISP rho=1.724000
g=1.0  SC(H/Hy/L)=0.0000/1.0000/0.0000  CONS(H/Hy/L)=0.5000/0.0000/0.5000  DISP rho=1.717000
g=1.9  SC(H/Hy/L)=0.0000/0.5359/0.4641  CONS(H/Hy/L)=0.2679/0.0000/0.7321  DISP rho=1.713751
g=3.0  SC(H/Hy/L)=0.0000/0.2500/0.7500  CONS(H/Hy/L)=0.1250/0.0000/0.8750  DISP rho=1.711750
g=4.1  SC(H/Hy/L)=0.0000/0.1166/0.8834  CONS(H/Hy/L)=0.0583/0.0000/0.9417  DISP rho=1.710816
```

At $g = 1.0$, only the semiconservative and dispersive models predict the absence of a heavy band. At $g = 1.9$, only the semiconservative model predicts two discrete bands (hybrid and light) with the hybrid band close to half the DNA.

### Chromosomal Evidence: Taylor, Woods, and Hughes (1957)

Meselson and Stahl worked with DNA extracted from bacteria. Taylor, Woods, and Hughes showed that the same segregation pattern holds for whole eukaryotic chromosomes in intact cells.

#### Design

- Root tips of the broad bean (*Vicia faba*) were grown briefly in medium containing tritiated thymidine ($^3\text{H}$-thymidine), a radioactive DNA-specific precursor, long enough to label one round of replication.
- Roots were then transferred to unlabeled medium containing **colchicine**, which blocks spindle formation. Chromosomes can replicate again while cells remain arrested at "c-metaphase," so each successive c-metaphase corresponds to one more round of replication.
- Chromosomes were spread on slides and covered with photographic emulsion. Radioactive decay exposes silver grains over labeled DNA, which reveals which chromatids contain label.

#### Predicted and Observed Pattern

After one round of replication in labeled medium, each chromatid contains one unlabeled parental strand paired with one labeled new strand. After a second round in unlabeled medium, each labeled strand pairs with a new unlabeled strand. The result is one labeled and one unlabeled sister chromatid per chromosome. This is exactly the pattern Taylor and colleagues observed.

```mermaid
flowchart TD
    A["Vicia faba root tips: one S phase in 3H-thymidine"] --> B["Transfer to unlabeled medium with colchicine"]
    B --> C["Metaphase 1: both sister chromatids labeled"]
    C --> D["Second replication without label"]
    D --> E["Metaphase 2: one labeled and one unlabeled chromatid per chromosome"]
    E --> F["Third replication without label"]
    F --> G["Metaphase 3: about half of chromosomes with one labeled chromatid, the rest unlabeled"]
```

A conservative scheme would instead have produced one fully labeled and one fully unlabeled chromatid at the first metaphase after labeling. The observed labeling of both chromatids is incompatible with that prediction. The results also support the view that each chromatid contains a single DNA duplex that is segregated intact through replication.

### Genome-Scale Visualization: Cairns (1963)

John Cairns lysed *E. coli* cells gently, in a way that preserved the very long DNA molecules, after growth in $^3\text{H}$-thymidine. The released chromosomes were spread on membranes and autoradiographed. Key observations:

- The bacterial chromosome is a single **circular** molecule on the order of a millimeter in length.
- Replicating chromosomes appeared as a circle with an internal arm, a **theta ($\theta$)-shaped** structure, consistent with a replication fork moving around a circular template.
- Grain density in the replicated region was about twice that in the unreplicated region, as expected if the label was incorporated into new strands on each of two daughter duplexes. This agrees with each daughter duplex having acquired one new strand.

This work gave direct physical evidence for replication forks and complemented the density-labeling data.

### Corroborating and Extended Evidence

| Line of evidence | Organism or system | Finding |
| --- | --- | --- |
| Meselson–Stahl-type density labeling | *Chlamydomonas reinhardtii* (Sueoka, 1960) and other organisms | Same hybrid-then-hybrid-plus-light banding pattern as in *E. coli* |
| BrdU sister-chromatid differential staining (Latt, 1973; Perry and Wolff, 1974) | Cultured mammalian cells | After two rounds in BrdU, one chromatid is bifilarly substituted and the other unifilarly substituted, which gives "harlequin" chromosomes; this is only possible with strand conservation within each duplex |
| DNA fiber autoradiography (Huberman and Riggs, 1968) | Mammalian cells | Replication proceeds from multiple origins and is bidirectional |
| In vitro DNA polymerase reactions | Purified enzymes | Polymerase requires a template strand and a primer, extends the new strand by complementary base pairing, and produces new strands paired to old ones |
| Density-based stable isotope probing of DNA | Environmental microbiology | Uses the same principle to identify organisms that have incorporated a labeled substrate into new DNA |

### Limitations and Caveats

- **Generation 1 alone is ambiguous.** A single intermediate band fits both the semiconservative and dispersive models, and the second generation is needed to distinguish them.
- **Band positions report average density.** The density-labeling data show how isotope is distributed among molecules but do not by themselves show how DNA is physically unwound; that mechanistic question is addressed by studies of helicases, topoisomerases, and replication forks.
- **Idealized formulas.** The fractions above assume exponential, asynchronous growth and complete isotope exchange. Experimental values vary with culture conditions, DNA fragmentation, and measurement error.
- **Isotope shift is small.** Resolving heavy, hybrid, and light bands requires high-quality centrifugation and calibration markers.
- **Behavior varies by system.** The semiconservative mechanism is universal for cellular DNA genomes studied to date, but details such as origin number, fork speed, and timing differ by organism.

### Common Misconceptions

- **"Semiconservative means half of each strand is new."** It means each daughter duplex consists of one entire parental strand and one entire newly synthesized strand, not strands that are half old and half new.
- **"The Meselson–Stahl experiment observed replication forks."** It measured the density distribution of DNA molecules; forks were visualized later, for example in Cairns' autoradiographs.
- **"A hybrid band at generation 1 proves semiconservative replication."** It excludes the conservative model, but the dispersive model also predicts a single intermediate band at that time point.

### Practice Problems

**Example**

1. *E. coli* DNA, initially $^{15}\text{N}/^{15}\text{N}$, is grown for 3 generations in $^{14}\text{N}$ medium. What fractions of duplexes are hybrid and light under the semiconservative model?
   - Starting with 1 duplex gives $2^3 = 8$ duplexes. Only the 2 duplexes containing the original heavy strands are hybrid.
   - Hybrid = 2/8 = 25%, light = 6/8 = 75%, heavy = 0%.
2. Using $\rho_L = 1.710$ and $\rho_H = 1.724\ \text{g/cm}^3$, what band position does the dispersive model predict after 2 generations?
   - $\rho_2 = 1.710 + 0.014 \times 2^{-2} = 1.7135\ \text{g/cm}^3$, as a single band.
3. In the Taylor experiment, what labeling pattern is expected at the third c-metaphase after the labeling round?
   - At the second metaphase every chromosome has one labeled chromatid (L/n) and one unlabeled chromatid (U/n).
   - After another round, the unlabeled chromatid gives two unlabeled daughters, while the labeled chromatid gives one labeled and one unlabeled.
   - Expect about half of chromosomes with one labeled chromatid and about half with none.
4. A hypothetical experiment finds a single band after generation 1, and heat-denatured DNA from this sample yields a single-stranded band at one intermediate density. Which model does this favor?
   - Each strand carries a mixture of old and new material, which favors the dispersive model. The real heat-denaturation result (separate heavy and light single-strand bands) favored the semiconservative model.

### Quick Reference

| Observation | Conservative | Semiconservative | Dispersive |
| --- | --- | --- | --- |
| Generation 1 CsCl pattern | Heavy + light bands | One hybrid band | One intermediate band |
| Generation 2 CsCl pattern | Heavy + light bands | Hybrid + light bands | One band, lighter than at generation 1 |
| Heat-denatured hybrid | Not applicable | Separate heavy and light strands | Strands of mixed density |
| Taylor chromatid labeling at second metaphase | One chromosome with both chromatids labeled and one with neither | One labeled and one unlabeled chromatid per chromosome | Mixed labeling within chromatids |
| Matches experimental data? | No | Yes | No |

**Conclusion**

The semiconservative mechanism is supported by independent lines of evidence. Density-gradient centrifugation of $^{15}\text{N}$/$^{14}\text{N}$-labeled DNA (Meselson and Stahl) rules out the conservative and dispersive models, chromosome autoradiography (Taylor, Woods, and Hughes) shows the same segregation in eukaryotic chromosomes, genome-scale autoradiography (Cairns) shows replication forks on a circular chromosome, and later work reinforces the result. Because each daughter duplex retains one parental strand, the base sequence of the parent is preserved by complementary template copying.

**Related Topics**

- Replication forks, leading and lagging strands, and Okazaki fragments
- DNA polymerases: fidelity, proofreading, and processivity
- Replication origins and initiation (DnaA, ORC, and licensing)
- Helicases, topoisomerases, and the topological problem of unwinding
- Nucleotide analogs for labeling (BrdU, EdU) and sister chromatid exchange
- Nanopore and sequencing-based replication timing assays
- Mismatch repair and strand discrimination in newly replicated DNA
- Inheritance of parental histones during replication (epigenetic memory)
- Density-gradient centrifugation and stable isotope probing in microbial ecology
- Key references: Meselson and Stahl (1958, *PNAS*); Taylor, Woods, and Hughes (1957, *PNAS*); Cairns (1963, *J. Mol. Biol.*); Watson and Crick (1953, *Nature*)