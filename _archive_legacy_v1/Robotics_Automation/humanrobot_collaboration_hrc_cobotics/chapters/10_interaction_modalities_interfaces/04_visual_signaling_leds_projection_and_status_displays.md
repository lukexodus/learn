## Visual Signaling: LEDs, Projection, and Status Displays


### Definition and Scope

Visual signaling encompasses the non-verbal, sight-based communication channels through which a cobot conveys state, intent, and alerts to human operators — spanning discrete indicator lights (LEDs), spatially registered projected cues, and structured status displays (screens/HMIs). Within the interaction-modality space established under Speech and Natural Language Interfaces, Gesture-Based Control Interfaces, and Haptic Feedback and Force Reflection, visual signaling is distinguished as a predominantly **robot-to-human** channel (unlike gesture and speech, which support bidirectional interaction) and as the primary delivery mechanism for the transparency mechanisms introduced under Situational Awareness and Transparency. It is also the visual-modality counterpart to the monitoring-interface patterns first introduced under User Experience Design for Cobot Interfaces, treated here at the level of the signaling channel itself rather than the overall interface architecture.

### Key Points

- **Visual signaling is the lowest-cognitive-cost channel for peripheral, low-attention monitoring**, when properly designed for peripheral-vision compatibility — a well-placed ambient LED can convey SAT Level 1 status without requiring a deliberate attention shift, unlike a screen that demands foveal fixation.
- **Different visual sub-channels suit different SAT levels**: LEDs are best suited to Level 1 (what/status), structured displays to Level 2/3 (why/reasoning, projected outcome), and projection uniquely supports spatial Level 3 content (where the robot intends to move) by registering information directly onto the physical workspace.
- **Line-of-sight and ambient lighting are hard physical constraints** unique to visual signaling, unlike auditory or haptic channels, which are largely orientation-independent.
- **Color-coding conventions carry safety implications**: reuse of established industrial color meanings (red = stop/fault, yellow = caution, green = safe/running) reduces training burden and supports faster Level 1 recognition, while idiosyncratic color schemes increase misinterpretation risk.
- **Projection is unique in collapsing physical and informational space**: unlike a screen, a projected cue (safety zone boundary, intended path) exists at the actual physical location it refers to, eliminating the mapping step an operator must otherwise perform between an abstract display and the real workspace.

### Visual Signaling Modalities

| Modality | Placement | Best-Suited SAT Level | Typical Use |
| --- | --- | --- | --- |
| Ambient LED / light ring | On robot body, peripheral to task area | Level 1 | Idle/running/fault status |
| Stack light (tower light) | Elevated, cell-wide visibility | Level 1 | Cell-level state, shared across multiple stations |
| Screen/HMI dashboard | Fixed mount, requires foveal attention | Level 2–3 | Task queue, fault diagnostics, confidence display |
| Floor/table projection | Registered onto physical workspace | Level 1–3 | Safety zone boundaries, intended motion path |
| Projected arrow/indicator on end-effector target | Registered onto target object/location | Level 3 | Next pick/place location preview |

### Architecture: Visual Signal Routing by SAT Level

```mermaid
flowchart TD
    A[Robot Internal State] --> B{Target SAT Level}
    B -->|Level 1: What| C[Ambient LED / Stack Light]
    B -->|Level 2: Why| D[HMI Dashboard Text/Icon]
    B -->|Level 3: Expected Outcome| E[Projected Path or Target Overlay]
    C --> F[Peripheral Perception]
    D --> G[Foveal Comprehension]
    E --> H[Spatial Projection Understanding]
    F --> I[Situational Awareness]
    G --> I
    H --> I
    I --> J[Calibrated Operator Response]
```

### Color and Pattern Encoding Conventions

- **Static color coding**: fixed color-to-state mapping (e.g., green = running nominally, yellow = paused/caution, red = fault/stopped, blue = idle/ready), generally aligned with pre-existing industrial stack-light conventions to minimize retraining.
- **Pulsing/animation as a distinct signal dimension**: solid versus pulsing versus flashing at different rates can encode urgency or an impending (versus current) state change independent of color, supporting the anticipatory-signaling principle from Cognitive Ergonomics in Shared Workspaces (e.g., pulsing yellow before a motion start, distinct from solid yellow during motion).
- **Brightness/intensity scaling**: used cautiously, since intensity is more strongly affected by ambient lighting conditions than hue, making it a less reliable encoding dimension in variable-lighting industrial settings.

`[Unverified]` There is no single universally standardized color/pattern vocabulary specific to collaborative robot status signaling analogous to, e.g., traffic-light conventions; individual robot vendors and integrators often follow general industrial stack-light color conventions (as in standards such as IEC 60204-1 for machine indicator lights) but specific pattern/animation semantics vary by manufacturer and should be verified against the applicable vendor documentation for a given deployment.

### Projection-Based Signaling

- **Safety zone boundary projection**: dynamically projecting the current speed-and-separation-monitoring boundary onto the floor, allowing an operator to visually confirm zone status without consulting a separate display — directly supporting the "answerable via peripheral vision" workspace-zoning principle from Cognitive Ergonomics in Shared Workspaces.
- **Intended trajectory/target preview**: projecting an arrow or highlight onto the next pick or place location before the robot moves there, giving SAT Level 3 (projection) information registered directly in physical space rather than requiring translation from an abstract screen representation.
- **Dynamic zone adjustment visualization**: as robot speed changes (per speed-and-separation-monitoring safety schemes), the projected boundary can resize in real time, giving continuous visual confirmation of the current safety envelope.

`[Inference]` Projection-based safety zone visualization is a design pattern increasingly discussed in collaborative robotics safety and HRI literature as a complement to physical safety-rated sensing systems; it is generally understood as an informational/awareness aid rather than a certified safety-rated protective measure in itself, since projected light cannot physically prevent contact the way a safety-rated laser scanner or physical barrier does.

### Practical Example: Multi-Channel Visual Signal Coordination (Pseudocode)

```python
def generate_visual_signal_set(robot_state: dict) -> dict:
    """
    Coordinates LED, stack light, and projection outputs for a given
    robot state, avoiding redundant or conflicting signals across channels
    per the consistent-mapping principle from Cognitive Ergonomics.

    robot_state expects: 'status' ('idle'|'running'|'paused'|'fault'),
                          'next_action' (str or None),
                          'safety_zone_active' (bool)
    """
    color_map = {"idle": "blue", "running": "green", "paused": "yellow", "fault": "red"}
    pattern_map = {"idle": "solid", "running": "solid", "paused": "pulsing", "fault": "flashing"}

    signals = {
        "led_color": color_map[robot_state['status']],
        "led_pattern": pattern_map[robot_state['status']],
        "stack_light": color_map[robot_state['status']],  # consistent with LED, cell-wide visibility
        "projection_active": False,
        "projection_content": None
    }

    if robot_state.get('next_action') and robot_state['status'] == 'running':
        signals["projection_active"] = True
        signals["projection_content"] = f"target_highlight:{robot_state['next_action']}"

    if robot_state.get('safety_zone_active'):
        signals["projection_active"] = True
        signals["projection_content"] = "safety_zone_boundary"  # takes precedence over target highlight

    return signals
```

`[Inference]` The specific channel-coordination logic and precedence rule (safety zone projection overriding target-highlight projection) shown is an illustrative pattern demonstrating multi-channel consistency, not a fixed specification; actual precedence rules are determined through the usability and safety evaluation processes referenced under User Experience Design for Cobot Interfaces.

### Design Principles

- **Reserve foveal-attention displays (screens) for lower-urgency, higher-detail content**: routine, high-frequency status belongs on ambient/peripheral channels; screens are appropriate for on-demand Level 2/3 detail review, not primary real-time monitoring.
- **Maintain cross-channel consistency**: LED, stack light, and any projected color/pattern conventions should align with each other and with the interface conventions established under User Experience Design for Cobot Interfaces, avoiding the fragmented-vocabulary pitfall raised under Situational Awareness and Transparency.
- **Validate under actual ambient lighting conditions**: color and projection legibility must be tested in the target facility's real lighting (including variable daylight or high-glare conditions), not only under controlled lab lighting.
- **Limit animated/flashing signal proliferation**: reserve flashing patterns for genuinely urgent states (fault) to preserve their salience; overuse for routine transitions produces habituation, analogous to the alarm-fatigue pattern discussed under Cognitive Ergonomics in Shared Workspaces.

### Common Pitfalls

- Using idiosyncratic color mappings that diverge from established industrial stack-light conventions, increasing misinterpretation risk and training burden.
- Relying solely on screen-based status display for time-critical information, missing the peripheral-vision monitoring benefit that ambient LED/projection channels provide.
- Deploying projection-based signaling without validating legibility under the facility's actual (often high-glare or variable) ambient lighting, where projected content can become difficult to perceive.
- Treating projected safety-zone visualization as a certified safety-rated protective measure rather than an informational awareness aid layered on top of actual safety-rated sensing and control systems.
- Allowing LED, stack light, and screen indicators to fall out of sync or use conflicting color semantics for the same underlying state, undermining the cross-channel consistency operators rely on.

**Related Topics**

- Situational Awareness and Transparency
- User Experience Design for Cobot Interfaces
- Cognitive Ergonomics in Shared Workspaces
- Speed and Separation Monitoring Safety Schemes
- Multimodal Fusion for Robot Command Interpretation
- ISO/TS 15066 Biomechanical Limits and Force/Pressure Thresholds