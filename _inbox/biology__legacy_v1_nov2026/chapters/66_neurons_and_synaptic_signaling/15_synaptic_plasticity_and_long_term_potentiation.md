## Synaptic Plasticity and Long Term Potentiation


### Definition and Scope

**Synaptic plasticity** is the activity-dependent change in the strength or efficacy of synaptic transmission. It is widely regarded as a primary cellular substrate of learning, memory, and experience-dependent development. **Long-term potentiation (LTP)** is a persistent, activity-dependent increase in synaptic strength lasting from tens of minutes to days or longer. **Long-term depression (LTD)** is the corresponding persistent decrease.

**Refresher (excitatory synaptic transmission):** At most excitatory synapses in the mammalian brain, presynaptic release of glutamate activates two postsynaptic ionotropic receptor types. **AMPA receptors (AMPARs)** open rapidly and carry most of the current at resting potential. **NMDA receptors (NMDARs)** are blocked by extracellular Mg²⁺ at negative potentials and conduct only when the membrane is depolarized while glutamate is bound. The postsynaptic response is the excitatory postsynaptic potential (EPSP) or current (EPSC).

LTP was first described by Bliss and Lømo (1973) in the rabbit hippocampus, where a brief high-frequency train to the perforant path produced a long-lasting increase in the response of dentate granule cells. It has since been demonstrated in nearly every excitatory pathway examined.

**Key Points**

- Plasticity operates across timescales from milliseconds (short-term plasticity) to days and beyond (structural and gene-expression-dependent changes).
- LTP and LTD are bidirectional. Together they let synaptic weights be raised and lowered, which keeps a network from saturating.
- The best-characterized form is **NMDAR-dependent LTP** at Schaffer collateral–CA1 synapses. It depends on postsynaptic Ca²⁺ entry and downstream kinases, and it is expressed largely as increased AMPAR number and function.
- Not all plasticity is NMDAR-dependent or postsynaptically expressed. Mossy fiber–CA3 LTP is a classic presynaptic, NMDAR-independent form.
- Plasticity rules include Hebbian, spike-timing-dependent, calcium-based, BCM, neuromodulator-gated, and homeostatic mechanisms. Each addresses a different computational need.

### Classification by Timescale and Mechanism

| Category | Duration | Principal mechanisms | Examples |
| --- | --- | --- | --- |
| Short-term facilitation | ~10–100s of ms | Residual presynaptic Ca²⁺ increases release probability | Paired-pulse facilitation |
| Short-term depression | ~100s of ms to seconds | Depletion of the readily releasable vesicle pool | Repetitive stimulation |
| Augmentation / post-tetanic potentiation | Seconds to minutes | Presynaptic Ca²⁺-dependent processes, mitochondrial Ca²⁺ buffering, PKC | After tetanic trains |
| Early-phase LTP (E-LTP) | ~1–3 h | Kinase phosphorylation, AMPAR trafficking; protein-synthesis independent | CA1 LTP after a single train |
| Late-phase LTP (L-LTP) | Hours to days or longer | Transcription, translation, structural remodeling | CA1 LTP after repeated induction |
| LTD | Tens of minutes to hours or longer | Phosphatases, AMPAR endocytosis, mGluR signaling, endocannabinoids | Low-frequency stimulation LTD |
| Structural plasticity | Minutes to days | Actin remodeling, spine growth, formation and elimination | Spine enlargement during LTP |
| Metaplasticity | Variable | Priming shifts later LTP/LTD thresholds | Sliding-threshold effects |
| Homeostatic plasticity | Hours to days | Scaling of all synapses or intrinsic excitability toward a set point | Synaptic scaling |
| Intrinsic plasticity | Minutes to hours | Changes in ion channel density, e.g., Ih, Kv, Nav | Altered excitability after learning |

### Foundations of Hebbian Plasticity

Hebb's postulate (1949) proposed that when one cell repeatedly takes part in firing another, the efficiency of the first cell in firing the second increases. A simple rate-based formalization is:

$$\Delta w_{ij} = \eta\, x_j\, y_i$$

where $w_{ij}$ is the weight from presynaptic neuron $j$ to postsynaptic neuron $i$, $x_j$ is presynaptic activity, $y_i$ is postsynaptic activity, and $\eta$ is a learning rate.

**Experimentally verified properties of NMDAR-dependent LTP:**

| Property | Meaning | Mechanistic basis |
| --- | --- | --- |
| **Cooperativity** | A threshold number of coactive inputs is needed to induce LTP | Summed depolarization must relieve the Mg²⁺ block of NMDARs |
| **Associativity** | A weak input paired with a strong input can be potentiated | Strong input provides depolarization at the shared dendritic region |
| **Input specificity** | Only the stimulated, active synapses potentiate | Ca²⁺ signals are compartmentalized in individual spines |
| **Persistence** | Lasts from tens of minutes to days or longer | Covalent modification, protein synthesis, structural change |

The pure Hebbian rule is unstable because correlated activity strengthens synapses, which increases correlated activity. Stabilizing mechanisms include LTD, weight normalization, sliding thresholds, and homeostatic scaling, all covered below.

### Experimental Preparations and Induction Protocols

#### Common Preparations

| Preparation | Pathway | Notes |
| --- | --- | --- |
| Acute hippocampal slice | Schaffer collateral (CA3) → CA1 | The standard model for NMDAR-dependent LTP |
| Hippocampal slice | Perforant path → dentate gyrus; mossy fiber → CA3 | Dentate LTP lasts long in vivo; mossy fiber LTP is presynaptic |
| Cortical, amygdala, striatal slices | Various | Used for STDP, fear learning, endocannabinoid LTD |
| Cerebellar slice | Parallel fiber → Purkinje cell | Classic LTD preparation |
| Cultured neurons | Dissociated or organotypic | Allow imaging, chemical LTP, and scaling studies |
| In vivo recordings | Perforant path, others | Test LTP in behaving animals |

#### Induction Protocols

| Protocol | Typical parameters | Result |
| --- | --- | --- |
| High-frequency stimulation (HFS, tetanus) | 100 Hz for 1 s, one or more trains | LTP |
| Theta-burst stimulation (TBS) | Bursts of 4 pulses at 100 Hz, bursts repeated at about 5 Hz | LTP; mimics hippocampal theta rhythm firing |
| Pairing protocol | Presynaptic stimulation at ~1–2 Hz with postsynaptic depolarization (voltage clamp) | LTP, demonstrates associativity |
| Low-frequency stimulation (LFS) | ~1 Hz for 10–15 min (≈900 pulses) | NMDAR-dependent LTD |
| Spike-timing pairings | Presynaptic and postsynaptic spikes separated by a few to tens of ms, repeated ~50–100 times | LTP or LTD depending on order |
| Chemical LTP | Forskolin, glycine, or Mg²⁺-free solutions | Activates the same pathways without electrical stimulation |
| Glutamate uncaging | Two-photon uncaging at single spines paired with postsynaptic depolarization | Single-spine plasticity |

#### Standard CA1 LTP Experiment

1. Prepare acute transverse hippocampal slices (~350–400 µm) and maintain them in oxygenated artificial cerebrospinal fluid (aCSF) at ~30–32 °C.
2. Place a stimulating electrode in stratum radiatum to activate Schaffer collaterals and a recording electrode to measure field EPSPs (fEPSPs) or whole-cell EPSCs.
3. Record a stable baseline for ≥20 min (e.g., one stimulus every 30 s at an intensity giving a fraction of the maximal response).
4. Deliver the induction protocol (e.g., TBS or HFS).
5. Resume baseline stimulation for ≥60 min and normalize the response slope to the baseline mean.
6. Use an independent control pathway to test input specificity.

Typical results are potentiation to well above baseline (often reported as ~150–200% of baseline fEPSP slope), though magnitude varies with preparation, age, and protocol.

#### Measuring Where Plasticity Is Expressed

| Measurement | Interpretation |
| --- | --- |
| Paired-pulse ratio (PPR) | A change suggests altered presynaptic release probability |
| Coefficient of variation (CV) analysis | $\mathrm{CV}^{-2}$ rises with changes in release sites ($n$) or probability ($p$) but not with postsynaptic quantal size |
| Miniature EPSC amplitude and frequency | Amplitude changes suggest postsynaptic receptor changes; frequency suggests presynaptic or synapse-number changes |
| AMPA/NMDA current ratio | Increases when AMPAR content rises |
| Failure rate at minimal stimulation | Fewer failures suggest silent-synapse unsilencing or increased $p$ |
| Imaging of surface receptors and spine size | Direct readouts of trafficking and structural change |

### Molecular Basis of NMDAR-Dependent LTP

#### The NMDA Receptor as a Coincidence Detector

NMDARs are heterotetramers, typically two GluN1 subunits plus two GluN2 (A–D) subunits. They require both glutamate and a co-agonist (glycine or D-serine), are highly permeable to Ca²⁺, and are blocked by Mg²⁺ at hyperpolarized potentials. The voltage dependence of the Mg²⁺ block is commonly described by:

$$B(V) = \frac{1}{1 + \dfrac{[\mathrm{Mg^{2+}}]_o}{3.57\ \mathrm{mM}}\,e^{-0.062\,V}}$$

with $V$ in mV and $[\mathrm{Mg^{2+}}]_o$ in mM. The NMDAR current is then:

$$I_{\mathrm{NMDA}} = g_{\mathrm{NMDA}}\,B(V)\,(V - E_{\mathrm{rev}}), \qquad E_{\mathrm{rev}} \approx 0\ \mathrm{mV}$$

NMDARs therefore conduct significantly only when **presynaptic glutamate release** (agonist bound) and **postsynaptic depolarization** (Mg²⁺ block relieved) coincide. This is the molecular basis of Hebbian associativity and cooperativity. NMDAR kinetics are slow (decays on the order of tens to hundreds of ms, subunit-dependent), which lets Ca²⁺ entry integrate over a window.

#### Induction Signaling

```mermaid
flowchart TD
    A["Presynaptic glutamate release"] --> B["AMPAR activation: EPSP depolarizes spine"]
    B --> C["Coincident postsynaptic depolarization (burst, back-propagating spike, summation) relieves Mg2+ block"]
    C --> D["NMDAR opens: Ca2+ influx into spine"]
    D --> E["Ca2+/calmodulin activates CaMKII with T286 autophosphorylation"]
    D --> F["PKC, Src family kinases, and cAMP/PKA pathways recruited"]
    E --> G["GluA1 S831 phosphorylation raises single-channel conductance"]
    F --> H["GluA1 S845 phosphorylation promotes surface delivery and open probability"]
    E --> I["Exocytosis of AMPAR-containing recycling endosomes and lateral diffusion into PSD"]
    H --> I
    E --> J["Rho GTPases and cofilin remodel actin: spine enlargement"]
    G --> K["Larger AMPAR-mediated synaptic current: E-LTP"]
    I --> K
    J --> K
    K -->|repeated or strong induction| L["cAMP-PKA, ERK, CREB, and mTOR signaling: transcription and local translation"]
    L --> M["Plasticity-related proteins and structural consolidation: L-LTP"]
    K -->|single weak induction| N["E-LTP decays over hours"]
```

**Refresher (CaMKII):** Ca²⁺/calmodulin-dependent protein kinase II is a dodecameric (about 12-subunit) kinase highly enriched at the postsynaptic density. When Ca²⁺/calmodulin binds, subunits autophosphorylate at T286, which keeps the enzyme active after Ca²⁺ has fallen. CaMKII also decodes the frequency of Ca²⁺ pulses and binds directly to the GluN2B subunit of NMDARs.

Key evidence for CaMKII's role includes: pharmacological inhibitors and peptide blockers impair LTP; mice with a T286A mutation show impaired LTP induction; and postsynaptic delivery of constitutively active CaMKII mimics and occludes LTP. A bistable "molecular switch" model proposes that autophosphorylation sustains CaMKII activity and thereby stores information. Whether persistent CaMKII activity is required for long-term *maintenance*, as opposed to induction, is debated.

#### Expression: AMPAR Function and Trafficking

Several mechanisms increase synaptic AMPAR current during LTP:

1. **Increased single-channel conductance:** CaMKII and PKC phosphorylation of GluA1 at S831 raises conductance.
2. **Increased open probability and surface delivery:** PKA phosphorylation of GluA1 at S845 promotes membrane insertion and retention.
3. **Insertion of additional receptors:** AMPAR-containing recycling endosomes undergo exocytosis near the spine. Receptors reach the postsynaptic density by **lateral diffusion** and are captured by scaffold proteins.
4. **Anchoring:** AMPARs bind to auxiliary subunits (TARPs such as stargazin) that interact with PSD-95 and related scaffolds. The number of available "slots" may limit how many receptors a synapse can hold.
5. **Unsilencing of silent synapses:** "Silent" synapses contain NMDARs but few or no AMPARs. LTP can convert them to functional synapses by AMPAR insertion, a process especially prominent in development.

Subunit rules for AMPAR delivery (for example, a requirement for GluA1-containing receptors) vary with age, preparation, and protocol, and some reports describe transient incorporation of Ca²⁺-permeable (GluA2-lacking) AMPARs early in LTP [Inference: reported findings differ across laboratories and preparations].

#### Presynaptic Contributions

- Early quantal-analysis work led to a long-running debate over whether LTP is pre- or postsynaptic. Current understanding is that postsynaptic changes dominate in CA1 under many conditions, while presynaptic changes (increased release probability or release site number) can contribute depending on preparation, age, and induction protocol.
- A **retrograde messenger** may be needed for presynaptic changes. Candidates include nitric oxide, BDNF, and lipid messengers. Their relative importance varies and remains debated.
- **Mossy fiber–CA3 LTP** is a prominent example of **presynaptic, NMDAR-independent** LTP. It depends on presynaptic Ca²⁺ entry, cAMP/PKA signaling, and active zone proteins such as RIM1α and Rab3A, and it increases glutamate release.

#### Structural Plasticity

- Two-photon glutamate uncaging at single spines, paired with postsynaptic depolarization, produces rapid spine-head enlargement that lasts for tens of minutes to hours.
- Spine volume correlates with PSD area and AMPAR content. Enlargement depends on Ca²⁺, CaMKII, Rho-family GTPases (RhoA, Rac1, Cdc42), LIM kinase–cofilin regulation, and Arp2/3-mediated actin polymerization.
- Prolonged or strong stimulation can also promote new spine formation and synapse addition. LTD tends to be accompanied by spine shrinkage and, with prolonged or strong induction, spine loss.

#### Quantal Description of Expression

The mean evoked synaptic response can be described as:

$$\bar{I} = N\,p\,q$$

where $N$ is the number of functional release sites, $p$ the release probability, and $q$ the quantal size (postsynaptic response per vesicle). For binomial release, the inverse squared coefficient of variation is:

$$\mathrm{CV}^{-2} = \frac{\bar{I}^2}{\sigma_I^2} \approx \frac{N\,p}{1-p}$$

so increases in $q$ do not change $\mathrm{CV}^{-2}$, while increases in $N$ or $p$ do. This is used to separate postsynaptic from presynaptic expression.

### Early-Phase and Late-Phase LTP

| Feature | Early-phase LTP (E-LTP) | Late-phase LTP (L-LTP) |
| --- | --- | --- |
| Duration | ~1–3 h | Hours to days or longer |
| Induction | Single or weak train | Repeated trains, spaced stimulation, or strong stimulation |
| Protein synthesis | Not required | Required (blocked by anisomycin, emetine) |
| Transcription | Not required | Required (blocked by actinomycin D) |
| Key signals | Ca²⁺, CaMKII, PKC | cAMP, PKA, MAPK/ERK, CREB, mTOR, BDNF–TrkB |
| Outcome | Covalent modification, receptor trafficking | New proteins, structural consolidation |

**Late-phase mechanisms**

- **Transcription:** cAMP–PKA and ERK signaling lead to phosphorylation of the transcription factor **CREB** and induction of immediate early genes (e.g., *Arc/Arg3.1*, *c-fos*, *Egr1/Zif268*, *Bdnf*).
- **Local translation:** mRNAs present in dendrites can be translated near activated synapses, regulated by mTOR, CPEB, and FMRP.
- **Synaptic tagging and capture** (Frey and Morris, 1997): A weak stimulus sets a local "tag" at the activated synapse but cannot trigger protein synthesis. A strong stimulus delivered to an independent set of synapses on the same neuron produces plasticity-related proteins that diffuse and are captured by the tagged synapses, converting early LTP into late LTP.
- **PKMζ:** This constitutively active atypical PKC isoform was proposed as a maintenance molecule for L-LTP and memory, and the inhibitor ZIP was reported to reverse established LTP. This is contested, because PKMζ-null mice display normal LTP and memory in several studies, and ZIP retains effects in them, so the specificity and role of PKMζ remain controversial.

### Long-Term Depression

LTD is a long-lasting reduction in synaptic strength. Several mechanistically distinct forms exist.

#### The Calcium Control Hypothesis

The direction of plasticity depends on the amplitude and time course of postsynaptic Ca²⁺. In a commonly used formulation:

$$\Delta w \propto \Omega\!\left([\mathrm{Ca^{2+}}]\right)$$

where $\Omega$ is approximately zero at low Ca²⁺, negative (LTD) at moderate Ca²⁺ between a depression threshold $\theta_d$ and a potentiation threshold $\theta_p$, and positive (LTP) above $\theta_p$. This is often explained by differential enzyme sensitivity. The phosphatase **calcineurin (PP2B)** is activated at relatively low Ca²⁺ because of its high calmodulin affinity. **CaMKII** requires larger, faster Ca²⁺ elevations. The absolute thresholds are model parameters and are not fixed numbers.

```mermaid
flowchart TD
    A["Postsynaptic spine Ca2+ elevation"] --> B["Small or brief rise"]
    A --> C["Moderate, prolonged rise"]
    A --> D["Large, rapid rise"]
    B --> E["Below thresholds: no lasting change"]
    C --> F["Calcineurin activated, PP1 engaged via inhibitor-1 dephosphorylation"]
    F --> G["GluA1 S845 dephosphorylation; clathrin- and AP2-dependent AMPAR endocytosis; PICK1 involvement"]
    G --> H["Reduced synaptic AMPAR current: LTD, spine shrinkage"]
    D --> I["CaMKII and PKA/PKC pathways dominate"]
    I --> J["AMPAR phosphorylation and insertion: LTP"]
```

#### Forms of LTD

| Form | Trigger | Mechanism |
| --- | --- | --- |
| NMDAR-dependent LTD (e.g., CA1) | Prolonged low-frequency stimulation (~1 Hz) | Moderate Ca²⁺ → calcineurin/PP1 → AMPAR dephosphorylation and endocytosis |
| mGluR-dependent LTD | Group I mGluR activation (DHPG or paired-pulse low-frequency stimulation) | Gq/PLC signaling; rapid dendritic protein synthesis (including Arc, STEP, MAP1B); AMPAR endocytosis |
| Cerebellar parallel fiber–Purkinje cell LTD | Coactivation of parallel fiber and climbing fiber inputs | mGluR1 and Ca²⁺ signaling, PKC, phosphorylation of GluA2 S880, AMPAR endocytosis |
| Endocannabinoid-dependent LTD (e.g., striatum, cortex) | Postsynaptic Ca²⁺ and Gq signaling producing 2-AG | Retrograde CB1 receptor activation reduces presynaptic release |
| Depotentiation | Low-frequency stimulation after LTP | Reversal of potentiated state |

### Spike-Timing-Dependent Plasticity

**Spike-timing-dependent plasticity (STDP)** makes the sign and magnitude of plasticity depend on the relative timing of presynaptic and postsynaptic spikes. Foundational studies include Magee and Johnston (1997), Markram et al. (1997), and Bi and Poo (1998). The canonical rule is:

- **Pre before post** (postsynaptic spike follows within ~tens of ms): **LTP**.
- **Post before pre**: **LTD**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 410" width="760" height="410" font-family="sans-serif" font-size="13">

<title>Spike-Timing-Dependent Plasticity Window (svg_diagram)</title>

<rect x="0" y="0" width="760" height="410" fill="`#ffffff`" />

<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="`#222222`">Spike-Timing-Dependent Plasticity Window (svg_diagram)</text>

<rect x="80" y="50" width="620" height="290" fill="none" stroke="`#999999`" />

<line x1="235" y1="50" x2="235" y2="340" stroke="`#eeeeee`" />

<line x1="545" y1="50" x2="545" y2="340" stroke="`#eeeeee`" />

<line x1="80" y1="210" x2="700" y2="210" stroke="`#555555`" stroke-dasharray="5 4" />

<line x1="390" y1="50" x2="390" y2="340" stroke="`#555555`" stroke-dasharray="5 4" />

<polyline points="80,215 96,216 111,216 126,217 142,219 158,220 173,221 188,223 204,225 220,228 235,231 250,234 266,238 282,242 297,247 312,253 328,260 344,268 359,277 374,288 390,300" fill="none" stroke="`#d9534f`" stroke-width="3" />

<polyline points="390,60 406,98 421,127 436,148 452,164 468,176 483,184 498,191 514,196 530,199 545,202 560,204 576,206 592,207 607,208 622,208 638,209 654,209 669,209 684,209 700,210" fill="none" stroke="`#2e8b57`" stroke-width="3" />

<line x1="80" y1="340" x2="700" y2="340" stroke="`#555555`" />

<line x1="80" y1="340" x2="80" y2="346" stroke="`#555555`" />

<line x1="235" y1="340" x2="235" y2="346" stroke="`#555555`" />

<line x1="390" y1="340" x2="390" y2="346" stroke="`#555555`" />

<line x1="545" y1="340" x2="545" y2="346" stroke="`#555555`" />

<line x1="700" y1="340" x2="700" y2="346" stroke="`#555555`" />

<text x="80" y="362" text-anchor="middle" fill="`#222222`">-100</text>

<text x="235" y="362" text-anchor="middle" fill="`#222222`">-50</text>

<text x="390" y="362" text-anchor="middle" fill="`#222222`">0</text>

<text x="545" y="362" text-anchor="middle" fill="`#222222`">+50</text>

<text x="700" y="362" text-anchor="middle" fill="`#222222`">+100</text>

<text x="390" y="384" text-anchor="middle" fill="`#222222`">Δt = t_post − t_pre (ms)</text>

<text x="72" y="64" text-anchor="end" fill="`#222222`">+1.0</text>

<text x="72" y="214" text-anchor="end" fill="`#222222`">0</text>

<text x="72" y="304" text-anchor="end" fill="`#222222`">−0.6</text>

<text transform="rotate(-90 30 195)" x="30" y="195" text-anchor="middle" fill="`#222222`">Δw (arbitrary units)</text>

<text x="560" y="100" fill="`#2e8b57`" font-weight="bold">LTP: pre fires before post (Δt &gt; 0)</text>

<text x="100" y="322" fill="`#d9534f`" font-weight="bold">LTD: post fires before pre (Δt &lt; 0)</text>

<text x="390" y="402" text-anchor="middle" font-size="11" fill="`#777777`">Illustrative curve: A₊ = 1, A₋ = 0.6, τ₊ = 17 ms, τ₋ = 34 ms</text>

</svg>

**Pair-based STDP rule**

$$\Delta w(\Delta t) = \begin{cases} A_{+}\,e^{-\Delta t/\tau_{+}}, & \Delta t > 0 \\[4pt] -A_{-}\,e^{\Delta t/\tau_{-}}, & \Delta t < 0 \end{cases}, \qquad \Delta t = t_{\mathrm{post}} - t_{\mathrm{pre}}$$

For uncorrelated pre- and postsynaptic firing, the net drift is negative when $A_{-}\tau_{-} > A_{+}\tau_{+}$, which prevents runaway potentiation. The time constants are on the order of 10–40 ms in many reports, but windows differ across brain regions, cell types, and dendritic locations.

**Online (trace-based) implementation:** Each presynaptic spike increments a trace $x$ that decays with $\tau_{+}$, and each postsynaptic spike increments a trace $y$ that decays with $\tau_{-}$. At a postsynaptic spike, $w \leftarrow w + A_{+}x$. At a presynaptic spike, $w \leftarrow w - A_{-}y$.

**Mechanistic basis:** In the canonical cortical and hippocampal picture, the **back-propagating action potential** arrives at the spine while NMDARs are still bound to glutamate. The coincidence of glutamate and depolarization produces a large, supralinear Ca²⁺ signal that favors LTP. In post-before-pre order, glutamate arrives after the spike has passed, so Ca²⁺ is smaller, favoring LTD (with mGluR and endocannabinoid contributions in some cortical synapses).

**Variations and extensions**

- **Frequency dependence:** At higher pairing frequencies (e.g., ≥ 20–50 Hz), post-before-pre pairings can also produce potentiation in cortex.
- **Triplet and higher-order interactions:** Plasticity depends on more than isolated pairs of spikes.
- **Dendritic location:** Back-propagating spikes attenuate along dendrites, so distal synapses depend more on local dendritic spikes or plateau potentials.
- **Diverse windows:** Some synapses show reversed (anti-Hebbian) or symmetric windows, for example in striatum and in cerebellum-like structures.
- **Behavioral time scale synaptic plasticity (BTSP):** Dendritic plateau potentials in CA1 neurons can induce potentiation with windows spanning seconds [Inference: the relative generality of BTSP across circuits is still being worked out].

### Computational Plasticity Rules

| Rule | Equation | Main idea |
| --- | --- | --- |
| Hebbian | $\Delta w = \eta\,x\,y$ | Correlated activity strengthens synapses; unstable |
| Covariance | $\Delta w = \eta\,(x-\langle x\rangle)(y-\langle y\rangle)$ | Allows both potentiation and depression |
| Oja | $\Delta w = \eta\,y\,(x - y\,w)$ | Hebbian term with weight decay; normalizes $\lVert w\rVert$ |
| BCM | $\dfrac{dw_j}{dt} = \eta\,x_j\,y\,(y-\theta_M)$ | LTD below threshold, LTP above; $\theta_M$ slides with activity |
| STDP | Window function of $\Delta t$ | Causal timing sets the sign of change |
| Calcium-based | $\Delta w \propto \Omega([\mathrm{Ca^{2+}}])$ | Ca²⁺ amplitude decides LTP or LTD |
| Three-factor | $\Delta w = \eta\,M(t)\,e(t)$ | A neuromodulatory signal $M(t)$ gates the effect of an eligibility trace $e(t)$ |

**BCM sliding threshold:** In the Bienenstock–Cooper–Munro theory, the modification threshold tracks the recent average postsynaptic activity:

$$\theta_M = \frac{\langle y^2 \rangle}{y_0}$$

Higher recent activity raises $\theta_M$ and favors LTD, and lower activity lowers $\theta_M$ and favors LTP. This stabilizes learning and produces stimulus selectivity. Experimental support includes work in visual cortex in which prior visual experience shifts the LTP/LTD crossover.

**Refresher (three-factor learning rule):** In a three-factor rule, coincident presynaptic and postsynaptic activity first sets a decaying synaptic **eligibility trace** $e$. A later neuromodulatory signal $M$ (for example, dopamine reporting reward-related events) converts the trace into a lasting weight change: $\Delta w = \eta\,M(t)\,e(t)$. This lets plasticity depend on outcomes that arrive seconds after the activity.

**Example**

```python
import numpy as np

A_PLUS, A_MINUS = 0.010, 0.006      # peak weight change per pairing
TAU_PLUS, TAU_MINUS = 17.0, 34.0    # ms
W0, W_MAX = 0.5, 1.0

def run_pairing(delta_t_ms, n_pairs=60, period_ms=1000.0, dt=0.1):
    """Trace-based STDP; delta_t = t_post - t_pre (ms), pairs repeated at 1 Hz."""
    n = int((n_pairs * period_ms + 500.0) / dt)
    pre = np.zeros(n, dtype=bool)
    post = np.zeros(n, dtype=bool)
    for k in range(n_pairs):
        t_pre = 100.0 + k * period_ms
        pre[int(round(t_pre / dt))] = True
        post[int(round((t_pre + delta_t_ms) / dt))] = True
    w, x, y = W0, 0.0, 0.0
    d_plus, d_minus = np.exp(-dt / TAU_PLUS), np.exp(-dt / TAU_MINUS)
    for i in range(n):
        x *= d_plus
        y *= d_minus
        if pre[i]:
            w -= A_MINUS * y       # post-before-pre: depression
            x += 1.0
        if post[i]:
            w += A_PLUS * x        # pre-before-post: potentiation
            y += 1.0
        w = min(max(w, 0.0), W_MAX)
    return w - W0

def analytic(delta_t_ms, n_pairs=60):
    if delta_t_ms > 0:
        return n_pairs * A_PLUS * np.exp(-delta_t_ms / TAU_PLUS)
    return -n_pairs * A_MINUS * np.exp(delta_t_ms / TAU_MINUS)

print(f"{'dt (ms)':>8} {'simulated':>10} {'analytic':>9}")
for d in (-50, -20, -10, 10, 20, 50):
    print(f"{d:8d} {run_pairing(d):10.3f} {analytic(d):9.3f}")
```

**Output**

```text
 dt (ms)  simulated  analytic
     -50     -0.083    -0.083
     -20     -0.200    -0.200
     -10     -0.268    -0.268
      10      0.333     0.333
      20      0.185     0.185
      50      0.032     0.032
```

The simulated net weight change after 60 pairings at 1 Hz matches the analytic window, because pairs spaced by 1 s do not interact through the traces. Positive $\Delta t$ yields potentiation and negative $\Delta t$ yields depression.

**Example**

```python
import numpy as np

rng = np.random.default_rng(1)
patterns = np.array([[1.0, 0.3],      # pattern A: mostly input 1
                     [0.3, 1.0]])     # pattern B: mostly input 2
w = np.array([0.5, 0.5]) + rng.normal(0, 0.02, 2)
theta, eta, tau_theta = 0.3, 0.01, 30.0   # modification threshold, rate, averaging window (updates)

hist = []
for step in range(20000):
    x = patterns[rng.integers(2)]
    y = float(w @ x)
    w += eta * x * y * (y - theta)         # BCM: LTP if y > theta, LTD if y < theta
    w = np.clip(w, 0.0, None)
    theta += (y**2 - theta) / tau_theta    # sliding threshold tracks <y^2>
    if step % 4000 == 0 or step == 19999:
        hist.append((step, w.copy(), float(w @ patterns[0]), float(w @ patterns[1]), theta))

print(f"{'step':>6} {'w1':>6} {'w2':>6} {'y(A)':>6} {'y(B)':>6} {'theta':>6}")
for s, ww, ya, yb, th in hist:
    print(f"{s:6d} {ww[0]:6.2f} {ww[1]:6.2f} {ya:6.2f} {yb:6.2f} {th:6.2f}")
```

**Output**

```text
  step     w1     w2   y(A)   y(B)  theta
     0   0.51   0.52   0.66   0.67   0.30
  4000   0.00   1.76   0.53   1.76   1.29
  8000   0.01   1.72   0.52   1.72   1.68
 12000   0.00   1.74   0.51   1.74   1.60
 16000   0.00   1.71   0.51   1.71   1.93
 19999   0.00   1.85   0.55   1.85   1.62
```

The BCM neuron becomes **selective**. Weight $w_2$ grows and $w_1$ is driven to zero, so the neuron responds strongly to pattern B and weakly to pattern A. The sliding threshold $\theta_M$ rises to track the larger postsynaptic activity and keeps the weights from growing without bound. Exact values fluctuate with the random seed and parameters because $\theta_M$ is estimated from a short, noisy window.

### Metaplasticity and Homeostatic Plasticity

#### Metaplasticity

Metaplasticity is plasticity of plasticity: prior synaptic or cellular activity changes the ability to induce later LTP or LTD. Examples include priming stimulation that raises the threshold for LTP, shifts in NMDAR subunit composition after altered sensory experience, and changes in kinase and phosphatase balance.

#### Homeostatic Synaptic Scaling

Homeostatic mechanisms keep neuronal firing near a set point without erasing relative differences between synapses. In cultured cortical neurons, chronic activity blockade (e.g., with tetrodotoxin) scales up the amplitudes of miniature EPSCs, and chronic increases in activity scale them down. The scaling is approximately **multiplicative**:

$$w_i \;\rightarrow\; \alpha\,w_i$$

which preserves the ratios between synaptic weights. A simple dynamical form is:

$$\frac{dw_i}{dt} = \gamma\,w_i\,\left(r_{\mathrm{target}} - r\right)$$

where $r$ is the neuron's average firing rate and $r_{\mathrm{target}}$ its set point. Proposed mediators include changes in AMPAR (GluA2-containing) accumulation, glial TNF-α, retinoic acid, Arc, and Homer1a signaling. Homeostatic forms also occur presynaptically (for example, presynaptic homeostatic potentiation at the *Drosophila* NMJ) and in intrinsic excitability.

#### Heterosynaptic and Inhibitory Plasticity

- **Heterosynaptic plasticity:** Activity at some synapses changes the strength of neighboring, inactive ones. This can compensate for potentiation at the active synapse.
- **Inhibitory plasticity:** GABAergic synapses also show LTP and LTD, which can balance excitation. Modeling studies show that a Hebbian-type rule at inhibitory synapses can maintain excitation–inhibition balance [Inference: the extent to which specific inhibitory rules operate in vivo is still being tested].

### Short-Term Plasticity

Short-term plasticity (STP) changes synaptic strength over milliseconds to seconds through presynaptic processes. The **Tsodyks–Markram model** describes it with two variables: $x$, the fraction of available resources, and $u$, the utilization (release probability):

$$\frac{dx}{dt} = \frac{1-x}{\tau_D} - u\,x\,\delta(t-t_{\mathrm{sp}})$$



$$\frac{du}{dt} = \frac{U-u}{\tau_F} + U\,(1-u)\,\delta(t-t_{\mathrm{sp}})$$

The postsynaptic response is proportional to $u\,x$ at each spike time $t_{\mathrm{sp}}$. Here $\tau_D$ is the recovery time from depression, $\tau_F$ the facilitation time constant, and $U$ the baseline release probability. Synapses with high $U$ tend to show depression, and those with low $U$ tend to show facilitation. STP lets synapses act as dynamic filters of presynaptic spike trains, whereas LTP and LTD change the baseline.

### Neuromodulation of Plasticity

**Refresher (neuromodulators):** Neuromodulators such as dopamine, norepinephrine, serotonin, and acetylcholine act mainly through G protein-coupled receptors and second messengers (cAMP, IP3, Ca²⁺) to change neuronal excitability and synaptic properties over seconds to hours.

| Modulator | Representative effect on plasticity |
| --- | --- |
| Dopamine | D1/D5 receptor–cAMP–PKA signaling facilitates L-LTP in hippocampus; gates corticostriatal LTP/LTD with timing-dependent rules |
| Norepinephrine | β-adrenergic signaling via cAMP/PKA enhances L-LTP and memory consolidation |
| Acetylcholine | Muscarinic activation reduces adaptation and lowers the threshold for LTP in several preparations |
| Serotonin | Region- and receptor-dependent modulation of LTP and LTD |
| BDNF | TrkB signaling supports L-LTP and structural plasticity |

Neuromodulators let behaviorally relevant events (reward, novelty, arousal) determine which synaptic changes persist.

### Plasticity and Learning

The **synaptic plasticity and memory hypothesis** (Martin, Grimwood, and Morris, 2000) states that activity-dependent synaptic plasticity is induced during learning and is both necessary and sufficient for storage of the information. Four criteria structure the evidence.

| Criterion | Representative evidence |
| --- | --- |
| **Detectability:** learning should produce a change in synaptic strength | Inhibitory avoidance training induced LTP-like changes in CA1; motor skill learning enhanced synaptic strength and occluded LTP in motor cortex; fear conditioning potentiated thalamo- and cortico-amygdala inputs |
| **Anterograde alteration:** blocking plasticity should impair learning | NMDAR antagonist AP5 infused into hippocampus impaired spatial learning in the Morris water maze; CA1-restricted NMDAR knockout impaired spatial memory |
| **Retrograde alteration:** disrupting plasticity after learning should impair retention | Optogenetic LTD applied to engram synapses impaired a fear memory, and subsequent optogenetic LTP at those synapses restored its expression |
| **Mimicry:** inducing plasticity should produce or alter memory | Artificial manipulation of synaptic strength in defined circuits can alter behavior, but complete "memory implantation" by plasticity alone remains unproven |

Interpretations remain cautious. Drugs and genetic manipulations affect many processes besides plasticity, memory storage probably involves distributed changes including intrinsic excitability and network dynamics, and some spatial learning survives NMDAR blockade under certain training conditions. Current evidence strongly supports a role for synaptic plasticity in learning but does not prove it is the sole memory mechanism.

### Disease Relevance

| Condition | Plasticity-related findings |
| --- | --- |
| Alzheimer's disease | Soluble amyloid-β oligomers impair LTP and facilitate LTD in slices and models; synapse loss correlates closely with cognitive decline |
| Fragile X syndrome | Loss of FMRP is associated with exaggerated mGluR-dependent LTD and excess protein synthesis ("mGluR theory"); clinical translation has been difficult |
| Addiction | Drugs of abuse produce lasting plasticity in the ventral tegmental area and nucleus accumbens, including changes in AMPAR composition after withdrawal |
| Chronic pain | LTP-like central sensitization in spinal dorsal horn and cortical circuits |
| Epilepsy | Aberrant strengthening of excitatory circuits and impaired inhibitory plasticity are implicated |
| Depression and stress | Chronic stress impairs hippocampal LTP and alters spine density in animal models; rapid-acting NMDAR antagonists such as ketamine are proposed to engage synaptic and structural plasticity [Inference: mechanisms are under active investigation] |
| Neurodevelopmental disorders | Mutations in synaptic scaffolds and plasticity genes (e.g., *SHANK3*, *SYNGAP1*) alter plasticity in models |

### Pharmacological and Genetic Tools

| Tool | Target / action | Use |
| --- | --- | --- |
| D-AP5 (APV) | Competitive NMDAR antagonist | Blocks induction of NMDAR-dependent LTP and LTD |
| MK-801, ketamine, memantine | Open-channel (uncompetitive) NMDAR blockers | Use-dependent NMDAR block; clinical relevance |
| CNQX, NBQX | AMPAR antagonists | Isolate NMDAR currents; test expression |
| BAPTA (intracellular) | Ca²⁺ chelator | Tests Ca²⁺ dependence of induction |
| KN-93, AIP, tatCN21 | CaMKII inhibitors | Test CaMKII requirement |
| Calcineurin inhibitors (FK506, cyclosporin A) | Phosphatase blockade | Block LTD; shift thresholds toward LTP |
| Anisomycin, emetine | Protein synthesis inhibitors | Block L-LTP and consolidation |
| Actinomycin D | Transcription inhibitor | Block L-LTP |
| Forskolin, rolipram | Adenylyl cyclase activator, PDE4 inhibitor | Raise cAMP; facilitate L-LTP |
| AMPAR positive allosteric modulators (ampakines) | Slow AMPAR desensitization or deactivation | Enhance synaptic responses and LTP |
| DHPG | Group I mGluR agonist | Chemical mGluR-LTD |
| Latrunculin, jasplakinolide | Actin disruptors/stabilizers | Test structural contributions |
| Transgenic and knock-in mice (e.g., CaMKII T286A, NMDAR subunit conditional knockouts) | Genetic perturbation | Link molecules to LTP and behavior |
| Optogenetics, chemogenetics | Circuit-specific control | Induce or erase plasticity in defined pathways |
| Two-photon imaging and uncaging | Spine-level observation and manipulation | Single-synapse plasticity |
| Super-resolution microscopy, single-particle tracking | Receptor nanoorganization and diffusion | AMPAR trafficking |

### Common Misconceptions

- **"LTP is a single mechanism."** Multiple forms differ in induction (NMDAR-dependent, NMDAR-independent), locus (pre- or postsynaptic), and duration.
- **"LTP is memory."** LTP is a cellular model that provides evidence about memory mechanisms. Behavioral memory involves networks, multiple plasticity types, and consolidation processes.
- **"High-frequency stimulation is required."** Patterned stimulation, spike pairing, and dendritic plateau potentials can all induce potentiation.
- **"LTD is just the reverse of LTP."** LTD uses partly distinct signaling (phosphatases, mGluR, endocannabinoids) and can be induced through separate pathways.
- **"More Ca²⁺ always means more potentiation."** Moderate, prolonged Ca²⁺ can favor depression, so the amplitude and time course matter.
- **"Hebbian learning alone is sufficient."** Pure Hebbian rules are unstable and need competition, normalization, or homeostatic scaling.
- **"PKMζ is the established memory maintenance molecule."** This claim is contested because of knockout studies and inhibitor-specificity concerns.

### Summary

**Conclusion**

Synaptic plasticity lets neural circuits adjust their connectivity in response to activity. NMDAR-dependent LTP at hippocampal CA1 synapses is the best-understood case. Coincident glutamate release and postsynaptic depolarization relieve the Mg²⁺ block of NMDARs, and the resulting spine Ca²⁺ signal activates CaMKII and other kinases. These increase AMPAR conductance and number at the synapse and drive spine enlargement. Repeated or strong induction recruits cAMP–PKA–CREB signaling, local translation, and structural consolidation to produce late-phase LTP. LTD uses partly distinct pathways, with Ca²⁺ amplitude and timing determining the direction of change. Rules such as STDP, BCM, calcium-based, three-factor, and homeostatic scaling describe how synaptic changes are computed and stabilized. Together these mechanisms contribute to learning and memory and are altered in many neurological and psychiatric conditions, although the full chain from synaptic change to behavior is still being worked out.

**Related Topics**

- NMDA receptor structure, subunit composition, and gating
- AMPA receptor trafficking, auxiliary subunits, and PSD organization
- CaMKII signaling and Ca²⁺ decoding in dendritic spines
- Long-term depression and mGluR signaling
- Spike-timing-dependent plasticity and dendritic integration
- Behavioral time scale synaptic plasticity and place cell formation
- BCM theory, Oja's rule, and computational models of learning
- Homeostatic plasticity and synaptic scaling
- Structural plasticity, spine dynamics, and engram cells
- Synaptic tagging, protein synthesis, and memory consolidation
- Neuromodulation of plasticity and three-factor learning rules
- Synaptic dysfunction in Alzheimer's disease, Fragile X syndrome, and addiction