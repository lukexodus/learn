## Cross Bridge Cycle


### Overview

The cross-bridge cycle is the repeating sequence of biochemical and mechanical events by which myosin heads in the thick filament attach to actin in the thin filament, generate force and displacement, detach, and re-prime using the chemical energy of ATP hydrolysis. It is the molecular engine of the sliding filament mechanism in striated muscle.

Refresher on the sliding filament model: in a sarcomere (the Z-disc to Z-disc contractile unit), thin filaments (actin, tropomyosin, troponin) slide past thick filaments (myosin II) without changing length, which shortens the sarcomere or generates force when shortening is prevented.

Refresher on thin-filament regulation: at low cytosolic Ca²⁺, tropomyosin blocks myosin-binding sites on actin. When Ca²⁺ binds troponin C, tropomyosin shifts and exposes the sites, which permits cross-bridge attachment.

**Key Points**

- One ATP is hydrolyzed per cross-bridge cycle, and each cycle moves a thin filament by a few nanometers (typically cited ~5–10 nm per head).
- ATP binding, not hydrolysis, causes detachment from actin. Hydrolysis re-primes (cocks) the head. Release of inorganic phosphate (Pi) is tightly linked to the power stroke. ADP release is the final step of the stroke.
- Heads cycle asynchronously, so at any instant only a fraction of heads is strongly bound, and force remains smooth.
- The duty ratio (fraction of the cycle spent strongly bound) distinguishes fast, low-duty-ratio muscle myosins from slower, higher-duty-ratio ones.
- Strain dependence of ADP release and detachment gives the cycle its force–velocity behavior, economy under load, and energy efficiency.
- The classic Lymn–Taylor scheme, refined by structural, single-molecule, and X-ray diffraction work, remains the framework. The exact order of Pi release versus the main swing is still investigated.
- Numerical values quoted are typical ranges. They vary with species, myosin isoform, temperature, ionic conditions, and measurement method.

### Molecular Players

| Component | Role in the Cycle |
| --- | --- |
| Myosin II heavy chain, motor domain (S1) | Contains the actin-binding cleft and the nucleotide-binding (ATPase) pocket |
| Converter domain and lever arm (neck) | Amplifies small nucleotide-dependent changes in the motor domain into a swing of several nanometers |
| Essential light chain (ELC) and regulatory light chain (RLC) | Stabilize the lever arm; RLC phosphorylation modulates activation and Ca²⁺ sensitivity |
| S2 and light meromyosin (LMM) | Tail segments; LMM forms the thick filament backbone, S2 acts as a flexible link |
| F-actin | Track for myosin; polar, with the barbed (+) end at the Z-disc |
| Tropomyosin and troponin (TnC, TnI, TnT) | Ca²⁺-dependent steric regulation of myosin binding |
| Myosin-binding protein C (MyBP-C) | Modulates cross-bridge kinetics and head availability |
| ATP, ADP, Pi, Mg²⁺ | Substrates and products; Mg²⁺ is bound with the nucleotide in the active site |

### Structural Features of the Myosin Motor

- **Nucleotide pocket:** formed by the P-loop, switch I, and switch II elements. Switch II closure around the γ-phosphate is coupled to hydrolysis and to the recovery stroke.
- **Actin-binding cleft:** a cleft between the upper and lower 50 kDa subdomains. Cleft closure strengthens actin binding and opens the nucleotide pocket for product release.
- **Relay helix and converter:** transmit pocket changes to the lever arm.
- **Lever arm:** an α-helical neck of roughly 8.5–9 nm in skeletal myosin II. A rotation of the lever arm by a given angle gives a displacement proportional to its length. This is the "swinging lever arm" model.

**Example: lever arm geometry**

For a lever arm of effective length $L$ rotating through angle $\theta$, the tip displacement is approximately:

$$d \approx L\,\theta$$

With $L \approx 8.5$ nm and a rotation of about 60° (≈1.05 rad):

$$d \approx 8.5\ nm \times 1.05 \approx 8.9\ nm$$

This agrees with the upper range of single-molecule step sizes. The actual working stroke depends on isoform, actin attachment geometry, and compliance, so this is a geometric estimate only.

### The Cycle: Step-by-Step

```mermaid
flowchart TD
    A["1. Rigor state A.M: nucleotide-free, strongly bound"] --> B["2. ATP binds: A.M.ATP"]
    B --> C["3. Detachment: M.ATP (low actin affinity)"]
    C --> D["4. Hydrolysis and recovery stroke: M.ADP.Pi (cocked head)"]
    D --> E["5. Weak attachment: A.M.ADP.Pi (Ca2+-dependent site access)"]
    E --> F["6. Pi release and transition to strong binding"]
    F --> G["7. Power stroke: A.M.ADP (force and displacement)"]
    G --> H["8. ADP release: A.M (strain-sensitive)"]
    H --> A
```

| Step | Reaction | Actin Affinity | Mechanical Event |
| --- | --- | --- | --- |
| 1. Rigor | A·M (no nucleotide) | Very high | End of the stroke; heads strongly bound at ~45°–50° relative to the filament axis in classic descriptions |
| 2. ATP binding | A·M + ATP → A·M·ATP | Rapidly decreasing | Nucleotide pocket opens to ATP; cleft opens |
| 3. Detachment | A·M·ATP → A + M·ATP | Low | Head releases actin; strain is relieved |
| 4. Hydrolysis and recovery stroke | M·ATP → M·ADP·Pi | Low | Lever arm rotates to the primed (pre-power-stroke) position; energy stored as strain in the head |
| 5. Weak attachment | M·ADP·Pi + A → A·M·ADP·Pi | Weak, increasing | Head binds actin if tropomyosin has exposed sites |
| 6. Pi release | A·M·ADP·Pi → A·M·ADP + Pi | High | Isomerization to strong binding; coupled to the force-generating transition |
| 7. Power stroke | A·M·ADP (pre) → A·M·ADP (post) | High | Lever arm swing; force and displacement produced |
| 8. ADP release | A·M·ADP → A·M + ADP | High | Final small additional displacement (~1–2 nm in some myosins); return to rigor |

The relative timing of Pi release and the main lever arm swing is debated, and the sequence of structural sub-steps can differ across myosin isoforms and preparations. [Inference: the representation above is the commonly used consensus scheme rather than a unique resolved sequence.]

#### Step Details

**Step 1 – Rigor state:** with no nucleotide, the head is locked to actin in a strongly bound, low-energy configuration. This is the state of postmortem rigor mortis, where ATP depletion prevents detachment.

**Steps 2–3 – ATP binding and detachment:** ATP binds the active site with a high second-order rate constant (on the order of $10^{6}\ M^{-1}s^{-1}$ in solution; values vary). Binding is followed by a rapid decrease in actin affinity, by about three orders of magnitude, so the head dissociates. In vivo, ATP concentration is ~5–8 mM, so ATP binding is not rate-limiting for unloaded shortening.

**Step 4 – Hydrolysis and recovery stroke:** the closed-pocket conformation allows ATP cleavage to ADP and Pi (both remain bound). The hydrolysis step is near equilibrium. The recovery stroke rotates the converter and lever arm back to the pre-power-stroke position, storing the free energy of ATP hydrolysis in the head's conformation.

**Step 5 – Weak attachment:** the primed head binds actin in a weakly bound, rapidly exchanging state. If tropomyosin is in the blocked state at low Ca²⁺, attachment is infrequent. Ca²⁺ binding to troponin C, and cooperative effects of already-bound heads, expose more sites.

**Steps 6–7 – Pi release and power stroke:** actin binding accelerates product release by several orders of magnitude relative to myosin alone. Pi release is coupled to a transition from weak to strong binding and to lever arm movement. The strongly bound head produces force against the thin filament, and if the load permits, slides it toward the M-line.

**Step 8 – ADP release:** ADP release is the strain-sensitive step. Positive strain (resisting load) slows ADP release and detachment, which prolongs the strongly bound time and reduces ATP consumption per unit time under load.

### Energetics

#### Free Energy of ATP Hydrolysis

Under cellular conditions, the free energy released is:

$$\Delta G = \Delta G^{0\prime} + RT\ln\frac{[ADP][P_i]}{[ATP]}$$

Typical values in resting muscle are about −50 to −60 kJ/mol, or roughly 83–100 pN·nm per ATP molecule (1 kJ/mol ≈ 1.66 pN·nm). Exact values depend on [ATP], [ADP], [Pi], pH, Mg²⁺, and temperature.

#### Work per Cycle and Efficiency

Single-head work per cycle is approximately force times distance:

$$W = F_{head}\,d$$

**Example: single-head efficiency bound**

Assume $F_{head}=4$ pN and $d=8$ nm:

$$W = 4\ pN \times 8\ nm = 32\ pN\cdot nm$$

Using $\Delta G \approx 83\ pN\cdot nm$:

$$\eta_{cycle}\approx\frac{32}{83}\approx 0.39$$

This is an upper-bound style estimate. Whole-muscle thermodynamic efficiency is typically lower (commonly cited ~20–25% under optimal conditions, which varies with definition and fiber type), because of ATP use by Ca²⁺ pumping, ion transport, series elasticity losses, and heat.

#### ATPase Rate and Rate-Limiting Step

The overall actin-activated ATPase rate (per head) is:

$$k_{cat}=\frac{1}{t_c}$$

where $t_c$ is the full cycle time. In muscle myosin, the rate-limiting step in solution is generally Pi release or the actin-attachment and product-release transitions, while for unloaded shortening of the fiber, the detachment rate (ADP release followed by ATP binding) limits the cycle.

**Example: cycle time and ATP use**

If $k_{cat}=20\ s^{-1}$ (slow-type isoform at low temperature), then $t_c=50$ ms. For a fiber with $N_{heads}=10^{17}$ heads per gram attached and cycling at an average of 10 s⁻¹ (an assumed round number), ATP consumption is $10^{18}$ molecules s⁻¹ g⁻¹, or about $1.7\ \mu mol\ s^{-1}g^{-1}$ (divide by Avogadro's number, 6.02 × 10²³). [Inference: the head count and cycling rate are assumed, order-of-magnitude values.]

### Kinetics, Duty Ratio, and Contractile Speed

Let $t_s$ be the time a head is strongly bound and $t_c$ the total cycle time. The **duty ratio** is:

$$\delta=\frac{t_s}{t_c}$$

- Low $\delta$: fast muscle myosins (e.g., fast skeletal MYH2/MYH1). Heads spend most of the time detached, which supports rapid shortening.
- High $\delta$: slow or processive-like myosins (e.g., some non-muscle and smooth-muscle myosins, and slow type I MYH7 to a moderate extent). Heads stay bound longer, which is efficient for sustained force.

Key relationships (approximate):

$$F_0\propto N_{total}\,\delta\,f_{head}$$



$$v_{max}\approx\frac{d}{t_s}$$

Here $N_{total}$ is the number of heads in the overlap zone, $f_{head}$ is the force per head, and $d$ is the distance moved while attached (the sliding distance per attachment). A shorter $t_s$ (faster ADP release) increases the unloaded shortening velocity.

**Example: unloaded velocity estimate**

If $d=8$ nm and $t_s=4$ ms:

$$v \approx \frac{8\ nm}{0.004\ s}=2000\ nm/s=2\ \mu m/s\ \text{per half-sarcomere}$$

A sarcomere has two half-sarcomeres, giving ~4 µm/s per sarcomere. A 2.5 µm sarcomere then shortens at ~1.6 sarcomere lengths/s. This is slower than the fastest muscle (tens of sarcomere lengths/s at physiological temperature), which implies a shorter $t_s$ or larger effective $d$ in those fibers. This is an illustrative, not predictive, calculation.

**Fiber-type contrast**

| Property | Slow (Type I, MYH7) | Fast (Type IIA, MYH2) | Fastest (Type IIX, MYH1; humans) |
| --- | --- | --- | --- |
| ATPase rate | Low | High | Highest |
| Duty ratio | Higher | Lower | Lowest |
| Unloaded shortening velocity | Low | Higher | Highest |
| Economy (force maintained per ATP) | High | Lower | Lowest |

### Strain Dependence and Force–Velocity Relationship

The cross-bridge cycle is strain-sensitive. Heads bound under positive strain (resisting the stroke) release ADP more slowly and detach more slowly, whereas negatively strained heads (pushed backward by faster neighbors) detach more quickly. This is the molecular basis of:

- **The Hill force–velocity curve:** velocity falls as load increases, because the average time to complete a cycle rises with load. The empirical equation is:

$$(F+a)(v+b)=(F_0+a)\,b$$

- **The Fenn effect:** energy output (heat plus work) increases when a muscle shortens and does work, and decreases when it is held isometrically or when force is high, because the ATPase rate responds to load through strain-sensitive kinetics.
- **Economy under load:** heads under high load stay bound longer and cycle less often, so ATP use falls per unit time during isometric contraction relative to unloaded shortening.

**Eccentric (lengthening) contraction:** when a muscle is forcibly stretched while active, strongly bound heads are dragged beyond their normal stroke range. Force rises above the isometric value (to roughly 1.5–1.8× in many preparations) because heads detach slowly under negative strain and remaining heads are rapidly reattached. ATP consumption in lengthening is low relative to force, because detachment in this regime can be mechanically forced and ATP is less used per cycle. [Inference: details of forced detachment and reattachment mechanisms in vivo are still debated.]

### Regulation of the Cycle

```mermaid
flowchart LR
    A["Ca2+ rise (sarcoplasmic reticulum release)"] --> B["Ca2+ binds troponin C"]
    B --> C["Tropomyosin shifts: closed state"]
    C --> D["Weak head attachment"]
    D --> E["Strong binding pushes tropomyosin to open state"]
    E --> F["Cooperative recruitment of neighboring sites"]
    F --> G["Sustained cross-bridge cycling"]
    A2["Ca2+ removal (SERCA)"] --> H["Tropomyosin returns to blocked state"]
    H --> I["Heads detach; cycling stops"]
```

| Regulatory Layer | Mechanism |
| --- | --- |
| Thin filament (Ca²⁺–troponin–tropomyosin) | Blocked, closed, and open positions; cooperative activation |
| Thick filament | Heads exist in an OFF state (folded onto the filament backbone, interacting-heads motif, super-relaxed state with very low ATPase) and an ON state (available for actin binding). Release depends on thick filament mechanosensing and signaling |
| RLC phosphorylation | Raises Ca²⁺ sensitivity at submaximal Ca²⁺ in skeletal muscle (post-activation potentiation) and moves heads away from the backbone |
| MyBP-C phosphorylation | Modulates head availability and kinetics, prominent in cardiac muscle |
| Metabolites | Pi and H⁺ reduce force and Ca²⁺ sensitivity; ADP slows detachment and raises force at low shortening velocity |
| Sarcomere length | Changes filament overlap and lattice spacing, thereby head availability and Ca²⁺ sensitivity |

### Experimental Evidence and Methods

| Method | Contribution |
| --- | --- |
| Solution biochemistry (stopped flow, quenched flow) | Lymn–Taylor cycle intermediates and rate constants |
| X-ray crystallography | Myosin S1 structures in pre-power-stroke (ATP analog) and post-rigor states; the swinging lever arm |
| Cryo-EM and cryo-electron tomography | Actomyosin complexes in rigor and other states; thick filament architecture and the folded-head OFF structure |
| X-ray diffraction of living muscle | Head orientation, thick-filament activation, and the time resolution of structural changes during twitches and tetani |
| Optical trap and single-molecule assays | Step size (~5–10 nm), force per head (~1–6 pN), dwell times, and strain-dependent kinetics |
| In vitro motility assay | Actin filament sliding speed over surface-attached myosin |
| Skinned fibers and mechanical transients (length steps, tension jumps) | Phase 1–4 of tension recovery; sub-steps of the power stroke and rate constants |
| Fluorescent probes and EPR | Orientation changes of lever arm and RLC |
| Caged ATP/Pi | Rapid, synchronized initiation of the cycle for kinetic dissection |

**Tension transients after a quick length step:**

- **Phase 1:** immediate elastic change in force, which reflects the stiffness of attached cross-bridges.
- **Phase 2:** rapid partial recovery within a few ms, interpreted as the working stroke (a rapid structural transition) of attached heads.
- **Phase 3:** a delay or plateau.
- **Phase 4:** slower recovery through detachment and reattachment (cycle turnover).

(svg_diagram) Schematic of the cross-bridge cycle states with relative actin affinity. The layout is illustrative.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 520" width="100%" role="img" aria-label="Cross-bridge cycle schematic">
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="currentColor">Cross-Bridge Cycle (svg_diagram)</text>
<circle cx="380" cy="270" r="170" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="4,6" />
<rect x="290" y="62" width="180" height="56" rx="10" fill="none" stroke="#c0392b" stroke-width="3" />
<text x="380" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Rigor: A·M</text>
<text x="380" y="104" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">strong binding, no nucleotide</text>
<rect x="500" y="170" width="200" height="56" rx="10" fill="none" stroke="#2e86de" stroke-width="3" />
<text x="600" y="194" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">ATP binds: A·M·ATP</text>
<text x="600" y="212" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">actin affinity falls</text>
<rect x="500" y="340" width="200" height="56" rx="10" fill="none" stroke="#2e86de" stroke-width="3" />
<text x="600" y="364" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Detached: M·ATP → M·ADP·Pi</text>
<text x="600" y="382" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">hydrolysis, recovery stroke</text>
<rect x="290" y="420" width="180" height="56" rx="10" fill="none" stroke="#e67e22" stroke-width="3" />
<text x="380" y="444" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Weak: A·M·ADP·Pi</text>
<text x="380" y="462" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Ca2+ exposes actin sites</text>
<rect x="60" y="340" width="200" height="56" rx="10" fill="none" stroke="#27ae60" stroke-width="3" />
<text x="160" y="364" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Pi release, power stroke</text>
<text x="160" y="382" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">A·M·ADP, force generated</text>
<rect x="60" y="170" width="200" height="56" rx="10" fill="none" stroke="#27ae60" stroke-width="3" />
<text x="160" y="194" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">ADP release</text>
<text x="160" y="212" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">strain-sensitive; returns to A·M</text>
<path d="M470,90 L560,160" stroke="currentColor" stroke-width="2" fill="none" marker-end="url(#arr)" />
<path d="M600,226 L600,334" stroke="currentColor" stroke-width="2" fill="none" marker-end="url(#arr)" />
<path d="M560,396 L460,430" stroke="currentColor" stroke-width="2" fill="none" marker-end="url(#arr)" />
<path d="M290,448 L220,402" stroke="currentColor" stroke-width="2" fill="none" marker-end="url(#arr)" />
<path d="M160,340 L160,232" stroke="currentColor" stroke-width="2" fill="none" marker-end="url(#arr)" />
<path d="M200,166 L290,96" stroke="currentColor" stroke-width="2" fill="none" marker-end="url(#arr)" />
<text x="380" y="270" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">1 ATP per cycle</text>
<text x="380" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">~5–10 nm step per head</text>
</svg>

### Mathematical Models

#### A. F. Huxley (1957) Model

Huxley's model treats each head as a spring-like attachment with position-dependent rate functions. Let $x$ be the displacement of a head's attachment site relative to its equilibrium position, $n(x,t)$ the fraction of sites attached at $x$, $f(x)$ the attachment rate, and $g(x)$ the detachment rate. The governing equation (for steady shortening at velocity $v$) is:

$$\frac{\partial n}{\partial t}-v\frac{\partial n}{\partial x}=f(x)\,[1-n(x,t)]-g(x)\,n(x,t)$$

Total force is then the integral of the spring force over attached heads:

$$F=\kappa\,m\int_{-\infty}^{\infty}x\,n(x)\,dx$$

Here $\kappa$ is the cross-bridge stiffness and $m$ is the number of available sites per unit area. With $f$ non-zero only for $0<x<h$ and $g$ increasing sharply for $x<0$ (so heads pulled backward detach quickly), the model reproduces a hyperbolic force–velocity curve. The model implies that $g$ depends on strain, as described above.

#### Two-State and Multistate Schemes

A minimal two-state description has detached (D) and attached (A) states with rates $k_{on}$ and $k_{off}$. The fraction attached at steady state is:

$$\frac{N_A}{N}=\frac{k_{on}}{k_{on}+k_{off}}$$

If the strongly bound lifetime is $1/k_{off}$ and the cycle time is $1/k_{cat}$, then the duty ratio $\delta \approx \dfrac{k_{cat}}{k_{off}}$ for a simple single-step detachment model. Multistate schemes (Lymn–Taylor and its extensions) add weakly bound states and a force-generating transition, and account for the experimentally observed tension transients.

**Example: fraction of heads attached**

If $k_{on}=100\ s^{-1}$ and $k_{off}=200\ s^{-1}$:

$$\frac{N_A}{N}=\frac{100}{300}\approx 0.33$$

This is of the same order as commonly estimated attachment fractions in isometric contraction (roughly 20–40% depending on the method). [Inference: the values here are chosen for illustration.]

#### Force from Attached Heads

**Example: isometric force from head number**

A half-sarcomere with $N=600$ heads in overlap, attachment fraction 0.3, and 4 pN per attached head:

$$F_{half}=600\times0.3\times4\ pN=720\ pN$$

This gives the force per half-thick-filament cross-section. The corresponding stress depends on lattice area. This is a toy estimate and not a measured value.

### Interaction with the Sarcomere and Whole Muscle

- **Length–tension relationship:** active force is proportional to the number of heads that can reach actin, so it plateaus when all head-bearing regions overlap thin filaments and falls with reduced overlap at long lengths. At short lengths, additional factors reduce force.
- **Velocity and sarcomeres in series:** each sarcomere contributes its shortening to the fiber, so fiber velocity is the sum over sarcomeres in series, while force is set by parallel number.
- **Lattice spacing:** the distance between thick and thin filaments changes with sarcomere length (approximately constant volume), which alters head reach and the probability of attachment.
- **Series elasticity:** tendon, Z-discs, and the cross-bridges themselves are compliant, which contributes to the delay between activation and force and to measured velocities.

### Pharmacology and Modulators

| Agent | Target | Effect on the Cycle |
| --- | --- | --- |
| Blebbistatin | Myosin II (ADP·Pi state) | Inhibits ATPase and traps heads in a weakly bound state; research tool |
| N-benzyl-p-toluene sulfonamide (BTS) | Fast skeletal myosin | Inhibits Pi release and slows the transition to strong binding |
| 2,3-Butanedione monoxime (BDM) | Myosin ATPase | Inhibitory research tool (also affects other targets) |
| Omecamtiv mecarbil | Cardiac myosin | Increases the number of heads in the primed state and prolongs systolic ejection; investigated for heart failure |
| Mavacamten, aficamten | Cardiac myosin | Reduce ATPase and favor the OFF/super-relaxed state; used to treat hypertrophic cardiomyopathy (consult current clinical references) |
| Vanadate (Vi) | Myosin (ADP·Pi analog) | Traps the post-hydrolysis analog state |
| ATP analogs (AMP-PNP, ATPγS) | Active site | Used to trap pre-hydrolysis and attached states for structural studies |
| Phalloidin, jasplakinolide | F-actin | Stabilize actin filaments (do not directly alter the cycle) |
| Inorganic phosphate (high concentration) | Product inhibition | Reverses Pi release, reducing force |

### Pathological and Clinical Correlates

| Condition | Link to the Cross-Bridge Cycle |
| --- | --- |
| Rigor mortis | ATP depletion (after death) leaves heads strongly bound; stiffness later resolves as proteolysis proceeds |
| Muscle cramps and contractures (metabolic myopathies, e.g., McArdle disease) | Impaired ATP regeneration or Ca²⁺ clearance leaves heads bound or activated |
| Hypertrophic cardiomyopathy | Common variants in MYH7, MYBPC3, TNNT2, and others increase the number of active heads or alter kinetics; therapies target myosin ATPase |
| Dilated cardiomyopathy | Variants in thin filament and myosin genes reduce force generation or alter Ca²⁺ sensitivity |
| Distal arthrogryposis and myosin storage myopathy (MYH2, MYH3, MYH7, MYH8) | Variants in motor or rod domains of striated myosins alter the cycle or filament assembly |
| Fatigue | Rising Pi, H⁺, and ADP reduce the number or force of strongly bound heads (relative roles vary with conditions and species) |
| Hypothyroidism and hyperthyroidism | Shift myosin heavy chain isoform expression (slower or faster cycling), particularly in the heart |
| Eccentric exercise damage | Overstretched sarcomeres and heads forcibly detached under strain contribute to structural disruption; mechanisms under study |

### Comparison Across Myosin Types

| Feature | Skeletal Muscle Myosin II | Cardiac Myosin II | Smooth Muscle Myosin II | Non-Muscle Myosin II | Kinesin (for context) |
| --- | --- | --- | --- | --- | --- |
| Track | Actin | Actin | Actin | Actin | Microtubule |
| Duty ratio | Low | Low to moderate | Moderate | Moderate | High (processive) |
| Regulation | Ca²⁺–troponin–tropomyosin (thin filament), plus thick-filament mechanisms | Same, with β-adrenergic modulation of phosphorylation | Ca²⁺–calmodulin–MLCK phosphorylation of RLC | RLC phosphorylation | Autoinhibition and cargo binding |
| Speed (sliding in vitro) | Fast to very fast | Moderate | Slow | Slow | 0.5–1 µm/s walking |
| Energetic economy | Lower in fast isoforms | Intermediate | High (latch state) | High | High |

### Common Misconceptions

- **ATP does not power the stroke by its binding.** Binding causes detachment, hydrolysis primes the head, and release of products on actin drives the stroke.
- **Heads are not synchronized.** Asynchronous cycling yields smooth force.
- **Filaments do not shorten.** They slide, with only ~1–2% elastic extension under high tension.
- **Detachment is not passive.** ATP binding is required, so a muscle without ATP is stiff (rigor), not relaxed.
- **Ca²⁺ does not drive the stroke directly.** It controls access to actin binding sites, and ATP hydrolysis powers force generation.
- **The power stroke is not a single rigid swing.** It is a multistep, strain-dependent process that includes sub-steps such as the initial isomerization on Pi release and a later ADP-release-associated shift.

### Worked Problem Set

**Problem 1 – Cycle time and detachment**

A myosin has a strongly bound lifetime $t_s=5$ ms and a duty ratio of 0.1. Find the cycle time and $k_{cat}$.

$$t_c=\frac{t_s}{\delta}=\frac{5\ ms}{0.1}=50\ ms,\qquad k_{cat}=\frac{1}{0.05\ s}=20\ s^{-1}$$

**Problem 2 – Fraction of heads attached**

If a fast isoform has $\delta=0.05$, what fraction of heads, on average, is strongly bound during maximal activation?

At steady state for fully activated cycling, the fraction strongly bound equals approximately the duty ratio, so about 5% (this is an idealization that neglects the weakly bound states and partial activation).

**Problem 3 – Force per head**

A fiber produces 200 kN/m² of isometric stress. The cross-sectional area per thick filament is 1500 nm² in a hexagonal lattice, and each filament has 300 heads in each half in the overlap zone. Estimate the force per head if 30% of heads are attached.

Force per thick filament: $200{,}000\ N/m^{2}\times1500\times10^{-18}\ m^{2}=3.0\times10^{-10}\ N=300\ pN$.

Attached heads per half-filament: $300\times0.3=90$.

$$f_{head}\approx\frac{300\ pN}{90}\approx 3.3\ pN$$

This is within the ~1–6 pN range from single-molecule experiments. [Inference: the geometry and attachment fraction are assumed values.]

**Problem 4 – Work per ATP**

If a head produces 3 pN over 6 nm per cycle, what fraction of 83 pN·nm of ATP free energy is converted to work?

$$W=3\times6=18\ pN\cdot nm,\qquad \eta=\frac{18}{83}\approx 0.22$$

**Problem 5 – ATP consumption in the isometric state**

A muscle with 5 mM total myosin head concentration (assumed) has 20% of heads cycling at $k_{cat}=5\ s^{-1}$ (reduced under isometric strain). Find the ATP hydrolysis rate.

$$\text{Rate}=5\ mM\times0.2\times5\ s^{-1}=5\ mM\,s^{-1}$$

[Inference: the head concentration and cycling fraction are illustrative; measured values depend on species, temperature, and fiber type.]

**Conclusion**

The cross-bridge cycle converts ATP chemical energy into force and motion through a strain-sensitive sequence of nucleotide-bound myosin states: ATP binding and detachment, hydrolysis and re-priming, weak attachment, Pi release with the power stroke, and ADP release. Thin-filament Ca²⁺ regulation controls access to actin, thick-filament regulation controls head availability, and kinetic parameters such as the duty ratio and the strain dependence of ADP release explain contractile speed, force, economy, and the Hill force–velocity relationship. Biochemical, structural, single-molecule, and X-ray diffraction approaches together support this picture, while the precise sub-step sequence of the power stroke and the details of thick-filament activation remain active research topics.

**Related Topics**

- Sliding filament model and sarcomere architecture
- Excitation–contraction coupling and calcium handling
- Length–tension and force–velocity relationships
- Muscle energetics, phosphocreatine, and ATP regeneration
- Myosin isoforms, fiber types, and contractile speed
- Thick-filament regulation, super-relaxed state, and MyBP-C
- Cardiac myosin modulators and hypertrophic cardiomyopathy
- Smooth muscle contraction and latch state
- Molecular motors compared (kinesin, dynein, non-muscle myosins)
- Single-molecule biophysics of myosin (optical trap, motility assay)