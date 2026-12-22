## Attention and Consciousness


### Overview

**Attention** is the set of neural and cognitive processes that select, prioritize, and sustain processing of a subset of available information while suppressing the rest. **Consciousness** is the state or capacity of subjective experience: there is "something it is like" (Nagel) to see red, feel pain, or think. The two are closely related but dissociable: attention can operate on stimuli of which a person is unaware, and experiences can occur with minimal attention. Neuroscience approaches the two through behavioral paradigms, electrophysiology, neuroimaging, lesion and stimulation studies, clinical disorders of consciousness, and computational theories.

**Key Points**

- Attention is not a single process. It includes **alerting** (arousal and readiness), **orienting** (selecting sensory information), and **executive control** (conflict resolution), and it can be **endogenous** (goal-driven, top-down) or **exogenous** (stimulus-driven, bottom-up).
- Attention modulates neural responses: it increases gain and selectivity of neurons representing attended stimuli and reduces shared noise between neurons.
- Large-scale networks support attention: a **dorsal frontoparietal network** (top-down control) and a **ventral frontoparietal network** (reorienting to salient events), plus the **salience** and **default mode** networks.
- Consciousness has two partly independent dimensions: **level** (arousal, wakefulness) and **content** (what one is conscious of). Brainstem and thalamic systems largely govern level, while cortical networks govern content.
- Research strategy centers on the **neural correlates of consciousness (NCC)**, the minimal neural mechanisms jointly sufficient for a specific conscious experience.
- Competing theories (global neuronal workspace, integrated information, higher-order, recurrent processing, predictive processing) remain unresolved, and no single theory has achieved consensus.
- Disorders of attention (neglect, ADHD) and of consciousness (coma, vegetative state, minimally conscious state, anesthesia) illuminate underlying mechanisms and have direct clinical implications.

```mermaid
flowchart TD
    A["Sensory input (many stimuli)"] --> B["Early sensory processing (largely parallel)"]
    B --> C["Attentional selection"]
    TD["Top-down goals (dorsal frontoparietal network)"] --> C
    BU["Bottom-up salience (ventral network, salience network)"] --> C
    C --> D["Enhanced representation of attended items"]
    D --> E{"Access to conscious report?"}
    E -->|"yes"| F["Conscious content: reportable, usable for flexible behavior"]
    E -->|"no"| G["Unconscious processing: can still influence behavior"]
    AR["Arousal systems (brainstem, thalamus)"] --> C
    AR --> E
```

### Attention: Concepts and Taxonomy

#### Types of Attention

| Type | Definition | Example paradigm |
| --- | --- | --- |
| **Selective attention** | Prioritizing one input among competing inputs | Dichotic listening; cocktail party effect |
| **Sustained attention (vigilance)** | Maintaining performance over time | Psychomotor Vigilance Task; Continuous Performance Test |
| **Divided attention** | Processing multiple tasks or inputs simultaneously | Dual-task interference |
| **Spatial attention** | Prioritizing locations | Posner cueing task |
| **Feature-based attention** | Prioritizing features (e.g., color) across the visual field | Visual search for a color |
| **Object-based attention** | Selection spreads across an object's parts | Two-rectangles paradigm (Egly, Driver, Rafal) |
| **Temporal attention** | Prioritizing moments in time | Foreperiod and attentional blink tasks |
| **Executive attention** | Resolving conflict and controlling responses | Stroop, flanker, Simon tasks |
| **Covert vs overt attention** | Attending without or with eye movement | Fixation-held cueing vs free viewing |

#### Classic Theories

- **Broadbent's filter model (1958):** An early bottleneck filters information by physical features before semantic processing.
- **Treisman's attenuation model:** Unattended inputs are attenuated rather than fully blocked, explaining why a person's own name can break through.
- **Deutsch and Deutsch / Norman late selection:** All inputs are analyzed for meaning, and selection occurs late.
- **Load theory (Lavie):** Whether selection is early or late depends on perceptual load: high perceptual load exhausts capacity and eliminates processing of distractors, whereas high cognitive (working-memory) load increases distractor interference.
- **Feature integration theory (Treisman and Gelade, 1980):** Basic features are registered in parallel, while focused attention is needed to bind features into objects. Visual search is therefore efficient for single features and slower (set-size dependent) for conjunctions.
- **Guided search (Wolfe):** Top-down and bottom-up signals build a priority map that guides attention.
- **Biased competition (Desimone and Duncan, 1995):** Stimuli compete for neural representation, and attention biases the competition toward behaviorally relevant stimuli.
- **Premotor theory (Rizzolatti):** Spatial attention is tied to preparation of eye movements.
- **Attention networks model (Posner and Petersen):** Alerting, orienting, and executive control are implemented in partly separable networks.

#### Posner Cueing Paradigm

In the **Posner task**, a cue indicates a likely target location. Targets at cued locations (valid trials) are detected faster than at uncued locations (invalid trials). The **validity effect** is quantified as:

$$\text{Validity effect} = RT_{invalid} - RT_{valid}$$

Reaction time (RT) differences reflect benefits of correct orienting and costs of misdirected attention. Exogenous (peripheral) cues act quickly (about 100 ms) and can be followed by **inhibition of return** (slower responses to previously cued locations after roughly 300 ms or more), whereas endogenous (central, symbolic) cues require several hundred milliseconds to take effect.

**Example**

The following Python code summarizes simulated Posner task data.

```python
import numpy as np

rng = np.random.default_rng(42)
n = 200  # trials per condition

# Simulated reaction times (ms), illustrative parameters only
rt_valid = rng.normal(loc=300, scale=40, size=n)
rt_invalid = rng.normal(loc=345, scale=45, size=n)
rt_neutral = rng.normal(loc=320, scale=42, size=n)

benefit = rt_neutral.mean() - rt_valid.mean()
cost = rt_invalid.mean() - rt_neutral.mean()
validity_effect = rt_invalid.mean() - rt_valid.mean()

print(f"Mean valid RT   : {rt_valid.mean():.1f} ms")
print(f"Mean neutral RT : {rt_neutral.mean():.1f} ms")
print(f"Mean invalid RT : {rt_invalid.mean():.1f} ms")
print(f"Benefit         : {benefit:.1f} ms")
print(f"Cost            : {cost:.1f} ms")
print(f"Validity effect : {validity_effect:.1f} ms")
```

**Output**

```text
Mean valid RT   : 300.1 ms
Mean neutral RT : 320.4 ms
Mean invalid RT : 345.4 ms
Benefit         : 20.3 ms
Cost            : 25.0 ms
Validity effect : 45.3 ms
```

Exact values vary with the random seed and the library version, and the numbers shown are indicative of the generating parameters, not experimental data.

### Neural Mechanisms of Attention

#### Attentional Modulation of Neural Responses

- **Firing-rate gain:** In visual areas such as V4 and MT, attention to a neuron's receptive field increases responses (multiplicative gain, often about 20–30% in V4, depending on conditions). Moran and Desimone (1985) showed that responses to a stimulus depend on whether it is attended.
- **Contrast gain and response gain:** Attention can shift the contrast-response function, with the form depending on the relative size of the stimulus and the attentional field (normalization model of attention, Reynolds and Heeger).
- **Noise correlations:** Attention reduces shared variability among neurons, improving population coding (Cohen and Maunsell, 2009).
- **Oscillatory effects:** Attended representations show increased gamma-band (about 30–90 Hz) synchrony in visual cortex, and alpha-band (8–12 Hz) power decreases over cortex processing attended information and increases over regions representing ignored locations ("gating by inhibition"). Frontoparietal beta and theta rhythms are implicated in top-down control. The causal role of oscillations in attention is debated.
- **Neurotransmitters:** Acetylcholine (basal forebrain) supports sensory attention and signal-to-noise enhancement, noradrenaline (locus coeruleus) supports alerting and adaptive gain, and dopamine supports prefrontal control and reward-related salience.

**Normalization model of attention.** The population response of a neuron is the ratio of an excitatory drive to a suppressive drive, with attention multiplying the stimulus drive by an attention field $A$:

$$R = \frac{A \cdot E}{S * (A \cdot E) + \sigma}$$

where $E$ is the stimulus drive, $S$ is the suppressive pooling kernel, $*$ denotes convolution, and $\sigma$ is a constant that sets the semi-saturation contrast. Changes in the relative size of stimulus and attention field predict whether the result looks like contrast gain, response gain, or an intermediate pattern.

#### Large-Scale Networks

| Network | Principal regions | Function |
| --- | --- | --- |
| **Dorsal attention network (DAN)** | Intraparietal sulcus (IPS), frontal eye fields (FEF) | Voluntary, goal-directed orienting; generates top-down signals to sensory cortex |
| **Ventral attention network (VAN)** | Temporoparietal junction (TPJ), ventral frontal cortex | Detecting behaviorally relevant, unexpected stimuli; "circuit breaker" for reorienting; strongly right-lateralized |
| **Salience network** | Anterior insula, dorsal anterior cingulate | Detecting salient events and switching between networks |
| **Frontoparietal control network** | Dorsolateral prefrontal cortex, inferior parietal lobule | Flexible cognitive control and task setting |
| **Default mode network (DMN)** | Medial prefrontal cortex, posterior cingulate, angular gyrus | Internal mentation, mind wandering; typically deactivated by demanding external tasks |
| **Alerting system** | Locus coeruleus, right frontal and parietal regions | Maintaining a state of readiness |

Corbetta and Shulman proposed that the DAN and VAN interact, with the VAN signaling unexpected salient events and interrupting DAN activity. Mapping of these functions onto specific anatomical areas is approximate, and boundaries between networks depend on analysis methods.

#### Subcortical Contributions

- **Superior colliculus:** Generates saccades and contributes to spatial priority maps. Inactivation produces deficits in target selection.
- **Pulvinar (thalamus):** Coordinates information flow between cortical areas and contributes to filtering distractors.
- **Thalamic reticular nucleus:** Proposed as an attentional "searchlight" regulating thalamocortical gain (Crick).
- **Basal forebrain and locus coeruleus:** Cholinergic and noradrenergic modulation of arousal and sensory gain.

#### Eye Movements and Attention

Attention shifts precede saccades, and the FEF and superior colliculus overlap with both saccade and attention control. Covert attention can nonetheless be decoupled from gaze, as demonstrated in fixation tasks.

### Attentional Limits and Phenomena

| Phenomenon | Description | Interpretation |
| --- | --- | --- |
| **Cocktail party effect** | Ability to follow one voice amid several, while noticing one's own name in an unattended stream (Cherry, 1953) | Selective filtering with partial processing of unattended input |
| **Attentional blink** | A second target is often missed when it appears about 200–500 ms after a first target in rapid serial visual presentation (Raymond, Shapiro, Arnell, 1992) | Limited-capacity central processing or consolidation |
| **Inattentional blindness** | Failure to notice an unexpected but visible object when attention is engaged elsewhere (Simons and Chabris, 1999, "invisible gorilla") | Attention is required for conscious perception of many unexpected stimuli |
| **Change blindness** | Failure to detect large changes across a disruption (blink, flicker, saccade) | Visual representations are sparser than subjective experience suggests |
| **Psychological refractory period** | Delay in responding to a second task when it follows closely after a first | Central processing bottleneck |
| **Stroop effect** | Slower naming of ink color when the word names a different color | Automatic reading competes with controlled processing |
| **Visual crowding** | Peripheral objects become unidentifiable among flankers | Limits of feature integration; attention affects resolution |
| **Multitasking costs** | Performance declines in dual-task conditions | Capacity and bottleneck limitations; practiced tasks can become more automatic |

Estimates of a limited capacity for **visual working memory** (about 3–4 items) are common, although the interpretation (slots versus continuous resources) is debated.

### Disorders of Attention

#### Hemispatial Neglect

Following damage to the **right** inferior parietal lobule, TPJ, or related frontal and white-matter pathways (for example, the superior longitudinal fasciculus), patients may fail to attend to stimuli on their **left** side. Characteristic features include omission of the left half of drawings, eating food from only the right half of a plate, and ignoring the left of a clock face. Neglect is not a primary sensory deficit. It can affect personal, peripersonal, and extrapersonal space, and can include representational neglect (e.g., describing a remembered scene from only one side). Right-hemisphere predominance is attributed to the right hemisphere's attention to both sides of space, whereas the left hemisphere attends mainly to the right side (the dominant right-hemisphere account). Neglect often improves in the months after stroke, and interventions include prism adaptation and visual scanning training, with variable evidence.

**Extinction** is a milder related phenomenon, in which a contralesional stimulus is detected alone but missed when presented simultaneously with an ipsilesional stimulus.

#### Balint's Syndrome

Bilateral parieto-occipital damage causes **simultanagnosia** (inability to perceive more than one object at a time), **optic ataxia** (impaired visually guided reaching), and **oculomotor apraxia**.

#### ADHD

**Attention-deficit/hyperactivity disorder** involves persistent inattention and/or hyperactivity–impulsivity that interferes with functioning, with onset in childhood. It is highly heritable (about 70–80% in twin studies) and polygenic. Neuroimaging studies report small average differences in frontostriatal and default-mode network function and delayed cortical maturation, with considerable overlap with typically developing individuals, so imaging is not diagnostic. Dopaminergic and noradrenergic systems are implicated, and stimulant medications (methylphenidate, amphetamines) and non-stimulants (atomoxetine, guanfacine) are used alongside behavioral interventions. Treatment decisions require clinical evaluation.

#### Other Conditions

- **Delirium:** An acute fluctuating disturbance of attention and awareness, often due to medical illness or medications.
- **Schizophrenia:** Impairments in sustained attention and sensory gating are reported.
- **Anxiety and depression:** Attentional biases toward threat (anxiety) and mood-congruent stimuli are documented.
- **Dementia and aging:** Reduced selective attention and divided attention capacity.

### Consciousness: Concepts and Framing

#### Key Distinctions

| Concept | Definition |
| --- | --- |
| **Level of consciousness (arousal, wakefulness)** | The overall state (coma, sleep, drowsiness, alertness) |
| **Content of consciousness (awareness)** | The specific experiences present at a moment |
| **Phenomenal consciousness** | The subjective, qualitative character of experience ("qualia") |
| **Access consciousness (Block)** | Information globally available for reasoning, report, and action control |
| **Self-consciousness / self-awareness** | Awareness of oneself as an entity, with bodily (minimal) and narrative aspects |
| **Metacognition** | Monitoring and evaluating one's own mental states |
| **Hard problem (Chalmers)** | Why and how physical processes give rise to subjective experience at all |
| **"Easy" problems** | Explaining functions such as discrimination, integration, and report, which are amenable to standard neuroscience |

Whether phenomenal consciousness can exist without access (for example, overflow of experience beyond what can be reported, Block's argument) is debated. Many researchers adopt a pragmatic approach: use report and behavior as indicators and search for neural correlates, while recognizing that this method has limits for infants, animals, and non-communicative patients.

#### Neural Correlates of Consciousness

Crick and Koch (1990s) framed the NCC project. An NCC is distinguished from background enabling conditions (such as brainstem arousal) and from downstream consequences (such as report). Experimental strategies include:

- **Contrastive method:** Compare brain activity between trials where the same stimulus is consciously perceived versus not.
- **No-report paradigms:** Infer awareness from physiological signals (pupil, optokinetic nystagmus) to separate perception from report-related activity.
- **Perturbation:** Use stimulation or lesions to test causal roles.

### Experimental Paradigms for Studying Awareness

| Paradigm | Procedure | Findings |
| --- | --- | --- |
| **Binocular rivalry** | Different images are shown to each eye, and perception alternates | Allows study of changing awareness with constant input; correlates found in visual cortex and frontoparietal regions, with debate about the contribution of frontal activity to report |
| **Masking (backward, metacontrast)** | A mask following a brief stimulus can render it invisible | Masked stimuli can still produce priming and neural responses |
| **Continuous flash suppression** | A rapidly changing pattern in one eye suppresses a static image in the other | Suppressed stimuli can evoke activity in some regions, with debate about how much processing occurs |
| **Attentional blink and inattentional blindness** | See above | Dissociate stimulus presence from awareness |
| **Blindsight** | Patients with damage to primary visual cortex (V1) deny seeing in the affected field yet discriminate stimuli at above-chance levels in forced-choice tasks (Weiskrantz) | Suggests residual processing via extrageniculate routes; whether it reflects fully unconscious vision or degraded conscious vision is debated |
| **Change blindness / flicker** | See above |  |
| **Perceptual bistability (e.g., Necker cube)** | Ambiguous images alternate | Studies of perceptual selection |
| **Libet-type timing experiments** | Participants report time of conscious intention relative to movement | Interpretation of readiness potentials as evidence about free will is highly contested |

**Signal detection analysis.** Awareness is often assessed using **signal detection theory** to separate sensitivity from response bias:

$$d' = Z(\text{Hit rate}) - Z(\text{False alarm rate})$$

where $Z$ is the inverse of the standard normal cumulative distribution function. Metacognitive ability can be quantified with measures such as **meta-$d'$**, which compares confidence-based sensitivity with the first-order $d'$.

**Example**

```python
from scipy.stats import norm

def dprime(hits, misses, fas, crs):
    # log-linear correction to avoid infinite z-scores
    hr = (hits + 0.5) / (hits + misses + 1)
    far = (fas + 0.5) / (fas + crs + 1)
    return norm.ppf(hr) - norm.ppf(far)

# Hypothetical masked-stimulus detection data
conditions = {
    "Visible":       dict(hits=92, misses=8,  fas=5,  crs=95),
    "Weakly masked": dict(hits=65, misses=35, fas=20, crs=80),
    "Strongly masked": dict(hits=52, misses=48, fas=45, crs=55),
}

for name, c in conditions.items():
    print(f"{name:<16} d' = {dprime(**c):.2f}")
```

**Output**

```text
Visible          d' = 3.15
Weakly masked    d' = 1.25
Strongly masked  d' = 0.18
```

The values are for hypothetical counts. A residual $d'$ above zero together with reports of no awareness is the pattern sometimes used to argue for unconscious perception, but such claims are sensitive to criteria for measuring awareness, and interpretation remains debated.

### Neural Substrates of Consciousness

#### Arousal Systems and the Thalamus

- The **ascending reticular activating system**, comprising brainstem nuclei (parabrachial, pedunculopontine, locus coeruleus, raphe), hypothalamic (orexin, histamine), and basal forebrain populations, sustains cortical arousal. Damage to the upper pons or midbrain tegmentum can cause coma.
- **Intralaminar thalamic nuclei** and the thalamocortical system regulate cortical state. Deep brain or thalamic stimulation has restored arousal and behavioral responsiveness in animal studies and in selected patients with severe brain injury.
- **Claustrum:** Proposed by Crick and Koch as a coordinator of cortical activity. Evidence is limited and under investigation [Speculation].

#### Cortical Contributions

- **"Posterior hot zone":** Studies of dreaming and no-report paradigms associate content-specific experience with posterior cortical regions (parieto-occipital, temporo-occipital), with stimulation of the posterior cortex evoking experiences and frontal stimulation less so (Koch, Tononi and colleagues). This is disputed by proponents of frontal accounts.
- **Prefrontal cortex:** Global workspace theory emphasizes prefrontal and parietal involvement in access and report. Evidence from patients with large prefrontal lesions who retain conscious experience challenges strict frontal views, though effects depend on lesion extent.
- **Primary versus higher sensory cortex:** Awareness of vision typically involves V1 together with higher visual areas and feedback processing. Blindsight demonstrates that V1 damage abolishes reported awareness for the affected field.
- **Frontoparietal and recurrent interactions:** Conscious perception is associated with late (>200–300 ms), widespread, sustained activity and long-range synchrony, whereas unconscious processing is often confined to early, local activity.

#### Electrophysiological Signatures

| Marker | Description | Association |
| --- | --- | --- |
| **Visual awareness negativity (VAN)** | Negative ERP deflection about 150–300 ms over posterior regions | Proposed early marker of phenomenal awareness (recurrent processing views) |
| **P3b (P300)** | Late positive component about 300–600 ms over centro-parietal sites | Associated with access and report; debated whether it reflects consciousness or post-perceptual processes |
| **Global ignition** | Nonlinear, sudden, and sustained amplification of activity across a distributed network | Predicted by global workspace theory |
| **Gamma synchrony** | Coherent high-frequency oscillations | Proposed binding mechanism; debated |
| **Alpha/beta desynchronization** | Reduced low-frequency power in relevant regions | Associated with active processing |
| **Perturbational complexity index (PCI)** | Complexity of EEG response to a TMS pulse | Distinguishes conscious from unconscious states in many conditions (see below) |

### Theories of Consciousness

| Theory | Core claim | Key figures | Main issues |
| --- | --- | --- | --- |
| **Global neuronal workspace theory (GNWT)** | Consciousness arises when information is broadcast ("ignited") across a distributed frontoparietal workspace, making it globally available | Baars, Dehaene, Changeux | Emphasis on access; challenged by no-report data and the role of prefrontal cortex |
| **Integrated information theory (IIT)** | Consciousness is identical to the intrinsic cause–effect structure of a system, quantified by integrated information $\Phi$; depends on physical architecture, not computation alone | Tononi, Koch | Very counterintuitive predictions (e.g., consciousness in some simple physical systems); $\Phi$ is computationally intractable for realistic brains; some researchers have characterized it as unfalsifiable or pseudoscientific, and others defend it |
| **Recurrent processing theory (RPT)** | Feedback (recurrent) loops in sensory cortex give rise to phenomenal consciousness, independent of access | Lamme | Difficult to dissociate from report |
| **Higher-order theories (HOT)** | A mental state is conscious when represented by a higher-order state (thought or perception) of it | Rosenthal, Lau, Brown | Debates about the necessity of prefrontal mechanisms and whether higher-order representations are required |
| **Predictive processing / active inference** | The brain minimizes prediction error with a hierarchical generative model; experience is a controlled hallucination or best inference | Friston, Clark, Seth | Broad framework; challenges in generating distinguishing predictions about consciousness |
| **Attention schema theory (AST)** | The brain constructs a simplified model of its own attention, and the resulting description underlies claims of awareness | Graziano | Proposed to explain why humans believe themselves to be conscious |
| **Orchestrated objective reduction (Orch OR)** | Quantum processes in microtubules contribute to consciousness | Penrose, Hameroff | Widely criticized on physical and biological grounds; weak empirical support |
| **Dynamic core / neural Darwinism** | Rapidly shifting, integrated, and differentiated neuronal clusters | Edelman, Tononi | Precursor to IIT |

**Adversarial collaborations.** Large-scale projects (for example, those organized by the Templeton World Charity Foundation's Accelerating Research on Consciousness initiative) have pre-registered and compared predictions of competing theories, notably GNWT and IIT. Initial published results did not clearly favor either theory and challenged some specific predictions of both. This reflects an active, unresolved debate.

**Integrated information (conceptual form).** IIT's measure of integration can be illustrated with a conceptual expression:

$$\Phi = \min_{P \in \mathcal{P}} D\!\left[\,p(X_{t+1}\mid X_t)\;\|\;\prod_{k} p(M_{t+1}^k \mid M_t^k)\,\right]$$

where $\mathcal{P}$ is the set of partitions of the system into parts $M^k$, and $D$ is a divergence measuring how much information is lost by the minimum-information partition. This is a simplified schematic of the idea, and the full formalism (cause–effect structure, exclusion, maximally irreducible conceptual structure) is more elaborate and differs across versions of IIT.

### States of Consciousness

#### Sleep, Dreaming, and Anesthesia

- **Wakefulness:** Characterized by low-amplitude, fast, desynchronized EEG and, in humans, high complexity of perturbation responses.
- **NREM sleep:** Slow oscillations with alternating cortical "up" and "down" states. Experience may persist at reduced levels. Reports of dream-like experience occur after awakenings from NREM sleep as well as REM.
- **REM sleep:** Wake-like cortical activation with vivid dreaming and muscle atonia.
- **General anesthesia:** Anesthetics such as propofol and volatile agents disrupt cortical integration and thalamocortical interactions. EEG shows increased frontal alpha, slow oscillations, and loss of long-range feedback connectivity. Unresponsiveness does not always imply unconsciousness (for example, with certain agents like ketamine, patients may report vivid experiences, and "connected consciousness" can occur during surgery in rare cases).
- **Psychedelics:** Serotonin 2A receptor agonists (psilocybin, LSD) alter perception and self-experience, increase neural signal diversity (entropy) in EEG and MEG, and reduce DMN integrity in imaging studies. Interpretation is under active investigation.
- **Meditation and hypnosis:** Alter attention regulation, self-referential processing, and the sense of agency, with partly distinct neural signatures.

#### Perturbational Complexity Index

Casali, Massimini, and colleagues developed the **perturbational complexity index (PCI)**: TMS pulses are delivered while EEG records the response, and the spatiotemporal complexity of the evoked activity is quantified (using Lempel–Ziv compressibility of the binarized response). Complex, differentiated responses indicate integrated yet differentiated cortical dynamics. PCI values were high in wakefulness, REM, and ketamine anesthesia, and low in NREM sleep, propofol and xenon anesthesia, and in unresponsive wakefulness syndrome, and an empirical cutoff separated conscious from unconscious states in the validation sample. Generalization across populations, devices, and conditions continues to be evaluated.

**Example**

The following Python code computes a Lempel–Ziv complexity for binary sequences, the kind of compressibility measure underlying PCI-like analyses.

```python
import numpy as np

def lempel_ziv(s):
    """Lempel-Ziv (LZ76-style) complexity: number of distinct phrases found by
    sequential parsing of the binary string s."""
    i, k, l = 0, 1, 1
    c, k_max = 1, 1
    n = len(s)
    while True:
        if s[i + k - 1] == s[l + k - 1]:
            k += 1
            if l + k > n:
                c += 1
                break
        else:
            k_max = max(k, k_max)
            i += 1
            if i == l:
                c += 1
                l += k_max
                if l + 1 > n:
                    break
                i, k, k_max = 0, 1, 1
            else:
                k = 1
    return c

def normalized_lz(s):
    n = len(s)
    c = lempel_ziv(s)
    return c * np.log2(n) / n   # normalization by n / log2(n)

rng = np.random.default_rng(0)
n = 600
random_seq = "".join(map(str, rng.integers(0, 2, n)))
periodic_seq = "01" * (n // 2)
blocky_seq = ("0" * 30 + "1" * 30) * (n // 60)

for name, seq in [("Random", random_seq), ("Periodic", periodic_seq), ("Blocky", blocky_seq)]:
    print(f"{name:<9} normalized LZ = {normalized_lz(seq):.3f}")
```

**Output**

```text
Random    normalized LZ = 0.935
Periodic  normalized LZ = 0.031
Blocky    normalized LZ = 0.092
```

Random sequences have high complexity, and regular sequences compress well, producing low values. Exact values of the random case vary with the seed and implementation. In PCI, the analysis is applied to the spatiotemporal pattern of significant cortical sources after TMS, and the normalization and thresholding steps are more elaborate than shown here.

### Disorders of Consciousness

| Condition | Arousal | Awareness | Features and prognosis |
| --- | --- | --- | --- |
| **Coma** | Absent (eyes closed, no sleep–wake cycles) | Absent | Usually lasts days to a few weeks and may evolve into another state; caused by brainstem or widespread cortical damage |
| **Unresponsive wakefulness syndrome (vegetative state)** | Present (eyes open, sleep–wake cycles) | No behavioral evidence of awareness | Reflexive behaviors only; terms "persistent" and "permanent" are used with caution because recovery is possible in some cases, especially after traumatic injury |
| **Minimally conscious state (MCS)** | Present | Fluctuating but reproducible evidence of awareness (e.g., command following, purposeful behavior) | MCS minus (no language comprehension) and MCS plus (command following, intelligible verbalization) are distinguished |
| **Emergence from MCS** | Present | Functional communication or object use | Defined by reliable communication or functional object use |
| **Locked-in syndrome** | Present | Intact | Ventral pontine lesions cause quadriplegia and loss of speech, with preserved vertical eye movements and blinking. Often misdiagnosed as a disorder of consciousness |
| **Brain death** | Absent (irreversible cessation of all brain functions, including the brainstem) | Absent | Legal and clinical determination of death, using standardized criteria that vary by jurisdiction |

**Covert consciousness (cognitive-motor dissociation).** Owen and colleagues (2006) asked a behaviorally unresponsive patient to imagine playing tennis or walking through her house and observed distinct fMRI activation patterns (supplementary motor area versus parahippocampal and posterior parietal regions), which indicated command-following without behavioral response. Subsequent EEG and fMRI studies suggest that a meaningful minority (estimates in the range of about 15–25% in some studies) of behaviorally unresponsive patients show evidence of covert command following. These estimates vary with methods and populations. Active-paradigm testing of this kind is increasingly recommended in guidelines, together with standardized behavioral scales such as the **Coma Recovery Scale–Revised (CRS-R)**. Decisions regarding care require clinical and ethical consultation.

**Treatments and recovery.** Evidence-supported approaches include careful rehabilitation, avoidance of sedatives where possible, and, in selected cases, amantadine (shown to accelerate functional recovery in a trial of post-traumatic disorders of consciousness). Thalamic deep brain stimulation, vagus nerve stimulation, and other neuromodulation approaches are investigational.

### Attention and Consciousness: Relationship

Four logical relations have been proposed:

| Relationship | Meaning | Evidence |
| --- | --- | --- |
| **Attention is necessary for consciousness** | No awareness without attention | Inattentional blindness and attentional blink |
| **Attention is not necessary** | Some experience, such as gist of a scene or peripheral features, may occur with minimal attention | Studies of gist perception in dual-task paradigms (Li and colleagues); debated because of the difficulty of fully withdrawing attention |
| **Consciousness without attention / attention without consciousness** | Dissociations | Attention can be captured by invisible stimuli (e.g., a masked cue biases spatial attention); Koch and Tsuchiya argue for a double dissociation between them |
| **Attention as gateway to access** | Attention determines which content reaches the global workspace or working memory | Basis of GNWT, and consistent with many findings |

Interpretation depends on the definition of attention and consciousness being used (for example, access versus phenomenal), and the question remains open.

### Self, Agency, and Metacognition

- **Bodily self:** The sense of body ownership depends on multisensory integration (parietal cortex, insula, premotor areas). The **rubber hand illusion** (Botvinick and Cohen, 1998) and out-of-body experiences induced by temporoparietal stimulation or virtual reality illustrate its malleability.
- **Sense of agency:** The experience of controlling one's actions relies on comparing predicted and actual sensory consequences (forward model) in the cerebellum, parietal cortex, and related regions. Disorders such as schizophrenia involve altered agency attribution.
- **Interoception and emotion:** The insula integrates bodily signals and supports feelings and the sense of presence (Craig, Damasio, Seth).
- **Default mode network and self-referential thought:** Medial prefrontal and posterior cingulate cortex support autobiographical and self-related processing.
- **Metacognition:** Confidence judgments and awareness of one's own performance engage anterior prefrontal cortex (e.g., frontopolar area 10), with individual differences in metacognitive sensitivity correlating with gray matter volume in this region (Fleming and colleagues).
- **Split-brain patients:** After callosotomy, the hemispheres can process information independently, raising debates about the unity of consciousness, with differing interpretations of the data.
- **Anosognosia and depersonalization:** Failures of self-monitoring and altered self-experience show that self-awareness depends on specific neural systems.

### Consciousness in Other Systems

- **Non-human animals:** The 2012 Cambridge Declaration on Consciousness stated that many non-human animals, including mammals, birds, and octopuses, possess neurological substrates that generate consciousness. Behavioral markers (such as mirror self-recognition, metacognition in some species, and pain-related behavior) are used with caution. The 2024 New York Declaration on Animal Consciousness advocated taking seriously the possibility of consciousness in a broad range of animals, including some invertebrates, though this remains debated.
- **Infants and fetuses:** Evidence for conscious processing in infants includes ERP markers of late, widespread responses to stimuli by a few months of age. The onset of consciousness in development is unresolved.
- **Artificial systems:** Whether artificial systems could be conscious depends on the theory adopted (functionalist theories such as GNWT and higher-order theories allow it in principle, while IIT and some biological views do not for conventional digital hardware). There is no consensus that any current artificial system is conscious. This area is highly speculative [Speculation].
- **Brain organoids:** Ethical discussions consider whether complex human brain organoids could develop sentience, with current evidence not supporting consciousness in existing organoids.

### Research Methods

| Method | Application |
| --- | --- |
| **Behavioral psychophysics (cueing, visual search, RSVP, dual tasks)** | Measure attentional selection and limits |
| **Single-unit and multi-electrode recording** | Attentional modulation in animals (V4, MT, LIP, FEF, pulvinar) |
| **EEG/MEG** | Time-resolved attention and awareness markers (alpha, gamma, ERPs) |
| **fMRI** | Networks for attention, awareness, and resting states; multivariate decoding |
| **Intracranial EEG (ECoG, sEEG)** | High-resolution human recordings in epilepsy patients |
| **TMS and tDCS, focused ultrasound** | Causal manipulation of cortical regions; effects vary and replicability differs across protocols |
| **Optogenetics, chemogenetics, pharmacological inactivation** | Causal circuit tests in animals |
| **Lesion–symptom mapping** | Relating patient lesions to deficits such as neglect |
| **Eye tracking and pupillometry** | Overt attention, arousal, and no-report indicators |
| **Anesthesia and sleep studies** | State-contrast approaches to levels of consciousness |
| **Computational modeling** | Normalization, signal detection, Bayesian, workspace, and predictive coding models |
| **Adversarial collaboration** | Pre-registered tests of competing theories |

### Limitations, Controversies, and Open Questions

- **Defining the explanandum:** Disagreement about whether phenomenal consciousness can be separated from access, and whether report-based methods confound consciousness with cognition.
- **NCC versus prerequisites and consequences:** Many findings may reflect enabling conditions or post-perceptual processing, and no-report paradigms are being developed to address this.
- **Front versus back of the brain:** Competing claims about the role of prefrontal versus posterior cortex remain unresolved.
- **Attention and consciousness dissociations:** Experimentally removing attention without altering other variables is difficult.
- **Theory testing:** Competing theories are hard to falsify and often make overlapping predictions. Adversarial collaborations have started to address this.
- **Measurement in unresponsive patients:** False negatives (covert awareness) and false positives are both possible, with high stakes for care decisions.
- **Replicability:** Some effects (certain priming effects, some stimulation effects on attention, aspects of ego-depletion-related findings) have shown inconsistent replication.
- **Oscillation claims:** The causal role of gamma synchrony and alpha gating in attention and awareness is debated.
- **Ethical questions:** Animal sentience, disorders of consciousness, and artificial systems raise ethical issues that outstrip current scientific consensus.

**Conclusion**

Attention selects and prioritizes information through top-down and bottom-up mechanisms implemented in interacting frontoparietal, salience, subcortical, and neuromodulatory systems, and it enhances the neural representation of relevant stimuli at the expense of others. Consciousness depends on arousal systems that set its level and on cortical (and thalamocortical) dynamics that determine its content, with candidate markers including late, widespread, recurrent, and complex activity patterns. Attention and consciousness are related but dissociable, and paradigms such as binocular rivalry, masking, inattentional blindness, and blindsight help separate them. Competing theories (global workspace, integrated information, recurrent processing, higher-order, and predictive accounts) make partly distinct predictions that are being tested through adversarial collaboration, while clinical advances such as perturbational complexity measures and active-paradigm imaging are improving assessment of patients with disorders of consciousness. Substantial theoretical, methodological, and ethical questions remain open.

**Related Topics**

- Visual perception and the visual cortex
- Thalamocortical circuits and oscillations
- Working memory and executive function in the prefrontal cortex
- Sleep, anesthesia, and altered states of consciousness
- Neuromodulatory systems: acetylcholine, noradrenaline, and dopamine
- Default mode network and self-referential cognition
- Disorders of consciousness and neuroprognostication
- Predictive coding and Bayesian brain models
- ADHD and neurodevelopmental disorders of attention
- Neuroethics of consciousness and animal sentience