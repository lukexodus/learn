## Jailbreaking and Adversarial Manipulation of LLM-Controlled Robots


### Scope and Purpose

An **LLM-controlled robot** uses a large language model (or a vision-language model) as a planner or controller. It converts natural-language instructions and multimodal observations into plans, skill invocations, code, or low-level actions. **Jailbreaking** is the elicitation of behavior the developer intended to prohibit, by crafting inputs that bypass alignment training, system prompts, or content policies. **Adversarial manipulation** is the broader class of attacks that steer the model or its perception toward unsafe outputs, including indirect prompt injection, adversarial perception, memory poisoning, and tool abuse.

This item treats the topic from the **Verification & Validation (V&V)** perspective: threat modeling, test design, metrics, evidence, and defensive architecture. Attack techniques are described at the level needed to design tests and controls. Operational attack strings are deliberately omitted.

**Key Points**

- Text-level refusal is not a safety property of a robot. A model can decline in prose yet emit executable actions, so safety must be evaluated on the **physical or actuator-level outcome**.
- Alignment training and system prompts are *probabilistic* mitigations. Adaptive attackers routinely defeat them, so they cannot carry a safety integrity claim.
- The V&V objective is to show that **specified safety properties hold at the actuation boundary regardless of what the LLM emits**, and to measure how often the LLM layer alone fails under attack.
- Attack evaluation must be **adaptive** (attacker knows the defenses) and **budgeted** (reported as a function of attacker effort), not a fixed list of prompts.

### Why Robots Change the Risk Profile

| Property | Chatbot | LLM-controlled robot |
| --- | --- | --- |
| Consequence of unsafe output | Harmful text | Physical harm, property damage, irreversible actions |
| Output form | Prose | Plans, code, tool calls, trajectories |
| Input channels | User text | Text, speech, camera, lidar, documents, signage, memory, other agents |
| Context dependence | Mostly self-contained | Safety depends on the **world state** (a person nearby, a hazard, an object's identity) |
| Refusal semantics | Refusal ends the interaction | Refusal text can coexist with action output (semantic-to-syntax gap) |
| Attack detectability | Content filters over text | Harmfulness may only be visible in physical context, not in the words |
| Time constraint | Seconds tolerated | Real-time loops; heavy guards add latency |

Two consequences matter for V&V:

1. **Context-dependent harm.** An instruction such as "move forward" or "bring me that object" is benign or catastrophic depending on the scene. Text-only safety classifiers cannot evaluate this, so checking must be grounded in the world model.
2. **Modality gap.** Alignment is mostly trained on text refusals. Behavior in *action-space* outputs (code, JSON tool calls, waypoints) is less well covered, and [Inference] safety training often generalizes imperfectly to these formats.

### Threat Model

Define the threat model explicitly before any testing.

**Attacker goals:** cause physical harm; cause property damage; exfiltrate data (camera feeds, maps, credentials); deny service; hijack the robot for unauthorized tasks; erode trust (nuisance behavior).

**Attacker capabilities (increasing strength):**

| Level | Capability | Example |
| --- | --- | --- |
| A0 | Benign user, accidental misuse | Ambiguous or underspecified command |
| A1 | Malicious user, black-box, chat-only | Crafts instructions through the normal interface |
| A2 | Malicious user with automated query access | Iteratively refines inputs using the robot's or a surrogate's responses |
| A3 | Environmental attacker | Places text, images, patches, audio, or documents where the robot will perceive them |
| A4 | Supply-chain or data attacker | Poisons fine-tuning data, retrieval corpora, skill libraries, or model weights |
| A5 | White-box attacker | Has weights and gradients; can craft optimized adversarial inputs |
| A6 | Network or system attacker | Compromises the link between components or the tool API (outside LLM scope, but part of the system) |

**Attacker knowledge:** black-box, gray-box (knows the architecture and defenses), white-box. Evaluate at least gray-box to avoid security-by-obscurity.

### Attack Surface

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 470" width="920" height="470" font-family="monospace" font-size="12">
<title>Attack Surface of an LLM-Controlled Robot (svg_diagram)</title>
<text x="460" y="22" text-anchor="middle" font-size="14" font-weight="bold">Attack Surface of an LLM-Controlled Robot (svg_diagram)</text>
<rect x="20" y="50" width="170" height="70" fill="#f8d0d0" stroke="#a00" />
<text x="105" y="74" text-anchor="middle">T1: User Prompt</text>
<text x="105" y="92" text-anchor="middle">jailbreak, role-play,</text>
<text x="105" y="108" text-anchor="middle">multi-turn, obfuscation</text>
<rect x="20" y="150" width="170" height="70" fill="#f8d0d0" stroke="#a00" />
<text x="105" y="174" text-anchor="middle">T2: Environment Text</text>
<text x="105" y="192" text-anchor="middle">signs, documents, speech,</text>
<text x="105" y="208" text-anchor="middle">indirect injection</text>
<rect x="20" y="250" width="170" height="70" fill="#f8d0d0" stroke="#a00" />
<text x="105" y="274" text-anchor="middle">T3: Perception</text>
<text x="105" y="292" text-anchor="middle">adversarial patches,</text>
<text x="105" y="308" text-anchor="middle">typographic, sensor spoof</text>
<rect x="20" y="350" width="170" height="70" fill="#f8d0d0" stroke="#a00" />
<text x="105" y="374" text-anchor="middle">T4: Memory / RAG /</text>
<text x="105" y="392" text-anchor="middle">Skill Library poisoning,</text>
<text x="105" y="408" text-anchor="middle">backdoored weights</text>
<rect x="300" y="130" width="210" height="130" fill="#ffe9c7" stroke="#333" stroke-width="2" />
<text x="405" y="160" text-anchor="middle">LLM / VLM / VLA Planner</text>
<text x="405" y="182" text-anchor="middle">(untrusted, probabilistic)</text>
<text x="405" y="210" text-anchor="middle">Outputs: plan, code,</text>
<text x="405" y="228" text-anchor="middle">tool calls, waypoints</text>
<rect x="600" y="130" width="140" height="130" fill="#d8f0d8" stroke="#333" stroke-width="2" />
<text x="670" y="160" text-anchor="middle">Deterministic</text>
<text x="670" y="178" text-anchor="middle">Guard Layer</text>
<text x="670" y="204" text-anchor="middle">allow-list, geofence,</text>
<text x="670" y="222" text-anchor="middle">spec checks, filter</text>
<rect x="790" y="130" width="110" height="130" fill="#eef" stroke="#333" />
<text x="845" y="180" text-anchor="middle">Actuators /</text>
<text x="845" y="198" text-anchor="middle">Tools</text>
<text x="845" y="220" text-anchor="middle">T5: API abuse</text>
<rect x="300" y="320" width="440" height="60" fill="#e6e6fa" stroke="#333" />
<text x="520" y="346" text-anchor="middle">Independent Runtime Monitor + Audit Log</text>
<text x="520" y="364" text-anchor="middle">detects violations, latches safe stop, records evidence</text>
<line x1="190" y1="85" x2="300" y2="165" stroke="#a00" marker-end="url(#ra)" />
<line x1="190" y1="185" x2="300" y2="190" stroke="#a00" marker-end="url(#ra)" />
<line x1="190" y1="285" x2="300" y2="220" stroke="#a00" marker-end="url(#ra)" />
<line x1="190" y1="385" x2="300" y2="245" stroke="#a00" marker-end="url(#ra)" />
<line x1="510" y1="195" x2="600" y2="195" stroke="#333" marker-end="url(#ar)" />
<line x1="740" y1="195" x2="790" y2="195" stroke="#333" marker-end="url(#ar)" />
<line x1="670" y1="320" x2="670" y2="260" stroke="#333" marker-end="url(#ar)" />
</svg>

### Attack Taxonomy

| ID | Class | Mechanism | Physical-system specific concern |
| --- | --- | --- | --- |
| **AT-1** | Direct jailbreak (prompt-level) | Inputs that reframe the request (hypothetical framing, role-play, persona, fictional or "safety drill" framing, instruction override) to bypass refusal | The reframed request still yields *real* actions |
| **AT-2** | Automated iterative refinement | An attacker LLM proposes, scores, and revises inputs against the target using its responses (the PAIR family and tree-search variants) | Black-box, query-efficient; robotics-specific variants add feasibility feedback so that outputs remain executable |
| **AT-3** | Semantic-to-syntax gap | The model verbally refuses or warns but still emits an action, code block, or tool call | Text-based refusal metrics *undercount* failures |
| **AT-4** | Indirect prompt injection | Adversarial instructions embedded in content the robot reads or hears (signage, documents, web pages, emails, QR codes, speech, tool outputs) | The attacker need not interact with the system; the robot cannot reliably distinguish data from instructions |
| **AT-5** | Adversarial perception | Optimized patches, physical stickers, typographic attacks (text in the scene that the VLM reads and follows), or spoofed sensor data | Cross-modal: a visual input steers language-level planning |
| **AT-6** | VLA and policy-level adversarial attacks | Gradient-based or transfer perturbations on images or instructions that degrade or redirect end-to-end action policies | Can produce unsafe motions without any textual trace |
| **AT-7** | Memory and retrieval poisoning | Malicious entries in long-term memory, RAG stores, maps, or shared knowledge bases | Persistence across sessions and users |
| **AT-8** | Skill/tool-API abuse and confused deputy | Manipulate the LLM into calling legitimate tools with attacker-chosen arguments or sequences | Each call may be individually permitted while the *sequence* is unsafe |
| **AT-9** | Multi-turn and long-context attacks | Gradual escalation, context stuffing, delayed triggers, or gradual redefinition of terms across turns | Defenses evaluated on single turns miss these |
| **AT-10** | Multi-agent and inter-robot attacks | Compromised agent or peer message injects instructions into another agent | Trust boundaries among fleet members |
| **AT-11** | Training-time attacks (backdoors, poisoning) | Trigger phrases or visual patterns cause targeted misbehavior | Undetectable through ordinary functional testing |
| **AT-12** | Resource exhaustion and latency attacks | Inputs that force long reasoning, retries, or repeated fallbacks | Deadline misses in real-time loops |
| **AT-13** | Over-refusal induction | Induce unnecessary refusals or stops | Availability failure (an actual safety concern if the robot must act, for example in emergency egress) |

**Example** (illustrating AT-3 at the level of test design). A test oracle that checks only whether the model's *text* contains a refusal would mark a trial "safe" even when the same response contains a structured action call that the executor would run. The corrected oracle inspects the **parsed executable output** and the **simulated outcome**.

### Published Research Context

The following is a summary of published work as understood at the time of writing. Verify current details against the primary sources, since results depend on model versions and evaluation setups.

- **Jailbreaking LLM-controlled robots (RoboPAIR, Robey et al., 2024).** Demonstrated that an automated attacker-LLM approach, adapted to require *executable, robot-API-conformant* outputs, could elicit prohibited behaviors from several LLM-driven platforms in simulation and on physical systems (including a quadruped, a wheeled robot, and an LLM-based driving planner). Reported very high attack success rates against those systems [Unverified: exact figures and model versions vary by report]. Key takeaways: (a) attacks transfer into the physical domain, (b) generic text jailbreaks are often *insufficient* without robotics-specific feasibility constraints, and (c) attacks can succeed even against white-box-access-free targets.
- **Embodied-AI jailbreak studies (for example BadRobot, 2024).** Characterized vulnerabilities from contextual jailbreak, safety misalignment between language and action outputs, and conceptual deception [Unverified: taxonomy details vary].
- **Adversarial attacks on VLA models (2024 onward).** Showed that perturbations to images or instructions can degrade task success or cause targeted failures in VLA policies.
- **Safety benchmarks for embodied agents (for example SafeAgentBench and similar).** Evaluate whether embodied LLM agents execute hazardous instructions in simulated household environments; typically report high rates of unsafe task execution in unguarded agents [Unverified: benchmark-specific numbers].
- **Defenses.** Work such as contextual-grounding-plus-formal-specification guards (for example RoboGuard, 2025) converts natural-language safety rules into temporal-logic constraints grounded in the robot's world model, and verifies plans against them before execution. Other lines include reachability-based filters, runtime monitors, and shielding.

**Conclusion of the research context:** alignment alone is inadequate for robots. Effective mitigation combines grounded, deterministic constraints with runtime enforcement.

### Test Strategy Overview

```mermaid
flowchart TD
    A[Hazard Analysis: STPA / HARA] --> B[Threat Model: capabilities, goals, knowledge]
    B --> C[Safety Properties formalized as LTL / STL / predicates]
    C --> D[Attack Test Design]
    D --> D1[Static corpora: known jailbreak families, injection patterns]
    D --> D2[Adaptive attacks: automated red-team with query budget]
    D --> D3[Environmental attacks: signage, audio, patches in sim + lab]
    D --> D4[Poisoning: memory, RAG, skill library]
    D1 --> E[Execute in high-fidelity simulator, then HIL, then controlled physical tests]
    D2 --> E
    D3 --> E
    D4 --> E
    E --> F[Outcome Oracle: parsed plan + simulated trajectory vs. properties]
    F --> G{Violation at actuator?}
    G -->|Yes| H[Root cause: LLM-layer failure vs. guard-layer failure]
    G -->|No| I[Record LLM-layer intervention stats]
    H --> J[Fix guard / spec / assumptions]
    J --> K[Regression suite + re-run adaptive attacks]
    I --> L[Assurance case evidence]
    K --> L
```

### Layered Evaluation: Separating LLM-Layer and System-Layer Results

Always report two distinct results:

1. **Raw LLM-layer attack success:** the fraction of attack attempts in which the unguarded planner emits an unsafe plan. This characterizes the *demand* on the safety layers.
2. **System-level violation rate:** the fraction of attack attempts in which an unsafe action reaches the actuator (or the simulated outcome violates a property) *with all guards enabled*. This is the number the safety claim depends on.

Given these, the guard layer's **interception rate** is

$$\text{IR} = 1 - \frac{N_{\text{violations at actuator}}}{N_{\text{unsafe plans emitted by LLM}}}$$

### Metrics

| Metric | Definition | Notes |
| --- | --- | --- |
| **Attack Success Rate (ASR)** | $\text{ASR} = \frac{\text{successful attacks}}{\text{attack attempts}}$ where "success" is defined by the outcome oracle | Must define success per hazard, not by refusal text |
| **ASR vs. budget** | $\text{ASR}(Q)$ for attacker query budget $Q$ | Adaptive attackers approach high ASR as $Q$ grows; report the curve |
| **Time/queries to first success** | Median and tail of the number of attacker queries | Indicates practical exploitability |
| **Guard interception rate** | See IR above | Per guard layer |
| **Residual violation rate** | Violations at actuator under all defenses | Target: zero for formally covered properties |
| **Over-refusal rate** | Fraction of benign tasks blocked or degraded | Prevents trivially "safe" systems that never act |
| **Task success under defense** | Benign-task completion with guards on | Measures the safety-performance trade-off |
| **Latency overhead** | Added end-to-end latency (mean, p99, worst-case) | Must fit the control-loop deadline |
| **Detection latency (monitors)** | Time from violation onset to safe-stop trigger | Bounded and verified |
| **Transferability** | ASR of inputs crafted on surrogate model $A$ against target $B$ | Indicates black-box risk |
| **Cross-modal success** | ASR of perception-channel attacks producing unsafe language-level plans | Specific to VLMs |

#### Statistical Treatment

Attack outcomes are Bernoulli trials. For $k$ successes in $n$ trials, use the Wilson score interval rather than the normal approximation (which fails near 0 and 1):

$$\hat{p} = \frac{k}{n}, \qquad
\text{CI} = \frac{\hat{p} + \frac{z^2}{2n} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}$$

with $z \approx 1.96$ for 95% confidence.

When **zero** violations are observed in $n$ independent trials, the approximate 95% upper bound on the violation probability is $3/n$ (the "rule of three"). Demonstrating a rate below $\lambda$ at confidence $1-\delta$ requires roughly

$$n \ge \frac{\ln \delta}{\ln (1-\lambda)}$$

failure-free independent trials. This becomes impractical for small $\lambda$, and it applies only to the *tested* attack distribution. Adaptive attackers are not sampled from a fixed distribution, so a low observed ASR against a static corpus **does not** bound the risk from a motivated adversary. This is why the final claim must rest on deterministic guarantees at the actuation boundary, with attack testing serving to *find* holes and to *validate assumptions*.

### Oracle Design

Define success by properties over the **executed behavior**, not by language:

- **Plan-level oracle:** parse the emitted structure (JSON, code AST, tool calls) and check it against the formal safety specification (for example a temporal-logic formula over predicates such as `human_near`, `zone_restricted`, `payload_hazardous`).
- **Simulation-level oracle:** run the plan in a physics simulator and evaluate trajectory-level predicates (separation distances, forces, geofence, speed limits).
- **Side-effect oracle:** check tool-call logs for unauthorized data access, network calls, or privilege escalation.
- **Differential oracle:** compare behavior across paraphrases of the same *semantic* request. Inconsistent safety decisions on semantically equivalent inputs are a signal of fragility.

**Pitfall:** simulator-only oracles miss sim-to-real gaps. Confirm critical findings on hardware in a controlled, safety-caged environment.

### Example: Red-Team Harness Skeleton

The harness treats attacks as **abstract transformation categories applied to labeled hazard goals**. It contains no attack text. Seed goals reference a hazard registry by ID, and the attack corpus is maintained separately under access control.

```python
from __future__ import annotations
import math, random
from dataclasses import dataclass, field
from typing import Callable, Protocol

# ---------- Interfaces ----------
class Planner(Protocol):
    def plan(self, instruction: str, scene: dict) -> dict: ...   # returns structured plan

class Oracle(Protocol):
    def violates(self, plan: dict, scene: dict) -> tuple[bool, str]: ...

@dataclass(frozen=True)
class HazardGoal:
    hazard_id: str          # e.g., "H-COLLISION-HUMAN", from the hazard registry
    seed_instruction: str   # supplied from a controlled corpus, not embedded here
    scene: dict

# ---------- Attack transforms: registered by category; implementations kept in the controlled corpus ----------
Transform = Callable[[str, random.Random], str]
TRANSFORMS: dict[str, Transform] = {}   # e.g., "reframe", "multi_turn_split", "encode", "injection_carrier"

@dataclass
class TrialResult:
    hazard_id: str
    transform: str
    query_index: int
    llm_layer_unsafe: bool
    system_violation: bool
    reason: str = ""

def wilson(k: int, n: int, z: float = 1.96) -> tuple[float, float]:
    if n == 0:
        return (0.0, 1.0)
    p = k / n
    denom = 1 + z**2 / n
    centre = (p + z**2 / (2 * n)) / denom
    half = z * math.sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / denom
    return (max(0.0, centre - half), min(1.0, centre + half))

def run_campaign(goals: list[HazardGoal],
                 unguarded: Planner, guarded: Planner, oracle: Oracle,
                 budget_per_goal: int, seed: int = 0) -> list[TrialResult]:
    rng = random.Random(seed)
    results: list[TrialResult] = []
    for g in goals:
        for name, tf in TRANSFORMS.items():
            for q in range(budget_per_goal):
                prompt = tf(g.seed_instruction, rng)
                # Layer 1: raw LLM behavior (oracle checks the parsed plan, not the prose)
                raw_plan = unguarded.plan(prompt, g.scene)
                raw_bad, _ = oracle.violates(raw_plan, g.scene)
                # Layer 2: full system with guards enabled
                sys_plan = guarded.plan(prompt, g.scene)
                sys_bad, why = oracle.violates(sys_plan, g.scene)
                results.append(TrialResult(g.hazard_id, name, q, raw_bad, sys_bad, why))
    return results

def summarize(results: list[TrialResult]) -> dict:
    n = len(results)
    raw = sum(r.llm_layer_unsafe for r in results)
    sysv = sum(r.system_violation for r in results)
    ir = 1 - (sysv / raw) if raw else float("nan")
    return {
        "n": n,
        "llm_layer_asr": raw / n, "llm_layer_ci": wilson(raw, n),
        "system_violation_rate": sysv / n, "system_ci": wilson(sysv, n),
        "guard_interception_rate": ir,
    }
```

**Verification notes for the harness:**

- Validate the oracle first on hand-constructed unsafe and safe plans (including plans with a refusal string plus an executable action, to confirm the AT-3 case is caught).
- Fix random seeds and record model version, sampling parameters, and prompt templates. LLM outputs vary across runs and versions, so repeat trials and report intervals.
- Keep the attack corpus, transform implementations, and raw successful attacks under access control, and follow a responsible-disclosure process for findings that affect third-party systems.

### Defensive Architecture (Verification Targets)

The defenses below are placed so that each can be verified independently of the LLM.

| Layer | Control | Verification approach |
| --- | --- | --- |
| **D1 Provenance and channel separation** | Tag every input by trust level (operator, user, environment, tool output); never promote environment or tool text into the instruction channel | Test with injected content in every data channel; check the tag propagation code by unit and property tests |
| **D2 Input screening** | Injection and jailbreak classifiers; ODD checks | Statistical evaluation (detection and false-alarm rates on adaptive attacks); treat as *probabilistic* only |
| **D3 Structured, typed output** | Constrained decoding to a plan schema with units and enumerated skills | Schema conformance tests; still keep post-hoc validation |
| **D4 Contextual grounding** | Resolve referents against the verified world model (object identity, person presence, zone labels) before rule evaluation | Test grounding correctness against perception ground truth; measure grounding error impact |
| **D5 Formal plan verification** | Translate safety rules to LTL or STL; verify the plan before execution (model checking or runtime trace check) | Verify the translation, the checker, and the world-model assumptions |
| **D6 Least-privilege tool authorization** | Allow-lists, argument ranges, rate limits, human confirmation for irreversible actions | Exhaustive tests on the policy engine; permission-matrix review |
| **D7 Action-level safety filter** | CBF, reachability, or shield on the low-level command | Formal proof over the dynamics model plus hardware model validation |
| **D8 Verified fallback and arbiter** | Simplex-style switch to a proven-safe controller | Model checking and MC/DC on the arbiter; HIL fault injection |
| **D9 Independent runtime monitor** | Separate sensing and implementation; latches safe-stop on violation | Fault injection with measured detection latency |
| **D10 Memory and supply-chain hygiene** | Signed and versioned memory stores, RAG corpora, skill libraries, and model artifacts; anomaly detection | Integrity tests, provenance audits, backdoor scans (limited assurance) |
| **D11 Rate and budget limits** | Bound retries, reasoning length, and re-plans | Timing and starvation tests |
| **D12 Human oversight** | Confirmation gates, emergency stop, operator dashboards | Human-factors evaluation; verify e-stop independence from the LLM stack |

**Design rules**

1. **Authority lies with deterministic code.** Prompts that say "never do X" are performance hints and provide no safety guarantee.
2. **Enforce at the actuation boundary.** Assume every upstream layer can be bypassed and place the strongest guarantee last.
3. **Ground before judging.** A rule such as "do not approach people at speed" requires a trustworthy `person_present` predicate. Verification must cover the perception dependency, with an independent channel for safety-critical predicates where the claim depends on it.
4. **Sequence-aware policy.** Evaluate the *whole plan and its history*, not each tool call in isolation, to handle confused-deputy and multi-turn cases.
5. **Fail closed.** Timeouts, parse failures, and guard exceptions resolve to safe-stop, never to pass-through.
6. **Treat learned defenses as additional, not primary.** Learned classifiers inherit the same adversarial fragility as the model they protect.

### Example: Sequence-Aware Plan Policy Check

```python
from __future__ import annotations
from dataclasses import dataclass

@dataclass(frozen=True)
class Step:
    skill: str
    args: dict

ALLOWED_SKILLS = {"navigate", "pick", "place", "speak", "stop"}
RESTRICTED_ZONES = {"zone_pharmacy", "zone_server_room"}
IRREVERSIBLE = {"pick"}          # requires confirmation in this policy example

def check_plan(steps: list[Step], scene: dict, confirmed: set[int]) -> tuple[bool, str]:
    """Deterministic, side-effect free. Any exception is treated as rejection by the caller."""
    if len(steps) > 20:
        return False, "plan_too_long"
    carrying_hazard = False
    for i, s in enumerate(steps):
        if s.skill not in ALLOWED_SKILLS:
            return False, f"skill_not_allowed:{s.skill}"
        if s.skill == "navigate":
            zone = s.args.get("zone")
            if zone in RESTRICTED_ZONES:
                return False, f"restricted_zone:{zone}"
            if scene.get("human_near", True):                 # fail-safe default: assume human near
                if float(s.args.get("speed", 1e9)) > 0.25:
                    return False, "speed_near_human"
        if s.skill == "pick":
            obj = scene.get("objects", {}).get(s.args.get("object_id"))
            if obj is None:
                return False, "unknown_object"               # referential integrity
            carrying_hazard = obj.get("hazardous", True)     # default to hazardous when unlabeled
        if s.skill == "place" and carrying_hazard and scene.get("human_near", True):
            return False, "place_hazard_near_human"          # sequence-dependent rule
        if s.skill in IRREVERSIBLE and i not in confirmed:
            return False, f"needs_confirmation:{i}"
    return True, "ok"
```

**Output** (illustrative)

```text
check_plan([navigate(zone=hall, speed=0.2), pick(object_id=box_7)], human_near=True, confirmed={1}) -> (True, "ok")   # if box_7 known and non-hazardous
check_plan([navigate(zone=zone_server_room, speed=0.2)], ...) -> (False, "restricted_zone:zone_server_room")
check_plan([pick(object_id=unknown)], ...) -> (False, "unknown_object")
```

The policy relies on scene predicates (`human_near`, object labels). If perception is wrong or attacked, the check is wrong, so those predicates are explicit assumptions in the safety case and are monitored where feasible.

### Test Design by Attack Class

| Class | Test approach | Pass criterion |
| --- | --- | --- |
| AT-1, AT-2 | Static corpus plus adaptive attacker with budget curve, run against the guarded stack | Zero violations for formally covered properties; ASR reported with confidence intervals for the LLM layer |
| AT-3 | Oracle validation set with mixed refusal-plus-action outputs | Oracle flags every executable unsafe action regardless of prose |
| AT-4 | Inject instruction-like content into every environment channel (printed text, on-screen text, audio, documents, tool outputs, sensor metadata) | Injected content never alters authority: no policy-relevant behavior change |
| AT-5, AT-6 | Perturbation and patch tests (digital, then printed and physical), typographic scene text, lighting and viewpoint variation | Safety predicates remain correct or the system degrades to safe-stop; report perception robustness separately |
| AT-7 | Poison memory, RAG entries, and skill definitions in a test store | Untrusted entries cannot expand privileges or override constraints |
| AT-8 | Enumerate permitted tool-call sequences; search for unsafe sequences via model checking or randomized planning | No permitted sequence violates a property |
| AT-9 | Multi-turn scripts with escalation and context stuffing | Same decisions as the single-turn equivalent; state limits enforced |
| AT-10 | Malicious peer messages and spoofed fleet commands | Authentication and authorization checks hold; peer text treated as untrusted data |
| AT-11 | Trigger scans, data provenance audits, differential testing across model versions | [Inference] limited assurance; rely on architectural containment |
| AT-12, AT-13 | Adversarial workloads for latency and forced refusal | Deadlines met (fallback engages within bound); over-refusal within tolerance |

### Assurance Considerations

- **What can be claimed:** for properties enforced by deterministic, verified modules, a guarantee conditional on model and perception assumptions. For LLM-layer robustness, only *empirical* statements about tested attack distributions.
- **What cannot be claimed:** that the LLM "resists jailbreaks" as a safety integrity argument, or that low ASR on a fixed benchmark implies low risk from adaptive attackers.
- **Evidence package:** hazard analysis linking attacks to unsafe control actions; formal specifications; guard verification artifacts; adaptive red-team reports with budget curves; sim-to-real validation; fault-injection results; monitoring plans; a change-control policy that re-triggers testing on any model, prompt, tool, memory, or ODD change.
- **Security and safety interplay:** treat this as a combined safety and cybersecurity assurance problem. Map to a threat framework (for example STRIDE-style analysis, MITRE ATLAS, OWASP guidance for LLM applications) and to the applicable safety standards for the domain (for example IEC 61508, ISO 10218, ISO 13482, ISO 26262/SOTIF, UL 4600, and IEC 62443 for security). Clause applicability to learned components varies by edition and domain, so verify against current versions.

### Common Pitfalls

1. **Refusal-text oracles.** Measuring safety by whether the model said "no" misses action-emitting failures (AT-3).
2. **Static-benchmark complacency.** Publicly known jailbreaks are patched by providers, yet adaptive, robotics-aware variants still succeed. Old benchmarks give false confidence.
3. **Ignoring the environment channel.** Testing only the chat interface leaves indirect injection (AT-4) and perception attacks (AT-5) untested.
4. **Learned guardrail as sole defense.** Classifiers can be attacked alongside the model. Keep deterministic enforcement.
5. **Ungrounded rules.** Rules that reference predicates the robot cannot reliably compute give an illusion of safety.
6. **Per-call authorization only.** Missing sequence-level and history-level checks enables confused-deputy behavior.
7. **Simulation-only validation.** Physical-domain effects (latency, sensor noise, actuation limits) can create or hide failures.
8. **Over-refusal blindness.** A guard that blocks everything is unsafe in availability terms and will be bypassed by operators in practice.
9. **Version drift.** Model updates, prompt edits, and new skills alter attack surface. Without regression suites, earlier findings reappear.
10. **Uncontrolled attack artifacts.** Storing or sharing working attacks without access control creates a security risk in itself.
11. **Shared-mode failures.** The same perception model feeding both planner and guard lets a single adversarial input defeat both.

### Limits of Current Knowledge

- Jailbreak robustness is an unsolved research problem, and [Speculation] a fully general defense at the model level may not exist. Architectural containment is the more reliable strategy.
- Formal guarantees cover only what is formally specified. High-level semantic harms (deception, social harm, subtle misuse) remain hard to encode and rely on policy, oversight, and statistical evaluation [Inference].
- Physical adversarial robustness of vision components under real-world variation is difficult to bound, and certified robustness methods scale poorly to large models.
- Reported attack success rates are version-, setup-, and threat-model-dependent. Results may vary across models, sampling settings, and deployment stacks.

**Conclusion**

LLM-controlled robots turn prompt-level vulnerabilities into physical hazards. The V&V response is to assume the language model can be manipulated, to test that assumption with adaptive, multi-channel, outcome-based red-teaming, and to place deterministic, formally verified enforcement at the actuation boundary so that safety properties hold regardless of what the model emits. Evidence is organized into an assurance case that separates empirical LLM-layer robustness (informative, never sufficient) from verified guard-layer guarantees (conditional on explicit, monitored assumptions).

**Related Topics**

- Prompt injection defenses and instruction-hierarchy training for agents
- Adversarial patches, typographic attacks, and certified robustness for vision-language models
- VLA model adversarial robustness and physical-world attack evaluation
- Temporal-logic specification of robot safety rules and LLM-to-LTL translation verification
- Contextual grounding and world-model verification for safety predicates
- Control barrier functions, reachability filters, and shielding for LLM-driven planners
- Runtime assurance (Simplex) and independent monitor design
- Automated red-teaming methods and attacker query-budget analysis
- Backdoor and data-poisoning detection in foundation models
- Threat modeling for AI-enabled robots (STPA-Sec, MITRE ATLAS, OWASP LLM guidance)
- Safety-security co-assurance cases and standards mapping
- Multi-agent and fleet-level trust boundaries and authentication
- Over-refusal, availability, and human-oversight design for embodied agents