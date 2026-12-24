## Digital Human Modeling and Ergonomic Simulation


### Definition and Conceptual Foundation

Digital human modeling (DHM) is the use of computer-based anthropometric and biomechanical avatars to simulate human interaction with a physical or virtual workspace, tool, or automated system prior to physical prototyping. Ergonomic simulation refers to the broader analytical workflow built around DHM tools: using these avatars to evaluate reach, posture, visibility, force, motion, and injury risk in a proposed design, allowing ergonomic issues to be identified and corrected during the design phase rather than after physical build or deployment.

DHM sits within Industrial & Organizational Ergonomics as the primary computational bridge between anthropometric/biomechanical data (measured from human populations) and the physical design of workstations, tools, vehicles, and human-automation interfaces — including the physical embodiment of the automated systems and control interfaces addressed elsewhere in this chapter.

### Core Components of a DHM System

#### 1. Anthropometric Database

A statistical representation of body dimensions (stature, segment lengths, breadths, circumferences) across a target population, typically derived from large-scale surveys such as ANSUR II (U.S. military), CAESAR (civilian, multi-national), or national anthropometric surveys. DHM tools generate manikins at specified percentiles (commonly 5th, 50th, and 95th percentile) or via full population-distribution sampling rather than single fixed dimensions, since single-percentile design (e.g., designing only for the 50th-percentile male) systematically excludes substantial portions of the intended user population.

#### 2. Biomechanical/Kinematic Model

A linked-segment skeletal model with defined joint degrees of freedom and range-of-motion constraints, used to compute posture, reach envelopes, and joint torques for a given task. More advanced models incorporate musculoskeletal simulation (individual muscle force estimation) rather than simple joint-torque estimation.

#### 3. Motion/Posture Prediction Algorithms

Inverse kinematics solvers and posture-prediction algorithms (e.g., optimization-based approaches that predict "natural" posture given a reach target and comfort/effort cost function) generate plausible human motion without requiring motion-capture input for every simulated task variant.

#### 4. Ergonomic Assessment Modules

Automated scoring against established ergonomic risk-assessment methods, applied directly to the simulated posture/motion data:

- **RULA** (Rapid Upper Limb Assessment) — upper body postural risk
- **REBA** (Rapid Entire Body Assessment) — whole body postural risk
- **NIOSH Lifting Equation** — manual material handling risk
- **Low Back Analysis / compression force estimation** — spinal loading during lifting/carrying tasks
- **OWAS** (Ovako Working Posture Analysis System) — whole-body posture sampling over a task cycle

**Key Points**

- DHM's core value proposition is shifting ergonomic evaluation earlier in the design lifecycle (a form of "front-loading"), reducing the cost of design changes relative to discovering the same issue via physical mockup or post-deployment injury/complaint data.
- Percentile-based manikin design has a well-documented limitation: no individual actually possesses the 50th percentile value across all body dimensions simultaneously, so multi-manikin or full-distribution ("boundary manikin" or Monte Carlo population) approaches are preferred for critical clearance and reach analyses over single-manikin checks.
- Posture-prediction accuracy remains an active research area; predicted postures for complex, dynamic, or highly constrained tasks are less validated against real human behavior than for simple, static reach tasks. [Inference: the degree of prediction error varies substantially by task type and is not characterized by a single general accuracy figure.]

### DHM Workflow

```mermaid
flowchart TD
    A[Define task and target user population] --> B[Select anthropometric percentiles or population sample]
    B --> C[Generate digital manikin]
    C --> D[Import workspace/CAD geometry]
    D --> E[Simulate task posture and motion]
    E --> F[Apply ergonomic assessment method]
    F --> G{Risk score acceptable}
    G -->|No| H[Modify workspace or task design]
    H --> D
    G -->|Yes| I[Validate with physical mockup or user trial]
    I --> J[Finalize design]
```

### Application to Automation and Human-Centered Design

Within adaptive automation and human-centered design, DHM extends beyond static workstation layout into simulation of operator interaction with automated and semi-automated systems:

- **Control interface placement**: Validating that displays, controls, and alerting elements are within reach and visual field envelopes across the target operator population, including under postural constraints imposed by seating, restraints, or protective equipment.
- **Automation handoff ergonomics**: Simulating physical transition tasks in dynamic function allocation scenarios (e.g., an operator resuming manual control of a physical interface after an on-the-loop supervisory period), evaluating whether the required posture/reach transition is achievable within available response-time windows.
- **Collaborative robotics (cobot) workspace design**: Simulating shared human-robot workspaces to verify that robot motion envelopes, safety zones, and human reach/posture do not create collision or strain risk under normal and fault conditions.
- **Human reliability and error-risk screening**: Some DHM platforms integrate visibility and workload proxies to flag postures or reach configurations likely to increase task error rates, complementing (but not replacing) direct cognitive workload assessment methods used in trigger design for dynamic function allocation.

### Example

In redesigning an automated warehouse pick station, a DHM simulation generates manikins spanning the 5th-percentile female to 95th-percentile male anthropometric range for the target workforce. The simulation evaluates reach to bin locations and conveyor height across this range, applying a REBA assessment to identify postures scoring in the "investigate further/change soon" risk band. Bin height and conveyor angle are iteratively adjusted in the simulation until REBA scores fall within an acceptable range for the full simulated population, before any physical station is built — reducing the likelihood of costly rework or injury-driven redesign after deployment.

### Common DHM Software Platforms

| Platform | Typical Domain |
| --- | --- |
| Jack (Siemens) | Automotive, aerospace, general industrial ergonomics |
| CATIA Human Builder (Dassault Systèmes) | Integrated CAD-based ergonomic analysis |
| RAMSIS | Automotive interior/seating ergonomics |
| 3DSSPP (University of Michigan) | Static strength/biomechanical lifting analysis |
| SAMMIE | Workspace and visibility analysis |

[Unverified: specific version capabilities and feature sets change frequently across vendor release cycles; the functional categories above are stable, but exact current features should be confirmed against current vendor documentation.]

### Design Considerations

- **Population representativeness**: The anthropometric database underlying a DHM analysis must match the actual target user population (region, occupation, gender distribution, equipment/clothing effects); applying a mismatched database can produce systematically incorrect clearance and reach conclusions.
- **Dynamic vs. static analysis**: Static posture snapshots do not capture cumulative fatigue, repetitive strain, or the biomechanics of dynamic/high-speed motion; task-cycle and time-based simulation is required where these are significant risk factors.
- **Validation against physical trials**: DHM outputs are predictions, not measurements; high-risk or high-consequence designs typically still require physical mockup or instrumented user trials to validate simulated findings before finalization.
- **Integration with CAD/PLM workflows**: Value is maximized when DHM is integrated directly into the CAD/product lifecycle management pipeline, enabling ergonomic evaluation to run iteratively alongside geometric design changes rather than as a separate late-stage review.

**Related Topics**

- Anthropometry and percentile-based design
- RULA, REBA, and NIOSH Lifting Equation methodologies
- Human-centered design methodology for automated systems
- Collaborative robotics and human-robot shared workspaces
- Biomechanics of manual material handling
- Workstation design for seated and standing tasks