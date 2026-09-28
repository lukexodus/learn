## Anaerobic Respiration


### Overview

Anaerobic respiration is a form of cellular respiration that retains a functional electron transport chain and oxidative phosphorylation but substitutes an inorganic molecule other than oxygen as the terminal electron acceptor. This distinguishes it fundamentally from fermentation, which uses no electron transport chain at all and relies solely on substrate-level phosphorylation. Anaerobic respiration is found predominantly in prokaryotes (bacteria and archaea) occupying oxygen-limited or anoxic environments, and it is central to global biogeochemical cycling of nitrogen, sulfur, and other elements.

### Distinguishing Anaerobic Respiration from Fermentation

This distinction is a frequently tested conceptual point:

| Feature | Anaerobic Respiration | Fermentation |
| --- | --- | --- |
| Electron transport chain used | Yes | No |
| Terminal electron acceptor | Inorganic molecule other than $O_2$ (e.g., $NO_3^-$, $SO_4^{2-}$, $CO_2$) | Organic molecule derived from pyruvate (e.g., pyruvate itself, acetaldehyde) |
| ATP generation mechanism | Oxidative phosphorylation (chemiosmotic) + substrate-level | Substrate-level phosphorylation only |
| Relative ATP yield | Intermediate — lower than aerobic respiration, higher than fermentation | Lowest — 2 ATP net per glucose |
| Organisms | Primarily certain bacteria and archaea | Broad: bacteria, yeast, and even animal tissue (e.g., muscle) |

Because anaerobic respiration still generates a proton-motive force and drives ATP synthase, it yields substantially more ATP per glucose equivalent than fermentation, though generally less than aerobic respiration, since alternative terminal electron acceptors typically have lower standard reduction potentials than $O_2$, reducing the total free energy drop available across the chain.

### Thermodynamic Basis for Reduced ATP Yield

The free energy available from electron transport is proportional to the difference in reduction potential between the initial electron donor (e.g., NADH) and the terminal acceptor:

$$\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}$$

Because alternative terminal acceptors used in anaerobic respiration generally have less positive $E^{\circ\prime}$ values than $O_2$ ($E^{\circ\prime} = +0.82\ V$), the total $\Delta E^{\circ\prime}$ — and hence the total energy released and captured as ATP per electron pair — is correspondingly smaller.

| Terminal Electron Acceptor | Approximate $E^{\circ\prime}$ | Reduced Product |
| --- | --- | --- |
| $O_2$ (aerobic, reference) | +0.82 V | $H_2O$ |
| $NO_3^-$ | +0.42 V | $NO_2^-$, $N_2$ (denitrification) |
| $Fe^{3+}$ | variable, often ~+0.2 V | $Fe^{2+}$ |
| $SO_4^{2-}$ | −0.22 V | $H_2S$ |
| $CO_2$ (methanogenesis) | −0.24 V | $CH_4$ |

### Major Classes of Anaerobic Respiration

#### Nitrate Respiration (Denitrification)

$$NO_3^- + 2H^+ + 2e^- \rightarrow NO_2^- + H_2O$$

- Carried out by facultative anaerobes such as *Escherichia coli* (partial reduction to nitrite) and dedicated denitrifiers such as *Pseudomonas* species (complete reduction through to $N_2$ gas)
- Full denitrification pathway: $NO_3^- \rightarrow NO_2^- \rightarrow NO \rightarrow N_2O \rightarrow N_2$
- Uses a modified electron transport chain incorporating nitrate reductase, nitrite reductase, and downstream reductases in place of (or supplementing) Complex IV
- Ecologically significant as the primary biological process returning fixed nitrogen to the atmosphere as $N_2$, closing the nitrogen cycle

#### Sulfate Respiration

$$SO_4^{2-} + 8H^+ + 8e^- \rightarrow H_2S + 4H_2O$$

- Carried out by sulfate-reducing bacteria and archaea (e.g., *Desulfovibrio* species), typically obligate anaerobes found in anoxic sediments, deep subsurface environments, and the human gut
- Produces hydrogen sulfide as an end product, responsible for the characteristic odor of anoxic marine sediments and contributing to microbially induced corrosion of metal infrastructure
- Uses specialized electron transport components including APS reductase and sulfite reductase

#### Methanogenesis

$$CO_2 + 4H_2 \rightarrow CH_4 + 2H_2O$$

- Carried out exclusively by methanogenic archaea (e.g., *Methanobacterium*, *Methanosarcina*), strict anaerobes found in anoxic sediments, ruminant digestive tracts, and engineered anaerobic digesters
- Uses a distinctive set of archaea-specific cofactors (coenzyme M, coenzyme F420, methanofuran) not found in bacterial or eukaryotic metabolism
- A major contributor to biogenic methane, relevant to both natural biogeochemical cycling and anthropogenic greenhouse gas considerations (e.g., livestock enteric fermentation)

#### Other Terminal Acceptors

- **Fe(III) respiration**: certain bacteria (e.g., *Geobacter*, *Shewanella* species) reduce ferric iron to ferrous iron, notable for extracellular electron transfer mechanisms (conductive pili/"nanowires") that allow electron transport to a solid-phase, non-diffusible acceptor outside the cell
- **Fumarate respiration**: some facultative anaerobes can use fumarate as a terminal acceptor, reducing it to succinate — mechanistically notable as the reverse of the aerobic TCA cycle's succinate dehydrogenase reaction, catalyzed instead by a dedicated fumarate reductase

### Diagram: Comparative Terminal Electron Acceptors Across Respiration Types (svg_diagram)

```mermaid
flowchart TD
    NADH["NADH from central metabolism"] --> ETC["Modified electron transport chain"]
    ETC -->|Aerobic respiration| O2["O2 to H2O<br/>E-standard +0.82V<br/>highest ATP yield"]
    ETC -->|Anaerobic: nitrate respiration| NO3["NO3- to N2<br/>E-standard +0.42V"]
    ETC -->|Anaerobic: Fe(III) respiration| Fe["Fe3+ to Fe2+<br/>variable E-standard"]
    ETC -->|Anaerobic: sulfate respiration| SO4["SO4 2- to H2S<br/>E-standard -0.22V"]
    ETC -->|Anaerobic: methanogenesis| CO2["CO2 to CH4<br/>E-standard -0.24V<br/>lowest ATP yield"]
```

### Facultative vs. Obligate Anaerobic Respiration

- **Facultative anaerobes** (e.g., *E. coli*): capable of switching between aerobic respiration (preferred, when $O_2$ is available, due to higher ATP yield) and anaerobic respiration or fermentation when oxygen is depleted; this switching is transcriptionally regulated by oxygen-sensing systems (e.g., the FNR and ArcA/ArcB regulatory systems in *E. coli*, which sense redox state and alter expression of respiratory enzyme genes accordingly)
- **Obligate anaerobes** (e.g., many sulfate reducers, methanogens): lack the enzymatic machinery to detoxify reactive oxygen species effectively (often lacking or having reduced catalase/superoxide dismutase activity) and are typically restricted to strictly anoxic environments, with oxygen exposure being directly toxic

### Ecological and Biogeochemical Significance

Anaerobic respiration pathways collectively drive major global element cycles in anoxic environments (sediments, waterlogged soils, deep subsurface, animal digestive tracts):

- Denitrification closes the nitrogen cycle, converting fixed nitrogen back to atmospheric $N_2$
- Sulfate reduction is central to the sulfur cycle in marine sediments
- Methanogenesis represents a terminal step in anaerobic organic matter decomposition, particularly significant in wetlands and engineered anaerobic digesters used for biogas production
- These pathways typically operate in a redox-tower sequence within stratified anoxic environments (e.g., lake or ocean sediments), with organisms using progressively lower-potential electron acceptors ($NO_3^- \rightarrow Mn^{4+} \rightarrow Fe^{3+} \rightarrow SO_4^{2-} \rightarrow CO_2$) as depth increases and more favorable acceptors are depleted, reflecting the underlying thermodynamic hierarchy

### Worked Example: Predicting Acceptor Usage in a Stratified Sediment Column

**Example**

A sediment core is sampled at increasing depth in an anoxic lake bed, with oxygen absent throughout the sampled range.

Prediction: Following the thermodynamic hierarchy of electron acceptor reduction potentials, microbial communities near the sediment-water interface (shallowest anoxic zone) would be expected to predominantly use the highest-potential available acceptor remaining after oxygen depletion — typically nitrate respiration — while progressively deeper layers, where nitrate has been depleted by the overlying community, would shift toward iron reduction, then sulfate reduction, with methanogenesis dominant only in the deepest, most reducing zones where sulfate has also been exhausted. This zonation directly reflects the same thermodynamic principle ($\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}$) governing ATP yield differences among the respiration types, applied at an ecosystem scale.

### Conclusion

Anaerobic respiration occupies a thermodynamically and mechanistically intermediate position between aerobic respiration and fermentation: it retains the electron-transport-chain-and-chemiosmotic-coupling architecture of aerobic respiration, but substitutes lower-reduction-potential inorganic terminal electron acceptors for oxygen, yielding correspondingly lower but still substantial ATP output via oxidative phosphorylation. Its diverse forms — nitrate, sulfate, iron, and carbon dioxide (methanogenic) respiration — are not merely metabolic curiosities but are foundational drivers of Earth's biogeochemical element cycling in anoxic environments.

**Related Topics**

- Electron transport chain architecture and modified prokaryotic respiratory complexes
- Denitrification and the global nitrogen cycle
- Sulfate-reducing bacteria and biogenic sulfide production
- Methanogenic archaea and biogas/anaerobic digester engineering
- Extracellular electron transfer and microbial nanowires (*Geobacter*, *Shewanella*)
- Facultative anaerobe regulatory systems (FNR, ArcA/ArcB) in *E. coli*
- Redox stratification and thermodynamic sequencing in anoxic sediments