## Overview of Cellular Respiration


### Prerequisites

Each prerequisite below comes with a short refresher so the later material can build on it.

**Energy, free energy, and spontaneity.** Chemical reactions are described by the Gibbs free energy change:

$$\Delta G = \Delta H - T\Delta S$$

A reaction with $\Delta G < 0$ is exergonic (can proceed spontaneously), and one with $\Delta G > 0$ is endergonic (requires an input of energy). Cells couple exergonic reactions to endergonic ones so that the overall process is favorable.

**ATP as the cellular energy currency.** Adenosine triphosphate (ATP) is a nucleotide with three phosphate groups. Hydrolysis of its terminal phosphate releases free energy:

$$\text{ATP} + \text{H}_2\text{O} \rightarrow \text{ADP} + \text{P}_i, \qquad \Delta G^{\circ\prime} \approx -30.5\ \text{kJ/mol}$$

Under typical cellular conditions the actual $\Delta G$ is more negative (commonly cited as roughly $-50$ kJ/mol) because concentrations are far from standard-state conditions.

**Oxidation and reduction (redox).** Oxidation is loss of electrons (or hydrogen atoms), and reduction is gain of electrons (or hydrogen atoms). The two always occur together. Molecules rich in C–H bonds, such as glucose, are highly reduced and hold a lot of potential energy. Fully oxidized carbon (CO₂) holds little.

**Electron carriers.** Cells move electrons using soluble carriers:

| Carrier | Oxidized form | Reduced form | Main role |
| --- | --- | --- | --- |
| Nicotinamide adenine dinucleotide | NAD⁺ | NADH | Carries electrons from catabolism to the electron transport chain |
| Flavin adenine dinucleotide | FAD | FADH₂ | Carries electrons, notably from succinate oxidation |

NAD⁺ accepts two electrons and one proton (a hydride ion, H⁻), and a second proton is released to solution: $\text{NAD}^+ + 2\text{e}^- + 2\text{H}^+ \rightleftharpoons \text{NADH} + \text{H}^+$.

**Enzymes and metabolic pathways.** Enzymes catalyze each step of a metabolic pathway, a series of reactions in which the product of one step is the substrate for the next. Pathways are regulated by controlling key enzymes.

**Membranes and chemiosmosis (basic idea).** Membranes are lipid bilayers that are impermeable to ions and protons unless a protein provides a channel or pump. A difference in proton concentration (and charge) across a membrane stores potential energy that can be used to do work.

**Cell compartments.** Eukaryotic cells have a cytosol and membrane-bound organelles. Mitochondria are double-membrane organelles with an outer membrane, an intermembrane space, an inner membrane (folded into cristae), and an interior matrix.

**Checkpoint (prerequisites).** You should be able to answer: (1) What happens to NAD⁺ when it is reduced? (2) Why does a highly reduced molecule like glucose store more usable energy than CO₂? The answers are that it gains two electrons and a proton to become NADH, and that its many C–H bonds can transfer electrons to acceptors with a net release of free energy.

### Core Concept

**Cellular respiration** is the set of metabolic pathways by which cells oxidize nutrient molecules (most often glucose) and conserve part of the released energy as ATP. In aerobic respiration the final electron acceptor is molecular oxygen (O₂), which is reduced to water. In anaerobic respiration a different inorganic molecule (for example nitrate or sulfate) serves as the final acceptor.

**Concrete example first.** Consider a runner's muscle cell. The cell takes up glucose from blood and oxygen from hemoglobin. Over many enzyme-catalyzed steps, glucose is taken apart to CO₂, and the electrons removed from it are passed to O₂ to form H₂O. The energy released is captured in ATP, which powers muscle contraction. Heat is released as a by-product, which is why exercise warms the body. The sections below extract the general principles from this example.

**Overall equation for aerobic respiration of glucose:**

$$\text{C}_6\text{H}_{12}\text{O}_6 + 6\,\text{O}_2 \rightarrow 6\,\text{CO}_2 + 6\,\text{H}_2\text{O} + \text{energy}$$

The standard free energy change is commonly cited as about $\Delta G^{\circ\prime} \approx -2870\ \text{kJ/mol}$ of glucose. Part of this energy is conserved in ATP, and the rest is released as heat.

**Key Points**

- Respiration is a *controlled*, stepwise oxidation. Burning glucose in a flame would release the energy all at once as heat. Cells release it in small steps so that much of it can be captured.
- Carbon atoms of glucose end up in CO₂. Electrons (carried by NADH and FADH₂) end up in H₂O. The two should not be confused.
- ATP is made by two mechanisms: **substrate-level phosphorylation** (direct transfer of a phosphate from a substrate to ADP) and **oxidative phosphorylation** (ATP synthesis driven by a proton gradient built by the electron transport chain).
- Respiration is not the same as breathing. Breathing (ventilation) is the exchange of gases at the organism level. Cellular respiration is the biochemistry inside cells.

### The Four Stages

Aerobic respiration of glucose is usually divided into four stages:

| Stage | Location in eukaryotes | Location in prokaryotes | Main input | Main outputs |
| --- | --- | --- | --- | --- |
| 1. Glycolysis | Cytosol | Cytosol | Glucose (6C), 2 ATP invested | 2 pyruvate (3C), 4 ATP produced (net 2 ATP), 2 NADH |
| 2. Pyruvate oxidation | Mitochondrial matrix | Cytosol | 2 pyruvate | 2 acetyl-CoA, 2 CO₂, 2 NADH |
| 3. Citric acid cycle (Krebs cycle, TCA cycle) | Mitochondrial matrix | Cytosol | 2 acetyl-CoA | 4 CO₂, 6 NADH, 2 FADH₂, 2 ATP or GTP (per glucose) |
| 4. Oxidative phosphorylation (electron transport chain and chemiosmosis) | Inner mitochondrial membrane | Plasma membrane | NADH, FADH₂, O₂, ADP, Pᵢ | H₂O, NAD⁺, FAD, ATP |

The numbers in the table are per molecule of glucose. Because glucose yields two three-carbon pyruvates, each stage after glycolysis happens twice per glucose.

```mermaid
flowchart TD
    A["Glucose (6C) in cytosol"] --> B["Glycolysis"]
    B --> C["2 Pyruvate (3C)"]
    B --> N1["2 NADH and net 2 ATP"]
    C --> D["Pyruvate oxidation in mitochondrial matrix"]
    D --> E["2 Acetyl-CoA (2C each)"]
    D --> CO1["2 CO2"]
    D --> N2["2 NADH"]
    E --> F["Citric acid cycle"]
    F --> CO2["4 CO2"]
    F --> N3["6 NADH and 2 FADH2"]
    F --> G1["2 ATP or GTP"]
    N1 --> H["Electron transport chain on inner membrane"]
    N2 --> H
    N3 --> H
    H --> I["Proton gradient across inner membrane"]
    O2["O2"] --> H
    H --> W["H2O"]
    I --> J["ATP synthase makes ATP"]
```

### Stage 1: Glycolysis

**What it does.** Glycolysis ("sugar splitting") converts one six-carbon glucose into two three-carbon pyruvate molecules through ten enzyme-catalyzed reactions in the cytosol. It requires no oxygen and is found in nearly all organisms, which suggests it is very ancient.

**Two phases.**

- **Energy investment phase.** Two ATP are spent to phosphorylate glucose and then fructose-6-phosphate, giving fructose-1,6-bisphosphate, which is split into two three-carbon sugar phosphates.
- **Energy payoff phase.** Each three-carbon unit is oxidized (NAD⁺ is reduced to NADH) and four ATP are made in total by substrate-level phosphorylation.

**Net equation:**

$$\text{Glucose} + 2\,\text{NAD}^+ + 2\,\text{ADP} + 2\,\text{P}_i \rightarrow 2\,\text{Pyruvate} + 2\,\text{NADH} + 2\,\text{ATP} + 2\,\text{H}^+ + 2\,\text{H}_2\text{O}$$

**Control point.** Phosphofructokinase-1 is the major regulatory enzyme. It is inhibited by high ATP and citrate and activated by AMP, so glycolysis speeds up when the cell is low on energy.

### Stage 2: Pyruvate Oxidation

**What it does.** Each pyruvate is transported into the mitochondrial matrix and converted to acetyl-CoA by the **pyruvate dehydrogenase complex**, a large multi-enzyme assembly. This step is irreversible in animals.

$$\text{Pyruvate} + \text{NAD}^+ + \text{CoA-SH} \rightarrow \text{Acetyl-CoA} + \text{NADH} + \text{CO}_2 + \text{H}^+$$

A carboxyl group is removed as CO₂ (decarboxylation), the remaining two-carbon acetyl group is oxidized, and NADH is formed. Acetyl-CoA is the entry point to the citric acid cycle and also the common meeting point for the breakdown of fats and many amino acids.

### Stage 3: The Citric Acid Cycle

**What it does.** The two-carbon acetyl group of acetyl-CoA is combined with a four-carbon molecule (oxaloacetate) to form the six-carbon citrate. Through a cyclic series of eight enzyme-catalyzed reactions, two carbons are released as CO₂, electrons are captured by NAD⁺ and FAD, and oxaloacetate is regenerated so the cycle can continue.

**Output per turn of the cycle (one acetyl-CoA):**

| Product | Amount per turn | Amount per glucose (two turns) |
| --- | --- | --- |
| CO₂ | 2 | 4 |
| NADH | 3 | 6 |
| FADH₂ | 1 | 2 |
| ATP or GTP (substrate-level) | 1 | 2 |

**Net equation per turn:**

$$\text{Acetyl-CoA} + 3\,\text{NAD}^+ + \text{FAD} + \text{GDP} + \text{P}_i + 2\,\text{H}_2\text{O} \rightarrow 2\,\text{CO}_2 + 3\,\text{NADH} + \text{FADH}_2 + \text{GTP} + \text{CoA-SH} + 3\,\text{H}^+$$

The GTP formed in some tissues is readily converted to ATP, so it is usually counted as one ATP equivalent.

**Why the cycle needs oxygen indirectly.** The cycle itself does not use O₂ directly. However, it needs a supply of NAD⁺ and FAD, which are regenerated only when the electron transport chain passes electrons to O₂. Without O₂, NADH accumulates and the cycle stalls.

**Control points.** Isocitrate dehydrogenase and α-ketoglutarate dehydrogenase are inhibited by NADH and ATP, and citrate synthase is inhibited by ATP, NADH, and succinyl-CoA (details vary between organisms). The cycle therefore slows when energy is plentiful.

### Stage 4: Oxidative Phosphorylation

Oxidative phosphorylation couples two processes: the **electron transport chain (ETC)**, which builds a proton gradient, and **chemiosmosis**, in which ATP synthase uses the gradient to make ATP.

#### Electron Transport Chain

The ETC is a series of protein complexes and mobile carriers embedded in the inner mitochondrial membrane (the plasma membrane in prokaryotes). Electrons are passed from carriers with a low reduction potential to carriers with a progressively higher reduction potential, finishing at O₂, which has a high affinity for electrons.

| Component | Role |
| --- | --- |
| Complex I (NADH dehydrogenase) | Accepts electrons from NADH, passes them to ubiquinone (coenzyme Q), pumps protons |
| Complex II (succinate dehydrogenase) | Accepts electrons from FADH₂ (via succinate oxidation), passes them to ubiquinone, does *not* pump protons |
| Ubiquinone (coenzyme Q) | Mobile lipid-soluble carrier between complexes I/II and III |
| Complex III (cytochrome bc₁ complex) | Passes electrons to cytochrome c, pumps protons |
| Cytochrome c | Mobile protein carrier in the intermembrane space between complexes III and IV |
| Complex IV (cytochrome c oxidase) | Passes electrons to O₂ to form H₂O, pumps protons |

The terminal reaction is:

$$\tfrac{1}{2}\,\text{O}_2 + 2\,\text{H}^+ + 2\,\text{e}^- \rightarrow \text{H}_2\text{O}$$

Oxygen is the final electron acceptor. This is why we need to breathe it in, and it is the reason water is a product of respiration.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img" aria-label="Electron transport chain and ATP synthase in the inner mitochondrial membrane">
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Oxidative Phosphorylation, Schematic (svg_diagram)</text>
<text x="30" y="70" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Intermembrane space (high H⁺)</text>
<text x="30" y="385" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Matrix (low H⁺)</text>
<rect x="20" y="170" width="720" height="80" fill="#fff4d6" stroke="#b58900" stroke-width="2" />
<text x="700" y="215" text-anchor="end" font-family="sans-serif" font-size="12" fill="#111111">Inner membrane</text>
<rect x="60" y="150" width="80" height="120" rx="10" fill="#e8f0fe" stroke="#1a56b0" stroke-width="2" />
<text x="100" y="205" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">I</text>
<rect x="170" y="150" width="70" height="120" rx="10" fill="#e8f0fe" stroke="#1a56b0" stroke-width="2" />
<text x="205" y="205" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">II</text>
<rect x="290" y="150" width="80" height="120" rx="10" fill="#e8f0fe" stroke="#1a56b0" stroke-width="2" />
<text x="330" y="205" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">III</text>
<rect x="420" y="150" width="80" height="120" rx="10" fill="#e8f0fe" stroke="#1a56b0" stroke-width="2" />
<text x="460" y="205" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">IV</text>
<rect x="580" y="130" width="100" height="160" rx="12" fill="#fdecea" stroke="#b3261e" stroke-width="2" />
<text x="630" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">ATP</text>
<text x="630" y="221" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">synthase</text>
<line x1="100" y1="145" x2="100" y2="85" stroke="#222222" stroke-width="2.5" marker-end="url(#arr)" />
<line x1="330" y1="145" x2="330" y2="85" stroke="#222222" stroke-width="2.5" marker-end="url(#arr)" />
<line x1="460" y1="145" x2="460" y2="85" stroke="#222222" stroke-width="2.5" marker-end="url(#arr)" />
<text x="100" y="78" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">H⁺</text>
<text x="330" y="78" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">H⁺</text>
<text x="460" y="78" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">H⁺</text>
<line x1="630" y1="125" x2="630" y2="100" stroke="#222222" stroke-width="2.5" />
<line x1="630" y1="100" x2="630" y2="130" stroke="#222222" stroke-width="2.5" marker-end="url(#arr)" />
<text x="648" y="112" font-family="sans-serif" font-size="12" fill="#111111">H⁺ flows back</text>
<text x="100" y="330" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">NADH → NAD⁺</text>
<text x="205" y="350" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">FADH₂ → FAD</text>
<text x="460" y="330" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">½ O₂ → H₂O</text>
<text x="630" y="330" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">ADP + Pᵢ → ATP</text>
<text x="250" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Q (ubiquinone)</text>
<text x="395" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Cyt c</text>
</svg>

**Note on the diagram.** It is schematic. Real complexes differ in size and shape, and the number of protons pumped per electron pair differs by complex and organism.

#### Chemiosmosis and ATP Synthase

Peter Mitchell's **chemiosmotic hypothesis** (Nobel Prize in Chemistry, 1978) proposed that the energy of electron transfer is stored as a proton gradient, which then drives ATP synthesis. The gradient has two components, summarized as the **proton-motive force** (PMF):

$$\Delta p = \Delta\psi - \frac{2.303\,RT}{F}\,\Delta\text{pH}$$

$\Delta\psi$ is the electrical potential difference across the membrane, $\Delta\text{pH}$ is the pH difference (matrix minus intermembrane space), $R$ is the gas constant, $T$ is absolute temperature, and $F$ is the Faraday constant. The sign convention varies between textbooks, so check the definition used.

**ATP synthase** (Complex V, the F₀F₁ ATP synthase) is a rotary molecular machine.

- **F₀ portion.** Embedded in the membrane, it forms a channel through which protons flow, turning a ring of c-subunits.
- **F₁ portion.** Projects into the matrix, where rotation of the central stalk drives conformational changes in the catalytic sites. These changes bind ADP and Pᵢ, form ATP, and release it (the binding change mechanism of Paul Boyer).

Protons flow down their gradient through F₀, and the energy of this flow drives phosphorylation of ADP.

**Concrete evidence.** Uncoupling agents such as 2,4-dinitrophenol carry protons across the membrane and dissipate the gradient. Electron transport continues and oxygen consumption can even increase, but ATP synthesis falls and energy is released as heat. This supports the idea that the gradient couples electron transport to ATP synthesis. The brown adipose tissue protein UCP1 (thermogenin) is a naturally occurring uncoupling protein used to generate heat.

### Energy Accounting

#### Free Energy of Electron Transfer

The energy available from the transfer of electrons depends on the difference in standard reduction potential between donor and acceptor:

$$\Delta G^{\circ\prime} = -nF\,\Delta E^{\circ\prime}$$

$n$ is the number of electrons transferred, $F = 96.485\ \text{kJ V}^{-1}\text{mol}^{-1}$, and $\Delta E^{\circ\prime}$ is the difference in reduction potential (acceptor minus donor).

**Worked example.** The NAD⁺/NADH couple has $E^{\circ\prime} \approx -0.32$ V and the O₂/H₂O couple has $E^{\circ\prime} \approx +0.82$ V. For two electrons transferred from NADH to O₂:

$$\Delta E^{\circ\prime} = 0.82 - (-0.32) = 1.14\ \text{V}$$



$$\Delta G^{\circ\prime} = -(2)(96.485)(1.14) \approx -220\ \text{kJ/mol NADH}$$

**Output**

| Quantity | Value |
| --- | --- |
| $\Delta E^{\circ\prime}$ | 1.14 V |
| $\Delta G^{\circ\prime}$ per NADH | About $-220$ kJ/mol |

This is enough energy, in principle, to make several ATP (each requiring about 30–50 kJ/mol under cellular conditions), which is why the energy is released in steps and captured at three proton-pumping complexes.

#### ATP Yield per Glucose

The ATP yield depends on the **P/O ratio** (or the equivalent ratio of protons pumped to protons needed per ATP). The widely used modern estimates are about 2.5 ATP per NADH and 1.5 ATP per FADH₂. Older textbooks use 3 and 2.

A commonly cited accounting for eukaryotes, using the 2.5/1.5 values:

| Source | Reduced carriers / direct ATP | ATP equivalents |
| --- | --- | --- |
| Glycolysis (substrate-level) | 2 ATP net | 2 |
| Glycolysis NADH | 2 NADH | About 3 to 5 (depends on shuttle, see below) |
| Pyruvate oxidation | 2 NADH | 5 |
| Citric acid cycle (substrate-level) | 2 GTP or ATP | 2 |
| Citric acid cycle NADH | 6 NADH | 15 |
| Citric acid cycle FADH₂ | 2 FADH₂ | 3 |
| **Total** |  | **About 30 to 32** |

The older textbook figure of 36 to 38 ATP per glucose uses the higher per-carrier values and ignores some costs. The modern figure of about 30 to 32 is an estimate, and the actual yield varies by tissue, conditions, and proton leak, so it should be read as approximate and not fixed.

**Why the glycolytic NADH count varies.** NADH made in the cytosol cannot cross the inner mitochondrial membrane directly. Two shuttle systems carry its electrons in:

- **Malate–aspartate shuttle** (liver, heart): delivers electrons as NADH inside the matrix, so each cytosolic NADH is worth about 2.5 ATP.
- **Glycerol-3-phosphate shuttle** (skeletal muscle, brain in some descriptions): delivers electrons to FADH₂-equivalent (ubiquinone), so each cytosolic NADH is worth about 1.5 ATP.

**Worked example (the proton arithmetic behind the yield).** Assume about 10 protons are pumped per NADH (by complexes I, III, and IV), about 6 per FADH₂ (complexes III and IV), and about 4 protons are needed to make and export one ATP (3 through ATP synthase plus 1 for transport of Pᵢ and ADP/ATP across the membrane). Then:

$$\text{ATP per NADH} \approx \frac{10}{4} = 2.5, \qquad \text{ATP per FADH}_2 \approx \frac{6}{4} = 1.5$$

These match the modern values. The stoichiometries are estimates and are still discussed in the literature.

**Efficiency estimate.** If about 30 ATP are made at roughly $-50$ kJ/mol each under cellular conditions, the captured energy is about $30 \times 50 = 1500$ kJ per mole of glucose, out of about 2870 kJ available:

$$\text{efficiency} \approx \frac{1500}{2870} \approx 0.52$$

So roughly half of the energy is conserved as ATP and the rest is released as heat. Different assumptions yield different percentages, so this is an order-of-magnitude figure.

### Respiration in Prokaryotes

Bacteria and archaea have no mitochondria. Their glycolysis, citric acid cycle, and pyruvate oxidation occur in the cytosol, and their electron transport chains and ATP synthase are in the plasma membrane, with protons pumped out of the cell. Many prokaryotes have branched and variable electron transport chains, using different terminal oxidases and, in anaerobic respiration, different final electron acceptors.

| Terminal electron acceptor | Process | Example organisms |
| --- | --- | --- |
| O₂ | Aerobic respiration | *Escherichia coli* (can also ferment), *Bacillus subtilis* |
| Nitrate (NO₃⁻) | Denitrification or nitrate respiration | *Pseudomonas* species, *E. coli* |
| Sulfate (SO₄²⁻) | Sulfate reduction | *Desulfovibrio* |
| CO₂ | Methanogenesis | Methanogenic archaea |
| Fe³⁺ | Iron reduction | *Geobacter* |

The energy yield per glucose is lower with acceptors other than O₂, because they have a lower reduction potential, so the energy drop available for pumping protons is smaller.

### Alternative Fuels

Respiration is not limited to glucose. Other nutrients enter at different points.

| Fuel | Breakdown route | Entry point |
| --- | --- | --- |
| Polysaccharides (glycogen, starch) | Hydrolysis or phosphorolysis to glucose or glucose-1-phosphate | Glycolysis |
| Fats (triacylglycerols) | Glycerol enters glycolysis. Fatty acids are broken down by **β-oxidation** into acetyl-CoA, NADH, and FADH₂ | Glycolysis (glycerol), acetyl-CoA (fatty acids) |
| Proteins | Amino acids are deaminated, and the carbon skeletons enter at several points | Pyruvate, acetyl-CoA, or citric acid cycle intermediates |

Fats are more reduced than carbohydrates, so a gram of fat yields more ATP than a gram of carbohydrate (commonly cited as roughly twice as much energy per gram).

### Regulation

Respiration is regulated so that ATP supply matches demand.

- **Feedback by energy state.** High ATP and NADH inhibit key enzymes (phosphofructokinase-1, pyruvate dehydrogenase, isocitrate dehydrogenase). High ADP and AMP stimulate them.
- **Respiratory control.** In intact mitochondria, the rate of oxygen consumption depends on the availability of ADP. When ADP is low, ATP synthase slows, the proton gradient builds up, and electron transport slows.
- **Pyruvate dehydrogenase regulation.** Phosphorylation by pyruvate dehydrogenase kinase inactivates the complex, and dephosphorylation by a phosphatase activates it.
- **Oxygen availability.** Under low oxygen, cells shift toward fermentation and, in many organisms, increase expression of glycolytic enzymes through hypoxia-inducible factors.
- **Coordination with biosynthesis.** Citric acid cycle intermediates are drawn off to make amino acids, heme, and other products, and are replenished by **anaplerotic reactions** such as the carboxylation of pyruvate to oxaloacetate.

### Inhibitors and Uncouplers

Compounds that block specific steps are useful experimental tools and reveal the order of the chain.

| Compound | Target | Effect |
| --- | --- | --- |
| Rotenone | Complex I | Blocks electron flow from NADH to ubiquinone |
| Antimycin A | Complex III | Blocks electron transfer to cytochrome c |
| Cyanide, carbon monoxide, azide | Complex IV | Block the reduction of O₂ |
| Oligomycin | ATP synthase (F₀) | Blocks proton flow, so ATP synthesis stops and electron transport slows |
| 2,4-Dinitrophenol, FCCP | Membrane (protonophores) | Dissipate the proton gradient, uncoupling electron transport from ATP synthesis |

Cyanide is acutely toxic because it blocks Complex IV, which halts aerobic ATP production in all cells.

### Mitochondrial Structure and Function

- **Outer membrane.** Contains porins and is permeable to small molecules.
- **Intermembrane space.** Receives protons pumped by the ETC. Cytochrome c is found here.
- **Inner membrane.** Impermeable to most ions and protons. Contains the ETC complexes, ATP synthase, and transport proteins. Folded into **cristae**, which increase surface area.
- **Matrix.** Contains the pyruvate dehydrogenase complex, the citric acid cycle enzymes (except succinate dehydrogenase, which is in the inner membrane), mitochondrial DNA, and ribosomes.

The endosymbiotic theory proposes that mitochondria arose from an engulfed aerobic bacterium. Supporting observations include the presence of circular DNA, bacteria-like ribosomes, a double membrane, and division by fission.

### Experimental Methods

- **Respirometry (oxygen electrode or oxygen-sensing fluorescence).** Measures oxygen consumption of cells or isolated mitochondria. Sequential additions of substrates (pyruvate, succinate), ADP, oligomycin, an uncoupler, and rotenone or antimycin A reveal respiratory states and capacity.
- **Isotope tracing.** Labeled glucose (for example ¹³C-glucose) tracks where carbons go. The detection of labeled CO₂ identifies decarboxylation steps.
- **Membrane potential dyes.** Dyes such as TMRM accumulate in mitochondria in proportion to $\Delta\psi$.
- **Enzyme assays.** The activity of dehydrogenases is followed by the absorbance of NADH at 340 nm.
- **Mitochondrial isolation.** Differential centrifugation separates mitochondria from other organelles.

**Example (experimental design).** To show that ATP synthesis depends on the proton gradient, incubate isolated mitochondria with a substrate and ADP, record oxygen consumption, then add oligomycin (oxygen use falls because the gradient cannot be discharged through ATP synthase), then add FCCP (oxygen use rises sharply because the gradient is dissipated and electron transport is released from control). The sequence of changes supports the coupling model.

### Common Misconceptions

- **"The citric acid cycle makes most of the ATP."** It makes only 2 ATP or GTP directly per glucose. Most ATP comes from oxidative phosphorylation, which uses the NADH and FADH₂ the cycle produces.
- **"Oxygen is used in the citric acid cycle."** Oxygen is used only at the end of the electron transport chain. The CO₂ released comes from the carbon in glucose, not from O₂.
- **"The ATP yield is exactly 36 or 38."** The yield is an approximate estimate, and current values are about 30 to 32.
- **"Respiration and breathing are the same."** Breathing is organism-level gas exchange. Cellular respiration is the metabolic process.
- **"Plants do photosynthesis instead of respiration."** Plants do both. Mitochondria in plant cells carry out respiration, including in the light.
- **"ATP is stored in large amounts."** Cells hold a small ATP pool that turns over very rapidly, so it is continuously regenerated.

### Checkpoints

**Checkpoint 1.** Where does each of the four stages of aerobic respiration occur in a eukaryotic cell?

*Answer:* Glycolysis in the cytosol, and pyruvate oxidation, the citric acid cycle, and oxidative phosphorylation in the mitochondrion (matrix for the first two, inner membrane for the last).

**Checkpoint 2.** Where do the carbon atoms of glucose end up, and where do its electrons end up?

*Answer:* The carbons end up in CO₂. The electrons are carried by NADH and FADH₂ to the electron transport chain and finally to O₂, forming H₂O.

**Checkpoint 3.** Why does the cell make less ATP from FADH₂ than from NADH?

*Answer:* FADH₂ donates electrons to ubiquinone through Complex II, bypassing Complex I, so fewer protons are pumped per electron pair. A smaller proton gradient contribution means less ATP.

**Checkpoint 4.** What would happen to ATP synthesis and oxygen consumption if an uncoupler such as FCCP were added to active mitochondria?

*Answer:* The proton gradient would collapse, so ATP synthesis would fall. Oxygen consumption would rise because electron transport is no longer restrained by the gradient, and more energy would be released as heat.

**Checkpoint 5.** A student calculates that NADH transferring 2 electrons to O₂ releases about $-220$ kJ/mol. Why is this energy not captured in a single step?

*Answer:* Releasing it all at once would convert most of it to heat. Spreading it across several carriers and three proton-pumping complexes lets the cell capture a large part as a proton gradient and then as ATP.

**Checkpoint 6.** Using about 10 protons pumped per NADH and 4 protons per ATP, how much ATP does one NADH yield?

*Answer:* $10/4 = 2.5$ ATP.

**Checkpoint 7.** Why would cyanide poisoning stop the citric acid cycle even though the cycle does not use O₂ directly?

*Answer:* Cyanide blocks Complex IV, so NADH and FADH₂ cannot be reoxidized. NAD⁺ and FAD run out, and the dehydrogenases of the cycle cannot proceed.

### Summary Table

| Stage | Location (eukaryote) | ATP (direct) | NADH | FADH₂ | CO₂ |
| --- | --- | --- | --- | --- | --- |
| Glycolysis | Cytosol | 2 (net) | 2 | 0 | 0 |
| Pyruvate oxidation | Matrix | 0 | 2 | 0 | 2 |
| Citric acid cycle | Matrix | 2 (as ATP or GTP) | 6 | 2 | 4 |
| Oxidative phosphorylation | Inner membrane | About 26 to 28 (indirect, from ETC carriers) | Consumed | Consumed | 0 |
| **Total (per glucose)** |  | **About 30 to 32** | 10 produced | 2 produced | 6 |

### Key Points

- Cellular respiration oxidizes nutrients, transfers electrons through carriers to a final acceptor (O₂ in aerobic respiration), and conserves part of the released energy as ATP.
- The four stages are glycolysis, pyruvate oxidation, the citric acid cycle, and oxidative phosphorylation.
- ATP is made by substrate-level phosphorylation (small amounts, in glycolysis and the citric acid cycle) and by oxidative phosphorylation (the majority).
- The electron transport chain builds a proton gradient, and ATP synthase uses it to make ATP (the chemiosmotic mechanism).
- The modern estimate of ATP yield per glucose is about 30 to 32, depending on shuttle systems and the stoichiometry of proton pumping.
- Carbohydrates, fats, and proteins all feed into respiration at different points.
- Regulation by ATP, ADP, AMP, NADH, and oxygen availability matches energy production to demand.
- Prokaryotes carry out respiration in the cytosol and plasma membrane and can use many terminal electron acceptors besides O₂.

### Related Topics

- Glycolysis: reactions, enzymes, and regulation
- Pyruvate dehydrogenase complex
- Citric acid cycle: reactions and regulation
- Electron transport chain complexes and supercomplexes
- ATP synthase structure and the binding change mechanism
- Fermentation: lactic acid and alcoholic pathways
- β-Oxidation of fatty acids
- Amino acid catabolism and the urea cycle
- Mitochondrial shuttles and transporters
- Reactive oxygen species and mitochondrial disease
- Photosynthesis and its relationship to respiration