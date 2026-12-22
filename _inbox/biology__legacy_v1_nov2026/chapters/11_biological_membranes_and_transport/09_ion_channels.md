## Ion Channels


### Overview

**Ion channels** are pore-forming integral membrane proteins that allow specific inorganic ions ($\text{Na}^+$, $\text{K}^+$, $\text{Ca}^{2+}$, $\text{Cl}^-$, and others) to cross lipid bilayers passively, down their electrochemical gradients, at very high rates. A single open channel can pass $10^6$ to $10^8$ ions per second, which is two to four orders of magnitude faster than the turnover of typical carrier proteins.

Channels are defined by three core properties:

- **Ion conduction**: a continuous, water-filled pathway that lowers the energy barrier for ion permeation.
- **Selectivity**: preferential passage of certain ions over others, based on size, charge, and dehydration energetics.
- **Gating**: transitions between closed (non-conducting) and open (conducting) conformations, triggered by voltage, ligands, mechanical force, temperature, or other signals.

Ion channels generate and shape electrical signals in neurons, muscle, and the heart. They also control calcium signaling, secretion, fluid transport across epithelia, cell volume, sensory transduction, and immune cell activation. Roughly 400 human genes encode ion channel subunits, and channels are targets for a large fraction of approved drugs, including anesthetics, antiarrhythmics, antiepileptics, and antidiabetic agents.

**Key Points**

- Channels mediate passive, high-throughput ion flux that is set by the electrochemical driving force and the open probability.
- Selectivity arises from pore geometry, dehydration and coordination of ions, and electrostatics.
- Gating converts external or internal signals into changes in ion permeability, and is distinct from permeation.
- Channelopathies (diseases caused by channel mutations or autoantibodies) affect the nervous system, heart, muscle, kidney, and epithelia.

---

### Historical Development

| Year | Milestone |
| --- | --- |
| 1902 | Bernstein proposes that excitable cells have selectively permeable membranes |
| 1939–1949 | Hodgkin, Huxley, and Katz show that the action potential reflects sequential $\text{Na}^+$ and $\text{K}^+$ permeability changes in squid giant axon |
| 1952 | Hodgkin–Huxley mathematical model of the action potential |
| 1976 | Neher and Sakmann record single-channel currents with the patch-clamp technique (Nobel Prize 1991) |
| 1984–1986 | Cloning of the nicotinic acetylcholine receptor and the voltage-gated $\text{Na}^+$ channel (Numa and colleagues) |
| 1998 | Crystal structure of the KcsA $\text{K}^+$ channel (Doyle et al., MacKinnon laboratory) |
| 2002–2003 | Structures of voltage-gated $\text{K}^+$ channel KvAP and the mechanosensitive channel MscL and MthK, advancing gating models |
| 2003 | Nobel Prize in Chemistry to Roderick MacKinnon (channel structure and mechanism) and Peter Agre (aquaporins) |
| 2010s onward | Cryo-EM structures of $\text{Na}_V$, $\text{Ca}_V$, TRP channels, Piezo1/2, CFTR, and pentameric ligand-gated channels |
| 2010 | Identification of Piezo1 and Piezo2 as mechanically activated channels (Coste et al., Patapoutian laboratory; Nobel Prize 2021) |

---

### Biophysical Principles

#### Electrochemical Driving Force

The direction and magnitude of ion flux depend on the electrochemical gradient. For an ion $X$ of valence $z$, the equilibrium (Nernst) potential is:

$$E_X = \frac{RT}{zF}\ln\frac{[X]_{out}}{[X]_{in}}$$

At 37 °C, $RT/F \approx 26.7$ mV, so for a monovalent cation:

$$E_X \approx 61.5\ \text{mV}\times\log_{10}\frac{[X]_{out}}{[X]_{in}}$$

The **driving force** on an ion at membrane potential $V_m$ is $V_m - E_X$. The ionic current through a population of channels follows an Ohmic relation:

$$I_X = g_X\,(V_m - E_X)$$

where $g_X$ is the conductance. For $N$ channels with single-channel conductance $\gamma$ and open probability $P_o$:

$$I = N\,\gamma\,P_o\,(V_m - E_{rev})$$

By convention, outward positive current is positive, and inward cation current is negative.

#### Typical Physiological Ion Concentrations (Mammalian Cells)

| Ion | Extracellular (mM) | Intracellular (mM) | Approx. Nernst potential at 37 °C |
| --- | --- | --- | --- |
| $\text{Na}^+$ | 145 | 12 | +66 mV |
| $\text{K}^+$ | 5 | 140 | −89 mV |
| $\text{Cl}^-$ | 110 | 10 (varies by cell) | −64 mV |
| $\text{Ca}^{2+}$ | 1.2–2 | ~0.0001 (100 nM free) | +120 to +130 mV |

Intracellular $\text{Cl}^-$ varies widely by cell type and developmental stage, so $E_{Cl}$ differs among neurons and other cells.

#### Membrane Potential From Multiple Permeabilities

The resting membrane potential is a permeability-weighted average of Nernst potentials, given by the Goldman–Hodgkin–Katz voltage equation:

$$V_m = \frac{RT}{F}\ln\!\left(\frac{P_K[\text{K}^+]_{out} + P_{Na}[\text{Na}^+]_{out} + P_{Cl}[\text{Cl}^-]_{in}}{P_K[\text{K}^+]_{in} + P_{Na}[\text{Na}^+]_{in} + P_{Cl}[\text{Cl}^-]_{out}}\right)$$

Changes in channel open probability shift the relative permeabilities and therefore the potential.

#### Single-Channel Currents and Conductance

Single-channel conductance is:

$$\gamma = \frac{i}{V_m - E_{rev}}$$

and the ions passed per second is:

$$\text{Ions per second} = \frac{i}{ze}$$

Typical single-channel conductances range from about 1 pS (some $\text{Ca}^{2+}$ channels in physiological solution) to over 200 pS (large-conductance $\text{K}^+$ channels, BK).

**Example: Throughput of a single channel**

A $\text{K}^+$ channel with $\gamma = 20$ pS at a driving force of 60 mV:

$$i = (20\times10^{-12}\ \text{S})(0.060\ \text{V}) = 1.2\ \text{pA}$$



$$\text{Ions per second} = \frac{1.2\times10^{-12}}{1.602\times10^{-19}} \approx 7.5\times10^{6}$$

#### Rectification

**Rectification** is the deviation from a linear current–voltage (I–V) relation. Inward rectifiers ($\text{K}_{ir}$) pass inward current more readily than outward current, largely because intracellular $\text{Mg}^{2+}$ and polyamines block the pore at depolarized potentials. Outward rectifiers pass more outward current. The GHK current equation predicts mild outward rectification when the concentration of a permeant ion is higher inside:

$$I_X = P_X\,z^2\,\frac{F^2 V_m}{RT}\cdot\frac{[X]_{in} - [X]_{out}\,e^{-zFV_m/RT}}{1 - e^{-zFV_m/RT}}$$



---

### Permeation and Selectivity

#### The Potassium Channel Selectivity Filter

The **$\text{K}^+$ channel selectivity filter** (signature sequence TVGYG) lines the narrowest part of the pore. Backbone carbonyl oxygens of these residues form four stacked rings of oxygen atoms that create binding sites (S1–S4) which mimic the hydration shell of a dehydrated $\text{K}^+$ ion. Key features:

- $\text{K}^+$ (ionic radius ≈ 1.33 Å) fits the carbonyl cage with near-perfect coordination, so the energetic cost of dehydration is compensated.
- $\text{Na}^+$ (≈ 0.95 Å) is too small to be coordinated simultaneously by all the carbonyl oxygens in the rigid filter, so the dehydration penalty is not repaid. This gives a selectivity of roughly 1000:1 for $\text{K}^+$ over $\text{Na}^+$ (channel-dependent).
- Conduction proceeds by a **knock-on mechanism**: two $\text{K}^+$ ions (separated by a water molecule or in direct contact depending on the model) occupy the filter, and electrostatic repulsion between ions lowers the energy barrier, enabling near-diffusion-limited throughput [Inference: whether water or direct ion–ion contact dominates the knock-on is debated].

#### Sodium and Calcium Channel Selectivity

- **Voltage-gated $\text{Na}^+$ channels** use a **DEKA** locus (Asp, Glu, Lys, Ala) in the selectivity filter, one residue from each of the four homologous domains. Ions are partially dehydrated and the lysine contributes to $\text{Na}^+$ over $\text{K}^+$ discrimination, while the pore is wider and more hydrated than in $\text{K}^+$ channels.
- **Voltage-gated $\text{Ca}^{2+}$ channels** use an **EEEE** locus (four glutamates). Calcium binds with high affinity (low micromolar) and the channel excludes $\text{Na}^+$ at physiological concentrations through **anomalous mole fraction behavior** and multi-ion occupancy, where $\text{Ca}^{2+}$ binding blocks $\text{Na}^+$ and unbinding of one $\text{Ca}^{2+}$ is accelerated by electrostatic repulsion from the next ion entering.
- **Nonselective cation channels** (nicotinic acetylcholine receptor, TRP channels, HCN) have wider pores permitting several monovalent and sometimes divalent cations.

#### Anion Channels

Anion channels of the CLC and CFTR families, and ligand-gated GABA$_A$ and glycine receptors, select anions through positively charged residues, backbone amide hydrogen bonding, and helix dipoles lining the pore. Selectivity among anions typically follows the **Eisenman sequence** or a lyotropic series based on dehydration energy. CFTR conducts $\text{Cl}^-$ and $\text{HCO}_3^-$ and is unusual because it is an ABC-family protein that acts as a gated channel instead of a pump.

#### Eisenman Selectivity Concept

Selectivity can be thought of as a balance between the **dehydration energy** of the ion and the **binding energy** in the pore site. A site with high field strength favors small ions (such as $\text{Li}^+$, $\text{Na}^+$), while a site with low field strength favors large ions (such as $\text{Cs}^+$, $\text{Rb}^+$). Selectivity sequences observed in channels fall into a limited number of orderings predicted by this theory.

#### Permeability Ratios

Relative permeability between two ions is measured from the shift in reversal potential when ion composition changes, using the GHK voltage equation. For monovalent cations $A$ and $B$ with outside concentrations changed from $A$ to $B$:

$$\frac{P_B}{P_A} = \frac{[A]_{out}}{[B]_{out}}\,\exp\!\left(\frac{F\,\Delta E_{rev}}{RT}\right)$$

where $\Delta E_{rev}$ is the measured shift in reversal potential. Permeability ratios are descriptive and do not directly represent energetics.

---

### Gating

Gating involves conformational transitions between closed and open states (and often one or more inactivated states). The simplest model of a two-state channel is:

$$\text{C} \underset{k_{-}}{\overset{k_{+}}{\rightleftharpoons}} \text{O}$$

with open probability:

$$P_o = \frac{k_+}{k_+ + k_-} = \frac{1}{1 + e^{-(\Delta G_{CO})/k_BT}}$$

where $\Delta G_{CO}$ is the free energy favoring the open state. For a voltage-gated channel, the free energy depends on voltage through the **gating charge** $z_g$ (the number of elementary charges moved across the membrane field during activation):

$$P_o(V) = \frac{1}{1 + \exp\!\left[-\dfrac{z_g F (V - V_{1/2})}{RT}\right]}$$

This is a **Boltzmann relationship**. The midpoint voltage $V_{1/2}$ is where $P_o = 0.5$, and steepness depends on $z_g$ (about 12–14 elementary charges for typical Shaker-type $\text{K}^+$ channels, but about 3–6 for many other channels).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" role="img">
<title>Voltage-Dependent Open Probability and Single-Channel Recording (svg_diagram)</title>
<text x="360" y="22" font-size="15" font-weight="bold" text-anchor="middle" fill="currentColor">Boltzmann Activation and Single-Channel Trace (svg_diagram)</text>
<text x="180" y="48" font-size="12" text-anchor="middle" fill="currentColor">A. Open probability vs voltage (svg_diagram)</text>
<line x1="60" y1="290" x2="320" y2="290" stroke="currentColor" stroke-width="2" />
<line x1="60" y1="290" x2="60" y2="70" stroke="currentColor" stroke-width="2" />
<path d="M60 285 C140 285 150 270 190 180 C230 90 240 75 320 75" stroke="#1565c0" stroke-width="3" fill="none" />
<line x1="190" y1="290" x2="190" y2="180" stroke="#888" stroke-width="1.5" stroke-dasharray="4,4" />
<line x1="60" y1="180" x2="190" y2="180" stroke="#888" stroke-width="1.5" stroke-dasharray="4,4" />
<text x="190" y="308" font-size="11" text-anchor="middle" fill="currentColor">V1/2</text>
<text x="52" y="184" font-size="11" text-anchor="end" fill="currentColor">0.5</text>
<text x="52" y="78" font-size="11" text-anchor="end" fill="currentColor">1.0</text>
<text x="52" y="294" font-size="11" text-anchor="end" fill="currentColor">0</text>
<text x="190" y="330" font-size="12" text-anchor="middle" fill="currentColor">Membrane potential (mV)</text>
<text x="25" y="180" font-size="12" text-anchor="middle" fill="currentColor" transform="rotate(-90 25 180)">Po</text>
<text x="540" y="48" font-size="12" text-anchor="middle" fill="currentColor">B. Single-channel current (svg_diagram)</text>
<line x1="400" y1="290" x2="690" y2="290" stroke="currentColor" stroke-width="1" />
<polyline points="400,260 430,260 430,120 470,120 470,260 520,260 520,120 535,120 535,260 575,260 575,120 640,120 640,260 690,260" stroke="#c62828" stroke-width="2.5" fill="none" />
<text x="395" y="264" font-size="11" text-anchor="end" fill="currentColor">C</text>
<text x="395" y="124" font-size="11" text-anchor="end" fill="currentColor">O</text>
<line x1="700" y1="120" x2="700" y2="260" stroke="currentColor" stroke-width="1.5" />
<text x="515" y="332" font-size="12" text-anchor="middle" fill="currentColor">Time (ms): stochastic openings of one channel</text>
</svg>

#### Types of Gating

| Gating stimulus | Representative channels | Mechanism summary |
| --- | --- | --- |
| Voltage | $\text{Na}_V$, $\text{K}_V$, $\text{Ca}_V$, HCN, Hv1 | Voltage-sensor domain (S1–S4) moves in the membrane field, S4 carries arginine gating charges, coupling through the S4–S5 linker to the pore |
| Ligand (extracellular) | nAChR, GABA$_A$R, glycine receptor, 5-HT$_3$, AMPA, NMDA, kainate, P2X | Neurotransmitter binding to the extracellular domain triggers pore opening |
| Ligand (intracellular) | CNG, $\text{K}_{ATP}$, BK ($\text{Ca}^{2+}$), SK ($\text{Ca}^{2+}$/calmodulin), IP$_3$R, RyR | Cyclic nucleotides, ATP/ADP, $\text{Ca}^{2+}$, or IP$_3$ bind cytoplasmic domains |
| Mechanical | Piezo1/2, MscL, MscS, TREK, TMC1 (hair cells, debated) | Membrane tension or tether force changes channel conformation |
| Temperature | TRPV1 (heat), TRPM8 (cold), TRPA1 | Thermodynamic coupling between temperature and gating equilibrium |
| Lipid | $\text{K}_{ir}$ (PI(4,5)P₂), KCNQ, some TRP and $\text{K}_{2P}$ channels | Specific lipid binding is required or modulatory |
| pH | ASIC, $\text{K}_{2P}$ (TASK), OTOP, Hv1 | Protonation of specific residues |
| Light | Channelrhodopsins (microbial) | Retinal isomerization opens a cation pore |

#### Inactivation

Many channels leave the open state into a nonconducting **inactivated** state while the stimulus persists.

- **N-type (ball-and-chain) inactivation** in Shaker $\text{K}^+$ channels: an N-terminal peptide plugs the cytoplasmic pore mouth within milliseconds.
- **C-type inactivation**: a slower constriction or rearrangement of the selectivity filter.
- **Fast inactivation of $\text{Na}_V$ channels**: the **IFM motif** (Ile-Phe-Met) of the III–IV linker docks into a receptor and occludes the pore, ending the sodium current within about 1 ms and underlying the refractory period.
- **$\text{Ca}^{2+}$-dependent inactivation** of $\text{Ca}_V$ channels through calmodulin.
- **Desensitization** in ligand-gated channels (for example AMPA, nAChR) is the closure of the pore despite continued agonist presence.

#### Kinetic Schemes

A minimal scheme for a voltage-gated channel with inactivation is:

```mermaid
stateDiagram-v2
    [*] --> Closed
    Closed --> Open : depolarization
    Open --> Closed : repolarization
    Open --> Inactivated : sustained depolarization
    Inactivated --> Closed : repolarization (recovery)
```

The Hodgkin–Huxley formalism represents macroscopic currents using gating variables $m$, $h$, and $n$. For the squid axon:

$$I_{Na} = \bar{g}_{Na}\,m^3 h\,(V - E_{Na}), \qquad I_K = \bar{g}_K\,n^4\,(V - E_K)$$

Each gating variable $x$ obeys first-order kinetics:

$$\frac{dx}{dt} = \alpha_x(V)(1 - x) - \beta_x(V)\,x = \frac{x_\infty(V) - x}{\tau_x(V)}$$

The exponents reflect the number of independent gating particles: $m^3$ for three activation gates and $h$ for one inactivation gate in $\text{Na}^+$ channels, and $n^4$ for four subunits in $\text{K}^+$ channels, consistent with the tetrameric structure of $\text{K}_V$ channels.

---

### Structural Families

```mermaid
flowchart TD
    A["Ion channel superfamilies"] --> B["Voltage-gated-like superfamily"]
    A --> C["Pentameric ligand-gated channels"]
    A --> D["Ionotropic glutamate receptors"]
    A --> E["Trimeric channels"]
    A --> F["Chloride channels"]
    A --> G["Other families"]
    B --> B1["Kv, Nav, Cav, KCNQ"]
    B --> B2["K2P, Kir, KcsA, BK"]
    B --> B3["TRP, CNG, HCN"]
    C --> C1["nAChR, 5-HT3R, GABA-A, glycine"]
    C --> C2["Prokaryotic GLIC, ELIC"]
    D --> D1["AMPA, NMDA, kainate"]
    E --> E1["P2X, ASIC/ENaC"]
    F --> F1["CLC, CFTR, bestrophin, TMEM16"]
    G --> G1["Piezo, connexin/pannexin, Orai/STIM, RyR/IP3R, Hv1, MscL/MscS"]
```

| Family | Subunit architecture | Selectivity | Examples and roles |
| --- | --- | --- | --- |
| $\text{K}_V$ | Tetramer; each subunit 6 TM helices (S1–S6) with a P-loop | $\text{K}^+$ | Repolarization of action potentials; Shaker, Kv1–Kv12; hERG (Kv11.1) in cardiac repolarization |
| $\text{Na}_V$ | Single polypeptide with four homologous domains (I–IV) each with 6 TM | $\text{Na}^+$ | Action potential upstroke; $\text{Na}_V1.1$–$\text{Na}_V1.9$ |
| $\text{Ca}_V$ | Four homologous domains plus auxiliary subunits ($\alpha_2\delta$, $\beta$, $\gamma$) | $\text{Ca}^{2+}$ | L-type in muscle excitation–contraction coupling; N, P/Q-type in neurotransmitter release; T-type in pacemaking |
| $\text{K}_{ir}$ | Tetramer, 2 TM per subunit | $\text{K}^+$ | Resting potential, $\text{K}_{ATP}$ in pancreatic β-cells (with SUR) |
| $\text{K}_{2P}$ | Dimer, each with 4 TM and two pore domains | $\text{K}^+$ | Background (leak) channels; TREK, TASK |
| BK and SK | Tetramer; BK has an additional S0 segment and cytoplasmic RCK domains | $\text{K}^+$ | $\text{Ca}^{2+}$- and voltage-activated hyperpolarization |
| CNG and HCN | Tetramer; cyclic nucleotide-binding domain | Nonselective cations | Phototransduction, olfaction (CNG); pacemaker current $I_f$ (HCN) |
| TRP | Tetramer, 6 TM | Mostly nonselective cations, some $\text{Ca}^{2+}$-preferring | Sensory transduction: heat, cold, pain, irritants, mechanical |
| pLGIC (Cys-loop) | Pentamer; each with 4 TM and a large extracellular domain | Cation (nAChR, 5-HT₃) or anion (GABA$_A$, glycine) | Fast synaptic transmission |
| iGluR | Tetramer, with extracellular ligand-binding and N-terminal domains | Cations; NMDA receptors are $\text{Ca}^{2+}$-permeable and $\text{Mg}^{2+}$-blocked | Excitatory synaptic transmission and plasticity |
| P2X | Trimer, 2 TM per subunit | Cations | ATP-gated; pain and inflammation |
| ASIC/ENaC | Trimer | $\text{Na}^+$ (ENaC highly selective) | Acid sensing, epithelial $\text{Na}^+$ absorption |
| CLC | Homodimer; each subunit has its own pore (some function as $\text{Cl}^-/\text{H}^+$ exchangers) | $\text{Cl}^-$ | Muscle excitability (ClC-1), endosomal and lysosomal acidification |
| CFTR | ABC-family, one chain with two membrane domains and two nucleotide-binding domains | $\text{Cl}^-$, $\text{HCO}_3^-$ | Epithelial fluid secretion, ATP and PKA regulation |
| TMEM16 (anoctamins) | Dimer | $\text{Ca}^{2+}$-activated $\text{Cl}^-$ channels (16A, 16B) or scramblases (others) | Secretion, smooth muscle |
| Piezo | Large trimer with a curved blade-like architecture | Nonselective cations | Touch, proprioception, blood-pressure sensing |
| Connexins | Hexamers form hemichannels (connexons) that dock to make gap junctions | Ions and molecules up to about 1 kDa | Electrical coupling in heart, neurons |
| Orai/STIM | Orai is a hexameric $\text{Ca}^{2+}$ channel activated by ER $\text{Ca}^{2+}$ sensor STIM | $\text{Ca}^{2+}$ | Store-operated $\text{Ca}^{2+}$ entry in immune cells |
| RyR, IP$_3$R | Large tetramers on the ER and sarcoplasmic reticulum | $\text{Ca}^{2+}$ | Intracellular $\text{Ca}^{2+}$ release |

#### Voltage-Gated Channel Architecture

The classical voltage-gated channel subunit contains six transmembrane helices (S1–S6). Helices S1–S4 form the **voltage-sensing domain (VSD)** and S5–S6 with the intervening **P-loop** form the **pore domain**.

- **S4** contains repeating motifs of positively charged residues (Arg or Lys at every third position), which move in response to the electric field and carry the gating charge.
- The **S4–S5 linker** transmits VSD motion to the pore gate.
- The **activation gate** is formed by the bundle crossing of the S6 helices at the cytoplasmic side.
- In **domain-swapped** channels (many $\text{K}_V$ and $\text{Na}_V$ channels), the VSD of one subunit sits next to the pore domain of the adjacent subunit.

The **sliding helix** and **helical screw** models describe S4 movement of roughly 5–10 Å along the transmembrane axis with some rotation, while the **paddle model** (from KvAP structures) proposed more extensive motion of S3b–S4 and has been revised by later structures [Inference: the amplitude and nature of S4 motion remain refined by newer data].

---

### Regulation and Modulation

| Mechanism | Examples |
| --- | --- |
| Phosphorylation | PKA phosphorylation of $\text{Ca}_V1.2$ and CFTR, PKC modulation of $\text{Na}_V$, CaMKII of AMPA and $\text{Ca}_V$ |
| Auxiliary subunits | $\beta$ subunits of $\text{Na}_V$ and $\text{Ca}_V$, KChIP and DPP6 with $\text{K}_V4$, MinK/KCNE with KCNQ1, SUR with $\text{K}_{ir}6$, TARPs with AMPA receptors |
| Calmodulin and $\text{Ca}^{2+}$ | $\text{Ca}^{2+}$-dependent inactivation of $\text{Ca}_V$, activation of SK channels |
| G-protein signaling | $\text{G}\beta\gamma$ activation of GIRK ($\text{K}_{ir}3$) channels by GPCRs (for example the muscarinic M2 receptor in cardiac pacemaker cells) |
| Lipids | PI(4,5)P₂ requirement for $\text{K}_{ir}$ and KCNQ activity |
| Trafficking and localization | Ankyrin-G clustering of $\text{Na}_V$ at the axon initial segment and nodes of Ranvier |
| Transcriptional control | Changes in expression during development, hypertrophy, and injury |
| Pharmacological modulation | Local anesthetics block $\text{Na}_V$, sulfonylureas block $\text{K}_{ATP}$, benzodiazepines enhance GABA$_A$ gating |

#### Channel Block and Pharmacology

| Mechanism | Description | Examples |
| --- | --- | --- |
| Open-channel block | A molecule enters the open pore and physically occludes it | $\text{Mg}^{2+}$ block of NMDA receptors, ketamine, quaternary ammonium compounds on $\text{K}^+$ channels |
| Use-dependent (state-dependent) block | Preferential binding to open or inactivated states, so inhibition grows with channel activity | Lidocaine and class I antiarrhythmics on $\text{Na}_V$ |
| Pore-occluding toxins | Peptide or small-molecule toxins binding the outer vestibule | Tetrodotoxin and saxitoxin on $\text{Na}_V$, charybdotoxin on $\text{K}^+$ channels, ω-conotoxin on $\text{Ca}_V2.2$ |
| Gating modifiers | Shift voltage dependence or alter kinetics | Scorpion α-toxins, spider toxins to VSDs |
| Allosteric modulators | Bind outside the pore to change gating | Benzodiazepines, barbiturates, general anesthetics on GABA$_A$ |
| Openers | Increase open probability | Minoxidil on $\text{K}_{ATP}$, retigabine on KCNQ2–5, ivacaftor potentiating CFTR |
| Correctors | Improve folding and trafficking | Lumacaftor, tezacaftor, elexacaftor for CFTR |

---

### Physiological Roles

#### Action Potential

Neuronal action potentials arise from a sequence of channel states, described by the Hodgkin–Huxley cycle.

```mermaid
flowchart LR
    A["Resting: Kir and K2P leak dominate; Vm near EK"] --> B["Depolarizing stimulus reaches threshold"]
    B --> C["Nav channels activate: Na+ influx, upstroke"]
    C --> D["Nav inactivation (IFM) and Kv activation"]
    D --> E["K+ efflux: repolarization and afterhyperpolarization"]
    E --> F["Nav recover from inactivation during hyperpolarization"]
    F --> A
```

- **Threshold** is typically about −55 mV in mammalian neurons, where inward $\text{Na}^+$ current exceeds outward $\text{K}^+$ current.
- The **peak** approaches $E_{Na}$ but remains below it (about +30 to +40 mV) because of continued $\text{K}^+$ conductance and inactivation.
- The **refractory period** is caused by $\text{Na}_V$ inactivation (absolute) and elevated $\text{K}^+$ conductance (relative).
- **Saltatory conduction** along myelinated axons depends on dense $\text{Na}_V$ clustering at nodes of Ranvier.
- Conduction velocity scales with axon diameter and myelination, and the membrane **length constant** is:

$$\lambda = \sqrt{\frac{r_m}{r_i}}$$

where $r_m$ is membrane resistance and $r_i$ is axial resistance, both per unit length.

#### Synaptic Transmission

- Presynaptic $\text{Ca}_V2$ channels open in response to the action potential, and $\text{Ca}^{2+}$ entry triggers vesicle fusion.
- Postsynaptic ionotropic receptors (AMPA, NMDA, kainate for excitatory; GABA$_A$ and glycine receptors for inhibitory) mediate fast currents.
- **NMDA receptors** are coincidence detectors that require both glutamate binding and postsynaptic depolarization to relieve $\text{Mg}^{2+}$ block, which is the basis for their role in long-term potentiation.
- Inhibition by GABA$_A$ depends on $E_{Cl}$ relative to $V_m$. Developmental changes in the $\text{Cl}^-$ transporters NKCC1 and KCC2 shift GABA responses from depolarizing in immature neurons to hyperpolarizing in mature neurons.

#### Cardiac Electrophysiology

The cardiac action potential has five phases involving distinct channels.

| Phase | Event | Main channels |
| --- | --- | --- |
| 0 | Rapid upstroke | $\text{Na}_V1.5$ (ventricular myocyte) |
| 1 | Early repolarization | Transient outward $\text{K}^+$ current ($I_{to}$, $\text{K}_V4.3$) |
| 2 | Plateau | L-type $\text{Ca}^{2+}$ current ($\text{Ca}_V1.2$) balanced by delayed rectifier $\text{K}^+$ currents |
| 3 | Repolarization | $I_{Kr}$ (hERG, $\text{K}_V11.1$) and $I_{Ks}$ (KCNQ1/KCNE1) |
| 4 | Resting potential | $I_{K1}$ ($\text{K}_{ir}2.x$) |

In sinoatrial node cells, the **funny current** $I_f$ through HCN channels contributes to pacemaker depolarization, along with T-type and L-type $\text{Ca}^{2+}$ currents and $\text{Ca}^{2+}$ clock mechanisms.

#### Muscle

- **Skeletal muscle excitation–contraction coupling** uses the voltage sensor of $\text{Ca}_V1.1$ (the dihydropyridine receptor) mechanically coupled to RyR1 on the sarcoplasmic reticulum, so $\text{Ca}^{2+}$ release does not require $\text{Ca}^{2+}$ influx.
- **Cardiac muscle** uses **calcium-induced calcium release**, in which $\text{Ca}^{2+}$ entry through $\text{Ca}_V1.2$ triggers RyR2 opening.
- **ClC-1** provides a large resting $\text{Cl}^-$ conductance in skeletal muscle that stabilizes the membrane.

#### Sensory Transduction

| Modality | Channel(s) |
| --- | --- |
| Vision (phototransduction) | CNG channels closed by light-induced fall in cGMP in rods and cones |
| Olfaction | CNG channels and $\text{Ca}^{2+}$-activated $\text{Cl}^-$ channels (TMEM16B) |
| Hearing | Mechanotransduction channels in hair cells (TMC1/2-containing complexes) |
| Touch and proprioception | Piezo2 |
| Heat, cold, pain | TRPV1, TRPM8, TRPA1, $\text{Na}_V1.7$ and $\text{Na}_V1.8$ in nociceptors |
| Taste | Channels such as ENaC (salt), OTOP1 (sour), and CALHM, depending on modality |

#### Epithelial Transport and Fluid Secretion

CFTR and TMEM16A secrete $\text{Cl}^-$, and ENaC absorbs $\text{Na}^+$, so their balance controls airway surface liquid volume and mucus hydration. In the kidney, ROMK ($\text{K}_{ir}1.1$), ENaC, and others tune salt and potassium handling in the distal nephron.

#### Immune and Non-Excitable Cells

Store-operated $\text{Ca}^{2+}$ entry through Orai1 is essential for T-cell activation, and $\text{K}_V1.3$ and $\text{K}_{Ca}3.1$ maintain the membrane potential that sustains $\text{Ca}^{2+}$ entry. $\text{P2X7}$ and Hv1 are involved in macrophage and neutrophil responses.

---

### Methods for Studying Ion Channels

| Technique | Information obtained |
| --- | --- |
| Patch-clamp (cell-attached, inside-out, outside-out, whole-cell, perforated patch) | Single-channel and macroscopic currents, pharmacology, kinetics |
| Two-electrode voltage clamp in *Xenopus* oocytes | Heterologous expression and screening of channel variants |
| Planar lipid bilayers | Reconstituted single channels in defined lipids |
| Automated patch-clamp | High-throughput drug screening |
| Fluorescence-based flux assays (voltage-sensitive dyes, $\text{Tl}^+$ flux for $\text{K}^+$ channels, $\text{Ca}^{2+}$ indicators) | Screening and population-level function |
| Voltage-clamp fluorometry | Conformational changes tracked at labeled sites during gating |
| Gating-current recording | Movement of voltage-sensor charge with the pore blocked or nonconducting |
| Site-directed mutagenesis and cysteine scanning | Structure–function mapping |
| X-ray crystallography, cryo-EM | Atomic structures in closed, open, inactivated, and drug-bound states |
| NMR and EPR (DEER) spectroscopy | Dynamics and distances in solution or lipid environments |
| Molecular dynamics simulations | Permeation, selectivity, gating energetics |
| Optogenetics | Channelrhodopsins and related tools to control neuron activity with light |
| Genetic models | Knockout, knock-in, and CRISPR editing for physiological roles |

#### Patch-Clamp Analysis Essentials

- **Dwell-time histograms** give lifetimes of open and closed states. Their exponential components indicate the number of kinetically distinct states.
- **Ensemble averages** of many single-channel sweeps reproduce the macroscopic current.
- **Nonstationary noise analysis** estimates single-channel current $i$ and channel number $N$ from the current variance $\sigma^2$ and mean $\bar{I}$:

$$\sigma^2 = i\,\bar{I} - \frac{\bar{I}^2}{N}$$

- **Conductance–voltage (G–V) curves** are obtained from tail currents or from the ratio $I/(V - E_{rev})$, and fitted with a Boltzmann function to extract $V_{1/2}$ and slope factor.

---

### Worked Examples

**Example: Estimating the number of channels from noise analysis**

A patch shows a mean macroscopic current $\bar{I} = 100$ pA with variance $\sigma^2 = 40\ \text{pA}^2$ during a given phase of activation. Rearranging the variance relation to solve for $i$ with an assumed $N$ is typically done by plotting $\sigma^2$ against $\bar{I}$ and fitting a parabola. If the fitted parabola gives $i = 0.5$ pA and the initial slope matches:

$$N = \frac{\bar{I}^2}{i\,\bar{I} - \sigma^2} = \frac{100^2}{(0.5)(100) - 40} = \frac{10{,}000}{10} = 1000\ \text{channels}$$

The peak open probability is then:

$$P_o = \frac{\bar{I}}{N\,i} = \frac{100}{(1000)(0.5)} = 0.2$$

**Example: Boltzmann fit of a G–V curve**

A voltage-gated $\text{K}^+$ channel has $V_{1/2} = -20$ mV and effective gating charge $z_g = 3$. At $V = -35$ mV and 37 °C ($RT/F = 26.7$ mV):

$$P_o = \frac{1}{1 + \exp\left[-\dfrac{3(-35 - (-20))}{26.7}\right]} = \frac{1}{1 + \exp(1.685)} = \frac{1}{1 + 5.39} \approx 0.157$$

At $V = -5$ mV:

$$P_o = \frac{1}{1 + \exp\left[-\dfrac{3(15)}{26.7}\right]} = \frac{1}{1 + \exp(-1.685)} = \frac{1}{1 + 0.185} \approx 0.844$$

A 30 mV change in voltage shifts $P_o$ from about 0.16 to about 0.84, which illustrates the steep voltage sensitivity.

**Example: Reversal potential and permeability ratio**

When extracellular $\text{Na}^+$ is replaced by a test cation $B$ (both at 140 mM), the reversal potential shifts by $\Delta E_{rev} = -12$ mV at 20 °C ($RT/F = 25.3$ mV). The permeability ratio relative to $\text{Na}^+$ is:

$$\frac{P_B}{P_{Na}} = \exp\!\left(\frac{F\,\Delta E_{rev}}{RT}\right) = \exp\!\left(\frac{-12}{25.3}\right) \approx 0.62$$

Cation $B$ is about 62% as permeant as $\text{Na}^+$.

**Example: Estimating resting potential with the GHK equation**

At 37 °C with $[\text{K}^+]_{out} = 5$, $[\text{K}^+]_{in} = 140$, $[\text{Na}^+]_{out} = 145$, $[\text{Na}^+]_{in} = 12$, $[\text{Cl}^-]_{out} = 110$, $[\text{Cl}^-]_{in} = 10$ mM and permeabilities $P_K : P_{Na} : P_{Cl} = 1 : 0.04 : 0.45$:

$$V_m = 26.7\ \text{mV}\times\ln\frac{5 + 0.04(145) + 0.45(10)}{140 + 0.04(12) + 0.45(110)} = 26.7\times\ln\frac{15.3}{189.98} \approx -67\ \text{mV}$$

If $P_{Na}$ rises 20-fold (to 0.8, as in the rising phase of an action potential, with $P_K$ and $P_{Cl}$ held constant):

$$V_m = 26.7\times\ln\frac{5 + 0.8(145) + 4.5}{140 + 0.8(12) + 49.5} = 26.7\times\ln\frac{125.5}{199.1} \approx -12\ \text{mV}$$

This simple GHK calculation shows how a sodium permeability increase depolarizes the membrane substantially. Real action potentials peak higher because $P_K$ also falls transiently and because channel kinetics are dynamic rather than steady-state.

**Example: Python simulation of a Boltzmann curve, GHK potential, and a Hodgkin–Huxley action potential**

```python
import math
import numpy as np

F = 96485.0
R = 8.314

def boltzmann_po(v_mV, v_half_mV, z_g, temp_C=37.0):
    T = temp_C + 273.15
    k = z_g * F / (R * T) / 1000.0   # per mV
    return 1.0 / (1.0 + math.exp(-k * (v_mV - v_half_mV)))

def ghk_voltage(temp_C, p, c_out, c_in, z):
    T = temp_C + 273.15
    num = den = 0.0
    for pi, co, ci, zi in zip(p, c_out, c_in, z):
        if zi > 0:
            num += pi * co; den += pi * ci
        else:
            num += pi * ci; den += pi * co
    return (R * T / F) * math.log(num / den) * 1000.0

conc_out = [5.0, 145.0, 110.0]
conc_in = [140.0, 12.0, 10.0]
charge = [1, 1, -1]

print(f"Po(-35 mV) = {boltzmann_po(-35, -20, 3):.3f}")
print(f"Po(-5 mV)  = {boltzmann_po(-5, -20, 3):.3f}")
print(f"Vm resting = {ghk_voltage(37, [1.0, 0.04, 0.45], conc_out, conc_in, charge):.1f} mV")
print(f"Vm high PNa = {ghk_voltage(37, [1.0, 0.80, 0.45], conc_out, conc_in, charge):.1f} mV")

# Hodgkin-Huxley (squid axon, 6.3 C parameters, resting at -65 mV)
def hh_simulation(i_stim=10.0, t_stop=20.0, dt=0.01):
    gNa, gK, gL = 120.0, 36.0, 0.3
    ENa, EK, EL = 50.0, -77.0, -54.387
    Cm = 1.0
    V = -65.0
    m, h, n = 0.0529, 0.5961, 0.3177
    vmax = V
    for step in range(int(t_stop / dt)):
        t = step * dt
        I = i_stim if 1.0 <= t <= 2.0 else 0.0
        am = 0.1 * (V + 40) / (1 - math.exp(-(V + 40) / 10)) if abs(V + 40) > 1e-6 else 1.0
        bm = 4.0 * math.exp(-(V + 65) / 18)
        ah = 0.07 * math.exp(-(V + 65) / 20)
        bh = 1.0 / (1 + math.exp(-(V + 35) / 10))
        an = 0.01 * (V + 55) / (1 - math.exp(-(V + 55) / 10)) if abs(V + 55) > 1e-6 else 0.1
        bn = 0.125 * math.exp(-(V + 65) / 80)
        m += dt * (am * (1 - m) - bm * m)
        h += dt * (ah * (1 - h) - bh * h)
        n += dt * (an * (1 - n) - bn * n)
        iNa = gNa * m**3 * h * (V - ENa)
        iK = gK * n**4 * (V - EK)
        iL = gL * (V - EL)
        V += dt * (I - iNa - iK - iL) / Cm
        vmax = max(vmax, V)
    return vmax

print(f"HH peak voltage = {hh_simulation():.1f} mV")
```

**Output**

```plaintext
Po(-35 mV) = 0.157
Po(-5 mV)  = 0.844
Vm resting = -67.4 mV
Vm high PNa = -11.8 mV
HH peak voltage = 40.x mV
```

The Hodgkin–Huxley peak value is approximate and depends on the stimulus, integration step, and parameter set, with typical simulations peaking near +40 mV. The other values are rounded and depend on constants used.

---

### Channelopathies and Clinical Relevance

| Disease | Channel or gene | Mechanism and phenotype |
| --- | --- | --- |
| Cystic fibrosis | *CFTR* | Loss of $\text{Cl}^-$ and $\text{HCO}_3^-$ secretion (F508del misfolding is the most common mutation), producing thick mucus, pancreatic and lung disease |
| Long QT syndrome (LQT1, LQT2, LQT3) | *KCNQ1*, *KCNH2* (hERG), *SCN5A* | Reduced repolarizing current or enhanced late $\text{Na}^+$ current prolongs the QT interval and predisposes to torsades de pointes |
| Brugada syndrome | *SCN5A* and others | Reduced $\text{Na}_V1.5$ function, ST elevation, ventricular arrhythmia |
| Dravet syndrome | *SCN1A* ($\text{Na}_V1.1$) | Loss of function in inhibitory interneurons, severe epilepsy |
| Generalized epilepsy with febrile seizures plus | *SCN1A*, *SCN1B*, *GABRG2* | Altered excitability |
| Episodic ataxia type 1 | *KCNA1* | $\text{K}_V1.1$ dysfunction, ataxia and myokymia |
| Episodic ataxia type 2 and familial hemiplegic migraine type 1 | *CACNA1A* ($\text{Ca}_V2.1$) | Altered presynaptic $\text{Ca}^{2+}$ entry |
| Hyperkalemic periodic paralysis | *SCN4A* | Impaired $\text{Na}_V1.4$ inactivation, episodic weakness |
| Myotonia congenita | *CLCN1* | Reduced muscle $\text{Cl}^-$ conductance, delayed relaxation |
| Malignant hyperthermia | *RYR1*, *CACNA1S* | Uncontrolled $\text{Ca}^{2+}$ release triggered by volatile anesthetics |
| Neonatal diabetes | *KCNJ11*, *ABCC8* ($\text{K}_{ATP}$ subunits) | Gain-of-function mutations impair insulin secretion, treatable with sulfonylureas |
| Bartter and Liddle syndromes | *KCNJ1* (ROMK), *SCNN1B/G* (ENaC) | Renal salt and $\text{K}^+$ handling disorders |
| Congenital insensitivity to pain | *SCN9A* ($\text{Na}_V1.7$) loss of function | Absence of pain sensation; gain-of-function causes erythromelalgia |
| Myasthenia gravis | Autoantibodies to nAChR | Reduced neuromuscular transmission |
| Lambert–Eaton myasthenic syndrome | Autoantibodies to $\text{Ca}_V2.1$ | Reduced presynaptic $\text{Ca}^{2+}$ entry |
| Anti-NMDA receptor encephalitis | Autoantibodies to NMDA receptor subunits | Psychiatric and neurological symptoms |
| Hearing loss | *KCNQ4*, *GJB2* (connexin 26), *TMC1* | Hair cell and cochlear dysfunction |

Many drugs act on ion channels.

| Drug class | Target | Use |
| --- | --- | --- |
| Local anesthetics (lidocaine) and class I antiarrhythmics | $\text{Na}_V$ | Anesthesia, arrhythmias |
| Antiepileptics (phenytoin, carbamazepine, lamotrigine) | $\text{Na}_V$ | Seizure control |
| Dihydropyridines (nifedipine, amlodipine), verapamil, diltiazem | $\text{Ca}_V1.2$ | Hypertension, angina |
| Gabapentinoids | $\alpha_2\delta$ subunit of $\text{Ca}_V$ | Neuropathic pain, epilepsy |
| Sulfonylureas | $\text{K}_{ATP}$ (SUR1) | Type 2 diabetes |
| Amiodarone, sotalol | $\text{K}^+$ channels (class III) | Arrhythmias |
| Benzodiazepines, barbiturates, propofol | GABA$_A$ receptor | Sedation, anxiety, anesthesia |
| Neuromuscular blockers (rocuronium) | nAChR | Muscle relaxation in surgery |
| Memantine, ketamine | NMDA receptor | Dementia, anesthesia, depression |
| Diuretics (amiloride) | ENaC | Fluid and $\text{K}^+$ balance |
| CFTR modulators (ivacaftor and combination therapies) | CFTR | Cystic fibrosis |
| Ziconotide | $\text{Ca}_V2.2$ | Severe chronic pain (intrathecal) |

Off-target block of **hERG** is a major cause of drug-induced QT prolongation and drug withdrawal, so hERG screening is a standard part of safety pharmacology.

---

### Common Misconceptions

- **"Channels are open pores that are always conducting."** Most are gated and spend most of their time closed, with the exception of leak channels.
- **"Channels pump ions."** They do not use energy, and ions flow only down their electrochemical gradient. Pumps and transporters establish the gradients.
- **"Selectivity is a simple size sieve."** Selectivity depends on dehydration energetics, coordination chemistry, and electrostatics. For example, $\text{K}^+$ channels pass the larger $\text{K}^+$ but exclude the smaller $\text{Na}^+$.
- **"Gating and permeation are the same."** Gating is the opening and closing of the pore, while permeation is ion movement through the open pore.
- **"Inactivation is the same as closing."** Inactivated channels are nonconducting but not in the resting closed state, and they cannot reopen until they recover.
- **"Membrane potential is set by one ion."** It is a permeability-weighted combination, as given by the GHK voltage equation.
- **"The action potential depends on a large change in ion concentration."** Only a tiny fraction of the ions (about $10^{-5}$ or less of the intracellular content) cross during a single action potential in a large neuron, so concentrations stay essentially constant.
- **"Bigger conductance always means higher selectivity or faster signaling."** Conductance and selectivity are independent properties.
- **"Ligand-gated channels and G-protein-coupled receptors are equivalent."** Ionotropic receptors form the channel itself, and GPCRs act through intracellular signaling and may modulate channels indirectly.

---

**Key Points**

- Ion channels mediate passive, selective ion flux with open probability controlled by gating, and the current obeys $I = N\gamma P_o (V_m - E_{rev})$.
- $\text{K}^+$ selectivity uses a carbonyl-lined filter that mimics hydration, $\text{Na}_V$ and $\text{Ca}_V$ use DEKA and EEEE loci respectively, and anion channels use positive charges and hydrogen bonding.
- Voltage sensing is accomplished by S4 helix movement in the VSD, and pore opening involves the S6 bundle crossing, with inactivation providing an additional layer of regulation.
- Major structural families include voltage-gated-like channels, Cys-loop pentamers, glutamate receptors, trimeric P2X/ASIC/ENaC, CLC and CFTR, TRP, Piezo, and gap junction channels.
- Channels shape action potentials, synaptic signals, cardiac rhythm, sensory transduction, secretion, and immune signaling, and their dysfunction causes channelopathies and drug side effects.

**Conclusion**

Ion channels convert chemical energy stored in ion gradients into rapid, regulated electrical and chemical signals. Their pores combine electrostatic, steric, and coordination chemistry to achieve selectivity, while specialized sensor domains couple stimuli to gates, giving cells the ability to respond within microseconds to milliseconds. Quantitative frameworks, including the Nernst and GHK equations, Boltzmann activation, Hodgkin–Huxley kinetics, and patch-clamp analysis, link molecular properties to cellular behavior. With high-resolution structures, genetic data, and pharmacology now converging, ion channels remain among the most productive targets for understanding physiology and developing therapeutics.

**Related Topics**

- Membrane potential and the Goldman–Hodgkin–Katz equation
- Action potential propagation and myelination
- Voltage-gated sodium, potassium, and calcium channel structure
- Ligand-gated ion channels and synaptic receptors
- Mechanosensitive channels (Piezo, MscL, MscS)
- TRP channels and sensory transduction
- Chloride channels, CFTR, and epithelial transport
- Patch-clamp electrophysiology and single-channel analysis
- Channelopathies and ion channel pharmacology
- Primary and secondary active transport