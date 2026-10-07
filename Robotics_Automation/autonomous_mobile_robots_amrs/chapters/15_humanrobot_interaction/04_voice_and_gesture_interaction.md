## Voice and Gesture Interaction


### Overview

**Voice interaction** lets a person command or query an Autonomous Mobile Robot (AMR) by speaking. **Gesture interaction** lets them do the same with body, arm, or hand movements. Both are hands-free, need no training on a screen, and work at a distance, which suits environments where people wear gloves, carry loads, or cannot stop to use a tablet.

Both are also unreliable in ways a button is not. Factory and warehouse noise masks speech. Occlusion, lighting, and protective clothing degrade vision. People say and do things that were never meant for the robot. Good design treats voice and gesture as **probabilistic, convenience-level input channels**. They are wrapped in confidence gating, confirmation, authorization, and feedback, and they are never trusted to perform safety functions.

The interaction has three parts:

1. **Perceive** the person's speech or motion and decide whether it was addressed to this robot.
2. **Interpret** it into a structured command (intent plus parameters), with a calibrated confidence.
3. **Respond** safely and legibly: execute, confirm, ask for clarification, or decline, and tell the person which one happened.

**Key Points**

- Voice and gesture complement each other. Speech carries *what to do*, and pointing carries *which thing or place*.
- Noise, distance, personal protective equipment (PPE), and occlusion dominate real-world error rates, so a good design starts from the acoustic and visual environment, not from the recognition model.
- Recognition confidence must drive behavior. Low-risk, motion-reducing requests can execute at lower confidence, and disruptive requests need read-back confirmation even at high confidence.
- Avoid the **Midas touch problem**, where everything the person says or does is treated as a command, with explicit engagement (push-to-talk, wake word, attention gating) and addressee detection.
- Voice and gesture are not safety functions. Emergency stop, personnel detection, and protective stopping remain hardwired or safety-rated and independent of this pipeline. Verify applicable standards (for example ISO 13850, ISO 13849-1, ISO 3691-4, ANSI/A3 R15.08).
- Microphones and cameras collect personal data, so plan privacy, retention, and legal review early.

### Where Voice and Gesture Fit

| User | Typical requests | Main constraints |
| --- | --- | --- |
| Trained operator | Pause, resume, follow me, go to a station, cancel a mission | Gloves, PPE, noise, hands full |
| Bystander (untrained) | "Wait," "excuse me," "come here," "stop" | No setup or training, must be immediately obvious |
| Maintenance technician | Hands-free status queries and service prompts | Precise wording, noise, need for authentication |
| Visitor or patient (hospital, retail) | Simple requests and help | Diverse accents, ages, abilities, and privacy expectations |

| Situation | Better primary modality | Reason |
| --- | --- | --- |
| Loud hall, robot in line of sight, short range | Gesture | Not affected by acoustic noise |
| Hands busy, camera view blocked, quiet enough | Voice | Not affected by occlusion |
| Identifying a specific pallet, door, or floor spot | Gesture (pointing) plus voice | Pointing supplies the referent, speech supplies the action |
| Long or complex instruction | Voice, screen, or handheld app | Gestures have small vocabularies |
| Far away (many meters) | Neither | Use a fleet dashboard or handheld device |
| Hazard or imminent danger | Neither | Use emergency stop and safety-rated protection |

### Interaction Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 345" width="100%" role="img">
<title>Voice and Gesture Interaction Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="900" height="345" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Voice and Gesture Interaction Pipeline (svg_diagram)</text>
<rect x="15" y="55" width="150" height="205" rx="8" fill="#f3eafb" stroke="#7a4fa3" stroke-width="2" />
<text x="90" y="120" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Person</text>
<text x="90" y="145" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">speaks, points,</text>
<text x="90" y="163" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">gestures; listens</text>
<text x="90" y="181" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">and watches</text>
<rect x="195" y="55" width="150" height="90" rx="8" fill="#eaf2fb" stroke="#3b6ea5" stroke-width="2" />
<text x="270" y="83" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Audio front end</text>
<text x="270" y="105" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">mic array, AEC,</text>
<text x="270" y="123" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">beamforming, VAD</text>
<rect x="375" y="55" width="150" height="90" rx="8" fill="#eaf2fb" stroke="#3b6ea5" stroke-width="2" />
<text x="450" y="83" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">ASR and NLU</text>
<text x="450" y="105" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">transcript, intent,</text>
<text x="450" y="123" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">confidence</text>
<rect x="195" y="170" width="150" height="90" rx="8" fill="#eaf7ee" stroke="#3d8b57" stroke-width="2" />
<text x="270" y="198" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Sensing and pose</text>
<text x="270" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">camera or depth,</text>
<text x="270" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">tracks and keypoints</text>
<rect x="375" y="170" width="150" height="90" rx="8" fill="#eaf7ee" stroke="#3d8b57" stroke-width="2" />
<text x="450" y="198" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Gesture events</text>
<text x="450" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">classifier and</text>
<text x="450" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">temporal filter</text>
<rect x="555" y="55" width="150" height="205" rx="8" fill="#fff4e0" stroke="#c98a1b" stroke-width="2" />
<text x="630" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Fusion and policy</text>
<text x="630" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">addressee check</text>
<text x="630" y="132" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">reference resolution</text>
<text x="630" y="152" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">authorization</text>
<text x="630" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">confirmation gating</text>
<text x="630" y="192" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">conflict: stop wins</text>
<rect x="735" y="55" width="150" height="205" rx="8" fill="#f0f0f0" stroke="#666666" stroke-width="2" />
<text x="810" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Robot response</text>
<text x="810" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">mission or motion</text>
<text x="810" y="132" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">lights and sound</text>
<text x="810" y="152" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">read-back, display</text>
<text x="810" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">safety layer can</text>
<text x="810" y="192" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">always override</text>
<line x1="165" y1="100" x2="193" y2="100" stroke="#555555" stroke-width="2" marker-end="url(#vgArr)" />
<line x1="345" y1="100" x2="373" y2="100" stroke="#555555" stroke-width="2" marker-end="url(#vgArr)" />
<line x1="525" y1="100" x2="553" y2="100" stroke="#555555" stroke-width="2" marker-end="url(#vgArr)" />
<line x1="165" y1="215" x2="193" y2="215" stroke="#555555" stroke-width="2" marker-end="url(#vgArr)" />
<line x1="345" y1="215" x2="373" y2="215" stroke="#555555" stroke-width="2" marker-end="url(#vgArr)" />
<line x1="525" y1="215" x2="553" y2="215" stroke="#555555" stroke-width="2" marker-end="url(#vgArr)" />
<line x1="705" y1="157" x2="733" y2="157" stroke="#555555" stroke-width="2" marker-end="url(#vgArr)" />
<path d="M810,260 L810,292 L90,292 L90,262" fill="none" stroke="#555555" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#vgArr)" />
<text x="450" y="312" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Feedback to the person: acknowledgement, read-back, and state cues</text>
<text x="450" y="334" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Voice and gesture are convenience channels. Safety-rated stops remain independent of this pipeline.</text>
</svg>

Two parallel recognition paths converge in a fusion and policy stage. That stage decides whether the input was addressed to this robot, resolves references such as "there," checks authorization, and gates execution by confidence and effect. Keeping the policy stage separate from the recognizers lets it enforce one consistent rule set however the command arrived.

```mermaid
flowchart TD
    A["Speech or gesture event"] --> B{"Addressed to this robot?"}
    B -->|"no"| Z["Ignore"]
    B -->|"yes"| C["Parse to intent and slots"]
    C --> D{"Known intent and slots complete?"}
    D -->|"unknown"| R1["Reject with explanation"]
    D -->|"slots missing"| R2["Ask for the missing slot"]
    D -->|"yes"| E{"Authorized, or a motion-reducing request?"}
    E -->|"no"| R3["Decline and suggest an alternative"]
    E -->|"yes"| F{"Effect class and confidence"}
    F -->|"reduces motion, above low threshold"| X["Execute now"]
    F -->|"reversible, high confidence"| X
    F -->|"reversible, medium confidence"| K["Read back and wait for confirm"]
    F -->|"disruptive"| K
    F -->|"confidence too low"| R2
    K -->|"confirmed within timeout"| X
    K -->|"no answer or cancelled"| Z2["Abort and report"]
    X --> G["Send request to mission manager, safety layer stays active"]
    G --> H["Acknowledge with lights, sound, or speech"]
```

**Latency budget.** The delay between the end of a person's action and the robot's acknowledgement is the sum of every stage:

$$t_{ack} = t_{capture} + t_{endpoint} + t_{ASR} + t_{NLU} + t_{policy} + t_{render}$$

People tend to perceive delays of around a second or more as unresponsiveness [Inference: verify with user testing]. A common mitigation is a fast **acknowledgement cue** (a light or earcon meaning "heard you") within a few hundred milliseconds, followed by the full response when processing finishes.

### Voice Interaction

#### Acoustic Environment and Constraints

Voice performance depends first on the signal-to-noise ratio (SNR) at the microphone. Constraints specific to AMR deployments:

- **Ambient noise:** conveyors, forklifts, HVAC, and other robots produce broadband and impulsive noise.
- **Ego-noise:** the robot's own motors, fans, wheels, and speakers contaminate its microphones, and the noise changes with speed.
- **Distance:** speech level falls with distance, while noise usually does not.
- **Reverberation:** hard surfaces smear speech in time and reduce recognition accuracy.
- **PPE:** ear defenders change how loudly people speak and how well they hear replies. Masks and respirators muffle speech.
- **Speaker variety:** accents, dialects, code-switching between languages, and non-native speech.

In a free field, sound level falls by 6 dB per doubling of distance. For a talker producing a level $L_{s,1m}$ at 1 m and steady noise at $L_n$, the SNR at distance $d$ is approximately

$$SNR(d) = L_{s,1m} - 20\log_{10}(d) - L_n$$

**Example**

Assume a raised-voice speech level of 65 dB(A) at 1 m and 70 dB(A) of steady noise. These numbers are illustrative [Inference: real rooms are reverberant and levels vary]:

| Talker distance | SNR at the robot microphone |
| --- | --- |
| 1 m | -5.0 dB |
| 2 m | -11.0 dB |
| 3 m | -14.5 dB |
| 5 m | -19.0 dB |
| 0.05 m (headset or handheld microphone) | +21.0 dB |

Close-talk microphones gain about 26 dB over a 1 m position, because $20\log_{10}(1/0.05)\approx 26$ dB. This is why noisy sites often rely on push-to-talk handhelds, wearable or headset microphones, or badge microphones, and do not depend on far-field pickup by the robot alone.

#### Audio Front End

The **audio front end** cleans the microphone signal before recognition.

- **Acoustic echo cancellation (AEC)** removes the robot's own speech and alert sounds from the microphone input. It is required for **barge-in**, where the user speaks while the robot is talking.
- **Beamforming** uses a microphone array to favor sound from one direction. A delay-and-sum beamformer over $M$ microphones is

$$y(t) = \frac{1}{M}\sum_{m=1}^{M} x_m(t - \tau_m)$$

where $x_m$ is the signal at microphone $m$ and $\tau_m$ the steering delay. For spatially uncorrelated noise the ideal SNR gain is $10\log_{10}M$ dB (about 6.0 dB for 4 microphones and 9.0 dB for 8). Real ambient noise is partly correlated, so actual gains are lower [Inference].

- **Noise suppression and dereverberation** can help recognition, but aggressive suppression can distort speech and hurt a downstream recognizer trained on natural audio. Evaluate the whole chain on real data.
- **Voice activity detection (VAD)** decides when speech is present and when an utterance has ended (**endpointing**). Short timeouts cut people off mid-sentence, and long ones add latency.
- **Ego-noise handling:** use motor-speed reference signals to inform noise suppression, mount microphones away from fans and wheels, and consider a **stop-to-listen** behavior, where the robot slows or pauses briefly during a listening window.

**Direction of arrival (DOA).** For a pair of microphones spaced $d$ apart, a sound source produces an arrival-time difference $\tau$, and the bearing from broadside is

$$\theta = \arcsin\!\left(\frac{c\,\tau}{d}\right)$$

with speed of sound $c\approx 343$ m/s in air near 20 °C. DOA lets the robot turn toward the speaker, steer a beam, and associate speech with a tracked person on camera.

**Example**

```python
import math

C = 343.0     # speed of sound in air near 20 C, m/s


def doa_deg(tau_s: float, spacing_m: float) -> float:
    """Bearing from broadside for a two-microphone pair; tau = arrival-time difference."""
    x = max(-1.0, min(1.0, C * tau_s / spacing_m))
    return math.degrees(math.asin(x))


for tau_us in (-145.8, 0.0, 72.9, 145.8, 300.0):
    print(f"tau={tau_us:7.1f} us -> {doa_deg(tau_us * 1e-6, 0.10):6.1f} deg")

fs, d = 16000, 0.10
print(f"one sample = {1e6 / fs:.1f} us; max lag = {d / C * fs:.2f} samples")
print(f"broadside resolution ~ {math.degrees(C / (fs * d)):.1f} deg per sample")
```

**Output**

```text
tau= -145.8 us ->  -30.0 deg
tau=    0.0 us ->    0.0 deg
tau=   72.9 us ->   14.5 deg
tau=  145.8 us ->   30.0 deg
tau=  300.0 us ->   90.0 deg
one sample = 62.5 us; max lag = 4.66 samples
broadside resolution ~ 12.3 deg per sample
```

The last row shows the clamp: a delay of 300 µs exceeds the physical maximum $d/c\approx 291.5$ µs for this spacing, so the estimate saturates at 90°. The last two lines show why small arrays with modest sampling rates give coarse angles when delays are quantized to whole samples. Practical systems interpolate the correlation peak, use larger arrays, or combine DOA with camera-based person tracking.

#### Activation and Engagement

The robot must know when speech is meant for it. Always-listening designs invite accidental commands from every conversation nearby.

| Method | How it works | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Push-to-talk | A button on the robot, handheld, or wearable opens the microphone | Lowest false activation, works in noise | Needs a free hand and proximity |
| Wake word | A keyword spotter listens continuously for a phrase | Hands-free | False accepts and rejects, and collisions when several robots share a phrase |
| Proximity and attention gating | Listen only when a person is within a radius and facing the robot | Strong evidence of addressing | Needs a camera or depth sensing, and is ambiguous in crowds |
| Wearable or badge trigger | Button or motion on a worn device | Authenticated, private, quiet | Requires the device to be carried and charged |
| Engagement gesture | Wave or raised hand starts a listening window | Silent, visible | Needs line of sight, and the Midas touch risk |

A wake word's **false accepts per hour (FA/h)** matter more in a fleet than in a single-device setting. If each robot has an FA/h of 0.05 and operates 16 hours per day across 50 robots, the expected number of unintended activations per day is $0.05 \times 16 \times 50 = 40$. Set the operating point using the false-activation rate you can tolerate, and prefer a design whose activation always triggers a low-consequence state, such as listening, and never an action.

With multiple robots in earshot, use a unique robot identifier ("robot seven") or direction and gaze cues to select one, and ignore commands that name a different robot.

#### Automatic Speech Recognition

**Automatic speech recognition (ASR)** converts audio to text. Options fall into a few families:

| Approach | Notes |
| --- | --- |
| Keyword or closed-grammar recognizers | Recognize a small fixed vocabulary or finite-state grammar, giving high accuracy in noise and low compute, but reject nothing gracefully unless a rejection model is added |
| Streaming open-vocabulary models (for example Kaldi-based and toolkit-based streaming recognizers) | Low latency, moderate compute, flexible wording |
| Large offline-style models (for example Whisper-family models) | Strong accuracy on diverse speech, commonly wrapped with chunking for near-real-time use, and native streaming is not a built-in feature [Unverified: check current releases and wrappers] |
| Cloud ASR services | Strong accuracy and language coverage, but adds network latency, a connectivity dependency, cost, and privacy considerations |

Edge (on-robot) recognition reduces latency and keeps audio local and works offline. Cloud recognition can be more accurate but makes voice control depend on the network. Many deployments use a hybrid, with a small on-device recognizer for a core command set and an optional cloud path for richer requests [Inference]. Library names, licenses, and APIs vary by version, so verify before committing.

**Word error rate (WER)** is the standard accuracy metric:

$$WER = \frac{S + D + I}{N}$$

where $S$, $D$, and $I$ are substituted, deleted, and inserted words and $N$ is the number of words in the reference. WER can exceed 100% because of insertions. It treats every word as equally important, so evaluate **command-level** outcomes (correct intent and slots) in addition to WER. A 5% WER can still turn "robot seven" into "robot eleven."

**Example**

```python
def edit_distance(ref, hyp):
    prev = list(range(len(hyp) + 1))
    for i, r in enumerate(ref, 1):
        cur = [i]
        for j, h in enumerate(hyp, 1):
            cur.append(min(prev[j] + 1,                 # deletion
                           cur[j - 1] + 1,              # insertion
                           prev[j - 1] + (r != h)))     # substitution or match
        prev = cur
    return prev[-1]


def wer(reference: str, hypothesis: str):
    ref, hyp = reference.split(), hypothesis.split()
    d = edit_distance(ref, hyp)
    return d / len(ref), d, len(ref)


cases = [
    ("send robot seven to dock three", "send robot eleven to the dock three"),
    ("go to charger two", "go to charger two"),
    ("stop", ""),
    ("stop robot three", "robot three"),
]
for ref, hyp in cases:
    w, d, n = wer(ref, hyp)
    print(f"WER={w:.3f} (edits={d}, ref_words={n})  hyp='{hyp}'")
```

**Output**

```text
WER=0.333 (edits=2, ref_words=6)  hyp='send robot eleven to the dock three'
WER=0.000 (edits=0, ref_words=4)  hyp='go to charger two'
WER=1.000 (edits=1, ref_words=1)  hyp=''
WER=0.333 (edits=1, ref_words=3)  hyp='robot three'
```

The fourth case has the same WER as the first but a very different consequence: the deleted word was the command itself.

Practical considerations:

- **Calibrated confidence.** Raw recognizer scores are often over- or under-confident. Calibrate them on in-domain audio (for example with temperature scaling) so a stated 0.9 really means about 90% correct.
- **Constrained decoding** raises accuracy for a known command set but forces out-of-grammar speech onto the nearest valid command. Add a garbage or out-of-domain model, or use confidence gating, so that ordinary conversation is not executed as a command.
- **Confusable vocabulary.** Choose command words that are acoustically distinct and multi-syllabic ("pause" and "resume" instead of "go" and "no"), read digits distinctly, and design identifiers with confusion in mind (a robot named "amr-fifteen" is less confusable with "amr-fifty" if the site reads digits individually).
- **Domain adaptation.** Add site vocabulary (station names, product codes, robot IDs) using custom vocabularies, grammars, or fine-tuning, and evaluate on recordings from the real site.

#### Language Understanding and Command Design

**Natural language understanding (NLU)** maps a transcript to an **intent** (the action) and **slots** (its parameters). A well-designed command set is small, consistent, and learnable.

| Design choice | Guidance |
| --- | --- |
| Vocabulary | Start with a short core set (pause, resume, go to X, follow me, cancel, status) and add slowly |
| Grammar | Short, fixed word order beats free phrasing in noise: `<robot> <verb> <object>` |
| Identifiers | Use robot names or numbers that are easy to say and hard to confuse |
| Synonyms | Allow a few natural variants, but keep the intent set unambiguous |
| Multilingual sites | Support the languages actually used on the floor, and test code-switching |
| Negation and correction | Handle "no, cancel that" and "not dock three, dock four" explicitly |

**Using large language models (LLMs) for parsing.** An LLM can turn loose phrasing into structured commands, but it can also invent slots or misread ambiguous input. If one is used:

- Constrain its output to a **strict schema** and validate it against an allow-list of intents and known map entities.
- Never let free-form model text drive actuation directly.
- Treat the LLM as one component of the NLU stage, and keep the confidence gating, authorization, and confirmation policy in deterministic code.
- Guard against instructions embedded in speech or in retrieved context, and evaluate failure modes under adversarial and ambiguous inputs.

**Example**

A structured command message that carries provenance and the policy decision:

```json
{
  "utterance_id": "u-000317",
  "modalities": ["speech", "gesture"],
  "transcript": "go over there",
  "asr_confidence": 0.91,
  "intent": "goto",
  "slots": {
    "robot": "amr-07",
    "target": {"type": "floor_point", "frame": "map", "x": 12.4, "y": 3.1, "source": "pointing"}
  },
  "nlu_confidence": 0.95,
  "speaker": {"track_id": 14, "authorized_role": "supervisor", "bearing_deg": 32.0},
  "decision": "CONFIRM",
  "read_back": "Going to the marked spot near bay 3. Say confirm or cancel."
}
```

Logging both modalities, the raw confidences, and the decision supports later debugging, evaluation, and incident review.

#### Dialogue and Confirmation Policy

A **dialogue policy** decides what to do with a recognized command. The key insight is **asymmetric cost**: a wrongly executed "pause" costs little, but a wrongly executed "cancel all missions" or "go to dock three" can cost a lot.

| Effect class | Example | Policy |
| --- | --- | --- |
| Reduces motion | pause, wait, slow down | Low confidence threshold to execute, no authorization needed |
| Reversible | go to a station, resume | Execute at high confidence, confirm at medium, require authorization |
| Disruptive or hard to reverse | cancel a mission, clear a queue, change a zone | Always read back and confirm, and require authorization |

**Example**

This sketch combines missing-slot checks, authorization, and confidence gating. It uses the minimum of the ASR and NLU confidences, a conservative combination [Inference: other combination rules are possible]. The thresholds are placeholders to tune on real data.

```python
from dataclasses import dataclass, field


@dataclass(frozen=True)
class Intent:
    name: str
    slots: dict = field(default_factory=dict)
    asr_conf: float = 0.0
    nlu_conf: float = 0.0


EFFECT = {"pause": "reduces_motion", "goto": "reversible", "cancel_mission": "disruptive"}
REQUIRED = {"pause": ["robot"], "goto": ["robot", "target"], "cancel_mission": ["robot"]}
# effect -> (auto-execute threshold, confirm threshold); None disables that tier
POLICY = {"reduces_motion": (0.50, None), "reversible": (0.80, 0.55), "disruptive": (None, 0.75)}


def decide(it: Intent, authorized: bool) -> str:
    effect = EFFECT.get(it.name)
    if effect is None:
        return "REJECT:unknown_intent"
    if effect != "reduces_motion" and not authorized:
        return "REJECT:not_authorized"
    missing = [s for s in REQUIRED[it.name] if s not in it.slots]
    if missing:
        return "REPROMPT:missing=" + ",".join(missing)
    score = min(it.asr_conf, it.nlu_conf)
    execute_t, confirm_t = POLICY[effect]
    if execute_t is not None and score >= execute_t:
        return "EXECUTE"
    if confirm_t is not None and score >= confirm_t:
        return "CONFIRM"
    return "REPROMPT"


cases = [
    (Intent("pause", {"robot": "amr-07"}, 0.62, 0.90), False),
    (Intent("goto", {"robot": "amr-07", "target": "dock-3"}, 0.93, 0.95), True),
    (Intent("goto", {"robot": "amr-07", "target": "dock-3"}, 0.70, 0.95), True),
    (Intent("goto", {"robot": "amr-07"}, 0.95, 0.95), True),
    (Intent("cancel_mission", {"robot": "amr-07"}, 0.97, 0.98), True),
    (Intent("goto", {"robot": "amr-07", "target": "dock-3"}, 0.95, 0.95), False),
    (Intent("pause", {"robot": "amr-07"}, 0.30, 0.80), False),
    (Intent("dance", {}, 0.99, 0.99), True),
]
for i, (it, auth) in enumerate(cases, 1):
    print(f"{i}. {it.name:<15} -> {decide(it, auth)}")
```

**Output**

```text
1. pause           -> EXECUTE
2. goto            -> EXECUTE
3. goto            -> CONFIRM
4. goto            -> REPROMPT:missing=target
5. cancel_mission  -> CONFIRM
6. goto            -> REJECT:not_authorized
7. pause           -> REPROMPT
8. dance           -> REJECT:unknown_intent
```

Good dialogue practice:

- **Read back critical parameters** ("Sending robot seven to dock three. Confirm?"), and accept short confirmations.
- **Ask for one missing piece at a time** and keep prompts short.
- **Set timeouts** so an unanswered confirmation is aborted, not left pending and later executed by accident.
- **Allow easy cancellation** ("cancel," "stop") at any point.
- **Never repeat the same failed prompt more than once or twice.** Offer a different modality, such as the handheld or the fleet screen.

#### Speech Output

The robot's voice serves confirmations, questions, and explanations.

- Keep utterances **short and specific**, and put the key information first.
- **Adapt volume to ambient noise** within safe limits, and rely on visual cues when noise makes audio ineffective.
- Avoid sounds and phrasing that could be confused with **danger signals** or fire alarms (ISO 7731 and related guidance cover auditory danger signals in workplaces).
- Support the site's languages, and provide a text or visual equivalent for people who cannot hear the reply.
- Do not use speech as the only channel for anything important, since ear defenders and noise make it unreliable.

#### Speaker Authorization

Not everyone who can speak to a robot should be able to give every command.

- Tie authority to **role** (supervisor, technician, visitor) through role-based access control.
- Authenticate with something stronger than the voice alone: a badge, a phone or handheld session, or a login on the fleet system. Voice biometrics can be spoofed by recordings and synthetic speech, so treat them as a weak factor [Inference].
- Restrict unauthenticated bystanders to safe, low-consequence requests (pause, wait, yield).
- Consider an **authorization window**: a badge tap enables privileged voice commands for a short time, then expires.

### Gesture Interaction

#### Gesture Types and Vocabulary

| Type | Description | Example |
| --- | --- | --- |
| Static posture | A held pose | Raised open palm meaning stop |
| Dynamic gesture | A movement over time | Beckoning "come here," waving to get attention |
| Deictic (pointing) | Indicates a location or object | Pointing to a floor spot or pallet |
| Emblematic | A culturally learned sign | Thumbs up meaning confirm |
| Occupational signals | Standardized hand signals used for vehicles or cranes | Marshalling-style signals [Unverified: signals vary by industry, region, and standard, so confirm site rules] |

An illustrative vocabulary:

| Gesture | Meaning | Type | Main risk |
| --- | --- | --- | --- |
| Raised open palm, arm bent, held | Pause, wait | Static | Confused with a wave or a person shielding their face |
| Sustained wave | Get attention, start engagement | Dynamic | Waving at a colleague |
| Beckoning | Come to me | Dynamic | Ambiguous when the person is talking with hands |
| Pointing with extended arm | Referent for "go there" or "that one" | Deictic | Pointing error grows with distance |
| Thumbs up | Confirm | Emblematic | Meaning varies across cultures [Unverified: check local norms] |
| Crossed forearms | Cancel | Static | Occlusion and casual arm folding |

Vocabulary design rules:

- Keep the set **small** (a handful of gestures) and **distinct** in more than one dimension (pose, motion, and arm height).
- Prefer gestures that are **natural, brief, and unlikely to occur accidentally**.
- Consider **ergonomics.** Sustained mid-air gestures with raised arms tire people quickly, so keep holds short and hold positions near the body.
- Define gestures **per site** and teach them, since there is no universal AMR gesture standard.
- Provide a non-gesture alternative for people who cannot perform a gesture.

#### Sensing Options

| Sensor | Strengths | Limitations |
| --- | --- | --- |
| RGB camera with pose and hand-landmark models | Inexpensive, rich, runs on edge compute | Lighting, occlusion, viewpoint, PPE such as gloves and high-visibility clothing, and privacy concerns |
| Depth camera (stereo, structured light, time of flight) | Gives 3D pose, less sensitive to lighting for some types | Range and noise limits, and interference from sunlight or reflective surfaces for some technologies |
| Millimeter-wave radar | Works in dark and dust, less visually identifying | Low resolution, needs specialized models |
| 2D or 3D LiDAR on the robot | Already present, good for person detection and tracking | Too coarse for hand gestures |
| Wearables (IMU bands, smartwatches, gloves) | Precise, works out of view | Must be worn, charged, and accepted by workers |
| Fixed infrastructure cameras | Wide coverage | Calibration, network latency, and privacy |

**Resolution and range.** A hand of physical height $H$ at distance $Z$ from a camera with focal length $f_{px}$ (in pixels) appears

$$h_{px} = \frac{f_{px}\,H}{Z}$$

pixels tall. With $f_{px}=600$ and a 0.20 m hand, that is 60 px at 2 m but only 24 px at 5 m. Hand-landmark models need enough pixels on the hand, and the minimum varies by model [Inference: test range empirically]. Large arm-scale gestures remain recognizable farther out than finger-level ones, which is one reason gesture vocabularies for mobile robots favor whole-arm signals.

#### Recognition Pipeline

1. **Person detection and tracking** assigns a stable identifier to each person, which matters for multi-person scenes.
2. **Pose estimation** produces 2D or 3D skeleton keypoints (body, and hands if resolution allows). Examples of open toolkits include MediaPipe, OpenPose, and MMPose [Unverified: features and licenses vary by version].
3. **Feature extraction** normalizes keypoints so they do not depend on distance or body size, for example dividing by shoulder width:

$$\hat{p}_i = \frac{p_i - p_{root}}{\lVert p_{shoulder,L} - p_{shoulder,R}\rVert}$$

and then computes joint angles, relative positions (wrist above shoulder), and velocities.

4. **Classification** can be rule-based (geometric conditions, fast and explainable but brittle), classical machine learning on features, or sequence models (temporal convolutional networks, recurrent networks, spatio-temporal graph convolutional networks, transformers) for dynamic gestures.

5. **Temporal filtering** requires a gesture to persist for a minimum time and confidence before it counts, which suppresses flicker and accidental motion.

6. **Addressee check** verifies that the gesture is aimed at this robot, using proximity, body orientation, gaze, or an explicit engagement gesture.

Training and evaluation data must reflect the real deployment: the site's PPE, lighting, camera height, viewing angles, distances, and a range of body sizes. Public action and gesture datasets can help pre-training, but they rarely cover industrial conditions [Inference], and their licenses need checking.

#### Pointing and Deixis

Pointing lets a person indicate a location without describing it. A simple geometric model casts a ray from the elbow through the wrist and intersects it with the floor plane ($z=0$). With elbow $e$ and wrist $w$ (meters, $z$ up), the ray is $p(t) = w + t\,(w - e)$, and it reaches the floor when

$$t = \frac{-w_z}{w_z - e_z}, \qquad w_z - e_z < 0$$

Human pointing is imprecise, with errors of several degrees being typical [Inference: measure with your users]. A cross-range error of angle $\delta$ at range $r$ is roughly $r\tan\delta$, and the along-range error is larger when the ray meets the floor at a shallow angle. For that reason, **snap** raw pointing results to the nearest semantic entity in the map (a station, a bay, a pallet position) within a tolerance, and confirm the choice with the person.

**Example**

```python
import math


def pointing_target(elbow, wrist, max_range_m=8.0, sigma_deg=5.0):
    """Intersect the elbow-to-wrist ray with the floor plane z=0 (z up, meters)."""
    dx, dy, dz = (wrist[i] - elbow[i] for i in range(3))
    if wrist[2] <= 0 or dz >= 0:
        return None, "ray does not reach the floor"
    t = -wrist[2] / dz
    tx, ty = wrist[0] + t * dx, wrist[1] + t * dy
    rng = math.hypot(tx - wrist[0], ty - wrist[1])
    if rng > max_range_m:
        return None, f"out of range ({rng:.1f} m)"
    lateral = rng * math.tan(math.radians(sigma_deg))
    return (tx, ty), f"range={rng:.2f} m, lateral_err~{lateral:.2f} m"


cases = [
    ((1.0, 0.0, 1.20), (1.3, 0.0, 1.10)),
    ((0.5, 0.2, 1.30), (0.7, 0.5, 1.15)),
    ((1.0, 0.0, 1.00), (1.2, 0.0, 1.10)),
    ((1.0, 0.0, 1.20), (1.3, 0.0, 1.19)),
]
for elbow, wrist in cases:
    tgt, info = pointing_target(elbow, wrist)
    if tgt is None:
        print(f"no target: {info}")
    else:
        print(f"target=({tgt[0]:.2f}, {tgt[1]:.2f})  {info}")
```

**Output**

```text
target=(4.60, 0.00)  range=3.30 m, lateral_err~0.29 m
target=(2.23, 2.80)  range=2.76 m, lateral_err~0.24 m
no target: ray does not reach the floor
no target: out of range (35.7 m)
```

The third case points upward and the fourth is almost horizontal, so small keypoint noise would move the floor intersection by tens of meters. Rejecting shallow and upward rays, and capping the range, prevents wild targets. The printed lateral error is a cross-range estimate only.

#### Temporal Filtering and the Midas Touch Problem

The **Midas touch problem** is that a system that reacts to every movement will react to movements that were never commands. A person stretching, waving to a colleague, or reaching for a load can look like a gesture for a few frames. Countermeasures:

- **Dwell (hold) time:** require the gesture to persist for a minimum duration.
- **Confidence threshold:** ignore low-confidence frames.
- **Gap tolerance:** allow brief dropouts without resetting, but reset on sustained loss.
- **Cooldown:** suppress repeated triggers for a short time after a confirmed gesture.
- **Engagement first:** require an attention gesture, wake word, or push-to-talk before commands are accepted.
- **Addressee check:** ignore gestures directed elsewhere.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Candidate: gesture seen with high confidence
    Candidate --> Idle: gap longer than max gap
    Candidate --> Confirmed: held for the hold time
    Confirmed --> Cooldown: emit command
    Cooldown --> Idle: cooldown elapsed
```

**Example**

The gate below implements dwell, confidence, gap tolerance, and cooldown using integer milliseconds to avoid floating-point timing surprises:

```python
class HoldGate:
    """Confirms a static gesture only after it is held; resets on sustained loss."""

    def __init__(self, target="STOP", hold_ms=1000, min_conf=0.80,
                 max_gap_ms=200, cooldown_ms=2000):
        self.target, self.hold_ms, self.min_conf = target, hold_ms, min_conf
        self.max_gap_ms, self.cooldown_ms = max_gap_ms, cooldown_ms
        self.start_ms = None
        self.last_good_ms = None
        self.locked_until_ms = -1

    def update(self, t_ms: int, label: str, conf: float) -> bool:
        if t_ms < self.locked_until_ms:
            return False
        if label == self.target and conf >= self.min_conf:
            if self.start_ms is None:
                self.start_ms = t_ms
            self.last_good_ms = t_ms
            if t_ms - self.start_ms >= self.hold_ms:
                self.start_ms = None
                self.locked_until_ms = t_ms + self.cooldown_ms
                return True
        elif self.start_ms is not None and t_ms - self.last_good_ms > self.max_gap_ms:
            self.start_ms = None
        return False


# 10 Hz classifier output: a short burst, a lost stretch, then a sustained hold
frames = ([("STOP", 0.92)] * 5 + [("NONE", 0.40)] * 3
          + [("STOP", 0.92)] * 13 + [("NONE", 0.30)] * 2)
gate = HoldGate()
hits = [k * 100 for k, (lab, conf) in enumerate(frames) if gate.update(k * 100, lab, conf)]
for t in hits:
    print(f"STOP gesture confirmed at t={t} ms")
print(f"frames processed: {len(frames)}, confirmations: {len(hits)}")
```

**Output**

```text
STOP gesture confirmed at t=1800 ms
frames processed: 23, confirmations: 1
```

The first half-second burst is ignored because it was not held long enough and then the gap exceeded the tolerance. The second, sustained hold confirms after one second. The dwell time is deliberate latency, which is one reason gesture recognition cannot serve as an emergency stop.

### Multimodal Fusion

**Multimodal fusion** combines voice and gesture into one command. The classic case is deixis: the speech says "go there" or "take *that* one," and the pointing gesture supplies the referent.

- **Late fusion** runs separate recognizers and merges their outputs at the intent level. It is modular and the most common approach in practice.
- **Early or joint fusion** feeds both signals to a single model. It can exploit correlations but needs more joint training data.

Design points:

- **Temporal alignment.** A pointing gesture and the words that refer to it must fall within a short window. Choose the window from observation, and expect gestures to often start slightly before the referring word [Inference: typical offsets vary by person and language, so calibrate on data].
- **Association.** Match the sound direction to a tracked person, so that speech and pointing from different people are not merged.
- **Probabilistic combination.** Under a conditional-independence assumption, the posterior over a command $c$ given audio evidence $a$ and gesture evidence $g$ is

$$P(c\mid a,g) \propto P(c)\,P(a\mid c)\,P(g\mid c)$$

The independence assumption often fails in practice, since noise or crowding can degrade both channels at once, so treat it as a starting point [Inference].

- **Asymmetric conflict resolution.** If one channel asks for a stop or pause and another asks for motion, **the motion-reducing request wins** until the conflict is cleared. This mirrors the cost asymmetry in the dialogue policy.
- **Fallback.** When one modality is unavailable (noise masks speech, or a person is out of view), the other channel should still work for a reduced set of commands, and the robot should say which channel is degraded.

### Feedback and Grounding

People will only trust voice and gesture control if they can tell what the robot heard and what it will do. **Robot-to-human communication signals** are the lights, sounds, motion cues, and messages that a robot emits to show its state and intent. They play four roles in this interaction:

1. **Show listening state.** A visible cue when the microphone is active, and a different cue when it is not, so people know when they can speak.
2. **Acknowledge quickly.** A short light or earcon when input is recognized.
3. **Read back and confirm.** Display or speak the interpreted command for anything consequential, and show the resolved target for pointing (for example by projecting a marker on the floor or highlighting a station on a screen).
4. **Explain refusals.** "I cannot do that. Please use the handheld," which is better than silence.

Additional practices:

- Make **cancel** obvious and always available.
- Use **consistent** signals across robots, sites, and software versions.
- Ensure **feedback is truthful.** Do not show "I see you" or "listening" unless the sensing pipeline is actually active and healthy.
- Consider **people who cannot hear or see well**, and provide alternative channels.

### Safety, Security, and Privacy

**Not safety functions.** Speech and gesture recognition are statistical and can fail silently. They must not be relied on to prevent injury:

- Emergency stop must be a **physical, hardwired or safety-rated** control (see ISO 13850 and the applicable product standard).
- Personnel detection and protective stopping must come from safety-rated sensing and controllers, independent of voice and gesture (see ISO 13849-1 and ISO 3691-4 or ANSI/A3 R15.08).
- A voice or gesture "stop" is a **convenience pause** with recognition latency and non-zero miss probability. It should never be the only way to stop the robot.
- Voice or gesture commands that increase motion should require that the safety layer independently confirms the area is clear, and they must not be able to disable or reconfigure safety functions.

**Security threats.**

- **Replay and synthetic speech:** recordings or voice cloning can impersonate an authorized speaker.
- **Inaudible or hidden commands:** research has shown that ultrasonic and adversarially crafted audio can trigger some voice assistants (for example the DolphinAttack line of work) [Unverified: susceptibility depends on the microphone hardware and the recognizer].
- **Unintended audio sources:** public-address announcements, radios, and videos can contain command phrases.
- **Gesture spoofing:** images or video shown to a camera, or deliberate mimicry to manipulate the robot.
- **Prompt injection into LLM-based parsers** through spoken content.

Mitigations include limiting command authority by role, requiring a second factor (badge or device) for privileged actions, rate limiting, logging with audit trails, allow-listed intents, confirmation for consequential actions, and cybersecurity practice such as IEC 62443 for the wider system (verify applicability).

**Privacy and data protection.**

- Microphones and cameras can capture conversations and identifiable people. Notify workers and visitors, and involve legal, works-council, and data-protection stakeholders where applicable.
- **Process on the robot where possible**, and keep only what is needed. Storing skeleton keypoints or transcripts of accepted commands is less intrusive than storing raw audio and video.
- Show a **clear indicator** when recording or streaming is active.
- Define **retention and access rules** for logs used to improve recognition.
- **Voiceprints and other biometric identifiers** are regulated in some jurisdictions (for example under the EU's GDPR and some US state laws such as Illinois's BIPA) [Unverified: confirm legal applicability with counsel].

### System Integration

In a ROS 2-style system, the pipeline is typically split into separate nodes so each can be tested, replaced, and monitored:

| Node | Input | Output |
| --- | --- | --- |
| Audio capture | Microphone hardware | Audio frames |
| Front end | Audio frames, robot motion state | Enhanced audio, DOA estimate |
| VAD and activation | Enhanced audio | Speech segments, wake events |
| ASR | Speech segments | Transcripts with confidence |
| NLU | Transcripts | Intents and slots with confidence |
| Person tracker and pose | Camera or depth data | Tracked people and skeletons |
| Gesture recognizer | Skeletons | Gesture events with confidence |
| Fusion and policy | Intents, gestures, tracks, user roles | Command decisions |
| Mission manager | Approved commands | Navigation goals and task changes |
| Feedback | Decisions and state | Lights, audio, display |

Integration notes:

- Use **synchronized timestamps** across audio, video, and robot state so that fusion windows and DOA-to-person association are meaningful.
- Use sensor-appropriate quality-of-service for streams and reliable delivery for command and decision messages. Message definitions and package choices vary by project and distribution.
- The fusion and policy node should send requests to the **mission manager**, never to motor drivers, so the safety layer and traffic management always sit between a spoken or gestured command and motion.
- Monitor the pipeline's **health**: microphone dropouts, camera failures, and high latency should switch the feedback state to "voice unavailable" or "gestures unavailable," not leave the robot appearing to listen when it is not.
- Version the command vocabulary, gesture set, and confidence thresholds together, and record which version was active for every logged decision.

### Evaluation

Evaluate with the people, PPE, noise, and lighting of the real site.

| Metric | What it tells you |
| --- | --- |
| WER and command success rate | Recognition quality, and whether the right intent and slots were extracted |
| Intent accuracy and slot F1 | NLU quality |
| False accept rate per hour | Unintended activations, which scale with fleet size |
| False reject rate | Missed commands, which drives frustration and workarounds |
| Gesture precision and recall per class, and confusion matrix | Which gestures are mistaken for each other |
| Detection range and angle coverage | Where the interaction works |
| Acknowledgement latency, and end-to-end task time | Responsiveness |
| Confirmation and correction rate | How often the policy asks or the user repairs errors |
| Workload and usability (NASA-TLX, SUS) | Subjective effort and satisfaction |

Test matrix dimensions: noise level and type, talker distance and orientation, accents and languages, ear defenders and masks, gloves and high-visibility clothing, lighting and glare, occlusion by loads, multiple people and simultaneous speakers, and robot motion state (stationary, moving, turning). Include **negative tests**: conversations near the robot, people gesturing to each other, and radio or public-address audio, to measure false activations.

Report proportions such as command success with confidence intervals, and use a sample large enough to support the claim being made. Follow human-centered design practice (ISO 9241-210) and usability definitions (ISO 9241-11), and repeat evaluation after any change to the microphone, camera, model, vocabulary, or thresholds.

### Design Guidelines

1. **Start from the environment.** Measure noise, distances, lighting, and PPE first, and choose sensors and modalities accordingly.
2. **Provide more than one way in.** Offer voice, gesture, and a non-contact fallback (handheld or dashboard), so no single failure locks people out.
3. **Keep vocabularies small and distinct**, and teach them with the same words and signals across the fleet.
4. **Require explicit engagement**, and detect who is being addressed.
5. **Gate by effect and confidence.** Low-risk, motion-reducing actions are easy, and disruptive ones need confirmation and authorization.
6. **Confirm what matters**, especially numbers, targets, and irreversible actions.
7. **Give fast, truthful feedback** about listening state, understanding, and refusal.
8. **Resolve conflicts toward less motion.**
9. **Keep safety separate and hardwired.**
10. **Design for privacy from the start**, with on-device processing, minimal retention, and clear indicators.

### Common Pitfalls

- **Treating voice or gesture as a safety mechanism** instead of a convenience channel.
- **Always-on activation with no addressee check,** producing accidental commands from ambient talk and casual movement.
- **Ignoring ego-noise and reverberation** during design and testing.
- **Far-field-only pickup in loud sites,** where close-talk or push-to-talk is needed.
- **Trusting uncalibrated confidence scores.**
- **Forced-choice grammars with no rejection,** so ordinary speech triggers commands.
- **Confusable command words and identifiers** ("go" and "no," "fifteen" and "fifty").
- **Testing only with engineers or native speakers,** in quiet rooms and without PPE.
- **Large gesture vocabularies** that people cannot remember and classifiers cannot separate.
- **Sustained mid-air gestures** that cause fatigue.
- **Raw pointing coordinates used without snapping or confirmation.**
- **Cultural assumptions** about gesture meanings.
- **Authorizing by voice alone,** which can be replayed or synthesized.
- **Silent degradation:** a failed microphone or camera that leaves the robot appearing to listen.
- **Unmanaged data collection,** with raw audio and video retained without clear purpose or consent.

**Key Points**

- Voice carries actions and gesture carries referents, and multimodal fusion combines the two into one command.
- SNR falls quickly with distance in noise, so close-talk, push-to-talk, and array processing are central to voice design.
- Recognition must be paired with calibrated confidence, missing-slot handling, authorization, and effect-aware confirmation.
- Dwell, confidence thresholds, gap tolerance, cooldowns, and explicit engagement counter the Midas touch problem.
- Pointing is imprecise, so snap to semantic map entities and confirm the target.
- When channels conflict, the request that reduces motion wins.
- Feedback (listening state, acknowledgement, read-back, refusal) is as important as recognition.
- Voice and gesture are never safety functions. Emergency stop and personnel protection stay independent and safety-rated.
- Address spoofing, replay, inaudible audio, and privacy obligations as part of the design.
- Evaluate on the real site with realistic noise, PPE, accents, and negative tests, and repeat after every change.

**Conclusion**

Voice and gesture interfaces let people direct AMRs without stopping what they are doing, but they only work well when designed around the messy conditions of real workplaces. A robust design pairs an appropriate activation method and a clean audio and visual front end with a small, learnable vocabulary, calibrated confidence, and a dialogue policy that reflects the cost of being wrong. Clear, truthful feedback lets people correct the robot quickly, and strict separation from safety-rated functions ensures that recognition errors never become physical hazards. Numeric values, thresholds, and legal considerations in this material vary by hardware, site, jurisdiction, and standard edition, so validate every design with representative users in the real environment and review it with qualified safety and privacy professionals.

**Related Topics**

- Robot-to-human communication signals for intent, awareness, and state
- Interface design for operators and fleet dashboards
- Microphone array processing (beamforming, source localization, and echo cancellation)
- Keyword spotting and on-device speech recognition
- Human pose estimation and action recognition
- Person detection, tracking, and re-identification
- Human-aware and socially compliant navigation, including person-following behavior
- Multimodal dialogue systems and grounded language for robots
- Shared workspace safety design and functional safety for mobile robots
- Voice biometrics, spoofing defenses, and privacy-preserving perception