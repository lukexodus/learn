## Muscle Tissue


### Definition and General Characteristics

Muscle tissue is one of the four primary animal tissue types, specialized for contraction through the coordinated shortening of excitable, elongated cells. All muscle tissue shares several defining physiological properties:

- **Excitability (irritability)**: capacity to respond to stimuli (electrical, chemical, mechanical) by generating an action potential across the cell membrane (sarcolemma).
- **Contractility**: capacity to shorten forcibly when adequately stimulated, generating tension.
- **Extensibility**: capacity to be stretched without tissue damage.
- **Elasticity**: capacity to recoil to original length after stretching or contraction.

Muscle tissue derives embryologically primarily from mesoderm (with cardiac and skeletal muscle from mesoderm; some head/neck skeletal muscle from neural crest-adjacent mesenchyme). Three distinct types exist, differentiated by cell structure, control mechanism, and location.

### Classification Overview

```mermaid
flowchart TD
    A[Muscle Tissue] --> B[Skeletal Muscle]
    A --> C[Cardiac Muscle]
    A --> D[Smooth Muscle]

    B --> B1[Striated]
    B --> B2[Voluntary]
    B --> B3[Multinucleated]
    B --> B4[Attached to bone via tendons]

    C --> C1[Striated]
    C --> C2[Involuntary]
    C --> C3[Single/binucleated, intercalated discs]
    C --> C4[Found only in heart wall]

    D --> D1[Non-striated]
    D --> D2[Involuntary]
    D --> D3[Single nucleus, spindle-shaped]
    D --> D4[Found in hollow organ walls, vessels]
```

### Comparative Summary Table

| Feature | Skeletal Muscle | Cardiac Muscle | Smooth Muscle |
| --- | --- | --- | --- |
| Striations | Yes | Yes | No |
| Control | Voluntary | Involuntary | Involuntary |
| Nuclei per cell | Multiple, peripheral | Single or binucleated, central | Single, central |
| Cell shape | Long, cylindrical fibers | Short, branched | Spindle-shaped, tapered |
| Intercellular junctions | None (fibers independent) | Intercalated discs (gap junctions, desmosomes) | Gap junctions (in single-unit type) |
| Location | Attached to skeleton | Heart wall (myocardium) | Blood vessels, digestive tract, respiratory airways, bladder, uterus |
| Regeneration capacity | Limited (satellite cells) | Very limited | Retains mitotic capacity |
| Ca²⁺ regulation | Troponin-tropomyosin | Troponin-tropomyosin | Calmodulin-based |

### Skeletal Muscle Structure

Skeletal muscle exhibits a hierarchical organization from whole muscle down to the molecular contractile apparatus:

- **Muscle → fascicle → muscle fiber (cell) → myofibril → sarcomere**, each level wrapped in successive connective tissue layers: **epimysium** (whole muscle), **perimysium** (fascicle bundles), **endomysium** (individual fibers).
- Each **muscle fiber** is a single multinucleated cell formed by embryonic fusion of myoblasts, containing hundreds of parallel **myofibrils**.
- Each myofibril is composed of repeating contractile units called **sarcomeres**, the smallest functional contractile unit, bounded by **Z-discs (Z-lines)**.

**Sarcomere components:**

- **Thick filaments**: composed of myosin, with globular myosin heads projecting outward to form cross-bridges with actin.
- **Thin filaments**: composed of actin, plus regulatory proteins troponin and tropomyosin.
- **A-band**: region of overlapping thick and thin filaments (length remains constant during contraction).
- **I-band**: region containing only thin filaments (shortens during contraction).
- **H-zone**: central region containing only thick filaments (shortens during contraction).
- **M-line**: central line anchoring thick filaments.

### Sliding Filament Model

Skeletal (and cardiac) muscle contraction occurs via the sliding filament mechanism, in which thin filaments slide over thick filaments, shortening the sarcomere without the filaments themselves changing length.

**Cross-bridge cycle sequence:**

1. **ATP hydrolysis**: myosin head hydrolyzes ATP to ADP + Pi, cocking the head into a high-energy configuration.
2. **Cross-bridge formation**: with $Ca^{2+}$ bound to troponin (shifting tropomyosin to expose myosin-binding sites on actin), the myosin head binds actin.
3. **Power stroke**: Pi release triggers the myosin head to pivot, pulling the thin filament toward the sarcomere center; ADP is subsequently released.
4. **Cross-bridge detachment**: a new ATP molecule binds myosin, causing detachment from actin.
5. **Reactivation**: ATP hydrolysis re-cocks the myosin head, restarting the cycle (continues as long as $Ca^{2+}$ and ATP are available).

```mermaid
flowchart TD
    A[Action Potential reaches T-tubule] --> B[Sarcoplasmic reticulum releases Ca2+]
    B --> C[Ca2+ binds troponin]
    C --> D[Tropomyosin shifts, exposes actin binding sites]
    D --> E[Myosin cross-bridge forms with actin]
    E --> F[Power stroke: Pi release, filament slides]
    F --> G[ADP released]
    G --> H[New ATP binds myosin head]
    H --> I[Cross-bridge detaches]
    I --> J[ATP hydrolyzed: myosin re-cocked]
    J --> E
```

### Excitation-Contraction Coupling

The link between a neural signal and mechanical contraction in skeletal muscle proceeds through a defined sequence:

1. A motor neuron action potential arrives at the **neuromuscular junction**, triggering acetylcholine (ACh) release.
2. ACh binds nicotinic receptors on the motor end plate, depolarizing the sarcolemma.
3. The depolarization propagates along the sarcolemma and into **T-tubules** (transverse tubule invaginations).
4. T-tubule depolarization is sensed by **dihydropyridine receptors (DHPR)**, which mechanically or chemically trigger **ryanodine receptors (RyR)** on the adjacent **sarcoplasmic reticulum (SR)** to open.
5. $Ca^{2+}$ floods from the SR into the sarcoplasm, initiating the cross-bridge cycle described above.
6. Relaxation occurs when $Ca^{2+}$ is actively pumped back into the SR via SERCA (sarco/endoplasmic reticulum $Ca^{2+}$-ATPase), allowing tropomyosin to re-block actin binding sites.

### Skeletal Muscle Fiber Types

| Fiber Type | Contraction Speed | Metabolism | Mitochondria/Myoglobin | Fatigue Resistance |
| --- | --- | --- | --- | --- |
| Type I (slow oxidative) | Slow | Aerobic | High | High |
| Type IIa (fast oxidative-glycolytic) | Fast | Aerobic + anaerobic | Moderate | Intermediate |
| Type IIx (fast glycolytic) | Fast | Anaerobic | Low | Low |

**[Inference]** Fiber-type proportions vary considerably between individuals and muscle groups and can shift somewhat with training adaptation, so exact percentage compositions should be regarded as population/individual-dependent rather than fixed physiological constants.

### Cardiac Muscle Structure and Function

Cardiac muscle (myocardium) shares the striated sarcomere architecture of skeletal muscle but differs in critical structural and functional respects:

- **Intercalated discs**: specialized junctional complexes at cell-cell boundaries containing desmosomes (mechanical coupling) and gap junctions (electrical coupling via connexons), enabling the myocardium to function as an electrically continuous **functional syncytium** despite being composed of individual cells.
- **Autorhythmicity**: specialized pacemaker cells (notably in the sinoatrial node) spontaneously depolarize without external neural stimulation, generating the heartbeat's intrinsic rhythm; the autonomic nervous system modulates rate rather than initiating it.
- **Prolonged action potential and refractory period**: cardiac action potentials include a plateau phase (driven by L-type $Ca^{2+}$ channels balancing $K^+$ efflux), extending the absolute refractory period to prevent tetanic contraction, which would be fatal in a pump organ requiring rhythmic relaxation for chamber filling.
- **High mitochondrial density**: reflecting continuous aerobic ATP demand, cardiac muscle relies heavily on oxidative phosphorylation and has minimal capacity for anaerobic operation over sustained periods.

### Smooth Muscle Structure and Function

Smooth muscle lacks the organized sarcomere striations of skeletal/cardiac muscle because actin and myosin filaments are arranged in oblique, overlapping bundles anchored to **dense bodies** (functionally analogous to Z-discs) rather than in registered sarcomeric units.

**Regulatory distinction**: smooth muscle contraction is regulated by **calmodulin** rather than troponin. $Ca^{2+}$ binds calmodulin, and the $Ca^{2+}$-calmodulin complex activates **myosin light-chain kinase (MLCK)**, which phosphorylates myosin light chains to permit cross-bridge cycling. Relaxation requires myosin light-chain phosphatase to dephosphorylate myosin.

**Two functional subtypes:**

- **Single-unit (visceral) smooth muscle**: cells electrically coupled via gap junctions, contracting as a coordinated unit; exhibits spontaneous pacemaker activity and stress-relaxation response; found in the walls of the gastrointestinal tract, uterus, and small blood vessels.
- **Multi-unit smooth muscle**: cells largely independent, each requiring individual neural innervation for contraction, permitting finer, more graded control; found in the iris, piloerector muscles, and large airways.

Smooth muscle can generate sustained tension at lower ATP cost than skeletal muscle via the **latch state**, in which slowly cycling, dephosphorylated cross-bridges maintain tension with minimal energy expenditure — relevant to prolonged vascular tone maintenance.

### Sarcomere Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 220">
<text x="320" y="22" font-size="15" font-weight="bold" text-anchor="middle" fill="#222">Sarcomere Structure at Rest (svg_diagram)</text>
<line x1="60" y1="80" x2="60" y2="160" stroke="#333" stroke-width="3" />
<line x1="580" y1="80" x2="580" y2="160" stroke="#333" stroke-width="3" />
<text x="60" y="175" font-size="10" text-anchor="middle" fill="#333">Z-disc</text>
<text x="580" y="175" font-size="10" text-anchor="middle" fill="#333">Z-disc</text>
<line x1="320" y1="75" x2="320" y2="165" stroke="#555" stroke-width="2" stroke-dasharray="2,2" />
<text x="320" y="70" font-size="10" text-anchor="middle" fill="#333">M-line</text>
<rect x="200" y="110" width="240" height="10" fill="#8a6d3b" />
<text x="320" y="140" font-size="9" text-anchor="middle" fill="#666">Thick filament (myosin)</text>
<line x1="70" y1="95" x2="250" y2="95" stroke="#a35d78" stroke-width="4" />
<line x1="70" y1="145" x2="250" y2="145" stroke="#a35d78" stroke-width="4" />
<line x1="390" y1="95" x2="570" y2="95" stroke="#a35d78" stroke-width="4" />
<line x1="390" y1="145" x2="570" y2="145" stroke="#a35d78" stroke-width="4" />
<text x="150" y="60" font-size="9" text-anchor="middle" fill="#666">Thin filament (actin)</text>

<text x="160" y="195" font-size="10" text-anchor="middle" fill="#444">I-band</text>

<text x="320" y="195" font-size="10" text-anchor="middle" fill="#444">H-zone</text>

<text x="480" y="195" font-size="10" text-anchor="middle" fill="#444">I-band</text>

<line x1="70" y1="35" x2="570" y2="35" stroke="#333" stroke-width="1" marker-start="url(#a1)" marker-end="url(#a2)" />
<text x="320" y="50" font-size="9" text-anchor="middle" fill="#333">A-band (constant length during contraction)</text>
</svg>

### Muscle Tissue in Homeostasis

- **Thermoregulation**: skeletal muscle shivering thermogenesis generates metabolic heat during cold exposure; smooth muscle in blood vessel walls (vasoconstriction/vasodilation) regulates heat loss via cutaneous blood flow.
- **Cardiovascular homeostasis**: cardiac muscle contraction maintains blood pressure and perfusion; vascular smooth muscle tone directly regulates peripheral resistance and blood pressure via the renin-angiotensin-aldosterone system and autonomic signaling.
- **Metabolic homeostasis**: skeletal muscle is a major site of glucose uptake (via GLUT4 translocation, insulin-dependent) and glycogen storage, contributing significantly to whole-body glucose regulation.
- **Digestive and urinary homeostasis**: smooth muscle peristalsis moves contents through the gastrointestinal tract; sphincter smooth/skeletal muscle regulates controlled release from bladder and rectum.
- **Postural and mechanical homeostasis**: sustained low-level skeletal muscle contraction (muscle tone) maintains posture and joint stability without conscious effort.

### Key Points

- Three muscle types — skeletal, cardiac, smooth — share excitability and contractility but differ in striation, nuclear number, voluntary control, and intercellular coupling.
- The sliding filament model explains sarcomere shortening via cyclical myosin cross-bridge formation, power stroke, and detachment, fueled by ATP hydrolysis and triggered by $Ca^{2+}$ binding to troponin.
- Excitation-contraction coupling links sarcolemmal depolarization to sarcoplasmic reticulum $Ca^{2+}$ release via the T-tubule/DHPR/RyR mechanism in skeletal and cardiac muscle.
- Cardiac muscle's intercalated discs and autorhythmic pacemaker cells enable coordinated, self-initiated rhythmic contraction distinct from skeletal muscle's neurally-dependent activation.
- Smooth muscle uses a calmodulin/MLCK regulatory pathway rather than troponin, and its latch-state mechanism supports low-energy-cost sustained tension relevant to vascular tone.

### Related Topics

- Neuromuscular junction physiology and acetylcholine signaling
- Cardiac conduction system and the SA/AV node pacemaker mechanism
- Excitation-contraction coupling and calcium signaling pathways
- Muscle fiber typing and exercise physiology adaptation
- Vascular smooth muscle regulation and blood pressure homeostasis
- Rigor mortis and ATP depletion effects on cross-bridge cycling
- Muscular dystrophy and myopathies
- Peristalsis and gastrointestinal motility
- Thermoregulation via shivering and vasomotor control
- Satellite cells and skeletal muscle regeneration