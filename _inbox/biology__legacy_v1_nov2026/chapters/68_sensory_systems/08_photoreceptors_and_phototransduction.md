## Photoreceptors and Phototransduction


### Overview

**Photoreceptors** are specialized sensory cells that absorb light and convert it into an electrical signal. **Phototransduction** is the molecular cascade inside these cells that carries out this conversion. In vertebrate rods and cones, a photon isomerizes a retinal chromophore bound to an opsin (a G-protein-coupled receptor), and a G-protein cascade lowers the intracellular concentration of cyclic GMP (cGMP). The fall in cGMP closes cation channels, so the cell **hyperpolarizes** and releases less glutamate. This is the reverse of the depolarizing response of most other sensory receptors.

The system is remarkable for its range. Rods can signal the absorption of a single photon, while cones keep working in full daylight, and the visual system as a whole operates across roughly ten or more orders of magnitude of luminance.

**Key Points**

- Vertebrate rods mediate dim-light (scotopic) vision, and cones mediate bright-light (photopic), high-acuity, color vision. A third class, melanopsin-containing intrinsically photosensitive retinal ganglion cells (ipRGCs), mediates non-image-forming responses such as circadian entrainment and the pupillary reflex.
- The light-absorbing unit is a visual pigment: an opsin protein covalently bound to 11-*cis*-retinal. Light converts retinal to the all-*trans* form, which activates the opsin.
- In darkness, photoreceptors are depolarized by a steady inward "dark current" through cGMP-gated (CNG) channels. Light closes these channels.
- The cascade has high gain (one activated rhodopsin ultimately hydrolyzes of the order of 10⁵ cGMP molecules) but is shut off rapidly and reproducibly by phosphorylation, arrestin binding, and accelerated GTP hydrolysis.
- Calcium feedback adjusts the cascade's gain, which underlies light adaptation, and a dedicated visual cycle in the retinal pigment epithelium (RPE) regenerates 11-*cis*-retinal.
- Invertebrate rhabdomeric photoreceptors use a different cascade (Gq, phospholipase C, TRP channels) that depolarizes the cell.
- Many inherited blinding diseases arise from mutations in phototransduction proteins, and some are now treatable by gene therapy.

### Foundational Terminology

| Term | Meaning |
| --- | --- |
| Opsin | A seven-transmembrane G-protein-coupled receptor that binds a retinal chromophore |
| Chromophore (retinal) | Vitamin A aldehyde that absorbs the photon; 11-*cis*-retinal is the dark (inactive) form |
| Rhodopsin | The rod visual pigment (opsin plus 11-*cis*-retinal) |
| Photoisomerization | Light-driven conversion of 11-*cis*-retinal to all-*trans*-retinal |
| Metarhodopsin II (Meta II, R*) | The activated conformation of rhodopsin that triggers the cascade |
| Transducin (Gt) | Heterotrimeric G-protein coupling rhodopsin to PDE6 |
| PDE6 | cGMP phosphodiesterase that hydrolyzes cGMP to 5′-GMP |
| CNG channel | Cyclic-nucleotide-gated cation channel held open by cGMP |
| Dark current | Inward cation current that flows through open CNG channels in darkness |
| Guanylate cyclase (GC) | Enzyme that synthesizes cGMP; regulated by GCAPs |
| GCAP | Guanylate cyclase-activating protein (a Ca²⁺ sensor) |
| GRK1 | Rhodopsin kinase that phosphorylates activated rhodopsin |
| Arrestin | Protein that binds phosphorylated rhodopsin and blocks further G-protein activation |
| RGS9-1 | GTPase-accelerating protein that terminates transducin activity |
| Visual cycle | Enzymatic pathway regenerating 11-*cis*-retinal in the RPE (and, for cones, Müller cells) |
| Bleaching | Loss of pigment activity after photoisomerization and release of retinal |
| Photopic / mesopic / scotopic | Cone-dominated bright / mixed intermediate / rod-dominated dim light vision |
| Univariance | The principle that a photoreceptor's response depends only on the number of photons absorbed, not their wavelength |

### Types and Distribution of Photoreceptors

#### Vertebrate Rods and Cones

| Property | Rods | Cones |
| --- | --- | --- |
| Approximate number (human retina) | About 100–120 million | About 5–6 million |
| Light level | Scotopic (dim light) | Photopic (bright light) |
| Pigments | One (rhodopsin) | Three in most humans (S, M, L) |
| Sensitivity | Very high; detect single photons | Much lower |
| Response kinetics | Slow (single-photon response lasts roughly 200 ms in mammals) | Fast (peak in roughly 50–70 ms) |
| Saturation | Saturate in moderate light (of the order of 100 isomerizations per rod per second, approximate) | Resist saturation across daylight levels through adaptation and fast pigment regeneration |
| Spatial resolution | Lower (high convergence onto ganglion cells) | Higher (especially in the fovea) |
| Distribution | Absent from the foveola; peak density at roughly 15–20° eccentricity | Peak density in the fovea; decline toward the periphery |
| Color | None | Trichromatic color vision |

#### Spatial Layout

- The **fovea** (about 1.5 mm across, roughly 5° of visual angle) is a pit in which inner retinal layers are displaced, so light reaches cones with minimal scattering. The central **foveola** is rod-free and contains no S cones. Foveal cones are thin (about 2 µm) and packed at densities of roughly 150,000–200,000 per mm² (approximate).
- Rod density peaks in a ring around the fovea. The **optic disc** (blind spot) has no photoreceptors.
- The vertebrate retina is **inverted**: light passes through the ganglion and bipolar cell layers before reaching the photoreceptor outer segments. Müller glial cells act as optical fibers, helping to guide light through the inner retina. Photoreceptors themselves also behave as waveguides, which produces the directional sensitivity of cones (the Stiles–Crawford effect).

#### Photoreceptor Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" role="img">

<title>Structure of a rod and a cone photoreceptor (svg_diagram)</title>

<text x="400" y="14" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Rod and Cone Photoreceptor Structure (svg_diagram)</text>

<line x1="230" y1="22" x2="230" y2="60" stroke="#888" stroke-width="1.5" marker-end="url(#larr)" />

<text x="240" y="40" font-size="11" fill="currentColor">Light arrives from the inner retina</text>

<text x="130" y="60" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Rod</text>

<text x="330" y="60" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Cone</text>

<ellipse cx="130" cy="85" rx="24" ry="14" fill="`#4a90d9`" fill-opacity="0.3" stroke="#888" stroke-width="1.5" />

<line x1="130" y1="99" x2="130" y2="115" stroke="#888" stroke-width="1.5" />

<ellipse cx="130" cy="135" rx="20" ry="20" fill="`#9a5ad9`" fill-opacity="0.3" stroke="#888" stroke-width="1.5" />

<rect x="112" y="158" width="36" height="64" rx="6" fill="`#4aa86a`" fill-opacity="0.25" stroke="#888" stroke-width="1.5" />

<ellipse cx="130" cy="200" rx="12" ry="7" fill="`#4aa86a`" fill-opacity="0.6" stroke="#888" />

<rect x="126" y="222" width="8" height="14" fill="#888" fill-opacity="0.5" stroke="#888" />

<rect x="114" y="236" width="32" height="112" rx="4" fill="`#d98c7a`" fill-opacity="0.3" stroke="#888" stroke-width="1.5" />

<line x1="114" y1="250" x2="146" y2="250" stroke="#888" />

<line x1="114" y1="264" x2="146" y2="264" stroke="#888" />

<line x1="114" y1="278" x2="146" y2="278" stroke="#888" />

<line x1="114" y1="292" x2="146" y2="292" stroke="#888" />

<line x1="114" y1="306" x2="146" y2="306" stroke="#888" />

<line x1="114" y1="320" x2="146" y2="320" stroke="#888" />

<line x1="114" y1="334" x2="146" y2="334" stroke="#888" />

<rect x="300" y="72" width="60" height="18" rx="6" fill="`#4a90d9`" fill-opacity="0.3" stroke="#888" stroke-width="1.5" />

<line x1="330" y1="90" x2="330" y2="115" stroke="#888" stroke-width="1.5" />

<ellipse cx="330" cy="135" rx="22" ry="20" fill="`#9a5ad9`" fill-opacity="0.3" stroke="#888" stroke-width="1.5" />

<path d="M308,158 L352,158 L346,222 L314,222 Z" fill="`#4aa86a`" fill-opacity="0.25" stroke="#888" stroke-width="1.5" />

<ellipse cx="330" cy="195" rx="14" ry="8" fill="`#4aa86a`" fill-opacity="0.6" stroke="#888" />

<rect x="326" y="222" width="8" height="14" fill="#888" fill-opacity="0.5" stroke="#888" />

<path d="M316,236 L344,236 L334,348 L326,348 Z" fill="`#d98c7a`" fill-opacity="0.3" stroke="#888" stroke-width="1.5" />

<line x1="318" y1="250" x2="342" y2="250" stroke="#888" />

<line x1="320" y1="265" x2="340" y2="265" stroke="#888" />

<line x1="321" y1="280" x2="339" y2="280" stroke="#888" />

<line x1="322" y1="295" x2="338" y2="295" stroke="#888" />

<line x1="323" y1="310" x2="337" y2="310" stroke="#888" />

<line x1="324" y1="325" x2="336" y2="325" stroke="#888" />

<line x1="326" y1="340" x2="334" y2="340" stroke="#888" />

<rect x="60" y="358" width="340" height="26" rx="4" fill="`#8a6a4a`" fill-opacity="0.35" stroke="#888" stroke-width="1.5" />

<text x="230" y="375" text-anchor="middle" font-size="11" fill="currentColor">Retinal pigment epithelium (RPE)</text>

<line x1="362" y1="85" x2="470" y2="85" stroke="#888" stroke-dasharray="3,3" />

<line x1="362" y1="135" x2="470" y2="135" stroke="#888" stroke-dasharray="3,3" />

<line x1="362" y1="190" x2="470" y2="190" stroke="#888" stroke-dasharray="3,3" />

<line x1="362" y1="229" x2="470" y2="229" stroke="#888" stroke-dasharray="3,3" />

<line x1="362" y1="300" x2="470" y2="300" stroke="#888" stroke-dasharray="3,3" />

<text x="476" y="89" font-size="11" fill="currentColor">Synaptic terminal (spherule / pedicle)</text>

<text x="476" y="139" font-size="11" fill="currentColor">Nucleus (outer nuclear layer)</text>

<text x="476" y="194" font-size="11" fill="currentColor">Inner segment: mitochondria, biosynthesis</text>

<text x="476" y="233" font-size="11" fill="currentColor">Connecting cilium</text>

<text x="476" y="304" font-size="11" fill="currentColor">Outer segment: pigment and discs</text>

<text x="476" y="371" font-size="11" fill="currentColor">RPE: disc phagocytosis, visual cycle</text>

</svg>

Both photoreceptor types share a common organization:

- **Outer segment.** A modified cilium packed with membranous discs that contain the visual pigment and transduction proteins. Rod discs are free-floating, enclosed membrane sacs inside the plasma membrane, whereas cone lamellae remain continuous with the plasma membrane.
- **Connecting cilium.** A narrow bridge through which all outer segment proteins must be transported.
- **Inner segment.** Packed with mitochondria (ellipsoid) and the biosynthetic machinery. Photoreceptors are among the most metabolically active cells in the body, because most of their ATP sustains the dark current.
- **Nucleus and synaptic terminal.** The terminal (rod spherule or cone pedicle) contains a ribbon synapse that releases glutamate continuously in darkness.

Outer segments are renewed continuously. New discs are added at the base, old discs at the tip are shed and phagocytosed by the RPE (renewal takes about 10 days, an approximate value). Failure of this process contributes to retinal degeneration.

### Visual Pigments

#### Opsin and Retinal

A visual pigment is a seven-transmembrane opsin (rhodopsin is 348 amino acids long) with 11-*cis*-retinal bound by a **protonated Schiff base** to a lysine in the seventh transmembrane helix. A nearby glutamate serves as counterion. The protein environment tunes the chromophore's absorption, shifting the peak from the near-UV for free retinal to the visible range for the pigment (the "opsin shift"). Different opsins tune the same chromophore to different peak wavelengths (λmax), which is the basis of color vision.

**Photoisomerization.** Absorption of a photon of energy $E = hc/\lambda$ (about 2.5 eV at 500 nm) converts 11-*cis*-retinal to all-*trans*-retinal in about 200 femtoseconds with a quantum yield of about 0.65, one of the fastest and most efficient photochemical reactions known in biology. The resulting change in chromophore shape forces opsin through a series of intermediates to **Meta II**, the active state, within about a millisecond at body temperature.

#### Human Visual Pigments

| Pigment | Cells | Approximate λmax | Gene (chromosome) |
| --- | --- | --- | --- |
| Rhodopsin | Rods | About 498 nm | *RHO* (3) |
| S (short-wavelength, "blue") | S cones | About 420 nm | *OPN1SW* (7) |
| M (medium-wavelength, "green") | M cones | About 530–534 nm | *OPN1MW* (X) |
| L (long-wavelength, "red") | L cones | About 558–564 nm | *OPN1LW* (X) |
| Melanopsin | ipRGCs | About 480 nm | *OPN4* (10) |

The M and L pigment genes lie in a tandem array on the X chromosome and are about 96% identical in sequence, so unequal recombination produces hybrid genes and common red–green color vision deficiencies. These affect roughly 8% of men of Northern European descent and about 0.5% of women (approximate).

The **scotopic luminosity function** $V'(\lambda)$ peaks near 507 nm (rod-mediated vision), while the **photopic function** $V(\lambda)$ peaks near 555 nm (cone-mediated vision). The shift of apparent brightness toward blue-green at low light is the **Purkinje shift**.

#### Light Absorption

The fraction of light absorbed by a pigment layer follows Beer–Lambert:

$$A = \varepsilon\,c\,l, \qquad \text{fraction absorbed} = 1 - 10^{-A}$$

where $A$ is the absorbance (optical density), $\varepsilon$ the molar extinction coefficient, $c$ the concentration, and $l$ the path length.

**Example**

*Photon capture by a rod.* Suppose the rod outer segment has an axial density of about 0.015 per µm and a length of 25 µm (approximate values). Then $A \approx 0.375$ and:

$$1 - 10^{-0.375} \approx 0.58$$

so about 58% of photons at λmax that enter the outer segment are absorbed. With a photoisomerization quantum yield of about 0.67, roughly $0.58 \times 0.67 \approx 0.39$ of those photons produce an activated rhodopsin. (Losses in the cornea, lens, and inner retina also reduce the fraction of corneal photons that reach the rods.)

#### The Principle of Univariance

A single photoreceptor type cannot distinguish wavelength from intensity, because once a photon is absorbed, the response is the same regardless of the photon's energy. A rod responds equally to many photons at a poorly absorbed wavelength and few photons at an efficiently absorbed one.

**Example**

*Univariance.* The relative scotopic sensitivity at 600 nm is about 0.033 of the value at 507 nm. A flash at 600 nm must therefore contain about $1/0.033 \approx 30$ times as many photons to produce the same rod response as a 507 nm flash. The rod cannot tell which flash it received. Color vision therefore requires comparing the outputs of at least two pigments with different spectral sensitivities.

### Phototransduction in Rods

#### The Dark State

In darkness:

- The rod's cytoplasm contains a relatively high level of cGMP (of the order of a few µM), which binds CNG channels and holds a small fraction (of the order of 1–3%) open.
- The open channels carry an inward cation current (Na⁺, with about 10–15% carried by Ca²⁺) of the order of tens of picoamperes (species-dependent), the **dark current**. Na⁺/K⁺-ATPase in the inner segment and the Na⁺/Ca²⁺,K⁺ exchanger (NCKX) in the outer segment continuously restore ion gradients.
- The membrane potential sits at about −40 mV, which keeps voltage-gated Ca²⁺ channels (Cav1.4) open at the synaptic terminal and sustains **tonic glutamate release**.

#### The Light Response

```mermaid
flowchart TD
    A["Photon absorbed by rhodopsin (11-cis retinal)"] --> B["Isomerization to all-trans: Meta II (R*)"]
    B --> C["R* catalyzes GDP-GTP exchange on transducin"]
    C --> D["Gt-alpha-GTP binds PDE6 inhibitory subunits: PDE6 active"]
    D --> E["cGMP hydrolyzed to GMP"]
    E --> F["CNG channels close: Na+ and Ca2+ influx falls"]
    F --> G["Membrane hyperpolarizes"]
    G --> H["Voltage-gated Ca2+ channels close: glutamate release falls"]
    F --> I["Intracellular Ca2+ falls (NCKX still extrudes Ca2+)"]
    I --> J["GCAPs activate guanylate cyclase; recoverin releases GRK1"]
    J --> K["cGMP resynthesis, faster R* shutoff, reduced sensitivity"]
```

1. **Activation of rhodopsin.** A photon isomerizes retinal and produces Meta II (R*).
2. **Activation of transducin.** Each R* catalytically activates many transducin molecules (of the order of hundreds per second), each exchanging GDP for GTP. The α subunit (Gtα-GTP) dissociates.
3. **Activation of PDE6.** Gtα-GTP binds the inhibitory γ subunits of PDE6, relieving the inhibition.
4. **Hydrolysis of cGMP.** Active PDE6 is extremely efficient (its catalytic rate approaches diffusion limits), and rapidly lowers cGMP.
5. **Channel closure and hyperpolarization.** CNG channels close, the dark current shrinks, and the cell hyperpolarizes (toward about −60 to −70 mV in saturating light). The response is graded with light intensity.
6. **Synaptic effect.** Reduced Ca²⁺ entry at the terminal reduces glutamate release, which is the signal passed to second-order neurons.

**Amplification.** Overall gain is high: of the order of 10⁵ cGMP molecules hydrolyzed per activated rhodopsin (approximate and species-dependent). In mammalian rods a single photoisomerization suppresses on the order of 0.5–1 pA of the dark current and hyperpolarizes the cell by about 1 mV, enough to be signaled reliably to the next neuron.

#### Cooperative Channel Gating Amplifies Small cGMP Changes

CNG channel opening depends steeply on cGMP, described by the Hill equation:

$$I = I_{\max}\,\frac{[\text{cGMP}]^{n}}{[\text{cGMP}]^{n} + K_{1/2}^{\,n}}$$

with a Hill coefficient $n \approx 2$–3 for rod CNG channels. At low open probability this approximates a power law, $I \propto [\text{cGMP}]^{n}$, so a modest fall in cGMP produces a larger fall in current.

**Example**

*Cooperativity.* Using $K_{1/2} = 20\ \mu$M, $n = 2.5$, and a dark cGMP of 3.5 µM (illustrative parameters):

```python
K, n, c0 = 20.0, 2.5, 3.5   # K1/2 (uM), Hill coefficient, dark cGMP (uM)

def open_frac(c):
    x = (c / K) ** n
    return x / (1 + x)

p0 = open_frac(c0)
for frac in (1.0, 0.9, 0.8, 0.5, 0.2):
    c = c0 * frac
    p = open_frac(c)
    print(f"cGMP {frac*100:5.0f}%  ({c:4.2f} uM)  open={p*100:6.3f}%  current={p/p0*100:6.1f}%")
```

**Output**



```
cGMP   100%  (3.50 uM)  open= 1.265%  current= 100.0%
cGMP    90%  (3.15 uM)  open= 0.975%  current=  77.1%
cGMP    80%  (2.80 uM)  open= 0.728%  current=  57.6%
cGMP    50%  (1.75 uM)  open= 0.226%  current=  17.9%
cGMP    20%  (0.70 uM)  open= 0.023%  current=   1.8%
```

A 10% fall in cGMP removes about 23% of the dark current, and a 20% fall removes about 42%. Only about 1% of channels are open in the dark, so the cell has a large reserve to close, and cooperativity makes the response steeply sensitive to small changes in cGMP.

### Termination, Calcium Feedback, and Recovery

Precise, rapid shut-off of the cascade is as important as activation. It keeps the single-photon response reproducible in amplitude and duration.

```mermaid
flowchart LR
    A["R* phosphorylated by GRK1 at multiple sites"] --> B["Arrestin-1 binds: R* capped"]
    C["Gt-alpha-GTP hydrolyzes GTP, accelerated by RGS9-1, Gbeta5, R9AP"] --> D["PDE6 returns to inactive state"]
    B --> E["Meta II decays: all-trans retinal released"]
    E --> F["RDH8 reduces it to all-trans retinol in the outer segment"]
    F --> G["Transport to RPE via IRBP"]
    G --> H["LRAT then RPE65 isomerohydrolase: 11-cis retinol"]
    H --> I["RDH5 oxidizes to 11-cis retinal"]
    I --> J["Return to photoreceptor and recombine with opsin"]
```

- **Rhodopsin shut-off.** GRK1 phosphorylates serine and threonine residues on the C-terminal tail of R*, and arrestin-1 then binds the phosphorylated receptor, blocking transducin binding. Multiple phosphorylation steps give a graded, stepwise decline that helps make the response reproducible.
- **Transducin and PDE6 shut-off.** The GTPase activity of Gtα is accelerated by a complex of RGS9-1, Gβ5L, and R9AP. This is typically the rate-limiting step of response recovery in rods. After GTP hydrolysis, Gtα-GDP releases PDE6, which returns to its inhibited state.
- **Restoring cGMP.** Guanylate cyclase (RetGC1/2) resynthesizes cGMP.
- **Calcium feedback.** Closure of CNG channels reduces Ca²⁺ influx, while NCKX continues to pump Ca²⁺ out, so intracellular Ca²⁺ falls (from a few hundred nM in the dark to a few tens of nM in bright light). This activates several feedback mechanisms:
  - **GCAPs** stimulate guanylate cyclase at low Ca²⁺, speeding cGMP resynthesis.
  - **Recoverin** inhibits GRK1 at high Ca²⁺, so the fall in Ca²⁺ releases GRK1 and speeds rhodopsin shut-off.
  - **Calmodulin binding to CNG channels** lowers the channels' apparent affinity for cGMP at high Ca²⁺ and raises it at low Ca²⁺, so channels reopen more readily.

    These feedback loops reduce the response to a given flash during background light, which is a molecular basis of light adaptation.

#### The Visual Cycle

Meta II decays, releasing all-*trans*-retinal, which is reduced to all-*trans*-retinol (vitamin A) and transported to the RPE. There it is esterified by LRAT, converted to 11-*cis*-retinol by RPE65 (an isomerohydrolase), and oxidized to 11-*cis*-retinal, which returns to the photoreceptor and recombines with opsin. Cones can also use a faster pathway involving Müller glial cells. Vitamin A deficiency limits regeneration and causes night blindness, while mutations in *RPE65* cause a severe early-onset retinal dystrophy (Leber congenital amaurosis type 2) for which a gene therapy (voretigene neparvovec) has been approved.

### Single-Photon Detection and Noise

Rods respond to single photons. This reliability depends on:

- a **high signal-to-noise ratio**: the single-photon response is large relative to the dark noise,
- a **low rate of spontaneous (thermal) isomerization** of rhodopsin (of the order of 10⁻³ to 10⁻² events per rod per second in mammals, an approximate range; thermal isomerization is more frequent for pigments with longer λmax, which is one argument for the rod pigment's peak near 500 nm),
- a reproducible response amplitude, from the multi-step shut-off described above.

Psychophysical detection near threshold is statistical. The classic experiments of Hecht, Shlaer, and Pirenne found that humans detect a brief dim flash when about 5–10 photons are absorbed by rods, spread over a region of hundreds of rods, so each rod typically absorbs at most one photon. If the number of photons absorbed on a given trial is Poisson-distributed with mean $\bar N$, and the observer requires at least $k$ absorbed photons to report seeing the flash, then:

$$P(\text{seen}) = 1 - \sum_{n=0}^{k-1} e^{-\bar N}\,\frac{\bar N^{\,n}}{n!}$$

**Example**

*Frequency-of-seeing curve.* With $k = 6$:

```python
import math

def p_seen(mean, k=6):
    return 1 - sum(math.exp(-mean) * mean**n / math.factorial(n) for n in range(k))

for m in (3, 6, 10):
    print(f"mean absorbed={m:>2}  P(seen)={p_seen(m):.3f}")
```

**Output**



```
mean absorbed= 3  P(seen)=0.084
mean absorbed= 6  P(seen)=0.554
mean absorbed=10  P(seen)=0.933
```

The gradual slope of the seeing curve reflects the randomness of photon arrival and absorption (quantum fluctuations), not internal variability of the observer, which was a key insight of these experiments. The threshold criterion $k$ itself includes an allowance for the retina's dark noise.

### Light and Dark Adaptation

#### Light Adaptation

Background light reduces the sensitivity of photoreceptors and shifts their operating range. In the mid-range, sensitivity follows **Weber's law** behavior:

$$S_F = \frac{S_F^{D}}{1 + I_B/I_0}$$

Here $S_F$ is flash sensitivity in the presence of background intensity $I_B$, $S_F^{D}$ is the dark-adapted sensitivity, and $I_0$ is the background that halves sensitivity. The steady-state relation between response amplitude and stimulus intensity is often described by a **Naka–Rushton (Hill-type) function**:

$$\frac{R}{R_{\max}} = \frac{I^{\,n}}{I^{\,n} + \sigma^{\,n}}$$

where $\sigma$ is the intensity giving half-maximal response. Adaptation shifts $\sigma$ to the right, which lets the photoreceptor keep responding to *changes* in light across a wide range of backgrounds instead of saturating. Mechanisms include the Ca²⁺-dependent feedback described above, which speeds the response and lowers gain, and, in cones, additional fast pigment regeneration and other cone-specific processes.

#### Pigment Bleaching and Dark Adaptation

After exposure to a bright light, a large fraction of pigment is bleached, and recovery of sensitivity in the dark follows the regeneration of pigment through the visual cycle and recovery of the transduction cascade. The human dark-adaptation curve is biphasic:

- **Cone branch.** Cones recover first (sensitivity improves over roughly the first 5–10 minutes) and reach a plateau.
- **Rod–cone break** (Kohlrausch break) at about 7–10 minutes, where rod sensitivity overtakes cone sensitivity.
- **Rod branch.** Rods continue to improve for roughly 20–40 minutes, and overall absolute threshold improves by several orders of magnitude (approximate times and magnitudes, which depend on the bleaching level).

This is why vision remains poor for several minutes after moving from bright light into a dark room.

#### Luminance Ranges

| Regime | Approximate luminance | Dominant photoreceptors |
| --- | --- | --- |
| Scotopic | Below about 0.003 cd/m² | Rods |
| Mesopic | About 0.003 to 3 cd/m² | Rods and cones |
| Photopic | Above about 3 cd/m² | Cones |

Boundaries are approximate and depend on conditions.

### Cone Phototransduction

Cones use the same overall strategy with cone-specific isoforms:

| Component | Rod | Cone |
| --- | --- | --- |
| Opsin | Rhodopsin | S, M, or L opsin |
| Transducin α | GNAT1 | GNAT2 |
| PDE6 | PDE6A/PDE6B (α and β subunits) | PDE6C (α′) with PDE6H (γ′) |
| CNG channel | CNGA1 and CNGB1 | CNGA3 and CNGB3 |
| Rhodopsin kinase | GRK1 | GRK1 and GRK7 |
| Arrestin | Arrestin-1 (SAG) | Arrestin-1 and cone arrestin (ARR3) |

Cones differ quantitatively from rods:

- Their single-photon responses are much smaller (reduced sensitivity of the order of tens-fold or more, approximate), because of faster shut-off of the cascade (faster R* inactivation and PDE6 shut-off and higher turnover of cGMP) and other factors.
- Their kinetics are faster, giving better temporal resolution.
- They resist saturation, because pigment regenerates rapidly and Ca²⁺-dependent feedback is more powerful, so they continue to signal changes over many log units of background intensity.

Cones also share responsibility for the fine spatial resolution of the fovea, because each foveal cone connects through private (midget) pathways.

### Signaling to the Rest of the Retina

Photoreceptor hyperpolarization **reduces glutamate release**. Second-order neurons interpret this in two ways:

- **ON bipolar cells** use a metabotropic glutamate receptor (mGluR6) that is sign-inverting: in the dark, glutamate closes the TRPM1 channel via a G-protein (Gαo) cascade, and light, by reducing glutamate, opens it, so these cells **depolarize in light**.
- **OFF bipolar cells** use ionotropic (AMPA/kainate) glutamate receptors that are sign-conserving, so these cells **hyperpolarize in light**.

Horizontal cells provide lateral inhibition that creates center–surround receptive fields. Rod signals reach ganglion cells mainly through rod bipolar cells and AII amacrine cells, which feed cone bipolar pathways. Visual information is encoded by roughly a million retinal ganglion cells per eye, whose axons form the optic nerve.

### Melanopsin and Non-Image-Forming Photoreception

A small subset of retinal ganglion cells (ipRGCs) contains **melanopsin (OPN4)**, a photopigment with λmax of about 480 nm. Melanopsin signals through a Gq-type cascade (PLCβ4 and TRPC channels) that **depolarizes** the cell, a rhabdomeric-type mechanism, in contrast to the ciliary cascade of rods and cones. ipRGCs respond slowly and are sustained, encoding ambient light level (irradiance). They also receive input from rods and cones. Their roles include:

- **Circadian photoentrainment** via projections to the suprachiasmatic nucleus,
- the **pupillary light reflex** via the olivary pretectal nucleus,
- effects on sleep, mood, and melatonin suppression,
- some contribution to conscious brightness perception.

Other opsins (OPN3, OPN5, and others) are expressed in various tissues, and deep-brain and pineal photoreceptors regulate seasonal and circadian behavior in non-mammalian vertebrates.

### Invertebrate and Other Photoreceptors

#### Rhabdomeric Photoreceptors

Many invertebrates (arthropods, mollusks) use **rhabdomeric** photoreceptors, in which the light-sensitive membrane is a dense array of microvilli (the rhabdomere). Phototransduction in *Drosophila* is the best-studied example:

1. Rhodopsin (Rh1, λmax about 480 nm) absorbs a photon and converts to metarhodopsin (about 570 nm).
2. Metarhodopsin activates a **Gq** protein, which activates **phospholipase C-β** (NorpA).
3. PLC hydrolyzes PIP₂ to DAG and IP₃, and **TRP and TRPL channels** open, admitting Na⁺ and Ca²⁺ and **depolarizing** the cell. The mechanism that gates the channels is debated (proposed contributions include DAG and polyunsaturated fatty acid metabolites, PIP₂ depletion, and mechanical changes in the microvillar membrane) [Unverified: the gating mechanism is not resolved].
4. Single photons produce discrete "quantum bumps" of inward current (of the order of 10 pA).
5. The metarhodopsin state is thermally stable and is converted back to rhodopsin by absorbing a second photon (a **bistable pigment**). The chromophore stays bound, so no separate visual cycle through an RPE-like tissue is needed in flies.
6. Arrestin binding terminates the signal.

#### Comparison of Cascades

| Feature | Vertebrate rod/cone (ciliary) | Invertebrate rhabdomeric |
| --- | --- | --- |
| Opsin class | Ciliary (c-opsin) | Rhabdomeric (r-opsin) |
| G-protein | Gt (transducin) | Gq |
| Effector | PDE6 (lowers cGMP) | PLC-β (produces DAG/IP₃) |
| Channel | CNG (closes in light) | TRP/TRPL (opens in light) |
| Response | Hyperpolarization | Depolarization |
| Pigment regeneration | Visual cycle via RPE | Often photoregeneration (bistable pigment) |
| Vertebrate example of same type | Rods, cones | Melanopsin ipRGCs |

The two opsin families diverged early in animal evolution, and phototransduction cascades appear to have been recruited and modified independently in different lineages [Inference].

#### Microbial Rhodopsins and Optogenetics

Type I (microbial) rhodopsins in archaea, bacteria, and algae also use retinal, but they are an unrelated protein family that functions directly as light-gated ion channels or pumps (the retinal isomerizes from all-*trans* to 13-*cis*). Channelrhodopsins and related proteins are used as **optogenetic tools** to control neuron activity with light, and they are being tested to restore light sensitivity to retinas that have lost photoreceptors.

### Color Vision Basics

Human trichromacy rests on three cone classes with overlapping spectral sensitivities. Downstream circuits compare their outputs (opponent processing: L versus M, and S versus L+M) to encode hue. Key facts:

- S cones make up a small minority of cones (roughly 5–10%) and are absent from the foveola. The ratio of L to M cones varies widely among individuals with normal color vision.
- Most mammals are dichromats. Old World primates (including humans) evolved trichromacy through duplication and divergence of the X-linked L/M opsin gene.
- Birds, reptiles, and many fish have four or more cone types (often with colored oil droplets that narrow spectral sensitivity), and mantis shrimp have a dozen or more photoreceptor classes.
- Heterozygous female carriers of an anomalous M/L pigment may possess four cone types, and whether this confers functional tetrachromacy is debated [Unverified].

### Disorders of Photoreceptors

| Condition | Typical genes or cause | Mechanism and features |
| --- | --- | --- |
| Retinitis pigmentosa | *RHO* (for example P23H), *PDE6A/B*, *RPGR*, *USH2A*, many others | Progressive rod degeneration followed by cone loss: night blindness, tunnel vision |
| Leber congenital amaurosis | *RPE65*, *GUCY2D*, *CEP290*, others | Severe early-onset visual loss; *RPE65* disease treatable by gene therapy |
| Stargardt disease | *ABCA4* | Accumulation of toxic retinoid by-products, macular degeneration |
| Achromatopsia | *CNGA3*, *CNGB3*, *GNAT2*, *PDE6C*, *PDE6H* | Absent or dysfunctional cones: poor acuity, photophobia, color blindness |
| Congenital stationary night blindness | *RHO*, *GNAT1*, *PDE6B* (phototransduction forms); *NYX*, *TRPM1*, *GRM6* (bipolar signaling forms) | Non-progressive night vision impairment |
| Oguchi disease | *SAG* (arrestin), *GRK1* | Delayed recovery after light; stationary night blindness |
| Red–green color deficiency | *OPN1LW/OPN1MW* rearrangements | Loss or alteration of L or M pigment |
| Blue cone monochromacy | *OPN1LW/OPN1MW* locus control region | Only S cones and rods functional |
| Vitamin A deficiency | Dietary | Reduced chromophore: night blindness, xerophthalmia |
| Age-related macular degeneration | Genetic and environmental (including complement pathway variants) | Degeneration of macular RPE and photoreceptors |
| Light damage | Excess exposure | Photochemical damage to photoreceptors and RPE |

Therapeutic strategies include gene replacement (for *RPE65* and others in trials), pharmacological modulation of the visual cycle, retinal prostheses, optogenetic restoration of light sensitivity to surviving inner retinal neurons, and cell-replacement approaches. Many are at the experimental or early clinical stage, and benefits vary with disease stage.

### Experimental and Clinical Measures

| Method | What it measures |
| --- | --- |
| Suction-electrode recording | Photocurrent of single rods or cones, including single-photon responses |
| Intracellular and patch-clamp recording | Membrane potential and currents in photoreceptors |
| Electroretinogram (ERG) | Mass retinal response: the a-wave reflects photoreceptor hyperpolarization, the b-wave reflects bipolar and Müller cell activity |
| Dark adaptometry | Time course of threshold recovery after bleaching |
| Fundus autofluorescence and optical coherence tomography (OCT) | Structure and metabolic status of photoreceptor and RPE layers |
| Adaptive optics imaging | Imaging of individual cones in the living eye |
| Microspectrophotometry | Absorption spectra of single photoreceptors |
| Genetic testing | Identification of causal variants in inherited retinal diseases |

### Common Misconceptions

- **"Photoreceptors depolarize when light hits them."** Vertebrate rods and cones hyperpolarize in light. Invertebrate rhabdomeric photoreceptors and melanopsin ipRGCs depolarize.
- **"Rods see black and white because of a lack of color neurons downstream."** Rods contain a single pigment, so by univariance they cannot signal wavelength. Rod signals alone cannot support color discrimination.
- **"Each cone type responds to a single color."** Each cone class absorbs a broad range of wavelengths. "Blue," "green," and "red" are only rough labels for their peak sensitivities.
- **"Dark adaptation is just the pupil opening."** Pupil dilation changes retinal illumination by only about a factor of 10 to 16, while sensitivity changes by orders of magnitude due to photoreceptor and retinal mechanisms.
- **"The visual cycle makes the retina immune to bright light."** Excess light can damage photoreceptors and the RPE, and some retinoid by-products are toxic.
- **"Photoreceptors only detect light for vision."** Melanopsin cells and other photopigments mediate circadian, pupillary, and other non-image-forming responses.

**Conclusion**

Photoreceptors convert light into a graded electrical signal through a highly amplified and tightly regulated cascade. In vertebrate rods and cones, photoisomerization of retinal activates an opsin, which activates transducin and PDE6, lowers cGMP, closes CNG channels, and hyperpolarizes the cell and reduces glutamate release. Rapid, multi-step shut-off and calcium-dependent feedback make single-photon responses reproducible and allow adaptation across many orders of magnitude of light intensity. The visual cycle regenerates the chromophore, and spectrally distinct opsins provide the basis of color vision. Invertebrate and melanopsin photoreceptors show that very different cascades can achieve light detection. The detailed molecular understanding of phototransduction explains a wide range of retinal diseases and has opened the way to gene-based and optogenetic therapies.

**Related Topics**

- Retinal circuitry: bipolar, horizontal, amacrine, and ganglion cells
- Color vision and opponent processing
- Visual cycle biochemistry and RPE function
- Inherited retinal degenerations and gene therapy
- Melanopsin, circadian photoentrainment, and the pupillary light reflex
- Optogenetics and retinal prosthetics
- Invertebrate vision and compound eyes
- G-protein-coupled receptor signaling
- Visual psychophysics: threshold, adaptation, and contrast sensitivity
- Evolution of opsins and eyes