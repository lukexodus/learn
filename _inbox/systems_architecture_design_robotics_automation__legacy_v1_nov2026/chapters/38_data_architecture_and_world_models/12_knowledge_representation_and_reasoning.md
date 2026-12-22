## Knowledge Representation and Reasoning


**Knowledge representation (KR)** is the discipline of encoding facts, relations, rules, and uncertainty about the world in a form a machine can store, query, and update. **Reasoning** is the set of procedures that derive new conclusions from that stored knowledge, such as deducing what must be true, estimating what is probably true, or searching for a sequence of actions that makes a goal true. In a robotic or automation system, KR&R is the layer that turns raw percepts and logs into objects, places, relations, tasks, constraints, and beliefs that planners, supervisors, and safety monitors can use.

A **world model** is a predictive model of environment dynamics, for example $\hat{o}_{t+1} = f_\theta(o_{\le t}, a_{\le t})$. Learned world models capture continuous, high-dimensional regularities well. Explicit knowledge representations capture discrete, compositional, long-horizon, and verifiable structure well. Practical architectures combine them: learned models supply perception and short-horizon prediction, and symbolic or structured knowledge supplies identity, semantics, constraints, goals, and explanations.

**Key Points**

- Choose representations by the question they must answer: geometry for "can I reach it," semantic graphs for "what is where," logic and rules for "what follows," planning languages for "what should I do," probabilities for "how sure am I," and temporal logic for "what must always or never happen."
- Every representation trades expressiveness against tractability. Richer languages let you say more but make reasoning slower or undecidable.
- Layer the knowledge (sensor data, metric maps, scene graphs, symbolic state, task knowledge) and define explicit **grounding** links between layers so each symbol is tied to evidence.
- Treat assertions as data with provenance, confidence, validity time, and source. A fact without these cannot be revised, audited, or trusted.
- Robots operate in an **open world** with partial observability. "Not observed" is not "does not exist." Represent unknown explicitly and let belief decay over time.
- Keep deliberative reasoning outside hard real-time loops, and keep safety-critical constraints in small, verifiable, independently executed monitors.
- LLMs and vision-language models are useful sources of semantic priors and task proposals, but their outputs are unverified assertions that require symbolic validation, grounding, and provenance.
- Test the knowledge base like software: schema validation, consistency checks, regression queries, and plan-level end-to-end tests.

---

### Role of Explicit Knowledge in Robot Architectures

#### Types of Knowledge a Robot Needs

| Knowledge type | Question it answers | Typical content | Typical representation |
| --- | --- | --- | --- |
| **Geometric / metric** | Where is it, can I reach it? | Poses, transforms, occupancy, meshes, kinematics | Frame trees, occupancy grids, signed distance fields, URDF |
| **Semantic / object** | What is it, what is it for? | Classes, attributes, parts, affordances | Ontologies, scene graphs, knowledge graphs |
| **Topological / spatial-relational** | What is near, inside, or connected to what? | Rooms, doors, containment, adjacency | Topological maps, qualitative spatial relations |
| **Procedural / task** | How do I do it? | Skills, preconditions, effects, recipes | PDDL operators, HTN methods, behavior trees, state machines |
| **Temporal** | When, how long, in what order? | Schedules, deadlines, durations, event order | Interval algebra, temporal logic, timelines |
| **Causal / dynamic** | What happens if I act? | Action effects, physical rules | Learned dynamics, simulators, causal graphs |
| **Epistemic / uncertainty** | What do I believe, and how strongly? | Beliefs, confidences, hypotheses | Probability distributions, belief states |
| **Normative / safety** | What must or must not happen? | Speed limits, keep-out zones, permissions | Temporal-logic specifications, rule sets, policies |
| **Self / capability** | What can I do, what is my state? | Capabilities, health, battery, payload | Capability models, diagnostic models |
| **Social / human** | Who is here, what do they want? | Roles, intents, preferences | User models, dialogue state |

#### Symbolic Knowledge versus Learned World Models

| Aspect | Learned latent world model | Explicit structured knowledge |
| --- | --- | --- |
| Strength | Continuous dynamics, perception, pixel or feature prediction | Compositional structure, long-horizon reasoning, constraints |
| Data needs | Large amounts of interaction data | Can encode expert knowledge directly, often from few examples |
| Generalization | Implicit, can fail unpredictably out of distribution | Explicit, generalizes by construction within the modeled vocabulary |
| Verifiability | Hard to certify formally | Amenable to formal checks and proofs |
| Explainability | Limited | Derivations and queries can be inspected |
| Weakness | Compounding prediction error, opaque failures | Modeling effort, brittleness to unmodeled situations, symbol grounding |

Hybrid designs are common. Object-centric world models predict per-object state that maps naturally onto scene-graph nodes. Learned models act as feasibility oracles that a symbolic planner calls. Symbolic constraints filter or rank the proposals of a learned policy. Symbolic abstractions are sometimes learned from skills and experience rather than hand-written, which is an active research area.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Ontology** | A formal, shared specification of concepts, relations, and axioms for a domain |
| **TBox / ABox** | In description logics, the terminological box holds class and property axioms, and the assertional box holds facts about individuals |
| **Knowledge base (KB)** | The stored collection of knowledge, usually a TBox plus ABox plus rules |
| **Triple** | A subject–predicate–object statement, the basic unit of RDF |
| **Knowledge graph** | A graph of entities and typed relations, often with attributes and provenance |
| **Scene graph** | A graph whose nodes are objects, places, or agents and whose edges are spatial or semantic relations |
| **Inference rule** | A rule that derives new facts from existing ones, such as a Horn clause $B_1 \wedge \dots \wedge B_n \rightarrow H$ |
| **Open-world assumption (OWA)** | Statements not known to be true are unknown, not false |
| **Closed-world assumption (CWA)** | Statements not derivable are treated as false |
| **Monotonic reasoning** | Adding facts never removes conclusions |
| **Non-monotonic reasoning** | New information can invalidate earlier conclusions (defaults, retraction) |
| **Symbol grounding** | The connection between a symbol and the perceptual or physical referent it stands for |
| **Anchoring** | Creating and maintaining over time the correspondence between symbols and the sensor data of the same physical object |
| **Affordance** | An action possibility an object offers to a particular agent, for example "graspable by this gripper" |
| **Belief state** | A probability distribution over possible world states given history |
| **Truth maintenance** | Bookkeeping that tracks why each derived fact holds, so that retraction propagates correctly |
| **Frame problem** | The difficulty of specifying what does not change when an action occurs |

---

### Representation Paradigms

#### Logic-Based Representations

| Logic | Capabilities | Reasoning cost (general case) | Robotics use |
| --- | --- | --- | --- |
| **Propositional logic** | Boolean facts and connectives | SAT is NP-complete | Configuration, constraint checking, SAT-based planning |
| **First-order logic (FOL)** | Objects, relations, quantifiers | Entailment is semi-decidable | General knowledge, rarely used unrestricted |
| **Horn clauses / Datalog / Prolog** | Rules with a restricted form | Datalog queries have polynomial data complexity | Rule-based inference, KnowRob-style KBs |
| **Description logics (DL)** | Class hierarchies, property restrictions, classification | Varies by logic; OWL 2 DL (SROIQ) is N2EXPTIME-complete | Ontologies, object categorization |
| **Answer set programming (ASP)** | Defaults, constraints, non-monotonic reasoning | NP-hard in general, with efficient solvers | Planning, diagnosis, configuration |
| **Situation / event calculus** | Actions and change over time in logic | Depends on fragment | Theory of action, cognitive robotics |

**Description logic example.** A class definition in DL notation:

$$\text{Mug} \sqsubseteq \text{Container} \sqcap \exists\,\text{hasPart}.\text{Handle}$$



$$\text{HandledObject} \equiv \text{PhysicalObject} \sqcap \exists\,\text{hasPart}.\text{Handle}$$

A DL reasoner can classify `Mug` as a subclass of `HandledObject`, check satisfiability of definitions, and infer class membership of individuals from their asserted properties. Real affordances such as graspability depend on the gripper and the object geometry, so a relational predicate like `graspable(object, gripper)` is more faithful than a pure class label.

The **OWL 2** profiles (EL, QL, RL) restrict the language to obtain better complexity: EL and RL support polynomial-time reasoning, and QL supports query rewriting to relational queries. Choosing a profile is a deliberate tractability decision.

#### Ontologies and Knowledge Graphs

Ontologies provide shared vocabulary and axioms. Several exist for robotics: the **IEEE 1872** standard family defines a core ontology for robotics and automation, and research frameworks such as **KnowRob** and the **SOMA** ontology family combine foundational ontologies with robot-specific concepts [verify current versions and scope]. General resources such as Wikidata or ConceptNet can supply common-sense and category knowledge, though coverage and accuracy for specific robot tasks vary.

A **knowledge graph** stores entities and relations as nodes and edges (RDF triples or a property graph). Embedding methods learn vector representations for link prediction. For example, the TransE scoring function is

$$f(h, r, t) = -\left\lVert \mathbf{h} + \mathbf{r} - \mathbf{t} \right\rVert$$

where $\mathbf{h}$, $\mathbf{r}$, $\mathbf{t}$ are learned embeddings of head entity, relation, and tail entity. Embeddings give soft, similarity-based completion, but they offer no logical guarantee, so treat their outputs as hypotheses.

#### Rule-Based and Production Systems

Rules encode domain knowledge as condition–action or condition–conclusion pairs. **Forward chaining** starts from facts and applies rules until no new facts appear, which suits event-driven updates. **Backward chaining** starts from a goal and searches for supporting facts, which suits on-demand queries. **Datalog** restricts rules so that evaluation terminates and has polynomial data complexity.

#### Planning and Task Representations

| Representation | Idea | Notes |
| --- | --- | --- |
| **STRIPS / PDDL** | Actions with preconditions and add/delete effects over a symbolic state | Standard for classical planning |
| **HTN (hierarchical task network)** | Tasks decomposed into subtasks by methods | Encodes procedural expertise, cuts search |
| **Behavior trees** | Hierarchical, reactive control structures | Widely used in robot execution layers |
| **Finite state machines / statecharts** | Explicit modes and transitions | Simple, verifiable, but can grow unwieldy |
| **Temporal planning formalisms** | Durations, concurrency, deadlines | Needed for time-critical tasks |

A STRIPS problem is a tuple $\langle P, A, s_0, G\rangle$ with propositions $P$, actions $A$, initial state $s_0 \subseteq P$, and goal $G \subseteq P$. Each action $a$ has preconditions $\text{pre}(a)$, add effects $\text{add}(a)$, and delete effects $\text{del}(a)$. Action $a$ is applicable in state $s$ when $\text{pre}(a) \subseteq s$, and the successor state is

$$s' = \left(s \setminus \text{del}(a)\right) \cup \text{add}(a)$$

Plan existence for propositional STRIPS is PSPACE-complete, so practical planners rely on heuristics and domain structure.

#### Probabilistic Representations

| Representation | Models | Typical use |
| --- | --- | --- |
| **Bayesian networks / factor graphs** | Dependencies among uncertain variables | Diagnosis, sensor fusion |
| **Occupancy and semantic grids** | Per-cell probability of occupancy or class | Mapping |
| **Hidden Markov models, Kalman and particle filters** | Latent state evolving over time | Tracking, localization |
| **POMDP** | Decision-making under partial observability | Active perception, search |
| **Probabilistic logic (ProbLog, Markov logic networks)** | Logic with probabilistic facts or weights | Relational reasoning with uncertainty |
| **Dempster–Shafer, fuzzy, possibility theory** | Alternative uncertainty calculi | Imprecise or conflicting evidence |

Exact inference in general Bayesian networks is NP-hard, and finite-horizon POMDP planning is PSPACE-complete, so systems use approximations and structure.

#### Spatial Representations and Scene Graphs

| Representation | Content | Strength |
| --- | --- | --- |
| **Frame tree (for example ROS `tf2`)** | Time-varying rigid transforms between coordinate frames | Compact, standard geometry backbone |
| **Occupancy grids / signed distance fields / meshes** | Free and occupied space | Collision checking, navigation |
| **Topological map** | Places and connections | Efficient long-range planning |
| **Semantic map** | Metric map labeled with classes | Task-relevant navigation |
| **3D scene graph** | Layers of nodes (for example rooms, places, objects, agents) with edges for containment, adjacency, and support | Compositional, queryable world state |
| **Qualitative spatial calculi (RCC-8, cardinal directions)** | Relations such as disconnected, externally connected, tangential proper part | Reasoning with coarse or uncertain geometry |

A scene graph is $G = (V, E)$ where each node $v \in V$ has a type, attributes, pose, and confidence, and each edge $e \in E$ has a relation label such as `on`, `in`, `near`, or `supports`. Hierarchical 3D scene graph systems built on metric-semantic SLAM (simultaneous localization and mapping) illustrate this idea at building scale [verify current systems].

#### Temporal Representations

- **Allen's interval algebra** defines 13 basic relations between time intervals (before, meets, overlaps, starts, during, finishes, equals, and their inverses).
- **Linear temporal logic (LTL)** specifies properties over infinite sequences using operators for always ($\Box$), eventually ($\Diamond$), next ($\bigcirc$), and until ($\mathcal{U}$).
- **Metric and signal temporal logic (MTL, STL)** add time bounds and real-valued signals.

Examples of specifications:

$$\Box\left(\text{human\_within\_2m} \rightarrow \text{speed\_below\_0.25}\right)$$



$$\Box\left(\text{request} \rightarrow \Diamond_{[0,30]}\,\text{delivered}\right)$$

A signal temporal logic formula has a **robustness** value that measures how strongly a trace satisfies or violates it. For $\varphi = \Box_{[0,T]}\left(d(t) \ge d_{\min}\right)$:

$$\rho(\varphi) = \min_{t \in [0,T]} \left(d(t) - d_{\min}\right)$$

A positive value means satisfaction with that margin, and a negative value means violation.

#### Embedding-Based and Neural Representations

Vector embeddings of images, clips, text, and graph nodes support similarity search, retrieval, and soft matching. They are useful as an index into other knowledge, and as a source of hypotheses, but they do not support exact deduction. Associate each embedding with the model version that produced it, because embeddings from different models are not comparable.

#### Comparison and Selection

| Need | Good fit | Poor fit |
| --- | --- | --- |
| Collision-free motion | Metric maps, signed distance fields | Ontologies |
| "Which objects are containers?" | Ontology plus class hierarchy | Occupancy grid |
| Long-horizon task sequencing | PDDL, HTN | End-to-end reactive policy alone |
| Tolerating noisy detections | Probabilistic or fuzzy representations | Pure Boolean facts |
| Provable safety constraints | Temporal logic with runtime monitors | Learned classifier alone |
| Finding "situations like this" | Embeddings plus vector index | Hand-written rules |
| Explaining a decision | Rules, derivations, plans | Opaque latent features |

```mermaid
flowchart TD
    A["What must the system decide?"] --> B{"Continuous geometry<br/>or physical feasibility?"}
    B -->|yes| G["Metric maps, frame trees,<br/>kinematics, collision models"]
    B -->|no| C{"Uncertain or noisy<br/>evidence?"}
    C -->|yes| P["Probabilistic models<br/>and belief states"]
    C -->|no| D{"Class hierarchies and<br/>relations between entities?"}
    D -->|yes| O["Ontology and knowledge graph,<br/>scene graph"]
    D -->|no| E{"Sequence of actions<br/>toward a goal?"}
    E -->|yes| PL["PDDL, HTN, behavior trees"]
    E -->|no| F{"Properties over time that<br/>must always hold?"}
    F -->|yes| T["Temporal logic specifications<br/>and runtime monitors"]
    F -->|no| S["Rules, retrieval,<br/>or embeddings"]
```

---

### Layered Knowledge Architecture and Grounding

(svg_diagram) The diagram shows five layers of knowledge. Abstraction flows upward, and goals and queries flow downward.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 500" width="100%" role="img" aria-label="Layered knowledge architecture for robot world knowledge">
<title>Layered Knowledge Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="500" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Layered Knowledge Architecture (svg_diagram)</text>
<rect x="20" y="50" width="640" height="60" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="2" />
<text x="340" y="75" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Task and Normative Knowledge</text>
<text x="340" y="95" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">goals, plans, skills, safety specifications, permissions</text>
<rect x="20" y="125" width="640" height="60" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="340" y="150" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Symbolic World State</text>
<text x="340" y="170" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">ontology, predicates, rules, beliefs with confidence</text>
<rect x="20" y="200" width="640" height="60" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="340" y="225" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Semantic Scene Graph</text>
<text x="340" y="245" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">rooms, places, objects, agents, relations, affordances</text>
<rect x="20" y="275" width="640" height="60" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="340" y="300" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Metric and Geometric Map</text>
<text x="340" y="320" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">frame tree, poses, occupancy, meshes, kinematic models</text>
<rect x="20" y="350" width="640" height="60" rx="8" fill="#eceff1" stroke="#455a64" stroke-width="2" />
<text x="340" y="375" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Sensor Data and Learned Features</text>
<text x="340" y="395" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">images, point clouds, joint states, embeddings, latent states</text>
<line x1="700" y1="405" x2="700" y2="55" stroke="#37474f" stroke-width="2" marker-end="url(#kra)" />
<line x1="745" y1="55" x2="745" y2="405" stroke="#37474f" stroke-width="2" marker-end="url(#kra)" />
<text transform="translate(686,230) rotate(-90)" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">abstraction and anchoring</text>
<text transform="translate(762,230) rotate(90)" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">goals and grounded queries</text>
<rect x="20" y="430" width="760" height="55" rx="8" fill="#fffde7" stroke="#f9a825" stroke-width="2" />
<text x="400" y="453" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" fill="#111111">Cross-cutting: Uncertainty · Provenance · Time and Staleness · Consistency Checks</text>
<text x="400" y="473" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" fill="#111111">Schema and Versioning · Access Control · Explanation</text>
</svg>

#### Symbol Grounding and Anchoring

Symbols such as `mug1` are only useful when tied to physical evidence. **Anchoring** maintains that tie as the object is observed, occluded, moved, and re-observed. The core operations are:

1. **Create** an anchor when an unmatched percept persists.
2. **Track** the anchor using motion and appearance models.
3. **Re-acquire** it after occlusion, using predicted location and appearance.
4. **Update** attributes and confidence from new evidence.
5. **Terminate or demote** the anchor when evidence of absence accumulates or staleness exceeds a threshold.

Data association between a predicted object state $\hat{\mathbf{z}}$ and a measurement $\mathbf{z}$ commonly uses the squared Mahalanobis distance

$$d^2 = (\mathbf{z} - \hat{\mathbf{z}})^\top S^{-1} (\mathbf{z} - \hat{\mathbf{z}})$$

where $S$ is the innovation covariance. A measurement passes the gate if $d^2 < \gamma$, where $\gamma$ is a chi-square quantile for the measurement dimension (for a three-dimensional position at 99 percent confidence, $\gamma \approx 11.34$). Assignment among several candidates is then solved with, for example, the Hungarian algorithm. Association errors create identity switches that corrupt the symbolic layer, so log association confidence and keep ambiguous hypotheses rather than forcing early commitment.

---

### The Runtime Knowledge Loop

```mermaid
flowchart LR
    S["Sensors and<br/>learned perception"] --> A["Anchoring and<br/>data association"]
    A --> K[("Knowledge base<br/>assertions with provenance")]
    K --> R["Reasoners<br/>rules, DL, probabilistic"]
    R --> K
    K --> P["Planner<br/>symbolic and geometric"]
    G["Goals and<br/>user requests"] --> P
    P --> X["Executive<br/>behavior trees, skills"]
    X --> C["Robot control"]
    C --> S
    X --> M["Monitors<br/>constraints and expectations"]
    M -->|"violation or surprise"| K
    M -->|"replan trigger"| P
    L["Learned models<br/>LLM, VLM, world model"] -->|"hypotheses, scores"| K
    L -->|"feasibility estimates"| P
```

Three properties make this loop robust:

- **Expectations and monitoring.** Every action carries expected effects. A monitor compares them with observations, and a mismatch becomes new knowledge (for example "the mug was not at the expected place") and may trigger replanning.
- **Single write path.** All changes go through an assertion interface that validates schema, attaches provenance, and records time, so consumers see a consistent view.
- **Separation of timescales.** Perception and control run at their own rates. Deliberative reasoning runs asynchronously and publishes results, so a slow query never blocks a control loop.

---

### Hands-On: Ontology and Queries with RDF, OWL-Style Axioms, and SPARQL

RDF (Resource Description Framework) represents knowledge as subject–predicate–object triples. RDFS (RDF Schema) adds class and property hierarchies. SPARQL is the query language, and its property paths such as `rdfs:subClassOf*` follow chains of relations.

```python
from rdflib import Graph

TTL = """
@prefix ex:   <http://example.org/robot#> .
@prefix rdf:  <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
@prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .

ex:Mug       rdfs:subClassOf ex:Container .
ex:Bowl      rdfs:subClassOf ex:Container .
ex:Box       rdfs:subClassOf ex:Container .
ex:Container rdfs:subClassOf ex:PhysicalObject .

ex:mug1  rdf:type ex:Mug  ; ex:locatedIn ex:Kitchen   ; ex:color "red" .
ex:bowl1 rdf:type ex:Bowl ; ex:locatedIn ex:Kitchen   ; ex:color "blue" .
ex:box1  rdf:type ex:Box  ; ex:locatedIn ex:Warehouse ; ex:color "brown" .
"""

g = Graph()
g.parse(data=TTL, format="turtle")

QUERY = """
PREFIX ex:   <http://example.org/robot#>
PREFIX rdf:  <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#>

SELECT ?obj WHERE {
  ?obj rdf:type/rdfs:subClassOf* ex:Container .
  ?obj ex:locatedIn ex:Kitchen .
}
"""

rows = sorted(str(r.obj).split("#")[-1] for r in g.query(QUERY))
print("Containers in the kitchen:", rows)
```

**Output**

```text
Containers in the kitchen: ['bowl1', 'mug1']
```

The query never mentions `Mug` or `Bowl`. The path `rdf:type/rdfs:subClassOf*` walks from an instance's asserted type up the class hierarchy, so class knowledge answers the question. `box1` is excluded because it is not in the kitchen.

#### Validating the Knowledge Base with SHACL

OWL reasoning is open-world: a missing property is merely unknown. A robot KB also needs **closed-world data validation**, such as "every physical object has exactly one location and a confidence between 0 and 1." SHACL (Shapes Constraint Language) expresses these checks, and tools such as pySHACL can run them [version-dependent tooling].

```turtle
@prefix sh:  <http://www.w3.org/ns/shacl#> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
@prefix ex:  <http://example.org/robot#> .

ex:PhysicalObjectShape
  a sh:NodeShape ;
  sh:targetClass ex:PhysicalObject ;
  sh:property [
    sh:path ex:locatedIn ;
    sh:minCount 1 ;
    sh:maxCount 1 ;
  ] ;
  sh:property [
    sh:path ex:confidence ;
    sh:datatype xsd:double ;
    sh:minInclusive 0.0 ;
    sh:maxInclusive 1.0 ;
    sh:maxCount 1 ;
  ] .
```

Use OWL or rules to infer, and use SHACL to enforce data quality at the point of assertion.

---

### Hands-On: Rule-Based Inference with Forward Chaining

The following minimal engine stores facts as tuples, treats strings beginning with `?` as variables, and applies rules until a fixed point (no new facts). Facts are iterated in sorted order so output is deterministic.

```python
def is_var(t):
    return isinstance(t, str) and t.startswith("?")

def unify(pattern, fact, binding):
    if len(pattern) != len(fact):
        return None
    b = dict(binding)
    for p, f in zip(pattern, fact):
        if is_var(p):
            if p in b and b[p] != f:
                return None
            b[p] = f
        elif p != f:
            return None
    return b

def match_all(conditions, facts, binding=None):
    binding = binding or {}
    if not conditions:
        yield binding
        return
    first, *rest = conditions
    for f in sorted(facts):
        b = unify(first, f, binding)
        if b is not None:
            yield from match_all(rest, facts, b)

def substitute(pattern, b):
    return tuple(b.get(t, t) if is_var(t) else t for t in pattern)

def forward_chain(base_facts, rules):
    facts, log = set(base_facts), []
    changed = True
    while changed:
        changed = False
        for name, conds, concl in rules:
            for b in list(match_all(conds, facts)):
                new = substitute(concl, b)
                if new not in facts:
                    facts.add(new)
                    log.append((name, new))
                    changed = True
    return facts, log

RULES = [
    ("R1_subclass_transitive",
     [("subclass", "?a", "?b"), ("subclass", "?b", "?c")], ("subclass", "?a", "?c")),
    ("R2_type_inheritance",
     [("isa", "?x", "?a"), ("subclass", "?a", "?b")], ("isa", "?x", "?b")),
    ("R3_location_transitive",
     [("on", "?x", "?y"), ("in", "?y", "?r")], ("in", "?x", "?r")),
    ("R4_graspable",
     [("isa", "?x", "?c"), ("graspable_class", "?c")], ("graspable", "?x")),
]

BASE = {
    ("subclass", "Mug", "Container"),
    ("subclass", "Container", "Object"),
    ("isa", "mug1", "Mug"),
    ("on", "mug1", "table1"),
    ("in", "table1", "kitchen"),
    ("color", "mug1", "red"),
    ("graspable_class", "Mug"),
}

facts, log = forward_chain(BASE, RULES)
for name, fact in log:
    print(name, fact)

hits = sorted({b["?x"] for b in match_all([("graspable", "?x"), ("in", "?x", "kitchen")], facts)})
print("Graspable objects in kitchen:", hits)
```

**Output**

```text
R1_subclass_transitive ('subclass', 'Mug', 'Object')
R2_type_inheritance ('isa', 'mug1', 'Container')
R2_type_inheritance ('isa', 'mug1', 'Object')
R3_location_transitive ('in', 'mug1', 'kitchen')
R4_graspable ('graspable', 'mug1')
Graspable objects in kitchen: ['mug1']
```

The derivation log is an explanation: each new fact names the rule that produced it. A production system would also store the supporting facts for each derivation (a **justification**) so that retraction can propagate correctly.

---

### Dynamic Worlds: Retraction, Truth Maintenance, and Staleness

A static rule engine is monotonic, but robot worlds change. When `mug1` is moved, derived facts such as `in(mug1, kitchen)` must be withdrawn.

| Strategy | How it works | Trade-off |
| --- | --- | --- |
| **Rematerialize from base facts** | Recompute all derived facts after a change | Simple and always consistent, cost grows with KB size |
| **Justification-based truth maintenance** | Store the supports of each derived fact and retract facts whose supports vanish | Efficient incremental updates, more bookkeeping |
| **Incremental view maintenance (Datalog)** | Update derived relations from deltas | Efficient, requires a suitable rule fragment |
| **Time-scoped assertions** | Facts carry validity intervals instead of being deleted | Preserves history and supports "as of" queries |

**Belief revision** studies how to change a belief set rationally when new information conflicts with it. The AGM postulates (Alchourrón, Gärdenfors, Makinson) characterize rational revision operators. In practice, robots resolve conflicts with confidence, recency, and source reliability, and they log the decision.

#### Staleness and Belief Decay

Because the robot cannot observe everything continuously, the confidence in an unobserved dynamic fact should decay. A simple model is exponential decay

$$c(t) = c_0\,e^{-\lambda (t - t_0)}, \qquad \lambda = \frac{\ln 2}{t_{1/2}}$$

where $t_0$ is the last observation time, $c_0$ the confidence then, and $t_{1/2}$ a class-specific half-life. For a small movable object with an assumed half-life of 30 minutes, $\lambda = 0.693/1800 \approx 3.85 \times 10^{-4}\ \text{s}^{-1}$, and after one hour $c = 0.25\,c_0$.

| Entity class | Illustrative half-life | Rationale |
| --- | --- | --- |
| Building structure | Effectively static | Rarely changes |
| Large furniture | Days to weeks | Occasionally rearranged |
| Small movable objects | Minutes to hours | Frequently moved by people |
| People and vehicles | Seconds | Highly dynamic |

These half-lives are placeholders. Estimate them from observed change rates in the deployment. Below a confidence threshold, a fact should be treated as "unknown, worth re-observing" rather than as true or false, which also gives the planner a reason to schedule information-gathering actions.

---

### Reasoning About Action: Planning

#### PDDL Domain and Problem

PDDL (Planning Domain Definition Language) separates a **domain** (types, predicates, actions) from a **problem** (objects, initial state, goal).

```lisp
(define (domain fetch)
  (:requirements :strips :typing)
  (:types robot item location)
  (:predicates
    (at ?r - robot ?l - location)
    (item-at ?i - item ?l - location)
    (holding ?r - robot ?i - item)
    (hand-empty ?r - robot)
    (connected ?a ?b - location))

  (:action move
    :parameters (?r - robot ?from ?to - location)
    :precondition (and (at ?r ?from) (connected ?from ?to))
    :effect (and (not (at ?r ?from)) (at ?r ?to)))

  (:action pick
    :parameters (?r - robot ?i - item ?l - location)
    :precondition (and (at ?r ?l) (item-at ?i ?l) (hand-empty ?r))
    :effect (and (holding ?r ?i) (not (item-at ?i ?l)) (not (hand-empty ?r))))

  (:action place
    :parameters (?r - robot ?i - item ?l - location)
    :precondition (and (at ?r ?l) (holding ?r ?i))
    :effect (and (item-at ?i ?l) (hand-empty ?r) (not (holding ?r ?i)))))

(define (problem bring-mug)
  (:domain fetch)
  (:objects r1 - robot mug1 - item dock kitchen living - location)
  (:init (at r1 dock) (hand-empty r1) (item-at mug1 kitchen)
         (connected dock kitchen) (connected kitchen dock)
         (connected kitchen living) (connected living kitchen))
  (:goal (item-at mug1 living)))
```

Planners such as Fast Downward and similar systems can solve problems in this format, and ROS integrations such as ROSPlan and PlanSys2 connect PDDL planning to robot execution [verify current maintenance status and versions]. A valid plan is `move r1 dock kitchen`, `pick r1 mug1 kitchen`, `move r1 kitchen living`, `place r1 mug1 living`.

#### STRIPS Semantics in Executable Form

The following breadth-first search applies the STRIPS transition rule directly, which makes the semantics concrete. It returns a shortest plan.

```python
from collections import deque

def make_actions(locs, edges, items):
    acts = []
    for a, b in edges:
        acts.append({"name": f"move {a}->{b}",
                     "pre": {("at", a)}, "add": {("at", b)}, "del": {("at", a)}})
    for i in items:
        for l in locs:
            acts.append({"name": f"pick {i}@{l}",
                         "pre": {("at", l), ("item_at", i, l), ("hand_empty",)},
                         "add": {("holding", i)},
                         "del": {("item_at", i, l), ("hand_empty",)}})
            acts.append({"name": f"place {i}@{l}",
                         "pre": {("at", l), ("holding", i)},
                         "add": {("item_at", i, l), ("hand_empty",)},
                         "del": {("holding", i)}})
    return acts

def bfs_plan(init, goal, acts):
    start = frozenset(init)
    queue, seen = deque([(start, [])]), {start}
    while queue:
        state, plan = queue.popleft()
        if goal <= state:
            return plan
        for a in acts:
            if a["pre"] <= state:
                nxt = frozenset((state - a["del"]) | a["add"])
                if nxt not in seen:
                    seen.add(nxt)
                    queue.append((nxt, plan + [a["name"]]))
    return None

locs = ["dock", "kitchen", "living"]
edges = [("dock", "kitchen"), ("kitchen", "dock"), ("kitchen", "living"), ("living", "kitchen")]
acts = make_actions(locs, edges, ["mug1"])
init = {("at", "dock"), ("item_at", "mug1", "kitchen"), ("hand_empty",)}
goal = {("item_at", "mug1", "living")}
print(bfs_plan(init, goal, acts))
```

**Output**

```text
['move dock->kitchen', 'pick mug1@kitchen', 'move kitchen->living', 'place mug1@living']
```

#### From Symbolic Plans to Executable Motion

A symbolic action such as `pick(mug1)` hides geometry: whether an inverse kinematics solution exists, whether the path is collision-free, and whether the grasp is stable. **Task and motion planning (TAMP)** couples the two levels:

- The symbolic planner proposes an action sequence.
- A geometric layer attempts to find continuous parameters (grasp pose, base placement, trajectories) that realize each action.
- Failures return to the symbolic level as new constraints, such as "grasp from the top is infeasible," so the planner proposes alternatives.
- Procedures called from the symbolic level to compute facts on demand (for example reachability or collision tests) are often called **semantic attachments**.

A learned dynamics model can act as a feasibility estimator in this interface, with the caveat that its predictions are estimates, not guarantees.

#### Execution Representations

Behavior trees structure execution as a tree of conditions, actions, and control nodes (sequence, fallback, parallel). They suit reactive recovery behavior, and libraries such as BehaviorTree.CPP are widely used in ROS 2 stacks, including navigation frameworks. Generate execution structures from verified plans where possible, and keep recovery logic explicit.

---

### Reasoning Under Uncertainty

#### Bayesian Belief Update

For hypotheses $H_i$ (for example, where an object is) and evidence $e$:

$$P(H_i \mid e) = \frac{P(e \mid H_i)\,P(H_i)}{\sum_j P(e \mid H_j)\,P(H_j)}$$

**Example: absence of detection is evidence, not proof.** A robot believes a mug is on the table with probability 0.80, on the shelf with 0.15, and elsewhere with 0.05. It views the table and the detector reports nothing. Assume the detector finds a present mug with probability 0.7 from this viewpoint (so a miss has probability 0.3 given the mug is on the table), and assume no false positives and that a miss is certain when the mug is elsewhere.

| Hypothesis | Prior | Likelihood of a miss | Unnormalized | Posterior |
| --- | --- | --- | --- | --- |
| On table | 0.80 | 0.3 | 0.240 | 0.545 |
| On shelf | 0.15 | 1.0 | 0.150 | 0.341 |
| Elsewhere | 0.05 | 1.0 | 0.050 | 0.114 |

The normalizer is $0.240 + 0.150 + 0.050 = 0.440$. Belief in the table drops from 0.80 to about 0.55 but does not reach zero, so a sensible policy takes another view of the table or checks the shelf, depending on cost.

#### Occupancy as Log-Odds

For a cell with occupancy probability $p$, the log-odds is $l(p) = \ln\frac{p}{1-p}$. Combining independent measurements $z_{1:t}$ with prior $p_0$ becomes an addition:

$$l_t = l_{t-1} + l(p(m \mid z_t)) - l(p_0)$$

```python
import math

def logit(p):
    return math.log(p / (1.0 - p))

def prob(l):
    return 1.0 / (1.0 + math.exp(-l))

l0 = logit(0.5)               # uninformative prior
l = l0
history = []
for p_meas in [0.7, 0.7, 0.7]:   # three consistent "occupied" readings
    l = l + logit(p_meas) - l0
    history.append(round(prob(l), 3))
print(history)

l = l + logit(0.4) - l0          # one contradictory "free-leaning" reading
print(round(prob(l), 3))
```

**Output**

```text
[0.7, 0.845, 0.927]
0.894
```

Repeated agreement raises confidence, and a single contradictory reading reduces it without erasing the accumulated evidence. The same additive pattern applies to semantic class evidence when measurements are conditionally independent, an assumption that is often violated and can make beliefs overconfident.

#### Belief States for Decision Making

In a partially observable Markov decision process (POMDP), the belief over hidden states $s$ is updated after action $a$ and observation $o$:

$$b'(s') = \eta\; O(o \mid s', a) \sum_{s} T(s' \mid s, a)\, b(s)$$

where $T$ is the transition model, $O$ the observation model, and $\eta$ a normalizer. Exact solutions are intractable beyond small problems, so approximate and online solvers are common. A cheaper pattern is **belief-aware symbolic planning**: assert only facts above a confidence threshold into the planner state, and add explicit information-gathering actions for facts below it.

---

### Temporal Reasoning and Safety Specifications

Safety and norm knowledge benefits from formal specification, because formal properties can be checked automatically and monitored at runtime. A typical specification set for a mobile manipulator:

| ID | Informal requirement | Formal sketch |
| --- | --- | --- |
| S1 | Never exceed the speed limit when a person is within 2 m | $\Box\left(\text{person\_within\_2m} \rightarrow v \le v_{\text{slow}}\right)$ |
| S2 | Never enter a keep-out zone | $\Box\,\neg\,\text{in\_keep\_out}$ |
| S3 | After a stop request, reach zero velocity within 1 s | $\Box\left(\text{stop\_req} \rightarrow \Diamond_{[0,1]}\,(v = 0)\right)$ |
| S4 | A delivery request is eventually completed or reported failed | $\Box\left(\text{req} \rightarrow \Diamond(\text{done} \vee \text{failed})\right)$ |

Satisfiability of LTL formulas and LTL model checking are PSPACE-complete in general, but runtime monitoring of a single trace is far cheaper, which is why monitors are practical on robots.

```python
def always_ge(signal, threshold):
    """Robustness of 'always (x >= threshold)': the smallest margin over the horizon."""
    return min(x - threshold for x in signal)

def eventually_ge(signal, threshold):
    """Robustness of 'eventually (x >= threshold)': the largest margin over the horizon."""
    return max(x - threshold for x in signal)

dist = [1.5, 1.0, 0.75, 1.25]      # metres to the nearest person over a window
print(always_ge(dist, 0.5))        # satisfied, with margin 0.25 m
print(always_ge(dist, 1.0))        # violated by 0.25 m
print(eventually_ge(dist, 1.25))   # reached the level with margin 0.25 m
```

**Output**

```text
0.25
-0.25
0.25
```

Safety-critical monitors should be small, independently implemented, and run on a path that does not depend on the learned or deliberative components they supervise. Whether a given monitor architecture meets a certification requirement depends on the applicable standard and the safety case, so confirm with the safety owner.

---

### Combining Learned Models with Symbolic Knowledge

#### Patterns

| Pattern | Description | Key safeguard |
| --- | --- | --- |
| **LLM as goal parser** | A language model maps an instruction to a structured goal (for example PDDL goal or JSON) | Validate against the schema and ontology, reject unknown symbols |
| **LLM or VLM as hypothesis source** | Proposes object categories, locations, or common-sense priors | Store as low-trust assertions with provenance |
| **Affordance grounding** | Combine language-model preference with a grounded estimate of success, for example scoring each candidate action by $p(\text{useful}) \cdot p(\text{success} \mid s, a)$ | Calibrate the success estimator |
| **Retrieval-augmented reasoning** | Queries to the KB supply grounded facts to a language model | Return facts with confidence and age |
| **Scene-graph generation from vision** | A VLM or detector produces nodes and relations | Confidence per edge, temporal filtering, association checks |
| **Learned dynamics as feasibility oracle** | A world model predicts action outcomes for a planner | Report model uncertainty, verify on execution |
| **Predicate and operator learning** | Symbols and action models are learned from experience | Evaluate abstraction quality, keep human review |

#### Guardrails

Language-model outputs can be fluent and wrong. A defensible architecture treats them as proposals:

1. **Constrain** outputs to a schema or grammar.
2. **Ground** every referenced entity against the KB, and reject or query for unresolved references.
3. **Verify** proposed plans with a symbolic validator and, where possible, simulate them.
4. **Bound** authority: a proposal never bypasses safety monitors or permissions.
5. **Record** the source model, version, prompt or query identifier, and confidence on any assertion derived from it.

---

### Knowledge Base Design

#### Assertion Data Model

Treat each statement as a record with context, not a bare triple. Named graphs, RDF-star, or reification can carry this metadata in RDF stores, and property graphs can attach it to edges.

```json
{
  "assertion_id": "a-91f3",
  "subject": "obj:mug1",
  "predicate": "locatedIn",
  "object": "place:table1",
  "truth": "believed",
  "confidence": 0.82,
  "observed_at": "2026-10-24T03:41:06.912Z",
  "valid_from": "2026-10-24T03:41:07Z",
  "valid_until": null,
  "frame": "map",
  "source": {"type": "perception", "module": "detector@3.1.0"},
  "derivation": null,
  "kb_schema_version": "2.4.0"
}
```

A derived assertion carries its justification:

```json
{
  "assertion_id": "a-91f4",
  "subject": "obj:mug1",
  "predicate": "locatedIn",
  "object": "place:kitchen",
  "truth": "derived",
  "confidence": 0.82,
  "derivation": {"rule": "R3_location_transitive", "support": ["a-91f3", "a-12c0"]}
}
```

Derived confidence needs a stated combination rule, for example the minimum of the supports for conservative reasoning, or a product under an independence assumption. Document the choice, since it determines how errors propagate.

#### Open Versus Closed World

| Question | Open-world answer | Closed-world answer | Safe default for robots |
| --- | --- | --- | --- |
| "Is there an obstacle at x?" | Unknown if unobserved | No (if not recorded) | Treat unobserved as unknown, and plan conservatively |
| "Does the mug have a handle?" | Unknown unless asserted | No | Use class defaults with low confidence, then verify |
| "Is this record complete?" | Cannot conclude | Yes | Use closed-world validation (SHACL) for data quality only |

Use three-valued truth (true, false, unknown) and make the planner and safety layer handle the unknown value explicitly.

#### Storage Options

| Store type | Strengths | Limits | Typical use |
| --- | --- | --- | --- |
| **Triple store (RDF)** | Standards (SPARQL, OWL, SHACL), reasoning support | Write throughput and temporal handling vary | Ontology-backed semantic KB |
| **Property graph database** | Flexible attributes on nodes and edges, graph traversal | Reasoning is usually external | Scene graphs, relationship queries |
| **Relational / columnar tables** | Mature, strong consistency, analytics | Awkward for deep graph traversal | Episode indexes, assertions with time |
| **In-memory structures** | Very low latency | Volatile, limited size | Working memory, scene graph cache |
| **Prolog or Datalog engines** | Rules and queries in one language | Scalability depends on engine | Rule-heavy reasoning |
| **Vector index** | Similarity search over embeddings | No logical semantics | Retrieval, retrieval of similar situations |

A common design is two tiers: a fast in-memory **working memory** (current scene graph and beliefs) and a durable **long-term store** (history, ontology, semantic maps). Changes in working memory are written through to long-term storage with timestamps.

#### Service Interface Sketch

```text
Assert(assertion[])        -> accepted_ids[], rejected[{id, reason}]
Retract(ids[] | pattern)   -> retracted_ids[]
Query(language, text, as_of_time, min_confidence, timeout_ms) -> bindings[]
Subscribe(pattern, min_confidence)  -> stream<ChangeEvent>
Explain(assertion_id)      -> derivation_tree
```

Key behaviors: validate on write, apply a single serialized update order, support "as of" queries for reproducibility, bound query time, and publish change events so planners and monitors react to updates instead of polling.

#### Latency and Placement

Keep knowledge queries out of hard real-time control loops. Hot facts needed at control rates (current frame transforms, safety zones) live in dedicated low-latency structures. Deliberative queries such as planning and semantic search run at lower rates (often fractions of a hertz to a few hertz, depending on the application) and use caches with explicit invalidation on change events.

#### Versioning and Evolution

The ontology, rules, and schema evolve like software. Version them with semantic versions, record the versions used by each plan or decision, and use additive changes where possible. A renamed predicate or changed unit is a breaking change that requires migration and validation. Keep regression queries that must return known answers after every change.

---

### Complexity and Tractability

| Task | Complexity (general case) | Practical consequence |
| --- | --- | --- |
| Propositional satisfiability | NP-complete | Efficient solvers work well on many structured instances |
| First-order entailment | Semi-decidable | Restrict the language |
| OWL 2 DL reasoning (SROIQ) | N2EXPTIME-complete | Use profiles (EL, QL, RL) or smaller ontologies |
| OWL 2 EL / RL reasoning | Polynomial time | Scales to large ontologies |
| Datalog query evaluation (data complexity) | Polynomial time | Good fit for rule-based fleets of facts |
| Classical propositional planning | PSPACE-complete | Heuristic search and domain structure |
| Exact Bayesian network inference | NP-hard (and #P-hard for counting) | Approximate inference, exploit structure |
| Finite-horizon POMDP planning | PSPACE-complete | Online approximations, belief thresholds |
| LTL satisfiability and model checking | PSPACE-complete | Monitor traces at runtime, verify small models |

The practical lesson is **expressiveness–tractability trade-off**: pick the least expressive language that captures the needed distinctions, and keep unrestricted reasoning off the critical path.

---

### Worked Example: "Bring Me the Red Mug from the Kitchen"

1. **Parse and ground the request.** A language model proposes the structured goal `{task: deliver, item: {class: Mug, color: red}, from: Kitchen, to: User.location}`. The system checks every symbol against the ontology and KB. `Mug` and `Kitchen` resolve, and `User.location` is resolved from the person-tracking module with a confidence value.
2. **Query for candidates.** A query for red instances of `Container` (which includes `Mug` by the class hierarchy) located in the kitchen returns `mug1` with confidence 0.82 and an age of 4 minutes, which is above the staleness threshold.
3. **Infer affordances.** Rules derive `isa(mug1, Container)`, `in(mug1, kitchen)` through `on(mug1, table1)` and `in(table1, kitchen)`, and `graspable(mug1)` for the installed gripper from class knowledge, with the derivation recorded.
4. **Plan.** The symbolic planner produces the four-step plan (move, pick, move, place). The geometric layer finds a grasp and a collision-free base placement. If no feasible grasp exists, the failure returns as a constraint and the planner retries.
5. **Check norms.** The safety specification set is attached to the execution: speed limits near people, keep-out zones, and a stop-request response bound. Monitors run independently of the planner.
6. **Execute and monitor.** On arrival, the detector reports no mug on the table. The belief update (see the table above) drops the table hypothesis to about 0.55, so the executive schedules another viewpoint and then a shelf check instead of declaring failure.
7. **Revise knowledge.** When the mug is found on the shelf, the old `locatedIn(mug1, table1)` assertion is closed with a `valid_until` time, the new location is asserted, derived facts are retracted and re-derived through their justifications, and the half-life model resets for the new observation.
8. **Explain.** Asked "why did you go to the shelf?", the system returns the belief update, the candidate hypotheses, and the plan revision as a derivation.

---

### Evaluation and Testing

| Aspect | Metric or test |
| --- | --- |
| **Grounding quality** | Identity-switch rate, anchor precision/recall, association accuracy |
| **Knowledge accuracy** | Fraction of asserted facts that match ground truth, calibration of confidence (reliability diagrams) |
| **Coverage** | Fraction of task-relevant entities and relations representable in the KB |
| **Consistency** | Number of unsatisfiable classes, SHACL violations, contradictory assertions |
| **Reasoning performance** | Query latency percentiles (p50, p95, p99), time to fixed point, memory |
| **Planning** | Plan success rate, execution success rate, replanning count, plan length |
| **Robustness** | Behavior under missing, stale, conflicting, and adversarial inputs |
| **Explainability** | Fraction of decisions with a retrievable, correct derivation |
| **Safety** | Specification robustness distribution, monitor false-alarm and miss rates |

**Test practices**

- **Schema and constraint tests** run in CI on every change to the ontology, rules, or shapes.
- **Golden queries** with known answers act as regression tests.
- **Property-based tests** generate random worlds and assert invariants (for example "no object has two locations").
- **Fault injection** removes sensors, drops assertions, delays updates, and injects conflicting detections to confirm graceful degradation.
- **Replay tests** feed recorded observation streams through the KB and compare resulting beliefs against expected values.
- **Simulation-to-plan tests** execute generated plans in simulation to catch preconditions that were modeled incorrectly.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Treating absence of detection as absence of object | Unsafe or brittle behavior | Open-world semantics, Bayesian update, explicit unknown |
| Facts without provenance or time | Cannot revise, audit, or trust | Mandatory source, timestamp, and confidence fields |
| Stale beliefs treated as current | Plans fail on moved objects | Class-specific decay and re-observation actions |
| Unrestricted logic on the critical path | Unbounded latency | Restrict expressiveness, use OWL profiles or Datalog, bound queries |
| No grounding discipline | Symbols drift from reality | Anchoring with association confidence and termination rules |
| Forcing early commitment in ambiguous association | Identity errors propagate | Keep multiple hypotheses until evidence resolves them |
| Treating LLM output as verified | Hallucinated entities and actions | Schema validation, grounding checks, plan verification |
| Single monolithic ontology | Hard to maintain, slow reasoning | Modular ontologies with clear imports and ownership |
| Mixing inference and validation | Missing data silently passes | OWL or rules for inference, SHACL for validation |
| Hand-written predicates with unstated assumptions | Plans valid on paper, infeasible in practice | Document preconditions, test in simulation, use TAMP feedback |
| Ignoring the frame problem | Unintended changes or missed side effects | Explicit effect models, frame axioms or closed effect sets |
| Safety constraints inside the learned or deliberative stack | A fault in that stack disables the safeguard | Independent, simple, verifiable monitors |
| Inconsistent units and frames | Silent geometric errors | Schema-level units and frame fields, validation |
| Unversioned ontology and rules | Decisions cannot be reproduced | Version everything, record versions with each plan |
| Embeddings compared across model versions | Meaningless similarity | Store the encoder identifier, re-index on change |
| Independence assumed in evidence fusion | Overconfident beliefs | Model correlations or temper confidence |

---

### Implementation Checklist

1. List the decisions the robot must make and identify the knowledge types each decision requires.
2. Choose the least expressive representation that captures each type, and document the expressiveness–tractability trade-off.
3. Define a layered architecture with explicit grounding and anchoring between layers.
4. Specify an ontology with modular ownership, and pick an OWL profile or rule fragment that meets latency needs.
5. Define the assertion data model with confidence, timestamps, validity intervals, frame, source, and derivation.
6. Choose an open-world or three-valued treatment of unknowns, and implement staleness decay per entity class.
7. Implement a single validated write path with SHACL or equivalent schema checks and a read interface with "as of" and confidence filters.
8. Implement truth maintenance or rematerialization so retraction propagates to derived facts.
9. Integrate planning (PDDL, HTN, or behavior trees) with a geometric feasibility layer and a failure-feedback channel.
10. Represent uncertainty explicitly, using belief updates, thresholds, and information-gathering actions.
11. Express safety and norms as formal specifications with independent runtime monitors.
12. Treat learned-model outputs (LLM, VLM, embeddings, predicted dynamics) as hypotheses with provenance, and validate before use.
13. Keep deliberative queries off hard real-time paths, and cache hot facts with change-event invalidation.
14. Version the ontology, rules, schema, and thresholds, and record versions with each decision.
15. Build tests: schema, golden queries, property-based, replay, fault injection, and simulation.
16. Provide explanation interfaces so operators can inspect why a belief or plan was produced.

---

**Conclusion**

Knowledge representation and reasoning gives a robotic system a structured, inspectable model of its world and its tasks. No single formalism suffices: geometry handles feasibility, ontologies and scene graphs handle categories and relations, rules and logic handle deduction, planning languages handle sequencing, probabilistic models handle uncertainty, and temporal logic handles obligations and safety. The architectural work is in connecting these through grounded, versioned, provenance-carrying assertions; keeping reasoning tractable and off the critical control path; handling an open and changing world with decay, revision, and monitoring; and using learned models as powerful but fallible sources of hypotheses that symbolic structure checks, constrains, and explains. For world-model-centered systems, this structure supplies the identity, semantics, and constraints that latent prediction alone does not provide.

**Related Topics**

- Ontology engineering and modular ontology design for robotics (OWL profiles, SHACL, ontology versioning)
- 3D scene graphs and semantic SLAM (simultaneous localization and mapping)
- Task and motion planning, HTN planning, and behavior-tree design
- Probabilistic robotics: filtering, data association, and POMDP approximations
- Temporal logic specification, runtime verification, and formal safety cases
- Neuro-symbolic integration and language-model grounding for robot tasks
- Object-centric and structured learned world models
- Truth maintenance, belief revision, and non-monotonic reasoning
- Knowledge graph embeddings, retrieval, and vector indexes
- Explainability and operator-facing introspection for autonomous systems