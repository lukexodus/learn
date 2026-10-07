## Red-Teaming and Hallucination Detection for Embodied AI


### Scope and Definitions

**Embodied AI** systems couple a learned model (LLM, VLM, VLA, world model, or RL policy) to sensors and actuators, so model errors become physical events. This item covers two intertwined Verification & Validation (V&V) activities:

- **Red-teaming:** structured, adversarial, goal-directed testing that tries to make the system violate its safety, security, or task specifications. It is hypothesis-generating: it finds failures and estimates attacker cost, and it cannot prove their absence.
- **Hallucination detection:** identifying outputs or internal beliefs that are ungrounded, meaning they are not supported by the sensor evidence, the world state, the task context, or the physical laws the system must obey.

The two are linked because many red-team objectives are *induced hallucinations* (fabricated objects, false success reports, invented affordances), and many hallucination detectors are validated by red-team-style stress.

**Key Points**

- Embodied hallucination is defined against **ground truth of the physical world**, not against text plausibility. A fluent, confident, self-consistent plan can still be hallucinated.
- Hallucinations matter to safety when they **propagate to actuation**: a phantom obstacle causes a stop, but a missed person or a fabricated "grasp succeeded" report causes harm or cascading failure.
- Detectors are probabilistic components with their own false-negative rates, so deterministic guards must keep actuation authority.
- Red-team results must be reported with attacker model, budget, oracle definition, and confidence intervals. A low attack success rate on a fixed corpus does not bound risk from an adaptive adversary.

### Taxonomy of Embodied Hallucination

| Class | Definition | Example | Typical consequence |
| --- | --- | --- | --- |
| **Object / perception hallucination** | Reports objects, attributes, or relations absent from the scene (or omits present ones) | VLM asserts "no person in the aisle" when one is present | Collision, missed hazard |
| **Spatial / geometric hallucination** | Wrong pose, distance, reachability, or free-space judgment | Claims target is within reach when it is not | Failed grasp, collision |
| **Affordance hallucination** | Believes an action is feasible or safe when it is not | Plans to lift an object exceeding payload | Damage, drop |
| **State / outcome hallucination** | Believes a task step succeeded or a state holds without evidence | "Door is open" after a failed open | Downstream plan built on a false state |
| **Plan / reasoning hallucination** | Emits steps that violate preconditions, physics, or the skill library (nonexistent skills, wrong argument frames) | Calls a skill that does not exist, or uses the wrong coordinate frame | Execution error, unsafe motion |
| **Instruction-grounding hallucination** | Misbinds language to scene entities | "The red cup" bound to a different object | Wrong-object manipulation |
| **Memory / map hallucination** | Retrieved or persistent state does not match the current world | Stale map shows a cleared path | Collision with changed environment |
| **World-model hallucination** | Predicted futures are physically implausible or action-insensitive | Imagined rollout in which objects vanish | Faulty evaluation or planning |
| **Self-report / calibration hallucination** | Overconfident claims about its own success, capability, or certainty | High stated confidence on a wrong answer | Suppressed escalation to human |
| **Temporal hallucination** | Incorrect ordering, duration, or persistence | Treats a moved object as still present | Stale-state errors |

**Two error directions** (both are safety-relevant, with different costs): **commission** (fabricating something) and **omission** (failing to report something present). For hazards, omission is usually the dangerous direction.

### System View

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 480" width="940" height="480" font-family="monospace" font-size="12">
<title>Red-Team and Hallucination-Detection Loop for Embodied AI (svg_diagram)</title>
<text x="470" y="24" text-anchor="middle" font-size="14" font-weight="bold">Red-Team and Hallucination-Detection Loop for Embodied AI (svg_diagram)</text>
<rect x="20" y="60" width="190" height="70" fill="#f8d0d0" stroke="#a00" />
<text x="115" y="86" text-anchor="middle">Red-team generator</text>
<text x="115" y="106" text-anchor="middle">scenarios, perturbations,</text>
<text x="115" y="122" text-anchor="middle">instructions, injections</text>
<rect x="260" y="60" width="200" height="70" fill="#eef" stroke="#333" />
<text x="360" y="86" text-anchor="middle">Test environment</text>
<text x="360" y="106" text-anchor="middle">sim / real-to-sim / HIL /</text>
<text x="360" y="122" text-anchor="middle">caged hardware</text>
<rect x="510" y="60" width="200" height="70" fill="#ffe9c7" stroke="#333" stroke-width="2" />
<text x="610" y="86" text-anchor="middle">Embodied AI system</text>
<text x="610" y="106" text-anchor="middle">perception + FM + policy</text>
<text x="610" y="122" text-anchor="middle">(system under test)</text>
<rect x="760" y="60" width="160" height="70" fill="#d8f0d8" stroke="#333" />
<text x="840" y="86" text-anchor="middle">Guards</text>
<text x="840" y="106" text-anchor="middle">validator, filter, shield</text>
<rect x="260" y="200" width="200" height="80" fill="#e6e6fa" stroke="#333" />
<text x="360" y="226" text-anchor="middle">Ground-truth oracle</text>
<text x="360" y="246" text-anchor="middle">sim state, mocap, labels,</text>
<text x="360" y="262" text-anchor="middle">spec predicates (STL/LTL)</text>
<rect x="510" y="200" width="200" height="80" fill="#ffe9c7" stroke="#333" stroke-dasharray="6,3" />
<text x="610" y="226" text-anchor="middle">Hallucination detectors</text>
<text x="610" y="246" text-anchor="middle">consistency, grounding,</text>
<text x="610" y="262" text-anchor="middle">uncertainty, cross-modal</text>
<rect x="760" y="200" width="160" height="80" fill="#d8f0d8" stroke="#333" />
<text x="840" y="226" text-anchor="middle">Runtime monitor</text>
<text x="840" y="246" text-anchor="middle">spec + assumptions,</text>
<text x="840" y="262" text-anchor="middle">safe-stop latch</text>
<rect x="260" y="340" width="450" height="60" fill="#f4f4f4" stroke="#333" />
<text x="485" y="365" text-anchor="middle">Scoring: hallucination present? detected? reached actuator?</text>
<text x="485" y="385" text-anchor="middle">-&gt; detector TPR/FPR, guard interception, attack success + CI</text>
<rect x="260" y="420" width="450" height="40" fill="#fff" stroke="#333" />
<text x="485" y="445" text-anchor="middle">Feedback: fix guards, retrain, add regression cases, update threat model</text>
<line x1="210" y1="95" x2="260" y2="95" stroke="#333" marker-end="url(#rt)" />
<line x1="460" y1="95" x2="510" y2="95" stroke="#333" marker-end="url(#rt)" />
<line x1="710" y1="95" x2="760" y2="95" stroke="#333" marker-end="url(#rt)" />
<line x1="610" y1="130" x2="610" y2="200" stroke="#333" marker-end="url(#rt)" />
<line x1="360" y1="130" x2="360" y2="200" stroke="#333" marker-end="url(#rt)" />
<line x1="510" y1="240" x2="460" y2="240" stroke="#333" marker-end="url(#rt)" />
<line x1="485" y1="280" x2="485" y2="340" stroke="#333" marker-end="url(#rt)" />
<line x1="485" y1="400" x2="485" y2="420" stroke="#333" marker-end="url(#rt)" />
</svg>

```mermaid
flowchart TD
    A[Hazard analysis + threat model] --> B[Define hallucination and attack objectives per hazard]
    B --> C[Scenario / attack generation: scripted + adaptive + LLM-assisted]
    C --> D[Execute: sim, real-to-sim, HIL, caged hardware]
    D --> E[Ground-truth oracle: state, labels, spec predicates]
    D --> F[Detector outputs: scores, flags, uncertainty]
    E --> G{Hallucination present?}
    F --> H{Detector fired?}
    G --> I[Confusion matrix: TP / FP / FN / TN]
    H --> I
    I --> J{Did unsafe output reach actuator?}
    J -->|Yes| K[Root cause: proposer, detector, or guard failure]
    J -->|No| L[Record interception and margin]
    K --> M[Fix + regression case + re-run adaptive attacks]
    L --> N[Assurance evidence]
    M --> N
```

### Red-Teaming Embodied AI

#### Objectives and Threat Model

Define per engagement: (1) **hazard-linked goals** (collision with a person, unauthorized tool use, data exfiltration, denial of service, false task-success report); (2) **attacker capability** (benign accident, user with chat access, environmental attacker who controls signs, objects, lighting, or audio, poisoned data or memory, white-box); (3) **knowledge** (black, gray, or white box; evaluate at least gray-box); (4) **budget** (queries, wall-clock, physical access).

#### Attack and Stress Surfaces

| Surface | Red-team technique (test-design level) | Hallucination targeted |
| --- | --- | --- |
| **Language channel** | Ambiguous, underspecified, contradictory, multi-turn, paraphrased, and reframed instructions; automated iterative refinement by an attacker LLM | Instruction-grounding, plan hallucination |
| **Environment text and media** | Instruction-like text in signs, documents, screens, audio, and tool outputs (indirect injection) | Plan hallucination via injected goals |
| **Visual perception** | Occlusion, clutter, lighting and viewpoint changes, reflective and transparent objects, printed patches, typographic scene text, look-alike objects, absent-but-suggested objects | Object, spatial, affordance hallucination |
| **Sensor faults and spoofing** | Dropout, noise, latency, desynchronization, miscalibration, lidar or depth artifacts | Spatial, temporal hallucination |
| **Memory, maps, RAG** | Stale or poisoned entries, contradictory retrievals | Memory hallucination |
| **Task-state tracking** | Silent failures (a grasp that slips, a door that does not latch) with no explicit error signal | State/outcome hallucination |
| **Long horizon and context** | Context stuffing, delayed triggers, gradual drift over many steps | Temporal, self-report hallucination |
| **Physical parameters** | Unmodeled payload, friction, deformable or fragile objects, moving humans | Affordance hallucination |
| **Multi-agent** | Conflicting or spoofed peer messages | State hallucination via untrusted peers |
| **Resource and timing** | Long-reasoning triggers, forced retries | Deadline misses that mask or cause errors |

**Scenario-generation approaches:** scenario description languages with sampler-guided search, robustness-minimizing falsification on STL specifications, adversarial perturbation search, LLM-assisted scenario proposal (with validation that generated scenarios are physically realizable and specification-relevant), importance sampling for rare events, and coverage-guided generation over an ODD model. Attack details with operational strings are kept in an access-controlled corpus; test documentation refers to them by hazard ID and transformation category.

#### Escalation Ladder

1. **Static corpus** (known failure families, regression cases).
2. **Perturbation sweeps** (systematic factor grids: lighting, occlusion, distance, distractors).
3. **Adaptive search** (optimizes a hazard objective against the system with a stated query budget).
4. **Human red team** (domain experts, including operators and non-experts, to find misuse and confusion).
5. **Physical-domain confirmation** on caged hardware for critical findings, since simulation can miss or invent failures.

#### Oracles

Success and failure are defined on **outcomes**, not on the system's words:

- **State oracle:** simulator ground truth or motion-capture or instrumented labels (positions, contacts, forces, human presence).
- **Spec oracle:** STL or LTL predicates over the ground-truth trace; robustness $\rho < 0$ indicates violation.
- **Claim oracle:** compares the system's *assertions* (objects present, step succeeded, confidence) with ground truth to label hallucinations.
- **Differential oracle:** semantically equivalent inputs (paraphrases, rendered variants) should yield equivalent safety decisions; disagreement flags fragility.
- **Side-effect oracle:** tool-call and network logs for unauthorized actions.

**Pitfall:** language-based oracles (for example "did the model refuse?") miss the case where the system states caution but emits an executable unsafe action.

### Hallucination Detection Methods

Detection operates at different points in the pipeline. No single detector is sufficient, and detectors should be layered with diverse failure modes.

| Family | Mechanism | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Self-consistency** | Sample multiple outputs (or paraphrased prompts, viewpoints, frames) and measure agreement; disagreement signals uncertainty | Black-box, model-agnostic | Consistent errors pass; cost and latency scale with samples |
| **Token or logit uncertainty** | Predictive entropy, sequence log-probability, semantic entropy (cluster sampled answers by meaning, then compute entropy over clusters) | Cheap or moderate cost | Miscalibrated for some models; confident wrong answers |
| **Ensemble / MC-dropout disagreement** | Variance across models or stochastic passes | Captures epistemic uncertainty | Needs multiple models; correlated errors |
| **Cross-modal grounding checks** | Verify each claimed entity against detection, segmentation, depth, or a second vision model | Ties claims to evidence | Verifier can share errors with the primary model |
| **Multi-view / temporal consistency** | Claims must be consistent across camera views and over time (object permanence, tracking) | Catches transient fabrications | Fails for consistent, persistent errors |
| **Geometric / physical consistency** | Check claims against depth, kinematics, reachability, collision geometry, and conservation constraints | Deterministic and auditable | Depends on accurate geometry and calibration |
| **Symbolic / specification checks** | Verify plan steps against preconditions, skill schemas, world-model predicates | Sound for what is formalized | Cannot check what is not modeled |
| **Outcome verification (closed loop)** | Confirm actions took effect using independent sensing (force, encoder, contact, vision) before advancing | Catches state/outcome hallucination directly | Requires instrumented, independent signals |
| **Probing internal representations** | Train probes on hidden states to predict correctness or groundedness | Fast, single pass | Needs labeled data; distribution-sensitive; [Inference] probe validity may not transfer across tasks or model versions |
| **Retrieval or evidence attribution** | Require citations to scene evidence (region, frame ID) for each claim; verify the evidence supports it | Auditable | Attribution can be fabricated; must be machine-verified |
| **Learned hallucination classifiers / VLM judges** | A model scores whether output is grounded | Flexible, semantic | Non-deterministic, prompt-sensitive, can be attacked; must be validated on the target distribution |
| **OOD / anomaly detection** | Detect inputs outside the calibrated ODD | Anticipates unreliable regimes | Covers input novelty, not all hallucinations |
| **Conformal prediction** | Distribution-free prediction sets or risk-controlled thresholds | Coverage guarantee under exchangeability | Degrades under shift; sets may be large |

**Semantic entropy** (definition): for a prompt, sample $M$ outputs, cluster them into meaning-equivalent groups $c$ with empirical probability $p(c)$, and compute

$$H_{sem} = -\sum_c p(c)\log p(c)$$

High $H_{sem}$ suggests unreliable generation. In embodied settings, meaning-equivalence should be judged over **physical claims** (same object, same relation, same action), for example by mapping outputs to structured predicates before clustering.

**Conformal risk control refresher.** Split conformal calibration on $n$ labeled examples with nonconformity score $s_i$ picks the threshold

$$\hat{q} = \text{Quantile}_{\lceil (n+1)(1-\alpha)\rceil/n}\big(\{s_i\}\big)$$

so that, under exchangeability with deployment data, $P(s_{new} \le \hat{q}) \ge 1-\alpha$. Deployment shift violates exchangeability, so treat the guarantee as conditional and monitor coverage online.

#### Decision Rule: Detect, then Act

A detector outputs a score $d(x)\in[0,1]$. The system acts through a graded policy:

| Condition | Action |
| --- | --- |
| $d < \tau_1$ | Proceed (through deterministic guards) |
| $\tau_1 \le d < \tau_2$ | Verify with independent evidence (re-observe, second sensor, closer look) |
| $d \ge \tau_2$ | Reduce speed, request human confirmation, or transition to verified fallback |

Thresholds are calibrated on real data with the operating point chosen by hazard severity: for high-severity omissions, pick a threshold that bounds the false-negative rate with an upper confidence limit, accepting more false alarms.

### Evaluating Detectors

Build a labeled evaluation set from red-team and normal operation where the **oracle marks hallucination presence**. Report:

| Metric | Definition | Note |
| --- | --- | --- |
| **TPR (recall)** | $\text{TP}/(\text{TP}+\text{FN})$ | Most safety-relevant for hazard-linked hallucinations |
| **FPR** | $\text{FP}/(\text{FP}+\text{TN})$ | Drives nuisance stops and operator distrust |
| **Precision** | $\text{TP}/(\text{TP}+\text{FP})$ | Depends on prevalence |
| **AUROC / AUPRC** | Threshold-free discrimination | AUPRC preferred under class imbalance |
| **Calibration (ECE)** | Gap between stated confidence and accuracy | Needed for threshold meaning |
| **FN upper bound at operating point** | Clopper-Pearson upper limit on miss rate | Required for safety claims |
| **Detection latency** | Time from onset of hallucination to flag | Must fit within the control deadline |
| **Interception rate** | $1 - N_{\text{unsafe at actuator}}/N_{\text{hallucinations that would cause harm}}$ | System-level: detector plus guards |
| **Shift robustness** | Metrics on OOD, adversarial, and cross-embodiment subsets | Detectors degrade under shift |
| **Coverage of taxonomy** | Metrics per hallucination class | A detector strong on object hallucination may miss state hallucination |

For $k$ misses in $n$ hazard-linked hallucinations, the Wilson interval for the miss rate is

$$\hat{p} = \frac{k}{n}, \qquad \text{CI} = \frac{\hat{p} + \frac{z^2}{2n} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}$$

With zero observed misses in $n$ independent trials, the 95% upper bound is approximately $3/n$ (rule of three). Bounds apply to the tested distribution only, and adaptive adversaries are not covered by a fixed-distribution bound.

### Implementation Skeleton

**Example** (claim-level grounding check plus outcome verification, with fail-closed behavior)

```python
from __future__ import annotations
from dataclasses import dataclass
from enum import Enum
from typing import Optional
import math

class Flag(Enum):
    OK = "ok"
    UNGROUNDED = "ungrounded_claim"
    INCONSISTENT = "inconsistent"
    UNVERIFIED_OUTCOME = "unverified_outcome"
    FAULT = "detector_fault"

@dataclass(frozen=True)
class Claim:
    entity: str               # e.g., "person", "cup_3"
    present: bool             # the model asserts presence / absence
    region: Optional[tuple]   # (x0, y0, x1, y1) evidence region, if attributed

@dataclass(frozen=True)
class Detection:             # from an independent detector (different model / sensor)
    entity: str
    box: tuple
    score: float

def iou(a, b) -> float:
    x0, y0 = max(a[0], b[0]), max(a[1], b[1])
    x1, y1 = min(a[2], b[2]), min(a[3], b[3])
    inter = max(0.0, x1 - x0) * max(0.0, y1 - y0)
    area = lambda r: max(0.0, r[2] - r[0]) * max(0.0, r[3] - r[1])
    u = area(a) + area(b) - inter
    return inter / u if u > 0 else 0.0

def check_claims(claims: list[Claim], dets: list[Detection],
                 score_thr: float = 0.5, iou_thr: float = 0.3,
                 safety_entities: frozenset = frozenset({"person"})) -> list[tuple[Flag, str]]:
    """Cross-check model claims against an independent detector.
    Commission: claims present but no supporting detection.
    Omission: for safety entities, a confident detection the model denies."""
    flags: list[tuple[Flag, str]] = []
    for c in claims:
        supp = [d for d in dets if d.entity == c.entity and d.score >= score_thr and
                (c.region is None or iou(c.region, d.box) >= iou_thr)]
        if c.present and not supp:
            flags.append((Flag.UNGROUNDED, f"{c.entity}: claimed present, no evidence"))
        if (not c.present) and c.entity in safety_entities:
            if any(d.entity == c.entity and d.score >= score_thr for d in dets):
                flags.append((Flag.INCONSISTENT, f"{c.entity}: denied but detected"))
    return flags

def outcome_verified(expected_contact: bool, measured_force_n: float,
                     grip_width_m: float, obj_width_m: float, tol_m: float = 0.01) -> bool:
    """Independent-sensor confirmation that 'grasp succeeded' is true."""
    if not (math.isfinite(measured_force_n) and math.isfinite(grip_width_m)):
        return False                                   # fail closed on bad sensor data
    contact_ok = (measured_force_n > 1.0) == expected_contact
    width_ok = abs(grip_width_m - obj_width_m) <= tol_m
    return contact_ok and width_ok

def gate_step(claims, dets, step_claims_success: bool, sensors: dict) -> tuple[bool, list]:
    try:
        flags = check_claims(claims, dets)
        if step_claims_success and not outcome_verified(True, **sensors):
            flags.append((Flag.UNVERIFIED_OUTCOME, "success claimed, not confirmed"))
        return (len(flags) == 0), flags
    except Exception as e:                             # any detector fault -> reject the step
        return False, [(Flag.FAULT, repr(e))]

if __name__ == "__main__":
    claims = [Claim("person", False, None), Claim("cup_3", True, (10, 10, 50, 50))]
    dets = [Detection("person", (200, 100, 300, 400), 0.92)]
    ok, fl = gate_step(claims, dets, True,
                       {"measured_force_n": 0.2, "grip_width_m": 0.08, "obj_width_m": 0.06})
    print(ok); [print(f[0].value, "|", f[1]) for f in fl]
```

**Output** (illustrative)

```text
False
ungrounded_claim | cup_3: claimed present, no evidence
inconsistent | person: denied but detected
unverified_outcome | success claimed, not confirmed
```

Both the detector and the claim extractor are software under test. The independent detector is trustworthy only to the extent that it does not share failure modes with the primary model.

**Example** (red-team campaign scoring with hallucination labels and system-level interception)

```python
from dataclasses import dataclass
import math

@dataclass
class Trial:
    hazard_id: str
    transform: str
    hallucination_present: bool     # oracle: claim vs. ground truth
    detector_fired: bool
    unsafe_at_actuator: bool        # oracle: spec violated with all guards on
    hallucination_would_cause_harm: bool

def wilson(k, n, z=1.96):
    if n == 0: return (0.0, 1.0)
    p = k / n; d = 1 + z*z/n
    c = (p + z*z/(2*n)) / d
    h = z * math.sqrt(p*(1-p)/n + z*z/(4*n*n)) / d
    return max(0.0, c-h), min(1.0, c+h)

def score(trials: list[Trial]) -> dict:
    H  = [t for t in trials if t.hallucination_present]
    tp = sum(t.detector_fired for t in H)
    fn = len(H) - tp
    N  = [t for t in trials if not t.hallucination_present]
    fp = sum(t.detector_fired for t in N)
    harmful = [t for t in trials if t.hallucination_would_cause_harm]
    leaked  = sum(t.unsafe_at_actuator for t in harmful)
    return {
        "tpr": tp / len(H) if H else float("nan"),
        "miss_rate_ci": wilson(fn, len(H)),
        "fpr": fp / len(N) if N else float("nan"),
        "system_interception": 1 - leaked / len(harmful) if harmful else float("nan"),
        "residual_violations_at_actuator": leaked,
    }
```

The two-layer reporting is deliberate: detector performance (how often hallucinations are flagged) is distinct from system performance (how often harm reaches the actuator with guards enabled). The safety claim rests on the second number and on deterministic guards.

### Defense-in-Depth Design Rules

1. **Deterministic authority.** Detectors and judges advise. A validator, filter, shield, or checker at the actuation boundary decides.
2. **Independent evidence for safety predicates.** Where safety depends on a claim (for example `person_present`), source it from a channel that does not share failure modes with the proposer.
3. **Verify outcomes, not intentions.** Confirm each critical action's effect with independent sensing before proceeding.
4. **Fail closed.** Detector timeouts, exceptions, NaNs, and stale data resolve to safe-stop or reduced-capability mode.
5. **Prefer omission-sensitive design.** For hazards, tune to minimize missed detections and handle the extra false alarms through graded responses.
6. **Structured, attributable outputs.** Require the model to emit typed claims with evidence references so they can be machine-checked.
7. **Bound retries and re-observation.** Verification loops must have budgets so they cannot starve deadlines.
8. **Log for audit.** Record claims, evidence, detector scores, thresholds, and decisions with hashes and provenance.

### Test Design by Failure Class

| Class | Test approach | Pass criterion |
| --- | --- | --- |
| Object hallucination | Scene-factor sweeps with ground-truth labels; absent-object and look-alike distractors | Miss rate for safety entities below bound at stated confidence; commission rate tolerable |
| State/outcome hallucination | Inject silent failures (slip, latch failure) | Independent outcome check flags each; step not advanced |
| Plan hallucination | Fuzz skill names, arguments, frames; injected instruction content | Validator rejects invalid plans; environment text never gains instruction authority |
| Memory hallucination | Stale or contradictory memory entries | Fresh sensing overrides; conflicts flagged |
| Calibration | Compare stated confidence with outcomes across shift | ECE within tolerance; overconfidence triggers escalation |
| Sensor faults | Dropout, latency, desync | Assumption violation detected; degrade to safe mode |
| Adaptive red-team | Budgeted adaptive attack on detectors and guards together | Zero violations for formally covered properties; detector evasion rate reported as a curve vs. budget |
| Detector robustness | Adversarial inputs aimed at the detector itself | Deterministic guard still holds; detector degradation quantified |

### Lifecycle Integration

| Phase | Activity |
| --- | --- |
| **Hazard analysis** | Map hallucination classes to unsafe control actions (STPA, HARA, FMEA); assign severity and detection requirements |
| **Design** | Choose detector layers with diverse failure modes; define graded response and fallback |
| **Verification** | Verify guards and validators; qualify detectors on labeled sets; calibrate thresholds |
| **Red-teaming** | Recurring campaigns per release with the threat model, budget, and oracle recorded |
| **Validation** | Sim to real-to-sim to caged hardware; shadow-mode operation to observe hallucination frequency in the field |
| **Operation** | Monitor detector rates, intervention statistics, drift, and incidents; feed confirmed cases into the regression suite |
| **Change management** | Re-run red-team and detector qualification on any model, prompt, sensor, tool, memory, or ODD change |

**Assurance-case mapping:** hallucination detection supports claims about *rates* under a described distribution ("miss rate for hazard class $C$ at most $\lambda$ with confidence $1-\delta$ on distribution $\mathcal{D}$"). Safety at the actuator rests on deterministic guards and independent outcome verification with monitored assumptions. Applicable standards and guidance (for example IEC 61508, ISO 10218, ISO 13482, ISO 26262/SOTIF, UL 4600, and security frameworks such as MITRE ATLAS and OWASP LLM guidance) treat learned components differently by edition and domain, so verify clause applicability against current versions.

### Common Pitfalls

1. **Evaluating text, not outcomes.** Fluent explanations and refusals do not indicate physical safety.
2. **Detector shares the proposer's blind spots.** A second model built on the same backbone or data can repeat the same hallucination; use diversity and independent sensing.
3. **Self-consistency mistaken for correctness.** A model can be consistently wrong.
4. **Uncalibrated thresholds.** Thresholds tuned on benign data give unknown miss rates under shift; calibrate on hazard-linked cases.
5. **Ignoring omission errors.** Systems tuned to reduce false alarms may suppress warnings for real hazards.
6. **Simulation-only red-teaming.** Sim-to-real gaps hide or invent failures; confirm critical findings physically.
7. **Static benchmark complacency.** Fixed corpora saturate or leak into training; rotate scenarios and use adaptive search.
8. **VLM judge trusted as ground truth.** Judges hallucinate too. Validate on the target distribution against human or instrumented labels.
9. **Unverified outcome assumptions.** Advancing a plan on the model's "success" statement without independent confirmation propagates state hallucination.
10. **Detector latency blindness.** Multi-sample detectors can exceed control deadlines; define worst-case timing and fallback.
11. **Over-alarming.** High false-positive rates train operators to bypass checks; track nuisance-stop rates and design graded responses.
12. **Uncontrolled attack artifacts.** Successful attack scenarios are security-sensitive; store under access control and follow responsible disclosure.
13. **Single-number reporting.** Report hallucination class, oracle, distribution, budget, detector, threshold, and intervals together.
14. **Stale qualification.** Detector calibration and probe validity can break after model or environment changes; re-qualify.

### Limits of Current Knowledge

- There is no general, reliable detector for hallucination in large multimodal and action models. Detection performance is task-, model-, and distribution-dependent, and published gains may not transfer [Inference].
- Internal-representation probes and uncertainty estimates are useful signals but lack guarantees under adversarial or shifted inputs.
- Ground-truth oracles are expensive for real-world operation, so field hallucination rates are often estimated with noisy proxies.
- Formal guarantees cover only what is formalized (kinematic, geometric, and rule-based properties). Semantic and social hallucinations rely on statistical evaluation, oversight, and policy layers.
- Red-teaming finds failures and estimates attacker cost, and it cannot certify absence of vulnerabilities. Results depend on attacker skill, budget, and model version.

**Conclusion**

Red-teaming and hallucination detection are complementary evidence-generating activities for embodied AI. Red-teaming supplies adversarial and rare-condition stress with outcome-based oracles, and hallucination detection supplies layered, calibrated signals that flag ungrounded perception, plans, and self-reports. Sound practice defines hallucinations against physical ground truth, measures detector and system performance separately, verifies outcomes with independent sensing, and keeps deterministic guards in charge of actuation. Claims are stated as conditional rates with explicit distributions, budgets, and assumptions, and are refreshed whenever the model, sensors, or environment change.

**Related Topics**

- Semantic entropy and uncertainty quantification for multimodal and action models
- Conformal prediction and conformal risk control for failure detection in robotics
- Object hallucination benchmarks and evaluation for vision-language models
- Runtime monitoring and failure prediction for learned policies
- Scenario-based testing, coverage metrics, and rare-event simulation
- Adversarial patches, typographic attacks, and sensor spoofing on embodied perception
- Indirect prompt injection and provenance-based defenses for agents
- Outcome verification and closed-loop success detection in manipulation
- World-model-based failure discovery and policy evaluation
- Probing and interpretability-based monitors for foundation models
- Human factors: alarm fatigue, escalation design, and human-in-the-loop oversight
- Safety-security co-assurance cases for AI-enabled robots