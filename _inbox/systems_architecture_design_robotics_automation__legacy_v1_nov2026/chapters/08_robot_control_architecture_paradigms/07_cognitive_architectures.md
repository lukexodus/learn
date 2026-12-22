## Cognitive Architectures


### Scope and Context

A **cognitive architecture** is a fixed, domain-independent computational framework that specifies the *infrastructure* of an intelligent agent: memory systems, representations, processing mechanisms, learning, and the cycle by which perception, reasoning, and action are coordinated. Knowledge and skills for a particular task are then loaded into this infrastructure. The concept originates in cognitive science and AI (Newell's "unified theories of cognition") and has been adopted in robotics as a way to build agents that reason, remember, learn, and act coherently over long periods.

In robotics, cognitive architectures sit conceptually above or alongside the control paradigms described by three-layer and skill-based designs. They typically provide the **deliberative and memory-centric** part of the system (goal management, working memory, long-term knowledge, learning, attention, and sometimes natural-language interaction), while fast reactive control remains in lower layers.

**Terminology refresher:**

- **Working memory**: A limited-capacity store holding the currently relevant state (goals, percepts, retrieved knowledge) that drives the next decision.
- **Long-term memory**: Persistent stores, commonly divided into procedural (how to act), semantic (facts and concepts), and episodic (past experiences).
- **Production system**: A rule-based formalism where condition-action rules (productions) match against working memory and fire to change it or trigger actions.
- **Decision cycle**: The repeated loop of perceiving, matching knowledge, selecting an operator or action, and applying it.
- **Chunking / compilation**: Learning mechanisms that convert the results of deliberate problem solving into fast, reusable rules.
- **Symbol grounding**: Linking internal symbols to sensor data and actuator commands.
- **Unified theory of cognition**: A single architecture claiming to explain many cognitive phenomena with one set of mechanisms.

---

### 1. Purpose and Motivation

| Need in long-lived, autonomous robots | How cognitive architectures respond |
| --- | --- |
| Retain and reuse experience across tasks | Explicit long-term memories and learning mechanisms |
| Flexible goal handling and multitasking | Goal stacks, goal hierarchies, or deliberative goal managers |
| Human-like interaction and explanation | Symbolic or semantic knowledge, traceable reasoning cycles |
| Generality across domains | Domain-independent mechanisms with task-specific knowledge loaded on top |
| Attention and resource limits | Bounded working memory, selective attention, cost-aware retrieval |
| Integrating diverse reasoning (planning, perception, language) | Common representational substrate and control cycle |

Cognitive architectures aim at **breadth and generality**, whereas classic robot architectures aim at **reliable control of a specified task**. In practice, robotics uses them for high-level cognition and relies on conventional control for motion.

---

### 2. Core Components

```mermaid
flowchart TB
    ENV[Environment] --> PERC[Perception / Sensory Buffers]
    PERC --> WM[(Working Memory)]
    GM[Goal / Motivation Manager] --> WM
    subgraph LTM[Long-Term Memory]
        PM[(Procedural Memory: rules, skills)]
        SM[(Semantic Memory: facts, concepts)]
        EM[(Episodic Memory: past experiences)]
    end
    WM <--> PM
    WM <--> SM
    WM <--> EM
    WM --> DEC[Decision / Action Selection]
    DEC --> ACTM[Motor / Action Interface]
    ACTM --> ENV
    DEC --> LRN[Learning Mechanisms]
    LRN --> LTM
    ATT[Attention / Control] --> WM
```

| Component | Role |
| --- | --- |
| Perception module | Converts sensor data into representations placed in working memory |
| Working memory | Holds current state, active goals, and retrieved content; capacity-limited |
| Procedural memory | Rules, productions, or skills that propose or perform actions |
| Semantic memory | Declarative knowledge about objects, categories, relations |
| Episodic memory | Time-indexed records of experiences for recall and learning |
| Decision procedure | Selects among candidate actions, operators, or goals |
| Learning mechanisms | Reinforcement learning, chunking, memory consolidation, statistical learning |
| Action interface | Sends commands to skills or controllers |
| Meta-level control | Monitors and directs reasoning (attention, time allocation) |

---

### 3. Major Families

| Family | Core idea | Representative systems |
| --- | --- | --- |
| Symbolic / production-based | Knowledge as rules over symbolic working memory; cyclic match-select-apply | Soar, ACT-R, EPIC |
| Emergentist / connectionist | Cognition emerges from distributed neural computation | Neural-network based and neuromorphic models, Leabra-style systems |
| Hybrid | Symbolic and subsymbolic components integrated | CLARION, LIDA, Sigma, OpenCog (with probabilistic and graph-based knowledge) |
| Robot-oriented deliberative | Cognitive-style reasoning integrated with robot control | CRAM (Cognitive Robot Abstract Machine), ROS-integrated Soar, RoboCog-style architectures |
| Developmental / motivational | Agent learns skills through intrinsic motivation and interaction | iCub-related architectures, intrinsic motivation frameworks |

The taxonomy is not sharp; many systems blend approaches, and terminology varies across surveys.

---

### 4. Soar

**Soar** (State, Operator, And Result), developed by Laird, Newell, and Rosenbloom, is a symbolic architecture in which all deliberate behavior is the selection and application of **operators** in a **problem space**.

#### 4.1 Structure

- **Working memory**: A graph of attribute-value structures (state, input-link, output-link).
- **Procedural memory**: Production rules that propose, compare, and apply operators.
- **Semantic and episodic memory**: Added in later versions for declarative facts and experiences.
- **Reinforcement learning**: Adjusts numeric preferences of operator-selection rules.
- **Chunking**: Learns new rules from the results of subgoal reasoning.

#### 4.2 Decision Cycle

```mermaid
flowchart LR
    IN[Input phase: perception to working memory] --> PROP[Proposal: rules propose operators]
    PROP --> EVAL[Evaluation: preferences compared]
    EVAL --> SEL{Decision: unique operator selected?}
    SEL -->|yes| APPL[Application: rules apply operator]
    SEL -->|impasse| SUB[Create substate to resolve impasse]
    SUB --> PROP
    APPL --> OUT[Output phase: commands to output-link]
    OUT --> IN
```

When the decision procedure cannot select an operator (a tie, conflict, or no-change), an **impasse** occurs and Soar automatically creates a **substate** to reason about resolving it. Results returned from a substate can be compiled into new rules by chunking, converting slow deliberation into fast recall.

#### 4.3 Example: Soar-Style Rules (Illustrative Syntax)



```
sp {propose*pickup-block
   (state <s> ^io.input-link.block <b>
              ^gripper.status empty)
   (<b> ^reachable true)
-->
   (<s> ^operator <o> +)
   (<o> ^name pickup ^target <b>)
}

sp {apply*pickup-block
   (state <s> ^operator <o>
              ^io.output-link <out>)
   (<o> ^name pickup ^target <b>)
-->
   (<out> ^command pickup ^target <b>)
}
```

The proposal rule adds an operator candidate when conditions hold; the application rule writes a command to the output link, which a robot interface translates into a skill call. Syntax details vary across Soar versions.

**Key Points**

- Soar's **cycle time** is on the order of tens of milliseconds in typical implementations, so it is not suited to hard real-time control and is used above a reactive layer [implementation- and workload-dependent, requires measurement].
- Soar-based robot systems typically use Soar for task-level decisions and delegate motion to a separate control layer.

---

### 5. ACT-R

**ACT-R** (Adaptive Control of Thought, Rational), developed by Anderson and colleagues, is primarily a **cognitive modeling** architecture that predicts human behavior and timing.

#### 5.1 Structure

- **Modules**: Visual, manual, declarative memory, goal, and imaginal (problem state) modules, each with a **buffer** holding one chunk at a time.
- **Central production system**: Selects and fires one production per cycle based on buffer contents, with a nominal cycle of about 50 ms in the standard theory.
- **Declarative memory**: Chunks with **activation** governing retrieval probability and latency.

#### 5.2 Activation Equation

The activation of chunk $i$ combines base-level activation, spreading activation, and noise:

$$A_i = B_i + \sum_{j} W_j\, S_{ji} + \epsilon$$

where $B_i$ is base-level activation, $W_j$ the attentional weight of context element $j$, $S_{ji}$ the strength of association from $j$ to $i$, and $\epsilon$ a noise term.

The **base-level learning** equation captures recency and frequency of use:

$$B_i = \ln\!\left(\sum_{k=1}^{n} t_k^{-d}\right)$$

where $t_k$ is the time since the $k$-th use of the chunk and $d$ is a decay parameter (commonly about 0.5).

**Retrieval time** decreases with activation:

$$T_i = F\, e^{-A_i}$$

where $F$ is a latency factor.

**Example**: A chunk used 3 times, at 10 s, 100 s, and 1000 s ago, with $d = 0.5$:

$$B = \ln\!\left(10^{-0.5} + 100^{-0.5} + 1000^{-0.5}\right) = \ln(0.316 + 0.100 + 0.032) = \ln(0.448) \approx -0.80$$

Ignoring spreading activation and noise, $A \approx -0.80$, so with $F = 1\ \text{s}$ the retrieval time is $T = e^{0.80} \approx 2.2\ \text{s}$ (parameter values are illustrative and model-dependent).

ACT-R is used in robotics mainly for **human-like cognitive modeling**, human-robot interaction models, and prediction of human behavior, and less often as the primary control architecture.

---

### 6. Other Prominent Architectures

| Architecture | Distinguishing ideas |
| --- | --- |
| **CLARION** | Dual-representation: explicit (symbolic) and implicit (neural) knowledge in parallel; motivational and meta-cognitive subsystems |
| **LIDA** | Global Workspace Theory implementation: cyclic "cognitive cycle" with attention codelets competing to broadcast content |
| **OpenCog** | Weighted labeled hypergraph knowledge store (AtomSpace), probabilistic reasoning, evolutionary and pattern-mining learning; aimed at general intelligence research |
| **Sigma** | Graphical-architecture approach: factor graphs as a uniform substrate for both symbolic and probabilistic processing |
| **CRAM** | Robot-specific: plan language (CPL) with reasoning about plan parameters using a knowledge base; designed for everyday manipulation |
| **Subsumption-inspired cognitive layers** | Hybrid combos where cognitive modules configure reactive behaviors |
| **Neuromorphic / brain-inspired architectures** | Large-scale neural simulations and spiking systems targeting embodied cognition [research-stage] |

**Global Workspace Theory cycle (LIDA-style)**

```mermaid
flowchart TD
    SENS[Sensory input] --> PAM[Perceptual associative memory]
    PAM --> WSP[Workspace: current situational model]
    LT[(Episodic and declarative memory)] <--> WSP
    WSP --> COAL[Attention codelets form coalitions]
    COAL --> GW{Global workspace: winning coalition broadcast}
    GW --> LRN[Learning in all memories]
    GW --> ASEL[Action selection: procedural schemes]
    ASEL --> SMEM[Sensory-motor memory]
    SMEM --> ACT[Action execution]
```

The cycle repeats, with the winning coalition broadcast acting as the moment of "conscious" content in the theory; in engineering terms it is a competition-based attention and integration mechanism.

---

### 7. Cognitive Architectures in Robotics

#### 7.1 Integration Pattern

The cognitive architecture typically occupies the deliberative tier of a hybrid design; it does not replace the reactive tier.

```mermaid
flowchart TB
    subgraph COG[Cognitive Layer - 10 ms to seconds per cycle]
        WM[(Working Memory)]
        LTM[(Long-Term Memory)]
        DEC[Decision Cycle]
        LRN[Learning]
        WM <--> DEC
        LTM <--> DEC
        DEC --> LRN --> LTM
    end
    subgraph EXE[Executive / Skill Orchestration]
        SK[Skill Executive]
        MON[Execution Monitor]
    end
    subgraph CTL[Reactive Control - ms]
        CT[Controllers and Reflexes]
    end
    SENS[Sensors] --> CT
    SENS --> PERC[Perception and Grounding]
    PERC --> WM
    DEC -->|operator / goal as skill call| SK
    SK -->|activate, parameterize| CT
    CT --> ACT[Actuators]
    CT -->|status, events| MON
    MON -->|percept: outcome, failure| PERC
```

**Key Points**

- Cognitive operators map to **skill invocations**; skill status and events return as **percepts** into working memory.
- Time-critical behavior (stability, collision reflexes) stays in the reactive layer.
- The cognitive layer should be **asynchronous and advisory** to lower layers so its latency cannot stall control.

#### 7.2 Grounding Interface Example

```python
# Bridge: cognitive architecture <-> robot skills
class CognitiveBridge:
    def __init__(self, arch, skills, world):
        self.arch, self.skills, self.world = arch, skills, world

    def perceive(self):
        """Ground sensor data into symbolic percepts with hysteresis."""
        for pred in self.world.grounded_predicates():        # e.g. holding(box), at(cup, table)
            self.arch.working_memory.set(pred.name, pred.args, confidence=pred.conf)

    def act(self):
        """Translate selected operators into skill calls."""
        for op in self.arch.pending_operators():
            skill = self.skills.lookup(op.name)
            if skill is None:
                self.arch.report_failure(op, "unknown_skill")   # never execute unregistered actions
                continue
            if not skill.start(op.params):
                self.arch.report_failure(op, skill.reason)

    def report(self):
        """Feed skill outcomes back as percepts."""
        for result in self.skills.poll():
            self.arch.working_memory.set("outcome", (result.name, result.status, result.reason))

    def run_cycle(self):
        self.perceive()
        self.arch.decision_cycle()      # bounded time, can be preempted
        self.act()
        self.report()
```

#### 7.3 Typical Robotic Uses

| Use | Role of the cognitive architecture |
| --- | --- |
| Long-term autonomy and task management | Goal management, learning from experience, retaining a map of task knowledge |
| Human-robot interaction | Dialogue context, shared knowledge, user modeling |
| Everyday manipulation (for example CRAM) | Reasoning about plan parameters using knowledge and simulation |
| Explanation and transparency | Traceable operator selections and rule firings |
| Learning from instruction and demonstration | Converting instructions into rules or skills stored in long-term memory |
| Prediction of human behavior | ACT-R style models of human timing and errors |

---

### 8. Memory Systems in Detail

#### 8.1 Working Memory Management

- Bounded capacity: forces prioritization and prevents unbounded matching cost.
- Decay or removal of stale content; timestamps for percept freshness.
- Confidence attached to grounded predicates from perception.

#### 8.2 Long-Term Memory

| Memory | Content | Retrieval | Robotic example |
| --- | --- | --- | --- |
| Procedural | Rules, skills, policies | Match on working memory | "If gripper empty and object reachable, propose pickup" |
| Semantic | Concepts, relations, object properties | Cue-based query | `cup is-a container`, `kitchen contains sink` |
| Episodic | Time-stamped experiences | Similarity or temporal cue | Recall of a previous failed grasp on a glossy object |

Episodic recall supports **case-based reasoning**: retrieve similar past situations and adapt their solutions.

#### 8.3 Forgetting and Memory Cost

Unbounded memory growth degrades retrieval speed and relevance. Mechanisms include activation decay, importance-based pruning, consolidation into semantic summaries, and storage budgets. The retrieval cost in a rule system rises with working-memory size and number of rules, so match complexity should be monitored.

---

### 9. Learning in Cognitive Architectures

| Mechanism | Description | Example |
| --- | --- | --- |
| Chunking / rule compilation | Convert problem-solving traces into fast rules | Soar chunking |
| Reinforcement learning | Update operator or action values from reward | Soar-RL, CLARION |
| Base-level and associative learning | Activation updates from use | ACT-R |
| Episodic accumulation | Store experiences for later retrieval | Robot logs of task episodes |
| Statistical and neural learning | Perception and implicit knowledge | CLARION implicit layer, learned perception front-ends |
| Instruction-based learning | Acquire tasks from natural-language or demonstration | Interactive task learning |

**Reinforcement learning update** (temporal-difference form for operator value $Q$):

$$Q(s,o) \leftarrow Q(s,o) + \alpha\big[r + \gamma\, Q(s',o') - Q(s,o)\big]$$

with learning rate $\alpha$, discount $\gamma$, reward $r$, and next state and operator $s', o'$ (SARSA form).

**Safety of learning**: Rules or values learned online can change behavior unpredictably. In robotic settings, learned knowledge should pass validation gates (simulation, constraint checks) or be confined to the deliberative layer, with safety enforced independently below.

---

### 10. Worked Example: Household Robot Using a Soar-Like Cognitive Layer

**Task**: "Bring me the red mug." The robot has a cognitive layer (operators over symbolic state), a skill layer (`navigate`, `detect`, `pick`, `hand_over`), and a reactive control layer.

**Working memory (initial, simplified)**



```
(state s1
   ^goal (g1 ^type deliver ^object red-mug ^to user)
   ^robot (r1 ^at living-room ^gripper empty))
```

**Long-term semantic knowledge**: `mug is-a container`, `mugs usually-in kitchen`, `kitchen adjacent-to living-room`.

**Decision trace**

| Cycle | Proposed operators | Selected | Effect |
| --- | --- | --- | --- |
| 1 | `find(red-mug)` | `find` | No known location; impasse triggers subgoal "where are mugs?" |
| 2 (substate) | Query semantic memory | `retrieve(kitchen)` | Result: search kitchen first; chunk learned |
| 3 | `navigate(kitchen)` | `navigate` | Skill runs; skill status returns as percept |
| 4 | `detect(red-mug)` | `detect` | Percept: `red-mug at counter`, confidence 0.9 |
| 5 | `pick(red-mug)` | `pick` | Skill succeeds; verification confirms `holding(red-mug)` |
| 6 | `navigate(user)`, then `hand_over` | in sequence | Goal satisfied; episode stored in episodic memory |

**Failure case**: `pick` reports `no_grasp`. The percept `outcome(pick, failed, no_grasp)` triggers a proposal for `re_perceive` and a retry with a different grasp; after repeated failure, the cognitive layer selects `ask_user_for_help`. Failure handling of this kind reuses the skill contracts and escalation logic of the executive layer.

**Output** (behavior): The second time the robot receives a similar request, chunked or learned knowledge directs it to the kitchen immediately, reducing deliberation time. The improvement magnitude depends on the architecture and knowledge, and must be measured.

**Illustrative timing** (requires measurement [Unverified]):

| Component | Time scale |
| --- | --- |
| Cognitive decision cycle | 20 to 100 ms |
| Skill orchestration tick | 10 to 100 ms |
| Reactive control loops | 1 to 10 ms |
| Whole delivery task | 60 to 180 s |

---

### 11. Evaluation Criteria

Cognitive architectures are compared on dimensions distinct from control performance:

| Criterion | Question |
| --- | --- |
| Generality | How broad a range of tasks can it handle with only knowledge changes? |
| Versatility | Can it operate across domains and modalities (perception, language, planning)? |
| Rationality | Does it select actions consistent with goals and knowledge? |
| Learning capability | What can it learn, how quickly, and does learning generalize? |
| Scalability | How do memory size and rule count affect cycle time? |
| Reactivity | Can it respond within needed time bounds? |
| Efficiency | Computational and memory cost per decision |
| Explainability | Can decisions be traced to knowledge and cycle events? |
| Real-time suitability | Are latency bounds analyzable? |
| Integration effort | How hard is connecting perception, skills, and knowledge bases? |

**Scalability model** (illustrative): for a rule-matching system, per-cycle match cost roughly scales as $O(|R| \cdot |W|)$ in naive matching, but RETE-style algorithms exploit incremental matching so cost depends more on the change in working memory per cycle than on total size [general property of the algorithm; actual performance is implementation-dependent].

---

### 12. Strengths

- **Generality**: A single decision framework reused across tasks by loading knowledge.
- **Long-term learning and memory**: Accumulating experience improves later performance.
- **Explainability**: Traceable operator selections and rule firings support transparency.
- **Support for complex, multi-step, knowledge-rich tasks** including instruction following and dialogue.
- **Common substrate** for integrating perception, language, reasoning, and action.
- **Cognitive plausibility** for human-robot interaction and modeling of human behavior.

---

### 13. Limitations and Pitfalls

#### 13.1 Real-Time Limitations

Decision cycles, memory retrieval, and reasoning have variable latency, and impasse handling can be unbounded. They are unsuitable for hard real-time loops. Keep them above a reactive layer and use timeouts on reasoning.

#### 13.2 Symbol Grounding Gap

Symbolic cognition depends on grounded predicates; noisy perception produces false facts that mislead reasoning. Use confidence values, hysteresis, and verification through sensing.

#### 13.3 Knowledge Engineering Burden

Rules, ontologies, and skill mappings require substantial manual effort and maintenance, and scale poorly without tooling. The architecture is domain-independent, but the knowledge is not.

#### 13.4 Integration Complexity

Interfacing a cognitive architecture with modern middleware, perception pipelines, and skill libraries requires bridging different representations and time scales. Interface errors are a leading source of failures.

#### 13.5 Unbounded Memory and Rule Growth

Accumulating rules and episodes can degrade performance and coherence. Apply forgetting, consolidation, and monitoring of cycle time.

#### 13.6 Verification and Safety Difficulty

Learned rules and emergent operator interactions complicate formal verification. Keep safety functions independent (reflexes, limiters, hardware safety chain) and validate learned knowledge before deployment.

#### 13.7 Evaluation and Reproducibility

Many architectures are research systems with limited benchmarks, varying versions, and few production deployments; claims about generality are hard to compare [general characterization].

#### 13.8 Mismatch with Modern Learning-Based Methods

Contemporary robotics increasingly uses large learned models for perception and policy. Combining these with symbolic cognitive architectures requires careful interface design, validation, and monitoring of outputs, since learned components can produce unreliable results without warning.

---

### 14. Design Guidelines

1. **Define the role of cognition**: use it for goal management, knowledge, learning, and interaction, not for closed-loop control.
2. **Preserve a reactive layer** with independent safety functions; the cognitive layer must not be able to disable them.
3. **Make operators map to registered skills** with explicit contracts; reject unknown actions.
4. **Ground carefully**: attach confidence and timestamps to percepts, and confirm effects by sensing.
5. **Bound reasoning time** with timeouts and anytime behavior; define default behavior when reasoning is late.
6. **Handle failures in escalating steps**: retry, alternate parameters, alternate skill, replan, request help, safe state.
7. **Manage memory**: define capacity, decay, and consolidation policies from the start.
8. **Log for replay**: working-memory snapshots, operator selections, rule firings, skill outcomes, and learned changes.
9. **Validate learning**: gate new rules or policies with simulation or constraint checks before they affect physical behavior.
10. **Start small**: a minimal knowledge base and a few skills, expanding after measuring cycle time and failure rates.

**Testing checklist**: impasse and timeout handling; stale or false percepts; unknown-skill rejection; memory growth over long runs; decision-cycle latency distribution (worst case, not mean); learned-rule regression; loss of cognitive layer while the robot is moving; fault injection at the grounding boundary.

---

**Key Points**

- Cognitive architectures provide a **domain-independent framework** of memories, a decision cycle, and learning mechanisms, with task knowledge loaded on top.
- Major examples include **Soar** (operators, impasses, chunking), **ACT-R** (modules, activation-based retrieval, human timing), **CLARION**, **LIDA**, **OpenCog**, **Sigma**, and robot-oriented **CRAM**.
- In robotics they occupy the **deliberative tier** of a hybrid design, mapping operators to skills and receiving skill outcomes as percepts.
- Their strengths are generality, long-term learning, and explainability; their weaknesses are real-time limits, the grounding gap, knowledge-engineering burden, and verification difficulty.
- Memory management, reasoning-time bounds, and independent safety layers are essential design elements.
- Integration quality (skill contracts, grounding, and failure handling) usually determines practical success more than the choice of architecture.

**Conclusion**

Cognitive architectures contribute the machinery for memory, reasoning, learning, and explanation that pure control-oriented architectures lack. In robotic systems they work best as the knowledge-driven deliberative layer of a hybrid stack, connected to skills through explicit contracts, grounded perception, and bounded-time interfaces, and always supported by fast reactive control and independent safety mechanisms beneath them. Performance, timing, and learning behavior vary with the specific architecture, version, knowledge base, and platform, so they should be validated by measurement and fault-injection testing on the target system.

**Related Topics**

- Three Layer Architectures
- Skill and Capability Based Architectures
- Soar and Production-System Programming
- ACT-R and Cognitive Modeling for Human-Robot Interaction
- Global Workspace Theory and LIDA
- CRAM and Knowledge-Enabled Robot Manipulation
- Knowledge Representation, Ontologies, and Semantic Memory for Robots
- Episodic Memory and Case-Based Reasoning
- Interactive Task Learning and Learning from Instruction
- Neuro-Symbolic Integration and Language-Model-Assisted Planning