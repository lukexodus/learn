## Simple and Compound Gear Trains


### Overview

A gear train is an assembly of two or more meshing gears used to transmit rotary motion and torque between shafts, typically to achieve a speed or torque ratio not obtainable from a single gear pair, or to connect shafts separated by a distance greater than a single pair of gears could span. Simple and compound gear trains are the two foundational configurations from which more complex arrangements, including epicyclic (planetary) systems, are built. Both configurations rely on the same conjugate-action and tooth-geometry principles established for individual gear pairs (see gear tooth nomenclature and contact ratio calculations), applied here to multi-gear kinematic chains.

### Simple Gear Trains

**Definition.** A simple gear train consists of a series of gears in which each shaft carries exactly one gear, arranged so that each gear meshes with the next in sequence, forming a single chain from input to output.

**Key Points**

- In a simple gear train, **intermediate (idler) gears** — gears between the first (driver) and last (driven) gear in the chain — do not affect the overall speed ratio between the first and last gear; they only affect the direction of rotation of the final gear and allow the input and output shafts to be separated by a greater center distance than a single pair would permit.
- The overall speed ratio of a simple gear train depends **only on the tooth counts of the first and last gears**, regardless of how many idler gears lie between them:

$$\frac{\omega_{out}}{\omega_{in}} = \pm\frac{N_{first}}{N_{last}}$$

- Each meshing pair reverses rotation direction (external gear pairs), so the direction of the final output relative to the input depends on whether the total number of meshes (gear pairs in contact) is odd or even: an odd number of meshes reverses direction relative to input, an even number preserves the original direction.
- Because idler gears do not change the ratio, their tooth counts are typically selected based on packaging (center distance, available space) and strength requirements rather than ratio requirements.

**Worked Example.** A simple gear train has a driver gear with $N_1 = 20$ teeth, two idler gears with $N_2 = 35$ and $N_3 = 28$ teeth, and a final driven gear with $N_4 = 60$ teeth, all external spur gears in sequence.

- Overall ratio: $\dfrac{\omega_4}{\omega_1} = \dfrac{N_1}{N_4} = \dfrac{20}{60} = \dfrac{1}{3}$ — the output rotates at one-third the input speed, regardless of the idler tooth counts.
- Number of meshes: three (gear 1–2, gear 2–3, gear 3–4), an odd number, so the output gear rotates in the **same** direction as the input (each mesh reverses direction; three reversals return to the original sense, since three is odd, counted from a single reversal — note the parity rule: each individual mesh reverses; an odd total count of meshes yields the *opposite* direction from input to output; here three meshes means the output is *reversed* relative to input, not same). To confirm: gear 1 to gear 2 (reversal 1), gear 2 to gear 3 (reversal 2), gear 3 to gear 4 (reversal 3) — three reversals is an odd number of reversals, so **the final direction is opposite to the input direction**.

**Output:** $\omega_4 = \dfrac{1}{3}\omega_1$, rotating opposite to the input direction.

### Compound Gear Trains

**Definition.** A compound gear train contains at least one shaft carrying two (or more) gears rigidly fixed together, rotating at the same angular velocity, where one of the pair meshes with the previous stage and the other meshes with the next stage. This structural difference — multiple gears per intermediate shaft — is what allows compound trains to achieve much larger overall ratios in a compact package than a simple train can.

**Key Points**

- Because each compound shaft's two gears share the same angular velocity, the overall ratio is the **product of the individual stage ratios**, rather than depending only on the first and last gear as in a simple train:

$$\frac{\omega_{out}}{\omega_{in}} = \prod_{i} \left(\pm\frac{N_{driver,i}}{N_{driven,i}}\right)$$

- This multiplicative property is what makes compound trains dramatically more compact than simple trains for achieving large ratios: a simple train reaching a ratio of $100:1$ would generally require a very large final gear (or many stages contributing nothing to the ratio); a compound train can reach the same ratio through several moderate-ratio stages multiplied together.
- Direction of the final output depends on the number of external gear meshes in the chain, following the same odd/even reversal parity as in simple trains, evaluated mesh by mesh through the full compound chain.
- Compound trains are the structural basis for most multi-stage speed reducers and gearboxes, including automotive transmissions (in their fixed-ratio, non-epicyclic forms) and industrial speed reducers.

**Worked Example.** A two-stage compound gear train: Stage 1 has a driver gear $N_1 = 15$ teeth meshing with gear $N_2 = 60$ teeth (mounted on an intermediate shaft). Stage 2: also on that intermediate shaft, gear $N_3 = 18$ teeth (rigidly fixed to $N_2$, same shaft, same speed) meshes with the final output gear $N_4 = 72$ teeth.

- Stage 1 ratio: $\dfrac{\omega_2}{\omega_1} = \dfrac{N_1}{N_2} = \dfrac{15}{60} = \dfrac{1}{4}$
- Stage 2 ratio: $\dfrac{\omega_4}{\omega_3} = \dfrac{N_3}{N_4} = \dfrac{18}{72} = \dfrac{1}{4}$
- Since $\omega_2 = \omega_3$ (same shaft), the overall ratio is the product: $\dfrac{\omega_4}{\omega_1} = \dfrac{1}{4} \times \dfrac{1}{4} = \dfrac{1}{16}$

**Output:** $\omega_4 = \dfrac{1}{16}\omega_1$ — a $16:1$ reduction achieved in two compact stages, versus what would require a single enormous gear pair (or many non-contributing idlers) in a simple train arrangement to achieve the same ratio. Number of external meshes: two (gear 1–2, gear 3–4), an even number, so **output direction matches input direction**.

### Diagram: Simple vs. Compound Train Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380">
<text x="350" y="24" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Simple vs. Compound Gear Train Structure (svg_diagram)</text>


<text x="170" y="55" font-size="12" text-anchor="middle" font-family="sans-serif" font-weight="bold">Simple gear train</text>

<circle cx="70" cy="150" r="30" fill="none" stroke="`#2266cc`" stroke-width="2" />

<text x="70" y="155" font-size="10" text-anchor="middle" font-family="sans-serif">N1</text>

<circle cx="150" cy="150" r="45" fill="none" stroke="#333" stroke-width="2" />

<text x="150" y="155" font-size="10" text-anchor="middle" font-family="sans-serif">N2 (idler)</text>

<circle cx="255" cy="150" r="35" fill="none" stroke="#333" stroke-width="2" />

<text x="255" y="155" font-size="10" text-anchor="middle" font-family="sans-serif">N3 (idler)</text>

<circle cx="330" cy="150" r="55" fill="none" stroke="`#cc4422`" stroke-width="2" />

<text x="330" y="155" font-size="10" text-anchor="middle" font-family="sans-serif">N4</text>

<text x="200" y="240" font-size="10" text-anchor="middle" font-family="sans-serif">Ratio depends only on N1 and N4</text>

<text x="200" y="255" font-size="10" text-anchor="middle" font-family="sans-serif">Idlers N2, N3 set direction/spacing only</text>



<text x="540" y="55" font-size="12" text-anchor="middle" font-family="sans-serif" font-weight="bold">Compound gear train</text>

<circle cx="470" cy="150" r="20" fill="none" stroke="`#2266cc`" stroke-width="2" />

<text x="470" y="155" font-size="9" text-anchor="middle" font-family="sans-serif">N1</text>

<circle cx="540" cy="150" r="45" fill="none" stroke="#333" stroke-width="2" />

<circle cx="540" cy="150" r="22" fill="none" stroke="#333" stroke-width="2" stroke-dasharray="3,2" />

<text x="540" y="130" font-size="8" text-anchor="middle" font-family="sans-serif">N2</text>

<text x="540" y="175" font-size="8" text-anchor="middle" font-family="sans-serif">N3</text>

<line x1="540" y1="105" x2="540" y2="195" stroke="#111" stroke-width="1" />

<text x="595" y="195" font-size="8" text-anchor="middle" font-family="sans-serif">same shaft, same ω</text>

<circle cx="630" cy="150" r="55" fill="none" stroke="`#cc4422`" stroke-width="2" />

<text x="630" y="155" font-size="10" text-anchor="middle" font-family="sans-serif">N4</text>

<text x="550" y="255" font-size="10" text-anchor="middle" font-family="sans-serif">Ratio = (N1/N2) x (N3/N4)</text>

<text x="550" y="270" font-size="10" text-anchor="middle" font-family="sans-serif">Compact, large overall reduction</text>

</svg>

### Ratio and Direction Determination Flow

```mermaid
flowchart TD
    A[Identify gear train type: simple or compound] --> B{Simple train: one gear per shaft?}
    B -->|Yes| C[Overall ratio = N_first / N_last only]
    B -->|No, compound: multiple gears per intermediate shaft| D[Identify each meshing stage pair]
    D --> E[Compute each stage ratio = N_driver / N_driven]
    E --> F[Multiply all stage ratios together for overall ratio]
    C --> G[Count total number of external meshes in chain]
    F --> G
    G --> H{Total mesh count odd or even?}
    H -->|Odd| I[Output direction reversed relative to input]
    H -->|Even| J[Output direction same as input]
```

### Design Considerations

**Key Points**

- **Simple trains** are preferred when the required ratio is modest and the primary need is direction control or bridging a center distance, since adding idlers costs space and mass without providing ratio benefit.
- **Compound trains** are preferred when large overall ratios are required in a compact envelope, since the multiplicative stacking of stage ratios achieves far more reduction per unit of package volume and mass than a simple train's single-pair-dependent ratio.
- Contact ratio, interference, and undercutting considerations (see interference and its avoidance) apply independently to **each meshing pair** within either train type; a compound train's overall ratio does not exempt any individual stage from standard tooth-count and pressure-angle interference checks.
- Bearing and shaft design in compound trains must account for the intermediate shafts carrying two gears each, which may impose different loading and support requirements than the single-gear shafts of a simple train.

**Conclusion**

Simple gear trains achieve a ratio determined solely by the first and last gear in the chain, with any intermediate idlers serving only direction and spacing functions, while compound gear trains — by rigidly coupling multiple gears per intermediate shaft — multiply the ratios of each individual stage together, enabling much larger overall speed or torque ratios within a substantially more compact arrangement, at the cost of more complex shaft and bearing design.

**Related Topics**

- Epicyclic (planetary) gear train kinematics and the tabular/formula method for ratio analysis
- Reverted gear trains (compound trains with coincident input/output axes)
- Gear train efficiency and power loss accumulation across multiple meshing stages
- Torque multiplication and its relationship to speed ratio in a gear train
- Direction-of-rotation analysis for gear trains including internal (ring) gears