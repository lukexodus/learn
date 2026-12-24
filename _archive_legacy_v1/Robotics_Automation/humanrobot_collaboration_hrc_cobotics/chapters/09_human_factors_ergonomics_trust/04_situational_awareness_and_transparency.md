## Situational Awareness and Transparency


### Definition and Scope

Situational awareness (SA) in Human-Robot Collaboration (HRC) is the human operator's real-time understanding of the robot's current state, intentions, and near-future actions within the shared task context. Transparency is the design property of the robot system that makes this understanding possible — the deliberate exposure of internal robot state (goals, plans, confidence, constraints) through interfaces and behaviors legible to the human. SA is the cognitive *outcome*; transparency is the system *property* that produces it. This item builds directly on the situational-awareness groundwork introduced under Cognitive Ergonomics, focusing specifically on how transparency mechanisms are designed and evaluated to support each SA level.

### Endsley's Three-Level SA Model (Refresher)

Situational awareness is conventionally decomposed into three levels: Level 1 is perceiving relevant elements in the environment (e.g., noticing the robot has started moving), Level 2 is comprehending what those elements mean in context (e.g., recognizing the motion as a reach-to-handover rather than a fault), and Level 3 is projecting future state (e.g., anticipating where and when the gripper will release the part). Transparency mechanisms are typically designed to target one or more of these levels explicitly rather than treated as a single undifferentiated goal.

### Key Points

- **Transparency is a design lever, not a binary switch** — systems can be transparent about goals, plans, actions, or uncertainty independently, and each supports different SA levels.
- **Over-transparency causes information overload**, degrading SA rather than improving it by exceeding the operator's attentional capacity (directly linked to the cognitive load sources in Cognitive Ergonomics).
- **SA is perishable**: it decays over time without refreshing cues, especially during long autonomous robot phases with no human-facing signal.
- **Transparency supports trust calibration**: exposing actual robot confidence/uncertainty is a primary mechanism by which operators form *calibrated* rather than blanket trust (see Trust Calibration).
- **SA must be measured, not assumed** — designers cannot infer that a transparency mechanism worked without direct measurement (freeze-probe or self-report methods).

### The SAT (Situation Awareness-based Transparency) Model

`[Unverified]` The SAT model (commonly attributed to Chen, Barnes, and colleagues in human-robot interaction research on transparency for autonomous systems) is one of the most frequently cited transparency frameworks in HRC literature; exact level definitions vary slightly across publications.

| SAT Level | Content Communicated | Supports SA Level |
| --- | --- | --- |
| Level 1 | What the robot is doing / its current goal and status | Perception (L1) |
| Level 2 | Why the robot is doing it / its reasoning process and environmental constraints | Comprehension (L2) |
| Level 3 | What the robot expects to happen / projected outcomes, confidence, and uncertainty | Projection (L3) |

### Transparency Mechanisms by Modality

| Modality | Example | Primary SAT Level |
| --- | --- | --- |
| Visual (screen/HMI) | Task queue display, planned trajectory overlay | 1–3 |
| Light-based (LED/projection) | Color-coded state indicator, projected motion-intent arrow | 1 |
| Auditory | State-change tone, verbal status announcement | 1–2 |
| Physical/kinesthetic | Deliberately legible ("exaggerated") motion paths | 1–3 |
| Textual/symbolic | Icon or short phrase explaining a pause ("force limit reached") | 2 |
| Numeric/graphical confidence | Displayed success-probability or uncertainty bar | 3 |

### Architecture: Transparency Pipeline

```mermaid
flowchart TD
    A[Robot Internal State: Goal, Plan, Confidence] --> B[Transparency Encoder]
    B --> C{Target SAT Level}
    C -->|Level 1: What| D[Status Display / State Light]
    C -->|Level 2: Why| E[Explanation Interface / Constraint Readout]
    C -->|Level 3: Expected Outcome| F[Confidence Display / Projected Path Overlay]
    D --> G[Operator Perception]
    E --> H[Operator Comprehension]
    F --> I[Operator Projection]
    G --> J[Situational Awareness]
    H --> J
    I --> J
    J --> K[Calibrated Reliance / Action]
```

### Measurement Methods

#### Freeze-Probe Techniques

- **SAGAT (Situation Awareness Global Assessment Technique)**: the simulation/task is frozen at random intervals, displays are blanked, and the operator is queried on current robot state, causes, and predicted next state — directly mapped to SA Levels 1, 2, and 3 respectively.

#### Real-Time / Concurrent Techniques

- **SPAM (Situation Present Assessment Method)**: SA queried during task continuation (not frozen), measuring both accuracy and response latency.
- **Eye-tracking based SA proxies**: fixation on task-relevant robot state indicators as an implicit, non-interrupting SA measure.

#### Self-Report

- **SART (Situation Awareness Rating Technique)**: post-task subjective rating along dimensions such as demand, supply, and understanding — lower cost than SAGAT but more susceptible to retrospective bias.

`[Unverified]` SAGAT is generally regarded in the literature as more objective than self-report scales, but its intrusiveness (task freezes) limits its use to simulation/lab settings rather than live production HRC lines.

### Practical Example: SAT-Level Message Generation (Pseudocode)

```python
def generate_transparency_message(robot_state: dict, sat_level: int) -> str:
    """
    Generates a human-facing transparency message targeted at a specific
    SAT level, given the robot's internal state.

    robot_state expects keys: 'current_action', 'goal', 'constraint_triggered',
    'confidence', 'predicted_next_action'
    """
    if sat_level == 1:
        return f"Status: {robot_state['current_action']}"

    elif sat_level == 2:
        if robot_state.get('constraint_triggered'):
            return f"Paused: {robot_state['constraint_triggered']} limit reached"
        return f"Goal: {robot_state['goal']}"

    elif sat_level == 3:
        confidence_pct = round(robot_state.get('confidence', 0.0) * 100)
        return (f"Next: {robot_state['predicted_next_action']} "
                f"(confidence: {confidence_pct}%)")

    raise ValueError("sat_level must be 1, 2, or 3")


def select_sat_level_for_context(task_criticality: str, operator_attention_available: bool) -> int:
    """
    Chooses which SAT level(s) to surface based on task risk and available
    attentional capacity, to avoid over-transparency information overload.
    """
    if task_criticality == 'high':
        return 3  # full projection detail warranted regardless of attention load
    if not operator_attention_available:
        return 1  # minimal, low-cost status only
    return 2  # default: goal/reasoning-level detail
```

`[Inference]` The level-selection heuristic shown is an illustrative design pattern for balancing transparency against overload, not a value derived from a specific published algorithm; production systems tune this against measured SA and workload outcomes.

### Design Principles for Transparency Without Overload

- **Match transparency depth to task criticality**: reserve Level 3 (projection/confidence) detail for high-stakes moments; default to Level 1 status for routine, low-risk operation.
- **Use anticipatory timing**: emit transparency signals before a state transition completes, giving lead time for Level 3 projection rather than only confirming after the fact (directly reusing the anticipatory-signaling principle from Cognitive Ergonomics).
- **Avoid redundant channel overload**: don't stack visual, auditory, and textual transparency cues for the same low-criticality event, since redundancy consumes attention without adding information.
- **Make uncertainty visible, not just success/failure**: binary status hides the calibration information (see Trust Calibration) that lets an operator decide how much to verify.
- **Keep the signal vocabulary small and consistent**: a limited, well-learned set of transparency cues supports faster Level 1 perception than a rich but rarely-repeated set.

### Common Pitfalls

- Equating "more information displayed" with "more transparency achieved" — excess Level 2/3 detail during routine operation increases cognitive load and can *reduce* net SA.
- Providing Level 1 status only ("moving") without Level 2 reasoning, leaving operators unable to distinguish nominal behavior from an impending problem.
- Measuring transparency success purely via user satisfaction surveys rather than objective SA instruments (SAGAT/SPAM), which conflates perceived clarity with actual comprehension accuracy.
- Designing static transparency displays that don't decay-refresh during long autonomous phases, allowing SA to erode silently until an exception occurs.

**Related Topics**

- Legible and Predictable Motion Planning for Cobots
- Trust Calibration in Human-Robot Teams
- SAGAT and SPAM Protocol Design for HRC User Studies
- Explainable Robot Behavior and Uncertainty Visualization
- Multimodal Robot-to-Human Signaling Design
- Attention Allocation and Vigilance Decrement in Monitoring Tasks