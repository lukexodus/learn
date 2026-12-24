## Skeletal Muscle Structure


### Overview

Skeletal muscle is a striated, voluntary muscle tissue attached to the skeleton by tendons. It makes up roughly 40% of adult human body mass. Its structure is a nested hierarchy: whole muscle, fascicles, muscle fibers, myofibrils, sarcomeres, filaments, and finally individual proteins. Each level is wrapped, supported, and wired by connective tissue, membrane systems, nerves, and capillaries. The ordered, repeating arrangement of contractile proteins produces the microscopic cross-striations that give the tissue its name.

**Key Points**

- A skeletal muscle fiber is a single, very long, multinucleated cell (a syncytium) formed by the fusion of myoblasts.
- The sarcomere, the region between two Z-discs, is the basic contractile unit.
- Thick filaments (myosin II) and thin filaments (actin, tropomyosin, troponin) interdigitate, and giant scaffold proteins (titin, nebulin) set their positions and lengths.
- Three connective tissue layers (epimysium, perimysium, endomysium) bind fibers together and transmit force to tendon.
- The T-tubule/sarcoplasmic reticulum triad couples electrical excitation of the membrane to calcium release.
- Fiber type (MYH isoform, metabolism) and gross architecture (pennation, fascicle length) determine speed, endurance, and force.
- Dimensions quoted here are typical ranges. They vary by species, muscle, age, and measurement method.

### Hierarchical Organization

```mermaid
flowchart TD
    A["Whole muscle (epimysium)"] --> B["Fascicle (perimysium)"]
    B --> C["Muscle fiber / myofiber (endomysium, sarcolemma)"]
    C --> D["Myofibril (1-2 µm diameter)"]
    D --> E["Sarcomere (Z-disc to Z-disc)"]
    E --> F["Thick filament (myosin II)"]
    E --> G["Thin filament (actin, tropomyosin, troponin)"]
    E --> H["Scaffold proteins (titin, nebulin)"]
    F --> I["Myosin molecule (2 heavy chains + 4 light chains)"]
    G --> J["G-actin monomers (polymerized into F-actin)"]
```

| Level | Typical Dimension | Defining Structures |
| --- | --- | --- |
| Whole muscle | cm to tens of cm | Epimysium, tendons, major nerve and artery |
| Fascicle | 0.1–several mm | Perimysium, bundle of 10s–100s of fibers |
| Muscle fiber | 10–100 µm diameter; mm to many cm long | Sarcolemma, peripheral nuclei, sarcoplasm |
| Myofibril | 1–2 µm diameter | Repeating sarcomeres in series |
| Sarcomere | ~2–3 µm long at rest (species dependent) | Z-disc, A band, I band, H zone, M-line |
| Filament | Thick ~1.6 µm; thin ~1.0–1.3 µm | Myosin, actin, regulatory and scaffold proteins |

### Connective Tissue Framework

Three nested connective tissue layers continue into the tendon, forming a continuous force-transmission pathway.

| Layer | Surrounds | Composition and Contents |
| --- | --- | --- |
| Epimysium | Entire muscle | Dense irregular connective tissue (mainly type I collagen); continuous with deep fascia and tendon |
| Perimysium | Each fascicle | Collagen-rich; carries larger blood vessels, nerves, and muscle spindles |
| Endomysium | Each muscle fiber | Delicate reticular fibers (collagen III) and basal lamina (collagen IV, laminin); carries capillaries and fine nerve branches |

**Tendons and aponeuroses** are dense regular connective tissue. At the **myotendinous junction**, the sarcolemma forms finger-like folds that increase the contact area. Actin filaments anchor to the membrane through talin, vinculin, and integrin α7β1, which bind the extracellular matrix. Force is also transmitted laterally through the endomysium and perimysium (myofascial force transmission), not only end-to-end.

### The Muscle Fiber (Myofiber)

A muscle fiber is a cylindrical syncytium with these features:

- **Sarcolemma:** the plasma membrane, covered externally by a basal lamina.
- **Sarcoplasm:** the cytoplasm, rich in glycogen, myoglobin, creatine phosphate, and ATP-regenerating enzymes.
- **Multiple peripheral nuclei:** displaced to the cell edge just beneath the sarcolemma, which is a key histological signature. A fiber has hundreds to thousands of nuclei depending on its length and species.
- **Mitochondria:** subsarcolemmal (beneath the membrane) and intermyofibrillar (between myofibrils, often flanking the I band).
- **Myofibrils:** occupy most of the fiber volume, lying parallel along its long axis.
- **Satellite cells:** quiescent, Pax7-positive muscle stem cells located between the sarcolemma and the basal lamina.

### Membrane Systems and the Triad

**Transverse (T) tubules** are invaginations of the sarcolemma that carry the action potential deep into the fiber. In mammalian skeletal muscle they lie at the A–I junction, so each sarcomere has two. In amphibians they lie at the Z-disc.

The **sarcoplasmic reticulum (SR)** is a specialized smooth endoplasmic reticulum that stores calcium. It has two regions:

- **Terminal cisternae:** enlarged sacs that abut the T-tubule and contain the calcium-binding protein calsequestrin.
- **Longitudinal SR:** a network wrapping the myofibrils and rich in SERCA1, the Ca²⁺-ATPase that pumps calcium back into the SR.

A **triad** is one T-tubule flanked by two terminal cisternae. It contains these components:

| Component | Location | Role |
| --- | --- | --- |
| Cav1.1 (DHPR) | T-tubule membrane | Voltage sensor; physically gates RyR1 |
| RyR1 | SR terminal cisternae | Ca²⁺ release channel |
| Junctophilin-1 | Triad junction | Tethers T-tubule to SR |
| STAC3 | Triad | Supports DHPR–RyR1 coupling |
| Triadin, junctin, calsequestrin | SR lumen and membrane | Calcium buffering and RyR1 modulation |
| SERCA1 | Longitudinal SR | Re-uptake of Ca²⁺ to relax the muscle |

```mermaid
flowchart LR
    A["Action potential at motor end plate"] --> B["Sarcolemma depolarization"]
    B --> C["T-tubule propagation"]
    C --> D["Cav1.1 (DHPR) conformational change"]
    D --> E["RyR1 opens (SR terminal cisterna)"]
    E --> F["Ca2+ released into sarcoplasm"]
    F --> G["Ca2+ binds troponin C"]
    G --> H["Cross-bridge cycling"]
    H --> I["SERCA1 re-uptake and relaxation"]
```

### The Sarcomere

The sarcomere extends from one Z-disc to the next. Its bands are defined by how filaments overlap under polarized light or electron microscopy.

| Region | Meaning | Contents | Behavior on Contraction |
| --- | --- | --- | --- |
| Z-disc | Zwischenscheibe (intermediate disc) | α-actinin cross-links antiparallel thin filaments; capping proteins; titin anchor | Moves closer together |
| I band | Isotropic (light) | Thin filaments only | Shortens |
| A band | Anisotropic (dark) | Entire length of thick filaments plus overlapping thin filaments | Constant length |
| H zone | Heller (bright) | Thick filaments only (no thin overlap) | Shortens or disappears |
| M-line | Mittelscheibe (middle disc) | Myomesin, M-protein, obscurin cross-link thick filaments | Constant |

(svg_diagram) Schematic proportions: thick filament 1.6 µm, thin filaments 1.0 µm each, H zone 0.2 µm.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="100%" role="img" aria-label="Sarcomere ultrastructure schematic">
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="currentColor">Sarcomere Ultrastructure (svg_diagram)</text>
<line x1="110" y1="50" x2="150" y2="50" stroke="#2e86de" stroke-width="4" />
<text x="158" y="55" font-family="sans-serif" font-size="13" fill="currentColor">Thin filament (actin)</text>
<line x1="330" y1="50" x2="370" y2="50" stroke="#c0392b" stroke-width="8" />
<text x="378" y="55" font-family="sans-serif" font-size="13" fill="currentColor">Thick filament (myosin)</text>
<line x1="565" y1="42" x2="565" y2="58" stroke="currentColor" stroke-width="4" />
<text x="574" y="55" font-family="sans-serif" font-size="13" fill="currentColor">Z-disc</text>
<line x1="100" y1="75" x2="100" y2="275" stroke="currentColor" stroke-width="4" />
<line x1="700" y1="75" x2="700" y2="275" stroke="currentColor" stroke-width="4" />
<line x1="400" y1="75" x2="400" y2="275" stroke="currentColor" stroke-width="2" stroke-dasharray="6,4" />
<line x1="100" y1="95" x2="372" y2="95" stroke="#2e86de" stroke-width="3" />
<line x1="100" y1="135" x2="372" y2="135" stroke="#2e86de" stroke-width="3" />
<line x1="100" y1="175" x2="372" y2="175" stroke="#2e86de" stroke-width="3" />
<line x1="100" y1="215" x2="372" y2="215" stroke="#2e86de" stroke-width="3" />
<line x1="100" y1="255" x2="372" y2="255" stroke="#2e86de" stroke-width="3" />
<line x1="428" y1="95" x2="700" y2="95" stroke="#2e86de" stroke-width="3" />
<line x1="428" y1="135" x2="700" y2="135" stroke="#2e86de" stroke-width="3" />
<line x1="428" y1="175" x2="700" y2="175" stroke="#2e86de" stroke-width="3" />
<line x1="428" y1="215" x2="700" y2="215" stroke="#2e86de" stroke-width="3" />
<line x1="428" y1="255" x2="700" y2="255" stroke="#2e86de" stroke-width="3" />
<line x1="182" y1="115" x2="618" y2="115" stroke="#c0392b" stroke-width="9" stroke-linecap="round" />
<line x1="182" y1="155" x2="618" y2="155" stroke="#c0392b" stroke-width="9" stroke-linecap="round" />
<line x1="182" y1="195" x2="618" y2="195" stroke="#c0392b" stroke-width="9" stroke-linecap="round" />
<line x1="182" y1="235" x2="618" y2="235" stroke="#c0392b" stroke-width="9" stroke-linecap="round" />
<text x="100" y="296" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Z-disc</text>
<text x="400" y="296" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">M-line</text>
<text x="700" y="296" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Z-disc</text>
<path d="M100,310 V320 M100,315 H182 M182,310 V320" stroke="currentColor" stroke-width="2" fill="none" />
<text x="141" y="338" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">I</text>
<path d="M182,310 V320 M182,315 H618 M618,310 V320" stroke="currentColor" stroke-width="2" fill="none" />
<text x="400" y="338" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">A band (thick filament length, constant)</text>
<path d="M618,310 V320 M618,315 H700 M700,310 V320" stroke="currentColor" stroke-width="2" fill="none" />
<text x="659" y="338" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">I</text>
<path d="M372,355 V365 M372,360 H428 M428,355 V365" stroke="currentColor" stroke-width="2" fill="none" />
<text x="400" y="382" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">H zone</text>
<path d="M100,400 V410 M100,405 H700 M700,400 V410" stroke="currentColor" stroke-width="2" fill="none" />
<text x="400" y="428" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Sarcomere (Z-disc to Z-disc, ~2.2 µm, schematic)</text>
</svg>

**Geometric relationships** (when thin filaments do not overlap at the center):

$$SL = 2L_{thin} + L_{H}$$



$$L_{I} = SL - L_{A}, \quad L_{A} \approx L_{thick}$$

Here $SL$ is sarcomere length, $L_{thin}$ is thin filament length measured from the Z-disc, $L_H$ is the H-zone width, $L_I$ is the total I-band width per sarcomere, and $L_A$ is the A-band width. When $SL < 2L_{thin}$, the thin filaments overlap in the center and the H zone disappears.

### Thick Filament: Myosin II

A thick filament is a bipolar, roughly 1.6 µm bundle with a central bare zone (~0.15–0.2 µm) that carries no myosin heads. It contains a few hundred myosin molecules.

**Myosin II molecule** (~520 kDa hexamer):

- **Two heavy chains (~220 kDa each):** each has a globular head (subfragment 1, S1) containing the actin-binding site and the ATPase domain. A converter and lever arm follow, then an α-helical tail. The two tails coil together into a coiled-coil.
- **Two pairs of light chains:** the essential light chain (ELC; MLC1/3) and the regulatory light chain (RLC; MLC2), both bound to the lever arm of each head.
- **Subfragments:** S1 (head), S2 (flexible hinge region), and light meromyosin (LMM, the filament-forming tail).

**Filament architecture:**

- Heads project in "crowns" every ~14.3 nm along the filament axis.
- The helical repeat of ~43 nm gives a three-stranded arrangement (three pairs of heads per crown).
- **Myosin-binding protein C (MyBP-C)** occupies the central "C-zone" of each half-filament as transverse stripes. It modulates cross-bridge kinetics.
- Adult fiber type is determined by the myosin heavy chain (MYH) isoform expressed.

### Thin Filament: Actin, Tropomyosin, Troponin

The thin filament is roughly 7 nm in diameter, 1.0–1.3 µm long, and polarized.

| Component | Structure and Role |
| --- | --- |
| F-actin | Double-stranded helical polymer of G-actin (~42 kDa); barbed (+) end anchored at the Z-disc, pointed (−) end toward the M-line |
| Tropomyosin | Coiled-coil dimer spanning ~7 actin monomers, lying in the groove of F-actin; blocks myosin-binding sites at low Ca²⁺ |
| Troponin complex | Heterotrimer bound to tropomyosin about every ~38 nm: TnC (binds Ca²⁺), TnI (inhibits actomyosin interaction), TnT (anchors the complex to tropomyosin) |
| Nebulin | Giant (~600–900 kDa) protein running along the thin filament; regulates filament length and stability |
| CapZ | Caps the barbed end at the Z-disc |
| Tropomodulin | Caps the pointed end; regulates length |

**Steric regulation:** at low Ca²⁺, tropomyosin blocks myosin-binding sites on actin. When Ca²⁺ binds TnC, troponin shifts tropomyosin along the groove and exposes the sites. Strongly bound myosin heads then promote further tropomyosin movement (cooperative activation).

### Titin and Scaffold Proteins

**Titin (TTN)** is the largest known human protein, about 3–3.7 MDa and ~35,000 amino acids, encoded by a gene with 363 exons. One titin molecule spans half a sarcomere, from the Z-disc to the M-line:

- **Z-disc region:** anchored via α-actinin and telethonin (T-cap).
- **I-band region:** an elastic spring made of tandem immunoglobulin (Ig) domains, a PEVK region, and the isoform-specific N2A/N2B elements. It generates passive tension and restoring force.
- **A-band region:** inextensible, bound to the thick filament (Ig and fibronectin type III domains).
- **M-line region:** a kinase domain and anchoring to myomesin.

Titin functions as a molecular ruler, a centering device that keeps thick filaments in the middle of the sarcomere, and the main source of passive stiffness at physiological lengths.

| Protein | Location | Function |
| --- | --- | --- |
| α-actinin | Z-disc | Cross-links antiparallel thin filaments |
| Nebulin | Thin filament | Length specification |
| Myomesin, M-protein | M-line | Cross-link thick filaments and titin |
| Obscurin | M-line, Z-disc periphery | Links sarcomere to SR and cytoskeleton |
| Desmin | Z-disc periphery | Intermediate filament connecting adjacent myofibrils, nuclei, and sarcolemma |
| Myotilin, filamin C | Z-disc | Stabilize and cross-link Z-disc proteins |

### Cytoskeletal Linkage to the Sarcolemma

Force from the sarcomeres is transmitted laterally through **costameres**, rib-like structures at the sarcolemma aligned with Z-discs and M-lines. Costameres contain:

- **Dystrophin–glycoprotein complex (DGC):** dystrophin, α/β-dystroglycan, sarcoglycans, syntrophins, and dystrobrevin. It links the actin cytoskeleton to laminin in the basal lamina.
- **Integrin–talin–vinculin complexes:** the second major linkage to the extracellular matrix.
- **Desmin filaments:** tie costameres to Z-discs of peripheral myofibrils.

These linkages protect the membrane from contraction-induced damage and distribute force.

### Neuromuscular Junction and Motor Units

A **motor unit** is one alpha motor neuron plus all the muscle fibers it innervates. Fibers in one motor unit share the same fiber type and are interspersed with fibers of other units.

| Feature | Description |
| --- | --- |
| Presynaptic terminal | Unmyelinated axon terminal with synaptic vesicles (acetylcholine, ACh) and active zones |
| Synaptic cleft | ~50 nm gap containing basal lamina and acetylcholinesterase (AChE) |
| Postsynaptic membrane | Junctional folds with a high density of nicotinic ACh receptors (adult: α₁₂β₁δε; fetal: ε replaced by γ) |
| Organizing signaling | Agrin–LRP4–MuSK pathway; rapsyn clusters the receptors |
| Innervation ratio | Small in fine-control muscles (~10 fibers per neuron in extraocular muscle) and large in power muscles (hundreds to >1000 in large limb muscles) |

Mature mammalian twitch fibers typically have a single, focal end plate near the middle of the fiber.

**Sensory structures:** muscle spindles (intrafusal fibers; Ia and II afferents; γ-motor innervation) sense length, and Golgi tendon organs (Ib afferents, at the myotendinous junction) sense tension.

### Fiber Types

| Property | Type I (Slow Oxidative) | Type IIA (Fast Oxidative-Glycolytic) | Type IIX (Fast Glycolytic) |
| --- | --- | --- | --- |
| MYH gene (human) | MYH7 | MYH2 | MYH1 |
| Contraction speed | Slow | Fast | Fastest (in humans) |
| Fatigue resistance | High | Moderate–high | Low |
| Mitochondria and myoglobin | High (red) | High | Low (paler) |
| Capillary density | High | High | Lower |
| Glycogen stores | Moderate | Moderate–high | High |
| Motor neuron | Small, low threshold | Intermediate | Large, high threshold |
| Z-disc width | Wider | Intermediate | Narrower |

**Note:** rodent muscle also expresses a type IIB fiber (MYH4), which is generally absent from human limb muscles. Most muscles are mixed, and fibers can show hybrid isoform expression and adapt to training, disuse, or aging.

**Histological identification:** myofibrillar ATPase staining at different pH values (type I stains dark after acid preincubation, type II after alkaline preincubation), NADH-tetrazolium reductase or succinate dehydrogenase staining for oxidative capacity, and MYH isoform immunohistochemistry.

### Gross Muscle Architecture

| Architecture | Fiber Arrangement | Example | Functional Tendency |
| --- | --- | --- | --- |
| Parallel (strap) | Fibers parallel to long axis | Sartorius | Long excursion, high velocity |
| Fusiform | Spindle-shaped, parallel fibers | Biceps brachii | Balanced range and force |
| Unipennate | Fibers oblique to a tendon on one side | Extensor digitorum longus | Higher force, shorter excursion |
| Bipennate | Fibers on both sides of a central tendon | Rectus femoris | High force |
| Multipennate | Multiple tendon branches | Deltoid | Very high force |
| Convergent | Broad origin converging to a tendon | Pectoralis major | Variable direction of pull |
| Circular (sphincter) | Fibers ring an opening | Orbicularis oris | Constriction |

**Force and speed scaling:**

- Sarcomeres in **series** add shortening length and velocity: $N = \frac{L_{fiber}}{SL}$, so $v_{fiber} = N \cdot v_{sarc}$.
- Sarcomeres in **parallel** add force, and total force scales with the fiber's physiological cross-sectional area.

$$PCSA = \frac{m \cdot \cos\theta}{\rho \cdot l_f}$$



$$F_{max} = \sigma \cdot PCSA$$

Here $m$ is muscle mass, $\theta$ is the pennation angle, $\rho$ is muscle density (~1.056 g/cm³), $l_f$ is fascicle length, and $\sigma$ is specific tension (commonly cited ~20–30 N/cm², variable by method and species).

**Example: PCSA and force estimate**

A pennate muscle has mass 100 g, fascicle length 5 cm, and pennation angle 15°.

$$PCSA = \frac{100 \times \cos 15^\circ}{1.056 \times 5} = \frac{100 \times 0.9659}{5.28} \approx 18.3 \text{ cm}^2$$



$$F_{max} = 25 \text{ N/cm}^2 \times 18.3 \text{ cm}^2 \approx 457 \text{ N}$$

**Example: sarcomeres in series and fiber shortening**

A fiber 10 cm long has a resting sarcomere length of 2.5 µm.

$$N = \frac{0.10\ \text{m}}{2.5 \times 10^{-6}\ \text{m}} = 40{,}000 \text{ sarcomeres}$$

If each sarcomere shortens by 20% (0.5 µm), the fiber shortens by $40{,}000 \times 0.5\ \mu\text{m} = 20\ \text{mm}$.

**Example: band changes with sarcomere length**

Assume $L_{thick}=1.6$ µm and $L_{thin}=1.0$ µm.

| Sarcomere Length | A Band | I Band (total) | H Zone |
| --- | --- | --- | --- |
| 2.2 µm | 1.6 µm | 0.6 µm | 0.2 µm |
| 2.0 µm | 1.6 µm | 0.4 µm | 0 (thin filaments just meet) |
| 1.8 µm | 1.6 µm | 0.2 µm | Absent (thin filaments overlap) |

The A band stays constant while the I band and H zone shrink. This observation underlies the sliding filament mechanism.

### Structural Basis of Force Generation

The key structure-function relationships are as follows:

1. **Sliding filaments:** shortening occurs by thin filaments sliding past thick filaments, not by filament shortening.
2. **Cross-bridge cycle:** a myosin head binds actin, performs a power stroke (ADP and Pi release), detaches on ATP binding, and re-cocks after ATP hydrolysis. Many heads cycle asynchronously.
3. **Length–tension relationship:** active force depends on the number of overlapping cross-bridges, so it peaks over a plateau of sarcomere length (commonly cited ~2.0–2.2 µm in classic frog and rabbit work; larger values reported for human muscle) and falls at very short or very long lengths. Passive tension rises steeply at longer lengths, largely from titin and the extracellular matrix.
4. **Calcium control:** Ca²⁺ release from the SR terminal cisternae activates the thin filament, and SERCA pumping restores relaxation.

### Development, Growth, and Regeneration

```mermaid
flowchart LR
    A["Quiescent satellite cell (Pax7+)"] --> B["Activation (MyoD, Myf5)"]
    B --> C["Myoblast proliferation"]
    C --> D["Differentiation (myogenin, MRF4)"]
    D --> E["Fusion (myomaker, myomerger)"]
    E --> F["Repaired fiber or new myotube"]
    B --> G["Self-renewal (return to quiescence)"]
```

- **Embryonic myogenesis:** somite-derived progenitors (Pax3/Pax7) commit to the muscle lineage under myogenic regulatory factors (Myf5, MyoD, myogenin, MRF4). Myoblasts fuse into multinucleated myotubes, whose nuclei then migrate to the periphery.
- **Postnatal growth:** hypertrophy results mainly from increased protein synthesis (e.g., mTORC1 signaling) and, in some conditions, myonuclear addition from satellite cells. Muscle fibers are largely post-mitotic.
- **Regeneration:** after injury, satellite cells activate, proliferate, differentiate, and fuse to repair or replace damaged fibers. Regenerated fibers have **centrally located nuclei**, a hallmark of previous damage and repair.

### Clinical Correlates of Structural Defects

| Condition | Structural Basis |
| --- | --- |
| Duchenne muscular dystrophy | Loss of dystrophin, which destabilizes the sarcolemma and causes cycles of necrosis and fibrosis |
| Limb-girdle muscular dystrophies | Mutations in sarcoglycans, dysferlin, or other membrane and repair proteins |
| Nemaline myopathy | Mutations in thin filament genes (e.g., nebulin, α-actin, tropomyosin); rod-like Z-disc-derived bodies |
| Central core disease and malignant hyperthermia susceptibility | RYR1 variants affecting calcium release |
| Titinopathies | TTN variants; broad phenotypes from myopathy to cardiomyopathy |
| Myasthenia gravis | Autoantibodies against nicotinic ACh receptors at the neuromuscular junction |
| Rhabdomyolysis | Sarcolemmal injury and release of myoglobin and creatine kinase |
| Sarcopenia | Age-related loss of fiber number and size, especially type II fibers, with motor unit remodeling |

### Light Microscopy and Histological Features

- **Longitudinal section:** parallel, unbranched, cylindrical fibers with alternating dark (A) and light (I) cross-striations and peripheral flattened nuclei.
- **Cross section:** polygonal fibers of varied diameter with peripheral nuclei, separated by thin endomysium, grouped into fascicles by perimysium.
- **Electron microscopy:** reveals the bands, triads, mitochondria, and Z-disc lattice.
- **Polarized light:** the A band is birefringent (anisotropic), while the I band is largely isotropic.

**Conclusion**

Skeletal muscle structure links molecular organization to whole-organ performance. Precisely arranged thick and thin filaments, held in register by titin, nebulin, and Z-disc and M-line proteins, form sarcomeres. These are arranged in series to set shortening and velocity and in parallel to set force. Membrane systems (T-tubules and SR) and the neuromuscular junction provide activation and control. Connective tissue and costameres transmit and protect the generated force. Fiber type composition and muscle architecture then tune each muscle for endurance, speed, or power.

**Related Topics**

- Sliding filament theory and cross-bridge cycle
- Excitation–contraction coupling and calcium handling
- Muscle energetics and metabolism (ATP, phosphocreatine, glycolysis, oxidative phosphorylation)
- Length–tension and force–velocity relationships
- Neuromuscular junction physiology and motor unit recruitment
- Cardiac and smooth muscle structure compared with skeletal muscle
- Muscle development, satellite cells, and regeneration
- Muscle adaptation: hypertrophy, atrophy, and training
- Muscular dystrophies and myopathies
- Tendon, bone, and joint biomechanics in locomotion