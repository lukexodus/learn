## Ontologies and Knowledge Graphs


### Overview

An **ontology** is a formal, explicit specification of a shared conceptualization: a vocabulary of classes, relations, attributes, and axioms that fixes the meaning of terms so that independent systems interpret data the same way. A **knowledge graph (KG)** is a graph-structured dataset in which entities are nodes and typed relations are edges, usually organized by an ontology (the schema layer) and populated with instance data (the assertion layer).

In Systems Architecture & Design for Robotics & Automation, ontologies and knowledge graphs address *semantic interoperability*: two systems may agree on a transport protocol and a message syntax (for example, OPC UA, MQTT, or ROS 2 messages) and still disagree on what "payload", "station", "skill", or "ready" means. Ontologies make those meanings machine-readable, which enables capability matching, automated configuration, consistency checking, root-cause reasoning, and integration of engineering data from heterogeneous tools.

**Key Points**

- Syntax interoperability (how bytes are encoded) and semantic interoperability (what the data means) are separate layers; ontologies address the second.
- An ontology provides *intensional* knowledge (schema and axioms); a knowledge graph combines it with *extensional* knowledge (instances and facts).
- Two dominant graph data models exist: **RDF** (standards-based, IRI-identified, reasoning-friendly) and **labeled property graphs** (developer-friendly, attribute-rich edges, query-optimized).
- Formal reasoning (description logic, rule engines) can derive implicit facts, but expressiveness trades against computational cost.
- Standards and specifications evolve; verify version-specific behavior of tools and standards before adoption.

### Foundational Concepts

#### Triples and Graph Semantics

The basic unit of RDF is the **triple** $(s, p, o)$ with subject $s$, predicate $p$, and object $o$. Subjects and predicates are IRIs (objects may also be literals or blank nodes). A graph $G$ is a set of triples:

$$G \subseteq (I \cup B) \times I \times (I \cup B \cup L)$$

where $I$ is the set of IRIs, $B$ blank nodes, and $L$ literals.

#### The Semantic Web Technology Stack

| Layer | Standard | Role |
| --- | --- | --- |
| Identification | IRI | Globally unique names for entities and terms |
| Data model | RDF 1.1 | Triples, named graphs, datasets |
| Serialization | Turtle, JSON-LD, N-Triples, RDF/XML | Exchange formats |
| Light schema | RDFS | Class and property hierarchies, domain and range |
| Rich schema | OWL 2 | Axioms based on description logic |
| Constraints | SHACL | Closed-world validation of data shapes |
| Query | SPARQL 1.1 | Pattern matching, aggregation, federation, updates |
| Rules | SWRL, RIF, N3 rules | Rule-based inference (support varies by tool) |
| Vocabulary mapping | SKOS | Concept schemes and mapping relations |
| Mapping from legacy data | R2RML, RML | Declarative mapping from relational or semi-structured data to RDF |

#### Ontology vs Taxonomy vs Schema vs Knowledge Graph

| Artifact | Typical Content | Formal Reasoning |
| --- | --- | --- |
| Taxonomy | Hierarchy of terms (is-a) | Minimal |
| Controlled vocabulary or thesaurus (SKOS) | Terms, synonyms, broader and narrower | Minimal |
| Relational or JSON schema | Structure and datatypes | None (structural validation only) |
| Ontology (RDFS or OWL) | Classes, properties, axioms | Yes (entailment, consistency, classification) |
| Knowledge graph | Ontology plus large instance data, often from many sources | Optional, depending on store and reasoner |

#### Open World vs Closed World

- **Open World Assumption (OWA)**: absence of a statement does not imply its falsity. OWL reasoning follows OWA.
- **Closed World Assumption (CWA)**: what is not stated is treated as false. Databases and SHACL validation behave in a closed-world manner.
- **Unique Name Assumption (UNA)**: distinct names refer to distinct entities. OWL does *not* assume UNA; two IRIs may denote the same individual unless declared otherwise (`owl:differentFrom`, `owl:AllDifferent`).

These differences are a frequent source of design errors. For example, an OWL cardinality restriction does not *validate* data (a missing value is simply an unknown), whereas a SHACL shape does.

### Description Logic and OWL 2

OWL 2 DL is based on the description logic $\mathcal{SROIQ}(\mathbf{D})$. Common constructors:

| Constructor | DL Notation | OWL Construct |
| --- | --- | --- |
| Subclass | $C \sqsubseteq D$ | `rdfs:subClassOf` |
| Equivalence | $C \equiv D$ | `owl:equivalentClass` |
| Intersection | $C \sqcap D$ | `owl:intersectionOf` |
| Union | $C \sqcup D$ | `owl:unionOf` |
| Complement | $\neg C$ | `owl:complementOf` |
| Existential restriction | $\exists R.C$ | `owl:someValuesFrom` |
| Universal restriction | $\forall R.C$ | `owl:allValuesFrom` |
| Cardinality | $\geq n\,R.C$, $\leq n\,R.C$ | `owl:minQualifiedCardinality`, `owl:maxQualifiedCardinality` |
| Inverse role | $R^{-}$ | `owl:inverseOf` |
| Transitive role | $R^{+} \sqsubseteq R$ | `owl:TransitiveProperty` |
| Role chain | $R \circ S \sqsubseteq T$ | `owl:propertyChainAxiom` |

**Example: a defined class.** A robot able to transport items can be defined as:

$$\mathit{TransportCapableRobot} \equiv \mathit{Robot} \sqcap \exists\, \mathit{hasCapability}.\mathit{Transport}$$

Any individual known to be a `Robot` with at least one `hasCapability` link to an instance of `Transport` (or a subclass) is classified automatically as a `TransportCapableRobot`.

#### OWL 2 Profiles and Complexity

| Profile | Optimized For | Reasoning Complexity (approximate) |
| --- | --- | --- |
| OWL 2 DL | Maximum decidable expressiveness | Worst-case N2EXPTIME-complete (ontology consistency) |
| OWL 2 EL | Large ontologies with many classes and properties (biomedical style) | PTIME |
| OWL 2 QL | Query answering over large data via query rewriting to relational databases | AC0 in data complexity |
| OWL 2 RL | Rule-based implementation over triple stores | PTIME |
| OWL 2 Full | Unrestricted RDF semantics | Undecidable |

Practical guidance: choose the *least expressive profile that captures the needed axioms*. Runtime systems on constrained robot hardware commonly use RDFS plus a restricted rule set, with heavy DL reasoning performed at engineering time. [Inference]

### Ontology Landscape for Robotics and Automation

#### Upper (Foundational) Ontologies

Upper ontologies define domain-independent categories (object, process, quality, event, role) so that domain ontologies align with each other.

| Ontology | Notes |
| --- | --- |
| BFO (Basic Formal Ontology) | ISO/IEC 21838-2; realist, widely used in science and industrial ontology efforts |
| DOLCE and DUL (DOLCE+DnS Ultralite) | Cognitive, descriptive; DUL underlies several robotics ontologies |
| SUMO | Large upper ontology with extensive mappings |

#### Robotics and Automation Domain Ontologies and Standards

| Resource | Scope |
| --- | --- |
| IEEE 1872-2015 (CORA) | Core Ontology for Robotics and Automation: robot, robot part, robot group, environment, and position concepts |
| IEEE 1872.2 (AuR) | Autonomous Robotics ontology extending CORA (verify current published version) |
| IEEE 1872.1 | Robot Task Representation (verify current publication status) |
| KnowRob and SOMA | Knowledge processing for robots; SOMA (Socio-physical Model of Activities) provides a shared vocabulary for activities, objects, and environments, building on DUL |
| ORO / OpenRobots ontology | Knowledge base for human-robot interaction and symbolic grounding |
| SOSA/SSN (W3C) | Sensor, observation, sample, and actuator vocabulary |
| QUDT | Quantities, units, dimensions, and datatypes |
| W3C WoT Thing Description | JSON-LD description of thing properties, actions, and events |
| Asset Administration Shell (IDTA) | Industry 4.0 digital twin metamodel using submodels and semantic IDs (ECLASS, IEC CDD references) |
| OPC UA Information Models | Typed address-space models, including Companion Specifications (for example, OPC UA for Robotics) |
| AutomationML (IEC 62714) | Plant engineering data exchange (CAEX-based), often mapped to ontologies |
| ECLASS and IEC 61360 | Product and property classification with standardized identifiers (IRDI) |

Several mappings between OPC UA NodeSets, AutomationML, AAS, and RDF/OWL have been published in research and open-source tooling. Their maturity and coverage vary, so evaluate each against the specific information model in use. [Unverified]

#### Capability, Skill, and Service Modeling

A common pattern in skill-based engineering separates three levels:

- **Capability**: an implementation-independent, abstract ability (for example, "joining" or "transporting").
- **Skill**: an executable implementation of a capability on specific equipment, exposed through an interface (for example, an OPC UA method or a ROS 2 action).
- **Service**: a skill exposed in an orchestration context (for example, to an MES).

Modeling this split in an ontology enables **capability matching**: finding which resources can satisfy a required process step without hard-coded integration. The exact class names differ among published capability-skill-service ontologies.

### Reference Architecture for an Interoperability Knowledge Graph

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 540" width="780" height="540" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Knowledge Graph Reference Architecture (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold">Knowledge Graph Reference Architecture (svg_diagram)</text>
<rect x="40" y="45" width="700" height="80" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="390" y="68" text-anchor="middle" font-weight="bold">Consumers</text>
<text x="390" y="92" text-anchor="middle">Task planner | Fleet/MES orchestrator | Diagnostics | Engineering tools | LLM assistant</text>
<text x="390" y="112" text-anchor="middle">SPARQL / GraphQL / REST / Cypher interfaces</text>
<rect x="40" y="140" width="700" height="95" fill="#eaf7ec" stroke="#2f855a" />
<text x="390" y="163" text-anchor="middle" font-weight="bold">Knowledge Services</text>
<text x="390" y="187" text-anchor="middle">Triple store / graph database | Reasoner (OWL RL, DL, rules)</text>
<text x="390" y="209" text-anchor="middle">SHACL validation | Provenance and versioning | Access control</text>
<rect x="40" y="250" width="700" height="80" fill="#fff6e5" stroke="#c05621" />
<text x="390" y="273" text-anchor="middle" font-weight="bold">Semantic Layer</text>
<text x="390" y="297" text-anchor="middle">Core ontology | Domain ontologies | Alignments (SKOS, SSSOM) | SHACL shapes</text>
<text x="390" y="317" text-anchor="middle">Upper ontology (BFO / DUL) | Units (QUDT) | Sensors (SOSA)</text>
<rect x="40" y="345" width="700" height="80" fill="#fdecec" stroke="#c53030" />
<text x="390" y="368" text-anchor="middle" font-weight="bold">Ingestion and Mapping</text>
<text x="390" y="392" text-anchor="middle">R2RML / RML mappings | OPC UA NodeSet import | AAS import | CAEX / AutomationML import</text>
<text x="390" y="412" text-anchor="middle">Streaming adapters (MQTT, ROS 2) | Virtual KG (OBDA)</text>
<rect x="40" y="440" width="700" height="75" fill="#f3f0fa" stroke="#6b46c1" />
<text x="390" y="463" text-anchor="middle" font-weight="bold">Sources</text>
<text x="390" y="487" text-anchor="middle">PLM / CAD | ERP / MES | PLC and OPC UA servers | ROS 2 graph | Fleet managers | Documents</text>
</svg>

**Construction pipeline**

```mermaid
flowchart TD
    A[Source systems: PLM, MES, OPC UA, ROS 2, AAS] --> B[Extract and normalize]
    B --> C[Map to ontology: R2RML, RML, custom adapters]
    C --> D[Generate RDF or property graph]
    D --> E{SHACL validation}
    E -- pass --> F[Load into graph store]
    E -- fail --> G[Quarantine and report]
    F --> H[Reasoning and materialization]
    H --> I[Query services: SPARQL, REST, GraphQL]
    I --> J[Consumers: planners, orchestrators, diagnostics]
    F --> K[Provenance and version metadata]
```

### Worked Example: Modeling Robot Capabilities

#### Step 1: Define the Ontology (Turtle)

```turtle
@prefix rob:  <http://example.org/robotics#> .
@prefix owl:  <http://www.w3.org/2002/07/owl#> .
@prefix rdf:  <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
@prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .
@prefix xsd:  <http://www.w3.org/2001/XMLSchema#> .

<http://example.org/robotics> a owl:Ontology ;
    owl:versionInfo "0.1.0" .

# Classes
rob:Robot       a owl:Class .
rob:MobileRobot a owl:Class ; rdfs:subClassOf rob:Robot .
rob:Manipulator a owl:Class ; rdfs:subClassOf rob:Robot .
rob:Capability  a owl:Class .
rob:Transport   a owl:Class ; rdfs:subClassOf rob:Capability .
rob:LiftTransport a owl:Class ; rdfs:subClassOf rob:Transport .
rob:Grasping    a owl:Class ; rdfs:subClassOf rob:Capability .
rob:Task        a owl:Class .

# Properties
rob:hasCapability a owl:ObjectProperty ;
    rdfs:domain rob:Robot ;
    rdfs:range  rob:Capability .

rob:requiresCapability a owl:ObjectProperty ;
    rdfs:domain rob:Task ;
    rdfs:range  rob:Capability .

rob:maxPayloadKg a owl:DatatypeProperty , owl:FunctionalProperty ;
    rdfs:domain rob:Robot ;
    rdfs:range  xsd:decimal .

# Defined class: robot with at least one transport capability
rob:TransportCapableRobot owl:equivalentClass [
    a owl:Class ;
    owl:intersectionOf (
        rob:Robot
        [ a owl:Restriction ;
          owl:onProperty rob:hasCapability ;
          owl:someValuesFrom rob:Transport ]
    )
] .
```

#### Step 2: Instance Data

```turtle
@prefix rob: <http://example.org/robotics#> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
@prefix ex:  <http://example.org/site#> .

ex:cap1 a rob:LiftTransport .
ex:cap2 a rob:Grasping .

ex:amr07 a rob:MobileRobot ;
    rob:hasCapability ex:cap1 ;
    rob:maxPayloadKg "600"^^xsd:decimal .

ex:arm02 a rob:Manipulator ;
    rob:hasCapability ex:cap2 ;
    rob:maxPayloadKg "12.5"^^xsd:decimal .

ex:task42 a rob:Task ;
    rob:requiresCapability ex:cap1 .
```

#### Step 3: Constrain Data with SHACL

```turtle
@prefix sh:  <http://www.w3.org/ns/shacl#> .
@prefix rob: <http://example.org/robotics#> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .

rob:RobotShape a sh:NodeShape ;
    sh:targetClass rob:Robot ;
    sh:property [
        sh:path rob:maxPayloadKg ;
        sh:datatype xsd:decimal ;
        sh:minCount 1 ;
        sh:maxCount 1 ;
        sh:minExclusive 0 ;
        sh:message "A robot must declare exactly one positive maxPayloadKg." ;
    ] ;
    sh:property [
        sh:path rob:hasCapability ;
        sh:minCount 1 ;
        sh:message "A robot must declare at least one capability." ;
    ] .
```

#### Step 4: Validate, Reason, and Query (Python)

```python
from rdflib import Graph
from pyshacl import validate
import owlrl

g = Graph()
g.parse("ontology.ttl", format="turtle")
g.parse("data.ttl", format="turtle")
shapes = Graph().parse("shapes.ttl", format="turtle")

# 1. Closed-world validation (SHACL)
conforms, _, report_text = validate(g, shacl_graph=shapes, inference="rdfs")
print("Conforms:", conforms)
if not conforms:
    print(report_text)

# 2. Open-world inference (OWL 2 RL materialization)
owlrl.DeductiveClosure(owlrl.OWLRL_Semantics).expand(g)

# 3. Query: which robots can serve which tasks?
query = """
PREFIX rob:  <http://example.org/robotics#>
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#>
PREFIX rdf:  <http://www.w3.org/1999/02/22-rdf-syntax-ns#>

SELECT DISTINCT ?task ?robot
WHERE {
  ?task  rob:requiresCapability ?need .
  ?need  rdf:type/rdfs:subClassOf* ?needClass .
  ?robot rob:hasCapability ?cap .
  ?cap   rdf:type/rdfs:subClassOf* ?needClass .
  ?needClass rdfs:subClassOf* rob:Capability .
  FILTER(?needClass = ?needClass)
}
"""
for row in g.query(query):
    print(row.task, row.robot)

# 4. Verify the defined class was classified by the reasoner
ask = """
PREFIX rob: <http://example.org/robotics#>
PREFIX ex:  <http://example.org/site#>
ASK { ex:amr07 a rob:TransportCapableRobot }
"""
print("amr07 is TransportCapableRobot:", g.query(ask).askAnswer)
```

**Output** (expected; exact formatting and extra triples vary by library version):



```
Conforms: True
http://example.org/site#task42 http://example.org/site#amr07
amr07 is TransportCapableRobot: True
```

Note that the task query matches robots whose capability instance shares *any* class in the required capability's type hierarchy, including the generic `Capability` class. A production query should instead match on the *most specific required type* (for example, using `rob:requiresCapability` with an explicit `rdf:type` pattern, or a class-level `requiresCapabilityType` property) to avoid over-matching. This is a modeling choice, not a limitation of SPARQL.

#### Semantic Reasoning Observations

- `ex:arm02` is *not* inferred to be a `TransportCapableRobot`, but it is also not inferred to be *not* one. Under OWA, an unstated capability is simply unknown.
- If the RobotShape is changed to require `sh:minCount 2` capabilities, SHACL immediately flags `ex:amr07`, because validation checks the data as stated.

### Property Graphs vs RDF

| Aspect | RDF (with OWL, SHACL) | Labeled Property Graph |
| --- | --- | --- |
| Identity | Global IRIs | Local IDs (global IDs by convention) |
| Edge attributes | Via reification, named graphs, or RDF-star | Native key-value properties on edges |
| Schema | Ontology-based, open | Optional, often database-specific constraints |
| Reasoning | Standardized semantics | Typically application logic or plugins |
| Query language | SPARQL (standardized) | Cypher, Gremlin, GQL (ISO/IEC 39075) |
| Federation and data sharing | Strong (IRIs, SPARQL federation) | Weaker; usually single-database |
| Typical engines | Apache Jena Fuseki, GraphDB, Stardog, Oxigraph, Virtuoso, Blazegraph | Neo4j, Memgraph, JanusGraph, TigerGraph |

**Example: the same fact in Cypher**

```cypher
MERGE (r:MobileRobot {id: "amr07", maxPayloadKg: 600})
MERGE (c:LiftTransport {id: "cap1"})
MERGE (r)-[:HAS_CAPABILITY {since: date("2026-01-15")}]->(c);

MATCH (t:Task)-[:REQUIRES]->(need:Transport)<-[:HAS_CAPABILITY]-(r:Robot)
RETURN t.id, r.id;
```

Selection guidance: prefer RDF when cross-organizational interoperability, standard vocabularies, and formal inference are priorities; prefer property graphs when single-system analytics, traversal performance, and developer ergonomics dominate. Hybrid approaches exist (for example, RDF for the semantic layer with property-graph projections for analytics). [Inference]

### Mapping Heterogeneous Sources into the Graph

#### Declarative Mapping with R2RML or RML

R2RML maps relational tables to RDF; RML generalizes to CSV, JSON, and XML.

```turtle
@prefix rr:  <http://www.w3.org/ns/r2rml#> .
@prefix rob: <http://example.org/robotics#> .

<#RobotMap> a rr:TriplesMap ;
    rr:logicalTable [ rr:tableName "robots" ] ;
    rr:subjectMap [
        rr:template "http://example.org/site#robot/{robot_id}" ;
        rr:class rob:Robot
    ] ;
    rr:predicateObjectMap [
        rr:predicate rob:maxPayloadKg ;
        rr:objectMap [ rr:column "payload_kg" ; rr:datatype <http://www.w3.org/2001/XMLSchema#decimal> ]
    ] .
```

#### Virtual Knowledge Graphs (OBDA)

Instead of copying data, a virtual KG (for example, with Ontop) rewrites SPARQL queries into SQL over the original databases using mappings plus an OWL 2 QL ontology. This keeps a single source of truth and avoids synchronization lag, at the cost of query-time translation overhead and limited reasoning expressiveness.

#### OPC UA, AAS, and ROS 2 Integration Patterns

- **OPC UA**: import the NodeSet XML (types, variables, methods) as classes and properties; keep a stable mapping between NodeId and IRI; expose live values through a streaming adapter rather than by materializing every sample.
- **AAS**: map submodel elements to RDF properties, using the `semanticId` (for example, an ECLASS IRDI) to link to ontology terms.
- **ROS 2**: describe nodes, topics, actions, and message types as instances, and attach semantic annotations (units, frames, capability links) via configuration files. Live graph introspection can populate the KG, but the semantics must be authored by engineers.

**Key Points**

- Keep *model-level* data (types, capabilities, topology) in the KG and *high-rate telemetry* in time-series stores; link them by identifiers.
- Persist the source identifier and mapping version of every ingested statement for traceability.

### Aligning Ontologies Across Vendors and Standards

Interoperability seldom starts from a single ontology. Alignment strategies:

| Technique | Mechanism | Caution |
| --- | --- | --- |
| Shared upper ontology | Both models extend the same foundational classes | Requires early agreement |
| `rdfs:subClassOf` bridging | Vendor class declared a subclass of a standard class | Asymmetric; adds inference |
| `owl:equivalentClass` / `owl:equivalentProperty` | Declares semantic identity | Strong logical consequences; wrong claims propagate |
| `owl:sameAs` | Declares two individuals identical | Very strong; merges all properties; misuse is common |
| SKOS mapping (`exactMatch`, `closeMatch`, `broadMatch`) | Soft, annotation-level links | No logical entailment; safer when meanings differ slightly |
| SSSOM mapping sets | Tabular mapping with provenance and confidence | Tooling support varies |
| Automated matching (lexical, structural, embedding-based) | Candidate generation | Requires human review before use in safety-relevant logic |

**Example: bridging a vendor term**

```turtle
@prefix vx:  <http://vendorx.example.com/onto#> .
@prefix rob: <http://example.org/robotics#> .
@prefix skos: <http://www.w3.org/2004/02/skos/core#> .

vx:AutoCart rdfs:subClassOf rob:MobileRobot .        # logical bridge
vx:PayloadLimit skos:closeMatch rob:maxPayloadKg .   # soft mapping (units may differ)
```

Unit and reference-frame differences are classic traps: map quantities through QUDT units and convert explicitly rather than treating differently scaled numbers as equal.

### Knowledge Graph Embeddings and Machine Learning

Symbolic reasoning handles *known* rules; statistical methods address incompleteness and noise.

A translation-based embedding such as **TransE** represents entities and relations as vectors, with the intuition $\mathbf{h}+\mathbf{r}\approx\mathbf{t}$ for a true triple $(h, r, t)$. The score and margin-ranking loss are:

$$f(h,r,t) = -\lVert \mathbf{h}+\mathbf{r}-\mathbf{t} \rVert_{p}$$



$$\mathcal{L} = \sum_{(h,r,t)\in S}\;\sum_{(h',r,t')\in S'} \max\big(0,\; \gamma + \lVert \mathbf{h}+\mathbf{r}-\mathbf{t} \rVert - \lVert \mathbf{h}'+\mathbf{r}-\mathbf{t}' \rVert\big)$$

where $S$ is the set of observed triples, $S'$ a set of corrupted (negative) triples, and $\gamma$ a margin. Other model families include DistMult, ComplEx, RotatE, and graph neural networks (R-GCN).

Typical applications in automation: link prediction for missing component relationships, entity resolution across catalogs, anomaly detection in equipment topology, and recommendation of compatible parts. Predicted links are *hypotheses* and should be marked with confidence and provenance, not inserted as asserted facts. [Inference]

#### LLMs and Knowledge Graphs

- **Graph-grounded retrieval (GraphRAG-style)**: retrieve subgraphs relevant to a question and supply them as context to a language model.
- **Natural-language to SPARQL or Cypher**: a language model drafts a query; schema-aware validation (check classes, properties, and expected result shapes against the ontology) and read-only execution reduce risk.
- **Ontology and KG construction assistance**: extraction of candidate triples from manuals; human curation remains necessary.

Language-model output must not be allowed to drive actuation or safety-relevant decisions without deterministic verification layers. Reliability of such pipelines is application- and model-dependent and should be evaluated empirically. [Unverified]

### Knowledge Graphs at Runtime in Robot Systems

| Use Case | Knowledge Used | Typical Reasoning |
| --- | --- | --- |
| Task planning with semantic maps | Object types, locations, affordances | Subsumption, rule-based preconditions |
| Capability-based resource allocation | Robot capabilities, task requirements | Class matching, constraint checking |
| Configuration validation | Interface compatibility, units, limits | SHACL, OWL consistency |
| Diagnostics and root cause analysis | Component topology, failure modes | Graph traversal, rule inference |
| Human-robot interaction | Symbolic grounding of references ("the red box on the shelf") | Entity lookup with spatial relations |
| Fleet and site integration | Facility topology, shared resources, policies | Graph queries, access rules |

**Example: SPARQL query for diagnostics (components upstream of a failed unit)**

```sparql
PREFIX rob: <http://example.org/robotics#>
PREFIX ex:  <http://example.org/site#>

SELECT DISTINCT ?upstream ?type
WHERE {
  ex:conveyor3 rob:dependsOn+ ?upstream .
  ?upstream a ?type .
}
```

The `rob:dependsOn+` property path performs transitive traversal without requiring OWL transitivity inference; alternatively, declare `rob:dependsOn a owl:TransitiveProperty` and materialize.

Runtime considerations:

- **Latency**: embedded stores and in-memory graphs (for example, Oxigraph or an in-process rdflib graph) suit local, low-latency queries; remote triple stores suit site-level knowledge. Actual latency depends on dataset size, query shape, and hardware. [Unverified]
- **Determinism**: real-time control loops must not depend on unbounded reasoning or query time. Pre-compute decisions or cache results, and keep the KG in the planning and supervisory layers.
- **Consistency**: synchronize local robot KGs with the site KG using versioned snapshots or change feeds.

### Ontology Engineering Methodology

1. **Scope and competency questions**: write the questions the KG must answer (for example, "Which robots on site can carry 500 kg between levels?").
2. **Reuse**: select existing standard ontologies first; extend rather than reinvent.
3. **Conceptualize**: identify classes, relations, and constraints; resolve upper-level categories (object vs process, role vs type).
4. **Formalize**: encode in OWL with annotations (`rdfs:label`, `rdfs:comment`, `skos:definition`).
5. **Validate**: run a reasoner for consistency, SHACL for data conformance, and competency questions as automated SPARQL tests.
6. **Publish**: use dereferenceable IRIs, content negotiation, and documentation (for example, with tools that generate human-readable pages).
7. **Maintain**: apply semantic versioning, `owl:versionIRI`, deprecation (`owl:deprecated true`), and a change-management process.

Established methodologies include METHONTOLOGY, NeOn, and agile approaches such as SAMOD. Patterns such as ontology design patterns (ODPs) help standardize recurring structures (for example, roles, participation, part-whole).

**Example: competency questions as tests**

```sparql
# CQ1: Every Task has at least one required capability
ASK {
  ?t a rob:Task .
  FILTER NOT EXISTS { ?t rob:requiresCapability ?c }
}
# Expected: false
```

### Design Guidance and Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Treating OWL axioms as validation constraints | Missing data not detected | Use SHACL for data validation |
| Overusing `owl:sameAs` | Unintended identity merging | Prefer SKOS mappings or scoped links |
| Modeling everything as classes | Explosion of classes, brittle hierarchy | Use properties, roles, and enumerated individuals where appropriate |
| Mixing instances and classes (punning) without intent | Reasoner confusion | Use punning deliberately and document it |
| Ignoring units and frames | Silent numerical errors | Adopt QUDT and explicit frame references |
| Unversioned ontologies | Breaking changes propagate unnoticed | Semantic versioning, change logs, CI checks |
| Reasoning in the real-time loop | Unbounded latency | Precompute; restrict to planning layers |
| No provenance | Untraceable errors | Named graphs or RDF-star for source and time |
| Over-modeling before use cases are known | Unused complexity | Drive scope with competency questions |
| Closed models for open ecosystems | Vendor lock-in | Align with published standards (IEEE 1872, SOSA, AAS) |

**Governance and Security**

- Apply access control at graph or named-graph level; restrict write access to ingestion pipelines.
- Record who changed what and when; signed or hashed snapshots help with audit.
- Treat SPARQL Update endpoints as privileged interfaces.
- Do not expose the ontology as the sole source for safety logic; safety-rated functions follow established functional safety processes (for example, IEC 61508 and ISO 13849 families).

### Evaluation Metrics

| Dimension | Metric |
| --- | --- |
| Ontology quality | Competency question coverage, consistency (no unsatisfiable classes), modularity, documentation completeness |
| Data quality | SHACL conformance rate, duplicate entity rate, timeliness |
| Alignment quality | Precision, recall, and F1 against reference mappings |
| Query performance | Latency percentiles, throughput under representative load |
| Embedding models | Mean reciprocal rank (MRR), Hits@k on held-out triples |
| Operational | Ingestion lag, synchronization drift, availability |

### Conclusion

Ontologies supply the shared meaning and knowledge graphs supply the connected, queryable data that together make heterogeneous robotic and automation systems interoperate beyond mere message exchange. A sound architecture reuses standard ontologies (IEEE 1872, SOSA/SSN, QUDT, AAS semantic IDs), separates open-world reasoning from closed-world validation, maps legacy sources declaratively, keeps real-time control independent of reasoning latency, and manages ontologies as versioned, governed engineering artifacts.

**Related Topics**

- OPC UA Information Modeling and Companion Specifications
- Asset Administration Shell Submodels and Semantic IDs
- W3C Web of Things Thing Description
- SHACL Shape Design and Validation Pipelines
- SPARQL Federation and Query Optimization
- Ontology Alignment and SSSOM Mapping Workflows
- KnowRob, SOMA, and Cognitive Robot Architectures
- Skill-Based Engineering and Capability Matching
- Knowledge Graph Embeddings and Link Prediction
- LLM-Assisted Ontology Engineering and Graph-Grounded Retrieval