## Display and Control Design Principles


### Overview

Display and control design principles are the empirically derived rules governing how information should be presented to human operators (displays) and how operators should input commands to a system (controls), such that perception, cognition, and action proceed with minimal error and workload. These principles sit at the direct interface between the human and the machine and translate the broader findings of human factors engineering and cognitive ergonomics into concrete, applicable design rules for panels, screens, dashboards, and physical controls.

### Foundational Distinction: Displays vs. Controls

- **Displays** are the channel through which the system communicates state, status, and information to the human (visual, auditory, tactile).
- **Controls** are the channel through which the human communicates intent and commands to the system (levers, knobs, buttons, touchscreens, voice).
- A **control-display (C-D) system** refers to the coupled pair, since most operator interactions involve a closed loop: observe display, decide, act on control, observe resulting display change.

### General Display Design Principles

#### 1. Principle of Pictorial Realism

A display should represent the variable it depicts in a way that is perceptually consistent with the represented dimension — for example, an altitude display should have "up" on the display correspond to increasing physical altitude, and a display of multiple related variables (e.g., an aircraft attitude indicator) should visually resemble the real-world configuration it represents.

#### 2. Principle of the Moving Part

Displays depicting motion or change should move the element that corresponds to the human's mental model of what is moving in the real world. A classic case is the altimeter debate: some designs move a needle against a fixed frame to represent changing altitude, while the pilot's real-world experience is of the aircraft (not the ground reference) changing position — mismatches here have historically contributed to instrument misreading errors.

#### 3. Ecological Interface Design (Rasmussen & Vicente)

Displays for complex process-control systems should be structured to reflect the **abstraction hierarchy** of the underlying system (from physical function up to purpose/constraints), enabling operators to perceive higher-order functional relationships (e.g., mass/energy balance) directly rather than having to mentally infer them from raw low-level sensor readouts. This supports skill- and rule-based behavior for routine conditions while still surfacing the functional structure needed for knowledge-based problem-solving during novel or abnormal situations (see Rasmussen's Skill-Rule-Knowledge framework).

#### 4. Proximity Compatibility Principle (Wickens & Carswell)

Information sources that must be mentally integrated to perform a task should be displayed in close perceptual proximity (spatially co-located, similarly colored, or otherwise visually linked); conversely, information sources that are used independently should be kept perceptually separate to avoid unnecessary cognitive integration cost or visual clutter.

#### 5. Discriminability and Redundancy Gain

Critical distinctions between display elements should be coded redundantly across multiple perceptual dimensions (e.g., color AND shape AND position) rather than relying on a single weak cue, since redundant coding improves detection speed and accuracy and remains robust if one channel is degraded (e.g., color-blindness, poor lighting, small display size).

**Key Points**

- Color coding should follow population stereotypes and conventions (red = danger/stop, green = safe/go) and must never be the sole differentiator for safety-critical distinctions, given color-vision deficiency in a meaningful fraction of any population.
- Absolute judgment limits (Miller's "seven plus or minus two") constrain how many discriminable levels a single coding dimension (e.g., color alone) can reliably support; beyond roughly 5-9 levels, additional redundant coding or restructuring is needed.

#### 6. Minimizing Information Access Cost

In multi-page or multi-window digital interfaces, the cognitive and time cost of navigating to retrieve needed information (the "information access cost") should be minimized, since operators tend to under-sample information that is effortful to reach — even when that information is safety-relevant — a documented cause of missed cues in complex automated cockpits and control rooms.

#### 7. Signal Detection and Alarm Design

Alarms and warnings must be designed with explicit attention to the tradeoff formalized in Signal Detection Theory between the hit rate and the false-alarm rate. Setting alarm thresholds too sensitively produces frequent false alarms, which reliably leads operators to develop the **"cry wolf" effect** — reduced trust and delayed or ignored response to real alarms — while setting thresholds too conservatively risks missed detections of genuine hazardous states.

```mermaid
quadrantChart
    title Signal Detection Outcomes for Alarm Thresholds
    x-axis Low Threshold --> High Threshold
    y-axis Fewer Alarms --> More Alarms
    quadrant-1 High false alarms, cry-wolf risk
    quadrant-2 Balanced but requires tuning
    quadrant-3 Missed signals risk
    quadrant-4 Balanced but requires tuning
```

### General Control Design Principles

#### 1. Population Stereotypes and Movement Compatibility

Controls should match learned population expectations for direction of movement (e.g., clockwise rotation or upward movement of a control typically expected to increase a quantity; a control moved to the right expected to move an associated indicator to the right). Violating these stereotypes reliably produces slower response times and higher error rates, particularly under stress or time pressure when operators default to overlearned habitual responses.

#### 2. Control-Display (C-D) Ratio

The C-D ratio describes how much physical control movement is required to produce a given amount of display movement. A **low C-D ratio** (small control movement produces large display movement) supports fast, coarse adjustments; a **high C-D ratio** supports slow, precise fine adjustments. Many real-world control systems (e.g., a computer mouse with acceleration curves) implement a variable C-D ratio to support both coarse positioning and fine adjustment within a single control.

#### 3. Fitts's Law

The time required to move to and acquire a target (e.g., pressing a button) is a logarithmic function of the distance to the target and inversely related to the target's size, formally:

$$MT = a + b \log_2\left(\frac{2D}{W}\right)$$

where $MT$ is movement time, $D$ is the distance to the target, $W$ is the target width, and $a$, $b$ are empirically fitted constants. This law directly informs control layout: frequently used or safety-critical controls should be large and close to the operator's resting hand/gaze position, while infrequently used controls can tolerate smaller size or greater distance.

#### 4. Coding for Discriminability and Prevention of Confusion

Controls performing different or opposite functions should be strongly differentiated by shape, size, texture, and location (**shape coding**) so that they can be identified by touch alone in low-visibility or high-workload conditions, and so that adjacent, visually or texturally similar controls cannot be confused — directly addressing the class of error first documented by Fitts and Chapanis in WWII aircraft cockpit accidents (identical-looking gear and flap levers).

#### 5. Guarding and Interlocks Against Inadvertent Activation

Controls whose accidental activation carries high consequences (e.g., emergency shutdowns, ejection controls, weapons systems) should incorporate physical guards, resistance thresholds, or two-step activation sequences (e.g., lift cover, then press) to prevent unintended activation from incidental contact, while still permitting fast deliberate activation when genuinely needed.

#### 6. Compatibility with Task Sequence and Frequency of Use

Control panel layout should mirror the operational sequence of a task where a fixed procedure exists (sequential organization), and should place high-frequency controls in the most accessible positions (frequency-of-use organization) — these two organizing principles sometimes conflict and require explicit tradeoff decisions during layout design.

### Stimulus-Response Compatibility

**Stimulus-response (S-R) compatibility** refers to the general finding that response time and error rate are reduced when the spatial or conceptual relationship between a stimulus (display) and the corresponding response (control) matches natural expectations (e.g., a left-positioned indicator paired with a left-positioned control responding to it). This principle unifies several of the display and control principles above (pictorial realism, moving part, population stereotypes) under a single underlying cognitive mechanism: compatible mappings reduce the cognitive translation required between perception and action, freeing capacity for higher-level task demands, especially valuable in dual-task or high-workload conditions.

### Application to Automation Interfaces

Display and control design principles take on additional importance in automated and supervisory-control systems, where the operator's role shifts from direct manual control to monitoring and intermittent intervention:

- **Mode indication** must be highly discriminable (redundant coding, unambiguous labeling) because **mode confusion** — misperceiving which automated mode is currently active — is a well-documented root cause of automation-related incidents; ecological interface design principles are frequently invoked to make the automation's functional state, not merely its raw parameter values, perceptually available to the operator.
- **Alarm and alert design** in highly automated systems must be tuned against the specific base rates of true versus false alarms in that operational context to avoid the cry-wolf effect, which is especially costly in automation because operators already tend toward reduced vigilance during long stretches of reliable automated operation.
- **Control authority and automation level** (see Levels of Automation, Sheridan-Verplank) determines what physical or interface controls the human retains for override or takeover, and control design must ensure that transition from automated to manual control is achievable within the time available given the operator's likely out-of-the-loop state.

### Related Topics / Next Steps

- Signal Detection Theory and alarm threshold tuning
- Ecological Interface Design and the Abstraction Hierarchy (Rasmussen)
- Fitts's Law and control layout optimization
- Mode confusion and automation transparency in interface design
- Stimulus-Response compatibility and dual-task performance
- Anthropometrics and physical workstation/control placement