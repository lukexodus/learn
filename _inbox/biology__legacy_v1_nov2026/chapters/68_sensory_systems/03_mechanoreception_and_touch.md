## Mechanoreception and Touch


### Overview

**Mechanoreception** is the detection of mechanical energy (force, pressure, stretch, vibration, shear, and fluid motion) and its conversion into electrical signals by specialized cells. **Touch**, or the somatosensory sense of mechanical contact, is the mechanoreceptive modality of the skin. The same biophysical principles also underlie hearing, balance, proprioception, blood-pressure monitoring, and mechanosensation in invertebrates, plants, and bacteria.

Mechanoreception has four stages:

1. A mechanical stimulus deforms tissue.
2. Accessory structures (capsules, lamellae, hair bundles, cytoskeleton) filter and shape that deformation.
3. Mechanically gated ion channels open and produce a graded receptor potential.
4. The nervous system decodes the resulting spike patterns into the quality, location, intensity, and timing of the contact.

**Key Points**

- Mechanotransduction is typically very fast (sub-millisecond to a few milliseconds), because force gates ion channels directly instead of acting through slow second-messenger cascades.
- The skin contains several distinct classes of low-threshold mechanoreceptors (LTMRs), each tuned to different stimulus features. Together they provide a parallel, multi-channel representation of touch.
- Piezo2 is the principal mechanotransduction channel for touch and proprioception in mammals. Hair cells use a different channel complex.
- Touch information reaches the cortex mainly via the dorsal column–medial lemniscal pathway, and primary somatosensory cortex (S1) is organized as a somatotopic map.

### Foundational Terminology

| Term | Definition |
| --- | --- |
| Mechanoreceptor | A receptor whose adequate stimulus is mechanical deformation |
| Mechanotransduction | Conversion of a mechanical stimulus into an electrical or biochemical signal |
| Low-threshold mechanoreceptor (LTMR) | A touch receptor activated by innocuous mechanical stimuli |
| Adaptation | Decline in response during a sustained, constant stimulus |
| Slowly adapting (SA) / tonic | Continues to fire throughout a maintained indentation |
| Rapidly adapting (RA) / fast adapting (FA) / phasic | Fires mainly at stimulus onset, offset, or during change |
| Receptive field | The skin region where a stimulus alters a neuron's firing |
| Glabrous skin | Hairless skin (palms, soles, lips) |
| Primary afferent | A sensory neuron with its cell body in a dorsal root or trigeminal ganglion |
| Somatotopy | Orderly mapping of body surface onto neural tissue |
| Microneurography | Recording from single human afferents through a needle electrode in a peripheral nerve |
| Haptics | The study of active, exploratory touch |

### Physical Basis of Tactile Stimuli

Mechanical stimuli are described by their physical parameters:

- **Pressure** is force per unit area:

$$P = \frac{F}{A}$$

A 1 N force applied through a 1 mm² contact corresponds to $10^{6}$ Pa (1 MPa).

- **Strain** is fractional deformation, and **stress** is internal force per unit area. Receptors respond to the local strain or strain-energy distribution in the surrounding tissue, which is shaped by the viscoelastic properties of skin.
- **Vibration** is oscillatory displacement characterized by frequency and amplitude. Skin vibrations propagate as surface waves and shear waves, and they can excite receptors well away from the contact site.
- **Shear and slip** are forces tangential to the skin surface, which are critical for grip control.

Skin is viscoelastic and nonlinear. The mechanical response therefore depends on indentation speed, previous history, and hydration, and the corresponding receptor responses vary across individuals and conditions.

### Molecular Mechanisms of Mechanotransduction

#### Two Conceptual Gating Models

Mechanically gated channels are generally described by one of two models, and some channels may combine features of both.

```mermaid
flowchart TD
    A["Mechanical stimulus"] --> B{"How is force delivered to the channel?"}
    B -->|"Force-from-lipid"| C["Membrane tension or curvature changes"]
    C --> D["Channel area or shape change favors open state"]
    B -->|"Force-from-filament (tether)"| E["Extracellular matrix or cytoskeletal tether is tensioned"]
    E --> F["Tether pulls on channel gating element"]
    D --> G["Channel opens: cation influx"]
    F --> G
    G --> H["Depolarizing receptor potential"]
```

- **Force-from-lipid (membrane tension) model.** Force is transmitted through the lipid bilayer. Tension or curvature changes bias the channel toward a state with larger in-plane area. Bacterial MscL and MscS, mammalian Piezo channels, and K2P channels are of this type.
- **Force-from-filament (tether) model.** A protein or cytoskeletal tether links the channel to the extracellular matrix or cytoskeleton. Hair-cell tip links and the *Drosophila* NOMPC channel are examples.

A simple two-state thermodynamic description of tension gating is the Boltzmann relation:

$$P_o = \left[1 + \exp\left(\frac{-\Delta A\,(T - T_{1/2})}{k_B \Theta}\right)\right]^{-1}$$

Here $P_o$ is open probability, $\Delta A$ is the in-plane area change on opening, $T$ is membrane tension, $T_{1/2}$ is the tension for half-maximal activation, $k_B$ is Boltzmann's constant, and $\Theta$ is absolute temperature. Reported $T_{1/2}$ values for Piezo channels are on the order of a few mN/m and vary by preparation and method [Inference: values depend on experimental conditions].

#### Key Mechanosensitive Channel Families

| Channel / family | Organism / tissue | Notes |
| --- | --- | --- |
| **Piezo1** | Mammals: endothelium, red blood cells, epithelia, many others | Senses shear, stretch, and tissue stiffness. Loss-of-function and gain-of-function mutations cause lymphatic dysplasia and hereditary xerocytosis respectively |
| **Piezo2** | Mammals: touch neurons (DRG, trigeminal), Merkel cells, proprioceptors, some visceral afferents | Principal touch and proprioception channel; rapidly inactivating, nonselective cation current |
| **TMC1/TMC2 complex** | Cochlear and vestibular hair cells | Part of the mechanotransduction complex at the tips of stereocilia; TMC1 variants cause hereditary deafness |
| **DEG/ENaC (MEC-4/MEC-10)** | *C. elegans* touch receptor neurons | Together with stomatin-like MEC-2 and microtubules, mediates gentle touch |
| **NOMPC (TRPN1)** | *Drosophila* bristle and chordotonal neurons | Long ankyrin-repeat region acts as a gating spring; a tether-type channel |
| **K2P (TREK-1, TREK-2, TRAAK)** | Mammalian sensory neurons, nodes of Ranvier | Mechanically activated K⁺ channels that modulate excitability |
| **OSCA/TMEM63** | Plants and animals | Mechanosensitive cation channel family linked to osmotic and mechanical stress |
| **MscL / MscS** | Bacteria | Pressure-relief valves against osmotic shock; model systems for tension gating |

#### Piezo Channel Structure

Piezo1 and Piezo2 are large homotrimeric proteins with a propeller-like architecture. A central pore is surrounded by three curved blade-like arms that deform the membrane into a local dome. Flattening of the dome under tension is thought to open the pore (a membrane-curvature version of the force-from-lipid model).

#### Human Genetics of PIEZO2

- Individuals with biallelic loss-of-function *PIEZO2* variants show markedly reduced discriminative touch and impaired proprioception (with ataxic gait and difficulty with fine motor tasks), while pain and temperature sensation are largely preserved.
- Gain-of-function variants are associated with distal arthrogryposis syndromes.

These human findings are strong evidence that Piezo2 contributes to normal touch and body-position sensing.

### Cutaneous Low-Threshold Mechanoreceptors

#### Skin Architecture and Receptor Placement

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" role="img">

<title>Mechanoreceptor locations in glabrous skin (svg_diagram)</title>

<text x="400" y="18" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Mechanoreceptor Locations in Glabrous Skin (svg_diagram)</text>

<rect x="90" y="30" width="700" height="50" fill="`#e8b9a0`" fill-opacity="0.35" stroke="#888" />

<rect x="90" y="80" width="700" height="110" fill="`#d98c7a`" fill-opacity="0.25" stroke="#888" />

<rect x="90" y="190" width="700" height="100" fill="`#e6c76a`" fill-opacity="0.25" stroke="#888" />

<text x="10" y="60" font-size="12" fill="currentColor">Epidermis</text>

<text x="10" y="140" font-size="12" fill="currentColor">Dermis</text>

<text x="10" y="245" font-size="12" fill="currentColor">Hypodermis</text>

<ellipse cx="170" cy="74" rx="12" ry="7" fill="`#4a90d9`" fill-opacity="0.6" stroke="#888" />

<line x1="170" y1="81" x2="170" y2="300" stroke="#888" stroke-width="1.5" />

<text x="170" y="52" text-anchor="middle" font-size="11" fill="currentColor">Merkel complex (SA I)</text>

<ellipse cx="290" cy="100" rx="14" ry="18" fill="`#4aa86a`" fill-opacity="0.5" stroke="#888" />

<line x1="290" y1="118" x2="290" y2="300" stroke="#888" stroke-width="1.5" />

<text x="308" y="140" font-size="11" fill="currentColor">Meissner corpuscle (RA I)</text>

<ellipse cx="450" cy="150" rx="24" ry="9" fill="`#d9a04a`" fill-opacity="0.55" stroke="#888" />

<line x1="450" y1="159" x2="450" y2="300" stroke="#888" stroke-width="1.5" />

<text x="480" y="154" font-size="11" fill="currentColor">Ruffini ending (SA II)</text>

<ellipse cx="560" cy="240" rx="32" ry="22" fill="none" stroke="#888" stroke-width="1.5" />

<ellipse cx="560" cy="240" rx="23" ry="15" fill="none" stroke="#888" stroke-width="1.5" />

<ellipse cx="560" cy="240" rx="14" ry="9" fill="none" stroke="#888" stroke-width="1.5" />

<ellipse cx="560" cy="240" rx="6" ry="4" fill="`#9a5ad9`" fill-opacity="0.6" stroke="#888" />

<line x1="560" y1="262" x2="560" y2="300" stroke="#888" stroke-width="1.5" />

<text x="600" y="244" font-size="11" fill="currentColor">Pacinian corpuscle (RA II)</text>

<line x1="720" y1="300" x2="720" y2="62" stroke="#888" stroke-width="1.5" />

<line x1="720" y1="62" x2="708" y2="40" stroke="#888" stroke-width="1.5" />

<line x1="720" y1="62" x2="732" y2="40" stroke="#888" stroke-width="1.5" />

<text x="730" y="120" font-size="11" fill="currentColor">Free endings</text>

<text x="400" y="320" text-anchor="middle" font-size="11" fill="currentColor">Axons run to the dorsal root ganglion and spinal cord</text>

</svg>

#### The Four Classical Glabrous-Skin Channels

Recordings from human afferents (microneurography) identified four types of Aβ mechanoreceptive units in glabrous skin. These are described by adaptation speed (SA versus FA/RA) and receptive field size (type I small and sharply bordered, type II large and diffuse).

| Unit (anatomical correlate) | Adaptation | Receptive field | Preferred stimulus | Principal perceptual role |
| --- | --- | --- | --- | --- |
| SA-I (Merkel cell–neurite complex) | Slow | Small, sharp borders | Sustained indentation, edges, curvature, points | Form, spatial detail, fine texture |
| FA-I / RA-I (Meissner corpuscle) | Rapid | Small, sharp borders | Low-frequency vibration (flutter, roughly 10–50 Hz), skin motion | Slip detection, grip adjustment, motion |
| SA-II (Ruffini-like ending) | Slow | Large, diffuse borders | Lateral skin stretch | Hand shape and finger position (proprioceptive-like cues) |
| FA-II / RA-II (Pacinian corpuscle) | Rapid | Large, diffuse borders | High-frequency vibration (peak near 200–300 Hz) | Vibration transmitted through objects and tools, fine texture |

In the glabrous skin of the human hand, FA-I units are the most numerous (roughly 40% of the approximately 17,000 mechanoreceptive units), followed by SA-I, SA-II, and FA-II. Innervation density is highest at the fingertips and falls with distance toward the palm. These figures are approximate and derive from sampling studies.

#### Structure–Function Details

- **Merkel cell–neurite complexes** consist of a non-neuronal Merkel cell in the basal epidermis in synaptic contact with an Aβ afferent. Both the Merkel cell (which uses Piezo2) and the afferent terminal contribute to the sustained response. Merkel cells cluster at touch domes in hairy skin and at the base of epidermal ridges in glabrous skin.
- **Meissner corpuscles** are encapsulated terminals in the dermal papillae of glabrous skin. They are sensitive to small skin movements and are central to detecting slip.
- **Pacinian corpuscles** are large (up to about 1 mm wide and 2 mm long) onion-like structures in the deep dermis and hypodermis, with a central afferent terminal surrounded by concentric lamellae.
- **Ruffini endings** are spindle-shaped, collagen-associated terminals responding to skin stretch. Their precise anatomical identity in human glabrous skin has been debated, so the SA-II unit class is not always attributed to classical Ruffini corpuscles.

#### Pacinian Corpuscle as a Mechanical Filter

The lamellae of a Pacinian corpuscle redistribute the force from a sustained indentation, so the central axon is stimulated mainly at onset and offset. A first-order high-pass description is:

$$H(s) = \frac{\tau s}{1 + \tau s}, \qquad f_c = \frac{1}{2\pi\tau}$$

Here $\tau$ is the filter time constant and $f_c$ is the cutoff frequency. Real corpuscles are band-pass overall, because the axonal membrane and tissue mechanics also limit high-frequency response, which produces the best frequency near 250 Hz. Experimentally removing the lamellae converts the response from rapidly to slowly adapting, showing that adaptation arises in part from accessory structures.

#### Hairy-Skin Mechanoreceptors

Hairy skin adds receptor types associated with hair follicles and touch domes.

| LTMR class | Fiber | Ending | Properties |
| --- | --- | --- | --- |
| Aβ SA-LTMR | Aβ | Merkel complex (touch dome) | Sustained response to indentation |
| Aβ RA-LTMR | Aβ | Lanceolate endings, other | Responds to hair movement and skin motion |
| Aβ field-LTMR | Aβ | Circumferential/other endings | Large receptive fields, responds to skin stretch |
| Aδ-LTMR (D-hair) | Aδ (thin myelin) | Lanceolate endings (down hairs) | Exquisitely sensitive to hair deflection; very fast adaptation |
| C-LTMR (C-tactile, CT) | C (unmyelinated) | Lanceolate endings | Responds to slow, gentle stroking; linked to affective touch |

#### Affective Touch

C-tactile (CT) afferents in human hairy skin respond best to gentle stroking at about 1–10 cm/s at skin temperature. In psychophysical studies, stroking at those velocities is rated as most pleasant, so CT afferents are thought to carry the emotional and social component of touch, in contrast to the discriminative component carried by Aβ fibers.

### Primary Afferent Classes: Speed and Information

| Fiber class | Approximate diameter | Approximate conduction velocity | Touch-related role |
| --- | --- | --- | --- |
| Aβ | 5–12 µm | 30–70 m/s | Discriminative touch, vibration, proprioception |
| Aδ | 2–5 µm | 12–30 m/s | D-hair LTMRs, cold, fast pain |
| C | 0.4–1.2 µm | 0.5–2 m/s | C-tactile afferents, slow pain, warmth |

Values are approximate and differ among references and species.

### Central Pathways for Touch

#### Dorsal Column–Medial Lemniscal Pathway

```mermaid
flowchart TD
    A["Aβ primary afferent, cell body in dorsal root ganglion"] --> B["Ascends ipsilaterally in dorsal columns"]
    B --> C["Fasciculus gracilis (legs) and fasciculus cuneatus (arms)"]
    C --> D["Synapse in nucleus gracilis / nucleus cuneatus (medulla)"]
    D --> E["Decussation as internal arcuate fibers"]
    E --> F["Medial lemniscus (contralateral)"]
    F --> G["Ventral posterolateral nucleus (VPL) of thalamus"]
    G --> H["Primary somatosensory cortex S1 (postcentral gyrus)"]
    H --> I["Secondary somatosensory cortex and posterior parietal cortex"]
```

- Touch and proprioceptive information from the body ascends in the **dorsal columns** without synapsing until the medulla. This explains why the pathway conveys fast, precisely localized information.
- Because of the crossing in the medulla, left-body touch is represented in the right cerebral cortex and vice versa.
- Touch from the face is carried by the trigeminal nerve to the principal sensory nucleus of the trigeminal complex, then to the ventral posteromedial (VPM) nucleus of the thalamus.
- Some tactile information also ascends in the anterolateral (spinothalamic) system, so lesions of the dorsal columns seldom abolish all touch.
- Primary afferent collaterals enter the dorsal horn (mainly laminae III–V for Aβ LTMRs) and contribute to spinal reflexes and local circuits, including interactions with nociceptive transmission, as in the gate control concept.

#### Primary Somatosensory Cortex (S1)

S1 lies in the postcentral gyrus and comprises Brodmann areas 3a, 3b, 1, and 2.

| Area | Main input / function |
| --- | --- |
| 3a | Proprioceptive input from muscle |
| 3b | Cutaneous input; basic tactile features |
| 1 | Texture and more complex cutaneous features |
| 2 | Combines cutaneous and proprioceptive input; shape and size |

Within S1, body parts are mapped in a **somatotopic** arrangement (the sensory homunculus), with disproportionately large areas for the fingertips, lips, and tongue, reflecting receptor density instead of body size. Cortical maps are plastic. Examples include expanded finger representation in Braille readers and reorganization after amputation or nerve injury.

Higher-order areas, including secondary somatosensory cortex and posterior parietal cortex, integrate touch bilaterally, combine it with proprioception and vision, and support object recognition (stereognosis).

### Perception of Touch

#### Spatial Acuity

Spatial acuity depends on receptor density, receptive field size, and cortical magnification. Classical two-point discrimination thresholds (approximate values) illustrate this.

| Body region | Approximate two-point threshold |
| --- | --- |
| Fingertip | 2–3 mm |
| Lip | A few mm |
| Palm | About 10 mm |
| Back | 40 mm or more |

On the fingertip, the grating orientation threshold, a more reliable measure of spatial resolution, is about 1 mm, consistent with the resolution of SA-I afferents.

#### Texture, Shape, and Motion

The **duplex theory of texture perception** holds that coarse features (larger than about 1 mm) are coded spatially by SA-I afferent activity, whereas fine textures are coded by vibrations in the contact (generated by finger movement) detected by FA-I and Pacinian afferents. Shape and curvature rely on spatial patterns of SA-I activity, and motion direction relies on sequential activation of afferents.

#### Active Touch and Exploratory Procedures

Humans use stereotyped hand movements to extract object properties:

| Property | Exploratory procedure |
| --- | --- |
| Texture | Lateral motion |
| Hardness | Pressure |
| Temperature | Static contact |
| Weight | Unsupported holding |
| Global shape and volume | Enclosure |
| Exact shape | Contour following |

Active touch is more informative than passive touch because movement, proprioception, and efference copy combine with cutaneous signals.

#### Adaptation and Tactile Illusions

- Sustained uniform contact (clothing, a ring) becomes imperceptible because of receptor and central adaptation.
- The cutaneous rabbit and other illusions demonstrate that the brain infers location and motion from sparse temporal and spatial input.

### Mechanoreception Beyond Cutaneous Touch

#### Proprioception and Muscle Mechanoreceptors

- **Muscle spindles** lie parallel to muscle fibers and signal length and rate of change via Group Ia and II afferents. Their sensitivity is adjusted by gamma motor neurons.
- **Golgi tendon organs** lie in series with the muscle and signal force through Group Ib afferents.
- **Joint and skin stretch receptors** supplement these signals. Piezo2 is important for proprioceptor function in mice and humans.

#### Hair Cells

Hair cells in the cochlea, vestibular organs, and fish lateral line are secondary mechanoreceptors. Deflection of the stereociliary bundle toward its tallest row tensions tip links, opens transduction channels at the stereocilia tips, and admits K⁺ (and Ca²⁺) into the cell, because the endolymph surrounding the bundle is K⁺-rich. The resulting depolarization releases glutamate onto afferent neurons, and deflection in the opposite direction hyperpolarizes the cell. Mammalian cochlear hair cells do not meaningfully regenerate.

#### Visceral and Cardiovascular Mechanoreceptors

- **Arterial baroreceptors** (carotid sinus via the glossopharyngeal nerve, aortic arch via the vagus nerve) fire with increasing arterial pressure and drive reflex control of heart rate and vessel tone.
- **Lung stretch receptors** mediate the Hering–Breuer reflex.
- **Endothelial cells** use Piezo1 and other mechanosensors to respond to shear stress, which influences vascular development and tone.

#### Comparative Mechanoreception

- **Mammalian whiskers (vibrissae)** are richly innervated, with Merkel complexes and lanceolate endings. In rodents, whisker information is mapped onto "barrels" in somatosensory cortex.
- **Star-nosed mole** has about 25,000 Eimer's organs on its nasal star, an extreme specialization for touch.
- **Insects** use campaniform sensilla (cuticle strain), hair sensilla, chordotonal organs, and Johnston's organ (antennal vibration and hearing).
- **Fish and amphibians** use the lateral line neuromasts to detect water flow.
- **Plants** exhibit rapid touch responses. For example, the Venus flytrap closes its trap if a trigger hair is stimulated twice in short succession (within roughly 20 s), and Mimosa folds its leaflets on touch. Touch-induced gene expression has been documented in several species.
- **Bacteria** use MscL and MscS to avoid osmotic lysis.

### Quantitative Worked Examples

**Example**

*Semmes–Weinstein monofilament numbering.* Monofilament tests assess light-touch sensitivity. The filament number is defined as:

$$N = \log_{10}(10F)$$

where $F$ is the buckling force in milligrams. Rearranging gives $F = 10^{N}/10$ mg. For $N = 2.83$ (the nominal normal fingertip threshold):

$$F = \frac{10^{2.83}}{10} \approx 67.6\ \text{mg} \approx 0.66\ \text{mN}$$

For $N = 3.61$:

$$F = \frac{10^{3.61}}{10} \approx 407\ \text{mg} \approx 4\ \text{mN}$$

A patient who feels only the 3.61 filament has a threshold roughly six times higher in force than the nominal normal value, consistent with diminished light-touch sensitivity (clinical interpretation also depends on site and filament set).

**Example**

*Receptor density and acuity.* If the two-point threshold is 2 mm at the fingertip and 40 mm on the back, the linear resolution differs by a factor of 20, so receptive-field areas (and inversely, innervation density per unit area) differ by roughly $20^2 = 400$-fold. [Inference: this is a simplified geometric estimate, and actual density ratios are smaller because cortical and receptor-field factors also contribute.]

**Example**

*Modeling rapid versus slow adaptation.* A rapidly adapting afferent responds to a step indentation approximately as a decaying exponential with $r_{ss}=0$, while a slowly adapting afferent decays to a nonzero plateau. The following code compares them using normalized rates.

```python
import math

def ra(t, tau=0.02):
    """Rapidly adapting: decays toward zero."""
    return math.exp(-t / tau)

def sa(t, tau=2.0, r_ss=0.4):
    """Slowly adapting: decays toward a sustained plateau."""
    return r_ss + (1 - r_ss) * math.exp(-t / tau)

print(f"{'t(s)':>5}  {'RA':>5}  {'SA':>5}")
for t in [0, 0.01, 0.02, 0.05, 0.1, 1, 5]:
    print(f"{t:5.2f}  {ra(t):5.3f}  {sa(t):5.3f}")
```

**Output**



```
 t(s)     RA     SA
 0.00  1.000  1.000
 0.01  0.607  0.997
 0.02  0.368  0.994
 0.05  0.082  0.985
 0.10  0.007  0.971
 1.00  0.000  0.764
 5.00  0.000  0.449
```

The RA unit falls to about 37% of its initial response in 20 ms (one time constant), and it is effectively silent within 100 ms. The SA unit retains about 45% of its initial rate after 5 s and approaches its plateau of 0.4. For the high-pass description above, $\tau = 0.02$ s corresponds to a cutoff of $f_c = 1/(2\pi \cdot 0.02) \approx 8$ Hz (illustrative parameters, not measured values).

### Clinical Assessment and Disorders

#### Bedside and Laboratory Tests

| Test | Receptor/pathway tested |
| --- | --- |
| Monofilament (light touch) | Aβ LTMRs, cutaneous touch |
| 128 Hz tuning-fork vibration | Pacinian (FA-II) afferents and dorsal columns |
| Two-point discrimination | Spatial acuity of SA-I system |
| Joint position sense, Romberg test | Proprioception, dorsal columns |
| Graphesthesia and stereognosis | Cortical tactile integration |
| Quantitative sensory testing | Thresholds across LTMR, thermal, and pain systems |

#### Selected Conditions

- **Diabetic and other peripheral neuropathies** reduce touch and vibration sensation (large-fiber involvement), typically in a stocking-and-glove distribution.
- **Vitamin B12 deficiency** (subacute combined degeneration) and **tabes dorsalis** damage the dorsal columns, impairing vibration and position sense.
- **Carpal tunnel syndrome** compresses the median nerve, altering touch in the thumb, index, middle, and part of the ring finger.
- **Brown-Séquard syndrome** produces ipsilateral loss of discriminative touch and proprioception below the lesion, with contralateral loss of pain and temperature.
- **Hereditary neuropathies** (for example Charcot–Marie–Tooth disease) affect myelin or axons of touch afferents.
- **PIEZO2 variants** produce the touch and proprioception deficits described above.
- **Ageing** reduces Meissner corpuscle density and raises tactile thresholds, with reduced spatial acuity.
- **Cortical lesions** can cause astereognosis (inability to recognize objects by touch) or tactile extinction.

### Common Misconceptions

- **"Touch is one sense."** Touch arises from several parallel receptor channels, each carrying different features.
- **"Pain is just very strong touch."** Pain uses distinct nociceptor pathways, although touch and pain interact in the spinal cord and cortex.
- **"Each receptor type responds to only one kind of stimulus."** Tuning is relative: receptor classes overlap in their sensitivities, and perception relies on population activity.
- **"Merkel cells are just supporting cells."** Merkel cells are active mechanotransducers that contribute to the sustained response, together with the afferent terminal.
- **"Adaptation means the receptor stops working."** Adaptation is a change in response to constant stimuli, and the receptor remains highly responsive to changes.
- **"Fingertip receptors are the only touch receptors."** Hairy skin, with its different LTMR classes, has a major role in touch, including affective touch.

**Conclusion**

Mechanoreception converts mechanical forces into electrical signals through mechanically gated channels such as Piezo2 (touch), the TMC complex (hearing and balance), and tether-based channels in invertebrates. In human skin, parallel classes of low-threshold mechanoreceptors (SA-I, FA-I, SA-II, FA-II in glabrous skin, plus Aδ and C-fiber LTMRs in hairy skin) encode form, motion, stretch, vibration, and affective stroking. The dorsal column–medial lemniscal pathway and the somatotopic S1 map then combine these channels into a coherent, active perception of objects and the body.

**Related Topics**

- Piezo channel structure and gating mechanisms
- Hair-cell transduction and cochlear mechanics
- Proprioception, muscle spindles, and Golgi tendon organs
- Gate control theory and touch–pain interactions
- Somatosensory cortex plasticity and phantom limb phenomena
- Affective touch and C-tactile afferents
- Haptics and tactile prosthetics
- Vestibular system mechanoreception
- Comparative mechanosensation (insect sensilla, lateral line, plant touch responses)
- Clinical neurological examination of somatosensation