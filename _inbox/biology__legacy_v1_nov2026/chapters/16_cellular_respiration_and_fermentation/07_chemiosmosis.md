## Chemiosmosis

Chemiosmosis is the process by which energy stored in a transmembrane electrochemical gradient of ions, most commonly protons ($\text{H}^+$), is used to drive a biological process, typically the phosphorylation of ADP to ATP by the enzyme ATP synthase. It is the central energy-coupling mechanism of oxidative phosphorylation in mitochondria, photophosphorylation in chloroplasts, and respiration and photosynthesis in many bacteria and archaea. The chemiosmotic theory was proposed by Peter Mitchell in 1961 and earned him the 1978 Nobel Prize in Chemistry.

### Overview

Cells need a way to couple energy-releasing redox reactions (electron transfer from NADH or $\text{FADH}_2$ to $\text{O}_2$) to an energy-requiring reaction (ADP + $\text{P}_i$ → ATP). Chemiosmosis solves this by using the membrane as an intermediate energy store:

1. Exergonic electron transfer is coupled to active proton pumping across a membrane that is impermeable to protons.
2. The pumping builds a proton gradient with two components: a concentration (pH) difference and an electrical potential difference.
3. The stored energy is the **proton-motive force (PMF, $\Delta p$)**.
4. Protons flow back down their gradient through a dedicated channel, the $F_0$ sector of ATP synthase. The released energy drives ATP synthesis.

**Key Points**

- The membrane acts as a capacitor and the proton gradient as stored free energy.
- Coupling is indirect. Electron transport and ATP synthesis are linked only through the gradient, not through a shared chemical intermediate.
- The same principle powers flagellar rotation, secondary active transport, protein import, and heat production by uncoupling proteins.

### Historical Development

| Year | Contributor(s) | Contribution |
| --- | --- | --- |
| 1961 | Peter Mitchell | Proposed the chemiosmotic coupling hypothesis, in opposition to the then-dominant "chemical coupling" model, which sought a high-energy phosphorylated intermediate |
| 1966 | Jagendorf & Uribe | "Acid-bath" experiment: chloroplast thylakoids equilibrated at pH 4 and then moved to pH 8 with ADP + $\text{P}_i$ synthesized ATP in the dark |
| 1974 | Racker & Stoeckenius | Reconstituted liposomes containing light-driven proton pump bacteriorhodopsin and bovine $F_0F_1$ ATP synthase. Light produced ATP, showing the two components are sufficient |
| 1978 | Mitchell | Nobel Prize in Chemistry |
| 1979 | Paul Boyer (proposal) | Binding-change mechanism for ATP synthase, with rotational catalysis |
| 1994 | John Walker | Crystal structure of bovine mitochondrial $F_1$, supporting rotational catalysis |
| 1997 | Noji, Yoshida et al. | Direct video observation of $\gamma$-subunit rotation in single $F_1$ molecules |
| 1997 | Boyer & Walker (with Skou) | Nobel Prize in Chemistry for ATP synthase mechanism |

### Prerequisite Refresher: Electron Transport Chain

The **electron transport chain (ETC)** is a series of membrane-embedded protein complexes and mobile carriers in the inner mitochondrial membrane (eukaryotes), the thylakoid membrane (chloroplasts), or the plasma membrane (prokaryotes). In mitochondria it contains:

- **Complex I (NADH:ubiquinone oxidoreductase):** oxidizes NADH, reduces ubiquinone (Q) to ubiquinol ($\text{QH}_2$), and pumps about 4 $\text{H}^+$ per 2 $e^-$.
- **Complex II (succinate dehydrogenase):** passes electrons from succinate ($\text{FADH}_2$) to Q. It pumps no protons.
- **Complex III (cytochrome $bc_1$):** transfers electrons from $\text{QH}_2$ to cytochrome $c$ via the Q cycle, translocating about 4 $\text{H}^+$ per 2 $e^-$ (net of those released from $\text{QH}_2$ oxidation).
- **Complex IV (cytochrome $c$ oxidase):** reduces $\tfrac{1}{2}\text{O}_2$ to $\text{H}_2\text{O}$ and pumps about 2 $\text{H}^+$ per 2 $e^-$.
- **Mobile carriers:** ubiquinone (lipid-soluble, within the membrane) and cytochrome $c$ (water-soluble, in the intermembrane space).

Stoichiometries are consensus estimates and may vary slightly by organism and experimental method.

### The Chemiosmotic Mechanism, Step by Step

1. **Electron donation:** NADH (and $\text{FADH}_2$) from glycolysis, pyruvate oxidation, and the citric acid cycle deliver electrons to the ETC.
2. **Exergonic electron flow:** Electrons move toward carriers with progressively higher reduction potential, ending at $\text{O}_2$ (the terminal electron acceptor).
3. **Proton pumping:** Complexes I, III, and IV use the released energy to move $\text{H}^+$ from the matrix to the intermembrane space.
4. **Gradient formation:** The intermembrane space becomes more acidic and positively charged. The matrix becomes more alkaline and negatively charged.
5. **Proton return:** The inner membrane is impermeable to $\text{H}^+$, so protons return only through specific channels. The main one is ATP synthase.
6. **ATP synthesis:** Proton flow through $F_0$ rotates the $c$-ring and the attached central stalk. This drives conformational changes in $F_1$ that synthesize ATP.

```mermaid
flowchart TD
    A["NADH / FADH2 oxidation"] --> B["Electron transport: Complexes I, III, IV"]
    B --> C["H+ pumped from matrix to intermembrane space"]
    B --> H["Electrons reduce O2 to H2O at Complex IV"]
    C --> D["Proton-motive force: electrical + chemical gradient"]
    D --> E["H+ flows back through F0 of ATP synthase"]
    E --> F["c-ring rotation turns gamma subunit"]
    F --> G["F1 binding change: ADP + Pi to ATP"]
    D -.-> I["Alternative uses: metabolite transport, protein import, heat via UCP1"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 480" width="100%" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Chemiosmosis at the Inner Mitochondrial Membrane (svg_diagram)</title>
<rect x="0" y="0" width="820" height="480" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Chemiosmosis at the Inner Mitochondrial Membrane (svg_diagram)</text>
<rect x="10" y="50" width="800" height="140" fill="#fdf2e0" />
<rect x="10" y="230" width="800" height="230" fill="#e4f0fb" />
<rect x="10" y="190" width="800" height="40" fill="#e0d3b8" stroke="#8a7a55" stroke-width="1.5" />
<text x="20" y="72" fill="#7a4a00" font-weight="bold">Intermembrane space</text>
<text x="20" y="90" fill="#7a4a00">High [H+], low pH, positive (+)</text>
<text x="20" y="440" fill="#1a4f7a" font-weight="bold">Matrix</text>
<text x="20" y="456" fill="#1a4f7a">Low [H+], higher pH, negative (−)</text>
<text x="780" y="208" text-anchor="end" fill="#5a4b2a" font-size="12">Inner mitochondrial membrane</text>
<rect x="70" y="165" width="100" height="90" rx="12" fill="#7fb3d5" stroke="#1f618d" stroke-width="2" />
<text x="120" y="215" text-anchor="middle" font-weight="bold" fill="#0b2a40">Complex I</text>
<rect x="250" y="165" width="100" height="90" rx="12" fill="#82c99a" stroke="#1e8449" stroke-width="2" />
<text x="300" y="215" text-anchor="middle" font-weight="bold" fill="#0b3a1d">Complex III</text>
<rect x="420" y="165" width="100" height="90" rx="12" fill="#f0b27a" stroke="#a04000" stroke-width="2" />
<text x="470" y="215" text-anchor="middle" font-weight="bold" fill="#4a1f00">Complex IV</text>
<circle cx="210" cy="210" r="14" fill="#f9e79f" stroke="#7d6608" stroke-width="1.5" />
<text x="210" y="215" text-anchor="middle" font-weight="bold" fill="#5a4a00">Q</text>
<circle cx="385" cy="130" r="14" fill="#f5b7b1" stroke="#922b21" stroke-width="1.5" />
<text x="385" y="135" text-anchor="middle" font-weight="bold" fill="#641e16">c</text>
<line x1="170" y1="210" x2="194" y2="210" stroke="#555555" stroke-width="2" stroke-dasharray="4 3" marker-end="url(#arrowGrey)" />
<line x1="226" y1="210" x2="250" y2="210" stroke="#555555" stroke-width="2" stroke-dasharray="4 3" marker-end="url(#arrowGrey)" />
<path d="M 335 165 Q 345 130 371 130" fill="none" stroke="#555555" stroke-width="2" stroke-dasharray="4 3" marker-end="url(#arrowGrey)" />
<path d="M 399 130 Q 440 130 450 165" fill="none" stroke="#555555" stroke-width="2" stroke-dasharray="4 3" marker-end="url(#arrowGrey)" />
<text x="258" y="150" fill="#555555" font-size="11">e− flow (dashed)</text>
<line x1="95" y1="165" x2="95" y2="105" stroke="#c0392b" stroke-width="3" marker-end="url(#arrowRed)" />
<line x1="145" y1="165" x2="145" y2="105" stroke="#c0392b" stroke-width="3" marker-end="url(#arrowRed)" />
<text x="120" y="98" text-anchor="middle" fill="#c0392b" font-weight="bold">4 H+</text>
<line x1="275" y1="165" x2="275" y2="105" stroke="#c0392b" stroke-width="3" marker-end="url(#arrowRed)" />
<line x1="325" y1="165" x2="325" y2="105" stroke="#c0392b" stroke-width="3" marker-end="url(#arrowRed)" />
<text x="300" y="98" text-anchor="middle" fill="#c0392b" font-weight="bold">4 H+</text>
<line x1="470" y1="165" x2="470" y2="105" stroke="#c0392b" stroke-width="3" marker-end="url(#arrowRed)" />
<text x="470" y="98" text-anchor="middle" fill="#c0392b" font-weight="bold">2 H+</text>
<rect x="620" y="165" width="80" height="90" rx="10" fill="#c39bd3" stroke="#6c3483" stroke-width="2" />
<text x="660" y="205" text-anchor="middle" font-weight="bold" fill="#2e0f3d">F0</text>
<text x="660" y="222" text-anchor="middle" font-size="11" fill="#2e0f3d">c-ring + a</text>
<rect x="650" y="255" width="20" height="25" fill="#a569bd" stroke="#6c3483" stroke-width="1.5" />
<circle cx="660" cy="320" r="42" fill="#af7ac5" stroke="#6c3483" stroke-width="2" />
<text x="660" y="316" text-anchor="middle" font-weight="bold" fill="#2e0f3d">F1</text>
<text x="660" y="332" text-anchor="middle" font-size="11" fill="#2e0f3d">α3β3γδε</text>
<line x1="660" y1="105" x2="660" y2="160" stroke="#1f618d" stroke-width="3" marker-end="url(#arrowBlue)" />
<text x="676" y="125" fill="#1f618d" font-weight="bold">H+ flows back</text>
<text x="676" y="141" fill="#1f618d" font-size="11">down its gradient</text>
<text x="660" y="385" text-anchor="middle" fill="#2e0f3d" font-weight="bold">ADP + Pi → ATP</text>
<text x="660" y="402" text-anchor="middle" fill="#2e0f3d" font-size="11">ATP synthase</text>
<text x="120" y="300" text-anchor="middle" fill="#0b2a40">NADH + H+ → NAD+</text>
<text x="470" y="300" text-anchor="middle" fill="#4a1f00">½ O2 + 2 H+ + 2 e− → H2O</text>
<text x="300" y="300" text-anchor="middle" fill="#0b3a1d" font-size="11">QH2 → Q (Q cycle)</text>
</svg>

### Proton-Motive Force

The **proton-motive force** is the free energy stored in the proton gradient, expressed as an electrical potential. It has two components:

- **Electrical component ($\Delta\psi$):** the membrane potential, defined here as $\Delta\psi = \psi_{\text{in}} - \psi_{\text{out}}$ (matrix minus intermembrane space), which is negative in mitochondria.
- **Chemical component ($\Delta\text{pH}$):** the pH difference, defined as $\Delta\text{pH} = \text{pH}_{\text{in}} - \text{pH}_{\text{out}}$, which is positive because the matrix is more alkaline.

$$\Delta p = \Delta\psi - \frac{2.303\,RT}{F}\,\Delta\text{pH}$$

where $R$ is the gas constant ($8.314\ \text{J mol}^{-1}\text{K}^{-1}$), $T$ is absolute temperature, and $F$ is Faraday's constant ($96{,}485\ \text{C mol}^{-1}$). At 25 °C the factor $2.303RT/F$ is about 59 mV per pH unit, and at 37 °C it is about 61.5 mV:

$$\Delta p \approx \Delta\psi - 59\,\Delta\text{pH}\ \ (\text{mV, } 25\ ^\circ\text{C})$$

The free energy change for moving one mole of protons from the intermembrane space into the matrix is:

$$\Delta G_{\mathrm{H^+}} = F\,\Delta p$$

Because $\Delta p$ is negative under this sign convention, inward proton movement is exergonic. Many textbooks report the magnitude $|\Delta p|$ and call it the PMF.

**Typical magnitudes (values vary by tissue, species, and metabolic state):**

| System | $\Delta\psi$ | $\Delta\text{pH}$ | $\lvert\Delta p\rvert$ | Dominant component |
| --- | --- | --- | --- | --- |
| Mammalian mitochondria (state 4) | −150 to −180 mV | ~0.5–1.0 | ~180–220 mV | $\Delta\psi$ |
| Illuminated chloroplast thylakoid | small | up to ~2–3 | ~150–200 mV equivalent | $\Delta\text{pH}$ |
| *E. coli* (neutral external pH) | ~−100 to −140 mV | ~0.5–1 | ~140–200 mV | Both |

**Thermodynamic requirement.** For ATP synthesis to be favorable:

$$n_{\mathrm{H^+}} \cdot \lvert F\,\Delta p\rvert \;\geq\; \Delta G_{\mathrm{ATP}}$$

where $n_{\mathrm{H^+}}$ is the number of protons translocated per ATP made and $\Delta G_{\mathrm{ATP}}$ is the phosphorylation free energy under cellular conditions (about +50 to +65 kJ/mol, depending on the ATP/(ADP·$\text{P}_i$) ratio).

### ATP Synthase

**ATP synthase** ($F_0F_1$-ATPase, sometimes called Complex V) is a rotary molecular machine with two coupled motors.

| Domain | Subunits (mammalian mitochondria) | Role |
| --- | --- | --- |
| $F_1$ (matrix-facing, soluble) | $\alpha_3\beta_3\gamma\delta\varepsilon$ | Catalytic head. Each $\beta$ subunit has one catalytic site |
| $F_0$ (membrane-embedded) | $a$, $c$-ring ($c_8$), $b_2$, plus accessory subunits | Proton channel and rotor |
| Central stalk | $\gamma$, $\varepsilon$ | Rotor that transmits torque from the $c$-ring to $F_1$ |
| Peripheral stalk | $b$, OSCP, $d$, $F_6$ | Stator that prevents the $\alpha_3\beta_3$ head from co-rotating |

**Proton path.** Each $c$-subunit has a conserved carboxylate residue (aspartate or glutamate). Protons enter a half-channel in subunit $a$ from the intermembrane space and protonate a $c$-subunit residue. The $c$-ring then rotates, carrying the protonated residue through the lipid. The proton is released into the matrix through a second half-channel in $a$, and the cycle repeats.

**Binding-change mechanism.** The three catalytic $\beta$ subunits cycle through three conformations as $\gamma$ rotates in 120° steps:

- **Open (O):** low affinity. ATP is released and ADP + $\text{P}_i$ can bind.
- **Loose (L):** ADP and $\text{P}_i$ are bound loosely.
- **Tight (T):** ADP and $\text{P}_i$ are condensed into tightly bound ATP.

One full 360° rotation produces 3 ATP, one per $\beta$ subunit. The energy input from $\Delta p$ is used mainly to release tightly bound ATP, not to form the phosphoanhydride bond itself.

**Reversibility.** ATP synthase can also run in reverse, hydrolyzing ATP to pump protons, if $\Delta p$ collapses. In mitochondria the inhibitor protein IF1 limits wasteful hydrolysis under such conditions.

**Dimers and cristae.** In mitochondria, ATP synthase forms dimers that assemble into rows along the sharply curved ridges of cristae. This helps shape cristae and places the synthases near the sites of proton pumping.

### Coupling Stoichiometry and ATP Yield

The number of protons needed per ATP depends on the $c$-ring size ($n_c$), since each full rotation moves $n_c$ protons and makes 3 ATP:

$$\frac{\text{H}^+}{\text{ATP}} = \frac{n_c}{3}$$

| Organism / organelle | $c$-ring size | $\text{H}^+$ per ATP at synthase |
| --- | --- | --- |
| Mammalian mitochondria | 8 | 2.67 |
| Yeast mitochondria, *E. coli* | 10 | 3.33 |
| Spinach chloroplast | 14 | 4.67 |
| Some cyanobacteria | 13–15 | 4.33–5.0 |

**Transport cost.** ATP is made in the matrix but used in the cytosol. The ADP/ATP carrier exchanges $\text{ATP}^{4-}$ for $\text{ADP}^{3-}$ and thereby consumes part of the membrane potential. The phosphate carrier imports $\text{P}_i$ with an $\text{H}^+$. Together this adds about 1 proton equivalent per ATP delivered to the cytosol. For mammalian mitochondria:

$$\frac{\text{H}^+}{\text{ATP}_{\text{exported}}} \approx \frac{8}{3} + 1 \approx 3.67$$

**Protons pumped per electron pair:**

| Electron donor | Complexes involved | $\text{H}^+$ pumped |
| --- | --- | --- |
| NADH | I, III, IV | 4 + 4 + 2 = 10 |
| $\text{FADH}_2$ (via Complex II) | III, IV | 4 + 2 = 6 |

Dividing by roughly 4 $\text{H}^+$ per ATP gives the commonly cited consensus P/O ratios of about **2.5 ATP per NADH** and **1.5 ATP per $\text{FADH}_2$**. Complete oxidation of one glucose molecule is therefore estimated at about 30–32 ATP in most textbooks, not the older figure of 36–38. These are theoretical or consensus estimates. Actual yields are lower in living cells because of proton leak, slip, and competing uses of the PMF.

### Chemiosmosis Across Biological Systems

**Mitochondria (oxidative phosphorylation).** Described above. The matrix side is the negative (N) side, and the intermembrane space is the positive (P) side.

**Chloroplasts (photophosphorylation).** Light-driven electron transport through photosystem II, the cytochrome $b_6f$ complex, and photosystem I pumps protons into the thylakoid lumen. Water oxidation by photosystem II also releases protons into the lumen. The gradient is predominantly a $\Delta\text{pH}$, because counter-ion movement ($\text{Mg}^{2+}$, $\text{Cl}^-$) dissipates much of the electrical component. Protons flow from lumen to stroma through CF$_0$CF$_1$ ATP synthase, and the ATP is used in the Calvin–Benson cycle.

**Bacteria and archaea.** The plasma membrane carries the ETC and ATP synthase, with the cytoplasm as the N side. The PMF also drives flagellar motors (stators harness $\text{H}^+$ or $\text{Na}^+$ flow), symporters and antiporters (for example lactose permease), and drug efflux pumps. Some bacteria use a sodium-motive force instead of, or in addition to, a PMF. Alkaliphilic bacteria maintain a reversed $\Delta\text{pH}$ and rely heavily on $\Delta\psi$.

**Light-driven pumps.** Archaeal bacteriorhodopsin and halorhodopsin, and bacterial proteorhodopsin, use retinal photoisomerization to pump ions without an ETC. This forms the basis of the Racker–Stoeckenius experiment.

**Other uses of the gradient in eukaryotes:**

- Import of nuclear-encoded proteins through the TIM23 translocase (requires $\Delta\psi$).
- Uptake of $\text{Ca}^{2+}$ through the mitochondrial calcium uniporter, driven by $\Delta\psi$.
- Metabolite exchange via carriers such as the phosphate carrier and ADP/ATP carrier.
- Heat generation by uncoupling proteins.

### Experimental Evidence

**Jagendorf–Uribe acid-bath experiment (1966).** Isolated thylakoids were soaked in an acidic buffer (about pH 4) until the lumen equilibrated. They were then rapidly transferred to a basic buffer (about pH 8) containing ADP and $\text{P}_i$. ATP formed in the dark, showing that an artificial pH gradient alone can drive phosphorylation with no electron transport or light.

**Racker–Stoeckenius reconstitution (1974).** Vesicles containing only bacteriorhodopsin and mitochondrial ATP synthase made ATP when illuminated, showing that a proton pump plus ATP synthase suffices for coupling.

**Pharmacological probes.** Selective inhibitors and ionophores separate the components of coupling. For example, protonophores abolish ATP synthesis without blocking electron flow, and oligomycin blocks synthesis while allowing the gradient to build up.

**Single-molecule rotation.** Attaching a fluorescent actin filament to the $\gamma$ subunit of immobilized $F_1$ allowed direct observation of ATP-driven rotation under a microscope, confirming rotary catalysis.

### Regulation, Uncoupling, and Leak

**Respiratory control (acceptor control).** Electron transport is tightly coupled to ATP demand. When ADP is scarce (resting "state 4"), proton re-entry through ATP synthase is slow, $\Delta p$ rises, and the rising backpressure slows proton pumping and electron flow. When ADP is abundant ("state 3"), ATP synthase consumes the gradient, and oxygen consumption increases.

**Proton leak.** Even in tightly coupled mitochondria, some protons return across the membrane without making ATP. Basal leak is nonlinear, rising steeply at high $\Delta\psi$. A simple Ohm-like description is $J_{\text{H}^+} = g \cdot \Delta p$, but the conductance $g$ is not constant in real membranes.

**Regulated uncoupling.** Uncoupling protein 1 (UCP1) in brown adipose tissue is activated by free fatty acids and inhibited by purine nucleotides. It dissipates $\Delta p$ as heat, enabling non-shivering thermogenesis in infants and cold-adapted mammals. Mild uncoupling elsewhere may reduce reactive oxygen species production by lowering $\Delta p$ [Inference: the extent of this protective role in different tissues is still under study].

**Localized versus delocalized protons.** The classic Mitchellian model treats the pumped protons as equilibrating with the bulk aqueous phases on each side. Some experimental evidence suggests protons may move along membrane surfaces before re-entering $F_0$, and this remains an area of active debate.

### Inhibitors and Uncouplers

| Agent | Target / mechanism | Effect on respiration | Effect on ATP synthesis |
| --- | --- | --- | --- |
| Rotenone | Complex I | Inhibits | Inhibits (indirectly) |
| Antimycin A | Complex III | Inhibits | Inhibits (indirectly) |
| Cyanide, azide, carbon monoxide | Complex IV | Inhibits | Inhibits (indirectly) |
| Oligomycin | $F_0$ proton channel of ATP synthase | Inhibits in coupled mitochondria (gradient builds up) | Inhibits |
| DCCD | Covalent modification of $c$-subunit carboxylate | Inhibits in coupled mitochondria | Inhibits |
| Atractyloside / bongkrekic acid | ADP/ATP carrier | Inhibits in coupled mitochondria | Inhibits export of ATP |
| 2,4-Dinitrophenol (DNP), FCCP, CCCP | Protonophores that carry $\text{H}^+$ across the membrane | Stimulates (uncoupled) | Abolished |
| Valinomycin (with $\text{K}^+$) | $\text{K}^+$ ionophore, collapses $\Delta\psi$ | Stimulates or alters, depending on conditions | Reduced |
| Nigericin | $\text{K}^+/\text{H}^+$ exchanger, collapses $\Delta\text{pH}$ | Alters | Reduced |
| Bedaquiline | Mycobacterial ATP synthase $c$-ring | N/A (antibiotic) | Inhibits in *Mycobacterium tuberculosis* |

### Worked Example

**Example**

Given a mammalian mitochondrion at 37 °C (310.15 K) with $\Delta\psi = -160\ \text{mV}$ and $\Delta\text{pH} = 0.75$, calculate the PMF, the free energy per proton, and the maximum ATP yield per NADH assuming a $c_8$ ring and 10 $\text{H}^+$ pumped per NADH.

**Step 1: Chemical term.**

$$\frac{2.303RT}{F} = \frac{2.303 \times 8.314 \times 310.15}{96485} \approx 0.0616\ \text{V} = 61.6\ \text{mV}$$

**Step 2: PMF.**

$$\Delta p = -160 - (61.6 \times 0.75) \approx -206\ \text{mV}$$

**Step 3: Free energy per proton.**

$$\Delta G_{\mathrm{H^+}} = F\,\Delta p = 96485 \times (-0.206) \approx -19.9\ \text{kJ/mol}$$

**Step 4: Protons per ATP exported.**

$$\frac{8}{3} + 1 \approx 3.67$$

**Step 5: Maximum ATP per NADH.**

$$\frac{10}{3.67} \approx 2.73$$

The same calculation with 6 $\text{H}^+$ per $\text{FADH}_2$ gives about 1.64 ATP. Consensus values (2.5 and 1.5) are lower because of proton leak and other losses.

**Python implementation**

```python
R = 8.314      # J/(mol·K)
F = 96485      # C/mol

def pmf_mV(delta_psi_mV, delta_pH, T=310.15):
    """Proton-motive force in mV. delta_psi = psi_in - psi_out; delta_pH = pH_in - pH_out."""
    mV_per_pH = 2.303 * R * T / F * 1000
    return delta_psi_mV - mV_per_pH * delta_pH

def dG_per_proton_kJ(pmf_mV_value):
    """Free energy for moving 1 mol H+ inward (kJ/mol)."""
    return F * (pmf_mV_value / 1000) / 1000

def h_per_atp(c_ring, transport_cost=1.0):
    return c_ring / 3 + transport_cost

def max_atp(h_pumped, c_ring=8):
    return h_pumped / h_per_atp(c_ring)

dp = pmf_mV(-160, 0.75)
print(f"PMF (mV): {dp:.1f}")
print(f"dG per H+ (kJ/mol): {dG_per_proton_kJ(dp):.1f}")
print(f"H+/ATP (incl. transport): {h_per_atp(8):.2f}")
print(f"ATP per NADH (max): {max_atp(10):.2f}")
print(f"ATP per FADH2 (max): {max_atp(6):.2f}")
```

**Output**



```
PMF (mV): -206.2
dG per H+ (kJ/mol): -19.9
H+/ATP (incl. transport): 3.67
ATP per NADH (max): 2.73
ATP per FADH2 (max): 1.64
```

Results depend on the assumed stoichiometries and conditions, and real behavior may vary between tissues and species.

### Clinical and Biotechnological Relevance

- **Mitochondrial disease:** Mutations in the mitochondrial gene *MT-ATP6* (encoding subunit $a$) cause disorders such as NARP and some forms of Leigh syndrome, impairing proton conduction through $F_0$.
- **Poisoning:** Cyanide and carbon monoxide block Complex IV. DNP, once used as a weight-loss drug, is dangerous because it uncouples respiration and can cause fatal hyperthermia.
- **Antibiotics:** Bedaquiline selectively inhibits the ATP synthase of *M. tuberculosis*, and many bacterial PMF-dependent processes are drug targets.
- **Thermogenesis:** UCP1 activity is a target of research on metabolic disease and obesity.
- **Bioenergetics research tools:** Potentiometric dyes such as TMRM and JC-1 report $\Delta\psi$ in live cells, and oxygen-consumption assays with oligomycin, FCCP, and rotenone/antimycin A dissect coupled and uncoupled respiration.

### Common Misconceptions

- **"ATP is made by direct transfer of phosphate from an ETC intermediate."** No such intermediate exists. Coupling is through the proton gradient.
- **"Protons move through the membrane lipid."** The bilayer is essentially impermeable to $\text{H}^+$ and ions. Protons cross only through channels, carriers, and pumps (or via leak and uncouplers).
- **"The PMF is only a pH gradient."** In mitochondria, the electrical component dominates. In chloroplasts, the chemical component dominates.
- **"Complex II pumps protons."** It does not. It feeds electrons into the quinone pool, which is why $\text{FADH}_2$ yields fewer ATP than NADH.
- **"Oxygen directly makes ATP."** Oxygen is only the terminal electron acceptor. It keeps electrons flowing so the gradient can be maintained.

**Key Points**

- Chemiosmosis couples exergonic electron transfer to ATP synthesis using a transmembrane proton gradient as an intermediate energy store.
- The proton-motive force is $\Delta p = \Delta\psi - \frac{2.303RT}{F}\Delta\text{pH}$, typically about 200 mV in mitochondria.
- ATP synthase is a rotary motor. The $c$-ring size sets the $\text{H}^+/\text{ATP}$ ratio ($n_c/3$ at the synthase).
- About 10 $\text{H}^+$ are pumped per NADH and 6 per $\text{FADH}_2$, giving consensus yields of roughly 2.5 and 1.5 ATP.
- The same principle operates in chloroplasts, bacteria, and archaea, and the PMF also powers transport, motility, and thermogenesis.
- Respiratory control, proton leak, and uncoupling proteins regulate how much of the gradient is used for ATP versus heat.

**Conclusion**

Chemiosmosis explains how cells convert the energy of redox reactions into usable chemical energy without a chemical intermediate. It does so through membrane-based proton circuits, with ATP synthase as the energy-converting turbine. The quantitative framework (PMF, $\Delta G = F\Delta p$, and $c$-ring stoichiometry) links molecular structure to cellular energy budgets.

**Related Topics**

- Mitochondrial electron transport chain complexes and the Q cycle
- ATP synthase structure, cryo-EM studies, and rotational catalysis
- Photophosphorylation and the light reactions of photosynthesis
- Respiratory control, P/O ratios, and the phosphorylation potential
- Uncoupling proteins, brown adipose tissue, and thermogenesis
- Mitochondrial membrane potential measurement (TMRM, JC-1, Seahorse assays)
- Bacterial flagellar motors and sodium-motive force
- Mitochondrial diseases linked to ATP synthase and ETC defects
- Fermentation and substrate-level phosphorylation as non-chemiosmotic ATP sources