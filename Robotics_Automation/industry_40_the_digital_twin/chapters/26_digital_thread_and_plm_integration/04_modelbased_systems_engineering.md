## Model-Based Systems Engineering


### Overview

Model-Based Systems Engineering (MBSE) is the formalized practice of using structured, machine-readable models — rather than free-text documents — as the primary artifact for capturing system requirements, architecture, behavior, and verification throughout the engineering lifecycle. MBSE is the discipline that typically originates the Digital Thread's earliest linkable artifacts (formal requirements and architecture elements), replacing traditional document-centric systems engineering where requirements live in Word/Excel and architecture lives in disconnected diagrams.

### MBSE vs. Traditional Document-Based Systems Engineering

| Aspect | Document-Based SE | MBSE |
| --- | --- | --- |
| Primary Artifact | Text documents, spreadsheets | Structured model (e.g., SysML) |
| Requirement Traceability | Manual cross-referencing | Native model relationships |
| Consistency Checking | Manual review | Automated model validation |
| Change Impact Analysis | Manual document search | Automated graph traversal |
| Reusability | Copy-paste | Model element reuse/reference |

### Core Modeling Language: SysML

The Systems Modeling Language (SysML), a UML-derived standard maintained by the Object Management Group (OMG), is the dominant MBSE notation. It organizes a system description into four pillars:

1. **Structure** — Block Definition Diagrams (BDD) and Internal Block Diagrams (IBD) defining system components and their interfaces.
2. **Behavior** — Activity Diagrams, Sequence Diagrams, and State Machine Diagrams defining how the system behaves over time.
3. **Requirements** — Requirement Diagrams formally linking requirements to design elements via `satisfy`, `verify`, and `derive` relationships.
4. **Parametrics** — Constraint blocks capturing mathematical relationships between properties (e.g., linking a beam's stress to its dimensions and load).

### MBSE Workflow

```mermaid
flowchart TD
    A[Stakeholder Needs] --> B[Formal Requirements Model<br/>SysML Requirement Diagram]
    B --> C[System Architecture Model<br/>SysML Block Definition Diagram]
    C --> D[Behavioral Model<br/>Activity / State Machine Diagrams]
    D --> E[Parametric Model<br/>Constraint Blocks]
    E --> F[Verification & Validation<br/>Test Case Linkage]
    F -.Trace Back.-> B
    C --> G[Digital Thread<br/>PLM / CAD Handoff]
```

### Key Points

- **MBSE formalizes the "V-Model" of systems engineering**: requirements definition and decomposition form the left side of the V, while integration, verification, and validation form the right side, with SysML models providing the traceable linkage across both sides.
- **Requirement satisfaction is a first-class, queryable relationship**: In SysML, a `«satisfy»` relationship formally links a design block to the requirement it fulfills, and a `«verify»` relationship links a test case to the requirement it validates — both are graph-traversable, not merely documented in prose.
- **MBSE is the natural upstream anchor of the Digital Thread**: Since MBSE requirement and architecture elements carry persistent unique identifiers by construction, they integrate naturally with the Digital Thread's traceability requirements described for the broader lifecycle.
- **Model consistency checking is automatable**: Because relationships are formally typed (not free text), tooling can automatically flag orphaned requirements (no satisfying design element), unverified requirements (no linked test case), or circular dependencies.
- **MBSE tooling ecosystem** includes commercial platforms (Cameo Systems Modeler / MagicDraw, IBM Rhapsody) and open standards support in tools like Capella (Eclipse-based, ARCADIA methodology) and the open-source SysML v2 reference implementation now under OMG standardization.

### Example: SysML Requirement Traceability (Textual Representation)

Since SysML is inherently graphical, the underlying relational structure is illustrated here in a simplified textual form.

```plaintext
Requirement REQ-200: "System shall maintain cabin temperature within 20-24°C"
|
|--satisfy--> Block: ThermalControlSubsystem
|                |
|                |--satisfy--> Block: HVACController
|                                  |
|                                  |--verify--> TestCase: TC-045 "Thermal Chamber Validation"
|
|--derive--> Requirement REQ-201: "HVAC response time shall be < 30s"
```

### Example: Automated Orphan-Requirement Check (Python, graph-based)

```python
import networkx as nx

model = nx.DiGraph()
model.add_edge("REQ-200", "ThermalControlSubsystem", relation="satisfy")
model.add_edge("ThermalControlSubsystem", "HVACController", relation="satisfy")
model.add_edge("HVACController", "TC-045", relation="verify")
model.add_node("REQ-201")  # added but never linked

def find_orphan_requirements(graph):
    orphans = []
    for node in graph.nodes():
        if node.startswith("REQ-"):
            in_edges = graph.in_edges(node)
            out_edges = graph.out_edges(node)
            if len(out_edges) == 0:
                orphans.append(node)
    return orphans

orphans = find_orphan_requirements(model)
```

**Output**: `['REQ-201']` — this requirement has no outgoing `satisfy` relationship to any design block, flagging it for review before the design phase is considered complete, since an unsatisfied requirement represents a traceability gap.

### Illustration: SysML Four Pillars (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
\<style\>
.box { fill: #1e293b; stroke: #38bdf8; stroke-width: 2; rx: 8; }
.center { fill: #1e293b; stroke: #fbbf24; stroke-width: 3; rx: 10; }
.label { fill: #f1f5f9; font-family: monospace; font-size: 13px; }
.arrow { stroke: #94a3b8; stroke-width: 2; fill: none; }
.title { fill: #f8fafc; font-family: monospace; font-size: 14px; font-weight: bold; }
\</style\>
<text x="220" y="24" class="title">SysML Four Pillars (svg_diagram)</text>
<rect x="270" y="120" width="160" height="60" class="center" />
<text x="285" y="155" class="label">SysML Model</text>
<rect x="270" y="20" width="160" height="50" class="box" />
<text x="285" y="50" class="label">Structure (BDD/IBD)</text>
<rect x="20" y="130" width="160" height="50" class="box" />
<text x="35" y="160" class="label">Requirements</text>
<rect x="520" y="130" width="160" height="50" class="box" />
<text x="540" y="160" class="label">Behavior</text>
<rect x="270" y="230" width="160" height="50" class="box" />
<text x="290" y="260" class="label">Parametrics</text>
<path d="M350 70 V120" class="arrow" />
<path d="M270 155 H180" class="arrow" />
<path d="M430 155 H520" class="arrow" />
<path d="M350 180 V230" class="arrow" />
</svg>

### [Inference] Adoption Considerations

Because transitioning from document-based systems engineering to full MBSE requires both new tooling and significant process/cultural change (engineers must learn formal modeling notation rather than prose specification writing), organizations frequently adopt MBSE incrementally — starting with formal requirements modeling alone before extending into full behavioral and parametric modeling — rather than migrating all four SysML pillars simultaneously.

### Conclusion

MBSE replaces ambiguous, document-scattered systems engineering artifacts with a single formally-linked model, making requirement satisfaction, verification status, and architectural dependencies programmatically queryable rather than manually cross-referenced. As the typical point of origin for the Digital Thread's earliest traceable elements, the rigor of an organization's MBSE practice directly bounds how much genuine, automatable traceability the rest of its Digital Thread and PLM integration can ultimately achieve.

**Related Topics**

- SysML v2 and its evolution from SysML v1
- The Systems Engineering V-Model and verification/validation planning
- Capella and the ARCADIA methodology for architecture-centric MBSE
- Requirement `satisfy`/`verify`/`derive` relationship semantics
- Automated model consistency and completeness checking
- MBSE-to-PLM handoff for architecture-driven CAD structuring
- Parametric constraint modeling for early-stage trade studies