## Operational Design Domain (ODD) Definition and Testing


### Definition and Purpose

Operational Design Domain (ODD) definition and testing is the practice of explicitly specifying the complete set of operating conditions — environmental, geographic, infrastructural, temporal, and behavioral — under which an autonomous or automated system is designed to function correctly and safely, and then systematically verifying and validating that the system's actual behavior remains within its safety and performance requirements across that specified domain (while also confirming the system correctly recognizes and safely responds when it approaches or exits that domain). The ODD is the foundational scoping artifact for autonomous system V&V: without a precisely bounded ODD, neither "the system works" nor "the system has been adequately tested" can be meaningfully evaluated, since every verification claim is implicitly conditioned on the operating envelope it was tested against.

Within the broader autonomous systems V&V framework, ODD definition directly informs and constrains Levels of Autonomy and Rigor Allocation (a narrower or broader ODD materially changes the required verification scope at a given autonomy level), Edge Case and Long-Tail Scenario Identification (edge cases are most usefully defined relative to ODD boundaries), and Field Trial Planning and Execution (trial exposure targets are structured around ODD category coverage).

### Position in the V&V Framework

$$\text{ODD Definition} \rightarrow \text{ODD-Scoped Scenario Library} \rightarrow \text{MIL/SIL/PIL/HIL/VIL/RIL Verification} \rightarrow \text{ODD Coverage Validation (Field Trial / Fleet)}$$

```mermaid
flowchart TD
    ODD["Operational Design Domain<br/>Definition"] --> DECOMP["ODD Taxonomy Decomposition<br/>(environment, road/terrain,<br/>infrastructure, temporal, connectivity)"]
    DECOMP --> SCENLIB["Parameterized Scenario Library<br/>Construction"]
    SCENLIB --> VVSTAGES["MIL/SIL/PIL/HIL/VIL-RIL<br/>Verification per ODD Element"]
    VVSTAGES --> COVERAGE["ODD Coverage Tracking<br/>(Field Trial / Fleet Exposure)"]
    COVERAGE --> GAP["Gap Identification &<br/>ODD Boundary Refinement"]
    GAP -.->|"feeds back"| ODD
    ODD --> BOUNDARY["ODD Exit Detection &<br/>Safe Response Verification"]
```

### ODD Taxonomy and Decomposition

A complete ODD specification is typically structured as a taxonomy of independently definable attribute categories, since the combinatorial space of a fully unstructured description would be intractable to specify or verify against:

| ODD Category | Representative Attributes |
| --- | --- |
| Physical/geographic environment | Terrain type, road/path geometry, slope/incline limits, indoor vs. outdoor |
| Environmental conditions | Weather (precipitation, fog, wind), lighting (daylight, dusk, darkness, glare), temperature range |
| Infrastructure | Road markings/signage (automotive), fixed obstacles, workspace layout (robotics), network/connectivity availability |
| Dynamic agents/objects | Presence and density of other vehicles, pedestrians, co-robots, or obstacles; expected behavior patterns |
| Temporal factors | Time of day, seasonal variation, operating schedule constraints |
| Operational constraints | Speed limits, payload limits, task-specific constraints (e.g., maximum reach, permitted maneuvers) |
| Connectivity/communication | Required availability of GPS, wireless network, or other external infrastructure dependencies |

[Inference] Structuring the ODD as an explicit taxonomy of independently varying categories is generally preferred over a single free-text description because it enables systematic combinatorial and coverage-based scenario generation (directly supporting the combinatorial and parameter-space exploration techniques discussed under Edge Case and Long-Tail Scenario Identification), which a purely narrative ODD description does not readily support.

### ODD Boundary Specification

Each ODD attribute requires a precisely defined boundary rather than a qualitative description, since a testable verification claim requires an unambiguous threshold:

$$\text{ODD}_{attribute} = \{x : x_{min} \leq x \leq x_{max}\}$$

For example, rather than specifying "operates in light rain," a rigorous ODD definition specifies a quantitative precipitation rate threshold (e.g., a defined mm/hour limit) beyond which the system is considered outside its ODD for that attribute — this precision is what allows a specific field trial or fleet data point to be objectively classified as within or outside the specified ODD, and allows an ODD exit detection function to be objectively verified against a concrete threshold rather than a subjective judgment.

### ODD Testing Strategy Across V&V Stages

#### MIL/SIL: Numerical ODD Parameter Coverage

At the model and software verification stages, ODD attributes are represented as parameterized inputs to the plant/environment model, allowing systematic sweeps or combinatorial sampling across the full specified range of each attribute (e.g., varying simulated friction coefficient across the full range corresponding to the specified weather ODD) without the cost or safety constraints of physical testing.

#### HIL: Sensor and Fault Emulation Across ODD Conditions

Hardware-in-the-Loop testing extends ODD coverage to the electrical and timing domain, using sensor and actuator emulation (per Sensor and Actuator Emulation) to reproduce the sensor signal characteristics corresponding to specified ODD conditions — for example, emulating the degraded sensor signal-to-noise characteristics expected under a specified low-light ODD boundary condition.

#### VIL/RIL and Field Trial: Genuine Physical ODD Exposure

Vehicle/Robot-in-the-Loop testing and field trials provide genuine physical exposure to ODD conditions that cannot be fully replicated in simulation or HIL (true weather, true lighting, true terrain interaction), with field trial exposure explicitly planned and tracked against ODD category targets (as detailed under Field Trial Planning and Execution) to ensure accumulated real-world testing genuinely spans the specified domain rather than concentrating in convenient conditions.

#### Fleet Operations: Ongoing ODD Coverage Verification

Data-Driven Validation from Fleet Operations provides continuous confirmation of actual accumulated ODD exposure at scale, revealing whether genuine operational usage patterns match, exceed, or fall short of the ODD coverage achieved during pre-deployment testing, and surfacing cases where real-world usage approaches or exceeds specified ODD boundaries more frequently than anticipated.

### ODD Boundary Detection and Safe Exit Behavior

A distinct and critical verification requirement is confirming that the system correctly detects when actual conditions approach or exceed its specified ODD, and responds safely rather than continuing to operate under an implicit but false assumption that conditions remain within the validated domain:

```mermaid
flowchart LR
    MONITOR["Continuous ODD<br/>Condition Monitoring"] --> CHECK{"Within<br/>Specified ODD?"}
    CHECK -->|"Yes"| NOMINAL["Continue Nominal<br/>Operation"]
    CHECK -->|"Approaching Boundary"| DEGRADE["Degraded/Cautious<br/>Operation Mode"]
    CHECK -->|"Exceeded"| MRC["Transition to Minimal<br/>Risk Condition / Safe State"]
    DEGRADE --> MONITOR
    MRC --> HANDBACK["Human Handback<br/>(if applicable) or<br/>Safe Stop"]
```

- **ODD monitoring function:** The system must continuously assess current operating conditions against its specified ODD boundaries using its own sensing (and, where available, external data such as weather feeds), a function itself requiring verification for correctness and timely detection.
- **Minimal Risk Condition (MRC):** Upon detecting an actual or imminent ODD exception, the system must transition to a defined minimal risk condition — a safe state appropriate to the specific circumstance (e.g., pulling over and stopping, reducing to a crawl speed, or issuing a handback request per the conditional automation discussion under Levels of Autonomy and Rigor Allocation) — rather than continuing normal operation under invalid assumptions.
- **Verification of boundary detection accuracy:** Both false negatives (failing to detect an actual ODD exception, continuing unsafe operation) and false positives (unnecessarily transitioning to MRC within genuinely valid ODD conditions, degrading availability/usefulness) must be characterized and verified against acceptance criteria, since both failure directions carry distinct costs.

### ODD Coverage Metrics and Gap Analysis

$$\text{Coverage}_{i} = \frac{\text{Verified/Tested Exposure within ODD attribute } i \text{ range}}{\text{Total Specified Range of ODD attribute } i}$$

Tracking coverage per ODD attribute (rather than only aggregate test volume) reveals which specific dimensions of the specified domain remain under-verified — a system might accumulate extensive total test mileage/runtime while still having negligible coverage of a specific attribute range (e.g., heavy precipitation, or a rarely encountered terrain type), a gap that aggregate metrics alone would mask.

### Example: ODD Specification Excerpt (Conceptual, Mobile Robot)

| ODD Attribute | Specified Range |
| --- | --- |
| Operating environment | Indoor, single specified warehouse floor plan |
| Floor surface | Sealed concrete, dry; excludes wet or debris-covered surfaces |
| Ambient lighting | 200–1000 lux; excludes near-darkness or direct high-glare conditions |
| Human presence density | Up to defined maximum personnel count per zone |
| Network connectivity | Continuous Wi-Fi coverage required; ODD excludes network dead zones |
| Payload | 0–25 kg; excludes overload conditions |

### Example: ODD Coverage Tracking Table (Conceptual)

| ODD Attribute | Specified Range | Field/Fleet Coverage Achieved | Gap Status |
| --- | --- | --- | --- |
| Ambient lighting | 200–1000 lux | 350–1000 lux tested | Gap: low end (200–350 lux) under-tested |
| Human presence density | 0–15 personnel/zone | 0–15 tested | Adequate |
| Floor surface | Dry sealed concrete only | Dry sealed concrete only | Adequate (matches restricted ODD) |

### Advantages

- Provides an unambiguous, testable scoping boundary for every verification claim, preventing the common pitfall of an autonomous system being described as "verified" without specifying the operating envelope that verification actually covers.
- The structured taxonomy approach enables systematic combinatorial and coverage-based test planning, directly supporting the edge-case identification and field trial exposure planning techniques used elsewhere in this curriculum.
- Explicit ODD boundary detection and Minimal Risk Condition requirements directly address a key safety failure mode — a system continuing to operate under an implicit but now-false assumption that conditions remain within its validated domain.
- Per-attribute coverage metrics reveal genuine testing gaps that aggregate exposure metrics alone would mask, supporting more targeted and efficient allocation of remaining verification effort.

### Limitations

- Precisely quantifying every ODD attribute boundary can be genuinely difficult for qualitative or context-dependent conditions (e.g., precisely defining "acceptable" pedestrian behavior density or unpredictability), sometimes requiring pragmatic approximation rather than a fully rigorous quantitative threshold.
- The combinatorial space of a fully decomposed ODD taxonomy can become very large as the number of attributes and their range granularity increases, requiring the same risk-based prioritization and sampling techniques discussed under Edge Case and Long-Tail Scenario Identification rather than exhaustive coverage.
- A narrowly specified ODD, while easier to verify comprehensively, may limit the system's practical usefulness, creating a genuine engineering trade-off between achievable verification rigor and operational scope. [Inference] This tension is a recognized general characteristic of ODD-based verification approaches rather than a flaw specific to any single system, since broadening the ODD to increase usefulness directly increases the verification burden required to maintain equivalent confidence.
- ODD boundary detection functions themselves are safety-critical software/sensing components requiring their own dedicated verification (including fault injection per Fault Injection in HIL Environments); an unverified or poorly performing ODD monitoring function undermines the entire ODD-based safety argument regardless of how well the nominal-ODD behavior itself has been verified.

### Related Standards and Practices

- **ISO 21448 (SOTIF):** Directly builds on ODD definition as a core concept in managing risk from scenarios within versus outside specified performance limitations.
- **ISO 34502:** Provides scenario categorization frameworks closely aligned with ODD taxonomy decomposition for automated driving applications.
- **Levels of Autonomy and Rigor Allocation:** Directly interacts with ODD breadth as one of the key factors modulating required verification rigor at a given autonomy level.
- **Edge Case and Long-Tail Scenario Identification, Field Trial Planning and Execution, and Data-Driven Validation from Fleet Operations:** Provide the specific verification techniques whose scenario/exposure planning is structured around ODD taxonomy and coverage tracking.

**Next Steps**

- Levels of Autonomy and Rigor Allocation
- Safety-of-the-Intended-Functionality (SOTIF, ISO 21448) Validation
- Edge Case and Long-Tail Scenario Identification
- Field Trial Planning and Execution
- Data-Driven Validation from Fleet Operations
- Minimal Risk Condition and Safe-State Transition Verification
- Scenario-Based Testing and Logical Scenario Libraries