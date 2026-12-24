## Thermoreception


Thermoreception is the detection of temperature and temperature change by specialized sensory neurons and tissues. In mammals, thermosensory afferents in skin and mucosa report environmental warmth and cold, while internal sensors in the hypothalamus, spinal cord, viscera, and deep tissues report core temperature. Together these signals support perception (warm, cool, hot, cold), thermal pain (nociception), behavioral thermoregulation (seeking shade or shelter), and autonomic thermoregulation (sweating, vasomotor changes, shivering, brown fat thermogenesis). Many molecular details derive from rodents, so human details can differ.

### Overview and Biological Roles

| Function | Mechanism | Example |
| --- | --- | --- |
| Environmental temperature perception | Cutaneous warm and cold afferents | Feeling a cool breeze or a warm cup |
| Protection from tissue damage | Thermal nociceptors respond to noxious heat and cold | Withdrawal from a hot surface |
| Autonomic thermoregulation | Skin and core signals converge on hypothalamic integration | Sweating, vasodilation, shivering |
| Behavioral thermoregulation | Conscious or reflex choice of preferred temperature | Moving to a warmer room |
| Object identification | Thermal conductivity cues during touch | Metal feels colder than wood at the same temperature |
| Parasite and prey detection | Specialized infrared organs in some animals | Pit vipers detecting warm prey |
| Developmental and metabolic regulation | Temperature affects physiology, growth, and rhythms | Circadian entrainment by temperature cycles (*Drosophila*, mammals) |

### Physical Basis of Temperature Sensing

#### Heat Transfer at the Skin

The skin does not measure temperature of an object directly. Thermoreceptors sense the temperature of the skin tissue near them, which depends on heat flow between skin and the contacting object or air.

$$q = -k\,\frac{dT}{dx}$$

where $q$ is heat flux, $k$ is thermal conductivity, and $dT/dx$ is the temperature gradient (Fourier's law). Heat exchange modes include conduction, convection, radiation, and evaporation.

**Example**

Two objects at the same initial temperature of 20 °C feel different when touched because of thermal effusivity:

$$e = \sqrt{k\rho c}$$

where $\rho$ is density and $c$ is specific heat. A higher effusivity draws heat from the finger faster and produces a colder sensation. Approximate values:

| Material | Approximate effusivity (W·s^0.5/(m²·K)) |
| --- | --- |
| Wood (oak) | about 400 to 600 |
| Water | about 1,600 |
| Stainless steel | about 7,000 to 8,000 |
| Copper | about 35,000 to 37,000 |

**Output**

Copper at 20 °C feels much colder than wood at 20 °C because its much larger effusivity extracts heat from the skin much faster, lowering the skin surface temperature more. Values vary with material composition and source.

#### Skin Temperature

- Normal resting core temperature is roughly 36.5 to 37.5 °C and varies with circadian rhythm, sex, age, measurement site, and activity.
- Skin temperature is lower and more variable. Comfortable ambient conditions typically keep mean skin temperature around 33 to 34 °C for a lightly clothed, resting person [approximate].
- Thermoneutral zone: the ambient temperature range in which metabolic rate stays minimal because heat balance is maintained by vasomotor adjustments alone. For a nude resting human this is around 28 to 30 °C in air [approximate].

#### Static and Dynamic Sensitivity

Thermoreceptors encode both absolute temperature and rate of change:

- **Static response:** Sustained firing proportional to steady temperature within a range.
- **Dynamic response:** Transient overshoot when temperature changes quickly.
- **Adaptation:** Perceived thermal sensation fades during constant temperature in the comfortable range, which allows the nervous system to emphasize changes.

### Thermoreceptor Classes

#### Functional Classification

| Class | Typical stimulus range | Fiber type | Role |
| --- | --- | --- | --- |
| Cold receptors (innocuous) | About 30 to 15 °C (activated by cooling below skin temperature) | Mainly thin myelinated Aδ and unmyelinated C fibers | Cool and cold sensation |
| Warm receptors | About 30 to 45 °C (activated by warming above skin temperature) | Unmyelinated C fibers | Warm sensation |
| Heat nociceptors | Above about 43 to 45 °C (noxious heat) | Aδ and C fibers | Burning pain, withdrawal |
| Cold nociceptors | Below about 15 °C and especially near 0 °C (noxious cold) | Aδ and C fibers | Aching or burning cold pain |
| Polymodal nociceptors | Thermal, mechanical, and chemical stimuli | C fibers (and some Aδ) | Pain and inflammation signaling |

Ranges are approximate and vary by species, body site, and adaptation state.

- Warm fibers outnumber cold fibers in rodent recordings, but psychophysical studies show that humans have a higher density of cold spots than warm spots, so perceived spot density and fiber counts do not map simply onto each other [reported; details vary by method].
- Cold fibers commonly show a bimodal response: they fire in the innocuous cool range and may fire again at very high temperatures. This provides one explanation for the paradoxical cold phenomenon, in which a very hot stimulus briefly feels cold.

#### Anatomy of Primary Afferents

- Cell bodies of body thermoreceptors lie in dorsal root ganglia (DRG). Face and mouth afferents have cell bodies in the trigeminal ganglion.
- Free nerve endings in the epidermis and dermis are the main structural correlates. Specialized end organs are not required for thermal detection, and the older view of Krause end bulbs as cold receptors and Ruffini endings as warm receptors has not held up experimentally.
- Warm and cold afferents project to the superficial dorsal horn (lamina I). Some thermal information also reaches deeper laminae.
- Thermoreceptor endings are distributed in discrete "spots" on skin. Psychophysically mapped cold spots are more numerous than warm spots in human skin [reported], and spot density varies strongly with body region.

### Molecular Basis: Thermosensitive Ion Channels

Temperature sensitivity arises in large part from temperature-gated ion channels, mostly members of the transient receptor potential (TRP) family. These channels show large temperature sensitivity of gating, often described by $Q_{10}$:

$$Q_{10} = \left(\frac{R_2}{R_1}\right)^{\frac{10}{T_2 - T_1}}$$

where $R_1$ and $R_2$ are rates (or currents) measured at temperatures $T_1$ and $T_2$. Typical biochemical processes have $Q_{10}$ of about 2 to 3. Thermo-TRP channels can exceed 20 to 40 or more over their activating range, which gives them high temperature sensitivity [reported values vary by channel and study].

**Example**

A thermo-TRP channel current increases from 20 pA at 35 °C to 400 pA at 45 °C. Compute $Q_{10}$.

$$Q_{10} = \left(\frac{400}{20}\right)^{\frac{10}{45 - 35}} = 20^{1} = 20$$

**Output**

$Q_{10} = 20$, consistent with a steep thermal dependence compared with a typical enzymatic $Q_{10}$ of about 2 to 3.

#### Thermo-TRP Channels

| Channel | Approximate activation | Other activators | Expression and role |
| --- | --- | --- | --- |
| TRPV1 | Heat above about 43 °C | Capsaicin, protons (acid), endovanilloids, some toxins (for example, double-knot toxin, DkTx) | Nociceptors; noxious heat and inflammatory pain; also involved in body temperature regulation (antagonists cause hyperthermia in clinical studies) |
| TRPV2 | Heat above about 52 °C (reported in heterologous systems) | Mechanical stress, cannabidiol | Aδ nociceptors and other cells; role in noxious heat in vivo is uncertain [Debated] |
| TRPV3 | Warm, about 33 to 39 °C | Camphor, carvacrol, thymol | Keratinocytes and sensory neurons; skin barrier and warm sensation |
| TRPV4 | Warm, about 27 to 35 °C | Osmotic and mechanical stimuli, 4α-PDD | Keratinocytes, endothelium, and sensory neurons; multiple roles beyond temperature |
| TRPM2 | Warm, about 35 °C and above | ADP-ribose, oxidative stress | Preoptic area warm-sensitive neurons; warm detection in mice reported |
| TRPM3 | Heat, with threshold in noxious range | Pregnenolone sulfate, nifedipine | Nociceptors; noxious heat contributes alongside TRPV1 and TRPA1 |
| TRPM4 / TRPM5 | Temperature-modulated, strongly heat-sensitive in some conditions | Ca²⁺ (monovalent cation channels) | Taste cells (TRPM5); other tissues; temperature effects on taste transduction |
| TRPM8 | Cool to cold, below about 25 to 28 °C | Menthol, icilin, eucalyptol | Primary cold sensor for innocuous cooling in mice |
| TRPA1 | Cold-sensitive in some species and conditions; reported heat sensitivity in some orthologs | Allyl isothiocyanate (mustard oil, wasabi), cinnamaldehyde, reactive electrophiles | Nociceptors; chemical irritation; its role as a mammalian cold sensor is debated [Debated] |
| TRPC5 | Mild cooling in some preparations | Lanthanides | Reported contribution to cold sensing in some neurons [Limited evidence] |

#### Non-TRP Contributors

- **K2P channels (TREK-1, TREK-2, TRAAK):** Temperature-sensitive background potassium channels. Warming increases their current and hyperpolarizes cells, so cooling reduces K⁺ conductance and depolarizes cold-sensing neurons. This provides a "closing of a brake" mechanism for cold detection.
- **Voltage-gated sodium channels:** NaV1.8 is relatively resistant to cold inactivation and supports firing in nociceptors at low temperature. NaV1.9 and NaV1.7 also influence cold pain and excitability.
- **Voltage-gated potassium channels:** Kv1 family channels shape cold neuron excitability and set thresholds [reported in rodents].
- **Piezo2 and other mechanosensitive channels:** Mechanosensitive channels have been implicated in some thermal sensitivities of skin and in cold-related touch effects [Limited evidence].
- **Anoctamin 1 (ANO1/TMEM16A):** A Ca²⁺-activated Cl⁻ channel activated by heat above about 44 °C in heterologous systems and expressed in small DRG neurons [reported; physiological role in vivo is still being clarified].
- **GluK2 (kainate receptor subunit):** A reported warm-sensing component in mice, studied as a TRP-independent mechanism [Limited evidence].
- **Bacterial and invertebrate sensors:** See the comparative section below.

#### Mechanisms of Thermal Gating

- Thermal gating is often described by a large enthalpy and entropy change between closed and open states, which gives the steep temperature dependence:

$$\frac{P_{open}}{1 - P_{open}} = \exp\!\left(-\frac{\Delta H - T\Delta S}{RT}\right)$$

where $\Delta H$ and $\Delta S$ are the enthalpy and entropy changes for opening, $R$ is the gas constant, and $T$ is absolute temperature. A large $|\Delta H|$ gives a steep curve.

- Heat capacity change models propose that a difference in heat capacity ($\Delta C_p$) between states produces thermal sensitivity with a temperature window.
- Structural studies (cryo-EM of TRPV1, TRPM8, and TRPV3, among others) suggest that thermal activation involves regions such as the pore domain, outer pore loop, and N-terminal ankyrin repeat region, with proposed conformational changes at the pore turret. The detailed structural mechanism of heat sensing remains under investigation [Debated].
- Polymodal gating: temperature interacts with ligands, voltage, and lipids. Capsaicin lowers the heat threshold of TRPV1. Menthol shifts TRPM8 gating toward warmer temperatures. Inflammation sensitizes channels through PIP₂ breakdown, protein kinase A and C phosphorylation, and mediators such as bradykinin, prostaglandin E₂, and nerve growth factor, which lower heat thresholds so that normal body temperature can become painful in inflamed tissue.

**Example**

TRPV1 activation by capsaicin lowers the heat threshold to near body temperature in sensitized states. A simple sigmoidal model of open probability versus temperature is:

$$P_{open}(T) = \frac{1}{1 + \exp\!\left(-\frac{T - T_{50}}{s}\right)}$$

where $T_{50}$ is the half-activation temperature and $s$ controls steepness.

```python
import numpy as np

def p_open(T, T50, s=1.5):
    """Sigmoidal open probability versus temperature (illustrative)."""
    return 1.0 / (1.0 + np.exp(-(np.asarray(T, dtype=float) - T50) / s))

temps = [35, 40, 43, 46, 50]
print("T(C)  control(T50=46)  sensitized(T50=40)")
for t in temps:
    print(f"{t:>4}  {p_open(t, 46.0):>14.3f}  {p_open(t, 40.0):>18.3f}")
```

**Output**

```plaintext
T(C)  control(T50=46)  sensitized(T50=40)
  35           0.036               0.034
  40           0.066               0.500
  43           0.269               0.881
  46           0.500               0.986
  50           0.935               0.999
```

The parameters are illustrative. The sensitized curve shifts leftward, so a stimulus of 40 °C that would barely activate control neurons activates half of the sensitized population. This models heat hyperalgesia.

### Transduction and Neuronal Coding

#### From Channel to Spike

```mermaid
flowchart TD
    A["Temperature change at nerve ending"] --> B["Thermo-TRP channel gating (TRPM8, TRPV1, TRPV3, TRPA1)"]
    A --> C["Modulation of K2P channels and voltage-gated channels"]
    B --> D["Cation influx (Na+, Ca2+): receptor potential"]
    C --> D
    D --> E["Threshold reached: action potentials in Adelta or C fibers"]
    E --> F["Spike train to dorsal horn lamina I"]
    F --> G["Second-order neurons cross midline"]
    G --> H["Spinothalamic and spinoparabrachial pathways"]
```

#### Coding Strategies

- **Labeled lines for temperature qualities:** Distinct populations are tuned to cooling, warming, and noxious ranges. Experiments in mice that remove TRPM8-expressing neurons impair cool and cold detection, and silencing TRPV1-lineage neurons strongly reduces heat sensation and pain.
- **Population and intensity coding:** The overall level of activity across warm and cold fibers represents absolute temperature and magnitude.
- **Coding of change:** The transient overshoot at temperature step changes carries signals about rate of change. In humans, detection thresholds for warming and cooling steps from a neutral skin temperature are very small, on the order of 0.1 to 1 °C depending on site, adaptation temperature, and ramp rate [approximate].
- **Combinatorial coding:** Hot and cold sensations may arise from different combinations of afferent classes rather than a single line [Debated].

#### Adaptation

- Rapid initial adaptation reduces firing of cold and warm fibers over seconds to minutes at a stable temperature.
- Perceptual adaptation extends to the comfortable thermal zone near neutral skin temperature, which produces a state where steady skin temperatures are barely felt.
- Receptor-level adaptation partly involves Ca²⁺-dependent feedback and desensitization of TRP channels.

#### Psychophysical Laws

Perceived thermal intensity above a neutral zone follows a power function:

$$\psi = k\,(T - T_0)^{n}$$

where $T_0$ is a reference (neutral) temperature and $n$ is the exponent. Exponents for warmth are often reported around 1.0 to 1.6 and for cold roughly 1.0 to 1.5, with large variation across studies and sites [approximate].

### Spatial Summation and Thermal Perception

- **Spatial summation:** Perceived warmth or cold intensifies with the area of stimulation, partly because more receptors are recruited. Thermal pain thresholds also decrease with increasing area.
- **Thermal sensation scale:** Cold, cool, neutral, warm, and hot represent perceptual categories, with a "pain" extension at extremes.
- **Thermal grill illusion:** Interlaced warm (about 40 °C) and cool (about 20 °C) bars produce a perception of burning or painful heat, even though each bar is innocuous. Explanations include disinhibition of nociceptive pathways, but the mechanism is not settled [Debated].
- **Paradoxical cold:** Cold sensation from a strongly heated stimulus (above about 45 °C) in some conditions, linked to cold fiber activation at high temperatures.
- **Synthetic heat:** Touching a grid with alternating warm and cool bars can produce a burning feeling as described above.
- **Sensory localization:** Thermal sensations are less precisely localized than touch because of low spatial acuity and the diffuse nature of C fiber input.
- **Weber behavior:** Warm discrimination thresholds near neutral skin temperature are smaller than those at more extreme temperatures [approximate].
- **Temperature interaction with touch:** Cold can impair tactile acuity, while pleasant warmth can influence hedonic responses to touch (see affective dimension below).

### Central Pathways

```mermaid
flowchart TD
    SKIN["Skin thermoreceptors and nociceptors"] --> DRG["Dorsal root ganglion (or trigeminal ganglion)"]
    DRG --> DH["Dorsal horn lamina I (and lamina V)"]
    DH --> ST["Spinothalamic tract (crosses at spinal level)"]
    DH --> SPB["Spinoparabrachial pathway"]
    ST --> VPL["Thalamus: VMpo and VPL"]
    VPL --> INS["Posterior and mid insula"]
    VPL --> S1["Primary somatosensory cortex (S1, S2)"]
    SPB --> LPB["Lateral parabrachial nucleus"]
    LPB --> POA["Median preoptic nucleus and preoptic area"]
    POA --> EFF["Autonomic effectors: skin vessels, sweat glands, brown fat, shivering"]
    INS --> ACC["Anterior cingulate and anterior insula"]
    ACC --> BEH["Affective and behavioral thermoregulation"]
```

- **Spinal cord:** Primary afferents terminate in lamina I of the dorsal horn. Lamina I thermoreceptive-specific neurons and nociceptive-specific neurons are projection neurons. Second-order axons cross in the anterior white commissure and ascend in the contralateral anterolateral system (spinothalamic tract). Face information travels via the trigeminal system to the trigeminal nucleus caudalis and then to the thalamus.
- **Thalamus:** In primates, a distinct pathway through the ventromedial posterior nucleus (VMpo), now often discussed alongside the posterior part of the ventral medial nucleus (VMb), is thought to carry thermal and pain information to the insula. The VMpo as a distinct nucleus is debated in the literature [Debated]. Thalamic VPL projects to somatosensory cortex.
- **Cortex:** Thermosensory cortex lies in the posterior and mid-dorsal insula, with additional representations in S2 and the anterior cingulate. The insula supports interoceptive awareness of temperature. Orbitofrontal cortex and anterior cingulate carry the affective dimension, including pleasantness and unpleasantness.
- **Spinoparabrachial pathway:** Lamina I neurons project to the lateral parabrachial nucleus, which relays to the median preoptic nucleus and preoptic area. This pathway supplies cutaneous thermal input to the thermoregulatory network without cortical involvement.
- **Thermal alliesthesia:** The pleasantness of a thermal stimulus depends on the body's thermal state. A cool stimulus is pleasant when overheated and unpleasant when cold, which reflects interoceptive and homeostatic modulation.

### Core Temperature Sensing and Thermoregulation

#### Hypothalamic Control

- The preoptic area (POA) and anterior hypothalamus contain warm-sensitive neurons whose firing rate increases with local temperature. Fewer neurons are cold-sensitive, and many are temperature-insensitive but receive thermal information from skin and spinal cord.
- Warm-sensitive neurons in the median and ventromedial preoptic area (including populations expressing markers such as PACAP and BDNF, and in some work, EP3 and Ptgds-related markers) have been linked to cooling responses in mice [reported; specific identities are still being refined].
- Skin cooling activates the spinoparabrachial pathway, which excites preoptic neurons that drive thermogenesis (via the dorsomedial hypothalamus and raphe pallidus) and vasoconstriction. Skin warming activates a complementary pathway that inhibits thermogenesis and drives vasodilation and sweating.
- Preoptic warm-sensitive neurons are thought to use channels such as TRPM2 and others for temperature sensing, but the molecular basis in these neurons is still debated [Debated].
- Spinal cord, viscera, and deep tissue also contain thermosensors that feed autonomic regulation.

#### Set-Point and Feedback

Core temperature is regulated around a set point of about 37 °C, with a narrow "null zone" for sweating and shivering thresholds. A simple negative-feedback model describes heat production and loss:

$$C\,\frac{dT_b}{dt} = M - W - E - R - K - C_v$$

where $C$ is the body's heat capacity, $T_b$ is body temperature, $M$ is metabolic heat production, $W$ is external work, $E$ is evaporative heat loss, $R$ is radiative exchange, $K$ is conductive exchange, and $C_v$ is convective exchange. Balance requires the right-hand side to equal zero.

**Example**

Estimate the temperature rise for a 70 kg person with specific heat 3.5 kJ/(kg·K) if net heat storage is 100 W for 30 min (illustrative, ignoring distribution effects).

- Heat stored: $100\ \text{W} \times 1800\ \text{s} = 180{,}000\ \text{J}$
- Heat capacity: $70 \times 3500 = 245{,}000\ \text{J/K}$
- $\Delta T = 180{,}000 / 245{,}000 \approx 0.73\ \text{K}$

**Output**

Body temperature rises by roughly 0.7 °C in this example. Actual rises depend on heat distribution, sweating, and blood flow.

#### Autonomic and Behavioral Effectors

| Response | Direction | Mechanism |
| --- | --- | --- |
| Cutaneous vasoconstriction | Heat conservation | Sympathetic noradrenergic activation |
| Cutaneous vasodilation | Heat loss | Active vasodilator system and reduced vasoconstrictor tone |
| Sweating | Heat loss | Sympathetic cholinergic activation of eccrine glands |
| Shivering | Heat production | Somatic motor activity driven from the dorsomedial hypothalamus and raphe pallidus |
| Non-shivering thermogenesis | Heat production | Brown adipose tissue (UCP1-mediated uncoupling) |
| Piloerection | Heat conservation (limited in humans) | Sympathetic activation of arrector pili |
| Thermoregulatory behavior | Heat gain or loss | Clothing, posture, shelter, seeking warmth or shade |

Behavioral responses typically occur before autonomic ones and depend heavily on cutaneous input and perceived comfort.

#### Fever Versus Hyperthermia

Fever is a regulated rise in the set point driven by pyrogens, mainly through prostaglandin E₂ acting on EP3 receptors in the preoptic area. Hyperthermia is an unregulated rise in body temperature when heat gain exceeds loss, as in heat stroke. This is why antipyretics such as NSAIDs reduce fever but do not treat environmental hyperthermia.

### Thermal Nociception and Pain

- **Heat pain:** Typical thresholds are about 43 to 46 °C in healthy human skin. TRPV1, TRPM3, and TRPA1 contribute in rodent studies, and the combined removal of several of these channels more strongly impairs noxious heat sensation [reported in mice]. Fast heat-pain sensations are mediated mainly by Aδ fibers, and the slower burning pain follows via C fibers.
- **Cold pain:** Thresholds are roughly 5 to 15 °C and vary widely. The molecular basis is partly attributed to TRPM8 (for innocuous cold and cold hypersensitivity), TRPA1 (debated), NaV1.8, and K⁺ channel modulation.
- **Tissue damage:** Burns occur at skin temperatures above about 44 °C with sufficiently long exposure. The damage rate rises steeply with temperature, as described by the Henriques burn integral:

$$\Omega = \int_0^t P\,\exp\!\left(-\frac{\Delta E}{R\,T(\tau)}\right)d\tau$$

where $P$ is a frequency factor, $\Delta E$ is an activation energy, $R$ is the gas constant, and $T(\tau)$ is absolute tissue temperature. Thresholds such as $\Omega = 1$ are used as indicators of second-degree burn injury in models [model parameters vary and are empirical].

- **Hyperalgesia and sensitization:** Inflammation lowers heat pain thresholds (primary hyperalgesia). Central sensitization extends hypersensitivity to surrounding tissue.
- **Sunburn:** Heat hyperalgesia after UV exposure involves TRPV1 sensitization and inflammatory mediators.
- **Cold allodynia:** Cold hypersensitivity commonly follows nerve injury and chemotherapy. Oxaliplatin-induced cold hypersensitivity has been linked to altered excitability of cold-sensing neurons [reported mechanism involves multiple channels].
- **Pharmacology:** Capsaicin (TRPV1 agonist) produces burning followed by desensitization. High-concentration capsaicin patches (8%) are used for neuropathic pain. Menthol (TRPM8 agonist) produces cooling and mild analgesia. TRPV1 antagonists were developed for pain but caused hyperthermia and impaired noxious heat sensing in clinical trials, which limited development.

### Affective and Interoceptive Dimensions

- Thermal sensations carry a strong affective component, termed thermal pleasure or displeasure. Alliesthesia (state-dependent pleasantness) modulates thermal preferences.
- Interoceptive pathways involving lamina I, the posterior insula, and the anterior insula support a view of temperature as a homeostatic emotion [framework proposed by A. D. Craig; debated aspects remain].
- Social warmth: warm physical contact is associated with affiliation in some studies. Claims linking physical warmth to interpersonal warmth had mixed replication [Mixed evidence].

### Development, Aging, and Individual Variation

- **Development:** Infants have limited thermoregulation and a high surface area to mass ratio. Brown adipose tissue supports non-shivering thermogenesis in newborns.
- **Aging:** Thermal sensitivity and thermoregulatory responses decline with age, which increases risk of hypothermia and heat illness. Reduced cutaneous vasoconstriction and sweating in older adults are documented, and thresholds for detecting warmth and cold rise [reported; magnitude varies].
- **Sex and individual differences:** Sex hormones influence thermal thresholds and skin blood flow, and body composition affects thermal responses.
- **Acclimatization:** Repeated heat exposure lowers the core temperature threshold for sweating, expands sweat rates, and improves cardiovascular stability over about one to two weeks. Cold acclimation modifies shivering and vasoconstriction patterns, and brown fat activity can increase with repeated cold exposure [evidence in humans varies].
- **Genetic variation:** Variants in TRPV1, TRPM8, and TRPA1 have been associated with differences in pain or thermal sensitivity in some human studies, though effect sizes are small and findings are not always replicated [association evidence].
- **Genetic disorders:** Congenital insensitivity to pain with anhidrosis (CIPA) results from mutations in *NTRK1* (the NGF receptor TrkA) and causes loss of pain and temperature sensation and inability to sweat. Variants of *SCN9A* (NaV1.7) cause loss of pain sensation or paroxysmal pain disorders such as erythromelalgia, where warmth triggers burning pain [reported].

### Comparative and Evolutionary Biology

| Group | Thermosensory feature |
| --- | --- |
| Pit vipers, boas, pythons | Pit organs detect infrared radiation from prey using TRPA1 expressed in trigeminal neurons, which act as thermal sensors of a heated membrane (not photochemical detection) |
| Vampire bats | Infrared-sensitive facial pits associated with TRPV1 splice variants with a reduced heat threshold (about 30 °C) in trigeminal neurons for locating blood-rich skin [reported] |
| Thirteen-lined ground squirrels | TRPV1 and other channels adapted to hibernation; TRPM8 shows altered temperature sensitivity compared with rats [reported] |
| Camels and other desert animals | Behavioral and physiological adaptations to heat load, including body temperature storage |
| *Drosophila melanogaster* | Warm and cold sensing via TRPA1 (warm), Gr28b(D) (warmth), Ionotropic receptors IR21a, IR25a, and IR93a (cooling), plus the TRP channels Pyrexia and Painless in noxious heat; thermosensory neurons in the arista and dorsal organ |
| *Caenorhabditis elegans* | AFD neuron detects temperature with guanylyl cyclases (GCY-8, GCY-18, GCY-23) and cGMP signaling; thermotaxis behavior toward a remembered cultivation temperature |
| Zebrafish | Warm and cold sensing neurons using TRP channels; used in thermal behavior screens |
| Bacteria | RNA thermometers (for example, in heat shock genes), and the *E. coli* chemoreceptor Tar adjusts temperature responses; DNA supercoiling and protein melting also act as sensors |
| Plants | Phytochrome B acts as a temperature sensor in some conditions, and the ELF3 prion-like domain forms condensates in warm temperatures, affecting thermomorphogenesis [reported] |
| Mammals vs ectotherms | Endotherms rely on internal heat production, whereas ectotherms depend more on environmental choice |

The TRP family is an ancient sensor group, and diverse lineages have evolved temperature sensitivity through changes in TRP channel properties rather than by inventing new sensor types [Inference].

### Clinical Aspects

#### Disorders and Terms

| Term | Meaning |
| --- | --- |
| Thermoanesthesia | Loss of temperature sensation |
| Thermal hypoesthesia | Reduced temperature sensation |
| Thermal hyperalgesia | Increased pain response to noxious heat |
| Cold allodynia | Pain from normally innocuous cooling |
| Heat intolerance | Poor tolerance to elevated temperature, for example in multiple sclerosis (Uhthoff phenomenon) or thyroid disease |
| Hypothermia | Core temperature below about 35 °C |
| Hyperthermia / heat stroke | Elevated core temperature with possible multi-organ dysfunction; heat stroke is typically defined by core temperature above about 40 °C with central nervous system dysfunction |
| Raynaud phenomenon | Episodic vasospasm of digits triggered by cold or stress |
| Erythromelalgia | Burning pain with redness triggered by warmth |
| Cold urticaria | Hives triggered by cold exposure |
| Frostbite and non-freezing cold injury | Tissue injury from cold exposure |

#### Causes of Impaired Thermal Sensation

- **Small fiber neuropathy:** Damage to Aδ and C fibers, common in diabetes, amyloidosis, HIV, toxic exposure, chemotherapy, and hereditary conditions. Thermal sensation is lost early because thermoreceptive afferents are small fibers.
- **Syringomyelia:** Cavity in the central spinal cord interrupts crossing thermal and pain fibers, which produces a "cape-like" bilateral loss of pain and temperature with preserved touch (dissociated sensory loss).
- **Spinothalamic tract lesions:** Contralateral loss of pain and temperature below the lesion level.
- **Brown-Séquard syndrome:** Ipsilateral loss of touch and proprioception below the lesion, with contralateral loss of pain and temperature.
- **Lateral medullary (Wallenberg) syndrome:** Ipsilateral facial and contralateral body loss of pain and temperature.
- **Thalamic and insular lesions:** Altered thermal perception and central pain syndromes.
- **Leprosy:** Early loss of temperature sensation in skin lesions due to peripheral nerve involvement.
- **Peripheral nerve injury and entrapment**, and genetic conditions listed above.

#### Assessment

- **Bedside testing:** Warm and cool objects (for example, tuning fork or tubes) to check temperature discrimination.
- **Quantitative sensory testing (QST):** Thermodes with controlled ramps measure warm detection, cool detection, heat pain, and cold pain thresholds. Standardized protocols such as those of the German Research Network on Neuropathic Pain (DFNS) are used.
- **Thermal threshold testing:** Method of limits, or forced-choice algorithms for thresholds.
- **Skin biopsy:** Intraepidermal nerve fiber density to assess small fiber loss.
- **Laser-evoked potentials and contact heat-evoked potentials:** Objective measures of Aδ and C fiber pathway function.
- **Quantitative sudomotor axon reflex test (QSART) and sweat tests:** Evaluate autonomic sudomotor function.
- **Infrared thermography:** Maps skin temperature distribution and helps evaluate vasomotor abnormalities.

#### Management Considerations

- Treat the underlying cause (glycemic control in diabetic neuropathy, for example).
- Safety counseling for thermoanesthesia: check water temperature with a thermometer or an unaffected body part, limit exposure to heat sources, and inspect skin regularly.
- Neuropathic pain therapies include anticonvulsants, antidepressants, topical agents (capsaicin, lidocaine), and others, with variable response.
- Heat illness prevention: hydration, acclimatization, and rest in hot conditions.
- Hypothermia and heat stroke are medical emergencies, and management follows emergency protocols.

### Technologies and Applications

- **Thermal sensing in devices:** Wearable thermistors and infrared sensors measure skin temperature. Thermistors are modeled by:

$$R(T) = R_0 \exp\!\left[\beta\left(\frac{1}{T} - \frac{1}{T_0}\right)\right]$$

where $R_0$ is resistance at reference temperature $T_0$ and $\beta$ is a material constant.

- **Haptic thermal displays:** Peltier elements deliver temperature changes to skin in virtual reality and prosthetics research. Thermal feedback in prosthetics is an active research area.
- **Thermal comfort standards:** Predicted Mean Vote (PMV) and Predicted Percentage Dissatisfied (PPD), developed by Fanger and used in standards such as ISO 7730 and ASHRAE 55, estimate comfort from air temperature, radiant temperature, humidity, air speed, clothing, and metabolic rate.
- **Heat stress indices:** Wet-bulb globe temperature (WBGT) combines temperature, humidity, and radiant heat and informs occupational heat limits.
- **Drug development:** TRPV1, TRPM8, and TRPA1 modulators have been tested for pain, cough, migraine, and dry eye disease. A TRPM8 agonist formulation has been approved for dry eye in some jurisdictions [reported; verify current regulatory status].

### Experimental Methods

| Method | Use |
| --- | --- |
| Thermode-based psychophysics | Measures thermal and pain thresholds in humans |
| Microneurography | Records single afferent fibers in awake humans to characterize warm, cold, and nociceptor responses |
| Single-fiber recordings in skin-nerve preparations | Classifies afferent types in rodents |
| Patch clamp of DRG neurons and heterologous cells | Measures temperature-gated currents with rapid temperature controllers |
| Calcium imaging (including GCaMP) in DRG and trigeminal neurons | Maps temperature responses of many neurons |
| Optogenetics and chemogenetics | Tests the behavioral role of defined sensory neurons |
| Knockout and conditional knockout mice (*Trpv1*, *Trpm8*, *Trpa1*, *Trpm3*, others) | Tests necessity of molecular components |
| Behavioral assays (hot plate, tail flick, Hargreaves, thermal gradient, two-temperature choice) | Measures thermal behavior in rodents |
| fMRI, PET, EEG, and MEG | Maps cortical and subcortical responses to thermal stimuli |
| Cryo-EM and mutagenesis | Studies structural basis of thermal gating |
| In vivo imaging and electrophysiology of preoptic neurons | Studies hypothalamic thermoregulatory circuits |
| Infrared thermography | Noninvasive measurement of skin temperature |

### Common Misconceptions

- **"Specific end organs sense warm and cold."** Thermal detection is carried largely by free nerve endings. The classic assignment of Krause and Ruffini endings to cold and warm has not been supported.
- **"Thermoreceptors measure the temperature of the object."** They measure the temperature of the skin region where they reside, which depends on heat flow, so metal feels colder than wood at equal temperature.
- **"Cold is simply the absence of heat."** Cold is actively detected by dedicated sensors such as TRPM8-expressing neurons and K⁺ channel mechanisms, and cooling produces distinct afferent signals.
- **"A single TRP channel explains all thermosensation."** Multiple channels contribute and compensate for one another, and knockouts often show partial deficits.
- **"Fever is the same as overheating."** Fever is a regulated set-point change, and hyperthermia is not.
- **"Hot and cold pain are just more intense warm and cool."** Noxious temperatures engage nociceptors with different channels and central circuits than innocuous warm and cool signals.
- **"Capsaicin burns."** Capsaicin activates heat-sensitive TRPV1 channels, which produces a burning sensation without tissue damage at typical dietary concentrations.
- **"Menthol lowers temperature."** Menthol activates TRPM8 and produces a cooling sensation without reducing actual skin temperature appreciably.
- **"Pit vipers see heat as light."** The pit organ detects radiant heat as a thermal signal through a warming membrane and TRPA1-expressing neurons, rather than through photochemical absorption.

**Key Points**

- Thermoreception uses thermosensitive afferents (mainly Aδ and C fibers) and temperature-gated ion channels, especially TRP channels such as TRPM8, TRPV1, TRPV3, TRPV4, and TRPA1, along with K2P and Nav channels.
- Cold and warm fibers encode both static temperature and rates of change, and psychophysical adaptation emphasizes change relative to neutral skin temperature.
- Spinothalamic and spinoparabrachial pathways carry thermal information to thalamus, insula, and the preoptic area for perception and autonomic control.
- The preoptic hypothalamus integrates skin, spinal, and core temperature signals to regulate effectors such as vasomotor tone, sweating, shivering, and brown fat thermogenesis.
- Pain and temperature are closely linked: heat and cold nociceptors, inflammatory sensitization, and neuropathic conditions underlie thermal hyperalgesia and cold allodynia.
- Species differ widely in thermosensory solutions, from pit organs and TRP variants in vertebrates to Gr, IR, and cGMP-based systems in invertebrates.
- Clinical assessment uses quantitative sensory testing, small fiber evaluation, and pattern recognition of dissociated sensory loss.

**Conclusion**

Thermoreception combines physical heat exchange, molecular thermosensors, dedicated afferent populations, and central integration to support perception, protection, and homeostasis. Its steep temperature-dependent channels, adaptive coding, and links to nociception and autonomic regulation make it a foundational sensory system with substantial clinical relevance. Many specifics, particularly human molecular identities, central thermosensory circuits, and the full roles of TRPA1 and other candidates, remain active research topics.

**Related Topics**

- Nociception and pain pathways
- TRP channel structure and gating
- Somatosensory system and touch
- Hypothalamic control of body temperature
- Brown adipose tissue and non-shivering thermogenesis
- Fever, pyrogens, and the acute-phase response
- Peripheral neuropathy and small fiber disorders
- Interoception and the insular cortex
- Comparative thermosensation in invertebrates
- Heat stress physiology and thermal comfort models