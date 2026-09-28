## Resting Membrane Potential

### Overview

The resting membrane potential (RMP) is the stable, non-zero voltage difference (typically approximately -70 mV in mammalian neurons, cytoplasm negative relative to extracellular fluid) that exists across the plasma membrane of an unstimulated excitable cell. It arises from the interplay of unequal ion concentration gradients, selective membrane permeability, and active transport, and provides the electrochemical baseline from which all graded potentials and action potentials depart.

### Establishing Ion Gradients: The Na+/K+-ATPase

The **sodium-potassium pump** ($\text{Na}^+/\text{K}^+$-ATPase) actively transports 3 $\text{Na}^+$ ions out of the cell for every 2 $\text{K}^+$ ions pumped in, using the energy of one ATP hydrolysis per cycle:

$$3\text{Na}^+_{in} + 2\text{K}^+_{out} + \text{ATP} \rightarrow 3\text{Na}^+_{out} + 2\text{K}^+_{in} + \text{ADP} + P_i$$

This establishes and maintains the characteristic transmembrane concentration gradients (approximate mammalian neuron values):

| Ion | Intracellular (mM) | Extracellular (mM) | Gradient Direction (into cell) |
| --- | --- | --- | --- |
| $\text{Na}^+$ | ~15 | ~145 | Strongly inward |
| $\text{K}^+$ | ~150 | ~5 | Strongly outward |
| $\text{Cl}^-$ | ~10 | ~110 | Inward |
| $\text{Ca}^{2+}$ | ~0.0001 | ~2 | Strongly inward |

Because the pump is electrogenic (moving unequal numbers of net positive charges each cycle, 3 out vs. 2 in), it makes a small direct contribution to the negative resting potential, though the dominant contribution comes from passive ion diffusion through leak channels, described below.

### The Equilibrium Potential: The Nernst Equation

For any single ion, the **equilibrium potential** is the membrane voltage at which the electrical force driving that ion across the membrane exactly balances the chemical (concentration) force, resulting in zero net flux of that ion:

$$E_{ion} = \frac{RT}{zF}\ln\frac{[ion]_{out}}{[ion]_{in}}$$

At body temperature, this simplifies (using the base-10 logarithm form, the **Nernst equation**) to approximately:

$$E_{ion} \approx \frac{61.5 \text{ mV}}{z} \log_{10}\frac{[ion]_{out}}{[ion]_{in}}$$

Using the typical mammalian neuron concentrations above:

- $E_{K^+} \approx -90 \text{ mV}$
- $E_{Na^+} \approx +60 \text{ mV}$
- $E_{Cl^-} \approx -65 \text{ mV}$ (varies depending on whether $\text{Cl}^-$ is actively regulated or near passive equilibrium in a given cell type)
- $E_{Ca^{2+}} \approx +120 \text{ to } +130 \text{ mV}$

Each of these values represents the voltage the membrane would settle at **if it were permeable exclusively to that one ion**. The measured resting potential (~-70 mV) sits closest to, but not exactly at, $E_{K^+}$, reflecting the fact that resting membrane permeability, while dominated by $\text{K}^+$, is not exclusively $\text{K}^+$-permeable.

### The Goldman-Hodgkin-Katz (GHK) Equation

Because the resting membrane is permeable to multiple ion species simultaneously (via non-gated "leak" channels), the actual resting potential is better predicted by the **GHK equation**, which weights each ion's equilibrium potential by its relative membrane permeability:

$$V_m = \frac{RT}{F}\ln\frac{P_{K}[K^+]_{out} + P_{Na}[Na^+]_{out} + P_{Cl}[Cl^-]_{in}}{P_{K}[K^+]_{in} + P_{Na}[Na^+]_{in} + P_{Cl}[Cl^-]_{out}}$$

Note that $\text{Cl}^-$ terms are inverted (inside/outside reversed) relative to the cation terms, reflecting its negative charge.

**Key implication**: At rest, the membrane's permeability to $\text{K}^+$ ($P_K$) is substantially higher than its permeability to $\text{Na}^+$ ($P_{Na}$) — typically cited as roughly a 25:1 to 40:1 ratio in resting neurons, depending on cell type and the specific leak channel population expressed — which is why the resting potential lies much closer to $E_{K^+}$ (-90 mV) than to $E_{Na^+}$ (+60 mV), rather than sitting exactly at either value or at some simple average.

[Inference: The precise $P_K$:$P_{Na}$ ratio varies meaningfully by neuron type and by the density of specific leak channel subtypes (e.g., two-pore-domain $\text{K}^+$ channels) expressed, so single "typical" ratios cited in textbooks should be understood as representative approximations rather than universal constants.]

### Why Resting Potential Is Closer to E_K+ Than E_Na+

The dominance of $\text{K}^+$ permeability at rest arises primarily from the relative abundance of **$\text{K}^+$ leak channels** (particularly two-pore-domain potassium channels) compared to the much sparser population of open, non-gated $\text{Na}^+$-permeable pathways in the resting state. Voltage-gated $\text{Na}^+$ channels are present in high density (especially at the axon hillock and nodes of Ranvier) but remain **closed** at resting potential, contributing negligibly to resting permeability; they only open upon depolarization past threshold, which is the basis of action potential initiation rather than resting potential maintenance.

### Role of the Na+/K+-ATPase in Maintaining (Not Generating) the Gradient

It is a common conceptual distinction, worth stating explicitly: the **resting potential itself is generated primarily by passive ion diffusion** down the concentration gradients (weighted by relative permeabilities, as in the GHK equation), not directly by the pump's electrogenic current. The pump's essential role is to **continuously counteract the slow passive leak** of $\text{Na}^+$ into and $\text{K}^+$ out of the cell that would otherwise gradually dissipate the concentration gradients over time (minutes to hours, depending on cell surface-to-volume ratio and leak channel density), thereby maintaining the gradients that diffusion then uses to establish the voltage. The pump's own electrogenic contribution to the resting voltage itself is typically only a few millivolts.

### Chloride: A Partial Exception

Unlike $\text{Na}^+$ and $\text{K}^+$, $\text{Cl}^-$ in many neurons is close to passive electrochemical equilibrium at rest (i.e., $E_{Cl^-}$ is close to the resting membrane potential), meaning $\text{Cl}^-$ often contributes comparatively little net driving force at baseline. However, this is cell-type dependent: in some neurons, active $\text{Cl}^-$ transporters (e.g., KCC2, which extrudes $\text{Cl}^-$) set $E_{Cl^-}$ more negative than the resting potential, which is functionally important for inhibitory (GABAergic/glycinergic) synaptic transmission, since $\text{Cl}^-$ influx through GABA-A receptors then produces hyperpolarization (or effective "shunting" inhibition even without much hyperpolarization, depending on the exact relationship between $E_{Cl^-}$ and resting potential in that specific cell).

### Diagram: Ion Gradients and Resting Potential (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 480">
<text x="410" y="26" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a1a">Resting Membrane Potential (svg_diagram)</text>

<rect x="300" y="80" width="220" height="20" fill="#e5e7eb" stroke="#374151" stroke-width="1" />
<text x="410" y="70" text-anchor="middle" font-size="11" fill="#374151">Plasma Membrane</text>


<text x="410" y="55" text-anchor="middle" font-size="11" font-weight="bold" fill="`#374151`">Extracellular (+)</text>

<text x="410" y="300" text-anchor="middle" font-size="11" font-weight="bold" fill="`#374151`">Intracellular (−)</text>


<rect x="330" y="80" width="30" height="20" fill="#dbeafe" stroke="#2563eb" />
<text x="345" y="130" text-anchor="middle" font-size="9" fill="#1e3a8a">K+ leak</text>
<text x="345" y="145" text-anchor="middle" font-size="9" fill="#1e3a8a">channel</text>
<text x="345" y="160" text-anchor="middle" font-size="9" fill="#1e3a8a">(high density,</text>
<text x="345" y="173" text-anchor="middle" font-size="9" fill="#1e3a8a">open at rest)</text>
<line x1="345" y1="100" x2="345" y2="180" stroke="#2563eb" stroke-width="2" stroke-dasharray="3,2" />
<text x="345" y="195" text-anchor="middle" font-size="8" fill="#1e3a8a">K+ efflux (down gradient)</text>

<rect x="410" y="80" width="30" height="20" fill="#fee2e2" stroke="#dc2626" />
<text x="425" y="130" text-anchor="middle" font-size="9" fill="#7f1d1d">Voltage-gated</text>
<text x="425" y="143" text-anchor="middle" font-size="9" fill="#7f1d1d">Na+ channel</text>
<text x="425" y="156" text-anchor="middle" font-size="9" fill="#7f1d1d">(CLOSED at rest,</text>
<text x="425" y="169" text-anchor="middle" font-size="9" fill="#7f1d1d">minimal leak)</text>

<rect x="470" y="80" width="40" height="20" fill="#dcfce7" stroke="#16a34a" />
<text x="490" y="130" text-anchor="middle" font-size="9" fill="#14532d">Na+/K+-ATPase</text>
<text x="490" y="143" text-anchor="middle" font-size="9" fill="#14532d">3 Na+ out :</text>
<text x="490" y="156" text-anchor="middle" font-size="9" fill="#14532d">2 K+ in</text>
<text x="490" y="169" text-anchor="middle" font-size="9" fill="#14532d">(maintains gradient)</text>
<rect x="80" y="230" width="660" height="220" rx="6" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="410" y="255" text-anchor="middle" font-size="12" font-weight="bold" fill="#374151">Equilibrium Potentials vs. Resting Potential</text>
<line x1="150" y1="280" x2="700" y2="280" stroke="#9ca3af" stroke-width="1" />
<text x="130" y="284" text-anchor="end" font-size="9" fill="#374151">mV</text>


<text x="150" y="300" font-size="9" fill="`#374151`">-90 (E_K+)</text>

<circle cx="220" cy="280" r="4" fill="`#2563eb`" />

<text x="330" y="300" font-size="9" fill="`#374151`">-70 (Resting V_m)</text>

<circle cx="400" cy="280" r="5" fill="`#111827`" />

<text x="500" y="300" font-size="9" fill="`#374151`">-65 (E_Cl-)</text>

<circle cx="500" cy="280" r="4" fill="`#7c3aed`" />

<text x="620" y="300" font-size="9" fill="`#374151`">+60 (E_Na+)</text>

<circle cx="680" cy="280" r="4" fill="`#dc2626`" />

<text x="410" y="340" text-anchor="middle" font-size="10" fill="`#374151`">Resting potential sits close to E_K+ because P_K &gt;&gt; P_Na at rest</text>

<text x="410" y="360" text-anchor="middle" font-size="10" fill="`#374151`">(GHK equation weights each ion's contribution by its relative permeability)</text>

<text x="410" y="385" text-anchor="middle" font-size="10" fill="`#374151`">Na+/K+-ATPase maintains gradients but contributes only a few mV directly</text>

<text x="410" y="405" text-anchor="middle" font-size="10" fill="`#374151`">to the voltage itself (electrogenic 3:2 stoichiometry)</text>

</svg>

### Conceptual Flow: From Gradients to Resting Potential

```mermaid
flowchart TD
    A[Na+/K+-ATPase: 3 Na+ out, 2 K+ in per cycle, ATP-dependent] --> B[Establishes and maintains concentration gradients]
    B --> C[Na+: high outside, low inside]
    B --> D[K+: high inside, low outside]
    C --> E[Nernst equation: E_Na+ approx +60 mV]
    D --> F[Nernst equation: E_K+ approx -90 mV]
    G[Resting leak channel permeabilities: P_K much greater than P_Na] --> H[GHK equation weights each ion's equilibrium potential by permeability]
    E --> H
    F --> H
    H --> I[Resting membrane potential approx -70 mV, closer to E_K+]
    A -->|Small direct electrogenic contribution, few mV| I
```

**Key Points**

- The resting membrane potential is generated primarily by passive $\text{K}^+$ diffusion down its concentration gradient through abundant leak channels, not primarily by the direct electrogenic current of the $\text{Na}^+/\text{K}^+$-ATPase.
- The pump's essential role is to continuously maintain the concentration gradients against passive leak, rather than to directly generate the voltage itself.
- The Nernst equation gives the equilibrium potential for one ion in isolation; the GHK equation combines multiple ions weighted by relative permeability to predict the actual resting potential.
- Voltage-gated $\text{Na}^+$ channels are closed at rest and contribute negligibly to resting permeability, only becoming relevant once depolarization reaches threshold.

**Related Topics**

- The Action Potential: Ionic Basis and Propagation
- Synaptic Transmission and Neurotransmitter Release
- Neuron Structure and Glia
- Graded Potentials and Synaptic Integration
- GABAergic Inhibition and Chloride Channel Physiology
- Cardiac Action Potentials (Comparative Ion Channel Physiology)