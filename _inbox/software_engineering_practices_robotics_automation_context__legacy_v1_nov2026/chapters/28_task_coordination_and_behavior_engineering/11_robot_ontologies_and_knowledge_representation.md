## Robot Ontologies and Knowledge Representation


### Overview

A **knowledge representation (KR)** scheme is a formal way to store facts, concepts, and rules so that software can query them and draw conclusions. An **ontology** is an explicit, machine-readable specification of the concepts in a domain, the relations between them, and the axioms that constrain them. In robotics, ontologies give a robot, its planners, and its human collaborators a shared vocabulary. Examples are what a "container" is, what a "grasp capability" requires, how a "room" relates to a "building", and what a task needs before it can start.

Task coordination layers depend on this knowledge. A **behavior tree (BT)** is a tree of nodes ticked periodically, each returning `SUCCESS`, `FAILURE`, or `RUNNING`. A **finite state machine (FSM)** is a set of states with event-driven transitions. A **task planner** searches for an action sequence that reaches a goal. All three need answers to questions such as "which robot can do this?", "where is the object?", "is the precondition satisfied?", and "what does this object afford?". Ontologies and knowledge bases supply those answers in a form that is shareable, checkable, and extensible.

**Key Points**

- An ontology defines the *vocabulary and rules* (the schema, called the TBox). A knowledge base adds the *current facts* (the ABox: individuals and their assertions).
- Robot knowledge has several kinds: taxonomic (what things are), spatial, temporal, procedural (skills and actions), episodic (what happened), capability and self-knowledge, and meta-knowledge (confidence and provenance).
- The **open-world assumption** of OWL (absence of a fact is not falsity) conflicts with the **closed-world assumption** of most planners and rule engines. Every bridge between them must make the choice explicit.
- **Symbol grounding and anchoring** connect symbols such as `cup1` to sensor data. Without them, the knowledge base drifts away from reality.
- Robot knowledge is uncertain and time-varying. Facts need confidence, timestamps, and provenance, and stale facts must be re-observed instead of trusted.
- Logical reasoning is expressive but can be expensive. OWL 2 DL reasoning is N2ExpTime-complete in the worst case, so practical systems use tractable profiles, rules, or precomputed inference, and keep reasoning out of hard real-time loops.
- Ontology engineering needs competency questions, reuse of upper and domain ontologies, modular design, validation (SHACL, SPARQL tests), and versioning.
- Knowledge systems are not safety functions. Safety-rated hardware and controllers protect people, and the knowledge layer informs decisions but never replaces those protections.

### Foundational Concepts

| Term | Definition |
| --- | --- |
| **Ontology** | A formal, explicit specification of a shared conceptualization: classes, properties, individuals, and axioms. |
| **Taxonomy** | A hierarchy of classes connected by subclass relations. It is simpler than a full ontology. |
| **Knowledge base (KB)** | An ontology plus facts about specific individuals, with a query and inference interface. |
| **TBox / ABox** | Terminological knowledge (class and property axioms) versus assertional knowledge (facts about individuals). |
| **Class (concept)** | A set of things, such as `Gripper`. |
| **Individual (instance)** | A specific thing, such as `gripper_left`. |
| **Property (role / relation)** | A binary relation between individuals (object property) or from an individual to a data value (datatype property). |
| **Axiom** | A statement that constrains the model, such as a subclass, disjointness, or cardinality constraint. |
| **Subsumption** | Class $C$ is subsumed by $D$ ($C \sqsubseteq D$) when every instance of $C$ is an instance of $D$. |
| **Reasoner** | Software that derives implied knowledge (classification, instance checking, consistency checking). |
| **Triple** | A subject-predicate-object statement, the atom of RDF graphs. |
| **Open-world assumption (OWA)** | A statement that is not known to be true is *unknown*, not false. |
| **Closed-world assumption (CWA)** | A statement that is not known to be true is assumed false. |
| **Unique name assumption (UNA)** | Different names denote different individuals. OWL does not assume this, and many rule systems do. |
| **Symbol grounding** | Connecting symbols to the perceptual and physical world they refer to. |
| **Anchoring** | Creating and maintaining the correspondence between a symbol and the sensor data of the same physical object over time. |
| **Affordance** | An action possibility that an object offers an agent, such as "graspable by a parallel gripper". |
| **Fluent** | A property whose truth value changes over time, such as `isOpen(door1)`. |
| **Semantic attachment (procedural attachment)** | A predicate whose truth is computed by code (such as inverse kinematics or a geometric test) rather than looked up as a stored fact. |
| **Provenance** | Metadata about where a fact came from: sensor, algorithm, human, or imported source. |

#### Kinds of Knowledge a Robot Needs

| Knowledge Type | Examples | Typical Representation |
| --- | --- | --- |
| Conceptual / taxonomic | Cup is a Container, Container is a PhysicalObject | Class hierarchy (OWL) |
| Object and affordance | Handles afford grasping, lids afford opening | Properties and affordance classes |
| Spatial | `cup1` is on `table1`, `table1` is in `kitchen` | Semantic maps, scene graphs, qualitative relations |
| Temporal | Task A precedes task B, door was open at 10:02 | Time-stamped assertions, interval relations, fluents |
| Procedural | Skills, preconditions, effects, recipes | Action schemas, PDDL, BT and FSM libraries |
| Capability and self | Arm payload, sensor range, battery state | Robot description ontologies, health models |
| Episodic | What the robot did and observed, with outcomes | Logs linked to ontology terms |
| Social and normative | Keep-out zones, privacy rules, human roles | Constraints, norms, access rules |
| Meta-knowledge | Confidence, source, age of a fact | Annotations, named graphs, provenance models |

### Knowledge in the Robot Software Stack

Knowledge sits between perception and decision-making. Perception produces symbolic assertions with confidence. A reasoner and query engine answer questions for planners and executives. Skill outcomes feed back into the KB as new facts.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" font-family="sans-serif">
<title>Knowledge-Enabled Robot Architecture (svg_diagram)</title>
<rect width="800" height="400" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold">Knowledge-Enabled Robot Architecture (svg_diagram)</text>
<rect x="230" y="40" width="340" height="50" rx="8" fill="#e8eef9" stroke="#444444" />
<text x="400" y="62" text-anchor="middle" font-size="13" font-weight="bold">Ontologies and Imported Knowledge</text>
<text x="400" y="80" text-anchor="middle" font-size="11">TBox: classes, properties, axioms</text>
<line x1="400" y1="90" x2="400" y2="138" stroke="#444444" stroke-width="2" marker-end="url(#kr_arrow)" />
<text x="408" y="118" font-size="11">schema</text>
<rect x="250" y="140" width="300" height="120" rx="8" fill="#e6f4e6" stroke="#444444" />
<text x="400" y="165" text-anchor="middle" font-size="14" font-weight="bold">Knowledge Base</text>
<text x="400" y="188" text-anchor="middle" font-size="12">ABox: facts, semantic map</text>
<text x="400" y="208" text-anchor="middle" font-size="12">Memory: episodic and semantic</text>
<text x="400" y="228" text-anchor="middle" font-size="12">Reasoner and query engine</text>
<rect x="20" y="120" width="170" height="50" rx="8" fill="#fdf3dc" stroke="#444444" />
<text x="105" y="142" text-anchor="middle" font-size="13" font-weight="bold">Perception</text>
<text x="105" y="159" text-anchor="middle" font-size="11">detections, poses</text>
<rect x="20" y="210" width="170" height="50" rx="8" fill="#fdf3dc" stroke="#444444" />
<text x="105" y="232" text-anchor="middle" font-size="13" font-weight="bold">Anchoring</text>
<text x="105" y="249" text-anchor="middle" font-size="11">symbols to sensor data</text>
<line x1="105" y1="170" x2="105" y2="208" stroke="#444444" stroke-width="2" marker-end="url(#kr_arrow)" />
<line x1="190" y1="235" x2="248" y2="235" stroke="#444444" stroke-width="2" marker-end="url(#kr_arrow)" />
<text x="105" y="282" text-anchor="middle" font-size="11">assertions with confidence</text>
<rect x="610" y="60" width="170" height="50" rx="8" fill="#f1e6f5" stroke="#444444" />
<text x="695" y="82" text-anchor="middle" font-size="13" font-weight="bold">Task Planner</text>
<text x="695" y="99" text-anchor="middle" font-size="11">PDDL, HTN</text>
<line x1="550" y1="155" x2="608" y2="100" stroke="#444444" stroke-width="2" marker-end="url(#kr_arrow)" />
<text x="695" y="128" text-anchor="middle" font-size="11">domain and state</text>
<rect x="610" y="190" width="170" height="70" rx="8" fill="#f1e6f5" stroke="#444444" />
<text x="695" y="218" text-anchor="middle" font-size="13" font-weight="bold">Task Executive</text>
<text x="695" y="237" text-anchor="middle" font-size="11">BT / FSM</text>
<line x1="608" y1="212" x2="552" y2="212" stroke="#444444" stroke-width="2" marker-end="url(#kr_arrow)" />
<text x="580" y="205" text-anchor="middle" font-size="11">queries</text>
<line x1="552" y1="240" x2="608" y2="240" stroke="#444444" stroke-width="2" marker-end="url(#kr_arrow)" />
<text x="580" y="256" text-anchor="middle" font-size="11">answers</text>
<rect x="250" y="320" width="300" height="50" rx="8" fill="#f8c9c0" stroke="#444444" />
<text x="400" y="342" text-anchor="middle" font-size="13" font-weight="bold">Skills and Actuation</text>
<text x="400" y="359" text-anchor="middle" font-size="11">navigate, grasp, scan</text>
<line x1="400" y1="320" x2="400" y2="262" stroke="#444444" stroke-width="2" marker-end="url(#kr_arrow)" />
<text x="408" y="295" font-size="11">effects, outcomes</text>
<polyline points="695,260 695,345 552,345" fill="none" stroke="#444444" stroke-width="2" marker-end="url(#kr_arrow)" />
<text x="625" y="338" text-anchor="middle" font-size="11">commands</text>
<text x="400" y="392" text-anchor="middle" font-size="11">Ontology fixes the vocabulary, the KB holds current beliefs, the executive acts on both</text>
</svg>

Responsibilities:

- **Ontologies and imported knowledge** define what terms mean. They change rarely and are versioned like code.
- **Perception and anchoring** turn detections into assertions about persistent individuals, with pose, time, and confidence.
- **The knowledge base** stores facts, evaluates rules, answers queries, and records episodic history.
- **The task planner** consumes domain knowledge (types, predicates) and the current state, and produces plans.
- **The task executive** (a BT or FSM) queries the KB for preconditions and parameters, and commands skills.
- **Skills** execute actions and report outcomes, which the KB records as new facts or retractions.

### Ontology Layers and Reuse

Ontologies are built in layers so that general concepts are shared and domain concepts stay modular.

```mermaid
flowchart TD
    U["Upper (foundational) ontology<br/>DOLCE, BFO, SUMO"] --> C["Core robotics ontology<br/>robot, component, capability, task, action"]
    C --> D1["Domain ontology: manipulation<br/>grasp types, objects, affordances"]
    C --> D2["Domain ontology: navigation<br/>places, regions, routes"]
    C --> D3["Domain ontology: industrial cell<br/>stations, parts, safety zones"]
    D1 --> A["Application ontology<br/>site-specific classes and rules"]
    D2 --> A
    D3 --> A
    A --> K["Knowledge base (ABox)<br/>individuals, facts, memory"]
    P["Perception and execution"] -->|"assert, update, retract"| K
    K -->|"query, infer"| T["Task executive and planner"]
```

| Layer | Purpose | Examples |
| --- | --- | --- |
| **Upper / foundational** | Domain-independent categories: object, event, quality, role, time | DOLCE (and its lightweight DUL), BFO, SUMO |
| **Core robotics** | Robot, component, capability, task, action, environment | IEEE CORA (Core Ontology for Robotics and Automation, built on SUMO), IEEE 1872.2 AuR |
| **Domain** | Manipulation, navigation, industrial cells, healthcare, agriculture | Object and affordance models, place taxonomies |
| **Application** | Site-specific classes, individuals, and rules | A particular warehouse's zones and station types |

Related and reusable resources (verify current editions and release status before adopting any of them [Unverified for specific versions]):

| Resource | Role |
| --- | --- |
| **KnowRob** | A knowledge-processing system for robots that combines OWL ontologies with Prolog-based reasoning and procedural attachments. It is used with the CRAM plan language and the openEASE experience-data platform. |
| **SOMA** (Socio-physical Model of Activities) | An ontology of activities, objects, and environments, built on DOLCE-based modeling and used with KnowRob. |
| **ORO (OpenRobots Ontology)** | An OWL-based knowledge management platform for human-robot interaction, with reasoning and multi-agent belief models. |
| **IEEE 1872 family** | Standards that define core robotics terms (CORA), autonomous robotics concepts (AuR, 1872.2), and robot task representation (1872.1). |
| **SkiROS / SkiROS2** | Skill-based frameworks in which a world model and skill descriptions drive task planning. |
| **ROSPlan, PlanSys2** | PDDL planning frameworks for ROS that keep a knowledge store of domain and problem facts. |
| **RoboEarth, RoboBrain** | Research systems for sharing robot knowledge (such as action recipes) across robots. |
| **SOSA/SSN** | W3C vocabulary for sensors, observations, and actuation. |
| **PROV-O, OWL-Time, QUDT** | Standard vocabularies for provenance, time, and units of measure. |
| **ConceptNet, Wikidata, WordNet** | General knowledge sources that are sometimes imported for object and commonsense knowledge. Quality and coverage vary. |
| **URDF / SRDF** | URDF describes kinematics, geometry, and dynamics. SRDF (MoveIt) adds semantic groupings such as planning groups and named poses. Neither is a full ontology. |
| **OPC UA information models, AutomationML, Asset Administration Shell** | Industrial information models for devices, plants, and digital twins that are often mapped to ontologies for integration. |

Reuse guidelines:

- Prefer importing and aligning with established ontologies over inventing parallel vocabularies.
- Import only the modules you need, since large imports slow reasoning and bring in unwanted commitments.
- Keep local extensions in your own namespace and map to external terms with `rdfs:subClassOf`, `owl:equivalentClass`, or SKOS mapping properties.

### Knowledge Representation Formalisms

| Formalism | Idea | Reasoning | Uncertainty | Typical Robotics Use |
| --- | --- | --- | --- | --- |
| **Semantic networks / frames** | Nodes and labeled links, or slot-filler records | Inheritance, simple lookup | None built in | Early object models, lightweight world models |
| **First-order logic** | Quantified predicates | Theorem proving (semi-decidable) | None built in | Specification and theory |
| **Description logics / OWL** | Decidable fragments of FOL with classes and roles | Classification, instance checking, consistency | None built in (extensions exist) | Ontologies, capability matching, object taxonomies |
| **Rules (Datalog, Prolog, SWRL)** | If-then clauses | Forward or backward chaining | Via extensions | Derived relations, procedural attachments |
| **RDF / property graphs** | Triples or labeled property graphs | Query (SPARQL, Cypher), limited inference | Via annotations | Fact storage, semantic maps, knowledge graphs |
| **Scene graphs (3D)** | Hierarchical graph of objects, places, rooms, buildings with geometry | Graph queries, spatial predicates | Via per-node confidence | Spatial semantic maps for navigation and manipulation |
| **Planning languages (STRIPS, PDDL)** | Predicates, actions with preconditions and effects | Search | None built in | Task planning (closed world) |
| **Probabilistic models (Bayesian networks, Markov logic, probabilistic soft logic)** | Logic or graphs with weights or probabilities | Probabilistic inference | Native | Uncertain object and relation beliefs |
| **Embeddings / neural** | Vectors learned from data | Similarity, link prediction | Implicit | Commonsense completion, retrieval [behavior depends on training data] |

Real systems are **hybrid**. A common arrangement stores facts in a graph, uses OWL for the class hierarchy, uses rules for derived relations, evaluates geometric predicates through procedural attachments, and exports a closed-world snapshot to the planner.

### Description Logic and OWL Foundations

OWL 2 DL is based on the description logic $\mathcal{SROIQ}$. A **TBox** $\mathcal{T}$ holds class and property axioms, and an **ABox** $\mathcal{A}$ holds assertions about individuals. A knowledge base is $\mathcal{K} = (\mathcal{T}, \mathcal{A})$.

An interpretation $\mathcal{I} = (\Delta^{\mathcal{I}}, \cdot^{\mathcal{I}})$ maps classes to subsets of a domain and roles to sets of pairs. Key semantics:

$$(C \sqcap D)^{\mathcal{I}} = C^{\mathcal{I}} \cap D^{\mathcal{I}}$$



$$(\exists R.C)^{\mathcal{I}} = \{\, x \in \Delta^{\mathcal{I}} : \exists y,\ (x,y) \in R^{\mathcal{I}} \wedge y \in C^{\mathcal{I}} \,\}$$



$$(\forall R.C)^{\mathcal{I}} = \{\, x \in \Delta^{\mathcal{I}} : \forall y,\ (x,y) \in R^{\mathcal{I}} \Rightarrow y \in C^{\mathcal{I}} \,\}$$

A subsumption holds when it is true in every model: $\mathcal{T} \models C \sqsubseteq D$ means $C^{\mathcal{I}} \subseteq D^{\mathcal{I}}$ in all models $\mathcal{I}$ of $\mathcal{T}$.

| OWL Construct | DL Notation | Meaning |
| --- | --- | --- |
| `rdfs:subClassOf` | $C \sqsubseteq D$ | Every $C$ is a $D$ |
| `owl:equivalentClass` | $C \equiv D$ | Same extension |
| `owl:disjointWith` | $C \sqcap D \sqsubseteq \bot$ | No individual is in both |
| `owl:someValuesFrom` | $\exists R.C$ | Has at least one $R$-successor in $C$ |
| `owl:allValuesFrom` | $\forall R.C$ | All $R$-successors are in $C$ |
| `owl:minCardinality n` | $\geq n\, R$ | At least $n$ distinct $R$-successors |
| `owl:inverseOf` | $R^{-}$ | Reverse direction of $R$ |
| `owl:TransitiveProperty` | $R \circ R \sqsubseteq R$ | Chains of $R$ collapse |
| `rdfs:domain` | $\exists R.\top \sqsubseteq C$ | Anything with an $R$ edge is a $C$ |
| `rdfs:range` | $\top \sqsubseteq \forall R.C$ | Everything an $R$ edge reaches is a $C$ |

Two points that frequently cause mistakes:

- **Domain and range are inference rules, not constraints.** Declaring `:requiresCapability rdfs:domain :Task` does not reject a non-task with that property. It *infers* that the subject is a task.
- **`owl:someValuesFrom` in a defined class acts as a classifier.** With an equivalence axiom, an individual that has the required property value is *inferred* to be a member of the defined class.

OWL 2 offers tractable **profiles**: EL (polynomial-time reasoning, suited to large class hierarchies), QL (query answering by rewriting over databases), and RL (rule-based reasoning). Full OWL 2 DL is N2ExpTime-complete in the worst case, so choose a profile or limit expressivity when reasoning time matters.

#### Example Ontology in Turtle

The ontology below is illustrative. It defines a small core, a defined class that a reasoner can classify, and a few individuals.

```turtle
@prefix :     <http://example.org/robot#> .
@prefix owl:  <http://www.w3.org/2002/07/owl#> .
@prefix rdf:  <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
@prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .
@prefix xsd:  <http://www.w3.org/2001/XMLSchema#> .

<http://example.org/robot> a owl:Ontology ;
    rdfs:comment "Illustrative core robotics ontology" .

# ---- Agents and components ----
:Agent a owl:Class .
:Robot rdfs:subClassOf :Agent .
:Human rdfs:subClassOf :Agent .
[] a owl:AllDisjointClasses ; owl:members ( :Robot :Human ) .

:Component a owl:Class .
:Manipulator rdfs:subClassOf :Component .
:Gripper     rdfs:subClassOf :Component .
:MobileBase  rdfs:subClassOf :Component .

# ---- Capabilities and tasks ----
:Capability           a owl:Class .
:GraspCapability      rdfs:subClassOf :Capability .
:PinchGraspCapability rdfs:subClassOf :GraspCapability .
:NavigationCapability rdfs:subClassOf :Capability .
:Task a owl:Class .

# ---- Environment ----
:PhysicalObject a owl:Class .
:Container rdfs:subClassOf :PhysicalObject .
:Place     a owl:Class .

# ---- Properties ----
:hasPart a owl:ObjectProperty, owl:TransitiveProperty ;
    owl:inverseOf :isPartOf .
:isPartOf a owl:ObjectProperty .

:offersCapability a owl:ObjectProperty ;
    rdfs:domain :Robot ;
    rdfs:range  :Capability .

# Value is a capability CLASS used as an IRI (OWL 2 punning), so tasks can
# require a capability type and be matched by subsumption.
:requiresCapabilityType a owl:ObjectProperty ;
    rdfs:domain :Task .

:locatedIn a owl:ObjectProperty, owl:TransitiveProperty .

:payloadKg a owl:DatatypeProperty, owl:FunctionalProperty ;
    rdfs:domain :Robot ;
    rdfs:range  xsd:decimal .

# ---- Defined class: classified by a reasoner ----
:GraspCapableRobot owl:equivalentClass [
    a owl:Class ;
    owl:intersectionOf ( :Robot
        [ a owl:Restriction ;
          owl:onProperty :offersCapability ;
          owl:someValuesFrom :GraspCapability ] )
] .

# ---- Individuals (ABox) ----
:arm1       a :Robot ; :offersCapability :arm1_pinch ; :payloadKg 3.0 .
:arm1_pinch a :PinchGraspCapability .
:pickScrew  a :Task  ; :requiresCapabilityType :GraspCapability .
:cup1       a :Container ; :locatedIn :shelf2 .
:shelf2     :locatedIn :pantry .
:pantry     a :Place ; :locatedIn :kitchen .
:kitchen    a :Place .
```

A DL reasoner derives that `:arm1` is a `:GraspCapableRobot`, because `:arm1_pinch` is a `:PinchGraspCapability`, which is a subclass of `:GraspCapability`. It also derives that `:cup1` is located in `:pantry` and `:kitchen` by transitivity.

#### Querying with SPARQL

```sparql
PREFIX : <http://example.org/robot#>
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#>

# Which robots offer a capability that satisfies the task's required type?
# The property path follows rdf:type then any number of subclass steps,
# so subsumption works even without a reasoner.
SELECT DISTINCT ?robot WHERE {
  :pickScrew :requiresCapabilityType ?req .
  ?robot :offersCapability ?cap .
  ?cap a/rdfs:subClassOf* ?req .
}

# Competency-question test: does any robot carry at least 5 kg?
ASK {
  ?robot a :Robot ; :payloadKg ?kg .
  FILTER (?kg >= 5.0)
}
```

Competency questions written as `ASK` or `SELECT` queries double as automated tests (see the testing section).

#### Constraint Validation with SHACL

OWL axioms *infer*. **SHACL** shapes *validate* data under closed-world checking, which fits data-quality rules such as "every task must declare what it needs".

```turtle
@prefix :    <http://example.org/robot#> .
@prefix sh:  <http://www.w3.org/ns/shacl#> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .

:TaskShape a sh:NodeShape ;
    sh:targetClass :Task ;
    sh:property [
        sh:path :requiresCapabilityType ;
        sh:minCount 1 ;
        sh:message "A task must declare at least one required capability type." ;
    ] .

:RobotShape a sh:NodeShape ;
    sh:targetClass :Robot ;
    sh:property [
        sh:path :payloadKg ;
        sh:datatype xsd:decimal ;
        sh:minInclusive 0.0 ;
        sh:maxCount 1 ;
    ] .
```

### Open World and Closed World

| Aspect | Open World (OWL, RDF) | Closed World (PDDL, Prolog, databases) |
| --- | --- | --- |
| Missing fact | Unknown | False |
| Negation | Requires explicit axioms or assertions | Negation as failure |
| Unique names | Not assumed | Usually assumed |
| Suits | Merging knowledge from many sources, incomplete data | Planning, validation, "is this precondition known true?" |
| Danger | Questions like "is the door closed?" return no answer | Unobserved things are treated as absent |

Robotics consequences:

- A robot that has not observed an obstacle must not conclude that none exists. Use perception-driven *unknown* states and re-observation.
- A planner needs a definite state. When exporting from an open-world KB to a planner, decide per predicate whether "not known" means false (safe for most static facts) or must block planning (for safety-relevant facts).
- Document the choice for each predicate. Silent closed-world conversion is a frequent source of unsafe plans.

### Reasoning Services and Their Costs

| Service | What It Answers | Notes |
| --- | --- | --- |
| **Consistency checking** | Is the KB free of contradictions? | Run after merging data. An inconsistent KB entails everything. |
| **Classification** | What is the full subclass hierarchy? | Often precomputed when the ontology loads |
| **Instance checking / realization** | Which classes does this individual belong to? | Drives capability matching |
| **Query answering** | Which individuals satisfy this pattern? | SPARQL, optionally over inferred triples |
| **Rule evaluation** | Which derived relations hold? | Forward chaining (materialize) or backward chaining (on demand) |
| **Explanation** | Why was this inferred? | Valuable for debugging and operator trust |

Operational guidance:

- **Materialize** common inferences ahead of time (subclass closure, transitive relations) so runtime queries are cheap lookups. The cost is update complexity: when a fact is retracted, derived facts must be retracted too.
- Keep reasoning **off the real-time control path**. Query latency varies with KB size and ontology expressivity, so measure it [behavior varies by reasoner and data].
- Use **incremental reasoning** or small, partitioned KBs for fast-changing state, with a larger, slower KB for static background knowledge.
- Common OWL reasoners include HermiT, Pellet, FaCT++, and ELK (EL profile). Rule engines include Jena rules and SWI-Prolog. Capabilities and performance differ by version.

#### Example: Forward-Chaining Inference

This self-contained example implements four RDFS-style rules (subclass transitivity, type propagation, domain and range typing, and transitive properties) and runs them to a fixpoint.

```python
class KB:
    """Minimal triple store with RDFS-style forward chaining (illustrative)."""

    def __init__(self):
        self.triples = set()

    def add(self, s, p, o):
        self.triples.add((s, p, o))

    def match(self, s=None, p=None, o=None):
        return sorted(t for t in self.triples
                      if (s is None or t[0] == s)
                      and (p is None or t[1] == p)
                      and (o is None or t[2] == o))

    def _round(self):
        t = self.triples
        new = set()
        subclass = [(a, c) for (a, p, c) in t if p == "subClassOf"]
        for (a, b) in subclass:                        # subClassOf is transitive
            for (b2, c) in subclass:
                if b2 == b:
                    new.add((a, "subClassOf", c))
        for (x, p, c) in t:                            # instances inherit superclasses
            if p == "type":
                for (c2, d) in subclass:
                    if c2 == c:
                        new.add((x, "type", d))
        for (prop, p, cls) in t:                       # domain and range typing
            if p in ("domain", "range"):
                for (x, q, y) in t:
                    if q == prop:
                        new.add((x if p == "domain" else y, "type", cls))
        transitive = [s for (s, p, o) in t if p == "type" and o == "TransitiveProperty"]
        for prop in transitive:                        # transitive properties
            edges = [(s, o) for (s, q, o) in t if q == prop]
            for (x, y) in edges:
                for (y2, z) in edges:
                    if y2 == y:
                        new.add((x, prop, z))
        return new - t

    def infer(self):
        while True:
            added = self._round()
            if not added:
                return
            self.triples |= added


kb = KB()
for triple in [
    ("Cup", "subClassOf", "Container"),
    ("Container", "subClassOf", "PhysicalObject"),
    ("Room", "subClassOf", "Place"),
    ("stores", "domain", "Container"),
    ("stores", "range", "PhysicalObject"),
    ("locatedIn", "type", "TransitiveProperty"),
    ("cup1", "type", "Cup"),
    ("fridge1", "stores", "milk1"),
    ("cup1", "locatedIn", "shelf2"),
    ("shelf2", "locatedIn", "pantry"),
    ("pantry", "locatedIn", "kitchen"),
    ("kitchen", "type", "Room"),
]:
    kb.add(*triple)

before = len(kb.triples)
kb.infer()
print(f"triples: {before} -> {len(kb.triples)}")
print("PhysicalObjects:", [s for s, _, _ in kb.match(p="type", o="PhysicalObject")])
print("cup1 locatedIn:", [o for _, _, o in kb.match(s="cup1", p="locatedIn")])
print("kitchen types:", [o for _, _, o in kb.match(s="kitchen", p="type")])
print("Cup subClassOf PhysicalObject:", bool(kb.match("Cup", "subClassOf", "PhysicalObject")))
```

**Output**

```text
triples: 12 -> 22
PhysicalObjects: ['cup1', 'fridge1', 'milk1']
cup1 locatedIn: ['kitchen', 'pantry', 'shelf2']
kitchen types: ['Place', 'Room']
Cup subClassOf PhysicalObject: True
```

Notable inferences:

- `fridge1` was never declared a container. The domain of `stores` made it one, and subclass propagation then made it a physical object. This takes two rounds, which is why the engine loops to a fixpoint.
- `milk1` became a physical object through the range of `stores`.
- `cup1` is located in `pantry` and `kitchen` through the transitive `locatedIn`.

This is a teaching skeleton. Production systems use indexed triple stores, incremental maintenance, retraction handling, and validated reasoners.

### Modeling Robot Capabilities, Skills, and Tasks

Task coordination depends on describing *what robots can do* and *what tasks need* in a shared, queryable form.

| Concept | Modeling Approach |
| --- | --- |
| **Component** | Classes for manipulator, gripper, sensor, base. Use a part-whole property (`hasPart`) and attach parameters (payload, reach, range). |
| **Capability** | A class hierarchy (`PinchGrasp` under `Grasp` under `Manipulation`). A robot *offers* capabilities, and subsumption lets a generic requirement be met by a specific capability. |
| **Skill** | A concrete, executable realization of a capability, with parameters, preconditions, effects, and failure outcomes. |
| **Task** | A unit of allocatable work with required capabilities, locations, objects, and constraints. |
| **Role** | The part an entity plays in an action (agent, patient, source, goal, instrument). Roles are separate from the entity's class. |
| **Affordance** | A relation between object properties and actions (handles afford grasping, lids afford opening). |

Skill description pattern:

| Field | Example for `PickObject` |
| --- | --- |
| Preconditions (checked against the KB) | `graspable(obj)`, `reachable(arm, obj)`, `handEmpty(arm)`, `known(location(obj))` with sufficient confidence |
| Effects (written back to the KB) | `holding(arm, obj)`, `not located-at(obj, previous place)` |
| Failure outcomes | `slipped`, `unreachable`, `perception-lost`, each linked to a recovery behavior |
| Parameters | Grasp pose, approach direction, force limit |
| Procedural attachments | `reachable` evaluated by an inverse-kinematics service rather than stored as a fact |

#### Example: Capability Matching with Subsumption

```python
CAP_PARENT = {                      # capability taxonomy: child -> parent
    "PinchGrasp": "Grasp",
    "PowerGrasp": "Grasp",
    "Grasp": "Manipulation",
    "Push": "Manipulation",
    "LidarNavigation": "Navigation",
    "VisualNavigation": "Navigation",
}


def ancestors(cap):
    out = {cap}
    while cap in CAP_PARENT:
        cap = CAP_PARENT[cap]
        out.add(cap)
    return out


robots = {
    "arm_a": {"PinchGrasp"},
    "arm_b": {"PowerGrasp", "Push"},
    "rover": {"LidarNavigation"},
    "mobile_manip": {"VisualNavigation", "PowerGrasp"},
}

tasks = {
    "pick_screw": "PinchGrasp",
    "lift_crate": "Grasp",
    "transport": "Navigation",
    "shove_box": "Push",
    "inspect": "Manipulation",
    "weld_seam": "Welding",
}


def satisfies(robot_caps, required):
    offered = set().union(*(ancestors(c) for c in robot_caps))
    return required in offered


for task, req in tasks.items():
    capable = sorted(r for r, caps in robots.items() if satisfies(caps, req))
    print(f"{task} (needs {req}): {capable}")
    if not capable:
        print("  -> no capable robot: raise a mission-level event")
```

**Output**

```text
pick_screw (needs PinchGrasp): ['arm_a']
lift_crate (needs Grasp): ['arm_a', 'arm_b', 'mobile_manip']
transport (needs Navigation): ['mobile_manip', 'rover']
shove_box (needs Push): ['arm_b']
inspect (needs Manipulation): ['arm_a', 'arm_b', 'mobile_manip']
weld_seam (needs Welding): []
```

The direction of subsumption matters. A robot offering `PinchGrasp` satisfies a requirement for the general `Grasp`, but a robot offering only `PowerGrasp` does not satisfy a requirement for `PinchGrasp`. The empty result for `weld_seam` should become an explicit event, not a silent wait.

### Representing the Environment and Grounding Symbols

#### Semantic Maps and Scene Graphs

A **semantic map** attaches symbolic meaning to geometric maps. Common structures:

- **Hierarchical maps**: building, floor, room, furniture, object, each with a pose or region.
- **Topological maps**: places as nodes and traversable connections as edges, annotated with semantic labels.
- **3D scene graphs**: layered graphs whose nodes are objects, places, rooms, and buildings, and whose edges are spatial relations such as containment, adjacency, and support. Research systems can build them incrementally from sensor streams.

Store *geometry* (poses, meshes, point clouds) in geometric structures and store *symbols and relations* in the KB. Link the two by identifiers and coordinate frames, so each representation does what it is best at.

#### Anchoring

**Anchoring** is the continuous process of connecting a symbol to the sensor data that refers to the same physical object. Its core operations are:

- **Find**: create a new anchor when an unexplained object is perceived.
- **Track**: update the anchor as the object is re-observed.
- **Reacquire**: re-associate the symbol after the object was out of view.

Data association gates candidate detections by statistical distance. With predicted measurement $\hat{z}$, innovation covariance $S$, and detection $z$:

$$d^2 = (z - \hat{z})^\top S^{-1} (z - \hat{z}), \qquad \text{accept if } d^2 \le \chi^2_{k,\,\alpha}$$

where $k$ is the measurement dimension and $\alpha$ the gate probability. Wrong associations create duplicate or swapped individuals in the KB, so low-confidence matches should be kept as hypotheses instead of being merged immediately.

#### Grounding Spatial Predicates

Symbolic relations such as `on` or `in` are usually *derived* from geometry using thresholds, so they are only as reliable as the pose estimates.

```python
def on_top_of(a, b, eps=0.02):
    """Axis-aligned boxes (xmin, ymin, zmin, xmax, ymax, zmax) in a common frame.
    True if a rests on b: the footprints overlap and a's bottom touches b's top."""
    ax0, ay0, az0, ax1, ay1, az1 = a
    bx0, by0, bz0, bx1, by1, bz1 = b
    overlap_x = min(ax1, bx1) - max(ax0, bx0)
    overlap_y = min(ay1, by1) - max(ay0, by0)
    touching = abs(az0 - bz1) <= eps
    return overlap_x > 0 and overlap_y > 0 and touching


table = (0.00, 0.00, 0.00, 1.00, 1.00, 0.75)
cup = (0.40, 0.40, 0.75, 0.48, 0.48, 0.85)
floating = (0.40, 0.40, 0.90, 0.48, 0.48, 1.00)

print("cup on table:", on_top_of(cup, table))
print("table on cup:", on_top_of(table, cup))
print("floating cup on table:", on_top_of(floating, table))
```

**Output**

```text
cup on table: True
table on cup: False
floating cup on table: False
```

Real systems add uncertainty margins, orientation checks, support-stability tests, and hysteresis so that a relation does not flip with every noisy frame.

### Time, Change, and Dynamic Knowledge

The world changes while the robot acts, so every state-dependent fact needs a temporal treatment.

- **Timestamped assertions**: store the observation time and the source with each fact. Reification, named graphs, or RDF-star style annotations attach this metadata.
- **Fluents and the event calculus**: a fluent $f$ holds at time $t$ if an event initiated it earlier and nothing has terminated it since:

$$\text{HoldsAt}(f,t) \leftarrow \text{Happens}(e,t_1) \wedge \text{Initiates}(e,f,t_1) \wedge t_1 < t \wedge \neg\,\text{Clipped}(t_1,f,t)$$

- **Interval relations**: Allen's algebra defines 13 relations between time intervals (before, meets, overlaps, starts, during, finishes, equals, and the inverses of the first six). It is useful for scheduling and for reasoning over task durations.
- **Frame problem**: a robot must represent what does *not* change after an action. Planning languages handle this by default (unmentioned facts persist), while logical KBs need explicit persistence rules.
- **Retraction**: when new evidence contradicts a fact, the KB must retract it and every conclusion derived only from it. Systems that track justifications simplify this.

### Uncertainty, Confidence, and Provenance

Perception is noisy, so assertions are beliefs, not truths.

- Attach a **confidence** to each assertion (from the detector, tracker, or a filter) and a **timestamp**.
- For the existence of an object $e$ given observations $z_{1:t}$, a log-odds filter accumulates evidence, assuming conditionally independent observations:

$$l_t = l_{t-1} + \log\frac{p(z_t \mid e)}{p(z_t \mid \neg e)}, \qquad l = \log\frac{p}{1-p}$$

- Confidence should **decay with age** for facts about things that can change. With initial confidence $c_0$, age $\Delta t$, and half-life $t_{1/2}$:

$$c(\Delta t) = c_0 \cdot 2^{-\Delta t / t_{1/2}}$$

Choose half-lives per property (a door state ages faster than a room's floor area). Static facts can use an infinite half-life.

- Record **provenance**: which sensor, algorithm version, or human produced the fact. This supports debugging, trust decisions, and conflict resolution.
- Define a **policy** for low-confidence facts: use, re-observe, ask a human, or block the task.

#### Example: Confidence Decay and Re-Observation

```python
def confidence(c0, age_s, half_life_s):
    if half_life_s is None:                 # static fact: never decays
        return c0
    return c0 * 2.0 ** (-age_s / half_life_s)


NOW = 1800.0
THRESHOLD = 0.6

# (subject, predicate, object, initial confidence, observed at (s), half-life (s))
facts = [
    ("cup1",    "locatedIn", "shelf2", 0.90,  600.0, 600.0),
    ("door1",   "isOpen",    "true",   0.95, 1700.0, 300.0),
    ("kitchen", "hasArea",   "12.5",   0.99,    0.0, None),
]

for s, p, o, c0, t_obs, half_life in facts:
    c = confidence(c0, NOW - t_obs, half_life)
    action = "use" if c >= THRESHOLD else "re-observe"
    print(f"{s} {p} {o}: c={c:.3f} -> {action}")
```

**Output**

```text
cup1 locatedIn shelf2: c=0.225 -> re-observe
door1 isOpen true: c=0.754 -> use
kitchen hasArea 12.5: c=0.990 -> use
```

The cup observation is 1200 s old with a 600 s half-life, so its confidence has dropped by a factor of four and the executive should look again before planning a grasp there.

### Bridging Knowledge to Planning

Planners such as PDDL-based systems use a **closed-world** state, so an ontology-to-planner bridge must map carefully:

| Ontology Element | Planner Element |
| --- | --- |
| Class hierarchy | `(:types ...)` hierarchy |
| Individuals and their classes | `(:objects ...)` with types |
| Object properties and fluents | Predicates in `(:init ...)` |
| Capability and role constraints | Action preconditions and parameter types |
| Goals from missions | `(:goal ...)` |
| Facts below the confidence threshold | Excluded, or turned into an observation action |

```python
PRED = {"locatedIn": "located-in"}              # ontology property -> PDDL predicate


def to_pddl_problem(name, domain, triples, goal):
    types = {s: o.lower() for (s, p, o) in triples if p == "type"}
    objects = " ".join(f"{s} - {t}" for s, t in sorted(types.items()))
    init = " ".join(f"({PRED.get(p, p)} {s} {o})"
                    for (s, p, o) in sorted(triples) if p != "type")
    return (f"(define (problem {name})\n"
            f"  (:domain {domain})\n"
            f"  (:objects {objects})\n"
            f"  (:init {init})\n"
            f"  (:goal {goal}))")


triples = [
    ("cup1", "type", "Cup"),
    ("cup1", "locatedIn", "shelf2"),
    ("rover1", "type", "Robot"),
    ("rover1", "locatedIn", "kitchen"),
    ("shelf2", "type", "Place"),
    ("kitchen", "type", "Place"),
]
print(to_pddl_problem("fetch-cup", "fetch", triples, "(holding rover1 cup1)"))
```

**Output**

```text
(define (problem fetch-cup)
  (:domain fetch)
  (:objects cup1 - cup kitchen - place rover1 - robot shelf2 - place)
  (:init (located-in cup1 shelf2) (located-in rover1 kitchen))
  (:goal (holding rover1 cup1)))
```

Everything absent from `:init` is now treated as false. The export step is where open-world knowledge becomes closed-world state, so it should filter by confidence and mark safety-relevant unknowns explicitly.

### Using Knowledge During Task Execution

```mermaid
sequenceDiagram
    participant E as Task Executive
    participant K as Knowledge Base
    participant R as Reasoner
    participant P as Perception
    participant S as Skill Server
    E->>K: ask(located-in cup1 ?place)
    K->>R: classify and evaluate rules
    R-->>K: candidate answers with confidence
    K-->>E: shelf2 (confidence 0.225, stale)
    alt confidence below threshold
        E->>P: observe(shelf2)
        P-->>K: assert(cup1 located-in table1, 0.92)
        K-->>E: table1 (confidence 0.92)
    end
    E->>S: pick(cup1)
    S-->>K: assert(holding robot cup1) or report failure
    S-->>E: result code
```

Patterns for BT and FSM integration:

- **Knowledge condition nodes**: a BT condition node queries the KB and returns `SUCCESS` or `FAILURE` for a precondition. Include a confidence threshold, and treat "unknown" as a distinct outcome that triggers an observation behavior.
- **Parameter binding**: a node resolves its parameters (which object, which pose, which place) through KB queries at execution time, which avoids hard-coding.
- **Effect write-back**: after a skill finishes, assert its verified effects. Verify with fresh sensing instead of assuming success.
- **Cached results**: cache query answers for the duration of one tick or one task step, with explicit invalidation on KB updates, so a tick does not wait on a reasoner.
- **Fallback on knowledge failure**: if a query times out or the KB is unavailable, the executive should hold or degrade safely and not guess.

### Ontology Engineering Process

| Step | Activity | Output |
| --- | --- | --- |
| 1. Scope | State purpose, users, and boundaries | Scope statement |
| 2. Competency questions (CQs) | List the questions the ontology must answer | CQ list |
| 3. Reuse | Survey and select existing ontologies | Import plan |
| 4. Conceptualize | Define classes, properties, and key axioms | Draft model |
| 5. Formalize | Encode in OWL and add SHACL shapes | Ontology files |
| 6. Populate | Load or generate individuals | Initial ABox |
| 7. Evaluate | Reason, query, and validate against the CQs | Test report |
| 8. Maintain | Version, document, and manage change | Release process |

Established methodologies include Ontology Development 101 (Noy and McGuinness), METHONTOLOGY, NeOn, and SAMOD. They differ in ceremony, but all center on requirements, reuse, and iterative testing.

#### Competency Questions

| Competency Question | Required Vocabulary | Test Form |
| --- | --- | --- |
| Which robots can perform task T? | `Robot`, `offersCapability`, `requiresCapabilityType`, capability taxonomy | `SELECT` query |
| Is there a robot that can carry 5 kg? | `payloadKg` | `ASK` query |
| Where is object O, and how fresh is that fact? | `locatedIn`, confidence, timestamp | `SELECT` with annotation |
| Which tasks can start now? | Task dependencies, state | `SELECT` with `FILTER NOT EXISTS` |
| Which zones are off-limits to this robot? | Zone classes, restriction properties | `SELECT` query |

#### Design Patterns and Practices

- **Descriptions and situations**: model roles and contexts (an object is a "tool" *in a task*) instead of making every contextual role a subclass.
- **Keep classes about essence.** Roles, states, and phases belong in separate structures, not in the class hierarchy.
- **Modular design**: separate modules for robot description, environment, tasks, units, and time, with explicit imports.
- **Naming**: stable, dereferenceable IRIs, consistent label conventions, and human-readable `rdfs:label` and `rdfs:comment`.
- **Avoid over-axiomatization.** Strong axioms that are not needed by any competency question increase reasoning cost and brittleness.
- **Units and datatypes**: attach units explicitly (a units ontology such as QUDT helps) so a payload in grams is never read as kilograms.
- **Versioning**: use `owl:versionIRI` and keep a changelog. Treat removing or re-meaning a term as a breaking change.
- **Document the intended use** of each property, including whether "missing" means "unknown" or "false".

### Knowledge Acquisition

| Source | Examples | Reliability and Notes |
| --- | --- | --- |
| Hand-authored | Task libraries, safety zones, capability descriptions | High quality, labor-intensive, versioned like code |
| Imported ontologies | Upper and domain ontologies, commonsense resources | Check license, coverage, and fit |
| Robot self-description | URDF/SRDF, sensor specs, health monitors | Convert to ontology terms and keep in sync |
| Perception | Object detection, pose estimation, scene graphs | Noisy, needs confidence, anchoring, and decay |
| Skill execution | Outcomes, force and slip signals | Verify effects before asserting |
| Human input | Operator corrections, demonstrations, instructions | High value, needs provenance and conflict handling |
| Learning from experience | Statistics over logged episodes | Can improve defaults [quality depends on the data] |
| Language models | Extracting candidate facts or mapping instructions to ontology terms | Treat output as unverified until validated against the ontology and sensors |

#### Language Models and Knowledge

Large language models are sometimes combined with ontologies to interpret instructions or propose plans. A cautious pattern keeps the ontology and KB as the authority:

- Constrain the model's output to ontology-defined action and object names, then validate each proposed step against type rules and SHACL shapes.
- Check proposed preconditions against the KB and current confidence before execution.
- Log provenance for any fact or plan fragment produced by a model, and require confirmation for high-risk actions.
- Behavior of such pipelines depends heavily on the model and prompts, so evaluate them on your own tasks [Unverified for any specific system].

### Interoperability and Integration

- **Alignment**: map terms between ontologies using `owl:equivalentClass`, `rdfs:subClassOf`, or SKOS matching properties. Avoid `owl:sameAs` unless the two IRIs really denote the same individual, because it merges all their properties.
- **Heterogeneous fleets**: each vendor's adapter translates native status into shared ontology terms, so coordination logic uses one vocabulary.
- **Digital twins and industrial models**: map OPC UA, AutomationML, or Asset Administration Shell structures to ontology classes where cross-system reasoning is needed.
- **ROS integration**: wrap the KB as a node with services for query, assert, and retract, plus topics for change notifications. Keep message definitions stable and version them. Details differ between ROS 2 releases and middleware [Unverified for any specific release].
- **Sensors and observations**: describe observations with a vocabulary such as SOSA/SSN so measurements carry their procedure, result time, and feature of interest.
- **Units and coordinate frames**: store units and the reference frame with every quantity. Mixing frames is a common source of silent errors.

### Tooling

| Tool | Use |
| --- | --- |
| **Protégé** | Ontology editor with reasoner plugins and visualization |
| **OWL API, Apache Jena, RDF4J** | JVM libraries for ontologies, triple stores, SPARQL, and rules |
| **rdflib, Owlready2, pySHACL** | Python libraries for RDF, OWL reasoning, and SHACL validation |
| **SWI-Prolog with semantic web libraries** | Rule-based reasoning and procedural attachments |
| **Triple stores and graph databases** | Persistent storage and indexed queries (RDF stores, property-graph databases) |
| **Reasoners (HermiT, Pellet, FaCT++, ELK)** | Classification and consistency checking |
| **Ontology quality tools** | Pitfall scanners and documentation generators |
| **Visualization** | Graph viewers for ontology structure and semantic maps |

Capabilities, licensing, and APIs change between versions, so verify against current documentation [Unverified for any specific version].

### Safety and Security Considerations

- A knowledge base is **not a safety function**. Protective stops, speed-and-separation monitoring, and emergency stops belong to safety-rated hardware and certified controllers, and the knowledge layer must react to them.
- **Wrong or stale knowledge causes unsafe actions.** Gate safety-relevant decisions on fresh, sufficiently confident observations, and treat "unknown" as "not safe to assume".
- Keep **safety rules and keep-out zones** enforced independently at the controller level. An ontology rule that forbids entering a zone is advisory unless a separate protective layer enforces it.
- **Inconsistency handling**: define behavior when the KB becomes inconsistent (hold, fall back to a verified snapshot, or alert an operator). Do not continue planning from an inconsistent state.
- **Latency**: reasoning can take long and unpredictably, so never place it inside hard real-time control. Use timeouts and safe defaults.
- **Access control and integrity**: authenticate writers, restrict who can assert or retract safety-relevant facts, and log changes. A poisoned KB (injected false facts) can steer a robot into unsafe behavior.
- **Human review** for knowledge imported from external or generated sources, especially for facts that influence hazardous actions.
- Formal assessment follows the standards applicable to the system (for example ISO 10218 for industrial robots and ISO 13849 for safety-related control systems). Consult the editions that apply to your deployment.

### Evaluation and Testing

**Metrics**

| Metric | Meaning |
| --- | --- |
| CQ coverage | Fraction of competency questions the KB answers correctly |
| Query latency (median and tail) | Time to answer typical and worst-case queries |
| Reasoning time vs. KB size | Scaling behavior of classification and materialization |
| Grounding precision and recall | Correctness and completeness of perception-derived assertions against ground truth |
| Staleness rate | Share of queried facts older than their useful half-life |
| Inconsistency rate | Contradictions detected per hour or per merge |
| Duplicate-individual rate | Anchoring failures creating multiple symbols for one object |
| Task success impact | Change in mission success when knowledge-based decisions are enabled |

**Test strategies**

- **CQ unit tests**: encode each competency question as a `SELECT` or `ASK` query against a fixture KB and assert the expected answers.
- **SHACL validation in CI**: fail the build when data violates shapes, such as a task with no required capability.
- **Reasoner regression**: classify the ontology on every change and compare the inferred hierarchy against an approved baseline.
- **Property tests**: retracting a fact removes everything derived only from it, queries return the same answers after reload, and inference reaches a fixpoint.
- **Scale tests**: grow the number of individuals and assertions to find where query latency or update cost becomes unacceptable.
- **Fault injection**: feed contradictory assertions, duplicated detections, delayed or out-of-order updates, and missing sensor data, then check that the executive reaches a safe, defined behavior.
- **Replay tests**: replay recorded perception and skill logs through a new ontology or KB version and compare the resulting facts.
- **Human review** of explanations for important inferences, to catch axioms that are logically valid but practically wrong.

### Design Guidelines and Anti-Patterns

| Anti-Pattern | Why It Hurts | Better Practice |
| --- | --- | --- |
| Building an ontology without competency questions | No way to know when it is done or correct | Write and test CQs first |
| Rebuilding concepts that standard ontologies already define | Incompatible vocabularies, wasted effort | Reuse and align with established ontologies |
| Treating `rdfs:domain` and `rdfs:range` as constraints | They infer types instead of rejecting data | Use SHACL for validation |
| Silent open-to-closed-world conversion | Unobserved hazards become "absent" | Make the choice per predicate and flag safety-relevant unknowns |
| Storing facts without time or confidence | Stale beliefs drive actions | Timestamps, confidence, decay, re-observation |
| Class hierarchies that encode roles and states | Rigid, contradictory taxonomies | Model roles and phases separately |
| Heavy OWL reasoning in the control loop | Unbounded latency | Precompute, cache, and keep reasoning off the real-time path |
| One monolithic ontology | Hard to maintain and slow to reason over | Modular design with explicit imports |
| Merging detections without anchoring logic | Duplicate or swapped individuals | Gated data association and hypothesis tracking |
| Using `owl:sameAs` loosely | Merges all properties and can cause inconsistency | Use mapping properties unless identity is certain |
| Ignoring units and frames | Silent numeric errors | Explicit units and coordinate frames |
| Unversioned ontology changes | Breaks downstream systems | Versioned releases and changelogs |
| Trusting model-generated facts directly | Unverified or hallucinated knowledge enters the KB | Validate against the ontology and sensors, record provenance |
| Treating ontology rules as the safety layer | Unsafe if the knowledge layer is wrong or down | Independent safety-rated protection |

**Conclusion**

Robot ontologies and knowledge representation give task coordination a shared, inspectable account of what exists, what can be done, and what is currently believed. Ontologies fix the vocabulary through layered, reusable models, and description-logic axioms support classification and capability matching. SHACL and competency-question tests keep the knowledge base correct. Because robots operate in a changing, partially observed world, a practical design adds anchoring to ground symbols, timestamps and confidence to age facts, procedural attachments for geometric and kinematic predicates, and an explicit policy for the open-world versus closed-world boundary where knowledge feeds a planner. The executive uses knowledge through bounded, cached queries with defined behavior when knowledge is missing or stale. Safety remains the job of dedicated protective functions, and the knowledge layer informs decisions without replacing them.

**Related Topics**

- Description logics, OWL 2 profiles, and reasoning complexity
- SHACL and ontology validation pipelines
- Upper ontologies (DOLCE, BFO, SUMO) and ontology alignment
- KnowRob, SOMA, and knowledge-enabled robot control architectures
- IEEE 1872 standards (CORA, AuR, robot task representation)
- 3D scene graphs and semantic mapping
- Anchoring and perceptual data association
- Qualitative spatial and temporal reasoning (RCC-8, Allen interval algebra)
- Event calculus, fluents, and the frame problem
- Probabilistic knowledge graphs and Markov logic
- PDDL, HTN planning, and task and motion planning (TAMP) integration
- Behavior tree design with knowledge-driven condition nodes
- Knowledge graph embeddings and neuro-symbolic integration
- Language-model grounding with ontologies and affordances
- Provenance, trust, and security for shared robot knowledge bases
- Digital twins and industrial information models (OPC UA, AutomationML, Asset Administration Shell)