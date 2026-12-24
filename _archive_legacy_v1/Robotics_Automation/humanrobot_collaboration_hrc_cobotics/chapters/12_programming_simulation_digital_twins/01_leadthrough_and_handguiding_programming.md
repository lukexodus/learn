## Lead-Through and Hand-Guiding Programming


### Definition and Scope

Lead-through programming, also called hand-guiding or kinesthetic teaching, is the method of specifying a cobot's motion by physically grasping and moving its arm through the desired trajectory, with the robot recording joint positions or Cartesian waypoints along the way for later playback. This was introduced at the interaction level under User Experience Design for Cobot Interfaces as a programming paradigm favored for its low training burden on non-programmer operators, and referenced again as a demonstration-collection method under Imitation Learning and Learning from Demonstration. This item treats lead-through programming as a standalone programming methodology in its own right: the underlying control requirements, the safety standard that governs it as one of the four standard collaborative operating modes, the practical waypoint-recording workflow, and its role within the broader programming and simulation landscape covered in this chapter.

### Key Points

- **Hand guiding is one of the four standardized collaborative operating modes**, alongside safety-rated monitored stop, speed-and-separation monitoring, and power-and-force limiting — established in the ISO 10218-1/2 collaborative robot safety framework referenced throughout prior HRC safety material. This means hand guiding is not merely a convenient programming technique but a formally defined mode with its own specific safety requirements.
- **Hand guiding requires the robot to operate in a compliant (low-impedance) control mode**, directly relying on the impedance/admittance control theory introduced under Haptic Feedback and Force Reflection — the arm must yield readily to applied human force with minimal resistance so the operator can move it without excessive physical effort, while still remaining stable and controllable.
- **A dedicated enabling device is typically required during hand guiding**, such as a hand-mounted button, a wrist-mounted enabling switch, or a similar mechanism that must be actively held to permit motion — a safety-rated requirement ensuring the robot only moves under active, intentional human control rather than from incidental contact.
- **Lead-through programming trades precision for accessibility**: it is well suited to tasks where approximate waypoint positioning by a human is adequate (pick-and-place sequencing, general path definition) but is less suited to sub-millimeter precision tasks, where teach-pendant jogging with numeric offset entry or programmatic waypoint definition may be more appropriate.
- **Recorded trajectories can serve as both a direct playback program and as training data for a learned policy**, connecting this programming method to the imitation-learning pipeline discussed under Imitation Learning and Learning from Demonstration — the same physical guiding motion can populate a simple point-to-point program or feed a behavioral-cloning training dataset, depending on the downstream use.

### The Hand-Guiding Control Requirement

For an operator to move a robot arm by hand without excessive resistance, the robot's joint or Cartesian controller must be placed in a compliant control mode rather than the stiff position-control mode used during autonomous task execution. This directly applies the impedance control concept from Haptic Feedback and Force Reflection: the controller behaves as a low-stiffness virtual spring-damper system, yielding to applied human force while damping out oscillation.

$$\tau_{cmd} = K \cdot (x_{ref} - x) - D \cdot \dot{x} + \tau_{ff}$$

Where $\tau_{cmd}$ is the commanded joint torque, $K$ is a deliberately low stiffness gain (permitting easy displacement by hand), $D$ is the damping gain (preventing oscillation or overshoot), $x$ and $x_{ref}$ are current and reference position, and $\tau_{ff}$ is a feedforward gravity-compensation term that offsets the arm's own weight so the operator is not fighting gravity while guiding it.

`[Unverified]` The exact stiffness/damping values used during hand guiding are manufacturer- and model-specific, tuned to balance ease of guiding against unwanted drift or oscillation for that particular arm's mass distribution and actuator characteristics; these are not standardized numeric values across the industry.

### Architecture: Lead-Through Programming Workflow

```mermaid
flowchart TD
    A[Operator Activates Hand-Guiding Mode] --> B[Enabling Device Held: Safety-Rated Permission]
    B --> C[Controller Switches to Compliant/Low-Impedance Mode]
    C --> D[Gravity Compensation Applied]
    D --> E[Operator Physically Guides Arm Through Path]
    E --> F[Waypoint Capture: Manual Trigger or Continuous Recording]
    F --> G{Additional Waypoints Needed?}
    G -- Yes --> E
    G -- No --> H[Trajectory Finalized]
    H --> I[Playback Validation at Reduced Speed]
    I --> J{Validation Successful?}
    J -- No --> E
    J -- Yes --> K[Program Saved for Production Use]
```

### Waypoint Capture Methods

- **Discrete point capture**: the operator guides the arm to each desired position and presses a trigger (button on the arm or pendant) to record that specific waypoint, producing a sparse set of points connected by the controller's default interpolation (linear or joint-space).
- **Continuous path recording**: the arm's position is sampled at a fixed rate throughout the entire guided motion, capturing a dense trajectory that preserves the operator's actual path shape rather than relying on interpolation between sparse points — useful for non-linear or contoured paths (e.g., following a curved seam).
- **Hybrid capture with manual refinement**: an initial continuous or discrete recording is captured via hand guiding, then refined using teach-pendant jogging for precision-critical waypoints (e.g., a final approach to a tight-tolerance insertion point) — combining the accessibility of hand guiding with the precision of pendant-based fine adjustment.

### Practical Example: Waypoint Recording State Machine (Pseudocode)

```python
def process_hand_guiding_session(enabling_device_held: bool, current_pose: dict,
                                  capture_mode: str, trigger_pressed: bool,
                                  recorded_waypoints: list, sample_interval_s: float,
                                  time_since_last_sample: float) -> dict:
    """
    Manages waypoint capture during a hand-guiding session, illustrating the
    safety-gated (enabling-device-dependent) and mode-dependent (discrete vs.
    continuous) capture logic described above.
    """
    if not enabling_device_held:
        # Safety-rated requirement: no motion or recording permitted without
        # active enabling device engagement
        return {
            "status": "guiding_disabled",
            "recorded_waypoints": recorded_waypoints,
            "message": "Hold enabling device to guide the arm."
        }

    if capture_mode == "discrete" and trigger_pressed:
        recorded_waypoints.append(current_pose)
        return {"status": "waypoint_captured", "recorded_waypoints": recorded_waypoints}

    if capture_mode == "continuous" and time_since_last_sample >= sample_interval_s:
        recorded_waypoints.append(current_pose)
        return {
            "status": "sample_recorded",
            "recorded_waypoints": recorded_waypoints,
            "time_since_last_sample": 0.0
        }

    return {
        "status": "guiding_active_no_capture",
        "recorded_waypoints": recorded_waypoints,
        "time_since_last_sample": time_since_last_sample
    }
```

`[Inference]` This is a simplified illustrative state machine demonstrating the safety-gated, mode-dependent capture logic conceptually described above, not a specification of any particular vendor's actual pendant or software implementation, which typically includes additional features (waypoint editing, path smoothing, blend-radius configuration) not shown here.

### Safety Requirements Specific to Hand Guiding

- **Active enabling device**: motion is permitted only while a dedicated enabling mechanism is actively engaged by the operator, ensuring intentional rather than incidental control, consistent with the hand-guiding collaborative operating mode's formal safety requirements.
- **Reduced or limited speed during guided motion**: hand-guided motion typically operates at a speed appropriate for direct physical proximity and contact, distinct from full-speed autonomous operation, in line with the biomechanical force/pressure limits governing direct physical human-robot contact established under ISO/TS 15066-class requirements referenced in prior HRC safety material.
- **Immediate stop on enabling device release**: releasing the enabling device must reliably and immediately halt robot motion, a fail-safe requirement ensuring the operator retains continuous control throughout the guiding interaction.
- **Compliant control stability margins**: the low-stiffness control mode used for hand guiding must remain stable under the range of forces a human operator might realistically apply, avoiding the oscillation or instability risks flagged generally for impedance-controlled physical interaction under Haptic Feedback and Force Reflection.

### Relationship to Other Programming and Learning Methods

- **Versus teach-pendant jogging** (per User Experience Design for Cobot Interfaces): pendant jogging offers finer numeric control and is often preferred for precision-critical waypoints, while hand guiding offers faster, more intuitive rough positioning — the two are frequently combined within a single program's development workflow.
- **Versus AR-assisted programming** (per Augmented Reality for Collaborative Workflows): AR-based waypoint definition allows pre-execution validation of a planned trajectory against a spatial overlay without physically moving the arm at all, offering a complementary planning-stage tool to hand guiding's physical, in-the-loop recording approach.
- **As a demonstration source for imitation learning** (per Imitation Learning and Learning from Demonstration): a hand-guided trajectory can serve directly as a labeled demonstration for behavioral cloning or other imitation-learning approaches, making lead-through programming a bridge between traditional deterministic robot programming and modern learned-policy pipelines — the same physical action produces a directly executable program in one context and a training example in another.

### Common Pitfalls

- Attempting hand guiding without proper gravity compensation tuning, resulting in an arm that either drifts under its own weight when released mid-guide or requires excessive operator force to move, undermining the accessibility benefit the method is meant to provide.
- Relying exclusively on hand guiding for tasks requiring precision beyond what human manual positioning can reliably achieve, rather than combining it with pendant-based fine adjustment for precision-critical waypoints.
- Treating hand-guided waypoint capture as safety-equivalent to autonomous playback without accounting for the specific enabling-device and speed-limiting requirements that govern the hand-guiding collaborative operating mode during the guiding process itself.
- Recording a continuous path at an inappropriately coarse sampling interval, producing a played-back trajectory that fails to reproduce the operator's actual intended path shape, particularly for curved or contoured motions.
- Overlooking hand-guided trajectories as a readily available source of demonstration data for imitation learning, missing an opportunity to reuse programming-stage physical interaction as training data with no additional data-collection overhead.

**Related Topics**

- User Experience Design for Cobot Interfaces
- Haptic Feedback and Force Reflection
- Imitation Learning and Learning from Demonstration
- Augmented Reality for Collaborative Workflows
- ISO/TS 15066 Biomechanical Limits and Force/Pressure Thresholds
- Physical Human-Robot Interaction Control (Impedance/Admittance)