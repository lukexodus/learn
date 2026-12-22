## Sensory Transduction


### Overview

Sensory transduction is the conversion of a physical or chemical stimulus (light, mechanical force, temperature, a molecule) into an electrical or biochemical signal in a sensory receptor cell. The input energy changes the state of a receptor molecule, usually an ion channel or a G-protein-coupled receptor (GPCR). This changes the receptor cell's membrane potential, called the receptor potential or generator potential. The change is then encoded as action potentials or as graded neurotransmitter release.

Every sensory modality follows the same pattern: **detection** by a receptor molecule, **amplification** (often through a second-messenger cascade), **signal generation** (a change in membrane current), **adaptation** (the response is scaled to the stimulus context), and **encoding** (the output is passed to afferent neurons).

**Key Points**

- Transduction occurs at the receptor molecule or cell. Perception occurs later in the central nervous system.
- Two mechanistic families exist: **ionotropic** (the stimulus gates a channel directly, or through mechanical force) and **metabotropic** (a GPCR cascade gates channels indirectly).
- Receptor potentials are graded and decremental. Action potentials are all-or-none and regenerative.
- Vertebrate photoreceptors hyperpolarize in response to light. Most other receptor cells depolarize in response to their stimulus.
- Adaptation, the decline in response during a sustained stimulus, is a property of nearly every sensory system.

### General Framework

```mermaid
flowchart LR
    S["Stimulus energy or molecule"] --> R["Receptor molecule or structure"]
    R --> T{"Transduction mechanism"}
    T -->|"Direct (ionotropic or mechanical gating)"| IC["Ion channel opens or closes"]
    T -->|"Indirect (metabotropic)"| GP["GPCR, G protein, second messenger"]
    GP --> IC
    IC --> RP["Receptor or generator potential"]
    RP --> E{"Encoding"}
    E -->|"Primary sensory neuron"| AP["Action potentials"]
    E -->|"Receptor cell with synapse"| NT["Graded transmitter release"]
    AP --> CNS["Central nervous system"]
    NT --> CNS
```

#### Classification of sensory receptors

| Criterion | Categories | Examples |
| --- | --- | --- |
| Stimulus type | Photoreceptor, mechanoreceptor, chemoreceptor, thermoreceptor, nociceptor, electroreceptor, magnetoreceptor | Rod, hair cell, olfactory neuron, TRPM8 neuron, Nav1.7-expressing nociceptor, shark ampullae of Lorenzini |
| Cell type | Primary sensory neuron (the receptor is part of the neuron) vs. specialized receptor cell (synapses onto an afferent neuron) | Dorsal root ganglion mechanoreceptor vs. hair cell or photoreceptor |
| Location | Exteroceptor, interoceptor, proprioceptor | Skin touch receptor, baroreceptor, muscle spindle |
| Adaptation rate | Phasic (rapidly adapting) vs. tonic (slowly adapting) | Pacinian corpuscle vs. Merkel cell complex |
| Mechanism | Ionotropic vs. metabotropic | Hair-cell MET channel vs. rhodopsin cascade |

### Biophysical Foundations

#### Ion equilibrium potentials

The equilibrium (reversal) potential of an ion follows the Nernst equation:

$$E_{ion} = \frac{RT}{zF}\ln\frac{[ion]_o}{[ion]_i}$$

where $R$ is the gas constant, $T$ is absolute temperature, $z$ is the ion's valence, $F$ is the Faraday constant, and $[ion]_o$ and $[ion]_i$ are the extracellular and intracellular concentrations. At 37 °C, $RT/F \approx 26.7$ mV.

#### Receptor potential as a conductance-weighted average

If a transduction conductance $g_T$ (reversal potential $E_T$) opens in parallel with a resting leak conductance $g_L$ (reversal potential $E_L$), the steady-state membrane potential is:

$$V_m = \frac{g_L E_L + g_T E_T}{g_L + g_T}$$

Most transduction channels are nonselective cation channels with $E_T \approx 0$ mV. Opening them therefore pulls $V_m$ toward 0 mV (depolarization). The receptor potential saturates as $g_T \gg g_L$, which limits the dynamic range of a single channel population.

#### Stimulus-response relationships

Weber's law describes the just-noticeable difference as a constant fraction of the baseline stimulus:

$$\frac{\Delta I}{I} = k$$

Stevens' power law describes perceived magnitude $\psi$ as a function of stimulus magnitude $\varphi$:

$$\psi = k\,\varphi^{n}$$

The exponent $n$ is below 1 for compressive modalities (brightness, loudness), about 1 for apparent length, and above 1 for expansive modalities (electric shock). These are psychophysical relationships. They reflect the combined behavior of receptors, neural coding, and central processing, and not transduction alone.

#### Receptor potential to spike rate

Many primary afferents convert a sustained receptor potential into a firing rate that adapts toward a steady state. A simple phenomenological model is:

$$r(t) = r_{ss} + (r_0 - r_{ss})\,e^{-t/\tau}$$

where $r_0$ is the initial rate, $r_{ss}$ is the steady-state rate, and $\tau$ is the adaptation time constant. Phasic receptors have $r_{ss} \approx 0$ and tonic receptors have $r_{ss} > 0$.

### Mechanisms by Receptor Strategy

#### Ionotropic and mechanically gated transduction

The stimulus acts on the channel directly, or through a mechanical linkage to it. There is no soluble second messenger, so the latency is short (microseconds to milliseconds).

- **Mechanosensitive channels** respond to membrane tension or to force transmitted through tethers. Examples include Piezo1 and Piezo2, OSCA/TMEM63 (plants and animals), and bacterial MscL and MscS.
- **Thermosensitive channels** are transient receptor potential (TRP) channels whose gating depends strongly on temperature.
- **Ligand-gated ion channels** act as chemoreceptors, as in acid sensing and some salt and sour taste pathways.

#### Metabotropic transduction

A GPCR activates a heterotrimeric G protein. The G protein regulates an effector enzyme that changes the concentration of a second messenger (cAMP, cGMP, IP3, diacylglycerol). The second messenger acts on a channel. Each step can amplify the signal, which makes metabotropic receptors highly sensitive at the cost of latency.

| Feature | Ionotropic or mechanical | Metabotropic |
| --- | --- | --- |
| Latency | Microseconds to milliseconds | Tens of milliseconds to seconds |
| Amplification | Low (about 1:1) | High (cascade) |
| Sensitivity | Moderate | Very high (single photon, single odorant molecule scale) |
| Modulation | Fast, local | Rich, many regulatory sites |
| Typical modalities | Touch, hearing, many thermal responses | Vision, olfaction, most taste |

### Vision: Phototransduction

#### Vertebrate rods

In darkness, a rod photoreceptor is depolarized to about −40 mV. Cyclic GMP (cGMP) keeps cyclic nucleotide-gated (CNG) channels open, and the resulting inward Na⁺ and Ca²⁺ current is the dark current. The rod continuously releases glutamate. Light reduces cGMP, which closes the channels, hyperpolarizes the cell, and reduces glutamate release.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="900" height="340" role="img">

<title>(svg_diagram) Vertebrate Rod Phototransduction Cascade</title>

<rect x="0" y="0" width="900" height="340" fill="`#ffffff`" stroke="`#cccccc`" />

<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="`#222222`">(svg_diagram) Vertebrate Rod Phototransduction Cascade</text>

<rect x="20" y="60" width="170" height="56" rx="6" fill="`#ebf4ff`" stroke="`#2b6cb0`" />

<text x="105" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#222222`">Photon absorbed</text>

<text x="105" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">11-cis to all-trans retinal</text>

<rect x="250" y="60" width="170" height="56" rx="6" fill="`#ebf4ff`" stroke="`#2b6cb0`" />

<text x="335" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#222222`">Rhodopsin* (R*)</text>

<text x="335" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">activated GPCR (Meta II)</text>

<rect x="480" y="60" width="170" height="56" rx="6" fill="`#ebf4ff`" stroke="`#2b6cb0`" />

<text x="565" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#222222`">Transducin (Gt)</text>

<text x="565" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">GDP to GTP exchange</text>

<rect x="710" y="60" width="170" height="56" rx="6" fill="`#ebf4ff`" stroke="`#2b6cb0`" />

<text x="795" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#222222`">PDE6 activated</text>

<text x="795" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">hydrolyzes cGMP to GMP</text>

<line x1="190" y1="88" x2="248" y2="88" stroke="`#444444`" stroke-width="2" marker-end="url(#arr)" />

<line x1="420" y1="88" x2="478" y2="88" stroke="`#444444`" stroke-width="2" marker-end="url(#arr)" />

<line x1="650" y1="88" x2="708" y2="88" stroke="`#444444`" stroke-width="2" marker-end="url(#arr)" />

<line x1="795" y1="116" x2="795" y2="178" stroke="`#444444`" stroke-width="2" marker-end="url(#arr)" />

<rect x="710" y="180" width="170" height="56" rx="6" fill="`#fff5e6`" stroke="`#c05621`" />

<text x="795" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#222222`">cGMP level falls</text>

<text x="795" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">cGMP leaves CNG channels</text>

<rect x="480" y="180" width="170" height="56" rx="6" fill="`#fff5e6`" stroke="`#c05621`" />

<text x="565" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#222222`">CNG channels close</text>

<text x="565" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">Na+ and Ca2+ entry falls</text>

<rect x="250" y="180" width="170" height="56" rx="6" fill="`#fff5e6`" stroke="`#c05621`" />

<text x="335" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#222222`">Hyperpolarization</text>

<text x="335" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">from about -40 mV toward -70 mV</text>

<rect x="20" y="180" width="170" height="56" rx="6" fill="`#fff5e6`" stroke="`#c05621`" />

<text x="105" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#222222`">Less glutamate released</text>

<text x="105" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">signal to bipolar cells</text>

<line x1="710" y1="208" x2="652" y2="208" stroke="`#444444`" stroke-width="2" marker-end="url(#arr)" />

<line x1="480" y1="208" x2="422" y2="208" stroke="`#444444`" stroke-width="2" marker-end="url(#arr)" />

<line x1="250" y1="208" x2="192" y2="208" stroke="`#444444`" stroke-width="2" marker-end="url(#arr)" />

<text x="450" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Termination: rhodopsin kinase (GRK1) plus arrestin quench R*; RGS9 speeds Gt GTP hydrolysis.</text>

<text x="450" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Ca2+ feedback (GCAPs, recoverin, calmodulin) restores cGMP synthesis and drives light adaptation.</text>

<text x="450" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="`#555555`">Simplified schematic; cone cascades use related but distinct isoforms.</text>

</svg>

**Key molecular steps**

1. A photon isomerizes 11-*cis*-retinal, the chromophore bound to opsin, to all-*trans*-retinal. This activates rhodopsin.
2. Activated rhodopsin catalyzes GDP-to-GTP exchange on many transducin (Gt) molecules. This is the first amplification stage.
3. The activated α subunit of transducin binds and activates the effector phosphodiesterase 6 (PDE6).
4. PDE6 hydrolyzes cGMP at a very high catalytic rate (a second amplification stage). Free cGMP falls and CNG channels close.
5. The cell hyperpolarizes and glutamate release decreases. For a rod, a single photon absorption closes enough channels to produce a measurable current change of roughly 1 pA [approximate]. This is why rods approach single-photon sensitivity.
6. Shut-off requires several steps: phosphorylation of rhodopsin by rhodopsin kinase (GRK1), arrestin binding, GTPase acceleration by RGS9, and restoration of cGMP by guanylate cyclase. The calcium sensors GCAP and recoverin regulate this recovery. Ca²⁺ falls as channels close, which stimulates cyclase activity and underlies part of light adaptation.

**Rods vs. cones.** Rods have high sensitivity, slow kinetics, and saturate in bright light. Cones have lower sensitivity, faster kinetics, and resist saturation through stronger adaptation. They use different opsins, in humans three cone opsins (S, M, L) that give trichromatic color vision.

**Invertebrate (rhabdomeric) phototransduction.** In *Drosophila*, rhodopsin activates Gq, which activates phospholipase C (PLC). PLC cleaves PIP2, and the resulting signal opens TRP and TRPL channels. This depolarizes the cell, the opposite polarity of the vertebrate rod. The photoreceptor's microvillar membrane is the sensitive compartment.

**Intrinsically photosensitive retinal ganglion cells.** These cells contain melanopsin, which couples through a Gq-type pathway to TRP channels. They depolarize in response to light and mediate circadian entrainment and the pupillary light reflex.

### Mechanosensation

#### Hair-cell transduction (hearing and balance)

Hair cells in the cochlea and vestibular organs carry a bundle of stereocilia arranged in rows of graded height. Adjacent stereocilia are linked by fine filaments called **tip links**.

1. Sound or head motion deflects the bundle toward the tallest stereocilia.
2. Tension on the tip links, transmitted to a gating spring, pulls open mechanoelectrical transduction (MET) channels at the tips of the shorter stereocilia.
3. K⁺ (and Ca²⁺) enter from the K⁺-rich endolymph. The endocochlear potential of about +80 mV adds to the driving force, so the cell depolarizes.
4. Depolarization opens voltage-gated Ca²⁺ channels at the basal pole. Ca²⁺ triggers glutamate release onto spiral ganglion neurons.
5. Ca²⁺ entering through the MET channel also drives fast and slow adaptation, which resets the operating point of the bundle.

The MET channel complex involves TMC1/TMC2 (the pore-forming subunits, though their precise role has been debated), LHFPL5, TMIE, and CIB2. Tip links are formed by cadherin-23 and protocadherin-15. Mutations in these genes cause hereditary deafness.

The open probability of the transduction channel as a function of bundle displacement $x$ is commonly modeled with a two-state Boltzmann relation:

$$P_o(x) = \frac{1}{1 + \exp\!\left[-\dfrac{z\,(x - x_0)}{k_B T}\right]}$$

where $z$ is the gating force, $x_0$ is the half-activation displacement, $k_B$ is Boltzmann's constant, and $T$ is temperature. A steep sigmoid means that nanometer-scale displacements span the full response range.

#### Touch and skin mechanoreceptors

| Receptor | Adaptation | Typical stimulus | Notes |
| --- | --- | --- | --- |
| Merkel cell-neurite complex | Slow | Sustained pressure, edges, texture | Merkel cells express Piezo2 |
| Meissner corpuscle | Rapid | Light touch, low-frequency flutter | Fingertips, lips |
| Pacinian corpuscle | Rapid | High-frequency vibration | Onion-like lamellae |
| Ruffini ending | Slow | Skin stretch | Often listed as a stretch sensor [classification and function are debated] |

Piezo2 is the principal mechanosensitive channel for light touch and proprioception in mammals. Piezo1 is expressed in many non-neuronal tissues and mediates mechanosensation in blood vessels and red blood cells.

**Role of non-neuronal structures.** Mechanical filtering by accessory structures shapes the response. In the Pacinian corpuscle, the lamellar capsule passes only the dynamic phase of a stimulus. Classical experiments showed that removing the capsule changes the neuron's response from rapidly to slowly adapting. This demonstrates that adaptation can be a property of the surrounding tissue and not only of the channel.

#### Other mechanosensors

- **Muscle spindles and Golgi tendon organs** report muscle length and tension (proprioception).
- **Baroreceptors** detect arterial wall stretch and use mechanosensitive channels in sensory nerve endings.
- **Nematode touch neurons** use the DEG/ENaC channel MEC-4 together with accessory proteins.
- **Bacterial MscL and MscS** protect cells from osmotic lysis by opening in response to membrane tension.

### Chemosensation

#### Olfaction in vertebrates

Olfactory sensory neurons (OSNs) express one olfactory receptor (OR) gene from a large family of GPCRs, with about 400 functional OR genes in humans and about 1,000 in mice [approximate]. The odorant-binding cascade is:

1. An odorant binds an OR.
2. The OR activates the olfactory G protein, G<sub>olf</sub>.
3. G<sub>olf</sub> activates adenylyl cyclase III, which raises cAMP.
4. cAMP opens CNG channels (CNGA2, CNGA4, CNGB1b). Na⁺ and Ca²⁺ enter and the cell depolarizes.
5. Ca²⁺ opens a Ca²⁺-activated Cl⁻ channel (ANO2/TMEM16B). In OSNs the intracellular Cl⁻ concentration is high, so Cl⁻ exits and further depolarizes the cell, which amplifies the signal.
6. The cell fires action potentials that travel to the olfactory bulb. All OSNs expressing the same OR converge onto the same glomeruli.

A single odorant typically activates multiple ORs, and a single OR responds to multiple odorants. Odor identity is thus encoded combinatorially.

#### Olfaction in insects

Insect odorant receptors work differently. A variable OR subunit forms a heteromeric ligand-gated cation channel with a conserved co-receptor, Orco. Insects also use ionotropic receptors (IRs), which are related to ionotropic glutamate receptors. This is an example of convergent evolution of chemosensory function from different protein families.

#### Taste (gustation)

| Taste quality | Receptor | Signaling |
| --- | --- | --- |
| Sweet | T1R2 + T1R3 (GPCR heterodimer) | G protein (gustducin), PLCβ2, IP3R3, TRPM5 |
| Umami | T1R1 + T1R3 | Same downstream pathway |
| Bitter | T2R family (about 25 in humans) | Same downstream pathway |
| Sour | Proton-sensing channel OTOP1 | Proton influx depolarizes sour cells |
| Salty | ENaC (amiloride-sensitive, low salt) | Na⁺ influx; high-salt aversion uses additional pathways [mechanisms still being characterized] |

In sweet, umami, and bitter cells, the common pathway is PLCβ2 → IP3 → Ca²⁺ release from stores → TRPM5 opening. Depolarization opens CALHM channels, which release ATP as the transmitter onto gustatory afferents. These taste-cell types are generally "labeled lines": cells tuned to one quality project to dedicated afferent populations. How strictly this holds in the periphery has been debated.

#### Other chemosensory systems

- **Vomeronasal and trace-amine pathways** detect pheromones and other social cues through families of GPCRs in many mammals.
- **Carotid body glomus cells** sense low O₂, and **central chemoreceptors** sense CO₂/pH.
- **Chemical nociception** involves TRPV1 (capsaicin, heat) and TRPA1 (reactive electrophiles such as those in wasabi and mustard oil).

### Thermosensation and Nociception

| Channel | Approximate activation | Agonists | Role |
| --- | --- | --- | --- |
| TRPV1 | Above about 43 °C | Capsaicin, protons | Noxious heat, inflammatory pain |
| TRPV2 | Above about 52 °C | Various | High-threshold heat |
| TRPM8 | Below about 26 °C | Menthol, icilin | Innocuous cool |
| TRPA1 | Reactive compounds; cold role debated | Mustard oil, allicin | Chemical irritants |

Voltage-gated sodium channels Nav1.7, Nav1.8, and Nav1.9 are key for action potential initiation and propagation in nociceptors. Loss-of-function mutations in *SCN9A* (Nav1.7) cause congenital insensitivity to pain, and gain-of-function mutations cause pain disorders. Temperature thresholds above are approximate and vary with species, cell context, and measurement conditions.

### Electroreception and Magnetoreception

- **Electroreception.** Sharks, rays, and some other fishes have ampullae of Lorenzini, which detect extremely small voltage gradients using voltage-sensitive Ca²⁺ channels in electroreceptor cells. Platypuses have electroreceptors in the bill. Weakly electric fish generate and sense their own electric fields.
- **Magnetoreception.** Several animals orient using the Earth's magnetic field, but the molecular transduction mechanism is not established. The main hypotheses are a cryptochrome-based radical-pair mechanism and magnetite-based detection. [Unverified] Neither has been conclusively demonstrated as a transduction mechanism in a vertebrate sensory cell.

### Adaptation

Adaptation shifts the stimulus-response curve so that a limited-range receptor can operate over a wide range of stimulus intensities. It occurs at several levels:

- **Channel level.** Ca²⁺-dependent modulation of CNG channels in photoreceptors and OSNs, and Ca²⁺-dependent resetting of the gating spring in hair cells.
- **Cascade level.** Phosphorylation and arrestin binding of GPCRs, regulation of PDE and cyclase activity.
- **Structural level.** Mechanical filtering by accessory structures such as the Pacinian corpuscle capsule.
- **Spike level.** Inactivation of voltage-gated sodium channels and slow potassium currents reduce firing during a sustained input.
- **Network level.** Lateral inhibition and gain control in downstream neurons.

Behavior of the adaptation time constants varies with species, receptor type, and temperature.

### Worked Example: Numerical Models of Transduction

The script below computes Nernst potentials, a conductance-weighted receptor potential, a rod current model, spike-rate adaptation, and Stevens' power law ratios. The values are illustrative, and the output depends on the constants chosen and on floating-point formatting.

```python
import math

R, F, T = 8.314, 96485, 310.15

def nernst(z, co, ci):
    return (R * T / (z * F)) * math.log(co / ci) * 1000

print("Nernst (37 C)")
for name, (z, co, ci) in {"K+": (1, 5, 140), "Na+": (1, 145, 12), "Ca2+": (2, 2, 0.0001)}.items():
    print(f"  E_{name:<4} = {nernst(z, co, ci):7.1f} mV")

print("Receptor potential, V = (gL*EL + gT*ET)/(gL + gT)")
EL, ET = -70.0, 0.0
for r in (0, 0.1, 0.25, 0.5, 1, 2, 4):
    V = (EL + r * ET) / (1 + r)
    print(f"  gT/gL = {r:<5} -> Vm = {V:6.2f} mV")

print("Rod current vs cGMP (I/I_dark = c^n, n = 3)")
for drop in (0.0, 0.05, 0.10, 0.20, 0.30, 0.50):
    c = 1 - drop
    print(f"  cGMP drop {drop*100:4.0f}% -> current drop {(1 - c**3)*100:5.1f}%")

print("Adaptation, r(t) = r_ss + (r0 - r_ss) exp(-t/tau), r0 = 100 Hz")
print("  t (s)   phasic   tonic")
for t in (0, 0.5, 1, 2, 4, 8):
    ph = 0 + (100 - 0) * math.exp(-t / 0.5)
    to = 40 + (100 - 40) * math.exp(-t / 2.0)
    print(f"  {t:<6}  {ph:6.1f}   {to:6.1f}")

print("Stevens power law, response ratio when stimulus doubles")
for name, n in {"Brightness (point source)": 0.5, "Brightness (5 deg target)": 0.33, "Loudness": 0.67, "Apparent length": 1.0, "Electric shock": 3.5}.items():
    print(f"  {name:<26} n={n:<4} ratio = {2**n:5.2f}")
```

**Output**

```text
Nernst (37 C)
  E_K+   =   -89.1 mV
  E_Na+  =    66.6 mV
  E_Ca2+ =   132.3 mV
Receptor potential, V = (gL*EL + gT*ET)/(gL + gT)
  gT/gL = 0     -> Vm = -70.00 mV
  gT/gL = 0.1   -> Vm = -63.64 mV
  gT/gL = 0.25  -> Vm = -56.00 mV
  gT/gL = 0.5   -> Vm = -46.67 mV
  gT/gL = 1     -> Vm = -35.00 mV
  gT/gL = 2     -> Vm = -23.33 mV
  gT/gL = 4     -> Vm = -14.00 mV
Rod current vs cGMP (I/I_dark = c^n, n = 3)
  cGMP drop    0% -> current drop   0.0%
  cGMP drop    5% -> current drop  14.3%
  cGMP drop   10% -> current drop  27.1%
  cGMP drop   20% -> current drop  48.8%
  cGMP drop   30% -> current drop  65.7%
  cGMP drop   50% -> current drop  87.5%
Adaptation, r(t) = r_ss + (r0 - r_ss) exp(-t/tau), r0 = 100 Hz
  t (s)   phasic   tonic
  0        100.0    100.0
  0.5       36.8     86.7
  1         13.5     76.4
  2          1.8     62.1
  4          0.0     48.1
  8          0.0     41.1
Stevens power law, response ratio when stimulus doubles
  Brightness (point source)  n=0.5  ratio =  1.41
  Brightness (5 deg target)  n=0.33 ratio =  1.26
  Loudness                   n=0.67 ratio =  1.59
  Apparent length            n=1.0  ratio =  2.00
  Electric shock             n=3.5  ratio = 11.31
```

**Interpretation**

- **Nernst potentials.** The K⁺ equilibrium potential is strongly negative and the Na⁺ and Ca²⁺ potentials are strongly positive. Opening a nonselective cation channel therefore drives the membrane toward 0 mV. The Ca²⁺ value assumes 2 mM extracellular and 100 nM intracellular Ca²⁺.
- **Receptor potential.** The depolarization saturates as $g_T/g_L$ grows. Going from a ratio of 0 to 1 produces a 35 mV shift, while going from 1 to 4 adds only 21 mV more. This compressive behavior sets the dynamic range of a single transduction channel population.
- **Rod current.** Because several cGMP molecules must bind each CNG channel (cooperativity), a small fractional fall in cGMP produces a larger fractional fall in current. A 10% fall in cGMP closes about 27% of the current, and a 20% fall closes about half. This is a simplification that treats the Hill relation as a power law at low channel occupancy. Real CNG channels saturate at high cGMP.
- **Adaptation.** The phasic unit decays toward zero within a few seconds, and the tonic unit settles at a nonzero plateau (40 Hz in this model). The time constants are illustrative and not measurements from a specific receptor.
- **Stevens' law.** Doubling the stimulus raises the perceived magnitude by about 1.4 times for point-source brightness, about 2 times for apparent length, and about 11 times for electric shock. The exponent depends on the stimulus conditions, as shown by the two brightness cases.

### Encoding Stimulus Properties

| Property | Typical neural code |
| --- | --- |
| Intensity | Spike rate, number of recruited receptors (population size), and graded receptor potential amplitude |
| Duration | Persistence of firing in tonic receptors, onset and offset responses in phasic receptors |
| Location | Receptive field position and topographic maps |
| Quality (modality) | Which receptor type is activated (labeled line) and population patterns (combinatorial codes) |
| Timing | Phase locking to periodic stimuli (e.g., auditory nerve at low frequencies) |

#### Receptive fields and sensitivity

A receptive field is the region of stimulus space that alters a neuron's response. Skin mechanoreceptors in the fingertips have small receptive fields (high acuity), while those on the back have large ones. Lateral inhibition between neighboring receptors sharpens spatial contrast.

#### Noise and detection limits

Thermal noise in channels and biochemical cascades limits sensitivity. Rod photoreceptors reliably signal single photons because the dark noise (spontaneous isomerization of rhodopsin, and spontaneous PDE activation) is low. Classic psychophysics found that perception of a faint flash requires several photons absorbed within a short interval. Hair cells detect displacements near the thermal motion of the bundle. Such limits are often discussed in terms of signal detection theory, where sensitivity depends on both the signal strength and the noise.

### Common Experimental Methods

- **Patch-clamp recording** of receptor cells measures transduction currents, with suction-electrode recordings used for photoreceptor outer segments.
- **Heterologous expression** of candidate receptors (for example, in HEK293 cells or *Xenopus* oocytes) tests whether a protein is sufficient to confer a response.
- **Calcium imaging** reports activity in many sensory neurons at once.
- **Genetic knockouts and optogenetics** test the necessity of a gene and manipulate defined cell types.
- **Cryo-EM** reveals structures of channels such as Piezo, TRP channels, CNG channels, and OTOP1.
- **Psychophysics** links receptor properties to behavior.

### Clinical and Applied Connections

- **Retinitis pigmentosa** and other retinal degenerations often involve mutations in phototransduction genes (rhodopsin, PDE6, CNG channel subunits).
- **Hereditary deafness** results from mutations in hair-cell transduction components (tip-link cadherins, TMC1, LHFPL5).
- **Congenital insensitivity to pain** arises from Nav1.7 loss of function. Nav1.8 and TRPV1 are targets in analgesic development.
- **Anosmia and taste disorders** can follow infection, head injury, or aging, and affect receptor turnover and neural pathways.
- **Prosthetics.** Cochlear implants bypass hair-cell transduction by stimulating the auditory nerve directly. Retinal prostheses and optogenetic therapies are designed to restore light responses.

### Common Misconceptions

- **"Photoreceptors fire action potentials when they see light."** Rods and cones produce graded membrane potential changes and do not fire spikes. Retinal ganglion cells fire spikes.
- **"Light depolarizes all photoreceptors."** Vertebrate rods and cones hyperpolarize. Invertebrate rhabdomeric photoreceptors depolarize.
- **"The nose, tongue, and skin have one receptor for each quality."** Olfaction uses combinatorial codes over hundreds of receptors. Taste and touch use multiple receptor types with overlapping properties.
- **"Adaptation is always in the receptor molecule."** It can arise from accessory structures, second-messenger feedback, spike generation, or later network processing.
- **"Transduction and perception are the same thing."** Transduction is the first step. Perception depends on neural processing across many stages.
- **"The tongue map assigns each taste to a region."** Receptor cells for all five qualities are distributed across the tongue, with modest differences in sensitivity.

**Conclusion**

Sensory transduction turns diverse physical and chemical stimuli into a common electrical language through a small set of strategies. Direct mechanical or ligand gating of channels gives speed, and GPCR cascades give amplification and sensitivity. Rods, hair cells, olfactory neurons, taste cells, and thermo- and nociceptors illustrate the range of solutions. Across all of them, the receptor potential is shaped by conductance changes, constrained by ion gradients, and scaled by adaptation before it is encoded for the nervous system. Open questions include the exact composition and gating of the hair-cell MET channel, the mechanisms of magnetoreception, how peripheral taste and touch codes are organized, and how receptor-level properties map onto perception.

**Related Topics**

- Phototransduction kinetics and photoreceptor adaptation models
- The auditory pathway and cochlear mechanics
- Vestibular system and balance
- Somatosensory system: touch, proprioception, and pain pathways
- Olfactory coding and glomerular organization
- Taste cell biology and the neural coding of taste
- TRP channel family structure and gating
- Piezo channels and mechanobiology
- G protein signaling and second messenger systems
- Signal detection theory and psychophysics
- Sensory evolution and comparative sensory ecology
- Sensory prosthetics and gene therapy for sensory loss