## Hearing


### Overview

**Hearing (audition)** is the sensory system that detects sound, which is rapid pressure variation in an elastic medium such as air or water. It converts that mechanical energy into neural signals that the brain uses to identify sound sources, locate them, recognize speech and music, and detect warning cues. The system has four functional stages:

1. **Collection and conduction.** The outer and middle ear gather sound and match the impedance of air to the fluid-filled inner ear.
2. **Frequency analysis and transduction.** The cochlea separates sound into frequency components along the basilar membrane, and hair cells convert vibration into electrical signals.
3. **Neural coding and brainstem processing.** The auditory nerve and brainstem nuclei extract timing, level, and spectral features, and compare the two ears.
4. **Cortical interpretation.** Auditory cortex and associated areas build perceptions of pitch, timbre, location, auditory objects, speech, and music.

Young healthy humans hear roughly 20 Hz to 20 kHz, with the best sensitivity at about 1–4 kHz, the range that carries most speech information. Absolute threshold at the most sensitive frequencies is close to 0 dB SPL, corresponding to air-particle motion of the order of picometers at the eardrum.

**Key Points**

- The middle ear boosts sound pressure by roughly 20–30 dB to overcome the loss that would otherwise occur at the air–fluid boundary.
- The cochlea performs a mechanical Fourier-like analysis. High frequencies peak near the stiff base and low frequencies near the flexible apex (tonotopy).
- Inner hair cells are the sensory transducers. Outer hair cells act as active amplifiers that sharpen tuning and compress dynamic range.
- Auditory processing is bilateral and hierarchical (cochlear nucleus, superior olive, inferior colliculus, medial geniculate body, auditory cortex), and the brainstem compares timing and level between the ears to localize sound.
- Mammalian cochlear hair cells do not regenerate meaningfully, so noise, ageing, ototoxic drugs, and genetic factors cause permanent hearing loss.

### Foundational Terminology

| Term | Meaning |
| --- | --- |
| Frequency | Number of pressure cycles per second (Hz); the main correlate of pitch |
| Amplitude | Size of pressure variation; the main correlate of loudness |
| Sound pressure level (SPL) | Level in decibels relative to 20 µPa |
| Hearing level (HL) | Threshold level relative to the average normal-hearing threshold at each frequency |
| Tonotopy | Orderly spatial mapping of frequency onto a neural structure |
| Traveling wave | Wave of basilar membrane displacement moving from base toward apex |
| Characteristic frequency (CF) | Frequency at which a neuron or cochlear place has the lowest threshold |
| Endolymph / perilymph | The K⁺-rich fluid of the cochlear duct and the Na⁺-rich fluid of the other cochlear scalae |
| Endocochlear potential | Positive potential (about +80 mV) of endolymph relative to perilymph |
| Phase locking | Firing of auditory neurons at a consistent phase of a sound waveform |
| ITD / ILD | Interaural time difference / interaural level difference |
| Critical band | Frequency range within which sounds interact (mask) at one place of the cochlea |
| Otoacoustic emission (OAE) | Sound produced by the cochlea itself, a by-product of outer hair cell activity |
| Auditory brainstem response (ABR) | Scalp-recorded electrical response of the auditory pathway to clicks or tones |

### Physics of Sound

#### Waves and Decibels

Sound in air is a longitudinal pressure wave. Its speed in air at about 20 °C is roughly 343 m/s, and wavelength is:

$$\lambda = \frac{v}{f}$$

At 1 kHz, $\lambda \approx 0.34$ m. At 20 kHz, $\lambda \approx 1.7$ cm. At 20 Hz, $\lambda \approx 17$ m.

Because hearing spans an enormous range of pressures (about a millionfold), levels are expressed on a logarithmic decibel scale:

$$L_p = 20\log_{10}\!\left(\frac{p}{p_0}\right), \qquad p_0 = 20\ \mu\text{Pa}$$



$$L_I = 10\log_{10}\!\left(\frac{I}{I_0}\right), \qquad I_0 = 10^{-12}\ \text{W/m}^2$$

A doubling of pressure adds about 6 dB, and a doubling of intensity adds about 3 dB. Typical levels (approximate):

| Sound | Approximate level (dB SPL) |
| --- | --- |
| Hearing threshold at best frequency | 0 |
| Quiet room | 30 |
| Normal conversation | 60 |
| Heavy city traffic | 80–85 |
| Loud concert, power tools | 100–110 |
| Pain threshold, jet engine at close range | 120–140 |

Occupational guidance commonly sets about 85 dBA over 8 hours as the level at which sustained exposure begins to carry risk of hearing damage, with a 3 dB trade-off (halving permitted time for each 3 dB increase) in some standards and 5 dB in others. Individual susceptibility varies.

#### Spectral Content

Real sounds are sums of sinusoidal components. Voiced speech and musical tones have a **fundamental frequency** and harmonics, and the pattern of energy across frequency (the spectrum) and over time (the envelope) determines timbre and identity.

### Anatomy and Function of the Ear

#### Outer Ear

- The **pinna** collects sound and imposes direction-dependent spectral filtering (notches and peaks, mainly above about 4–6 kHz) that helps localize sound in elevation and resolve front–back ambiguity.
- The **ear canal** (about 2.5 cm long, closed at the eardrum) acts as a quarter-wave resonator that amplifies sound in the 2–4 kHz region by roughly 10–15 dB.

**Example**

*Ear canal resonance.* A tube closed at one end resonates at $f = v/(4L)$. With $L = 0.025$ m:

$$f = \frac{343}{4 \times 0.025} \approx 3430\ \text{Hz}$$

This matches the observed peak in human sensitivity near 3–4 kHz.

#### Middle Ear

The middle ear is an air-filled cavity connected to the pharynx by the Eustachian tube (which equalizes pressure). It contains the three **ossicles**: malleus, incus, and stapes. The tympanic membrane (eardrum) drives the malleus, which drives the incus and then the stapes. The stapes footplate sits in the oval window of the cochlea.

**Impedance matching.** If sound pressure waves in air struck the fluid-filled cochlea directly, most of the energy would be reflected because the acoustic impedance of fluid is far higher than that of air. The transmission fraction is approximately:

$$T \approx \frac{4Z_{air}Z_{fluid}}{(Z_{air}+Z_{fluid})^2} \approx \frac{4Z_{air}}{Z_{fluid}}$$

With $Z_{air} \approx 415$ rayl and $Z_{water} \approx 1.5 \times 10^{6}$ rayl, $T \approx 0.0011$ (about 0.1%), a loss of roughly 30 dB. The middle ear recovers most of this loss with three mechanisms:

- **Area ratio.** Effective eardrum area (about 55 mm²) concentrates force onto the much smaller stapes footplate (about 3.2 mm²), a ratio of about 17.
- **Lever action.** The ossicular chain has a lever ratio of about 1.3.
- **Eardrum curvature (buckling) effects** add a smaller gain.

**Example**

*Middle ear gain.* The theoretical pressure gain from area and lever ratios is $17 \times 1.3 \approx 22$, which is:

$$20\log_{10}(22) \approx 27\ \text{dB}$$

Measured gain is lower (about 20–25 dB) because of frictional and other losses, and it depends on frequency (best at roughly 1–3 kHz).

**Middle ear muscles.** The **tensor tympani** (trigeminal nerve) and **stapedius** (facial nerve) contract in response to loud sound (the **acoustic reflex**) and before vocalization. This stiffens the chain and reduces transmission mainly at low frequencies by about 10–20 dB, with a latency of tens of milliseconds, so it protects poorly against sudden impulsive sounds.

#### Inner Ear: The Cochlea

The human cochlea is a spiral of about 2.75 turns and about 35 mm in unrolled length. It contains three fluid-filled chambers:

| Chamber | Fluid | Notes |
| --- | --- | --- |
| Scala vestibuli | Perilymph | Begins at the oval window |
| Scala media (cochlear duct) | Endolymph | Contains the organ of Corti; K⁺-rich with +80 mV endocochlear potential generated by the stria vascularis |
| Scala tympani | Perilymph | Ends at the round window, which relieves fluid pressure |

The scala vestibuli and scala tympani connect at the apex through the **helicotrema**. The **basilar membrane** separates the scala media from the scala tympani and carries the **organ of Corti**, topped by the overlying **tectorial membrane**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 270" width="800" height="270" role="img">

<title>Unrolled cochlea with tonotopic map and traveling wave (svg_diagram)</title>

<text x="400" y="16" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Unrolled Cochlea and Tonotopy (svg_diagram)</text>

<rect x="100" y="80" width="600" height="110" rx="20" fill="`#4a90d9`" fill-opacity="0.12" stroke="#888" stroke-width="1.5" />

<line x1="104" y1="135" x2="690" y2="135" stroke="#888" stroke-width="3" />

<rect x="94" y="98" width="10" height="30" fill="`#d98c7a`" fill-opacity="0.6" stroke="#888" />

<rect x="94" y="144" width="10" height="30" fill="`#e6c76a`" fill-opacity="0.6" stroke="#888" />

<text x="20" y="116" font-size="11" fill="currentColor">Oval window</text>

<text x="20" y="162" font-size="11" fill="currentColor">Round window</text>

<path d="M120,135 Q300,126 456,100 Q472,100 486,135" fill="`#d98c7a`" fill-opacity="0.3" stroke="#888" stroke-width="1.5" />

<line x1="456" y1="100" x2="456" y2="58" stroke="#888" stroke-dasharray="4,3" />

<text x="456" y="52" text-anchor="middle" font-size="11" fill="currentColor">Traveling wave peak for a 1 kHz tone</text>

<text x="250" y="96" font-size="11" fill="currentColor">Scala vestibuli</text>

<text x="360" y="172" font-size="11" fill="currentColor">Scala tympani</text>

<text x="600" y="127" text-anchor="middle" font-size="11" fill="currentColor">Basilar membrane</text>

<text x="705" y="110" font-size="10" fill="currentColor">Helicotrema</text>

<line x1="120" y1="192" x2="120" y2="204" stroke="#888" />

<line x1="203" y1="192" x2="203" y2="204" stroke="#888" />

<line x1="307" y1="192" x2="307" y2="204" stroke="#888" />

<line x1="456" y1="192" x2="456" y2="204" stroke="#888" />

<line x1="522" y1="192" x2="522" y2="204" stroke="#888" />

<line x1="634" y1="192" x2="634" y2="204" stroke="#888" />

<line x1="680" y1="192" x2="680" y2="204" stroke="#888" />

<text x="120" y="218" text-anchor="middle" font-size="11" fill="currentColor">20 kHz</text>

<text x="203" y="218" text-anchor="middle" font-size="11" fill="currentColor">10 kHz</text>

<text x="307" y="218" text-anchor="middle" font-size="11" fill="currentColor">4 kHz</text>

<text x="456" y="218" text-anchor="middle" font-size="11" fill="currentColor">1 kHz</text>

<text x="522" y="218" text-anchor="middle" font-size="11" fill="currentColor">500 Hz</text>

<text x="634" y="218" text-anchor="middle" font-size="11" fill="currentColor">100 Hz</text>

<text x="684" y="218" text-anchor="middle" font-size="11" fill="currentColor">~20 Hz</text>

<text x="120" y="250" text-anchor="middle" font-size="11" fill="currentColor">Base (narrow, stiff)</text>

<text x="680" y="250" text-anchor="middle" font-size="11" fill="currentColor">Apex (wide, flexible)</text>

</svg>

### Cochlear Mechanics

#### The Traveling Wave and Tonotopy

Stapes motion sets up a pressure difference across the basilar membrane that produces a **traveling wave** moving from base toward apex. The membrane is narrow and stiff at the base and wide and flexible at the apex, so each frequency produces a wave that grows to a maximum at a characteristic place and then collapses rapidly beyond it. High frequencies peak near the base, and low frequencies peak near the apex (Georg von Békésy, who observed this in cadaver cochleae).

The place–frequency relationship in humans is well described by the **Greenwood function**:

$$F = A\left(10^{a x} - k\right)$$

Here $x$ is the proportional distance from the apex (0 to 1), and the standard human parameters are $A = 165.4$, $a = 2.1$, and $k = 0.88$. This gives approximately 20 Hz at the apex and 20.7 kHz at the base. The inverse relation is $x = \log_{10}(F/A + k)/a$. For example, 1 kHz maps to about $x = 0.40$ (roughly 14 mm from the apex in a 35 mm cochlea).

#### The Cochlear Amplifier

A passive basilar membrane would be broadly tuned and insensitive. In living cochleae, **outer hair cells (OHCs)** provide active amplification:

- OHCs change length in response to membrane potential changes (**electromotility**), driven by the motor protein **prestin** (SLC26A5) in their lateral membrane.
- Hair-bundle mechanics also contribute to active force generation.
- The resulting positive feedback boosts basilar membrane motion by roughly 40–60 dB at low sound levels, sharpens frequency tuning, and produces compressive nonlinearity (output grows by only a fraction of a dB per dB of input at moderate levels).
- Active cochlear processes generate **otoacoustic emissions**, which are used clinically to screen OHC function.

Loss of OHCs produces elevated thresholds, broader tuning, and loss of compression (a basis for "recruitment", an abnormally rapid growth of loudness).

### Hair Cells and Mechanotransduction

#### Cell Types and Innervation

| Feature | Inner hair cells (IHC) | Outer hair cells (OHC) |
| --- | --- | --- |
| Approximate number (human) | About 3,500, single row | About 12,000, three rows |
| Main role | Sensory transduction to the brain | Active amplification and tuning |
| Afferent innervation | Type I spiral ganglion neurons (about 90–95% of afferents; roughly 10 fibers per IHC) | Type II spiral ganglion neurons (about 5–10% of afferents) |
| Efferent innervation | Lateral olivocochlear fibers (onto afferent dendrites) | Medial olivocochlear fibers (onto OHCs) |

The spiral ganglion contains about 30,000 or more afferent neurons in humans. Their central axons form the cochlear division of the vestibulocochlear nerve (cranial nerve VIII).

#### Transduction Steps

Each hair cell has a **hair bundle** of stereocilia arranged in rows of graded height and linked by **tip links** (made of cadherin-23 and protocadherin-15).

```mermaid
flowchart TD
    A["Sound pressure wave in air"] --> B["Pinna and ear canal: collection and resonance"]
    B --> C["Eardrum and ossicles: impedance matching"]
    C --> D["Stapes pushes oval window: fluid wave in perilymph"]
    D --> E["Basilar membrane traveling wave with place-specific peak"]
    E --> F["Shear between tectorial membrane and organ of Corti deflects hair bundles"]
    F --> G["Tip links tension and open MET channels (TMC1/2 complex)"]
    G --> H["K+ influx from endolymph: depolarization"]
    H --> I["CaV1.3 channels open in inner hair cell"]
    I --> J["Glutamate release at ribbon synapse"]
    J --> K["Action potentials in spiral ganglion neurons"]
    K --> L["Auditory nerve to cochlear nucleus"]
```

1. Deflection of the bundle toward the tallest stereocilia increases tension in the tip links and opens mechanoelectrical transduction (MET) channels. The pore-forming complex includes TMC1 (and TMC2 in early development) with accessory proteins such as LHFPL5, TMIE, and CIB2.
2. Because the endolymph is K⁺-rich and positive (+80 mV), while the hair cell interior is negative (about −40 to −60 mV), the driving force for K⁺ entry is large (roughly 120–140 mV), and cation influx depolarizes the cell.
3. Deflection in the opposite direction closes channels and hyperpolarizes the cell.
4. In IHCs, depolarization opens CaV1.3 channels, and Ca²⁺ triggers release of glutamate (loaded by VGLUT3) from **ribbon synapses**. Otoferlin is important for vesicle fusion at this synapse.
5. In OHCs, depolarization shortens the cell and hyperpolarization lengthens it (prestin), providing the amplifying force.

The transduction process is fast and adapts through Ca²⁺-dependent mechanisms, which keeps bundles in their most sensitive operating range.

### The Auditory Nerve and Neural Coding

- **Frequency coding.** Each auditory nerve fiber is tuned to a characteristic frequency set by the place where its IHC lies (place code). Tuning curves are sharp at low sound levels and broaden at high levels.
- **Temporal coding (phase locking).** Fibers fire at a preferred phase of low-frequency waveforms. Phase locking is robust up to a few kHz and declines above roughly 3–5 kHz, because the IHC membrane acts as a low-pass filter. It underlies pitch for low frequencies and interaural timing comparisons.
- **Intensity coding.** Louder sounds increase firing rate, recruit more fibers (as tuning broadens), and involve different fiber types. Fibers differ in spontaneous rate: high-spontaneous-rate fibers have low thresholds and narrow dynamic ranges, while low-spontaneous-rate fibers have high thresholds and wider dynamic ranges, extending coding to high levels.
- **Cochlear synaptopathy.** Noise exposure and ageing in animals can destroy synapses (particularly of low-spontaneous-rate fibers) without raising audiometric thresholds. Whether this causes "hidden hearing loss" in humans is still debated.
- **Efferent feedback.** Medial olivocochlear efferents reduce OHC gain, which can protect against loud sound and improve detection of signals in noise.

### Central Auditory Pathways

```mermaid
flowchart TD
    A["Auditory nerve (CN VIII)"] --> B["Cochlear nuclei: AVCN, PVCN, DCN"]
    B --> C["Superior olivary complex: MSO (ITD), LSO (ILD), MNTB"]
    B --> D["Nuclei of lateral lemniscus"]
    C --> D
    D --> E["Inferior colliculus (midbrain)"]
    B --> E
    E --> F["Medial geniculate body (thalamus)"]
    F --> G["Primary auditory cortex A1 (Heschl's gyrus)"]
    G --> H["Belt and parabelt cortex: superior temporal regions"]
    H --> I["Ventral stream: what; dorsal stream: where and how"]
    G -.->|"corticofugal feedback"| E
```

| Structure | Main features |
| --- | --- |
| Cochlear nuclei (ventral and dorsal) | First central synapse; parallel pathways extract timing (anteroventral), onset, and spectral features (dorsal, linked to pinna cues) |
| Superior olivary complex | First site of binaural convergence. Medial superior olive (MSO) is sensitive to interaural time differences; lateral superior olive (LSO) to interaural level differences (excitation from the same side and inhibition from the opposite side via the medial nucleus of the trapezoid body) |
| Nuclei of the lateral lemniscus | Temporal processing and relay |
| Inferior colliculus | Obligatory midbrain integration hub; tonotopic; combines binaural, spectral, and temporal cues; includes reflex pathways |
| Medial geniculate body | Thalamic relay with tonotopic lemniscal and non-lemniscal divisions |
| Auditory cortex (primary A1 in Heschl's gyrus; belt and parabelt) | Tonotopic maps in primary fields; more complex feature and object selectivity in higher areas; left-hemisphere dominance for speech in most right-handed people |

Key organizational principles:

- **Bilateral representation.** Auditory pathways cross at multiple levels, so unilateral lesions above the cochlear nuclei rarely cause marked unilateral deafness.
- **Tonotopy** is preserved through most of the pathway.
- **Parallel streams.** Higher auditory cortex is often described as having a ventral ("what", object and speech identity) and a dorsal ("where" and "how", spatial processing and sensorimotor integration) stream.
- **Descending (corticofugal) pathways** from cortex modulate processing at the thalamus, midbrain, and cochlear levels.
- **Reflexes.** Brainstem pathways mediate the acoustic startle response, orienting movements via the superior colliculus, and middle-ear muscle contraction.

### Sound Localization

#### Binaural and Monaural Cues

- **Interaural time difference (ITD)** is dominant for low frequencies (below about 1.5 kHz), where phase can be compared unambiguously.
- **Interaural level difference (ILD)** is dominant for high frequencies, where the head casts an acoustic shadow (significant when the wavelength is smaller than the head, above about 1.5–2 kHz).
- **Spectral cues** from the pinna are used for elevation and front–back discrimination.
- **Distance cues** include level, spectral changes with distance, and the direct-to-reverberant energy ratio.

This is the classical **duplex theory** of sound localization (Lord Rayleigh).

The maximum ITD for a spherical head of radius $a$ (Woodworth approximation) is:

$$\text{ITD}(\theta) = \frac{a}{c}\left(\theta + \sin\theta\right)$$

Here $\theta$ is the azimuth angle in radians (from straight ahead), $a \approx 0.0875$ m, and $c \approx 343$ m/s.

**Example**

*Maximum ITD.* For a source directly to one side ($\theta = \pi/2$):

$$\text{ITD} = \frac{0.0875}{343}\left(1.5708 + 1\right) \approx 6.6 \times 10^{-4}\ \text{s} \approx 660\ \mu\text{s}$$

For a source at 30°: $\text{ITD} = (0.0875/343)(0.5236 + 0.5) \approx 261\ \mu$s. Humans can detect ITD changes of the order of 10 µs, and the minimum audible angle straight ahead is about 1°, which implies timing precision far finer than the duration of a single action potential.

**Example**

*Computing place, level, and timing in code.*

```python
import math

def greenwood(x, A=165.4, a=2.1, k=0.88):
    """Characteristic frequency (Hz) at proportional distance x from apex."""
    return A * (10 ** (a * x) - k)

def place(f, A=165.4, a=2.1, k=0.88):
    """Proportional distance from apex for frequency f (Hz)."""
    return math.log10(f / A + k) / a

def spl(p, p0=20e-6):
    """Sound pressure level in dB SPL for pressure p in Pa."""
    return 20 * math.log10(p / p0)

def itd_us(theta_deg, a=0.0875, c=343.0):
    """Woodworth ITD in microseconds."""
    th = math.radians(theta_deg)
    return (a / c) * (th + math.sin(th)) * 1e6

for x in (0, 0.25, 0.5, 0.75, 1):
    print(f"x={x:.2f}  f={greenwood(x):8.1f} Hz")
print(f"1 kHz maps to x={place(1000):.3f}")
for p in (20e-6, 0.02, 1.0):
    print(f"p={p:9.6f} Pa  L={spl(p):6.2f} dB SPL")
for ang in (0, 30, 60, 90):
    print(f"azimuth={ang:>2} deg  ITD={itd_us(ang):6.1f} us")
```

**Output**



```
x=0.00  f=    19.8 Hz
x=0.25  f=   408.5 Hz
x=0.50  f=  1710.3 Hz
x=0.75  f=  6070.8 Hz
x=1.00  f= 20677.1 Hz
1 kHz maps to x=0.400
p= 0.000020 Pa  L=  0.00 dB SPL
p= 0.020000 Pa  L= 60.00 dB SPL
p= 1.000000 Pa  L= 93.98 dB SPL
azimuth= 0 deg  ITD=   0.0 us
azimuth=30 deg  ITD= 261.1 us
azimuth=60 deg  ITD= 488.1 us
azimuth=90 deg  ITD= 655.8 us
```

Frequency is spread roughly logarithmically along the cochlea: each quarter of the length from apex to base covers a larger frequency interval than the one before. A pressure of 0.02 Pa corresponds to 60 dB SPL (normal conversation), and a pressure of 1 Pa to about 94 dB SPL. The Woodworth ITD model is a simplification of the real head, which also depends on frequency and individual anatomy.

#### Further Localization Phenomena

- **Cone of confusion.** Sources on a cone around the interaural axis give the same ITD and ILD, and head movements and spectral cues disambiguate them.
- **Precedence effect.** When a sound and its early reflection arrive within a few milliseconds, the first-arriving wavefront dominates perceived location, which supports localization in reverberant rooms.
- **Owls and bats.** Barn owls form a neural map of auditory space (computed from ITD and ILD) in the midbrain, and echolocating bats use extreme high-frequency hearing and precise delay processing.

### Auditory Perception

#### Pitch

Pitch is the perceptual correlate of periodicity. Two complementary mechanisms contribute:

- **Place (rate-place) coding**, based on the tonotopic location of maximal excitation.
- **Temporal coding**, based on phase-locked firing at the period of the waveform, which is most effective at low frequencies.

Humans perceive the pitch of a harmonic complex even when the fundamental is missing (**missing fundamental** or residue pitch), showing that pitch is computed from the pattern of harmonics and not just from energy at the fundamental. Frequency discrimination is fine: the just-noticeable difference is about 0.2–0.5% of frequency at mid-range frequencies (a few Hz at 1 kHz).

#### Loudness

Loudness depends on level, frequency, and duration. **Equal-loudness contours** (the Fletcher–Munson family, standardized as ISO 226) show the SPL required for tones of different frequencies to sound equally loud, and the **phon** scale labels them by their 1 kHz level. Sensitivity is lowest at very low and very high frequencies, and the contours flatten at high levels.

Loudness grows as a power function of sound intensity. Stevens' power law gives:

$$\text{Loudness} \propto I^{0.3}$$

**Example**

*Loudness doubling.* A 10 dB increase corresponds to a tenfold intensity increase. The loudness ratio is $10^{0.3} \approx 2.0$, which is the origin of the rule of thumb that about 10 dB sounds roughly twice as loud (approximate and dependent on frequency and level). The just-noticeable change in level is about 1 dB under good conditions.

#### Masking and Critical Bands

A sound can make a weaker sound inaudible (**masking**). Masking is strongest when the two sounds are close in frequency, because they excite overlapping regions of the basilar membrane. The bandwidth of the auditory filter at a given frequency is described by the equivalent rectangular bandwidth (ERB):

$$\text{ERB} = 24.7\,(4.37\,f_{\text{kHz}} + 1)\ \text{Hz}$$

**Example**

*Auditory filter width.* At $f = 1$ kHz:

$$\text{ERB} = 24.7 \times (4.37 + 1) = 24.7 \times 5.37 \approx 133\ \text{Hz}$$

Two tones closer than about 133 Hz around 1 kHz fall within the same auditory filter and interact strongly (producing beats or roughness), while wider separations are resolved separately. About 24 critical bands span the audible range (the Bark scale).

#### Timbre and Auditory Scene Analysis

- **Timbre** depends on the spectral envelope, harmonic structure, and temporal envelope (attack and decay). It lets listeners distinguish instruments and voices playing the same note.
- **Auditory scene analysis** organizes the mixture of sounds reaching the ears into separate sources (streams), using cues such as common onset, harmonicity, spatial location, and continuity. This underlies the "cocktail party" ability to follow one voice among many.

#### Speech Perception

Speech sounds are carried by spectral peaks called **formants** (resonances of the vocal tract) and by rapid temporal cues such as voice onset time. Perception is largely categorical (for example distinguishing /b/ from /p/), highly robust to degradation, and supported by top-down knowledge. Temporal resolution is fine: gap detection thresholds are a few milliseconds in normal listeners.

### Assessment of Hearing

| Test | What it measures |
| --- | --- |
| Pure-tone audiometry | Air-conduction and bone-conduction thresholds (dB HL) at octave frequencies, typically 250 Hz–8 kHz |
| Tuning-fork tests (Rinne, Weber) | Bedside screening to distinguish conductive from sensorineural loss |
| Tympanometry and acoustic reflex testing | Middle ear compliance and reflex pathway integrity |
| Otoacoustic emissions | Outer hair cell function; newborn screening |
| Auditory brainstem response (ABR) | Neural synchrony along the auditory pathway; waves I–V approximately reflect auditory nerve, cochlear nucleus, superior olive, lateral lemniscus, and inferior colliculus |
| Speech audiometry | Speech recognition thresholds and word recognition in quiet and in noise |
| Imaging (MRI, CT) | Structural causes (for example vestibular schwannoma, malformations) |

**Degree of hearing loss.** One widely used scheme (World Health Organization, based on the better ear's average threshold at 0.5, 1, 2, and 4 kHz) is: normal below 20 dB HL; mild 20 to under 35; moderate 35 to under 50; moderately severe 50 to under 65; severe 65 to under 80; profound 80 to under 95; and complete at 95 dB HL or higher. Other classification schemes use slightly different cut points.

### Hearing Loss and Disorders

#### Types

| Type | Site | Examples | Typical audiometric pattern |
| --- | --- | --- | --- |
| Conductive | Outer or middle ear | Earwax impaction, otitis media with effusion, tympanic perforation, otosclerosis (stapes fixation), ossicular discontinuity | Air–bone gap, thresholds worse by air than bone conduction; speech clarity preserved once loud enough |
| Sensorineural | Cochlea (sensory) or auditory nerve (neural) | Presbycusis, noise-induced loss, ototoxicity, genetic loss, Ménière's disease | Air and bone thresholds both elevated; often high-frequency sloping; reduced clarity, recruitment |
| Mixed | Both | Combination of the above | Elevated thresholds with an air–bone gap |
| Retrocochlear/central | Auditory nerve, brainstem, cortex | Vestibular schwannoma, auditory neuropathy, stroke, demyelination | Disproportionately poor speech understanding, abnormal ABR or acoustic reflexes |

#### Causes of Sensorineural Loss

- **Presbycusis (age-related hearing loss)** is gradual, symmetrical, and mainly high-frequency, reflecting loss of hair cells, neurons, and strial function.
- **Noise-induced hearing loss** damages hair cell stereocilia and synapses. It typically produces a notch near 3–6 kHz at first.
- **Ototoxic drugs** include aminoglycoside antibiotics, platinum chemotherapeutics (cisplatin), and loop diuretics. Aminoglycosides and cisplatin damage hair cells.
- **Genetic causes** account for a large share of congenital loss. Variants in *GJB2* (connexin 26) are the most common cause of non-syndromic recessive deafness in many populations. Other examples are *TMC1* (hair cell transduction) and *OTOF* (otoferlin, producing auditory neuropathy with preserved OAEs).
- **Infection, trauma, autoimmune disease, and vascular events** can also damage the cochlea.

#### Tinnitus and Hyperacusis

**Tinnitus** is perception of sound without an external source. It is frequently associated with hearing loss and is thought to involve maladaptive plasticity in central auditory circuits (increased gain and synchrony after reduced peripheral input) [Inference: mechanisms are not fully resolved and likely differ between individuals]. **Hyperacusis** is reduced tolerance to ordinary sound levels.

#### Management and Technology

- **Hearing aids** amplify and process sound according to the audiogram, with compression and noise management.
- **Cochlear implants** bypass damaged hair cells by stimulating spiral ganglion neurons directly through an electrode array in the scala tympani. A speech processor splits sound into frequency channels, and the number of effective channels is limited, which is why music and noisy speech are more difficult than quiet speech.
- **Bone-anchored devices** and **middle ear implants** serve certain conductive or mixed losses, and **auditory brainstem implants** are used when the auditory nerve is not usable.
- **Gene and regenerative therapies** are in development. Early-stage clinical studies of gene therapy for *OTOF*-related deafness have reported hearing improvement, while hair cell regeneration in humans remains a research goal. Birds and fish regenerate hair cells naturally, but mammals do not.
- **Prevention** includes limiting noise exposure, hearing protection, and monitoring ototoxic medications.

### Comparative and Evolutionary Perspectives

- Mammals have three ossicles that evolved from jaw bones of reptilian ancestors, whereas birds and reptiles have a single middle ear bone (columella). Tympanic middle ears evolved independently several times in tetrapods.
- Hearing ranges differ widely: elephants and some whales use infrasound; mice and bats hear ultrasound (bats can exceed 100 kHz).
- **Echolocating bats and toothed whales** emit sound and analyze echoes with exceptional temporal and spectral resolution.
- **Insects** hear with tympanal organs or antennal receptors (for example, many moths detect bat calls, and mosquitoes use the Johnston's organ).
- **Fish** detect sound through otoliths and the lateral line, and some species have specializations (such as Weberian ossicles) that couple the swim bladder to the inner ear.

### Common Misconceptions

- **"Louder sound is always more damaging in a simple way."** Damage depends on both level and duration, and individual susceptibility varies.
- **"Hair cells in the human ear regrow."** Mammalian cochlear hair cells do not regenerate to a meaningful extent.
- **"The ear works like a microphone only."** The cochlea is an active, nonlinear amplifier that generates its own sounds (otoacoustic emissions).
- **"Hearing loss means only that sounds are too quiet."** Sensorineural loss also reduces frequency resolution and speech clarity, so amplification alone cannot fully restore understanding in noise.
- **"Sound localization uses only the difference between the ears."** Pinna spectral cues, head movements, and reverberation cues are also important.
- **"Normal audiogram means normal hearing."** Thresholds in quiet do not capture difficulty hearing in noise, which can reflect neural or central factors.

**Conclusion**

Hearing converts airborne pressure waves into patterned neural activity through a chain of specialized stages: the outer and middle ear collect sound and match impedance, the cochlea decomposes it by frequency and amplifies it actively, inner hair cells transduce vibration into synaptic release, and a series of brainstem, thalamic, and cortical stations extract timing, level, spectral, and spatial features. The resulting percepts (pitch, loudness, timbre, location, and speech) depend on this peripheral machinery and on central processing. Damage at any stage produces characteristic deficits, which guides diagnosis and the design of hearing aids and implants.

**Related Topics**

- Cochlear mechanics and the cochlear amplifier (prestin, OHC electromotility)
- Hair-cell mechanotransduction and mechanosensitive channel complexes
- Binaural hearing and the neural computation of ITD and ILD
- Auditory cortex organization and speech processing
- Music perception and pitch processing
- Noise-induced hearing loss and cochlear synaptopathy
- Genetics of hereditary hearing loss
- Cochlear implants and auditory prosthetics
- Vestibular system and shared inner ear structures
- Tinnitus mechanisms and treatment