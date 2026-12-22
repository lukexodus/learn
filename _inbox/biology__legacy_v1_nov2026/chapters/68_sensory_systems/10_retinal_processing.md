## Retinal Processing


### Overview

Retinal processing is the set of computations the retina performs on the photoreceptor signal before it leaves the eye. The retina is a layered piece of the central nervous system that contains about 126 million photoreceptors and roughly 1 million retinal ganglion cells (RGCs) [approximate]. It does more than relay a pixel map. It adapts its gain to light levels spanning many orders of magnitude, enhances spatial and temporal contrast, splits the image into parallel feature channels (ON/OFF, color, motion), and compresses the signal into the optic nerve.

**Key Points**

- Photoreceptors respond with graded potentials, and most retinal neurons signal with graded potentials. Action potentials are the main output of RGCs, together with some amacrine cells.
- The first synapse splits the signal into **ON** and **OFF** pathways, using opposite glutamate receptor mechanisms in two bipolar cell classes.
- **Center-surround receptive fields**, built by horizontal and amacrine cell lateral inhibition, make the retina report local contrast rather than absolute luminance.
- The retina contains more than a dozen RGC types in primates and several dozen in mice, which form parallel channels to the brain.
- Adaptation operates at several stages (photoreceptor, bipolar, and ganglion cell) and keeps responses in a usable range.
- Retinal circuitry is typically studied in model species such as mouse, rabbit, cat, primate, and salamander. Species differences are significant and should be noted when generalizing.

### Retinal Architecture

#### Layers and cell classes

Light passes through the transparent inner retina before reaching the photoreceptors (an inverted retina). Signals then flow back toward the vitreal surface.

| Layer | Contents | Role |
| --- | --- | --- |
| Retinal pigment epithelium (RPE) | Pigmented epithelial cells | Absorbs stray light, recycles visual pigment, supports photoreceptors |
| Outer nuclear layer (ONL) | Rod and cone cell bodies | Phototransduction |
| Outer plexiform layer (OPL) | Photoreceptor terminals, horizontal and bipolar dendrites | First synaptic relay, lateral inhibition |
| Inner nuclear layer (INL) | Horizontal, bipolar, amacrine, and Müller cell bodies | Interneuron processing |
| Inner plexiform layer (IPL) | Bipolar, amacrine, and ganglion cell processes | Second synaptic relay, most feature extraction |
| Ganglion cell layer (GCL) | RGC bodies and displaced amacrine cells | Output stage |
| Nerve fiber layer | RGC axons | Collects axons toward the optic disc |

| Cell class | Approximate diversity | Principal neurotransmitter | Role |
| --- | --- | --- | --- |
| Photoreceptors | Rods, cones (S, M, L in most primates) | Glutamate | Transduce light, release transmitter tonically in the dark |
| Horizontal cells | 1-3 types depending on species | GABA (disputed mechanisms, see below) | Lateral feedback at the OPL |
| Bipolar cells | About 10-15 types (about 15 in mouse) [approximate] | Glutamate | Relay and split signals; ON vs. OFF, sustained vs. transient |
| Amacrine cells | 30+ types | GABA, glycine, and others | Lateral processing in the IPL |
| Ganglion cells | About 15-20 types in primates, 30-45+ in mouse depending on classification criteria [approximate] | Glutamate | Output neurons with spikes |
| Müller glia | One main type | None (glial) | K⁺ and glutamate buffering, metabolic support, structural scaffold |

In the IPL, **OFF** cells stratify in the outer half (sublamina a) and **ON** cells stratify in the inner half (sublamina b). Within these halves, finer sublaminae segregate cell types that carry different features, which creates a "wiring diagram" that can be read from stratification depth.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" role="img">

<title>(svg_diagram) Core Retinal Circuit for ON and OFF Pathways</title>

<rect x="0" y="0" width="900" height="470" fill="`#ffffff`" stroke="`#cccccc`" />

<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="`#222222`">(svg_diagram) Core Retinal Circuit for ON and OFF Pathways</text>

<text x="450" y="46" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#555555`">Light enters from the top (vitreal side) and passes through the inner layers first.</text>



<rect x="20" y="70" width="860" height="70" fill="`#f7fafc`" stroke="`#e2e8f0`" />

<rect x="20" y="140" width="860" height="60" fill="`#edf2f7`" stroke="`#e2e8f0`" />

<rect x="20" y="200" width="860" height="70" fill="`#f7fafc`" stroke="`#e2e8f0`" />

<rect x="20" y="270" width="860" height="70" fill="`#edf2f7`" stroke="`#e2e8f0`" />

<rect x="20" y="340" width="860" height="70" fill="`#f7fafc`" stroke="`#e2e8f0`" />

<rect x="20" y="410" width="860" height="30" fill="`#dcc9a8`" stroke="`#8a6d3b`" />

<text x="30" y="110" font-family="Arial, sans-serif" font-size="11" fill="`#222222`">Ganglion cell layer</text>

<text x="30" y="174" font-family="Arial, sans-serif" font-size="11" fill="`#222222`">Inner plexiform layer</text>

<text x="30" y="240" font-family="Arial, sans-serif" font-size="11" fill="`#222222`">Inner nuclear layer</text>

<text x="30" y="308" font-family="Arial, sans-serif" font-size="11" fill="`#222222`">Outer plexiform layer</text>

<text x="30" y="378" font-family="Arial, sans-serif" font-size="11" fill="`#222222`">Outer nuclear layer</text>

<text x="30" y="430" font-family="Arial, sans-serif" font-size="11" fill="`#222222`">Pigment epithelium</text>



<circle cx="400" cy="105" r="20" fill="`#c6f6d5`" stroke="`#276749`" stroke-width="2" />

<text x="400" y="109" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#222222`">ON</text>

<text x="400" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#222222`">ON ganglion</text>

<circle cx="500" cy="105" r="20" fill="`#fed7d7`" stroke="`#9b2c2c`" stroke-width="2" />

<text x="500" y="109" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#222222`">OFF</text>

<text x="500" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#222222`">OFF ganglion</text>



<circle cx="450" cy="188" r="16" fill="`#fefcbf`" stroke="`#b7791f`" stroke-width="2" />

<text x="450" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">AC</text>

<text x="515" y="192" font-family="Arial, sans-serif" font-size="11" fill="`#222222`">Amacrine cell (GABA or glycine)</text>

<line x1="440" y1="174" x2="408" y2="127" stroke="`#b7791f`" stroke-width="1.5" stroke-dasharray="4 3" />

<line x1="460" y1="174" x2="492" y2="127" stroke="`#b7791f`" stroke-width="1.5" stroke-dasharray="4 3" />



<circle cx="400" cy="235" r="18" fill="`#c6f6d5`" stroke="`#276749`" stroke-width="2" />

<text x="400" y="239" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">ON BC</text>

<circle cx="500" cy="235" r="18" fill="`#fed7d7`" stroke="`#9b2c2c`" stroke-width="2" />

<text x="500" y="239" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">OFF BC</text>

<line x1="400" y1="217" x2="400" y2="127" stroke="`#444444`" stroke-width="2" marker-end="url(#arrR)" />

<line x1="500" y1="217" x2="500" y2="127" stroke="`#444444`" stroke-width="2" marker-end="url(#arrR)" />



<ellipse cx="450" cy="312" rx="190" ry="13" fill="`#e9d8fd`" stroke="`#6b46c1`" stroke-width="2" />

<text x="450" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#222222`">Horizontal cell (lateral feedback)</text>



<rect x="270" y="350" width="40" height="42" rx="4" fill="`#bee3f8`" stroke="`#2b6cb0`" stroke-width="2" />

<rect x="430" y="350" width="40" height="42" rx="4" fill="`#90cdf4`" stroke="`#2b6cb0`" stroke-width="2" />

<rect x="590" y="350" width="40" height="42" rx="4" fill="`#bee3f8`" stroke="`#2b6cb0`" stroke-width="2" />

<text x="290" y="376" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">Cone</text>

<text x="450" y="376" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">Center</text>

<text x="610" y="376" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">Cone</text>



<line x1="442" y1="350" x2="408" y2="252" stroke="`#444444`" stroke-width="2" marker-end="url(#arrR)" />

<line x1="458" y1="350" x2="492" y2="252" stroke="`#444444`" stroke-width="2" marker-end="url(#arrR)" />

<text x="365" y="300" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">mGluR6, sign-inverting</text>

<text x="535" y="300" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">AMPA/kainate, sign-conserving</text>



<line x1="290" y1="350" x2="290" y2="323" stroke="`#6b46c1`" stroke-width="1.5" stroke-dasharray="4 3" />

<line x1="450" y1="350" x2="450" y2="325" stroke="`#6b46c1`" stroke-width="1.5" stroke-dasharray="4 3" />

<line x1="610" y1="350" x2="610" y2="323" stroke="`#6b46c1`" stroke-width="1.5" stroke-dasharray="4 3" />

<text x="740" y="120" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">Solid arrows: feedforward signal</text>

<text x="740" y="136" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">Dashed lines: lateral interaction</text>

<text x="450" y="460" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="`#555555`">Schematic. Real circuits contain many more bipolar, amacrine, and ganglion cell types.</text>

</svg>

#### Processing flow

```mermaid
flowchart TD
    A["Light image on photoreceptor mosaic"] --> B["Rods and cones: transduction, adaptation"]
    B --> C["Horizontal cells: lateral feedback, surround"]
    B --> D["Bipolar cells: ON and OFF split"]
    C --> D
    D --> E["Amacrine cells: lateral inhibition, timing, motion"]
    D --> F["Retinal ganglion cells"]
    E --> F
    F --> G["Parallel feature channels in optic nerve"]
    G --> H["LGN, superior colliculus, SCN, pretectum"]
```

### Photoreceptor Output and Adaptation

Rod and cone phototransduction (a G-protein cascade that lowers cGMP and closes cyclic nucleotide-gated channels) hyperpolarizes the photoreceptor in light. In darkness, photoreceptors are depolarized and release glutamate continuously from ribbon synapses. Light therefore **reduces** transmitter release.

#### Rods and cones

| Property | Rods | Cones |
| --- | --- | --- |
| Light levels | Scotopic (dim light) | Photopic (bright light) |
| Sensitivity | Single-photon responses | Lower sensitivity |
| Kinetics | Slow | Fast |
| Saturation | Saturate in moderate steady light | Resist saturation through strong adaptation |
| Spectral types | One pigment | S, M, L (trichromatic in most primates) |
| Distribution | Absent from foveola, peak at about 15-20° eccentricity | Peak at fovea |

The retina operates across mesopic light levels, where both rods and cones contribute. Cones adapt so that they remain responsive across many log units of background luminance [approximate].

#### Gain control and the Naka-Rushton relation

Many photoreceptor and bipolar responses are described by the **Naka-Rushton (hyperbolic) function**:

$$R = R_{max}\,\frac{I^{n}}{I^{n} + \sigma^{n}}$$

where $I$ is stimulus intensity, $\sigma$ is the semisaturation constant, and $n$ is a steepness exponent (often near 1 for photoreceptors). Light adaptation shifts $\sigma$ upward as the background increases, so the response curve slides along the intensity axis. When $\sigma$ tracks the background, a fixed **Weber contrast** $\Delta I / I$ produces a constant response (Weber behavior). This is why a printed page looks equally legible in dim indoor light and in sunlight.

Two contrast measures are used in the retina literature:

$$C_W = \frac{\Delta I}{I}\qquad C_M = \frac{I_{max} - I_{min}}{I_{max} + I_{min}}$$

(Weber contrast for increments or decrements on a background, Michelson contrast for periodic patterns.)

Adaptation mechanisms include Ca²⁺-dependent feedback in photoreceptors (regulating guanylate cyclase and channel sensitivity), pigment bleaching at high intensities, and neuromodulators such as dopamine acting on inner retinal circuits.

#### Noise limits

Photon arrival is a Poisson process, so the variance of the photon count $N$ equals its mean. The signal-to-noise ratio for detecting an increment $\Delta N$ is:

$$\text{SNR} = \frac{\Delta N}{\sqrt{N}}$$

so the threshold contrast scales as $1/\sqrt{N}$ at low light (de Vries-Rose regime) and approaches a constant (Weber regime) at high light, where other noise sources and adaptation dominate. [Inference] The retina's use of spatial and temporal pooling at low light levels is consistent with a strategy of trading resolution for sensitivity to overcome photon noise.

### The First Synapse: Splitting ON and OFF

#### ON and OFF bipolar cells

Each cone synapses onto multiple bipolar cell types with opposite responses to a change in photoreceptor glutamate release:

| Bipolar class | Receptor on dendrite | Effect of glutamate | Response to light increment at center |
| --- | --- | --- | --- |
| OFF bipolar | Ionotropic AMPA/kainate receptors | Depolarizes (sign-conserving) | Hyperpolarizes (less glutamate) |
| ON bipolar | Metabotropic mGluR6, coupled to Gα<sub>o</sub> and the TRPM1 channel | Hyperpolarizes (sign-inverting) | Depolarizes (less glutamate lets TRPM1 open) |

Defects in the ON bipolar pathway (for example, mutations affecting mGluR6, TRPM1, or the associated proteins NYX, GPR179, and LRIT3) cause complete congenital stationary night blindness (cCSNB). It is characterized by a reduced electroretinogram b-wave and impaired rod-driven vision.

#### Ribbon synapses

Photoreceptor and bipolar terminals contain **synaptic ribbons**, which tether vesicles and support sustained, graded transmitter release with high temporal precision. Vesicle release is regulated by voltage-gated Ca²⁺ channels. Several bipolar types differ in how sustained or transient their output is, which is partly set by receptor kinetics and by inhibitory feedback.

#### Horizontal cells and the surround

Horizontal cells are laterally extended cells that collect input from many photoreceptors, are electrically coupled through gap junctions (so their effective receptive fields are larger than their dendritic fields), and feed back onto photoreceptors and bipolar cell dendrites. The result is a **surround** of opposite polarity to the center. The molecular basis of this feedback is still discussed. Candidate mechanisms include GABA release, ephaptic interactions from the electrical field around the invaginating synapse, and pH changes that modulate photoreceptor calcium channels. [Unverified] The relative contributions likely vary by species and conditions.

### Receptive Fields and Center-Surround Organization

A **receptive field** is the region of visual space (and the time course) over which a stimulus alters a neuron's response. Kuffler (1953) described cat RGCs with concentric excitatory and inhibitory regions. An **ON-center** cell increases firing when light falls in the center and decreases it when light falls in the surround. An **OFF-center** cell does the opposite.

#### Difference-of-Gaussians model

A common description is the difference of two radially symmetric Gaussians:

$$RF(x,y) = \frac{K_c}{2\pi\sigma_c^2}\,e^{-\frac{x^2+y^2}{2\sigma_c^2}} - \frac{K_s}{2\pi\sigma_s^2}\,e^{-\frac{x^2+y^2}{2\sigma_s^2}}$$

where $\sigma_c$ and $\sigma_s$ are the center and surround radii ($\sigma_s > \sigma_c$) and $K_c$ and $K_s$ are their strengths. For a centered uniform disk of radius $r$, the response is:

$$R(r) = K_c\left(1 - e^{-r^2/2\sigma_c^2}\right) - K_s\left(1 - e^{-r^2/2\sigma_s^2}\right)$$

The spatial frequency response is band-pass, with gain:

$$H(f) = K_c\,e^{-2\pi^2\sigma_c^2 f^2} - K_s\,e^{-2\pi^2\sigma_s^2 f^2}$$

This model captures three phenomena: optimal spot size (responses fall when a stimulus spills into the surround), weak responses to uniform illumination (the center and surround largely cancel), and edge enhancement (**Mach bands**, a perceptual consequence of lateral inhibition first analyzed in the *Limulus* eye by Hartline).

#### Linear-nonlinear models

A more general description of RGC responses is the **linear-nonlinear (LN) model**: a spatiotemporal filter $k$ followed by a static nonlinearity $N$:

$$r(t) = N\!\left(\iiint k(x,y,\tau)\,s(x,y,t-\tau)\,dx\,dy\,d\tau\right)$$

The filter is usually estimated by reverse correlation with white-noise stimuli (spike-triggered average). The model works well for some RGCs but fails for cells with nonlinear spatial subunits (such as primate parasol cells and cat Y cells), motion- or object-selective cells, and under strong adaptation.

### Rod Pathways

Rod signals reach RGCs through three routes in mammals:

1. **Primary pathway (dim light).** Rod → rod bipolar cell (ON) → **AII amacrine cell** → cone bipolar cells → RGCs. AII cells excite ON cone bipolar cells through gap junctions (connexin 36) and inhibit OFF cone bipolar cells and OFF RGCs through glycine, so a single circuit supplies both ON and OFF outputs.
2. **Secondary pathway.** Rod → gap junctions to cones → cone bipolar cells. This pathway is prominent at intermediate light levels.
3. **Tertiary pathway.** Rod → OFF cone bipolar cells directly in some species, bypassing the rod bipolar cell.

The retina therefore reuses cone circuitry for rod signals, which keeps the output wiring compact. Dopamine, released from dopaminergic amacrine cells in light, reduces coupling between AII cells and shifts the retina toward cone-dominated processing.

### Inner Retina: Amacrine Cells and Feature Extraction

Amacrine cells are the most diverse interneuron class. Their processes shape temporal filtering (sustained vs. transient), spatial integration, and feature selectivity in the IPL.

| Amacrine type | Transmitter | Function |
| --- | --- | --- |
| AII | Glycine | Rod pathway hub (see above) |
| Starburst (SAC) | GABA and acetylcholine | Direction selectivity |
| A17 | GABA | Reciprocal feedback onto rod bipolar terminals, sets rod pathway gain |
| Dopaminergic | Dopamine | Light adaptation, modulation of gap junction coupling |
| Wide-field and polyaxonal types | GABA and others | Long-range inhibition, object-motion sensitivity |

#### Direction selectivity

In rabbits and mice, **direction-selective ganglion cells (DSGCs)** respond strongly to motion in a preferred direction and weakly to motion in the opposite (null) direction (Barlow and Levick, 1965). A direction selectivity index is commonly used:

$$DSI = \frac{R_{pref} - R_{null}}{R_{pref} + R_{null}}$$

Starburst amacrine cells play a central role. Their dendrites are compartmentalized and respond better to motion away from the cell body (centrifugal motion). They provide GABAergic inhibition that is stronger for null-direction motion, so the DSGC output is suppressed in the null direction. Timing differences between excitation and inhibition and nonlinear dendritic integration contribute as well. A classic conceptual model is **delay-and-compare**: signals from two neighboring positions are combined after a relative delay, so only motion at the matched speed and direction produces coincidence. [Inference] Real retinal DS circuits combine several such mechanisms, and their relative importance is still being resolved.

ON-OFF DSGCs in mouse prefer one of four cardinal directions, and ON DSGCs (which project to the accessory optic system) prefer slow image motion for oculomotor stabilization.

#### Other computations

- **Object-motion sensitivity:** some RGCs respond to local motion relative to the background and are suppressed by global image motion (for example, during eye movements), a computation attributed to wide-field amacrine inhibition.
- **Looming and approach detection:** found in some mouse RGC types.
- **Local edge detection:** some mouse RGC types (for example, the W3 type) detect small moving objects.
- **Orientation selectivity:** present in some RGC types in mouse and rabbit.
- **Contrast adaptation:** RGCs reduce gain after sustained high-contrast stimulation, partly through inner retinal mechanisms.

### Parallel Pathways in Primates

| RGC type | Share of RGCs (approx.) | Receptive field | Response | Main projection | Perceptual role |
| --- | --- | --- | --- | --- | --- |
| Midget (P-pathway) | About 70% | Small; single cone center near fovea | Sustained, red-green color-opponent | Parvocellular LGN | Fine spatial detail, red-green color |
| Parasol (M-pathway) | About 10% | Larger centers | Transient, high contrast sensitivity, nonlinear subunits | Magnocellular LGN | Motion, flicker, coarse form |
| Small bistratified | About 5-10% | Moderate | S-ON versus (L+M)-OFF opponency | Koniocellular LGN | Blue-yellow color |
| Intrinsically photosensitive (ipRGC) | About 1-2% | Large | Melanopsin-driven, slow, sustained | SCN, pretectum, LGN | Circadian entrainment, pupillary light reflex |
| Others (many types) | Remainder | Varied | Varied | Superior colliculus, pretectum, others | Eye movements, orienting, reflexes |

Percentages are approximate and vary with eccentricity.

In the central fovea, one cone connects to one ON midget bipolar cell and one OFF midget bipolar cell, which each contact a single midget RGC. This gives about two midget RGCs per foveal cone, so foveal sampling is nearly one-to-one and does not discard the high spatial resolution of the cone mosaic. In the periphery, many photoreceptors converge onto each RGC, which raises sensitivity but lowers resolution. The mechanism that produces cone-selective red-green opponency in midget surrounds is debated [Unverified].

Parallel pathways reduce the data rate that the optic nerve must carry. [Approximate] Published estimates of the information rate of the human retina are on the order of $10^{6}$-$10^{7}$ bits per second, with the value depending strongly on the estimation method.

### Intrinsically Photosensitive Retinal Ganglion Cells

ipRGCs express **melanopsin** (OPN4), a Gq-coupled opsin that signals through a phospholipase C cascade and TRP channels (the invertebrate-like pathway). They have a high threshold, respond slowly and persistently, and also receive rod and cone input through bipolar cells. Their main targets are the suprachiasmatic nucleus (circadian clock) and the pretectal olivary nucleus (pupillary light reflex). Several subtypes (M1-M6 in mouse) are described, and some contribute to image-forming vision.

### Neurotransmitters, Modulators, and Gap Junctions

- **Glutamate:** photoreceptors, bipolar cells (excitatory).
- **GABA and glycine:** inhibitory transmitters of horizontal and amacrine cells. GABA<sub>A</sub>, GABA<sub>C</sub> (ρ), and GABA<sub>B</sub> receptors have distinct kinetics and localization.
- **Acetylcholine:** starburst amacrine cells.
- **Dopamine:** light adaptation, uncoupling gap junctions, altering receptive field size.
- **Melatonin, adenosine, nitric oxide, neuropeptides:** modulatory roles, often under circadian control.
- **Gap junctions:** electrical coupling in horizontal cells, AII amacrine cells, rods and cones, and some RGCs. Coupling strength is regulated by light, dopamine, and circadian state. Connexin 36 is prominent in the inner retina.

### Efficient Coding Interpretations

Several theories explain why retinal receptive fields look the way they do.

- **Decorrelation and redundancy reduction.** Natural images have strong spatial correlations (power spectra falling roughly as $1/f$). Center-surround filtering flattens, or "whitens," the spectrum, which reduces redundancy in the signal sent along a limited-capacity optic nerve. [Inference]
- **Predictive coding.** The surround provides a spatial prediction of the center, and the output encodes the prediction error. [Inference]
- **Noise-dependent filtering.** At low light the optimal filter becomes broader and more low-pass to average out photon noise, and at high light it becomes narrower and more band-pass. The experimentally observed expansion of surrounds and increased integration at low light levels is consistent with this. [Inference]

These are normative interpretations that match many observations but do not by themselves prove that the retina is optimized for any single objective.

### Experimental Methods

- **Multielectrode array recording** from isolated retina records many RGCs at once.
- **Patch-clamp recording** isolates synaptic currents, which reveals excitatory and inhibitory inputs separately.
- **Two-photon calcium and glutamate imaging** maps activity in dendrites and cell populations.
- **Electron microscopy connectomics** reconstructs wiring (for example, in mouse retina) to identify cell types and synaptic partners.
- **Single-cell RNA sequencing** classifies cell types and links molecular identity to function.
- **Reverse correlation** with white-noise stimuli estimates receptive fields.
- **Electroretinography (ERG):** the a-wave reflects photoreceptors, the b-wave reflects ON bipolar cell activity (with Müller cell contribution), oscillatory potentials reflect inner retinal activity, and the photopic negative response reflects RGCs.
- **Adaptive optics imaging** resolves individual photoreceptors in the living human eye.
- **Computational modeling,** including LN models and deep convolutional networks fitted to RGC responses.

### Clinical Connections

- **Retinitis pigmentosa:** inherited rod degeneration followed by cone loss. Remodeling of the surviving inner retina complicates restoration strategies.
- **Congenital stationary night blindness:** specific defects in ON bipolar transmission (complete form) or photoreceptor synapse function (incomplete form).
- **Age-related macular degeneration (AMD):** RPE and photoreceptor loss in the macula.
- **Diabetic retinopathy:** vascular damage with secondary neuronal changes.
- **Glaucoma:** progressive RGC and axon loss, often related to intraocular pressure.
- **Color vision deficiencies:** altered cone opsins, most commonly in L or M genes.
- **Restoration approaches:** retinal prostheses (epiretinal and subretinal electronic or photovoltaic devices) and optogenetic therapies bypass lost photoreceptors by stimulating bipolar cells or RGCs. The status of specific devices and trials changes, so current clinical status should be checked.

### Worked Example: Modeling Retinal Computations

The script below implements a center-surround model of spot-size tuning, edge enhancement, spatial frequency tuning, Weber-type light adaptation, a photon noise bound, convergence ratios, and a delay-and-compare direction selectivity model. The parameters are illustrative and not measurements from a specific cell type. Results depend on the parameters chosen and on floating-point formatting.

```python
import math

print("DoG spot-size tuning, sc=1, ss=3, Kc=1, Ks=0.8")
sc, ss, Kc, Ks = 1.0, 3.0, 1.0, 0.8
def R(r):
    return Kc*(1-math.exp(-r*r/(2*sc*sc))) - Ks*(1-math.exp(-r*r/(2*ss*ss)))
for r in (0.5, 1, 2, 3, 4, 6, 10):
    print(f"  spot radius {r:5.1f} -> response {R(r):5.3f}")
best = max((i/100 for i in range(1, 2001)), key=R)
print(f"  optimal radius = {best:4.2f}, peak = {R(best):5.3f}, full-field = {Kc-Ks:5.3f}")

print("Edge response of a 1-D DoG filter (Kc=1, Ks=0.9, sc=0.7, ss=2.0); luminance 1 for x<0, 2 for x>=0")
def g(x, s):
    return math.exp(-x*x/(2*s*s))/(s*math.sqrt(2*math.pi))
dx = 0.05
us = [i*dx for i in range(-200, 201)]
def kern(u):
    return 1.0*g(u, 0.7) - 0.9*g(u, 2.0)
def stim(x):
    return 1.0 if x < 0 else 2.0
def resp(p):
    return sum(stim(p-u)*kern(u) for u in us)*dx
for p in (-6, -4, -3, -2, -1, -0.5, -0.05, 0.0, 0.5, 1, 2, 3, 4, 6):
    print(f"  x = {p:5.2f} -> response {resp(p):6.3f}")

print("Spatial frequency tuning H(f) = exp(-2 pi^2 sc^2 f^2) - 0.8 exp(-2 pi^2 ss^2 f^2), sc=0.05 deg, ss=0.15 deg")
def H(f):
    return math.exp(-2*math.pi**2*0.05**2*f*f) - 0.8*math.exp(-2*math.pi**2*0.15**2*f*f)
for f in (0, 0.5, 1, 2, 3, 4, 6, 8, 12):
    print(f"  f = {f:5.1f} c/deg -> gain {H(f):6.3f}")
fpk = max((i/100 for i in range(0, 2001)), key=H)
print(f"  peak at f = {fpk:4.2f} c/deg, gain = {H(fpk):5.3f}")

print("Light adaptation with Naka-Rushton R = I/(I+sigma); increment = 10% of background")
def nr(I, s):
    return I/(I+s)
print("  background   baseline(fixed)   dR fixed(sigma=100)   dR adapted(sigma=I_b)")
for Ib in (1, 10, 100, 1e3, 1e4):
    base = nr(Ib, 100)
    dfix = nr(1.1*Ib, 100) - nr(Ib, 100)
    dad = nr(1.1*Ib, Ib) - nr(Ib, Ib)
    print(f"  {Ib:9.0f}   {base:14.3f}   {dfix:19.4f}   {dad:21.4f}")

print("Photon-noise limit: threshold contrast = 1/sqrt(N) at SNR = 1")
for N in (10, 100, 1e3, 1e4, 1e5, 1e6):
    print(f"  N = {N:9.0f} photons -> threshold contrast = {1/math.sqrt(N):6.4f}")

print("Convergence (approximate cell counts)")
rods, cones, rgc = 120e6, 6e6, 1.0e6
print(f"  photoreceptors per ganglion cell (whole retina) = {(rods+cones)/rgc:5.0f}")
print(f"  foveal midget ganglion cells per cone = {2/1:3.1f} (1 cone -> ON + OFF midget pathways)")

print("Delay-and-compare direction selectivity: dx = 100 um, tau = 50 ms, w = 30 ms")
dxm, tau, w = 100.0, 0.050, 0.030
def tune(dt):
    return math.exp(-(dt - tau)**2/(2*w*w))
print("  speed (um/s)  dt (ms)  preferred   null    DSI")
for v in (500, 1000, 2000, 4000, 8000, 16000):
    dt = dxm/v
    P = tune(dt)
    N = tune(-dt)
    dsi = (P-N)/(P+N)
    print(f"  {v:11d}  {dt*1000:7.2f}  {P:9.3f}  {N:6.3f}  {dsi:5.2f}")
```

**Output**

```text
DoG spot-size tuning, sc=1, ss=3, Kc=1, Ks=0.8
  spot radius   0.5 -> response 0.106
  spot radius   1.0 -> response 0.350
  spot radius   2.0 -> response 0.705
  spot radius   3.0 -> response 0.674
  spot radius   4.0 -> response 0.529
  spot radius   6.0 -> response 0.308
  spot radius  10.0 -> response 0.203
  optimal radius = 2.33, peak = 0.725, full-field = 0.200
Edge response of a 1-D DoG filter (Kc=1, Ks=0.9, sc=0.7, ss=2.0); luminance 1 for x<0, 2 for x>=0
  x = -6.00 -> response  0.099
  x = -4.00 -> response  0.079
  x = -3.00 -> response  0.038
  x = -2.00 -> response -0.043
  x = -1.00 -> response -0.100
  x = -0.50 -> response -0.017
  x = -0.05 -> response  0.140
  x =  0.00 -> response  0.160
  x =  0.50 -> response  0.330
  x =  1.00 -> response  0.402
  x =  2.00 -> response  0.338
  x =  3.00 -> response  0.259
  x =  4.00 -> response  0.220
  x =  6.00 -> response  0.201
Spatial frequency tuning H(f) = exp(-2 pi^2 sc^2 f^2) - 0.8 exp(-2 pi^2 ss^2 f^2), sc=0.05 deg, ss=0.15 deg
  f =   0.0 c/deg -> gain  0.200
  f =   0.5 c/deg -> gain  0.272
  f =   1.0 c/deg -> gain  0.439
  f =   2.0 c/deg -> gain  0.685
  f =   3.0 c/deg -> gain  0.627
  f =   4.0 c/deg -> gain  0.453
  f =   6.0 c/deg -> gain  0.169
  f =   8.0 c/deg -> gain  0.042
  f =  12.0 c/deg -> gain  0.001
  peak at f = 2.24 c/deg, gain = 0.695
Light adaptation with Naka-Rushton R = I/(I+sigma); increment = 10% of background
  background   baseline(fixed)   dR fixed(sigma=100)   dR adapted(sigma=I_b)
          1            0.010                0.0010                  0.0238
         10            0.091                0.0082                  0.0238
        100            0.500                0.0238                  0.0238
       1000            0.909                0.0076                  0.0238
      10000            0.990                0.0009                  0.0238
Photon-noise limit: threshold contrast = 1/sqrt(N) at SNR = 1
  N =        10 photons -> threshold contrast = 0.3162
  N =       100 photons -> threshold contrast = 0.1000
  N =      1000 photons -> threshold contrast = 0.0316
  N =     10000 photons -> threshold contrast = 0.0100
  N =    100000 photons -> threshold contrast = 0.0032
  N =   1000000 photons -> threshold contrast = 0.0010
Convergence (approximate cell counts)
  photoreceptors per ganglion cell (whole retina) =   126
  foveal midget ganglion cells per cone = 2.0 (1 cone -> ON + OFF midget pathways)
Delay-and-compare direction selectivity: dx = 100 um, tau = 50 ms, w = 30 ms
  speed (um/s)  dt (ms)  preferred   null    DSI
          500   200.00      0.000   0.000   1.00
         1000   100.00      0.249   0.000   1.00
         2000    50.00      1.000   0.004   0.99
         4000    25.00      0.707   0.044   0.88
         8000    12.50      0.458   0.114   0.60
        16000     6.25      0.345   0.172   0.33
```

**Interpretation**

- **Spot-size tuning.** The response peaks at a radius of about 2.3 (in units of $\sigma_c$) and then declines as the spot invades the surround. A full-field stimulus produces only 0.2, which is $K_c - K_s$. The cell responds best to local contrast and much less to uniform luminance.
- **Edge enhancement.** On the dark side of the step the response dips to −0.100 at $x = -1$ (undershoot), and on the bright side it peaks at 0.402 at $x = 1$ (overshoot), well above the plateau of 0.2. Far from the edge the responses settle at about 0.1 and 0.2, reflecting the weak DC response. This is the filter-level analogue of Mach bands.
- **Spatial frequency tuning.** The model gives band-pass behavior with a peak near 2.2 c/deg and low gain at both very low and very high frequencies. The low-frequency cut reflects surround cancellation, and the high-frequency cut reflects the finite size of the center.
- **Light adaptation.** With a fixed $\sigma$, the response to a 10% increment collapses at both low and high backgrounds (0.0010 at the lowest and 0.0009 at the highest), because the cell sits at the floor or saturates. When $\sigma$ tracks the background, the increment response stays constant at 0.0238, which is Weber behavior.
- **Photon noise.** The threshold contrast falls from about 32% at 10 photons to 0.1% at $10^{6}$ photons. Gains in sensitivity from collecting more photons come only as the square root, so pooling over many receptors or longer integration times is required for dim-light vision.
- **Convergence.** The whole-retina ratio of about 126 photoreceptors per RGC contrasts with about 2 midget RGCs per cone at the fovea, so the retina trades resolution for sensitivity in the periphery and keeps resolution at the center.
- **Direction selectivity.** The model prefers the speed where the stimulus transit time matches the internal delay (50 ms, about 2000 µm/s), where the preferred response is 1.000 and the null response is only 0.004. DSI falls at higher speeds as the delay no longer matches (0.33 at 16000 µm/s). At the lowest speed (500 µm/s) both responses are essentially zero, so the printed DSI of 1.00 is not meaningful and the index should only be interpreted when responses are above the noise.

### Common Misconceptions

- **"The retina is a camera sensor that sends a pixel image to the brain."** The retina performs substantial processing, and about 20-40 or more RGC types send different filtered versions of the scene.
- **"Photoreceptors fire action potentials."** Photoreceptors and bipolar cells signal with graded potentials. RGCs and some amacrine cells fire spikes.
- **"Light always excites visual neurons."** Photoreceptors hyperpolarize in light, and OFF pathway cells are inhibited by light increments in their center.
- **"ON and OFF pathways are carried by separate sensory cells."** They arise from one photoreceptor signal through different postsynaptic receptor mechanisms in bipolar cells.
- **"Center-surround organization comes only from horizontal cells."** Horizontal cells create a surround at the first synapse, and amacrine cells add inner retinal surrounds with different spatial and temporal properties.
- **"Rods and cones have fully separate pathways to the brain."** Rod signals use cone bipolar cells and RGCs through the AII amacrine cell and through rod-cone gap junctions.
- **"Retinal circuitry is the same in all species."** Cell-type counts, density, and some computations differ between mice, rabbits, cats, and primates.

**Conclusion**

The retina turns the photoreceptor mosaic's raw light measurements into a set of parallel, contrast-based, adapted signals. Adaptation keeps photoreceptor and bipolar responses within a usable range. The ON/OFF split at the first synapse, together with horizontal and amacrine cell inhibition, builds center-surround receptive fields and a diverse set of feature detectors. Rod signals are routed through cone circuitry for efficiency, and different RGC types project to separate brain targets for form, color, motion, and non-image-forming functions. Open questions include the molecular mechanism of horizontal cell feedback, the full catalog of RGC types and their functions across species, the wiring of primate color opponency, and how best to restore function in degenerated retinas.

**Related Topics**

- Phototransduction cascades and photoreceptor adaptation
- Color vision, cone opponency, and color constancy
- Lateral geniculate nucleus and the retinogeniculate pathway
- Primary visual cortex and receptive field transformations
- Retinal development, spontaneous retinal waves, and circuit wiring
- Retinal connectomics and cell-type atlases
- Efficient coding and natural scene statistics
- Direction selectivity and motion processing
- Circadian photoreception and non-image-forming vision
- Retinal degeneration, prostheses, and optogenetic therapy
- Electroretinography and clinical retinal diagnostics
- Eye movements and retinal image stabilization