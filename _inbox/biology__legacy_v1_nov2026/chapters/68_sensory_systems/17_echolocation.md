## Echolocation


### Overview

**Echolocation** (biological sonar, or biosonar) is an active sensory strategy. An animal emits a sound pulse and extracts information about its surroundings from the returning echoes. Because the animal supplies its own "illumination," it can sense in total darkness, in turbid water, or in cluttered habitats where vision is limited.

Echolocation evolved independently in several lineages, mainly laryngeal echolocating bats (Chiroptera), toothed whales (Odontoceti), cave swiftlets (*Aerodramus* and related genera), and the oilbird (*Steatornis caripensis*). Some fruit bats (*Rousettus*) echolocate with tongue clicks. Blind and sighted humans can learn to use self-generated clicks. Evidence for crude echolocation in some shrews and tenrecs is weaker.

Historical milestones:

- Lazzaro Spallanzani (1790s) showed that blinded bats could still avoid obstacles, while bats with plugged ears could not.
- Donald Griffin and Robert Galambos (late 1930s to early 1940s) demonstrated ultrasonic emission and echo use in bats. Griffin coined the term "echolocation" in 1944.
- Winthrop Kellogg and Kenneth Norris (1950s to 1960s) showed biosonar in dolphins.

Numerical values below are typical approximations from selected species. They vary with species, habitat, behavior, and measurement method.

**Key Points**

- Echolocation measures **range** from the pulse–echo delay, **direction** from binaural and spectral cues, **radial velocity** from Doppler shifts or delay changes, and **target features** from echo spectrum and temporal structure.
- Sound speed is about 343 m/s in air (20 °C) and about 1500 m/s in seawater, so echo delays and the physics of attenuation differ greatly between media.
- Bat calls are classified as frequency-modulated (FM), quasi-constant-frequency (QCF), or constant-frequency plus FM (CF–FM). They are produced at low or high duty cycle.
- Insectivorous bats change call rate, duration, bandwidth, and level during search, approach, and terminal "buzz" phases of prey capture.
- Toothed whales generate clicks with phonic lips in the nasal passages, focus them with the melon, and receive echoes largely through fat-filled lower-jaw tissues.
- Echolocation is an **active** sense: call emission, echo reception, neural processing, and behavior form a closed feedback loop.
- Prey have evolved counter-adaptations such as ultrasound-sensitive ears, evasive flight, sound-absorbing scales, and jamming clicks. Bats have evolved counter-counter-adaptations such as quiet or off-frequency calls.

### The Pulse–Echo Loop

```mermaid
flowchart LR
    A["Call emission: larynx, nasal passages, or mouth"] --> B["Outbound sound propagates and attenuates"]
    B --> C["Target reflects and scatters sound"]
    C --> D["Echo returns and attenuates"]
    D --> E["Reception: pinna, middle ear, cochlea"]
    E --> F["Neural analysis: delay, spectrum, Doppler, direction"]
    F --> G["Behavioral decision: steer, attack, avoid"]
    G --> H["Adjust call timing, level, bandwidth, beam direction"]
    H --> A
```

#### Information Carried by Echoes

| Target parameter | Echo cue | Typical processing mechanism |
| --- | --- | --- |
| Distance | Pulse–echo delay $\Delta t$ | Delay-tuned (combination-sensitive) neurons |
| Azimuth | Interaural level difference (ILD) and time difference (ITD) | Brainstem binaural circuits, inferior colliculus |
| Elevation | Spectral notches from pinna and tragus filtering | Monaural spectral analysis |
| Radial velocity | Doppler shift of CF echoes, or rate of change of delay for FM calls | CF/CF-type neurons, delay-rate coding |
| Size | Echo amplitude and spectral content | Intensity and spectral coding |
| Shape and texture | Spectral interference from multiple reflecting surfaces ("glints") | Spectral-pattern analysis across the call bandwidth |
| Wingbeat or flutter | Periodic amplitude and frequency modulation of the echo | Modulation-sensitive neurons |

**Multi-glint spectral interference.** A target with two reflecting surfaces separated by a depth $\Delta d$ returns two overlapping echoes separated by $\Delta\tau = 2\Delta d / c$. Their sum shows spectral notches (a comb pattern) spaced by $1/\Delta\tau$ in frequency. The spacing therefore encodes the object's depth structure.

### Physics of Biosonar

#### Sound Propagation: Air versus Water

| Property | Air (about 20 °C) | Seawater |
| --- | --- | --- |
| Sound speed $c$ | About 343 m/s ($c \approx 331.3 + 0.606\,T_C$ m/s, with $T_C$ in °C) | About 1500 m/s (varies with temperature, salinity, depth) |
| Wavelength at 50 kHz | About 6.9 mm | About 30 mm |
| Absorption at 50 kHz | On the order of 1–3 dB/m, strongly dependent on humidity and temperature | Roughly 0.01–0.02 dB/m (about 15 dB/km) |
| Reference pressure for dB SPL | 20 µPa | 1 µPa |
| Reflection from gas-filled structures | Not a major issue | Strong (for example, swim bladders and lungs) |

Sound levels in air (re 20 µPa) and water (re 1 µPa) are not directly comparable numerically, because the reference pressures and the medium impedances differ. Absorption in air rises steeply with frequency, which constrains how high and how far bats can probe. The trade-off between high frequency (fine resolution, strong echoes from small targets) and short range is central to bat sonar design.

#### Ranging

For a target at range $R$, the round-trip delay gives:

$$R = \frac{c\,\Delta t}{2}$$

The unambiguous range for a pulse interval $PI$ (time between successive calls) is $R_{max} = c\,PI/2$. To avoid overlap of the outgoing call with its echo, a call of duration $\tau$ must satisfy:

$$\tau < \frac{2R}{c}$$

At close range, bats shorten calls (and may fall into "buzz" mode) to preserve this separation.

#### The Active Sonar Equation

In decibel form, the echo level at the receiver for a pulse reflected from a target is:

$$EL = SL - 2\,TL + TS$$

Here $SL$ is the source level referenced to 1 m, $TL$ is the one-way transmission loss, and $TS$ is the target strength. For spherical spreading with absorption coefficient $\alpha$ (dB/m):

$$TL(R) = 20\log_{10}R + \alpha R$$

For a hard sphere of radius $a$ in the geometric scattering regime ($ka \gg 1$, with wavenumber $k = 2\pi/\lambda$):

$$TS \approx 20\log_{10}\left(\frac{a}{2}\right)$$

with $a$ in meters. Detection requires the echo to exceed the receiver threshold, which depends on the animal's hearing threshold and background noise. Echo level falls steeply with range (about $-40\log_{10}R$ before absorption), which is why biosonar has a limited operating range, typically a few meters to about 10 m for insect-sized targets in air.

Strong scattering generally requires wavelength comparable to or smaller than target dimensions ($ka \gtrsim 1$). This is why small insectivorous bats use high frequencies.

#### Doppler Shift

For a sound source moving at closing speed $v$ toward a stationary reflector, the echo frequency is:

$$f_{echo} = f_{emit}\,\frac{c + v}{c - v}$$

so the shift is $\Delta f = 2 f_{emit}\,v/(c - v) \approx 2 f_{emit}\,v/c$ when $v \ll c$.

#### Range Resolution and Waveform Design

The range resolution of a matched-filter receiver is set by bandwidth $B$, not call duration:

$$\Delta R \approx \frac{c}{2B}$$

Broadband FM sweeps give fine range resolution. CF components give excellent Doppler (velocity) sensitivity but poor range resolution. This is the **range–Doppler trade-off**, which different bat families resolve with different call designs. Bats, in behavioral experiments, can detect delay differences of tens of nanoseconds or less, which corresponds to micrometer-scale range differences. This is finer than simple envelope-based processing would predict, and the underlying neural computation (for example, a cross-correlation-like operation) is still debated.

Many bats emit **hyperbolic** FM sweeps (constant-period sweeps), which are relatively tolerant of Doppler shifts, so Doppler shifts do not severely degrade the matched-filter output [Inference: derived from sonar signal-processing theory; the degree to which bats exploit this is debated].

#### Duty Cycle

Duty cycle is the fraction of time a bat is emitting sound:

$$DC = \frac{\tau}{PI} \times 100\%$$

- **Low duty cycle (LDC)** bats (typically below about 20%) emit brief calls and listen in the silent gaps. They separate pulse and echo in time.
- **High duty cycle (HDC)** bats (often above about 30%, in horseshoe and some leaf-nosed bats) emit long CF calls and separate emission and echo in **frequency**, using Doppler shift and cochlear specializations.

### Bat Biosonar

#### Call Types

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="100%" role="img" aria-labelledby="spec-title">
<title id="spec-title">Schematic Spectrograms of Major Bat Call Types (svg_diagram)</title>
<text x="360" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Schematic Spectrograms of Major Bat Call Types (svg_diagram)</text>
<text transform="rotate(-90 20 150)" x="20" y="150" text-anchor="middle" font-size="12" fill="currentColor">Frequency</text>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<line x1="50" y1="60" x2="50" y2="240" /><line x1="50" y1="240" x2="230" y2="240" />
<line x1="290" y1="60" x2="290" y2="240" /><line x1="290" y1="240" x2="470" y2="240" />
<line x1="530" y1="60" x2="530" y2="240" /><line x1="530" y1="240" x2="710" y2="240" />
</g>
<path d="M62,80 C92,150 132,200 214,225" fill="none" stroke="#d62728" stroke-width="4" />
<path d="M302,108 C362,112 422,118 456,124" fill="none" stroke="#1f77b4" stroke-width="4" />
<path d="M542,150 L557,120 L650,120 C665,150 680,185 695,215" fill="none" stroke="#2ca02c" stroke-width="4" />
<text x="140" y="52" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">FM (broadband)</text>
<text x="380" y="52" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Quasi-CF (narrowband)</text>
<text x="620" y="52" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">CF-FM</text>
<text x="140" y="262" text-anchor="middle" font-size="12" fill="currentColor">Time</text>
<text x="380" y="262" text-anchor="middle" font-size="12" fill="currentColor">Time</text>
<text x="620" y="262" text-anchor="middle" font-size="12" fill="currentColor">Time</text>
<text x="140" y="284" text-anchor="middle" font-size="12" fill="currentColor">Many Myotis; clutter foragers</text>
<text x="380" y="284" text-anchor="middle" font-size="12" fill="currentColor">Open-space aerial hawkers</text>
<text x="620" y="284" text-anchor="middle" font-size="12" fill="currentColor">Horseshoe and leaf-nosed bats</text>
<text x="140" y="302" text-anchor="middle" font-size="12" fill="currentColor">Fine range resolution</text>
<text x="380" y="302" text-anchor="middle" font-size="12" fill="currentColor">Long-range detection</text>
<text x="620" y="302" text-anchor="middle" font-size="12" fill="currentColor">Doppler and flutter detection</text>
</svg>

| Call type | Structure | Duty cycle | Example taxa | Functional emphasis |
| --- | --- | --- | --- | --- |
| FM broadband | Short (about 1–5 ms), steep downward sweep spanning tens of kHz | Low | *Myotis*, *Plecotus*, many gleaning bats | High range resolution, texture and clutter discrimination |
| FM–QCF (narrowband) | Longer, shallow sweep ending near a constant frequency | Low | *Eptesicus*, Molossidae (for example, *Tadarida*), *Vespertilio* | Long-range detection in open space |
| CF–FM | Long CF component (tens of ms) flanked by short FM sweeps | High | Rhinolophidae, Hipposideridae, *Pteronotus parnellii* | Doppler shift detection, fluttering-insect detection in clutter |
| Tongue click | Brief broadband click made by the tongue | Low | *Rousettus* (Pteropodidae) | Coarse orientation in caves |
| Low-intensity ("whispering") calls | Quiet, often broadband | Low | Many gleaners (for example, *Plecotus*, *Megaderma*) | Reduced detectability by prey |

Bat call frequencies span roughly 9 kHz to over 200 kHz across species. Source levels range from a few tens of dB SPL at 10 cm for whispering species to about 110–130 dB SPL at 10 cm for loud aerial hawkers. Reported values depend on measurement methods and conditions.

#### The Prey-Capture Sequence

An insectivorous bat adjusts its signals according to the stage of pursuit:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="100%" role="img" aria-labelledby="hunt-title">
<title id="hunt-title">Insectivorous Bat Pulse Sequence During Prey Capture (svg_diagram)</title>
<text x="360" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Insectivorous Bat Pulse Sequence During Prey Capture (svg_diagram)</text>
<line x1="40" y1="230" x2="690" y2="230" stroke="currentColor" stroke-width="1.5" />
<text x="690" y="250" text-anchor="end" font-size="12" fill="currentColor">Time</text>
<line x1="262" y1="62" x2="262" y2="230" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.6" />
<text x="262" y="56" text-anchor="middle" font-size="12" fill="currentColor">Target detected</text>
<g stroke="#d62728" stroke-width="3">
<line x1="60" y1="230" x2="60" y2="120" /><line x1="116" y1="230" x2="116" y2="120" /><line x1="172" y1="230" x2="172" y2="120" /><line x1="228" y1="230" x2="228" y2="120" />
</g>
<g stroke="#ff7f0e" stroke-width="3">
<line x1="280" y1="230" x2="280" y2="130" /><line x1="322" y1="230" x2="322" y2="134" /><line x1="360" y1="230" x2="360" y2="138" /><line x1="394" y1="230" x2="394" y2="142" /><line x1="424" y1="230" x2="424" y2="146" /><line x1="450" y1="230" x2="450" y2="150" /><line x1="472" y1="230" x2="472" y2="154" />
</g>
<g stroke="#2ca02c" stroke-width="2.5">
<line x1="486" y1="230" x2="486" y2="170" /><line x1="499" y1="230" x2="499" y2="172" /><line x1="511" y1="230" x2="511" y2="174" /><line x1="522" y1="230" x2="522" y2="176" /><line x1="532" y1="230" x2="532" y2="178" /><line x1="541" y1="230" x2="541" y2="180" />
</g>
<g stroke="#1f77b4" stroke-width="2">
<line x1="548" y1="230" x2="548" y2="196" /><line x1="554" y1="230" x2="554" y2="196" /><line x1="560" y1="230" x2="560" y2="196" /><line x1="566" y1="230" x2="566" y2="196" /><line x1="572" y1="230" x2="572" y2="196" /><line x1="578" y1="230" x2="578" y2="196" /><line x1="584" y1="230" x2="584" y2="196" /><line x1="590" y1="230" x2="590" y2="196" />
</g>
<circle cx="640" cy="222" r="6" fill="currentColor" />
<text x="640" y="204" text-anchor="middle" font-size="12" fill="currentColor">Capture</text>
<g stroke="currentColor" stroke-width="1.2">
<line x1="40" y1="262" x2="258" y2="262" /><line x1="266" y1="262" x2="478" y2="262" /><line x1="482" y1="262" x2="544" y2="262" /><line x1="548" y1="262" x2="594" y2="262" />
</g>
<text x="150" y="280" text-anchor="middle" font-size="12" fill="currentColor">Search</text>
<text x="372" y="280" text-anchor="middle" font-size="12" fill="currentColor">Approach</text>
<text x="513" y="280" text-anchor="middle" font-size="12" fill="currentColor">Buzz I</text>
<text x="571" y="298" text-anchor="middle" font-size="12" fill="currentColor">Buzz II</text>
<text x="40" y="324" font-size="12" fill="currentColor">Search: about 5–20 pulses/s, longer pulses. Approach: pulse rate rises, pulses shorten.</text>
<text x="40" y="342" font-size="12" fill="currentColor">Buzz: up to about 150–200 pulses/s, pulses under 1 ms. Line height = relative call level (schematic, not to scale).</text>
</svg>

| Phase | Approximate pulse rate | Call characteristics | Function |
| --- | --- | --- | --- |
| Search | About 5–20 pulses/s (often coupled to wingbeat cycle) | Longer, often narrower bandwidth, higher level | Detect targets at long range |
| Approach | Rises to about 20–50 pulses/s | Shorter duration, increasing bandwidth, decreasing level | Classify and track the target |
| Terminal buzz | Up to about 150–200 pulses/s | Very short calls (under 1 ms), lower frequency in buzz II, reduced level | High update rate for the final intercept |

During the buzz the bat's call rate decouples from the wingbeat. Fast laryngeal "superfast" muscles (sustained contraction cycles at up to about 200 Hz, as measured in some vespertilionid bats) make these rates possible.

#### Sound Production

- Calls are produced in the **larynx** during exhalation. Contraction of the cricothyroid muscle tensions the vocal folds (often thin vocal membranes) to set frequency, and subglottal pressure sets amplitude.
- Sound is emitted through the **mouth** in most vespertilionids and **through the nostrils** in Rhinolophidae, Hipposideridae, and many phyllostomids, whose nose-leaf structures shape the emission beam.
- Beam width is roughly $\theta \approx \lambda/D$ (radians) for emitter aperture $D$. Higher frequencies and larger apertures give narrower beams, which improves directional sensitivity and reduces off-axis clutter.
- Bats can aim the sonar beam at the target (head and nose-leaf movement), and many species lock their gaze with the sonar beam during pursuit.

#### Reception and Peripheral Hearing

- **Pinna and tragus:** Pinna shape provides directional gain and elevation cues from direction-dependent spectral notches. Pinna movement is used in some species, such as horseshoe bats, to scan.
- **Middle ear muscles:** The stapedius (and tensor tympani) contract around each call to attenuate sensitivity (reducing self-stimulation, sometimes by tens of dB) and relax before echoes return. This forms a time-varying sensitivity profile.
- **Cochlea:** The cochlea is the spiral inner-ear organ in which the basilar membrane maps sound frequency to position and hair cells transduce vibrations into neural signals. Echolocating bats have enlarged basal turns and specialized structures for ultrasound. Prestin (*SLC26A5*) mediates outer hair cell electromotility, which amplifies and sharpens tuning.
- **Acoustic fovea:** In CF bats such as the greater horseshoe bat (*Rhinolophus ferrumequinum*, resting frequency about 83 kHz), a disproportionately large portion of the basilar membrane and auditory nerve responds to a narrow band around the CF echo frequency. Neurons there are very sharply tuned (Q$_{10\text{dB}}$ values of several hundred in some CF bats).
- **Auditory thresholds:** Best thresholds in bats are around 0 to 20 dB SPL, depending on species and frequency.

#### Neural Processing

```mermaid
flowchart TD
    Co["Cochlea: hair cells and spiral ganglion"] --> CN["Cochlear nucleus"]
    CN --> SO["Superior olivary complex: ILD and ITD"]
    CN --> LL["Nuclei of the lateral lemniscus: precise temporal coding"]
    SO --> IC["Inferior colliculus: delay tuning, FM direction, duration tuning"]
    LL --> IC
    IC --> MGB["Medial geniculate body: combination-sensitive neurons"]
    MGB --> AC["Auditory cortex: delay, velocity, and Doppler-shifted CF areas"]
    IC --> SC["Superior colliculus: sensorimotor map, head and pinna orientation"]
    AC --> PAG["Midbrain periaqueductal gray and reticular formation"]
    SC --> PAG
    PAG --> NA["Nucleus ambiguus: laryngeal motor neurons"]
    NA --> Call["Call emission"]
    Call -.-> Co
```

| Level | Specialization |
| --- | --- |
| Cochlea and auditory nerve | Ultrasonic tuning; acoustic fovea and very high Q in CF bats |
| Cochlear nucleus and nuclei of the lateral lemniscus | Precise, often onset-locked temporal responses; preserves timing of calls and echoes |
| Superior olivary complex | Binaural comparison for ILD and ITD (maximum ITD for a 1.5 cm ear separation is only about 44 µs) |
| Inferior colliculus | Delay-tuned neurons, FM sweep direction and rate selectivity, duration tuning |
| Medial geniculate and auditory cortex | Combination-sensitive neurons responding to the call's fundamental plus a later echo harmonic. In the mustached bat (*Pteronotus parnellii*): FM–FM area (target range), CF/CF area (relative velocity), and DSCF area (Doppler-shifted CF; fine frequency analysis near the reference frequency) |
| Superior colliculus | Auditory spatial and sensorimotor representation guiding head, pinna, and beam aiming |
| Midbrain periaqueductal gray, reticular formation, nucleus ambiguus | Vocal motor control; coupling of call emission with respiration and flight |

**Delay tuning.** A neuron is delay-tuned when it responds strongly only for a particular pulse–echo interval. A simplified model is coincidence detection between a delayed, call-evoked excitatory input and a fast, echo-evoked input, with inhibition sharpening tuning [Inference: mechanisms vary by species and brain region; this is a simplified summary].

#### Adaptive Behaviors

- **Intensity compensation:** Many bats reduce call level as they approach a target, by roughly 6 dB per halving of distance in several reports (some report steeper). Because echo level at constant source level scales as $-40\log_{10}R$, a source-level change of $20\log_{10}R$ offsets half of this dependence, partly stabilizing echo level at the ear.
- **Doppler shift compensation (DSC):** CF–FM bats lower their emitted CF frequency when flying forward so that the returning echo falls at a fixed reference frequency within the acoustic fovea.
- **Flutter detection:** A flying insect's wingbeats create periodic amplitude and frequency modulations ("acoustic glints") in CF echoes, a distinct signature even against cluttered backgrounds.
- **Jamming avoidance:** When flying near conspecifics, bats shift call frequencies or adjust timing by a few kHz in some species to reduce interference.
- **Gaze and beam control:** Head and pinna movement steer the sonar beam and receive pattern.
- **Passive listening:** Some bats (for example, the frog-eating *Trachops cirrhosus*, and gleaners such as *Plecotus*) find prey primarily from prey-generated sounds and use echolocation mainly for navigation and fine localization.

#### Foraging Guilds and Habitat

| Habitat or strategy | Typical echolocation design |
| --- | --- |
| Open-space aerial hawking | Low-frequency, long, narrowband (QCF) calls; long detection range, loud |
| Edge and semi-clutter | Intermediate bandwidth and duration; flexible call design |
| Clutter or gleaning | Broadband, short, high-frequency, often low-intensity calls; some rely on prey-generated sounds |
| Trawling over water | Short broadband FM; smooth water surfaces act as acoustic mirrors, and prey break the surface |
| Nectar feeding | Broadband FM; some plants have evolved echo-reflecting structures (for example, the dish-shaped leaf of *Marcgravia evenia*) |
| Fluttering-insect specialists in dense clutter | High-duty-cycle CF–FM calls |

### Toothed Whale Biosonar

#### Anatomy and Sound Production

```mermaid
flowchart LR
    Air["Pressurized air in the nasal passages"] --> PL["Phonic lips vibrate: click generated"]
    PL --> Me["Melon: lipid-rich acoustic lens focuses the beam"]
    Me --> Tg["Target in water"]
    Tg --> Ec["Echo returns"]
    Ec --> LJ["Lower jaw fat bodies and surrounding tissue conduct sound"]
    LJ --> Ear["Middle and inner ear (tympano-periotic complex)"]
    Ear --> Br["Auditory nerve, brainstem, and cortex"]
```

- Odontocetes do **not** use the larynx for biosonar. Clicks are produced by pneumatically driven **phonic lips** (also called dorsal bursae or "monkey lips" complex) in the nasal passages.
- The **melon**, a lipid-rich structure in the forehead with a graded sound-velocity profile, acts as an acoustic lens that directs sound into a narrow forward beam. A bottlenose dolphin's beam is roughly 10° wide (−3 dB) in both planes.
- Echoes are conducted to the ear largely through **fat-filled bodies in the lower jaw** (the "jaw hearing" hypothesis proposed by Norris), and additional reception pathways have been proposed. The inner ears are acoustically isolated from the skull by air-filled sinuses.
- Mysticetes (baleen whales) do not echolocate.

#### Click Characteristics

| Species group | Click type | Approximate peak frequency | Notes |
| --- | --- | --- | --- |
| Bottlenose dolphin (*Tursiops truncatus*) | Broadband | About 40–130 kHz (higher in open water) | Duration about 40–70 µs; source levels up to about 220–230 dB re 1 µPa peak-to-peak at 1 m |
| Sperm whale (*Physeter macrocephalus*) | Broadband multipulse | Energy mainly about 2–20 kHz | Extremely high source levels (above 230 dB re 1 µPa in some measurements) |
| Harbor porpoise (*Phocoena phocoena*) and other narrow-band high-frequency (NBHF) species | Narrowband | About 130 kHz | Longer, narrow-band clicks (about 100–150 µs); also in Kogiidae and some *Cephalorhynchus* and *Lagenorhynchus* species |
| Beaked whales (Ziphiidae) | FM upswept clicks | Tens of kHz | Used in deep foraging dives |

The NBHF clicks of several unrelated small toothed whales are thought to be a convergent adaptation that reduces detectability by killer whales, which hear poorly at very high frequencies [Inference: this hypothesis is plausible but remains under investigation].

#### Hearing

Bottlenose dolphins hear from below 1 kHz to around 150 kHz, with best sensitivity around 40–100 kHz. Auditory brainstem responses (ABR) are widely used to measure hearing in dolphins and porpoises.

#### Click Timing and Gain Control

- **Inter-click interval (ICI):** Dolphins generally emit the next click only after the echo from the previous one has returned, so ICI is approximately the two-way travel time plus a lag of roughly 20 ms (an empirical estimate that varies between studies):

$$ICI \approx \frac{2R}{c} + t_{lag}$$

- **Source-level adjustment:** Click level in dolphins tends to decrease with decreasing target range, broadly like the compensation described in bats.
- **Hearing gain control:** Auditory sensitivity can shift before and after each click, partially compensating for the large variation in echo level with range.
- **Performance:** Trained bottlenose dolphins can detect a 7.6 cm sphere at distances on the order of 100 m in quiet conditions, and can discriminate targets that differ in material, thickness, or shape. Range resolution at centimeter scale is consistent with a bandwidth of tens of kHz.
- **Group-level behavior:** Dolphins and porpoises also use clicks in "buzzes" at close range, analogous to the bat terminal buzz.

### Other Echolocators

| Group | Signal | Notes |
| --- | --- | --- |
| Oilbird (*Steatornis caripensis*) | Audible clicks (about 1–15 kHz, centroid near 2 kHz) | Produced in the syrinx; coarse obstacle avoidance in dark caves; large eyes also support vision |
| Cave swiftlets (*Aerodramus* and relatives) | Audible clicks, often double clicks (about 1–15 kHz) | Allow flight in cave darkness; limited resolution of small objects |
| Egyptian fruit bat (*Rousettus aegyptiacus*) | Tongue clicks, mainly lower-frequency, broadband | Evolved separately from laryngeal echolocation |
| Shrews and tenrecs | Ultrasonic twittering or tongue clicks | Reported to provide coarse spatial orientation; evidence is less extensive than for bats and whales [Unverified for many species] |
| Humans | Mouth (palatal) clicks, finger snaps, cane taps | Click energy typically concentrated at a few kHz; detection of objects, size, distance, and some material and shape properties; resolution is coarse compared with bats and dolphins because wavelengths are long |

**Human echolocation.** Blind expert echolocators can localize objects, perceive size and shape, and even judge material. Functional MRI studies show that in blind expert echolocators, echo processing activates regions of the calcarine cortex (primary visual cortex) in addition to auditory areas, illustrating cross-modal plasticity. Sighted people can also improve with training, though typically more modestly.

### Evolution and Genetics

- **Bats:** Bats are divided into two main clades, Yinpterochiroptera (Pteropodidae plus Rhinolophoidea) and Yangochiroptera. Two main hypotheses exist: laryngeal echolocation evolved once in bat ancestors and was lost or modified in most Pteropodidae, or it arose more than once. The question remains debated.
- **Fossil record:** *Onychonycteris finneyi* (about 52 million years old) was a bat capable of powered flight with a small cochlea, which has been interpreted as evidence that flight evolved before sophisticated laryngeal echolocation [Inference]. Slightly younger fossils such as *Icaronycteris* show enlarged cochleae.
- **Toothed whales:** Odontocete echolocation arose by the Oligocene (about 30 million years ago). Fossil toothed whales such as *Cotylocara macei* show facial bone and nasal sac structures indicating echolocation capability. The NBHF click type evolved convergently multiple times.
- **Genetics:** Convergent amino acid changes in the hearing gene prestin (*SLC26A5*) and other hearing-related genes (for example, *CDH23*, *TMC1*) have been reported in echolocating bats and dolphins. The extent of genome-wide convergence is contested [Inference: some large-scale convergence claims were later challenged].

### Predator–Prey Coevolution

| Prey adaptation | Mechanism |
| --- | --- |
| Ultrasound-sensitive ears | Tympanal organs (for example, in moths, lacewings, and mantises) detect bat calls. Moths have a sensitive acoustic cell (A1) and a less sensitive cell (A2) |
| Evasive flight | Steering away from distant bats; erratic loops, dives, or flight cessation when a bat is close |
| Acoustic countermeasures | Tiger moths (Arctiinae) produce ultrasonic clicks that function as warning signals, startle, or sonar jamming depending on context |
| Sound-absorbing surfaces | Moth wing scales and thoracic fur reduce echo strength (a partial, passive defense) |
| Camouflage in time | Reduced activity or calling when bats are near (for example, some katydids) |

**Bat counter-adaptations:**

- **Stealth echolocation:** Some bats (for example, the barbastelle, *Barbastella barbastellus*) emit calls about 10 to 100 times quieter than other aerial hawkers, reducing detection by moths.
- **Allotonic frequencies:** Calls tuned outside the hearing range of common prey.
- **Passive listening** to prey-generated sounds.

### Ecological and Human Impacts

- **Acoustic monitoring:** Bat detectors (heterodyne, frequency division, time expansion, full-spectrum) identify species from call structure and quantify activity.
- **Noise:** Anthropogenic noise can mask the faint echoes or prey sounds used by gleaning bats and can disturb toothed whales. Intense military sonar has been linked to strandings of beaked whales.
- **Infrastructure:** Wind turbines and roads cause bat mortality.
- **Biomimetics:** Bio-inspired sonar, robot navigation, and assistive devices for blind people use principles from biosonar.

### Experimental Methods

| Method | Application |
| --- | --- |
| Ultrasonic microphone arrays | Localize calling bats and measure beam patterns |
| High-speed and thermal video | Flight kinematics and head-aim during pursuit |
| Hydrophone arrays and animal-borne acoustic tags | Click and echo recording in wild dolphins and whales |
| Phantom-target and electronic echo playback | Test perception of delay, spectrum, and jitter |
| Auditory brainstem response (ABR) | Hearing thresholds in bats and cetaceans |
| Single-neuron recording and cortical mapping | Delay tuning, Doppler processing, combination sensitivity |
| Behavioral discrimination tasks | Range, size, shape, and material acuity |
| Binaural microphones, fMRI, MEG | Human echolocation acoustics and neural correlates |
| Computational and sonar-array modelling | Test hypotheses about signal processing and beam shaping |

### Worked Examples

**Example 1: Echo delay and the overlap limit**

For a target at $R = 3$ m in air ($c = 343$ m/s):

$$\Delta t = \frac{2R}{c} = \frac{6}{343} \approx 17.5\ \text{ms}$$

For a dolphin target at $R = 75$ m in water ($c = 1500$ m/s):

$$\Delta t = \frac{150}{1500} = 100\ \text{ms}$$

To avoid pulse–echo overlap, call duration must be below $2R/c$. A 5 ms call overlaps with echoes from targets closer than $R = c\tau/2 = 343 \times 0.005 / 2 \approx 0.86$ m. A 0.5 ms buzz call permits unambiguous echoes down to about 0.086 m.

**Example 2: Wavelength and target size**

At $f = 50$ kHz in air, $\lambda = c/f = 343/50000 \approx 6.86$ mm and $k = 2\pi/\lambda \approx 916\ \text{m}^{-1}$. For an insect-sized sphere of radius $a = 5$ mm, $ka \approx 4.6$ (geometric scattering regime, strong echo). For $a = 1$ mm, $ka \approx 0.92$ (borderline). At 100 kHz, $ka$ for $a = 1$ mm is about 1.8. Higher frequency strengthens echoes from small prey, at the cost of higher absorption.

**Example 3: Doppler shift and compensation**

A horseshoe bat with resting CF of 83 kHz flies toward a wall at $v = 5$ m/s:

$$f_{echo} = 83000 \times \frac{343 + 5}{343 - 5} \approx 83000 \times 1.0296 \approx 85{,}456\ \text{Hz}$$

The shift is about 2.46 kHz (the approximation $2fv/c$ gives about 2.42 kHz). To keep the echo at the 83 kHz reference frequency, the bat must emit at:

$$f_{emit} = 83000 \times \frac{338}{348} \approx 80{,}615\ \text{Hz}$$

These are illustrative values. Real reference frequencies are species- and individual-specific.

**Example 4: Range resolution from bandwidth**

For an FM sweep with $B = 50$ kHz in air:

$$\Delta R \approx \frac{343}{2 \times 50000} \approx 3.4\ \text{mm}$$

For $B = 5$ kHz, $\Delta R \approx 34$ mm. For a dolphin click with $B = 40$ kHz in water, $\Delta R \approx 1500/(2 \times 40000) \approx 1.9$ cm.

A delay-jitter threshold of 10 ns corresponds to a range difference of $c\,\Delta t/2 = 343 \times 10^{-8}/2 \approx 1.7\ \mu$m.

**Example 5: Two-glint echo spectrum**

Two reflecting surfaces 1 cm apart return echoes separated by:

$$\Delta\tau = \frac{2 \times 0.01}{343} \approx 58.3\ \mu\text{s}$$

Spectral notches are spaced about $1/\Delta\tau \approx 17.2$ kHz apart. A bat or dolphin that resolves this notch spacing across its call bandwidth can infer the object's depth structure.

**Example 6: Maximum interaural time difference**

For an ear separation $d = 1.5$ cm:

$$ITD_{max} \approx \frac{d}{c} = \frac{0.015}{343} \approx 44\ \mu\text{s}$$

This tiny value shows why ILD and spectral cues carry much of the localization load for small animals at ultrasonic frequencies.

**Example 7: Echo level versus range (sonar equation)**

Assume a bat call with $SL = 90$ dB re 20 µPa at 1 m (equivalent to 110 dB SPL at 10 cm), absorption $\alpha = 1.5$ dB/m at 50 kHz, and a sphere of radius 5 mm ($TS \approx -52$ dB). The code below computes echo level at several ranges, with no noise or directivity included.

```python
import math

SL = 90.0      # source level, dB re 20 uPa at 1 m
alpha = 1.5    # absorption, dB/m (assumed, about 50 kHz)
a = 0.005      # target radius, m
TS = 20 * math.log10(a / 2)

print(f"TS = {TS:.1f} dB")
for R in (1, 2, 3, 5, 7, 10):
    TL = 20 * math.log10(R) + alpha * R
    EL = SL - 2 * TL + TS
    print(f"{R:>3} m  TL={TL:5.1f} dB  EL={EL:6.1f} dB")
```

**Output**



```
TS = -52.0 dB
  1 m  TL=  1.5 dB  EL=  35.0 dB
  2 m  TL=  9.0 dB  EL=  19.9 dB
  3 m  TL= 14.0 dB  EL=   9.9 dB
  5 m  TL= 21.5 dB  EL=  -5.0 dB
  7 m  TL= 27.4 dB  EL= -16.8 dB
 10 m  TL= 35.0 dB  EL= -32.0 dB
```

Echo level falls by about 55 dB per 10-fold range change in this model, and drops below typical bat hearing thresholds (roughly 0 to 20 dB SPL) at around 3 to 5 m. This is consistent with reported insect detection distances of a few meters. Beam directivity, receiver gain, and noise would shift these numbers, and the assumed absorption depends on temperature and humidity.

**Example 8: Intensity compensation during approach**

A bat approaches prey from 2 m to 0.5 m, two halvings of distance. With a 6 dB-per-halving reduction, the call level falls by about $20\log_{10}(0.5/2) \approx -12$ dB. Without compensation, echo level would rise by $40\log_{10}(2/0.5) \approx 24$ dB (ignoring absorption). With compensation it rises by about 12 dB, which keeps echoes within a more manageable dynamic range.

**Example 9: Dolphin click interval**

For a target at $R = 50$ m, $2R/c = 100/1500 \approx 66.7$ ms. Using an empirical lag of about 20 ms, $ICI \approx 87$ ms, or about 11 clicks per second. Estimates of the lag vary between studies and individuals.

**Conclusion**

Echolocation is a closed-loop active sense that converts self-generated sound into spatial information. Its performance is governed by physics: wavelength, absorption, spreading, and the trade-off between range and Doppler resolution. Bats and toothed whales illustrate how different lineages converge on broadly similar solutions while using different sound-production, reception, and neural mechanisms. These include broadband FM sweeps for precision, CF components for velocity, adaptive control of call timing and level, and neural circuits that compute delay, direction, and Doppler shift. Understanding the system also explains ecological interactions such as predator–prey arms races and the effects of noise on echolocating animals.

**Related Topics**

- Auditory pathway and cochlear mechanics
- Sound localization and binaural hearing
- Weakly electric fish and other active electrosensory systems
- Insect hearing and tympanal organs
- Marine mammal bioacoustics and noise impacts
- Bat flight biomechanics and sensorimotor integration
- Cross-modal plasticity and human sensory substitution
- Signal processing: matched filtering, ambiguity functions, and sonar design
- Phylogeny and genomics of sensory convergence