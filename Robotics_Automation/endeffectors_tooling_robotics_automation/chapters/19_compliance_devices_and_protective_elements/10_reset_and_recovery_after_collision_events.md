## Reset and Recovery After Collision Events


Reset and recovery after a collision event is the structured process of returning a robot cell to safe, verified, production-ready operation after an end-effector overload or crash. It spans immediate detection and stopping, safe retraction, protective-device reseating, geometric and functional verification, root-cause analysis, and controlled restart. A well-designed recovery process minimizes downtime, prevents secondary damage, and avoids the common failure of resuming production with an undetected shift in tool geometry.

### Purpose and Context

A **collision event** is any unplanned contact that trips a protective device (collision sensor, breakaway clutch, torque limiter), triggers controller-based collision detection, or exceeds a force/torque threshold. **Recovery** is everything between the trip and the return to automatic production.

Recovery matters because the trip itself is only the first step:

- The tool may have shifted, bent, or lost calibration even if the protective device reseats
- The robot may be stopped in a pose that is unsafe to retract from (tool trapped, part jammed, fixture engaged)
- Blindly resuming can repeat the crash or produce scrap that passes unnoticed
- The event may indicate a systematic cause (fixture drift, wrong program, worn part) that will recur

**Key Points**

- Recovery has two distinct goals: **make the cell safe** and **make the cell correct**. A cell that moves again is not necessarily a cell that is correct.
- Automatic recovery is appropriate only when the retract path is known-clear and the tool state can be verified. Otherwise, require operator intervention.
- Every event should be **logged and classified**, because repeated events are the most useful diagnostic signal.

### Recovery Lifecycle

```mermaid
flowchart TD
    A[Collision Detected] --> B[Stop Motion]
    B --> C[Secure Cell State: hold tool, hold part, hold process]
    C --> D[Log Event Data]
    D --> E{Retract Path Known-Clear?}
    E -- "Yes" --> F[Retract Along Safe Direction]
    E -- "No" --> G[Operator-Assisted Release]
    F --> H{Protective Device Reseated?}
    G --> H
    H -- "Yes" --> I[Verify Tool Geometry and TCP]
    H -- "No" --> J[Manual Reset or Part Replacement]
    J --> I
    I --> K{Verification Passed?}
    K -- "Yes" --> L[Check Workpiece, Fixture, Process State]
    K -- "No" --> M[Repair, Recalibrate, Re-teach]
    M --> I
    L --> N{Cell State Valid?}
    N -- "Yes" --> O[Controlled Restart: reduced speed, then full]
    N -- "No" --> P[Clear or Reject Affected Parts and Reset Fixture]
    P --> L
    O --> Q[Root-Cause Analysis and Trend Logging]
```

### Phase 1: Detection and Immediate Response

#### Stopping the Motion

The stop type matters. Options in typical robot controllers include:

| Stop Type | Behavior | Suitability for Collision Response |
| --- | --- | --- |
| Immediate power removal with brakes | Fastest halt, path deviation possible, higher mechanical stress | Severe events, people-related hazards |
| Controlled stop on path, then power removal | Decelerates along the programmed path | Preferred when path retention matters |
| Program pause (hold) | Motion halts, power stays on | Suitable for minor events with a clear recovery routine |

Names and exact behaviors vary by manufacturer; consult the controller documentation for the stop categories available [verify against manufacturer documentation]. For events involving potential harm to people, stop categories and safety-rated functions must follow the risk assessment, not the equipment-protection logic.

#### Stopping Distance Reminder

The device travel available after a trip is limited. Post-trip overshoot is approximately:

$$d_{stop} = v \cdot t_{react} + \frac{v^2}{2 a_{dec}}$$

where $v$ is the TCP speed at impact, $t_{react}$ is the signal-plus-controller reaction time, and $a_{dec}$ is the achievable deceleration. If $d_{stop}$ exceeds the device's deflection travel, the device bottoms out and load passes into the wrist. In that case the recovery process should treat the wrist and tool as suspect, not only the protective device.

#### Securing Cell State

On a trip, decide what happens to the surrounding process:

- **Held part**: maintain grip, or release only if the release is safe (a dropped part may create a second collision or hazard)
- **Vacuum or clamp**: keep vacuum on if part loss would create a hazard or a jam
- **Active process**: shut off welding arc, spindle, dispenser, and heat source, and keep coolant or shielding gas behavior consistent with the process requirements
- **Conveyors and adjacent equipment**: hold or continue according to the cell interlock design

### Phase 2: Event Logging

Record data at the moment of the trip. This supports root-cause analysis and trend detection.

| Data Item | Purpose |
| --- | --- |
| Timestamp | Correlate with shift, lot, and maintenance events |
| Program name and line / step | Identify where in the sequence the event occurred |
| Robot pose (joint and Cartesian) | Locate the contact position |
| TCP speed and commanded acceleration | Estimate impact energy |
| Protective device signal states | Confirm which device tripped |
| Motor currents or joint torques | Estimate load severity |
| Force/torque sensor readings (if fitted) | Characterize impact direction and magnitude |
| Part ID / lot / fixture ID | Correlate with part or fixture variation |
| Recovery action taken and outcome | Track effectiveness of the recovery routine |
| Operator acknowledgment and initials | Traceability |

Kinetic energy at impact, useful for classifying severity:

$$E_k = \tfrac{1}{2} m_{eff} v^2$$

where $m_{eff}$ is the effective moving mass at the TCP and $v$ is the speed at impact.

**Example: Severity Classification**

A cell classifies events by estimated impact energy and whether the device bottomed out.

| Class | Criteria | Required Response |
| --- | --- | --- |
| Minor | Device tripped, did not bottom out, low energy, first occurrence in shift | Automatic retract, TCP check, resume |
| Moderate | Device tripped, near travel limit, or repeat within a shift | Operator acknowledgment, inspection, TCP check, resume |
| Severe | Device bottomed out, or wrist load limit likely exceeded, or tool visibly displaced | Lockout, full inspection, recalibration, supervisor sign-off |

The thresholds are cell-specific design choices and should be set from the actual tool, device, and robot ratings [Inference: classification schemes are application-dependent, not standardized].

### Phase 3: Safe Retraction

#### Choosing the Retract Direction

Retracting in the wrong direction can worsen the damage. Guidelines:

- **Along the tool axis away from the contact** is the most common safe choice for axial and shallow lateral impacts
- **Reverse along the approach path** when the approach path is known-clear and no part has shifted
- **Direction opposite the measured contact force** when force/torque data is available:

$$\hat{u}_{retract} = -\frac{\mathbf{F}_{contact}}{\lVert \mathbf{F}_{contact} \rVert}$$

- **Do not auto-retract** when the tool may be trapped, when a part is jammed in a fixture, or when the retract path is unknown

#### Retract Distance and Speed

- Use a short initial retract (for example, a few millimeters to tens of millimeters), then evaluate the device state before continuing
- Use **reduced speed** for retraction to limit secondary impact
- Cap the number of automatic retract attempts to avoid repeated loading of a jammed tool

#### Compliance-Aware Retraction

If the robot supports compliance or soft-servo modes, a compliant retract can reduce forces while the tool disengages. Behavior depends on controller capabilities and tuning [Inference: availability and behavior vary by robot model].

### Phase 4: Resetting the Protective Device

Reset behavior differs by device type.

| Device Type | Reset Mechanism | Recovery Notes |
| --- | --- | --- |
| Spring-loaded collision sensor | Spring returns to seat once load is removed | Confirm the electrical loop closes and the tool is seated |
| Pneumatic collision sensor | Air pressure returns the seat | Confirm pressure is stable and adequate; a pressure loss can prevent reseating |
| Magnetic breakaway | Magnetic attraction reseats when brought back into contact | May need manual realignment |
| Ball-detent torque limiter | Re-engages after torque is removed and the limiter is rotated back to a detent | May require reverse rotation or manual reset |
| Friction clutch | Continues to slip while overloaded, then transmits torque again | Check for wear and slip marks; friction lining may need replacement |
| Shear pin or frangible element | Single-use; must be replaced | Replace with the correct rating; never substitute a stronger pin |
| Tool changer with overload features | Depends on the design | Verify lock state sensors before resuming |

**Critical rule:** never bypass, jumper, or defeat the protective device to restart production. A bypassed device turns the next collision into a wrist or gearbox failure.

#### Signal Confirmation

- Confirm that the normally closed loop reads **closed** at rest after reset
- Confirm the controller clears the fault only after the loop closes, not on a timer alone
- Confirm that a partial or intermittent reseat is treated as a fault (debounce the signal appropriately, but do not mask real trips)

### Phase 5: Verifying Tool Geometry and Calibration

The most dangerous outcome is a tool that has shifted slightly and still reads as reseated. Verification strategies, from lightest to most rigorous:

| Method | What It Checks | Typical Use |
| --- | --- | --- |
| Visual inspection | Obvious bending, cracks, loosened fasteners | Every event |
| Home or reference pose check | Whether the tool tip reaches a known reference within tolerance | Minor and moderate events |
| Touch probe or fixed pin check | TCP position against a fixed reference | Moderate events and precision tasks |
| Vision-based TCP check | Tool tip location in camera frame | Cells with camera infrastructure |
| Dial indicator or gauge check | Tool runout and seat repeatability | Maintenance interventions |
| Full TCP recalibration | Complete re-measurement of tool geometry | Severe events, or when checks fail |

#### TCP Deviation Check

Define the deviation between the measured and nominal tool tip positions:

$$\delta_{TCP} = \lVert \mathbf{p}_{measured} - \mathbf{p}_{nominal} \rVert$$

Accept the tool for production only if $\delta_{TCP} \le \delta_{allow}$, where $\delta_{allow}$ derives from the process tolerance. A common practice is to set $\delta_{allow}$ to a fraction of the process tolerance, leaving margin for other error sources [Inference: fraction is a design choice, not a standard value].

**Example: Reference Pin Check**

A cell checks the tool tip against a fixed conical reference after every moderate event.

1. Move to the reference pose at reduced speed
2. Measure the tip position using a touch probe, proximity sensor, or vision system
3. Compute $\delta_{TCP}$
4. If $\delta_{TCP} \le 0.1$ mm (assumed process-derived limit), continue; if not, stop and request recalibration

**Output:** The cell resumes automatically only when the deviation is within the limit; otherwise it holds and displays the measured deviation to the operator.

#### Additional Checks

- **Payload and tool data**: confirm mass and center of gravity are unchanged (a lost fastener or a shifted component alters these)
- **Cable and hose integrity**: inspect dress packs for strain, kinks, and connector damage
- **Wrist condition**: after severe events, check for abnormal noise, joint play, or torque anomalies; consult the manufacturer's guidance on inspection after overload [verify against manufacturer documentation]
- **Sensor calibration**: force/torque sensors may need re-zeroing after impact

### Phase 6: Checking Workpiece, Fixture, and Process State

A collision affects more than the tool.

- **Workpiece**: quarantine or inspect the part involved; do not pass it to the next station without verification
- **Fixture**: check clamps, locating pins, and datum surfaces for displacement; a shifted fixture is a common root cause and a common secondary effect
- **Adjacent parts**: check whether neighboring parts in trays, racks, or pallets were disturbed
- **Process state**: for welding, dispensing, or machining, check whether the process was interrupted mid-operation and whether the partially processed part needs rework, purge, or scrap
- **Consumables**: check wire, electrode, nozzle, and cutter condition

### Phase 7: Controlled Restart

#### Restart Strategies

| Strategy | Description | Appropriate When |
| --- | --- | --- |
| Resume from safe pose | Move to a defined safe pose, then restart the cycle | Minor events with valid state |
| Resume from cycle start | Return to the beginning of the current part cycle | Process state is uncertain |
| Resume from interrupted step | Continue from the exact interruption point | Only when the state is fully known and safe |
| Home and re-sync | Full homing, then restart the sequence | Moderate to severe events |

#### Reduced-Speed Restart

After recovery, run the first cycle at reduced speed (for example, a fraction of production speed) with operator observation, or with automated checks, before returning to full speed. This limits the consequence of an undetected residual problem.

#### Restart Interlocks

- Require operator acknowledgment for moderate and severe events
- Require verification steps to pass (device closed, TCP check passed, fixture clear) before enabling automatic mode
- Prevent restart if the same fault repeats more than a set count within a set window

### Recovery Logic Design

#### State Machine Structure

```mermaid
stateDiagram-v2
    [*] --> Running
    Running --> Tripped: Collision signal
    Tripped --> Retracting: Retract path clear and retries remaining
    Tripped --> HoldForOperator: Retract unsafe or retries exhausted
    Retracting --> Verifying: Device reseated
    Retracting --> HoldForOperator: Device not reseated
    Verifying --> Restarting: TCP and state valid
    Verifying --> HoldForOperator: Verification failed
    HoldForOperator --> Verifying: Operator reset and acknowledgment
    Restarting --> Running: Reduced-speed cycle complete
    Restarting --> Tripped: Collision during restart
```

#### Illustrative Pseudocode

Syntax varies by controller; this is generic and illustrative only.

```plaintext
BACKGROUND_TASK collision_recovery
  WHEN DI_COLLISION_LOOP == 0
    STOP_MOTION
    HOLD_PROCESS_OUTPUTS(safe_state)
    event = LOG_EVENT(pose, program_line, speed, currents, part_id, time)
    severity = CLASSIFY(event)

    IF severity == SEVERE THEN
      LOCKOUT("Severe collision: inspection required")
      RETURN
    END IF

    IF retract_path_is_clear(event) AND retry_count < MAX_RETRIES THEN
      RETRACT(direction = safe_direction(event), distance = 20 mm, speed = LOW)
      WAIT UNTIL DI_COLLISION_LOOP == 1 TIMEOUT 5 s
      IF DI_COLLISION_LOOP == 1 THEN
        IF TCP_VERIFY() <= DELTA_ALLOW THEN
          retry_count = retry_count + 1
          MOVE_TO(safe_pose)
          RESTART(speed_scale = 0.25)
        ELSE
          REQUEST_OPERATOR("TCP verification failed")
        END IF
      ELSE
        REQUEST_OPERATOR("Device did not reseat")
      END IF
    ELSE
      REQUEST_OPERATOR("Manual recovery required")
    END IF
  END WHEN
END

WHEN cycle_completed_without_event
  retry_count = 0
END
```

Design principles for the logic:

- **Fail toward operator intervention**: any uncertain state escalates rather than continues
- **Bound retries**: a repeated collision at the same location is a systematic fault, not a transient one
- **Separate detection from recovery**: the stop should happen in a fast, dedicated path; recovery logic can run more slowly
- **Persist state across power cycles**: retain lockout and retry counters if power is removed, so that a restart does not silently clear a severe-event lockout

### Human Interaction and Safety

- **Entering the cell** for manual recovery requires the site's lockout/tagout and access procedures, with the robot in a safe state and stored energy addressed. Stored energy includes pneumatic pressure, spring preload, gravity on the arm or tool, and residual electrical energy.
- **Brake release and manual arm movement**: if a tool is trapped and the arm must be moved manually, follow the manufacturer's procedure. Releasing brakes on a robot can allow the arm to fall under gravity, and this must be done with the arm supported.
- **Teach-mode recovery**: reduced-speed manual jogging near the collision site should follow the site's rules for enabling devices and speed limits.
- **Safety-rated functions**: equipment-protection recovery logic does not replace safeguarding of persons. Requirements come from the risk assessment and standards such as ISO 10218-1/-2 and ISO 12100, with performance level assessment per ISO 13849-1 where a safety function is involved [verify current editions applicable to your region].
- **Collaborative applications**: if the event involved contact with a person, the response is governed by the collaborative risk assessment and ISO/TS 15066, and the event must be handled as a safety incident, not only an equipment event [verify applicability].

### Root-Cause Analysis and Trend Monitoring

Each event should feed a continuous improvement loop.

#### Common Root Causes

| Category | Examples |
| --- | --- |
| Program | Wrong pose, wrong tool data, wrong speed, untested edit |
| Part | Out-of-tolerance part, missing part, double-fed part, orientation error |
| Fixture | Clamp not released, locating pin worn, fixture shifted |
| Robot | Calibration drift, encoder fault, wrong payload data |
| Tool | Loosened fastener, worn jaw, changed grip position |
| Process | Wire stick, jammed dispenser, tool seized |
| Environment | Thermal drift, vibration, contamination |
| Human | Manual intervention left an object in the envelope |

#### Analysis Steps

1. Reconstruct the sequence from the log (program step, pose, speed).
2. Compare against the nominal path and part position.
3. Inspect the fixture, part, and tool for the physical cause.
4. Classify the cause and record it.
5. Define a corrective action (program change, fixture repair, sensor addition, tool redesign).
6. Verify the corrective action by monitoring recurrence.

#### Trend Metrics

- Events per shift, per part lot, per program step, and per fixture
- Mean time to recover, by severity class
- Repeat-event rate at the same pose
- Proportion of events resolved automatically versus by an operator
- Correlation with maintenance events and environmental conditions

A rising event rate at a specific location typically signals fixture wear, drift, or part variation before a severe collision occurs [Inference: pattern depends on the process and data quality].

### Preventive Design to Ease Recovery

- **Design the approach and retreat paths together**, so a known-clear retract direction exists from each critical pose
- **Provide safe poses** reachable from anywhere in the process, and program conditional safe-pose moves
- **Add part-presence and position sensing** before critical moves to prevent collisions rather than recover from them
- **Use resettable devices** with position feedback so the controller can confirm seating
- **Add a repeatable reference feature** (a TCP check station) within reach of the robot
- **Limit speed near fixtures** so impact energy stays within device capacity
- **Use unambiguous operator messages** that state the event, the location, and the required action
- **Provide accessible reset points**, so operators can reach reset controls and the protective device safely

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Device will not reseat | Contamination, bent seat, insufficient preload or air pressure | Clean, inspect, replace worn parts, verify pressure |
| Fault clears but tool position has shifted | Partial reseat, bent element, loosened mount | Add a TCP verification step, inspect fasteners, replace damaged parts |
| Repeated trips at the same pose | Systematic cause (fixture drift, wrong pose, part variation) | Stop auto-retry, investigate, correct the root cause |
| Auto-retract causes a second collision | Retract direction not clear | Use force-direction retract or require operator assistance |
| Robot restarts into the same fault | No verification gate, or fault cleared on timer | Require the loop to read closed and verification to pass |
| Lockout lost after power cycle | State not persisted | Store lockout and counters in non-volatile memory |
| Frequent nuisance recoveries | Trip threshold too low, high acceleration, long tool | Reassess sizing, reduce acceleration, recompute the moment |
| Recovery takes too long | Manual steps that could be automated | Add automated retract and verification for minor events |
| Scrap parts pass unnoticed | Workpiece not quarantined after event | Tag the part in the tracking system, add an inspection gate |
| Force sensor reads offset after event | Zero shift after impact | Re-zero the sensor, verify payload data |
| Operator bypasses the device | Nuisance trips, poor recovery ergonomics | Fix the root cause, improve recovery flow, enforce controls on bypass |
| Wrist problems appear days later | Undetected overload from earlier severe event | Log severe events, schedule inspection after them, monitor joint torques |

### Verification Checklist

1. Event detected, motion stopped, and process outputs placed in a safe state.
2. Event data logged, including pose, program step, speed, and part identifier.
3. Severity classified and the response path selected.
4. Retract direction verified as clear, or operator assistance requested.
5. Protective device reseated, loop reads closed, and pressure (if pneumatic) is adequate.
6. Tool geometry and TCP verified against the acceptance limit.
7. Workpiece, fixture, and process state checked and cleared.
8. Payload and sensor data confirmed or updated.
9. Restart performed at reduced speed with verification gates satisfied.
10. Root cause recorded and corrective action assigned.
11. Retry counters and lockouts persisted and reviewed at shift level.

### Conclusion

Reset and recovery after collision events turn a protective trip into a controlled return to production. Effective recovery stops and secures the cell, logs the event, retracts only along a verified-clear path, confirms the protective device has reseated, verifies tool geometry and calibration before resuming, checks the workpiece, fixture, and process state, and restarts under conditions that limit the consequence of any residual fault. Bounded retries, operator escalation on uncertainty, and never bypassing protective devices are the central design rules. Event logging and trend analysis convert individual collisions into diagnostic information that reduces future events.

**Related Topics**

- Collision sensors and breakaway clutches
- Overload protection and crash protection devices
- TCP calibration and tool geometry verification
- Robot-internal collision detection and payload identification
- Fault-handling and state-machine design in robot programs
- Force/torque sensing for contact detection and retract direction
- Lockout/tagout and manual recovery procedures for robot cells
- Root-cause analysis and condition monitoring for automation cells
- Stopping distance and speed-limited approach strategies