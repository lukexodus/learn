## Excitation Contraction Coupling


### Overview

Excitation–contraction coupling (ECC) is the sequence of events that converts an electrical signal at the muscle cell membrane (an action potential) into mechanical force generation by the contractile proteins. In skeletal muscle, a motor neuron action potential triggers acetylcholine release at the neuromuscular junction. The resulting sarcolemmal depolarization spreads into the fiber along transverse tubules (T-tubules). There, a voltage-sensing channel mechanically signals a calcium release channel in the sarcoplasmic reticulum (SR). The released Ca²⁺ binds troponin C, which activates the thin filament and permits cross-bridge cycling. Relaxation follows when Ca²⁺ is pumped back into the SR.

Refresher on the sarcomere: the sarcomere is the repeating contractile unit of striated muscle, in which thick filaments (myosin II) and thin filaments (actin with tropomyosin and troponin) interdigitate and slide past one another during contraction.

**Key Points**

- Skeletal muscle ECC is **mechanically coupled**: the voltage sensor Cav1.1 (dihydropyridine receptor, DHPR) physically gates the ryanodine receptor RyR1, and the process does not require extracellular Ca²⁺ influx.
- Cardiac muscle ECC is **calcium-induced calcium release (CICR)**: Ca²⁺ entering through Cav1.2 triggers RyR2.
- The **triad** (one T-tubule flanked by two SR terminal cisternae) is the structural site of coupling in skeletal muscle.
- Ca²⁺ binds **troponin C**, shifting tropomyosin and exposing myosin-binding sites on actin.
- Relaxation depends on **SERCA** pumping Ca²⁺ into the SR, where it is buffered by **calsequestrin**.
- ATP is required at multiple points: Na⁺/K⁺-ATPase function, cross-bridge detachment, and SERCA pumping.
- Defects in ECC proteins underlie channelopathies and myopathies such as malignant hyperthermia, central core disease, and periodic paralysis.
- Numerical values here are typical ranges and vary with species, fiber type, temperature, and method.

### Overall Pathway

```mermaid
flowchart TD
    A["Motor neuron action potential"] --> B["ACh release at neuromuscular junction"]
    B --> C["Nicotinic ACh receptor opens: Na+ influx, end-plate potential"]
    C --> D["Voltage-gated Na+ channels (Nav1.4) fire sarcolemmal action potential"]
    D --> E["Action potential propagates into T-tubules"]
    E --> F["Cav1.1 (DHPR) voltage sensor conformational change"]
    F --> G["Mechanical coupling opens RyR1 on SR terminal cisterna"]
    G --> H["Ca2+ released into sarcoplasm (~100 nM to ~1-10 uM)"]
    H --> I["Ca2+ binds troponin C"]
    I --> J["Tropomyosin shifts, myosin-binding sites exposed"]
    J --> K["Cross-bridge cycling and force generation"]
    K --> L["Action potentials cease: RyR1 closes"]
    L --> M["SERCA1 pumps Ca2+ into SR; calsequestrin buffers"]
    M --> N["Ca2+ dissociates from troponin C: relaxation"]
```

### Stage 1: Neuromuscular Transmission

The neuromuscular junction (NMJ) translates a nerve impulse into a muscle fiber depolarization with a high safety factor, meaning the end-plate potential normally exceeds the threshold by a wide margin.

| Step | Event | Key Molecules |
| --- | --- | --- |
| 1 | Action potential arrives at the motor nerve terminal | Presynaptic voltage-gated Na⁺ and K⁺ channels |
| 2 | Depolarization opens presynaptic Ca²⁺ channels | Cav2.1 (P/Q-type) |
| 3 | Ca²⁺ triggers vesicle fusion and ACh release (quantal release) | SNARE proteins (syntaxin, SNAP-25, synaptobrevin), synaptotagmin |
| 4 | ACh diffuses across the ~50 nm synaptic cleft | Acetylcholine |
| 5 | ACh binds postsynaptic nicotinic receptors, opening a cation channel | Adult receptor: α₁₂β₁δε |
| 6 | Na⁺ influx (and K⁺ efflux) produces the end-plate potential (EPP), typically depolarizing the membrane well above threshold | Junctional folds enrich Nav1.4 |
| 7 | ACh is degraded in the cleft | Acetylcholinesterase (AChE) |

**Quantal release:** each vesicle releases roughly several thousand ACh molecules, producing a miniature end-plate potential (MEPP) of about 0.4–1 mV in mammals. A nerve impulse releases tens to hundreds of quanta at once, summing to an EPP of tens of mV.

**Clinical links:** myasthenia gravis (autoantibodies against nicotinic receptors), Lambert–Eaton myasthenic syndrome (autoantibodies against presynaptic Ca²⁺ channels), botulinum toxin (cleaves SNARE proteins), and neuromuscular blocking drugs (competitive antagonists such as rocuronium or depolarizing agents such as succinylcholine).

### Stage 2: Sarcolemmal Action Potential and T-Tubule Propagation

The EPP depolarizes the adjacent sarcolemma above threshold (~−55 mV from a resting potential of ~−85 to −90 mV in mammalian fibers) and opens voltage-gated Na⁺ channels (Nav1.4). The action potential then propagates in both directions along the fiber and into the T-tubule network.

| Phase | Ion Movement | Channel |
| --- | --- | --- |
| Resting potential | High K⁺ conductance, high Cl⁻ conductance | Kir (inward rectifier), ClC-1 |
| Depolarization | Na⁺ influx | Nav1.4 |
| Repolarization | K⁺ efflux, Na⁺ channel inactivation | Delayed rectifier K⁺ channels |
| Stabilization | Cl⁻ conductance dampens excitability | ClC-1 |

**Chloride conductance:** at rest, ClC-1 accounts for a large fraction of sarcolemmal membrane conductance (commonly cited around 70–80% in mammalian muscle). It stabilizes the membrane. Loss of ClC-1 function causes myotonia congenita (delayed relaxation from repetitive firing).

**T-tubule features:**

- Invaginations of the sarcolemma that carry the action potential deep into the fiber, so that all myofibrils activate nearly simultaneously.
- Located at the A–I junction in mammalian skeletal muscle (two per sarcomere) and at the Z-disc in amphibian skeletal muscle.
- Lumen is continuous with the extracellular space, enriched in Na⁺ and Ca²⁺, and the membrane contains Nav1.4, Cav1.1, and the Na⁺/K⁺-ATPase.
- Repetitive firing can cause K⁺ accumulation in the T-tubule lumen, which depolarizes the membrane and contributes to fatigue and some channelopathies.

### Stage 3: The Triad and Voltage-Sensing Coupling

#### Structure of the Triad

A triad consists of one T-tubule flanked by two terminal cisternae of the SR. The junctional gap between the T-tubule and the SR membranes is about 12–15 nm, bridged by the cytoplasmic domains of RyR1 (called "foot" structures in electron micrographs).

```mermaid
flowchart LR
    subgraph TT["T-tubule membrane"]
        DHPR["Cav1.1 (DHPR) tetrads: voltage sensor"]
        STAC["STAC3 adaptor"]
    end
    subgraph SR["SR terminal cisternae"]
        RYR["RyR1 (foot structures)"]
        CASQ["Calsequestrin (Ca2+ store)"]
        TRI["Triadin and junctin"]
    end
    DHPR -- "conformational coupling" --> RYR
    STAC -. "supports coupling" .-> DHPR
    TRI --- RYR
    CASQ --- TRI
    JPH["Junctophilin-1 tethers membranes"] --- DHPR
    JPH --- RYR
```

#### Components of the Skeletal Muscle Triad

| Component | Location | Function |
| --- | --- | --- |
| Cav1.1 (α₁S subunit of DHPR) | T-tubule membrane | Voltage sensor; L-type Ca²⁺ channel that conducts little current in skeletal muscle and is mainly a voltage sensor |
| α₂δ-1, β1a, γ1 | DHPR auxiliary subunits | Trafficking and modulation of Cav1.1 |
| RyR1 | SR terminal cisternae | Ca²⁺ release channel (homotetramer, >2 MDa); receives the mechanical signal |
| STAC3 | T-tubule/triad | Adaptor needed for efficient ECC; mutations cause a congenital myopathy |
| Junctophilin-1 (JPH1) | Triad junction | Tethers T-tubule and SR membranes |
| Triadin, junctin | SR membrane | Link RyR1 to calsequestrin and modulate release |
| Calsequestrin-1 (CASQ1) | SR lumen | High-capacity, low-affinity Ca²⁺ buffer (stores Ca²⁺ at high concentration) |
| Mitsugumin-29 (MG29), JP45 | Triad | Structural and regulatory roles |
| Bin1 (amphiphysin-2) | T-tubule | Tubule formation; mutations linked to centronuclear myopathy |

#### Mechanism of Mechanical (Conformational) Coupling

1. Depolarization moves positively charged transmembrane segments (S4) in the voltage-sensing domains of Cav1.1.
2. The resulting conformational change is transmitted through the cytoplasmic II–III loop of Cav1.1 (and the STAC3 adaptor) to RyR1.
3. RyR1 opens, and Ca²⁺ flows down its large concentration gradient from the SR lumen to the cytoplasm.
4. The structural link is **bidirectional**. RyR1 also enhances Cav1.1 current amplitude ("retrograde coupling").

**Evidence for mechanical coupling:** skeletal muscle fibers continue to twitch in Ca²⁺-free extracellular solution, and ECC proceeds even when the Cav1.1 pore is blocked or its Ca²⁺ conductance is abolished. The cardiac isoform, by contrast, fails to contract without extracellular Ca²⁺.

**Charge movement:** Cav1.1 gating charge displacement ("intramembrane charge movement") is measurable and parallels the voltage dependence of Ca²⁺ release. The relevant component is called Q_γ (the hump component), which closely tracks release activation. [Inference: the precise stoichiometric relationship between individual voltage sensors and RyR1 opening remains incompletely resolved.]

**Tetrad arrangement:** DHPR groups form "tetrads" (four Cav1.1 molecules) positioned over alternate RyR1 tetramers. This means only about every other RyR1 is directly coupled to a DHPR, while the remaining RyR1 channels may be activated by neighboring Ca²⁺ release (a secondary CICR-like amplification). The contribution of that secondary mechanism is debated.

### Stage 4: Ca²⁺ Release from the Sarcoplasmic Reticulum

#### Calcium Budget

| Compartment | Free [Ca²⁺] (approximate) |
| --- | --- |
| Resting cytosol | ~50–100 nM |
| Activated cytosol (peak, twitch or tetanus) | ~1–10 µM (higher in fast fibers) |
| SR lumen (free) | ~0.3–1 mM |
| Extracellular fluid | ~1–2 mM |
| Total SR Ca²⁺ (bound mostly to calsequestrin) | Several mM equivalent, much higher than free |

The SR has an enormous Ca²⁺ storage capacity because calsequestrin binds ~40–80 Ca²⁺ per molecule with low affinity, which keeps free luminal Ca²⁺ in the sub-millimolar range while storing much more in total.

#### Release Dynamics

- Release begins within a few milliseconds of depolarization and has a steep voltage dependence (a sigmoidal activation curve with a half-activation voltage near −20 to −30 mV in many preparations).
- A single action potential releases enough Ca²⁺ to partly saturate troponin C on fast twitch fibers. Release is inactivated rapidly by SR luminal Ca²⁺ depletion, Ca²⁺-dependent feedback, and other mechanisms. [Inference: relative contributions of each inactivation mechanism vary by preparation and are debated.]
- **Ca²⁺ sparks** are localized, quantal release events from a small cluster of RyRs. They are prominent in cardiac muscle and in amphibian skeletal muscle, and are largely suppressed in intact mammalian skeletal fibers, where release is more synchronous.
- **Ca²⁺ buffering in the cytosol:** parvalbumin (a soluble Ca²⁺/Mg²⁺ binding protein abundant in fast fibers) and troponin C, ATP, and SERCA bind Ca²⁺ and shape the transient.

#### Regulation of RyR1

| Modulator | Effect on RyR1 |
| --- | --- |
| Cytosolic Ca²⁺ (low µM) | Activates |
| Cytosolic Ca²⁺ (high, mM range) | Inhibits |
| Mg²⁺ | Inhibits (tonic inhibition at rest) |
| ATP | Activates |
| Calmodulin | Inhibits RyR1 at most Ca²⁺ concentrations |
| Caffeine | Sensitizes to Ca²⁺ (used experimentally) |
| Ryanodine | Locks channels in a sub-conductance open state at low concentrations and blocks at high concentrations |
| Dantrolene | Inhibitor of RyR1; used to treat malignant hyperthermia |
| FKBP12 (calstabin 1) | Stabilizes the closed state |
| Redox and phosphorylation (PKA, CaMKII, S-nitrosylation, oxidation) | Modulate gating |
| Volatile anesthetics, succinylcholine | Triggers of malignant hyperthermia in susceptible individuals |

### Stage 5: Thin Filament Activation

At rest, tropomyosin sits over the myosin-binding sites on actin. When cytosolic Ca²⁺ rises:

1. Ca²⁺ binds the N-terminal regulatory sites of **troponin C** (TnC; two low-affinity regulatory sites in skeletal TnC).
2. A conformational change in TnC exposes a hydrophobic patch that interacts with the switch region of troponin I (TnI), which weakens TnI's inhibitory grip on actin.
3. Troponin T (TnT) transmits the change to tropomyosin, which shifts along the actin groove.
4. Myosin heads bind and strongly bound heads push tropomyosin further to a fully open position, which produces cooperative activation of neighboring regulatory units.

| State | Tropomyosin Position | Myosin Binding |
| --- | --- | --- |
| Blocked | Covers binding sites (low Ca²⁺) | Essentially prevented |
| Closed | Partially shifted (Ca²⁺ bound) | Weak attachment possible |
| Open | Fully shifted (strong myosin binding) | Strong binding, force generation |

**Force–pCa relationship:** steady-state force rises steeply with Ca²⁺ in a sigmoidal relationship that is described by the Hill equation:

$$\frac{F}{F_{max}}=\frac{[Ca^{2+}]^{n}}{[Ca^{2+}]^{n}+K_{50}^{\,n}}$$

Here $K_{50}$ is the Ca²⁺ concentration giving half-maximal force and $n$ is the Hill coefficient, which reflects cooperativity. In skinned skeletal fibers, $n$ is commonly reported as roughly 3–5 and $pCa_{50}$ near 5.5–6.2 (higher in fast fibers than the number reported for slow fibers; slow fibers show greater Ca²⁺ sensitivity). Values depend on temperature, sarcomere length, ionic conditions, and phosphorylation.

**Example: force at a given Ca²⁺ level**

Assume $K_{50}=1\ \mu M$ ($pCa_{50}=6.0$) and $n=4$. At $[Ca^{2+}]=2\ \mu M$:

$$\frac{F}{F_{max}}=\frac{2^{4}}{2^{4}+1^{4}}=\frac{16}{17}\approx 0.94$$

At $[Ca^{2+}]=0.5\ \mu M$:

$$\frac{F}{F_{max}}=\frac{0.5^{4}}{0.5^{4}+1^{4}}=\frac{0.0625}{1.0625}\approx 0.059$$

A four-fold change in $[Ca^{2+}]$ moves force from about 6% to about 94% of maximum, which shows the switch-like behavior.

(svg_diagram) Schematic force–pCa curves for fast and slow fibers. The curves are illustrative and the positions vary with experimental conditions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="100%" role="img" aria-label="Force-pCa relationship schematic">
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="currentColor">Force–pCa Relationship (svg_diagram)</text>
<line x1="80" y1="330" x2="680" y2="330" stroke="currentColor" stroke-width="2" />
<line x1="80" y1="70" x2="80" y2="330" stroke="currentColor" stroke-width="2" />
<line x1="80" y1="330" x2="80" y2="336" stroke="currentColor" stroke-width="2" />
<line x1="200" y1="330" x2="200" y2="336" stroke="currentColor" stroke-width="2" />
<line x1="320" y1="330" x2="320" y2="336" stroke="currentColor" stroke-width="2" />
<line x1="440" y1="330" x2="440" y2="336" stroke="currentColor" stroke-width="2" />
<line x1="560" y1="330" x2="560" y2="336" stroke="currentColor" stroke-width="2" />
<line x1="680" y1="330" x2="680" y2="336" stroke="currentColor" stroke-width="2" />
<text x="80" y="352" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">8.0</text>
<text x="200" y="352" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">7.0</text>
<text x="320" y="352" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">6.5</text>
<text x="440" y="352" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">6.0</text>
<text x="560" y="352" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">5.5</text>
<text x="680" y="352" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">5.0</text>
<text x="72" y="334" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">0</text>
<text x="72" y="204" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">0.5</text>
<text x="72" y="74" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">1.0</text>
<text x="380" y="385" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">pCa (−log10 [Ca2+]); higher Ca2+ to the right</text>
<text x="28" y="200" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor" transform="rotate(-90 28 200)">Relative force (F / Fmax)</text>
<path d="M80,328 C300,326 360,300 400,250 C430,210 450,130 470,100 C500,76 600,72 680,70" fill="none" stroke="#2e86de" stroke-width="3" />
<path d="M80,328 C330,326 410,300 450,250 C480,210 500,130 520,100 C550,76 620,72 680,70" fill="none" stroke="#c0392b" stroke-width="3" />
<line x1="110" y1="54" x2="140" y2="54" stroke="#2e86de" stroke-width="3" />
<text x="148" y="58" font-family="sans-serif" font-size="12" fill="currentColor">Slow fiber (higher Ca2+ sensitivity)</text>
<line x1="400" y1="54" x2="430" y2="54" stroke="#c0392b" stroke-width="3" />
<text x="438" y="58" font-family="sans-serif" font-size="12" fill="currentColor">Fast fiber</text>
</svg>

### Stage 6: Contraction and Cross-Bridge Cycling

Once the thin filament is activated, myosin heads cycle through the ATP-dependent attachment, power stroke, detachment, and re-cocking sequence, which slides thin filaments toward the M-line (sliding filament mechanism). Each cycle hydrolyzes one ATP. Force output depends on the number of attached heads, which depends on both Ca²⁺ activation and filament overlap (the length–tension relationship).

**Twitch versus tetanus:**

- A single action potential produces a brief Ca²⁺ transient and a **twitch**. The twitch is short because Ca²⁺ is rapidly cleared and a portion of the force development phase is limited by series elasticity, so the twitch peak is smaller than maximum force.
- Repeated stimulation before relaxation produces summation. At sufficient frequency, a smooth maximal **tetanus** results, because the Ca²⁺ transient does not return to baseline between pulses.
- The **twitch-to-tetanus ratio** reflects how nearly saturating a single Ca²⁺ transient is and varies with fiber type and temperature.

| Parameter | Fast-twitch (e.g., extraocular, gastrocnemius fast portion) | Slow-twitch (e.g., soleus) |
| --- | --- | --- |
| Twitch contraction time | Short (~10–50 ms) | Long (~80–120 ms) |
| Ca²⁺ release and reuptake speed | Fast; high SERCA1 density, abundant parvalbumin | Slower; SERCA2a, less parvalbumin |
| Fusion frequency (tetanus) | Higher (~50–200 Hz, temperature dependent) | Lower (~10–30 Hz) |

### Stage 7: Relaxation and Ca²⁺ Clearance

Relaxation begins when motor neuron firing stops, the sarcolemma repolarizes, Cav1.1 returns to its resting conformation, and RyR1 closes.

| Mechanism | Role |
| --- | --- |
| **SERCA (SR Ca²⁺-ATPase)** | Dominant pathway: pumps 2 Ca²⁺ per ATP into the SR (SERCA1a in fast fibers, SERCA2a in slow fibers) |
| Parvalbumin | Cytosolic buffer in fast fibers; shuttles Ca²⁺ to SERCA and speeds early relaxation |
| Sarcolemmal Na⁺/Ca²⁺ exchanger (NCX), PMCA | Minor in skeletal muscle (more important in cardiac) |
| Mitochondrial uptake | Contributes under high loads; limited importance for single twitches |
| Sarcolipin, phospholamban | Regulatory peptides that modulate SERCA (sarcolipin uncouples SERCA ATP hydrolysis from Ca²⁺ transport and contributes to muscle-based thermogenesis in rodents and likely other species) |

**SERCA stoichiometry and energetics:** each pump cycle moves 2 Ca²⁺ into the SR and countertransports H⁺, consuming one ATP. Resting SERCA activity can account for a substantial share of muscle ATP turnover in active muscle (commonly cited as on the order of 20–50% under various conditions; estimates vary).

**Example: ATP cost of Ca²⁺ cycling**

Suppose a twitch releases enough Ca²⁺ to raise total cytosolic Ca²⁺ (including buffer-bound) by 300 µM relative to the fiber cytosolic volume. SERCA must return 300 µM, so at 2 Ca²⁺ per ATP the minimum ATP use is:

$$\Delta[ATP]=\frac{300\ \mu M}{2}=150\ \mu M\ \text{per twitch}$$

This is an illustrative calculation. Real values depend on fiber type, buffering, and release magnitude, so it is only an order-of-magnitude estimate. [Inference: the 300 µM value is an assumed number for illustration.]

### Comparison Across Muscle Types

| Feature | Skeletal | Cardiac | Smooth |
| --- | --- | --- | --- |
| Coupling type | Mechanical (DHPR–RyR1) | CICR (Cav1.2 – RyR2) | Pharmacomechanical and electromechanical; Ca²⁺ from SR and extracellular |
| Role of extracellular Ca²⁺ | Not required for a twitch | Essential trigger | Often important (L-type channels) |
| Ca²⁺ sensor | Troponin C | Troponin C | Calmodulin → MLCK → myosin light chain phosphorylation |
| T-tubules | Narrow, at A–I junctions | Wide, at Z-discs | Absent (caveolae) |
| SR | Extensive, with terminal cisternae and triads | Less extensive; dyads | Sparse |
| Action potential duration | ~2–5 ms | ~200–400 ms (plateau) | Variable; often slow waves |
| Typical relaxation pathway | SERCA1a/2a | SERCA2a (with phospholamban), NCX | SERCA, PMCA, NCX |
| Tetanus possible | Yes | No (long refractory period) | Variable, often sustained tone |

### Fatigue and ECC Failure

Muscle fatigue is a decline in force or power with sustained activity. It has several sites that involve ECC.

| Site | Mechanism (generally accepted contributors; relative contribution varies) |
| --- | --- |
| Neuromuscular transmission | Reduced ACh release or end-plate sensitivity (more important in disease than normal exercise) |
| Sarcolemmal and T-tubular excitation | Extracellular K⁺ accumulation, Na⁺/K⁺ pump limits, reduced Na⁺ channel availability |
| SR Ca²⁺ release | Reduced release from metabolic changes (ATP, Mg²⁺, Pi), possible Ca²⁺–phosphate precipitation in the SR, and RyR modification by oxidation |
| Myofibrillar function | Reduced Ca²⁺ sensitivity and cross-bridge force from inorganic phosphate (Pi), H⁺ (smaller effect at physiological temperature than once thought), and ADP |
| Energy supply | Depletion of phosphocreatine and glycogen |

**Low-frequency fatigue** describes a prolonged force loss at low stimulation frequencies that persists for hours and is attributed mainly to impaired SR Ca²⁺ release (reduced coupling), while high-frequency force recovers sooner. [Inference: mechanisms such as altered RyR function and T-tubule disruption are proposed, but the dominant cause may vary by condition.]

### Pharmacology and Experimental Tools

| Agent | Target | Effect |
| --- | --- | --- |
| Tetrodotoxin (TTX) | Nav1.4 | Blocks the sarcolemmal action potential |
| Curare, rocuronium | Nicotinic receptor | Competitive neuromuscular block |
| Succinylcholine | Nicotinic receptor | Depolarizing block |
| Botulinum toxin | SNARE proteins | Blocks ACh release |
| Dihydropyridines (nifedipine), verapamil | Cav1.x | Block L-type Ca²⁺ current, with a limited effect on skeletal ECC at therapeutic doses because the sensor function is mechanical |
| Dantrolene | RyR1 | Reduces Ca²⁺ release; treats malignant hyperthermia |
| Caffeine | RyR | Sensitizes to Ca²⁺, induces release (contracture assay) |
| Ryanodine | RyR | Modulates channel state in a concentration-dependent way |
| Thapsigargin, cyclopiazonic acid (CPA) | SERCA | Inhibit Ca²⁺ reuptake |
| Fluorescent Ca²⁺ indicators (Fura-2, Fluo-4, GCaMP) | Cytosolic Ca²⁺ | Imaging Ca²⁺ transients |
| Skinned fiber preparations | Membrane removed, with defined [Ca²⁺] | Direct measurement of force–pCa relations |

**Example: interpreting an experiment**

A mammalian fiber is stimulated electrically in Ca²⁺-free extracellular solution. It still produces a twitch. This indicates that influx of extracellular Ca²⁺ is not required. Adding nifedipine (an L-type Ca²⁺ channel blocker) leaves the twitch intact. Adding dantrolene decreases twitch force, consistent with RyR1 being the release channel. If this were a cardiac preparation, removing extracellular Ca²⁺ would abolish contraction, which fits CICR.

### Diseases of Excitation–Contraction Coupling

| Condition | Gene / Protein | Pathophysiology |
| --- | --- | --- |
| Malignant hyperthermia susceptibility | RYR1 (most common), CACNA1S, STAC3 | Excessive Ca²⁺ release when exposed to volatile anesthetics or succinylcholine, which causes sustained contraction, hypermetabolism, hyperthermia, and rhabdomyolysis; treated with dantrolene |
| Central core disease | RYR1 (often C-terminal pore mutations) | Leaky or uncoupled RyR1, producing cores devoid of mitochondria in muscle fibers and weakness |
| Multiminicore disease and other RYR1-related myopathies | RYR1 | Reduced RyR1 expression or ECC uncoupling |
| Hypokalemic periodic paralysis | CACNA1S (Cav1.1), SCN4A (Nav1.4) | Gating pore currents or altered channel function lead to episodic depolarization and loss of excitability |
| Hyperkalemic periodic paralysis, paramyotonia congenita | SCN4A | Defective Na⁺ channel inactivation, which causes myotonia or weakness |
| Myotonia congenita | CLCN1 (ClC-1) | Reduced Cl⁻ conductance, which causes repetitive firing and delayed relaxation |
| STAC3 disorder (Native American myopathy) | STAC3 | Impaired DHPR–RyR1 coupling |
| Brody disease | ATP2A1 (SERCA1) | Impaired relaxation (exercise-induced stiffness) |
| Centronuclear myopathy | BIN1, MTM1, DNM2 | T-tubule and membrane trafficking defects |
| Myasthenic syndromes | CHRN, RAPSN, MUSK, others | Impaired neuromuscular transmission |
| Sarcopenia and aging | Multiple | Reduced DHPR–RyR1 coupling ("uncoupling") and loss of fibers and motor units; mechanisms are under investigation |

### Quantitative Summary of Timing

| Event | Approximate Timescale (mammalian fast fiber at physiological temperature; varies) |
| --- | --- |
| Nerve terminal depolarization to ACh release | <1 ms |
| EPP to muscle action potential | ~1–2 ms |
| Action potential propagation along the fiber | ~3–5 m/s |
| Action potential duration | ~2–5 ms |
| Voltage sensing to Ca²⁺ release onset | ~1–2 ms |
| Ca²⁺ transient peak | A few ms after the action potential |
| Force onset and peak of a twitch | Tens of ms (fast) to ~100 ms (slow) |
| Ca²⁺ clearance and relaxation | Tens of ms to hundreds of ms |

**Example: conduction time**

A muscle fiber 10 cm long has an end plate at its center. With a conduction velocity of 4 m/s, the action potential reaches each end after:

$$t=\frac{0.05\ m}{4\ m/s}=12.5\ ms$$

Because the Ca²⁺ transient and the twitch last longer than this, the fiber activates effectively as a unit, although fibers with end plates at one end show more asynchrony.

### Frequency Coding and Gradation of Force

Skeletal muscle force is graded by two principal mechanisms:

1. **Recruitment** of additional motor units, ordered by size (Henneman's size principle: small, slow, fatigue-resistant units are recruited first).
2. **Rate coding** (stimulation frequency): higher firing rates increase Ca²⁺ and summation, up to a tetanic plateau.

Because each motor unit's fibers fire together after a motor neuron spike, ECC underlies the **all-or-none** behavior of a fiber's twitch, whereas whole-muscle force is graded.

### Modulation and Plasticity

- **Potentiation:** repeated activity can increase twitch force through phosphorylation of the myosin regulatory light chain by skeletal myosin light chain kinase (a mechanism that raises Ca²⁺ sensitivity at submaximal Ca²⁺), called post-activation potentiation.
- **Catecholamines:** β-adrenergic stimulation modulates ECC and Ca²⁺ handling in skeletal muscle through PKA-dependent mechanisms (effects are smaller and less well defined than in the heart).
- **Training and disuse:** endurance training increases SERCA and mitochondrial content and shifts fiber type properties. Disuse can reduce DHPR and RyR content and ECC efficiency.
- **Aging:** associated with reduced ECC gain and possible RyR1 oxidative modification. [Inference: the extent to which ECC uncoupling versus fiber loss accounts for age-related weakness varies across studies.]

### Common Misconceptions

- **Skeletal muscle does not need extracellular Ca²⁺ influx** for a twitch, whereas cardiac muscle does.
- **Ca²⁺ does not bind myosin or actin directly to activate contraction** in skeletal muscle. It binds troponin C.
- **The DHPR is not mainly a channel in skeletal muscle.** It functions primarily as a voltage sensor, although it does carry a slow L-type current.
- **Relaxation is active.** It requires ATP for SERCA pumping and for cross-bridge detachment, so muscle relaxation is not merely a passive loss of stimulus.
- **The action potential is not the force signal.** The sarcolemmal action potential lasts a few ms, whereas force depends on the longer Ca²⁺ transient and cross-bridge kinetics.

**Conclusion**

Excitation–contraction coupling links a brief electrical event to mechanical force through a chain of tightly organized steps: neuromuscular transmission, sarcolemmal and T-tubular action potentials, mechanical coupling between Cav1.1 and RyR1 at the triad, SR Ca²⁺ release, troponin-mediated thin-filament activation, cross-bridge cycling, and SERCA-driven relaxation. The speed, gain, and reliability of this pathway depend on the precise architecture of the triad and on Ca²⁺ handling proteins whose isoforms differ between fiber types. Disruption at any step, from the neuromuscular junction to SERCA, produces recognizable diseases and underlies fatigue, aging effects, and several pharmacological therapies.

**Related Topics**

- Neuromuscular junction physiology and motor unit recruitment
- Sarcomere structure and the sliding filament model
- Cross-bridge cycle kinetics and the Hill force–velocity relationship
- Muscle energetics and ATP regeneration
- Cardiac excitation–contraction coupling and calcium-induced calcium release
- Smooth muscle contraction and calmodulin–MLCK signaling
- Muscle fiber types and calcium-handling protein isoforms
- Muscle fatigue mechanisms
- Ion channelopathies and RYR1-related myopathies
- Malignant hyperthermia pharmacology