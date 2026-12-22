## Light Dependent Reactions

### Learning Roadmap and Prerequisites

The light dependent reactions combine light physics, redox chemistry, membrane biology, and energetics. The prerequisites below come first because every later step depends on them.

| Prerequisite | Concise refresher | Why it is needed first |
| --- | --- | --- |
| Chloroplast anatomy | A chloroplast has an outer and inner envelope, a fluid **stroma**, and an internal membrane network of flattened sacs called **thylakoids**. Stacks of thylakoids are **grana**, and the interior space of a thylakoid is the **lumen**. | The reactions are spatially organized: some products form in the lumen, others in the stroma. |
| Redox reactions | Oxidation is loss of electrons and reduction is gain. Electron carriers such as NADP⁺ (reduced form NADPH) shuttle electrons between reactions. | The pathway is a chain of electron transfers. |
| ATP as energy currency | ATP is formed from ADP and inorganic phosphate (P$_i$), an energy-requiring reaction. | ATP is one of the two main outputs. |
| Light as photons | Light comes in discrete packets (photons) with energy $E = h\nu = hc/\lambda$. Shorter wavelengths carry more energy per photon. | Photon energy is what drives electrons "uphill". |
| Electrochemical gradients | Ions or protons concentrated on one side of a membrane store potential energy. That energy can be used when they flow back through a channel or enzyme. | ATP is made by harvesting a proton gradient. |
| pH | pH $= -\log_{10}[H^+]$. A one-unit drop means a tenfold rise in proton concentration. | The gradient is measured in pH units across the thylakoid membrane. |
| Redox potential and free energy | Redox potential $E^{\circ\prime}$ (in volts) measures a molecule's tendency to accept electrons. More negative means a stronger electron donor. $\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}$. | The Z-scheme is plotted on a redox potential axis. |

### Concrete Starting Point: A Solar-Powered Pump and Battery Charger

The light dependent reactions work like a solar-powered system with two outputs:

| Everyday analogy | Biological counterpart |
| --- | --- |
| Solar panels collecting sunlight | Antenna pigments (chlorophylls, carotenoids) absorbing photons |
| A water source that is consumed | Water, split to supply electrons |
| A bucket brigade passing energy along | The electron transport chain |
| A pump lifting water into a high reservoir | Proton pumping into the thylakoid lumen |
| A turbine driven by water flowing down | ATP synthase driven by protons flowing down |
| A rechargeable battery | NADPH, which carries high-energy electrons |
| Exhaust released as a byproduct | Molecular oxygen (O₂) |

**Principle extracted:** Light energy is converted into (1) a proton gradient that is then used to make ATP, and (2) high-energy electrons stored in NADPH. Oxygen is a byproduct of extracting the electrons from water.

### Overview: Inputs, Outputs, and Location

**Location:** the thylakoid membrane and lumen of the chloroplast (in cyanobacteria, the thylakoid membranes inside the cell).

| Inputs | Outputs |
| --- | --- |
| Photons (about 400–700 nm) | O₂ (from water) |
| H₂O | NADPH |
| NADP⁺ | ATP |
| ADP + P$_i$ |  |

**Net equation for the electron-transfer portion (per O₂):**

$$2H_2O + 2NADP^+ \xrightarrow{\;h\nu\;} O_2 + 2NADPH + 2H^+$$

Photophosphorylation runs in parallel, driven by the proton gradient built during electron transport:

$$n\,ADP + n\,P_i \longrightarrow n\,ATP + n\,H_2O$$

Here $n$ is about 2.5–3 per O₂ depending on proton stoichiometry (derived below). The oxygen atoms in O₂ come from water, not from CO₂.

```mermaid
flowchart LR
    PH["Photons"] --> ANT["Antenna complexes<br/>LHCII and LHCI"]
    ANT --> PSII["Photosystem II<br/>P680"]
    W["2 H2O"] --> OEC["Oxygen-evolving complex"]
    OEC -->|"4 e-"| PSII
    OEC -->|"O2 and 4 H+"| LUM["Thylakoid lumen"]
    PSII -->|"e-"| PQ["Plastoquinone pool"]
    PQ --> B6F["Cytochrome b6f<br/>Q cycle"]
    B6F -->|"H+ pumped"| LUM
    B6F -->|"e-"| PC["Plastocyanin"]
    PC --> PSI["Photosystem I<br/>P700"]
    ANT --> PSI
    PSI -->|"e-"| FD["Ferredoxin"]
    FD --> FNR["FNR enzyme"]
    FNR --> NADPH["NADPH"]
    LUM -->|"H+ flows down gradient"| ATPS["ATP synthase"]
    ATPS --> ATP["ATP"]
    FD -.->|"cyclic flow"| PQ
```

**Key Points**

- Two photosystems (PSII and PSI) work in series. Each absorbs light separately and "boosts" electrons.
- Water oxidation occurs at PSII. NADP⁺ reduction occurs after PSI.
- The proton gradient links electron transport to ATP synthesis.

### Light Capture: Pigments and Antenna Systems

#### Photon energy

$$E = h\nu = \frac{hc}{\lambda}$$

**Worked example (energy per mole of photons):**

At 680 nm:

$$E = \frac{(6.626\times10^{-34}\,\text{J s})(2.998\times10^{8}\,\text{m/s})}{680\times10^{-9}\,\text{m}} \approx 2.92\times10^{-19}\,\text{J}$$

Multiplying by Avogadro's number gives about 176 kJ/mol, or 1.82 eV per photon. At 700 nm the same calculation gives about 171 kJ/mol (1.77 eV).

#### Photosynthetic pigments

| Pigment | Approximate absorption maxima (in organic solvent) | Role |
| --- | --- | --- |
| Chlorophyll *a* | about 430 nm and 662 nm | Primary pigment; found in all reaction centers and in antennas |
| Chlorophyll *b* | about 453 nm and 642 nm | Accessory pigment, broadens the absorption range |
| Carotenoids (β-carotene, lutein, xanthophylls) | about 400–550 nm | Light harvesting and photoprotection (quenching excess energy) |

In vivo, protein environments shift these peaks by several nanometers. The 400–700 nm range of usable light is called photosynthetically active radiation (PAR). The "green gap" (about 500–600 nm) is absorbed less strongly, though not negligibly, which is why leaves look green.

#### Antenna complexes and energy funneling

Only a small number of chlorophylls (the **reaction center**) perform photochemistry. Most pigments form **antenna complexes** (such as LHCII for PSII and LHCI for PSI) that absorb photons and pass the excitation energy inward.

1. A pigment absorbs a photon and enters an excited singlet state.
2. Excitation energy hops between neighboring pigments by resonance energy transfer (Förster-type, non-radiative). Each hop moves toward pigments with slightly lower excitation energy, which "funnels" energy to the center.
3. The energy arrives at the reaction center chlorophyll (P680 in PSII, P700 in PSI), where charge separation occurs.

A single reaction center is served by on the order of 200–300 chlorophyll molecules (varies by species and light acclimation). One monomer of LHCII binds 14 chlorophylls (8 *a*, 6 *b*) and 4 carotenoids.

#### Fates of an excited chlorophyll

| Fate | Description |
| --- | --- |
| Photochemistry | Charge separation at the reaction center (the productive path) |
| Energy transfer | Passing excitation to a neighbor (the antenna mechanism) |
| Heat dissipation | Non-radiative decay, including regulated non-photochemical quenching |
| Fluorescence | Re-emission of a photon at longer wavelength (a small fraction, used as a measurement tool) |

### Thylakoid Membrane Architecture

The thylakoid membrane separates two aqueous compartments with very different proton concentrations.

| Region | Characteristics |
| --- | --- |
| Grana (stacked, appressed membranes) | Enriched in PSII and LHCII |
| Stroma lamellae and grana margins (exposed membranes) | Enriched in PSI and ATP synthase, which need access to the stroma for NADP⁺ and ADP |
| Cytochrome b6f | Distributed throughout both regions |
| Lumen | Becomes acidic in light |
| Stroma | Becomes more alkaline in light |

Approximate pH values under illumination are a stroma pH of about 7.8–8.0 and a lumen pH of about 5.8–6.5. Measured values vary with method and conditions. This spatial separation of PSII and PSI means mobile carriers (plastoquinone in the membrane, plastocyanin in the lumen) must travel between them.

### The Protein Machinery

| Complex or carrier | Location | Key cofactors | Function |
| --- | --- | --- | --- |
| Photosystem II (PSII) | Mostly grana | P680 (chlorophyll *a*), pheophytin, Q$_A$, Q$_B$, Mn₄CaO₅ cluster, redox-active tyrosine (Tyr$_Z$) | Uses light to oxidize water and reduce plastoquinone |
| Plastoquinone (PQ/PQH₂) | Lipid bilayer, mobile | Quinone | Carries electrons and protons from PSII to cytochrome b6f |
| Cytochrome b6f | Throughout | Hemes (f, b$_p$, b$_n$, c$_i$), Rieske Fe–S cluster | Oxidizes PQH₂, pumps protons via the Q cycle, passes electrons to plastocyanin |
| Plastocyanin (PC) | Lumen, mobile | Copper | Carries one electron at a time to PSI |
| Photosystem I (PSI) | Stroma lamellae | P700, A₀ (chlorophyll *a*), A₁ (phylloquinone), F$_X$, F$_A$, F$_B$ (4Fe–4S clusters) | Uses light to push electrons to a very low potential |
| Ferredoxin (Fd) | Stroma, mobile | 2Fe–2S cluster | Carries one electron at a time from PSI |
| Ferredoxin–NADP⁺ reductase (FNR) | Stroma, associated with membrane | FAD | Transfers electrons from reduced Fd to NADP⁺ |
| ATP synthase (CF₁CF₀) | Stroma lamellae and grana margins | None (protein rotary machine) | Uses proton flow to make ATP |

### Linear Electron Flow: The Z-Scheme

The **Z-scheme** plots the redox potential of each carrier on a vertical axis. Because electrons are boosted twice, once at each photosystem, the diagram forms a sideways "Z".

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 440" width="100%" font-family="sans-serif">
<text x="500" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Z-Scheme of Linear Electron Flow (svg_diagram)</text>
<line x1="40" y1="40" x2="40" y2="385" stroke="currentColor" stroke-width="1" />
<line x1="36" y1="64" x2="40" y2="64" stroke="currentColor" /><text x="32" y="68" text-anchor="end" font-size="10" fill="currentColor">-1.2</text>
<line x1="36" y1="113" x2="40" y2="113" stroke="currentColor" /><text x="32" y="117" text-anchor="end" font-size="10" fill="currentColor">-0.8</text>
<line x1="36" y1="161" x2="40" y2="161" stroke="currentColor" /><text x="32" y="165" text-anchor="end" font-size="10" fill="currentColor">-0.4</text>
<line x1="36" y1="210" x2="40" y2="210" stroke="currentColor" /><text x="32" y="214" text-anchor="end" font-size="10" fill="currentColor">0</text>
<line x1="36" y1="259" x2="40" y2="259" stroke="currentColor" /><text x="32" y="263" text-anchor="end" font-size="10" fill="currentColor">+0.4</text>
<line x1="36" y1="307" x2="40" y2="307" stroke="currentColor" /><text x="32" y="311" text-anchor="end" font-size="10" fill="currentColor">+0.8</text>
<line x1="36" y1="356" x2="40" y2="356" stroke="currentColor" /><text x="32" y="360" text-anchor="end" font-size="10" fill="currentColor">+1.2</text>
<text x="12" y="215" transform="rotate(-90 12 215)" text-anchor="middle" font-size="11" fill="currentColor">E°′ (V), approximate midpoint potentials</text>
<rect x="50" y="299" width="90" height="20" rx="4" fill="none" stroke="currentColor" /><text x="95" y="313" text-anchor="middle" font-size="11" fill="currentColor">2H₂O → O₂</text>
<rect x="160" y="333" width="56" height="20" rx="4" fill="none" stroke="currentColor" /><text x="188" y="347" text-anchor="middle" font-size="11" fill="currentColor">P680</text>
<rect x="160" y="115" width="56" height="20" rx="4" fill="none" stroke="currentColor" /><text x="188" y="129" text-anchor="middle" font-size="11" fill="currentColor">P680*</text>
<rect x="236" y="127" width="50" height="20" rx="4" fill="none" stroke="currentColor" /><text x="261" y="141" text-anchor="middle" font-size="11" fill="currentColor">Pheo</text>
<rect x="306" y="190" width="56" height="20" rx="4" fill="none" stroke="currentColor" /><text x="334" y="204" text-anchor="middle" font-size="11" fill="currentColor">QA/QB</text>
<rect x="382" y="200" width="56" height="20" rx="4" fill="none" stroke="currentColor" /><text x="410" y="214" text-anchor="middle" font-size="11" fill="currentColor">PQ pool</text>
<rect x="458" y="236" width="60" height="20" rx="4" fill="none" stroke="currentColor" /><text x="488" y="250" text-anchor="middle" font-size="11" fill="currentColor">Cyt b6f</text>
<rect x="538" y="245" width="40" height="20" rx="4" fill="none" stroke="currentColor" /><text x="558" y="259" text-anchor="middle" font-size="11" fill="currentColor">PC</text>
<rect x="598" y="255" width="56" height="20" rx="4" fill="none" stroke="currentColor" /><text x="626" y="269" text-anchor="middle" font-size="11" fill="currentColor">P700</text>
<rect x="598" y="54" width="56" height="20" rx="4" fill="none" stroke="currentColor" /><text x="626" y="68" text-anchor="middle" font-size="11" fill="currentColor">P700*</text>
<rect x="674" y="85" width="56" height="20" rx="4" fill="none" stroke="currentColor" /><text x="702" y="99" text-anchor="middle" font-size="11" fill="currentColor">A0/A1</text>
<rect x="750" y="122" width="60" height="20" rx="4" fill="none" stroke="currentColor" /><text x="780" y="136" text-anchor="middle" font-size="10" fill="currentColor">FX/FA/FB</text>
<rect x="830" y="148" width="40" height="20" rx="4" fill="none" stroke="currentColor" /><text x="850" y="162" text-anchor="middle" font-size="11" fill="currentColor">Fd</text>
<rect x="890" y="161" width="100" height="20" rx="4" fill="none" stroke="currentColor" /><text x="940" y="175" text-anchor="middle" font-size="10" fill="currentColor">NADP⁺ → NADPH</text>
<line x1="140" y1="314" x2="160" y2="338" stroke="currentColor" marker-end="url(#arr)" />
<line x1="188" y1="333" x2="188" y2="136" stroke="currentColor" stroke-dasharray="5,3" marker-end="url(#arr)" />
<text x="196" y="240" font-size="12" fill="currentColor">hν</text>
<line x1="216" y1="125" x2="236" y2="134" stroke="currentColor" marker-end="url(#arr)" />
<line x1="286" y1="141" x2="306" y2="196" stroke="currentColor" marker-end="url(#arr)" />
<line x1="362" y1="203" x2="382" y2="208" stroke="currentColor" marker-end="url(#arr)" />
<line x1="438" y1="213" x2="458" y2="241" stroke="currentColor" marker-end="url(#arr)" />
<line x1="518" y1="248" x2="538" y2="252" stroke="currentColor" marker-end="url(#arr)" />
<line x1="578" y1="256" x2="598" y2="262" stroke="currentColor" marker-end="url(#arr)" />
<line x1="626" y1="255" x2="626" y2="74" stroke="currentColor" stroke-dasharray="5,3" marker-end="url(#arr)" />
<text x="634" y="170" font-size="12" fill="currentColor">hν</text>
<line x1="654" y1="64" x2="674" y2="90" stroke="currentColor" marker-end="url(#arr)" />
<line x1="730" y1="98" x2="750" y2="127" stroke="currentColor" marker-end="url(#arr)" />
<line x1="810" y1="134" x2="830" y2="153" stroke="currentColor" marker-end="url(#arr)" />
<line x1="870" y1="161" x2="890" y2="168" stroke="currentColor" marker-end="url(#arr)" />
<text x="95" y="336" text-anchor="middle" font-size="10" fill="currentColor">4 H⁺ per O₂ → lumen</text>
<text x="488" y="282" text-anchor="middle" font-size="10" fill="currentColor">Q cycle: 2 H⁺ per e⁻ → lumen</text>
<text x="188" y="372" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">PSII</text>
<text x="626" y="294" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">PSI</text>
<text x="500" y="420" text-anchor="middle" font-size="10" fill="currentColor">Dashed arrows: photon excitation. Solid arrows: electron transfer. Higher on the axis = more negative potential = more reducing (higher electron energy).</text>
</svg>

#### Step-by-step linear electron flow

1. **Light harvesting:** antenna pigments absorb photons and funnel excitation energy to P680 in PSII.
2. **Charge separation in PSII:** excited P680* donates an electron to pheophytin, forming P680⁺ (a very strong oxidant, about +1.1 to +1.2 V).
3. **Water oxidation:** P680⁺ is reduced via Tyr$_Z$, which is itself reduced by the Mn₄CaO₅ cluster. After four such events the cluster oxidizes two water molecules:

$$2H_2O \rightarrow O_2 + 4H^+ + 4e^-$$

4. **Quinone reduction:** the electron moves from pheophytin to Q$_A$ (a one-electron carrier) and then to Q$_B$. After two electrons arrive and two H⁺ are taken from the stroma, Q$_B$ leaves as plastoquinol (PQH₂).
5. **Cytochrome b6f and the Q cycle:** PQH₂ is oxidized at the lumen-facing site. Protons are released into the lumen and electrons are sent on to plastocyanin (details below).
6. **Plastocyanin** carries one electron at a time through the lumen to PSI.
7. **PSI charge separation:** a photon excites P700 to P700*, an extremely strong reductant (about −1.2 V). P700* passes an electron through A₀, A₁, and the F$_X$, F$_A$, F$_B$ iron–sulfur clusters. The resulting P700⁺ is re-reduced by plastocyanin.
8. **Ferredoxin reduction:** the electron moves to soluble ferredoxin in the stroma.
9. **NADPH formation:** FNR uses two reduced ferredoxins to reduce NADP⁺:

$$NADP^+ + 2Fd_{red} + H^+ \rightarrow NADPH + 2Fd_{ox}$$

#### Approximate midpoint potentials

| Couple | Approximate $E^{\circ\prime}$ (V) |
| --- | --- |
| P680⁺/P680 | +1.1 to +1.2 |
| O₂/H₂O (pH 7) | +0.82 |
| P700⁺/P700 | +0.45 |
| Plastocyanin (ox/red) | +0.37 |
| Cytochrome f | +0.3 to +0.35 |
| Plastoquinone/plastoquinol (PQ pool) | about 0 |
| Q$_A$ | about −0.08 |
| Pheophytin | about −0.6 |
| P680*/P680⁺ | about −0.6 to −0.7 |
| Ferredoxin | about −0.43 |
| NADP⁺/NADPH | −0.32 |
| F$_X$ | about −0.7 |
| A₀ | about −1.1 |
| P700*/P700⁺ | about −1.2 |

These are approximate. Values in vivo depend on pH, protein environment, and measurement method.

#### Timescales (order of magnitude)

| Event | Approximate time |
| --- | --- |
| Primary charge separation in PSII | picoseconds |
| Electron from pheophytin to Q$_A$ | hundreds of picoseconds |
| Tyr$_Z$ oxidized by P680⁺ | tens to hundreds of nanoseconds |
| Oxygen-evolving cluster transitions | microseconds to milliseconds |
| Q$_A^-$ to Q$_B$ | about 0.1–1 ms |
| PQH₂ oxidation at cytochrome b6f | about 5–20 ms (usually the slowest step) |

**Key Points**

- Two photons are required per electron (one per photosystem), so at least 8 photons are required per O₂ (4 electrons × 2).
- The slowest step in linear flow is typically PQH₂ oxidation at cytochrome b6f, which makes this complex a regulatory control point.

### Photolysis of Water and the Kok Cycle

The **oxygen-evolving complex** (OEC) contains a Mn₄CaO₅ cluster bound by the D1 protein and neighboring subunits. A crystal structure at 1.9 Å resolution of cyanobacterial PSII showed this cluster in detail (Umena et al., 2011).

Each photon absorbed by P680 removes one electron from the cluster, advancing it through a series of **S-states** (S₀ through S₄) described by the **Kok cycle**:

```mermaid
flowchart LR
    S0["S0"] -->|"photon 1"| S1["S1 (dark-stable)"]
    S1 -->|"photon 2"| S2["S2"]
    S2 -->|"photon 3"| S3["S3"]
    S3 -->|"photon 4"| S4["S4 (transient)"]
    S4 -->|"O2 released, 2 H2O bind"| S0
```

**Key facts about the Kok cycle:**

- The S₁ state is the most stable in the dark, so a dark-adapted sample is mostly in S₁ with some S₀.
- O₂ is released during the transition from S₃ through S₄ back to S₀, after the fourth oxidizing event.
- Protons are released into the lumen across the cycle. A commonly reported pattern is 1:0:1:2 for the successive transitions, though this depends on pH and sample preparation.

**Example (flash experiment):** Dark-adapted thylakoids are exposed to a sequence of brief saturating flashes. Oxygen yield peaks on the 3rd flash, then the 7th, then the 11th, a pattern with period four (Joliot, Kok). The peaks damp over time because some centers "miss" a flash and some are "double-hit". The peak on the third flash (rather than the fourth) is explained by the dominance of S₁ in dark-adapted samples.

### Cytochrome b6f and the Q Cycle

Cytochrome b6f oxidizes plastoquinol and delivers electrons to plastocyanin. It also pumps protons by the **Q cycle**.

**Components:** cytochrome f (c-type heme), cytochrome b6 (hemes b$_p$ and b$_n$, plus heme c$_i$), the Rieske iron–sulfur protein, and subunit IV. It has two quinone-binding sites: **Q$_p$** (lumen side) and **Q$_n$** (stroma side).

**Q cycle, in two turnovers of Q$_p$:**

1. A PQH₂ binds at Q$_p$. It is oxidized in a bifurcated reaction: one electron goes down the **high-potential chain** (Rieske → cytochrome f → plastocyanin), the other goes down the **low-potential chain** (heme b$_p$ → heme b$_n$ → heme c$_i$). Both protons from PQH₂ are released into the lumen.
2. After the second PQH₂ is oxidized the same way, two electrons have accumulated on the low-potential chain. They reduce one PQ at Q$_n$ to PQH₂, taking two protons from the stroma.

**Net reaction per PQH₂ oxidized:**

$$PQH_2 + 2PC_{ox} + 2H^+_{stroma} \rightarrow PQ + 2PC_{red} + 4H^+_{lumen}$$

This gives a $H^+/e^-$ ratio of 2 for the b6f complex, versus 1 if there were no Q cycle.

### Photosystem I and NADP⁺ Reduction

- PSI is built around the PsaA/PsaB heterodimer, which binds P700 (a chlorophyll *a* pair), A₀, A₁, and F$_X$. The PsaC subunit holds F$_A$ and F$_B$.
- After P700 is excited, charge separation takes place within picoseconds, and the electron is stabilized quickly on the iron–sulfur clusters. This makes PSI very efficient, with an internal quantum yield near 1.
- Ferredoxin docks near PsaC, PsaD, and PsaE.
- FNR reduces NADP⁺ using two ferredoxins in sequence, because ferredoxin is a one-electron carrier and NADPH formation requires two.

### Chemiosmosis and Photophosphorylation

#### Proton motive force

The proton-motive force (pmf) across the thylakoid membrane has two components:

$$\Delta p = \Delta\psi + \frac{2.303RT}{F}\,\Delta pH$$

Here $\Delta\psi$ is the electrical potential (lumen positive), and $\Delta pH = pH_{stroma} - pH_{lumen}$. At 25 °C the factor $2.303RT/F$ is about 59 mV. In chloroplasts, counter-ion movements (such as Mg²⁺, K⁺, Cl⁻) partly neutralize $\Delta\psi$, so the pmf is mostly stored as $\Delta pH$ under steady illumination. Ion channels and transporters (for example the K⁺/H⁺ antiporter KEA3) help set the balance between the two components.

#### ATP synthase (CF₁CF₀)

| Part | Subunits | Function |
| --- | --- | --- |
| CF₀ (membrane-embedded) | a, b, b′, c-ring (c₁₄ in spinach) | Proton channel; the c-ring rotates as protons pass |
| CF₁ (stromal head) | α₃β₃γδε | Catalytic sites; the γ subunit rotates inside the α₃β₃ hexamer |

- Protons flow from the lumen to the stroma through CF₀, rotating the c-ring and the attached γ subunit.
- Rotation drives conformational changes in the three catalytic β subunits (the **binding change mechanism**, Boyer), cycling them through binding, tight binding and synthesis, and release.
- One full 360° rotation produces 3 ATP, so the proton cost per ATP equals (number of c subunits) ÷ 3. For c₁₄, that is $14/3 \approx 4.67$ H⁺ per ATP.
- The chloroplast γ subunit has a redox-sensitive disulfide regulated by thioredoxin. In light, thioredoxin reduces it and activates the enzyme. In the dark, the oxidized state keeps the enzyme from hydrolyzing ATP.

#### The acid-bath experiment

Jagendorf and Uribe (1966) soaked thylakoids in an acidic buffer (pH 4) until the lumen equilibrated, then rapidly transferred them to a pH 8 buffer containing ADP and P$_i$. ATP formed in complete darkness. This demonstrated that an artificial pH gradient alone can drive ATP synthesis, which supports the chemiosmotic hypothesis.

### Stoichiometry and Energetics: Worked Examples

#### Worked example 1: Protons, ATP, and the ATP/NADPH ratio

Per O₂ evolved, 4 electrons pass through the linear chain:

| Source of lumen protons | H⁺ per O₂ |
| --- | --- |
| Water oxidation at the OEC | 4 |
| Cytochrome b6f (Q cycle, 2 H⁺/e⁻ × 4 e⁻) | 8 |
| **Total** | **12** |

With c₁₄ ATP synthase (4.67 H⁺/ATP):

$$\text{ATP per O}_2 = \frac{12}{4.67} \approx 2.57$$



$$\text{NADPH per O}_2 = 2$$



$$\frac{\text{ATP}}{\text{NADPH}} \approx \frac{2.57}{2} \approx 1.29$$

The Calvin–Benson cycle consumes 3 ATP and 2 NADPH per CO₂ fixed (ratio 1.5), so linear flow alone is slightly short on ATP. Cyclic electron flow and other mechanisms (described below) can make up the difference. Exact ratios vary by species because the c-ring size differs.

#### Worked example 2: Proton motive force needed for ATP synthesis

Assume a phosphorylation potential $\Delta G_p \approx 50$ kJ/mol (an illustrative value for chloroplasts; estimates vary).

$$\Delta p_{\min} = \frac{\Delta G_p}{nF} = \frac{50{,}000\ \text{J/mol}}{(4.67)(96{,}485\ \text{C/mol})} \approx 0.111\ \text{V}$$

If $\Delta\psi \approx 0$, this requires

$$\Delta pH \approx \frac{111\ \text{mV}}{59\ \text{mV/unit}} \approx 1.9\ \text{units}$$

[Inference] This is consistent with the roughly 2-unit pH gradients reported for illuminated chloroplasts, though the true value depends on the phosphorylation potential in vivo.

#### Worked example 3: Energy stored in NADPH

Transferring 2 electrons from water ($E^{\circ\prime} = +0.82$ V) to NADP⁺ ($-0.32$ V) has $\Delta E^{\circ\prime} = -1.14$ V:

$$\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime} = -(2)(96{,}485)(-1.14) \approx +220\ \text{kJ/mol NADPH}$$

For 2 NADPH per O₂: about 440 kJ. Eight photons (4 at about 680 nm and 4 at about 700 nm) carry about $4(176) + 4(171) \approx 1{,}390$ kJ.

$$\frac{440}{1{,}390} \approx 32\%$$

This is a thermodynamic bookkeeping figure for NADPH formation only. It excludes ATP and does not represent whole-leaf efficiency, which is much lower once losses and downstream steps are included.

#### Quantum yield

$$\Phi_{O_2} = \frac{\text{O}_2\text{ evolved}}{\text{photons absorbed}}$$

The theoretical maximum from the Z-scheme is $1/8 = 0.125$. Measured values in healthy material are lower, around 0.1, because of heat dissipation, fluorescence, and alternative electron flows.

### Cyclic and Alternative Electron Flow

#### Cyclic electron flow (CEF) around PSI

In cyclic flow, electrons from reduced ferredoxin return to the plastoquinone pool instead of reducing NADP⁺. They then pass through cytochrome b6f and plastocyanin back to P700.

- **Only PSI is involved**, so there is no O₂ evolution and no net NADPH formation.
- Proton pumping at b6f continues, so ATP is produced.
- Two main routes are described: the **PGR5/PGRL1-dependent pathway** and the **chloroplast NADH dehydrogenase-like (NDH) complex pathway**. Their relative contributions under different conditions remain debated in the literature.

**Functions of CEF:**

1. Adjust the ATP/NADPH ratio (supplying extra ATP).
2. Acidify the lumen, which triggers photoprotective quenching and slows b6f ("photosynthetic control").
3. Protect PSI by keeping its acceptor side from over-reduction. [Inference] The extent to which ATP balancing is the main role in C₃ plants is still discussed.

CEF is especially active in the bundle sheath cells of C₄ plants, where extra ATP is needed.

#### Pseudo-cyclic electron flow (water–water cycle)

Electrons from PSI are passed to O₂ (the Mehler reaction), forming superoxide. Superoxide dismutase converts it to hydrogen peroxide, and ascorbate peroxidase reduces that to water. The net effect is electron flow from water to water that generates a proton gradient (and thus ATP) while safely disposing of excess electrons.

| Mode | PSII involved | O₂ evolved | NADPH formed | ATP formed |
| --- | --- | --- | --- | --- |
| Linear | Yes | Yes | Yes | Yes |
| Cyclic | No | No | No | Yes |
| Pseudo-cyclic | Yes | Yes (but O₂ is taken up again) | No | Yes |

### Regulation and Photoprotection

Excess light can damage the apparatus, so several mechanisms balance and protect it.

| Mechanism | Trigger | Effect |
| --- | --- | --- |
| **qE (energy-dependent quenching)** | Low lumen pH | PsbS protein is protonated and violaxanthin de-epoxidase makes zeaxanthin. Together they convert excess excitation into heat in LHCII. |
| **State transitions** | Reduced PQ pool | The STN7 kinase phosphorylates LHCII, which then moves toward PSI (State 2). A phosphatase reverses this. This rebalances energy between photosystems. |
| **Photosynthetic control** | Low lumen pH | Slows PQH₂ oxidation at cytochrome b6f, protecting PSI from over-reduction. |
| **D1 repair cycle** | Photodamage to PSII | Damaged D1 is degraded (FtsH protease participates) and replaced by newly synthesized D1. |
| **Thioredoxin regulation** | Light | Reduced ferredoxin passes electrons to thioredoxin via ferredoxin–thioredoxin reductase. Thioredoxin activates ATP synthase and several Calvin–Benson cycle enzymes. |

**Key Points**

- The Calvin–Benson cycle is not independent of light because light regulates its enzymes through thioredoxin, even though it does not use photons directly.
- Zeaxanthin formation (xanthophyll cycle) is reversible, so protection can be adjusted as light changes.

### Experimental Methods and Inhibitors

#### Landmark experiments

| Experiment | Finding |
| --- | --- |
| Engelmann (1882) | Aerobic bacteria clustered along an illuminated algal filament at red and blue wavelengths, linking O₂ production to absorbed light |
| Hill (1937) | Isolated chloroplasts evolved O₂ in light with an artificial electron acceptor and no CO₂, separating O₂ evolution from carbon fixation |
| Ruben, Kamen and colleagues (1941) | Using water labeled with ¹⁸O showed that the O₂ released comes from water |
| Emerson (1957) | Red light beyond about 680 nm was inefficient alone but efficient when supplemented with shorter-wavelength light, indicating two cooperating photosystems |
| Hill and Bendall (1960) | Proposed the Z-scheme for two light reactions in series |
| Jagendorf and Uribe (1966) | The acid-bath experiment showing a pH gradient can drive ATP synthesis |
| Joliot (1969) and Kok (1970) | Flash experiments leading to the S-state model |

#### The Hill reaction with DCPIP

DCPIP is a blue dye that becomes colorless when reduced. It can intercept electrons from the chain in place of NADP⁺.

**Procedure outline:**

1. Isolate chloroplasts (thylakoids) in a cold buffered isotonic medium.
2. Mix with DCPIP and illuminate. Measure absorbance at about 600 nm over time.
3. Compare to dark controls and controls with an inhibitor.

**Output (illustrative values constructed for teaching, not experimental data):**

| Condition | $\Delta A_{600}$ after 5 min | Interpretation |
| --- | --- | --- |
| Light, no inhibitor | −0.40 | DCPIP reduced by light-driven electron flow |
| Dark | −0.02 | Little reduction without light |
| Light + DCMU | −0.03 | Electron flow blocked at PSII |
| Boiled chloroplasts, light | −0.01 | Denatured proteins cannot transfer electrons |

#### Common inhibitors and tools

| Compound | Target or effect |
| --- | --- |
| DCMU (diuron) | Blocks the Q$_B$ site of PSII |
| DBMIB | Blocks plastoquinol oxidation at Q$_p$ of cytochrome b6f |
| Methyl viologen (paraquat) | Accepts electrons from PSI and passes them to O₂ |
| Antimycin A | Commonly used to inhibit PGR5-dependent cyclic flow (its exact molecular target is debated) |
| Nigericin | K⁺/H⁺ exchanger that collapses $\Delta pH$ |
| Valinomycin | K⁺ ionophore that collapses $\Delta\psi$ |
| Ammonium chloride | Weak base that dissipates $\Delta pH$ (uncoupler) |
| DCCD | Modifies the CF₀ proton channel and blocks ATP synthase |

#### Chlorophyll fluorescence

Fluorescence from PSII reports on how much absorbed light is used for photochemistry.

$$\frac{F_v}{F_m} = \frac{F_m - F_0}{F_m}$$

For dark-adapted healthy leaves, this value is typically about 0.83, interpreted as the maximum quantum yield of PSII photochemistry. Lower values indicate stress or photoinhibition.

Under light, the effective PSII yield is

$$\Phi_{PSII} = \frac{F_m' - F_s}{F_m'}$$

and the relative electron transport rate is commonly estimated as

$$ETR = \Phi_{PSII} \times PPFD \times 0.84 \times 0.5$$

The factors 0.84 (assumed leaf absorptance) and 0.5 (assumed fraction of absorbed light going to PSII) are default assumptions that may not hold for a given sample, so ETR is best treated as a relative indicator.

### Comparative and Evolutionary Perspective

| Organism type | Light reactions |
| --- | --- |
| Plants and algae | PSII and PSI in series, with LHCII/LHCI antennas |
| Cyanobacteria | Same two photosystems (oxygenic), but antenna function is performed largely by **phycobilisomes**, and the thylakoids lie inside the cell |
| Purple bacteria | A single reaction center of the PSII-like type (quinone-type); anoxygenic, no water splitting |
| Green sulfur bacteria | A single reaction center of the PSI-like type (iron–sulfur-type); anoxygenic |
| C₄ plants | Bundle sheath cells have reduced PSII and rely more on cyclic flow to meet ATP demand |

The widely accepted view is that oxygenic photosynthesis in cyanobacteria combined two reaction-center types that are found separately in anoxygenic bacteria. Details of how this happened remain an active research area.

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "O₂ comes from CO₂." | O₂ comes from water, shown by ¹⁸O labeling. |
| "The light reactions make NADH." | The carrier is NADP⁺, reduced to NADPH. |
| "PSII pumps protons." | PSII releases protons in the lumen by water oxidation. The pumping is done by cytochrome b6f (Q cycle). |
| "Protons flow through ATP synthase from stroma to lumen." | They flow from the lumen to the stroma, down their gradient. |
| "The photosystems are numbered in the order electrons flow." | PSII acts first in electron flow, despite being named after PSI. Naming reflects order of discovery. |
| "The Calvin cycle is independent of light." | Light regulates it through thioredoxin and by changing stromal pH and Mg²⁺ levels. |
| "Cyclic flow makes NADPH." | It makes ATP only. |

### Comprehension Checkpoints

Try answering before reading the answers.

1. **Why must two photosystems work in series?** Answer: A single photon at about 680 nm does not carry enough energy to lift an electron from water (+0.82 V) all the way to NADP⁺ (−0.32 V) via the carriers in between. Each photosystem provides one boost, and the second boosts the electron far enough to reduce NADP⁺.
2. **How many protons enter the lumen per O₂ in linear flow, and from where?** Answer: About 12: 4 from water oxidation and 8 from the Q cycle at cytochrome b6f.
3. **What happens to ATP and NADPH production if PSII is blocked by DCMU, but cyclic flow remains active?** Answer: Linear flow stops (no O₂, no NADPH from water), but cyclic flow around PSI can still pump protons and make ATP.
4. **Why does the oxygen yield in a flash series peak on the third flash?** Answer: Dark-adapted centers are mostly in S₁, which needs three photons to reach S₀ via S₂, S₃, and S₄.
5. **Why does lumen acidification act as a signal?** Answer: It activates PsbS and violaxanthin de-epoxidase for energy dissipation (qE) and slows PQH₂ oxidation at b6f, protecting the photosystems from excess light.

If any answer was unclear, return to the corresponding prerequisite: redox potentials for question 1, chemiosmosis for questions 2 and 5, and the S-state cycle for question 4.

**Conclusion**

The light dependent reactions convert light energy into chemical energy through a coordinated sequence: pigment antennas capture photons, PSII and PSI boost electrons in series, water is oxidized to supply the electrons, and cytochrome b6f and the water-splitting complex build a proton gradient across the thylakoid membrane. Electrons end up in NADPH, and ATP synthase uses the proton gradient to make ATP. Cyclic and pseudo-cyclic flows adjust the ATP/NADPH balance, and a suite of regulatory mechanisms protects the apparatus from excess light.

**Related Topics**

- Calvin–Benson cycle (carbon fixation by RuBisCO)
- Photorespiration and C₄ / CAM carbon-concentrating mechanisms
- Structure and assembly of photosystem supercomplexes (PSII–LHCII, PSI–LHCI)
- Chemiosmotic theory and comparison with mitochondrial oxidative phosphorylation
- Non-photochemical quenching and photoinhibition mechanisms
- Chlorophyll fluorescence imaging in plant phenotyping
- Redox regulation by the ferredoxin–thioredoxin system
- Evolution of oxygenic photosynthesis and the Great Oxidation Event
- Artificial photosynthesis and bio-inspired water splitting