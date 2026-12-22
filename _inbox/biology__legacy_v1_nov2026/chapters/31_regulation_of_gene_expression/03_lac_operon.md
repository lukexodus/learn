## Lac Operon

The *lac* operon of *Escherichia coli* is the paradigm of bacterial gene regulation. It encodes the proteins needed to import and metabolize the disaccharide lactose, and it is expressed only when lactose is available and a preferred carbon source such as glucose is scarce. Its study by François Jacob and Jacques Monod in the late 1950s and early 1960s established the concepts of the repressor, the operator, the inducer, cis-acting and trans-acting elements, and the messenger RNA. The system combines **negative control** (the LacI repressor), **positive control** (the cAMP-CAP complex), **DNA looping**, **inducer exclusion**, and **positive feedback**. This reference covers the genetic organization, molecular mechanism, genetic analysis, quantitative models, bistability and noise, laboratory and biotechnological use, methods, and common pitfalls.

---

### Overview

**Key Points**

- The operon contains three structural genes, *lacZ*, *lacY*, and *lacA*, transcribed from one promoter (P$_{lac}$) as a polycistronic mRNA. The repressor gene *lacI* lies immediately upstream, has its own promoter, and is not part of the operon.
- **LacZ** is $\beta$-galactosidase, **LacY** is lactose permease (a proton-coupled symporter), and **LacA** is thiogalactoside transacetylase. The physiological role of LacA is not fully established.
- Without an inducer, the LacI repressor binds the operators and blocks transcription. The natural inducer is **allolactose**, an isomer of lactose made by $\beta$-galactosidase. In the laboratory, **IPTG** is widely used as a gratuitous (nonmetabolizable) inducer.
- High expression requires both relief of repression (lactose present) and activation by **cAMP-CAP** (glucose absent). This approximates AND-type logic.
- Repression is strengthened by **DNA looping** between the main operator O1 and an auxiliary operator (O2 or O3).
- Glucose acts through reduced cAMP levels (**catabolite repression**) and through **inducer exclusion**, not by direct repression.
- Positive feedback through the permease can produce all-or-none (bistable) induction at the single-cell level under some conditions.

---

### Genetic Organization

| Element | Position (relative to the *lacZ* start) | Function |
| --- | --- | --- |
| *lacI* | Upstream of the operon | Encodes the Lac repressor. Constitutive weak promoter yields on the order of 10 tetramers per cell |
| CAP site | Centered near $-61.5$ relative to the transcription start site | Binds cAMP-CAP and activates transcription |
| P$_{lac}$ | $-35$ and $-10$ hexamers | Promoter recognized by $\sigma^{70}$ RNA polymerase. Intrinsically weak without CAP |
| O1 | Overlaps the transcription start site (about $-3$ to $+21$) | Main operator, strongest binding |
| O2 | About $+401$ (inside *lacZ*) | Auxiliary operator |
| O3 | About $-82$ (overlapping the CAP site region) | Auxiliary operator |
| *lacZ* | 3,075 bp | $\beta$-Galactosidase (a tetramer of about 116 kDa subunits) |
| *lacY* | ~1,254 bp | Lactose permease (12 transmembrane helices) |
| *lacA* | ~612 bp | Thiogalactoside transacetylase |

Coordinates are approximate and vary slightly between sources.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 340" width="820" height="340" role="img" aria-labelledby="lacTitle">
<title id="lacTitle">Lac Operon Map (svg_diagram)</title>
<rect x="0" y="0" width="820" height="340" fill="#ffffff" stroke="#cccccc" />
<text x="410" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#222222">Lac Operon Map (svg_diagram)</text>
<rect x="20" y="80" width="80" height="40" rx="4" fill="#cab2d6" stroke="#6a3d9a" stroke-width="2" />
<text x="60" y="105" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">lacI</text>
<rect x="115" y="80" width="55" height="40" rx="4" fill="#ffff99" stroke="#b15928" stroke-width="2" />
<text x="142" y="105" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">CAP</text>
<rect x="170" y="80" width="75" height="40" rx="4" fill="#a6cee3" stroke="#1f78b4" stroke-width="2" />
<text x="207" y="105" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">P lac</text>
<rect x="245" y="80" width="55" height="40" rx="4" fill="#fb9a99" stroke="#e31a1c" stroke-width="2" />
<text x="272" y="105" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">O1</text>
<rect x="300" y="80" width="230" height="40" rx="4" fill="#b2df8a" stroke="#33a02c" stroke-width="2" />
<text x="415" y="105" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">lacZ (beta-galactosidase)</text>
<rect x="530" y="80" width="110" height="40" rx="4" fill="#b2df8a" stroke="#33a02c" stroke-width="2" />
<text x="585" y="105" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">lacY (permease)</text>
<rect x="640" y="80" width="90" height="40" rx="4" fill="#b2df8a" stroke="#33a02c" stroke-width="2" />
<text x="685" y="105" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">lacA</text>
<rect x="500" y="130" width="40" height="18" rx="3" fill="#fb9a99" stroke="#e31a1c" stroke-width="1.5" />
<text x="520" y="143" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#111111">O2</text>
<rect x="128" y="50" width="40" height="18" rx="3" fill="#fb9a99" stroke="#e31a1c" stroke-width="1.5" />
<text x="148" y="63" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#111111">O3</text>
<line x1="60" y1="120" x2="60" y2="170" stroke="#555555" stroke-width="1.5" />
<text x="60" y="188" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">Own promoter:</text>
<text x="60" y="202" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">LacI repressor</text>
<line x1="272" y1="120" x2="272" y2="170" stroke="#555555" stroke-width="1.5" />
<text x="272" y="188" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">Transcription</text>
<text x="272" y="202" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">start site</text>
<line x1="272" y1="235" x2="730" y2="235" stroke="#e31a1c" stroke-width="3" />
<text x="500" y="256" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">One polycistronic lacZYA mRNA (5' to 3')</text>
<text x="410" y="318" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" font-style="italic" fill="#555555">Schematic: not to scale; operator positions are approximate.</text>
</svg>

---

### Protein Functions

#### $\beta$-Galactosidase (LacZ)

$\beta$-Galactosidase hydrolyzes the $\beta$-1,4 glycosidic bond of lactose and also converts a fraction of lactose into allolactose by transglycosylation.

$$\text{Lactose} + \text{H}_2\text{O} \xrightarrow{\beta\text{-galactosidase}} \text{Glucose} + \text{Galactose}$$



$$\text{Lactose} \xrightarrow{\beta\text{-galactosidase (transglycosylation)}} \text{Allolactose}\ (\text{Gal-}\beta\text{-1,6-Glc})$$

The enzyme is a homotetramer. It tolerates many $\beta$-galactosides, including the chromogenic substrates **ONPG** (yellow o-nitrophenol on cleavage) and **X-gal** (blue indigo precipitate), which are standard reporter substrates.

#### Lactose permease (LacY)

LacY is a lactose-proton symporter (a member of the major facilitator superfamily). It uses the proton motive force to accumulate lactose against its gradient, so each lactose imported is accompanied by one proton. Because it transports $\beta$-galactosides and is subject to regulation by the glucose phosphotransferase system, it is a point of both feedback and inducer exclusion.

#### Thiogalactoside transacetylase (LacA)

LacA transfers an acetyl group from acetyl-CoA to $\beta$-galactosides. A role in detoxifying nonmetabolizable thiogalactosides has been proposed. [Inference: the exact physiological function remains uncertain, and *lacA* deletions have little obvious phenotype in standard laboratory conditions.]

#### Relative expression of the three genes

The three proteins are made in different amounts from the same mRNA. A commonly cited ratio of $\beta$-galactosidase : permease : transacetylase is roughly 10 : 5 : 2, reflecting differences in translation initiation and mRNA stability along the polycistronic message. Actual ratios depend on conditions and strain.

---

### Regulatory Logic

#### Negative control by LacI

- LacI is a homotetramer, effectively a dimer of dimers, with each dimer able to bind one operator. This allows one tetramer to bind two operators simultaneously and form a DNA loop.
- Operator binding by LacI blocks transcription mainly by interfering with RNA polymerase at O1, which is located at the start site and downstream. It acts partly as a roadblock, and partly by occluding promoter contacts. Reports of the exact mechanism differ in emphasis.
- Allolactose (or IPTG) binds LacI's core domain and causes an allosteric change that reduces DNA-binding affinity by several orders of magnitude, releasing the repressor.
- The LacI protein binds nonspecific DNA with moderate affinity and finds operators by facilitated diffusion (a combination of three-dimensional diffusion, sliding, and hopping along DNA).

#### Positive control by cAMP-CAP

- When glucose is limited, the phosphotransferase system (PTS) shifts toward the phosphorylated form of EIIA$^{Glc}$, which stimulates adenylate cyclase and raises cAMP.
- cAMP binds the catabolite activator protein (CAP, also called CRP) and enables it to bind the CAP site as a dimer, bending DNA by about 90 degrees or more.
- At the *lac* promoter, CAP acts as a **class I activator**: it binds upstream of the $-35$ element and contacts the C-terminal domain of the RNA polymerase $\alpha$ subunit (the $\alpha$CTD), increasing recruitment of RNA polymerase to the promoter.
- Without CAP, the *lac* promoter is weak because its $-35$ and $-10$ elements deviate from the consensus.

#### Inducer exclusion

When glucose is transported by the PTS, EIIA$^{Glc}$ becomes dephosphorylated. Unphosphorylated EIIA$^{Glc}$ binds and inhibits the lactose permease (and other non-PTS sugar transporters), which reduces inducer uptake. This adds a second layer to the glucose effect.

#### Four-condition table

| Glucose | Lactose | LacI state | cAMP-CAP | *lac* expression |
| --- | --- | --- | --- | --- |
| High | Absent | Bound to operators | Low | Off |
| High | Present | Released (but inducer exclusion limits uptake) | Low | Low (basal to modest) |
| Low | Absent | Bound to operators | High | Off (very low) |
| Low | Present | Released | High | High (maximum) |

```mermaid
flowchart TD
    GLU["Glucose present"] --> PTS["PTS: EIIA-Glc unphosphorylated"]
    PTS --> LOWC["Low cAMP: CAP inactive"]
    PTS --> EXC["Inducer exclusion: LacY inhibited"]
    LAC["Lactose present"] --> UPT["Uptake by LacY"]
    UPT --> ALLO["Allolactose via beta-galactosidase"]
    ALLO --> REL["LacI released from operators"]
    NOGLU["Glucose absent"] --> HIGHC["High cAMP: cAMP-CAP binds CAP site"]
    HIGHC --> ACT["RNA polymerase recruited"]
    REL --> TX["Transcription allowed"]
    ACT --> TX
    TX --> OUT["lacZYA mRNA and protein synthesis"]
    LOWC --> WEAK["Weak promoter activity"]
    EXC --> WEAK
```

#### Basal (leaky) expression and the initiation of induction

Repression is not absolute. LacI dissociates from the operator occasionally, so a small number of transcription events occur, producing a few molecules of $\beta$-galactosidase and permease per cell (on the order of a few copies, depending on the strain). This basal expression allows initial lactose entry and conversion to allolactose, which starts induction. Without basal expression, the cell could not detect lactose.

---

### DNA Looping and the Three Operators

The *lac* operon has three operators with different affinities:

| Operator | Relative affinity for LacI (approximate) | Role |
| --- | --- | --- |
| O1 | Strongest | Main operator at the transcription start |
| O2 | About 10-fold weaker than O1 | Auxiliary operator within *lacZ* |
| O3 | About 100-fold weaker than O1 | Auxiliary operator upstream |

Deleting O2 or O3 alone reduces repression moderately (by roughly 2-fold to 50-fold depending on the construct), and deleting both with only O1 remaining gives a repression ratio of roughly 18-fold in classic measurements, versus about 1,300-fold for the wild-type three-operator arrangement. The exact numbers vary with the reporter, strain, and measurement conditions. Repression is highest when O1 is paired with O2 or O3, because the tetrameric repressor loops the intervening DNA and a bound loop reduces the chance that the repressor fully dissociates (effectively raising the local concentration of the second site).

Looping depends on the spacing and helical phasing of the operators (DNA has a helical repeat of about 10.5 bp), and architectural proteins such as HU and the CAP-induced bend can facilitate looping.

**Simple loop model.** For a repressor with two binding heads, the effective occupancy of O1 can be written with an enhancement from the loop:

$$\text{fold-change} = \frac{1}{1 + \dfrac{[R]}{K_{O1}}\left(1 + \dfrac{J}{K_{\text{aux}}}\right)}$$

where $J$ is the effective local concentration (the $J$-factor) of the second operator when the first is occupied, and $K_{\text{aux}}$ is the dissociation constant for the auxiliary operator. Because $J$ can be in the micromolar to millimolar range depending on loop length, the loop can change repression by an order of magnitude or more. This is a simplified equilibrium treatment, and published models differ in detail.

---

### Classical Genetic Analysis

#### Mutant classes

| Mutation | Phenotype in haploid | Behavior in merodiploid | Interpretation |
| --- | --- | --- | --- |
| *lacZ*$^-$ | No $\beta$-galactosidase | Recessive (complemented in trans) | Structural gene defect |
| *lacY*$^-$ | No permease | Recessive (complemented in trans) | Structural gene defect |
| *lacI*$^-$ | Constitutive expression | Recessive to *lacI*$^+$ | Loss of repressor function, trans-acting |
| *lacI*$^s$ (super-repressor) | Noninducible | Dominant over *lacI*$^+$ | Repressor cannot bind inducer and stays on DNA |
| *lacI*$^{-d}$ (dominant negative) | Constitutive | Dominant over *lacI*$^+$ | Defective DNA-binding subunits poison mixed tetramers |
| *lacO*$^c$ | Constitutive | Dominant but acts only in cis | Operator cannot bind repressor |
| *lacP*$^-$ | Low expression | cis-acting | Promoter defect |
| Polar *lacZ* nonsense | Reduced *lacY* and *lacA* | Polarity within the operon | Early translation termination exposes mRNA to Rho and degradation |

The recessive *lacI*$^-$ result and the dominant *lacO*$^c$ result define the distinction between a diffusible trans-acting regulator and a cis-acting site.

**Worked example 1.** Genotype: *lacI*$^+$ *lacO*$^+$ *lacZ*$^+$ / *lacI*$^-$ *lacO*$^+$ *lacZ*$^+$ without inducer. The *lacI*$^+$ gene makes functional repressor that diffuses and binds both operators, so both operons are repressed. The phenotype is inducible, which shows that *lacI*$^-$ is recessive and acts in trans.

**Worked example 2.** Genotype: *lacI*$^+$ *lacO*$^c$ *lacZ*$^-$ / *lacI*$^+$ *lacO*$^+$ *lacZ*$^+$ without inducer. The first operon is derepressed but carries a defective *lacZ*, so it makes only a nonfunctional protein. The second operon has a normal operator and is repressed. The net result is no functional $\beta$-galactosidase without inducer, since the constitutive operon carries the defective gene. This demonstrates that *lacO*$^c$ is cis-acting only.

**Worked example 3.** Genotype: *lacI*$^s$ / *lacI*$^+$. The superrepressor cannot be released by inducer. Because the mutant protein is present and binds operators on both DNA copies, induction is blocked even though a wild-type copy exists, so the mutation is dominant.

#### The PaJaMo experiment

In the 1959 Pardee-Jacob-Monod experiment, an Hfr donor carrying *lacI*$^+$ *lacZ*$^+$ was mated with a *lacI*$^-$ *lacZ*$^-$ recipient. Right after transfer of the *lacZ*$^+$ gene, $\beta$-galactosidase was synthesized at a high rate (the recipient had no repressor), and then synthesis shut off after the *lacI*$^+$ gene entered and made repressor, even without any chromosomal integration. This showed that the repressor is a diffusible product that acts in the cytoplasm.

---

### Quantitative Models

#### Thermodynamic model of repression

Treat RNA polymerase (P) and repressor (R) as competing for the promoter region. With dissociation constants $K_P$ and $K_R$:

$$\text{fold-change} = \frac{1 + \dfrac{[P]}{K_P}}{1 + \dfrac{[P]}{K_P} + \dfrac{[R]}{K_R}}$$

For the weak-promoter limit, $[P]/K_P \ll 1$, this simplifies to:

$$\text{fold-change} \approx \frac{1}{1 + \dfrac{[R]}{K_R}}$$

**Example.** Suppose there are about 10 tetramers per cell and an effective repressor concentration at the operator giving $[R]/K_R = 99$. Then fold-change $\approx 1/100 = 0.01$ (100-fold repression). Doubling the repressor to $[R]/K_R = 198$ would give about 0.005. Repression gains saturate in practice because the system also relies on looping and facilitated diffusion, so this is a teaching approximation.

#### Induction curve

Allosteric response of the repressor to inducer can be modeled with a Monod-Wyman-Changeux (MWC) framework in which the repressor exists in active (DNA-binding) and inactive states in equilibrium, and the inducer binds preferentially to the inactive state. The fraction of active repressor is:

$$p_{\text{active}}([I]) = \frac{\left(1 + \dfrac{[I]}{K_A}\right)^{n}}{\left(1 + \dfrac{[I]}{K_A}\right)^{n} + e^{-\beta\Delta\varepsilon_{AI}}\left(1 + \dfrac{[I]}{K_I}\right)^{n}}$$

where $K_A$ and $K_I$ are the inducer dissociation constants for the active and inactive states, $\Delta\varepsilon_{AI}$ is the energy difference between the two states, $\beta = 1/k_BT$, and $n$ is the number of inducer binding sites (here $n = 2$ per dimer). The overall expression is then given by substituting an effective active repressor number into the fold-change expression. A simpler empirical Hill description is also widely used:

$$[R]_{\text{active}} = \frac{[R]_{\text{total}}}{1 + \left(\dfrac{[I]}{K_{1/2}}\right)^{h}}$$

**Example.** With $[R]_{\text{total}}/K_R = 99$, $K_{1/2} = 20\ \mu\text{M}$, and $h = 2$:

- At $[I] = 0$: fold-change $\approx 1/100 = 0.010$
- At $[I] = 20\ \mu\text{M}$: active fraction is 0.5, so $[R]_{\text{active}}/K_R = 49.5$, fold-change $\approx 0.0198$
- At $[I] = 200\ \mu\text{M}$: active fraction is $1/101 \approx 0.0099$, so $[R]_{\text{active}}/K_R \approx 0.98$, fold-change $\approx 0.505$

The response moves from 1% to about 50% of maximal expression over a 10-fold range of inducer. Values are illustrative.

#### Combined regulation by CAP and LacI

With activation by CAP raising effective RNA polymerase affinity by a factor $F_{\text{CAP}}$ (the "regulatory factor"), a simple model gives:

$$p_{\text{bound}} = \frac{\dfrac{[P]}{K_P}\,F_{\text{CAP}}^{\,a}}{1 + \dfrac{[P]}{K_P}\,F_{\text{CAP}}^{\,a} + \dfrac{[R]_{\text{active}}}{K_R}}$$

where $a$ is the occupancy of the CAP site by cAMP-CAP (between 0 and 1) and the exponent expresses the weighting of the activation. Substituting low and high values of $a$ and $[R]_{\text{active}}$ reproduces the four-condition truth table. The model is a simplification that treats CAP effects as a multiplicative change in polymerase binding.

#### Steady-state and dynamics of the products

If the transcription rate is $\alpha$ and the mRNA degradation constant is $\delta_m$:

$$m_{ss} = \frac{\alpha}{\delta_m}, \qquad P_{ss} = \frac{k_{\text{tl}}\, m_{ss}}{\delta_p}$$

where $k_{\text{tl}}$ is the translation rate per mRNA and $\delta_p$ is the combined dilution and degradation rate. For a stable protein in cells with a 30-minute doubling time, $\delta_p \approx \ln 2/30 = 0.023\ \text{min}^{-1}$. *lac* mRNA is short-lived (a half-life of about 2-3 minutes is often cited), so mRNA responds to changes within minutes, whereas $\beta$-galactosidase accumulates over a longer time scale.

**Example: induction lag.** If the transcription rate rises 100-fold on induction, the mRNA reaches near its new steady state in about 10 minutes (roughly four half-lives). Protein levels follow more slowly, and at 30-minute doubling the enzyme takes on the order of one or two generations to approach a new steady-state concentration. Observed lags depend on strain and conditions.

---

### Diauxic Growth

When *E. coli* is grown on a mixture of glucose and lactose, growth is biphasic:

1. **Phase 1.** Glucose is consumed first. cAMP is low, CAP is inactive, and inducer exclusion limits lactose uptake, so *lac* stays off.
2. **Lag.** When glucose is exhausted, growth stalls temporarily while cAMP rises and *lac* genes are induced.
3. **Phase 2.** The cells grow on lactose at a lower rate than on glucose, using the induced enzymes.

This exemplifies hierarchical carbon utilization. It is conventionally explained by catabolite repression and inducer exclusion, and modern studies also point to additional regulatory and physiological contributions (for example, proteome allocation and global resource trade-offs). [Inference: the relative contribution of each mechanism likely varies by strain and growth condition.]

---

### Bistability, Positive Feedback, and Noise

#### Positive feedback

Lactose permease is itself an induced product. Greater permease levels allow more inducer to enter, which relieves more repression and further increases permease expression. When a gratuitous inducer such as TMG (methyl-$\beta$-D-thiogalactoside) or IPTG is used at intermediate concentrations (so that entry depends on permease), the system can display **bistability**: some cells are fully induced and others are uninduced, giving a bimodal distribution rather than a graded average. Hysteresis has been observed, meaning that the response depends on the history of the cell's exposure.

#### Single-cell variability

Because the repressor is present at very low copy number, binding events and transcription are stochastic. Single-molecule experiments (for example, by Xie and colleagues) detected individual bursts of expression from the repressed operon, including large bursts when the repressor transiently dissociates. Key observations from such studies include:

- Stochastic dissociation of LacI from O1 produces occasional bursts of $\beta$-galactosidase production, even in uninduced cells.
- Single-molecule counting of the repressor suggests that it spends most of its time bound to DNA, with search dominated by facilitated diffusion.
- Bimodality and noise measurements depend on the inducer used, the permease level, and the strain, so quantitative values should not be generalized.

**Fano factor in the bursting limit.** For protein production in bursts of mean size $b$ proteins per mRNA lifetime, the protein noise approximates a Fano factor (variance/mean) of $1 + b$. For $b = 5$, the Fano factor is about 6, so the variance is six times the mean. This is a simple model and ignores extrinsic noise.

---

### Laboratory Use

#### Inducers and substrates

| Compound | Role | Notes |
| --- | --- | --- |
| Lactose | Natural substrate | Metabolized, so inducing concentration changes over time |
| Allolactose | Physiological inducer | Made from lactose by $\beta$-galactosidase |
| IPTG | Gratuitous inducer | Not metabolized. Needs LacY to enter at low concentrations, but can also enter by diffusion at high concentrations. Typical working range 0.01-1 mM, depending on the system |
| TMG | Gratuitous inducer | Used in feedback and bistability studies |
| ONPG | Chromogenic substrate | Yellow o-nitrophenol, absorbs at 420 nm. Used for quantitative assays |
| X-gal | Chromogenic substrate | Blue colonies in blue-white screening |
| Phenyl-$\beta$-D-galactoside (phenyl-Gal) | Antiinducer | Binds LacI but does not induce |
| Glycerol or succinate (carbon source) | Poor carbon sources without catabolite repression | Used to study *lac* without a glucose effect |

#### Miller assay

The $\beta$-galactosidase activity in permeabilized cells is expressed in Miller units:

$$\text{Miller units} = 1000 \times \frac{A_{420} - 1.75 \times A_{550}}{t \times V \times A_{600}}$$

where $t$ is the reaction time in minutes, $V$ is the volume of culture used in mL, $A_{600}$ is the culture density, and the $1.75 \times A_{550}$ term corrects for light scattering by cell debris.

```python
def miller_units(a420, a550, a600, t_min, v_ml):
    return 1000.0 * (a420 - 1.75 * a550) / (t_min * v_ml * a600)

# Illustrative data for three conditions
data = {
    "glucose, no lactose":      (0.08, 0.02, 0.50, 20, 0.1),
    "glucose + lactose":        (0.20, 0.02, 0.50, 20, 0.1),
    "no glucose + lactose":     (1.10, 0.02, 0.50, 20, 0.1),
}

for name, args in data.items():
    print(f"{name:25s}: {miller_units(*args):7.1f} Miller units")
```

**Output**



```
glucose, no lactose      :    48.0 Miller units
glucose + lactose        :   165.0 Miller units
no glucose + lactose     :  1065.0 Miller units
```

The values are illustrative and show the expected ordering: lowest expression without lactose, an intermediate level with lactose plus glucose (relief of repression but no CAP activation), and highest expression with lactose and no glucose. Real assays require appropriate blanks and controls and measurements within the linear range of the assay.

#### Blue-white screening

Cloning vectors that carry the *lacZ*$\alpha$ fragment (encoding the N-terminal portion of $\beta$-galactosidase) complement a host strain that carries the $\Delta$M15 deletion (*lacZ*$\Delta$M15) in a process called $\alpha$-complementation. On plates containing X-gal and IPTG, colonies with an intact *lacZ*$\alpha$ are blue. Insertion of DNA into the multiple cloning site in the *lacZ*$\alpha$ gene disrupts it, giving white colonies. This is a standard screen for recombinant clones.

#### Expression vectors

Many expression systems use *lac*-derived control:

- **P$_{tac}$ and P$_{trc}$.** Hybrid promoters that combine *trp* and *lac* elements and are stronger than P$_{lac}$, induced with IPTG.
- **T7 expression (pET systems).** T7 RNA polymerase is expressed from a *lacUV5* promoter in the host (for example, BL21(DE3)), and the target gene is under a T7 promoter, often followed by a *lac* operator (P$_{T7lac}$) to reduce basal expression. IPTG induces T7 RNA polymerase, which drives high-level transcription of the target.
- ***lacUV5*.** A promoter mutation that makes the promoter less dependent on CAP, so IPTG induction works even in the presence of glucose.
- **$lacI^q$.** A promoter-up mutation in *lacI* that increases repressor production about 10-fold, improving repression for leaky targets.

---

### Evolutionary and Systems Perspective

- **Cost-benefit trade-off.** Expressing the *lac* operon imposes a burden on growth when lactose is absent, and the benefit appears only when lactose is present. Regulation reduces the burden, and experiments show that unnecessary expression reduces growth rate. The magnitude of the cost depends on the conditions and the level of expression.
- **Regulatory flexibility.** Experimental evolution and synthetic work on *lac* regulation shows that cells can optimize the response to environmental statistics, and that the regulatory input function can be reshaped by mutations in the operator or in the repressor.
- **Conservation.** Operons for lactose utilization exist in many bacteria, but regulatory architecture varies. Some species use different regulators and sugar import systems (for example, PTS-based or ABC transporter-based).
- **Host-environment context.** In the mammalian gut, *E. coli* encounters mixtures of sugars, and the *lac* regulatory logic contributes to prioritization of carbon sources.

---

### Experimental Methods Summary

| Method | Application |
| --- | --- |
| Reporter fusions (*lacZ*, GFP, luciferase) | Measure promoter activity |
| Miller $\beta$-galactosidase assay | Quantitative *lac* expression |
| DNase I footprinting, EMSA, SPR | Operator binding by LacI and CAP |
| Primer extension, 5' RACE, RNA-seq | Transcription start and transcript structure |
| Merodiploid and complementation analysis | Cis/trans behavior and dominance |
| ChIP-seq or ChIP-exo | Genome-wide binding of LacI and CAP |
| Single-molecule fluorescence and microfluidics ("mother machine") | Bursting, bistability, and noise |
| X-ray crystallography and cryo-EM | Structures of LacI-operator, CAP-DNA, LacY, and $\beta$-galactosidase |
| Tethered particle motion and single-molecule FRET | DNA looping dynamics |
| Deep mutational scanning of LacI and operators | Mapping sequence-function relationships and the input function |

---

### Common Pitfalls

- Stating that glucose directly represses the *lac* operon. The effect is mediated by cAMP-CAP and by inducer exclusion.
- Describing lactose itself as the inducer. The physiological inducer is allolactose, formed from lactose by $\beta$-galactosidase, whereas IPTG is a laboratory analog.
- Treating the *lacI* gene as part of the operon. It has its own promoter and is transcribed independently.
- Assuming repression is complete. Basal expression exists, and it is necessary for the cell to sense lactose.
- Confusing *lacI*$^-$ (recessive, loss of repressor) with *lacI*$^s$ (dominant, non-inducible) or *lacI*$^{-d}$ (dominant, constitutive) in genetic problems. Always consider whether the mutant protein is present and whether it can interfere with wild-type subunits.
- Forgetting that *lacO*$^c$ acts only in cis, so the gene linked to the mutant operator is the one that is constitutive. In merodiploid problems, check which structural gene is on the same DNA molecule as the operator mutation.
- Ignoring the difference between the four-condition truth table (idealized) and real expression levels, which vary continuously with inducer and cAMP.
- Assuming that induction is always graded in single cells. Bimodality can arise under permease-dependent conditions.
- Using the IPTG induction curve from one strain or vector as a general rule. Sensitivity depends on LacY presence, repressor copy number, operator configuration, plasmid copy number, and growth conditions.
- Overlooking the contributions of auxiliary operators and DNA looping to repression strength, especially in constructs where O2 or O3 has been removed.
- Applying quantitative numbers (operator affinities, repression folds, protein ratios, repressor copy numbers) as universal constants. They vary with the strain, construct, and method.

---

### Conclusion

The *lac* operon is the reference system for understanding how a bacterium couples gene expression to environmental conditions. A repressor-operator interaction provides the default off state, allolactose serves as the signal that relieves repression, and cAMP-CAP integrates the carbon status of the cell to boost transcription only when a better sugar is absent. DNA looping, inducer exclusion, positive feedback, and stochastic expression add precision and single-cell diversity. Classical genetic analysis of *lacI*, *lacO*, and structural gene mutations established the cis/trans framework, and the system continues to provide a basis for quantitative models, single-molecule studies, expression vectors, and synthetic gene circuits.

**Related Topics**

- Operon concept and polycistronic mRNA
- Catabolite repression and the cAMP-CAP regulon
- Trp operon and attenuation
- Arabinose operon and AraC-mediated DNA looping
- Allosteric regulation and the MWC model
- Phosphotransferase system and inducer exclusion
- Cis/trans genetic analysis and merodiploid complementation
- Facilitated diffusion and transcription factor search
- Bistability, hysteresis, and stochastic gene expression
- Blue-white screening and $\alpha$-complementation
- T7 expression systems and IPTG-inducible vectors
- Synthetic gene circuits: toggle switch and repressilator
- Structure and mechanism of the lactose permease LacY