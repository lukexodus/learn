## Oxygen Hemoglobin Dissociation Curve

### Overview

The oxygen-hemoglobin dissociation curve is a graphical and mathematical description of the relationship between the partial pressure of oxygen ($PO_2$) and hemoglobin oxygen saturation ($SO_2$). Its characteristic sigmoidal shape — rather than a simple hyperbolic relationship — arises directly from cooperative binding among hemoglobin's four oxygen-binding subunits, and this shape has specific physiological consequences for oxygen loading in the lungs and unloading in peripheral tissue. This item refers to the general concept of cooperative binding and hemoglobin structure introduced under Blood Composition and Hematopoiesis, and provides the quantitative and curve-shape treatment in depth.

### Why the Curve is Sigmoidal, Not Hyperbolic

**Key Points**

- Myoglobin, a single-subunit oxygen-binding protein, exhibits a simple hyperbolic binding curve, since it has only one binding site and no cooperative interactions
- Hemoglobin, a tetramer of four subunits, exhibits **positive cooperativity**: binding of the first $O_2$ molecule induces a conformational change (the transition from the low-affinity "T" or tense state to the high-affinity "R" or relaxed state) that increases the binding affinity of the remaining three subunits
- This progressive affinity increase across sequential binding events produces the sigmoidal shape — the curve rises slowly at very low $PO_2$ (T-state dominant, low affinity), then rises steeply through the mid-range (as increasing R-state fraction accelerates binding), then plateaus at high $PO_2$ (approaching full saturation, all subunits in R-state)

```mermaid
flowchart LR
    T0["T-state (0 O2 bound)<br/>Low affinity"] -->|"O2 binds"| T1["1 O2 bound<br/>Affinity increases"]
    T1 -->|"O2 binds"| T2["2 O2 bound<br/>Affinity increases further"]
    T2 -->|"O2 binds"| T3["3 O2 bound<br/>Near-R-state affinity"]
    T3 -->|"O2 binds"| R4["R-state (4 O2 bound)<br/>Highest affinity"]
```

### The Hill Equation

The cooperative binding behavior is quantitatively described by the Hill equation:

$$SO_2 = \frac{PO_2^n}{P_{50}^n + PO_2^n}$$

where $SO_2$ is fractional hemoglobin saturation, $PO_2$ is the partial pressure of oxygen, $P_{50}$ is the partial pressure at which hemoglobin is 50% saturated, and $n$ is the Hill coefficient — a quantitative index of the degree of cooperativity.

**Key Points**

- For human hemoglobin, the Hill coefficient is typically cited around $n \approx 2.8$–$3$ (less than the theoretical maximum of 4, since binding cooperativity, while strong, is not perfectly all-or-none across the four subunits)
- A Hill coefficient of $n = 1$ would produce a simple hyperbolic curve (no cooperativity, as in myoglobin); higher values of $n$ produce increasingly sigmoidal curves
- [Inference — the precise numeric value of $n$ is a measured biophysical parameter that varies slightly depending on measurement conditions (pH, temperature, 2,3-BPG concentration) and the specific experimental technique used] The Hill coefficient should be understood as an empirical descriptor of curve steepness rather than a literal count of a specific molecular mechanism step

### P50 — The Standard Index of Hemoglobin Affinity

**Key Points**

- $P_{50}$ is defined as the $PO_2$ at which hemoglobin is 50% saturated, and serves as the standard single-number summary of overall hemoglobin oxygen affinity
- Normal adult $P_{50}$ is approximately 26–27 mmHg under standard physiological conditions (37°C, pH 7.4)
- A **rightward-shifted curve** (decreased affinity, easier O₂ unloading) corresponds to an **increased** $P_{50}$ — more $PO_2$ is required to achieve 50% saturation because hemoglobin binds oxygen less readily
- A **leftward-shifted curve** (increased affinity, easier O₂ loading, harder unloading) corresponds to a **decreased** $P_{50}$
- $P_{50}$ therefore functions as a single quantitative marker capturing the net effect of all the modulating factors (pH, $PCO_2$, temperature, 2,3-BPG, hemoglobin variant) discussed under Gas Transport in Blood, without needing to track each factor's individual contribution separately

### The Plateau and Steep Portions — Physiological Significance

```mermaid
flowchart TD
    Plateau["Plateau Region (~PO2 60-100 mmHg)<br/>Saturation changes little with PO2 changes"] --> Lung["Corresponds to alveolar/arterial PO2 range"]
    Lung --> Benefit1["Loading is 'buffered' against moderate<br/>drops in ambient/alveolar PO2<br/>(e.g., moderate altitude)"]
    Steep["Steep Region (~PO2 10-40 mmHg)<br/>Saturation changes sharply with PO2 changes"] --> Tissue["Corresponds to peripheral tissue PO2 range"]
    Tissue --> Benefit2["Small drops in tissue PO2 unload<br/>large amounts of O2<br/>(efficient extraction)"]
```

**Key Points**

- The flat upper plateau, spanning roughly the normal alveolar/arterial $PO_2$ range, means arterial saturation remains high (typically still above ~90%) even with a meaningful reduction in alveolar $PO_2$ — this is [Inference — a well-established functional interpretation of curve shape, though the specific degree of protection depends on the magnitude and rate of the PO2 change] often cited as providing a margin of safety for oxygen loading under conditions of mildly reduced inspired oxygen, such as moderate altitude, without requiring compensatory changes in hemoglobin affinity
- The steep middle/lower portion, spanning the $PO_2$ range typical of peripheral tissue, means a relatively small further drop in tissue $PO_2$ produces a comparatively large amount of oxygen unloading — this steepness is precisely what makes hemoglobin an efficient oxygen delivery system, since a small tissue $PO_2$ gradient can drive substantial oxygen release exactly where oxygen consumption has locally lowered $PO_2$

### Quantifying Curve Shifts

A rightward or leftward shift changes $P_{50}$ without necessarily changing the maximum saturation achievable at high $PO_2$ (assuming no reduction in functional hemoglobin, as would occur with carbon monoxide binding or methemoglobinemia, which reduce the plateau itself rather than merely shifting $P_{50}$).

| Curve Change | $P_{50}$ Change | Physiological Driver | Net Effect |
| --- | --- | --- | --- |
| Right shift | Increased | ↑ CO₂, ↓ pH, ↑ temperature, ↑ 2,3-BPG | Facilitates O₂ unloading at tissue |
| Left shift | Decreased | ↓ CO₂, ↑ pH, ↓ temperature, ↓ 2,3-BPG, fetal hemoglobin | Facilitates O₂ loading at lung; impairs unloading at tissue |
| Downward shift of plateau (not a P50 shift) | N/A (reduced maximum saturation) | Carbon monoxide poisoning, methemoglobinemia | Reduced total oxygen-carrying capacity independent of affinity |

This distinction — a shift in $P_{50}$ (horizontal displacement of the curve) versus a reduction in maximum achievable saturation (vertical compression of the curve) — is an important quantitative distinction: the former reflects altered binding affinity among available hemoglobin, while the latter reflects a reduction in the effective number of functional oxygen-binding sites, a mechanistically distinct problem.

### Arterial vs. Mixed Venous Points on the Curve

Under typical resting physiological conditions, arterial blood ($PaO_2 \approx 100$ mmHg) sits on the flat plateau portion of the curve (saturation ~97–98%), while mixed venous blood ($P\bar{v}O_2 \approx 40$ mmHg) sits on the steeper portion of the curve (saturation ~75%) — illustrating that under resting conditions, only a fraction of the oxygen carried by arterial blood is actually extracted by tissue during a single circulatory pass, leaving a substantial reserve extractable during increased metabolic demand (e.g., exercise) without requiring an increase in cardiac output alone.

### SVG: Oxygen-Hemoglobin Dissociation Curve — Quantitative Features (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420">
<rect width="720" height="420" fill="#ffffff" />
<text x="360" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">O2-Hemoglobin Dissociation Curve: Key Points (svg_diagram)</text>
<line x1="80" y1="360" x2="660" y2="360" stroke="#333" stroke-width="1.5" />
<line x1="80" y1="60" x2="80" y2="360" stroke="#333" stroke-width="1.5" />
<text x="370" y="395" font-size="12" text-anchor="middle" fill="#333">PO2 (mmHg)</text>
<text x="35" y="210" font-size="12" text-anchor="middle" fill="#333" transform="rotate(-90 35 210)">% Saturation</text>

<text x="72" y="365" font-size="9" text-anchor="end" fill="#666">0</text>

<text x="72" y="65" font-size="9" text-anchor="end" fill="#666">100</text>

<text x="72" y="210" font-size="9" text-anchor="end" fill="#666">50</text>



<path d="M 80,355 C 150,350 180,330 210,280 C 250,210 290,140 360,100 C 450,75 550,68 660,65" fill="none" stroke="`#1a5fb4`" stroke-width="2.5" />


<line x1="210" y1="210" x2="210" y2="360" stroke="#c01c28" stroke-dasharray="4,3" stroke-width="1" />
<line x1="80" y1="210" x2="210" y2="210" stroke="#c01c28" stroke-dasharray="4,3" stroke-width="1" />
<circle cx="210" cy="245" r="4" fill="#c01c28" />
<text x="215" y="230" font-size="10" fill="#c01c28" font-weight="bold">P50 ≈ 26-27 mmHg</text>

<circle cx="230" cy="255" r="5" fill="#2ec27e" />
<text x="238" y="255" font-size="10" fill="#2ec27e" font-weight="bold">Mixed venous (~40 mmHg, ~75%)</text>

<circle cx="480" cy="80" r="5" fill="#e5a50a" />
<text x="490" y="75" font-size="10" fill="#e5a50a" font-weight="bold">Arterial (~100 mmHg, ~97-98%)</text>


<text x="150" y="310" font-size="10" fill="#555">Steep region</text>

<text x="150" y="323" font-size="9" fill="#555">(tissue PO2 range)</text>

<text x="500" y="105" font-size="10" fill="#555">Plateau region</text>

<text x="500" y="118" font-size="9" fill="#555">(alveolar/arterial PO2 range)</text>

</svg>

### Related Topics

- Gas Transport in Blood
- Blood Composition and Hematopoiesis
- Control of Ventilation and Chemoreceptor Function
- High-Altitude and Hypoxic Adaptation Physiology
- Carbon Monoxide Poisoning and Hypoxia Classification
- Exercise Physiology: Oxygen Extraction and Delivery