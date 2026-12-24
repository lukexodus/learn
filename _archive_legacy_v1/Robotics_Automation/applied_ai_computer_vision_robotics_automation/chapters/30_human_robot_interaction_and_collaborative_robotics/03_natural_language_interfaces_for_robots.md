## Natural Language Interfaces for Robots


### Overview

Natural language interfaces (NLIs) for robots allow humans to specify goals, constraints, or corrections using spoken or typed language rather than programming interfaces, teach-pendants, or predefined gesture sets. The core technical challenge is **grounding** — mapping ambiguous, underspecified natural language onto the robot's concrete perceptual state (what objects exist, where they are) and its action space (what motions/skills it can execute). A command like "put the cup next to the red block" requires resolving referring expressions ("the cup," "the red block"), spatial relations ("next to"), and translating the result into an executable motion plan.

---

### Problem Decomposition

A natural language robot instruction-following pipeline generally decomposes into four subproblems:

1. **Language Understanding** — parsing the utterance into a structured representation (intent + arguments).
2. **Grounding** — mapping referring expressions and spatial/relational terms onto entities and locations in the robot's current perceptual scene.
3. **Task/Motion Planning** — converting the grounded, structured goal into a sequence of executable robot actions or a motion plan.
4. **Feedback and Clarification** — resolving ambiguity through dialogue, or reporting execution failure back in natural language.

```mermaid
flowchart LR
    A[Spoken/Typed Utterance] --> B[ASR - if spoken]
    B --> C[Language Understanding / Parsing]
    C --> D[Grounding Module]
    E[Scene Perception: Object Detection, Pose, Attributes] --> D
    D --> F{Ambiguous or Unresolvable?}
    F -- Yes --> G[Clarification Dialogue]
    G --> C
    F -- No --> H[Task/Motion Planner]
    H --> I[Robot Skill Execution]
    I --> J[Execution Monitoring]
    J --> K[Natural Language Feedback]
```

---

### 1. Language Understanding Approaches

#### Classical Semantic Parsing

Maps utterances to a formal logical representation, e.g., lambda calculus expressions or a domain-specific command grammar:



```
"pick up the red block" → pick(object=block, color=red)
"put it on the table"   → place(object=ref(it), location=table)
```

- **Combinatory Categorial Grammar (CCG) parsing** and **generalized grounding graphs (GGGs)** were foundational approaches (Tellex et al., early 2010s HRI work) mapping language directly to probabilistic graphical models over groundings.
- **Key Points**: Classical parsers are interpretable and data-efficient but brittle to linguistic variation outside their grammar coverage; they require substantial hand-engineering per domain.

#### LLM-Based Instruction Parsing

Modern systems typically use large language models (LLMs) to parse free-form instructions into structured action representations or directly into code/API calls.

- **Few-shot prompting** an LLM to emit a structured plan (JSON, PDDL-like goal predicates, or a domain-specific action DSL) given the instruction and a description of available robot skills.
- **Code-as-policies** style approaches: the LLM emits executable code that calls a fixed library of perception and motion primitives (e.g., `robot.pick(object_id)`, `robot.place(location)`), effectively using the LLM as a translator from language to a constrained API surface rather than as a planner over raw motor commands.

```python
# Simplified illustrative pattern: LLM-to-skill-call translation
# Not a specific product's actual API - illustrates the general pattern
# used by code-generation-based robot instruction following.

AVAILABLE_SKILLS = """
pick(object_name: str) -> bool
place(object_name: str, location_name: str) -> bool
move_to(location_name: str) -> bool
say(text: str) -> None
"""

def build_prompt(instruction, scene_objects):
    return f"""
You control a robot with these skills:
{AVAILABLE_SKILLS}

Visible objects in the scene: {scene_objects}

Instruction: "{instruction}"

Write a Python code snippet using only the skills above that
accomplishes the instruction. If the instruction references an
object not in the scene, call say() to ask for clarification
instead of guessing.
"""

# Example instruction: "move the blue mug to the shelf"
# Expected LLM output (illustrative):
generated_code = """
if pick("blue_mug"):
    place("blue_mug", "shelf")
else:
    say("I could not find the blue mug.")
"""
```

**Key Points**

- Constraining the LLM's output to a fixed, verifiable skill library (rather than free-form motor commands) is the dominant pattern for safety and reliability — the LLM performs high-level semantic translation, not low-level control.
- [Inference] LLM-based parsers generalize substantially better to linguistic variation and compositional instructions than hand-built grammars, but they introduce failure modes around hallucinated object references or skill calls that require explicit grounding verification before execution, rather than direct execution of the raw output.

---

### 2. Grounding: Connecting Language to Perception

Grounding resolves referring expressions ("the red block," "the mug on the left," "it") to specific entities in the robot's current scene representation, and resolves spatial language ("next to," "behind," "on top of") to geometric constraints.

#### Referring Expression Resolution

- Combines object detection/segmentation output (class labels, bounding boxes, color/attribute classifiers) with the noun phrase from the parsed instruction.
- **Vision-language grounding models** (e.g., CLIP-style joint embeddings, or open-vocabulary detectors like OWL-ViT/Grounding DINO-style architectures) allow matching free-form text descriptions directly to image regions, without requiring a fixed, closed set of object classes known in advance.
- Pronoun/anaphora resolution ("it," "that one") requires maintaining short-term dialogue state referencing recently mentioned or manipulated entities.

#### Spatial Relation Grounding

Spatial prepositions must be converted into geometric predicates over 3D object poses:

$$\text{"next to"}(A, B) \iff \|\,pos(A) - pos(B)\,\|_2 < \tau_{\text{proximity}}$$

More complex relations ("behind," "to the left of") require resolving a reference frame — egocentric (robot's view), allocentric (world frame), or addressee-centric (the human's view) — which is a well-documented source of ambiguity in human-robot spatial language.

**Key Points**

- Reference frame ambiguity ("left" from whose perspective?) is a persistent, well-documented failure mode in spatial language grounding and often requires explicit disambiguation via dialogue or a default convention communicated to the user upfront.
- Grounding confidence should be represented probabilistically; when multiple candidate objects satisfy a referring expression above some threshold, the system should trigger clarification rather than silently picking the highest-scoring candidate.

#### Handling Ambiguity via Dialogue

```mermaid
sequenceDiagram
    participant H as Human
    participant R as Robot System
    H->>R: "Pick up the block"
    R->>R: Grounding: 2 candidate blocks found (red, blue)
    R->>H: "There are two blocks - the red one or the blue one?"
    H->>R: "The red one"
    R->>R: Re-ground with color constraint - 1 candidate
    R->>R: Execute pick(red_block)
    R->>H: "Done - picked up the red block"
```

---

### 3. Task and Motion Planning from Grounded Instructions

Once the instruction is grounded to a structured goal, it must be converted into an executable plan:

- **Symbolic task planning**: The grounded goal is expressed as a goal predicate for a classical planner (e.g., PDDL-based planning, STRIPS-style operators), which sequences discrete skills.
- **Task and Motion Planning (TAMP)**: Integrates symbolic task sequencing with continuous motion feasibility checking (e.g., is there a collision-free grasp pose and arm trajectory for this pick action given current clutter), since a symbolically valid plan may be kinematically infeasible.
- **Direct skill invocation**: For simpler instruction sets, the grounded instruction maps directly to a single parameterized skill call (as in the code-generation example above) without a full planning stack.

Long-horizon, compound instructions ("clear the table, then wipe it, then set out three plates") require decomposition into an ordered subtask sequence, typically handled by prompting the LLM to emit a task list, or via classical hierarchical task network (HTN) planning if determinism and verifiability are required.

---

### 4. Feedback, Error Reporting, and Repair

A well-designed NLI reports execution status and failures in natural language, not just success/failure flags:

- **Grounded failure explanation**: "I couldn't reach the mug — it's behind the box" is more actionable than "action failed."
- **Corrective dialogue**: If the human observes an error, they should be able to issue a natural-language correction ("no, the other one") that the grounding module treats as a constraint refinement on the previous ambiguous set, rather than restarting understanding from scratch.

**Key Points**

- Execution monitoring must feed back into the language layer — a purely open-loop pipeline (parse → ground → plan → execute, with no feedback path) cannot recover gracefully from grounding errors or physical execution failures.
- [Inference] Systems that surface grounded, specific failure explanations are generally reported to improve user trust and correction efficiency compared to generic failure messages, though the magnitude of this effect is study- and task-dependent.

---

### Illustrative End-to-End Example

**Instruction:** "Hand me the screwdriver on the left, not the one near the drill."

1. **Parse**: `intent=hand_over, object=screwdriver, spatial_constraint=[left_of(?), not(near(drill))]`
2. **Ground**: Scene has two screwdrivers detected. Apply spatial filter: screwdriver_1 (left side, far from drill) satisfies both constraints; screwdriver_2 (near drill) is excluded by the negative constraint.
3. **Plan**: `pick(screwdriver_1) → move_to(handover_pose) → open_gripper()`
4. **Execute** with real-time monitoring (force/torque feedback confirms grasp before transit).
5. **Feedback**: "Here's the screwdriver on the left."

This example illustrates why negative constraints ("not the one near the drill") and multi-object disambiguation require grounding to operate over the *full* candidate set with all constraints jointly applied, rather than resolving the head noun ("screwdriver") first and treating spatial modifiers as an afterthought filter — a common source of grounding errors in naively pipelined systems.

---

### Design and Deployment Considerations

| Concern | Consideration |
| --- | --- |
| Latency | ASR + LLM parsing + grounding + planning must fit within a conversationally acceptable response window; cascading cloud API calls can introduce multi-second latency unsuitable for real-time correction ("stop, stop!") |
| Safety-critical commands | Stop/emergency commands should bypass the full NLU pipeline and route through a low-latency, high-reliability keyword/wake-word detector rather than depending on full language understanding |
| Hallucinated skill calls | LLM-generated code/plans should be validated against the actual available skill API and current scene state before execution, not executed directly |
| Multi-turn state | Dialogue state (recently referenced objects, ongoing task context) must persist across turns for pronoun and elliptical reference resolution |
| Multilingual / accented speech | ASR error rates directly propagate into downstream grounding errors; [Unverified] the degree of degradation is highly dependent on the specific ASR system and acoustic environment and should not be assumed uniform across deployments |

---

### Evaluation Approaches

- **Task success rate**: Fraction of instructions resulting in correct physical execution, evaluated end-to-end rather than at the language-parsing stage alone.
- **Grounding accuracy**: Precision of referring-expression-to-object resolution, independent of downstream execution success.
- **Clarification efficiency**: Number of dialogue turns required to resolve ambiguous instructions.
- **Generalization to unseen phrasing**: Performance on paraphrased or compositionally novel instructions not seen during development, distinguishing genuine language understanding from memorized command templates.

---

### Related Topics

- Vision-language grounding and open-vocabulary object detection
- Task and Motion Planning (TAMP)
- Dialogue state tracking for embodied agents
- Code-generation-based robot policies ("code as policies" paradigm)
- Human intent recognition and prediction
- Multimodal instruction following (combining language with pointing/gesture)
- Safety-rated command interruption and emergency stop design