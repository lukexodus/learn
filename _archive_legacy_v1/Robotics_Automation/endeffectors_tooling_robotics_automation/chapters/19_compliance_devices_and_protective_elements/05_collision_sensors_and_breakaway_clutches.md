## Collision Sensors and Breakaway Clutches


Collision sensors and breakaway clutches are the primary overload-protection devices mounted between a robot's flange and its end-effector. They detect or absorb unplanned contact, stop or decouple the tool before damage occurs, and (in most designs) allow rapid recovery without replacing hardware.

### Purpose and Context

An **end-effector** is the tool attached to the robot wrist (gripper, welding torch, spindle, dispenser, vacuum tool). A **tool crash** occurs when the tool contacts a fixture, workpiece, part, or person with force beyond design limits. Consequences include:

- Bent or broken tooling and flange damage
- Wrist gearbox and bearing damage (often the most expensive failure)
- Scrapped workpieces and damaged fixtures
- Unplanned downtime and safety hazards

Typical crash causes: mispositioned parts, programming errors, fixture misalignment, dropped parts, teach-mode errors, and unexpected obstructions.

**Key Points**

- The device is a **mechanical fuse plus a sensor**: it yields at a set force or torque and signals the controller.
- It is installed at the **wrist-to-tool interface**, so it protects both the tool and the robot.
- It complements, and does not replace, robot-internal collision detection (motor current monitoring) and safety-rated functions.

### Terminology

| Term | Meaning |
| --- | --- |
| Collision sensor | Device that detects an overload and sends a discrete signal (usually through a normally closed circuit) |
| Breakaway clutch | Mechanical device that disengages (decouples) the tool under overload |
| Compliance device | Broader category, including remote center compliance (RCC) devices and floating heads |
| Trip point / breakaway force | Force or torque at which the device deflects or releases |
| Reset / repeatability | Ability to return to the original position after an overload |
| Dead zone | Range of motion before the sensor signals |

### Operating Principle

Most units use a **preloaded spring (or pneumatic pressure) holding a kinematic seat** in place. External load below the preload keeps the tool rigidly located. When the load exceeds the preload-defined threshold, the seat unseats, the tool deflects, and a switch opens (or a sensor changes state).

Preload force determines the trip threshold. For a spring:

$$F_{spring} = k \cdot x_0$$

where $k$ is the spring rate and $x_0$ is the preload compression. For a pneumatic unit with piston area $A$ and regulated pressure $P$:

$$F_{trip} \approx P \cdot A$$

Moment (torque) trip depends on the geometry of the seating elements and the lever arm from the tool center point (TCP):

$$M_{trip} = F_{lat} \cdot L$$

where $F_{lat}$ is the lateral force at the TCP and $L$ is the distance from the device's pivot plane to the TCP. Note that **a long tool lowers the lateral force required to reach the moment trip**, so the effective sensitivity varies with tool length.

### Architecture and Signal Chain

```mermaid
flowchart LR
    A[Robot Flange] --> B[Collision Sensor / Breakaway Clutch]
    B --> C[End-Effector Tool]
    B -- "NC contact opens on overload" --> D[Robot I/O or Safety Input]
    D --> E[Controller: Stop Motion]
    E --> F[Fault Handler / Recovery Routine]
    F --> G{Device Reset?}
    G -- "Yes: auto-reseat or manual" --> H[Resume Program]
    G -- "No" --> I[Operator Intervention]
```

### Types of Devices

#### 1. Collision Sensors (Reusable, Resettable)

- Spring-loaded kinematic seat with a **normally closed (NC) electrical loop**.
- On overload the tool tilts or displaces, the loop opens, and the controller stops.
- Usually **self-resetting**: the spring returns the tool to its seated position when the load is removed.
- Adjustable trip force, either by a preload screw or by air pressure.

**Deflection modes:**

- **Axial (Z compression)**: head-on crashes along the tool axis
- **Lateral / radial (X-Y)**: side impacts
- **Angular (tilt / moment)**: impacts at the tool tip
- **Torsional (rotation about Z)**: twisting loads (supported by some models)

#### 2. Breakaway Clutches (Decoupling Type)

- Designed to **physically disengage** the tool, so large travel occurs after the trip.
- Some use detent balls, shear elements, or magnetic couplings.
- Useful in high-inertia scenarios where the robot cannot stop instantly.

#### 3. Pneumatic vs. Spring vs. Magnetic

| Attribute | Spring-Loaded | Pneumatic | Magnetic |
| --- | --- | --- | --- |
| Trip adjustment | Preload screw (static) | Regulated air pressure (dynamic) | Magnet strength or spacer |
| Recalibration | Manual | Adjustable from the program via a proportional regulator | Limited |
| Reset | Auto | Auto (needs air) | Auto |
| Air required | No | Yes | No |
| Typical use | General handling, welding | Variable payloads / dynamic sensitivity | Light-duty, clean environments |
| Sensitivity | Fixed per setting | Can be changed per task | Fixed |

#### 4. Related Compliance and Protective Devices

- **Remote Center Compliance (RCC)**: passive compliance for assembly and insertion. It reduces contact forces but is not primarily a crash protector.
- **Overload protection with force-limited (soft-stop) modes**: often integrated into deburring and machining heads.
- **Load cells / F/T sensors**: measure force continuously. They are more informative but costlier and require software thresholds.

### Key Specifications

- **Payload / tool weight capacity**: including tool inertia and dynamic loads
- **Trip force (axial) and trip moment (lateral/angular)**: adjustable range
- **Repeatability after reset**: typically expressed in mm or degrees; important for precision tasks
- **Deflection travel**: allowable displacement before the device fully unseats
- **Electrical**: NC/NO contact rating, voltage, connector type (e.g., M8/M12)
- **Environmental**: temperature, ingress protection, weld spatter, coolant, dust
- **Mounting**: ISO 9409-1 flange pattern compatibility; material (aluminum, stainless steel)
- **Weight and stack height**: added length increases the moment arm, and added mass reduces usable payload

### Sizing and Selection Procedure

1. **Determine tool mass and center of gravity** (COG), including payload.
2. **Estimate maximum acceptable crash force** at the tool, i.e. the force below which the tool and wrist remain undamaged (use the robot's wrist load limits and tool structural limits).
3. **Compute the moment at the device** for a lateral impact at the TCP:

$$M = F_{impact} \cdot L_{TCP}$$

4. **Choose a device whose trip moment is below the wrist's allowable moment** and above the maximum normal operating load (with margin).
5. **Verify dynamic loads** from acceleration:

$$F_{dyn} = m \cdot a$$

where $m$ is the tool plus payload mass and $a$ is peak acceleration.

6. **Set the trip threshold** with a safety margin above process loads (e.g., 1.5 to 2x normal operating forces) [Inference: a typical rule of thumb, not a standard requirement].

7. **Check environmental and interface compatibility.**

**Example**

A welding torch has a 0.4 m distance from the device to the TCP. Normal process lateral load is 15 N; the wrist's allowable moment is 20 N·m.

- Normal moment: $M_{normal} = 15 \times 0.4 = 6$ N·m
- Trip moment target (1.5x margin): $M_{trip} \approx 9$ N·m
- Check against the wrist limit: $9 < 20$ N·m, so it is acceptable.
- Equivalent lateral trip force at the TCP: $F_{trip} = 9 / 0.4 = 22.5$ N

**Output:** Select a unit whose adjustable trip moment range includes about 9 N·m, and set it there.

### Electrical Integration

The most common interface is a **normally closed (NC) loop wired in series with a controller input**. NC wiring is **fail-safe**: a broken wire, disconnected cable, or tripped device all open the circuit and are detected as a fault.

```mermaid
flowchart LR
    P[+24 V DC] --> S[Sensor NC Contact]
    S --> I[Robot Digital Input DI_COLLISION]
    I --> L[Program Logic]
    L -- "DI = 0 (open)" --> F[Stop / Fault]
    L -- "DI = 1 (closed)" --> R[Run]
```

**Integration options:**

- **Standard robot input**: handled by the program or a background task; the response time depends on the controller scan and the program structure.
- **Dedicated robot "collision" or "external fault" input**: some controllers provide an input that triggers a stop directly, with faster and more deterministic response.
- **Safety-rated input**: if the device's signal is part of a safety function, use a safety input (dual channel) and a device rated for that use. Standard collision sensors are commonly used as equipment protection and **are not, by default, safety-rated components** [verify against the manufacturer's documentation].

### Programming and Recovery Logic

Illustrative pseudocode (generic; syntax varies by controller):

```plaintext
PROGRAM main
  LOOP
    MOVE_TO approach_pose
    MOVE_LINEAR pick_pose
    CLOSE_GRIPPER
    MOVE_LINEAR retreat_pose
  END LOOP
END

BACKGROUND_TASK monitor_collision
  WHEN DI_COLLISION == 0
    STOP_MOTION
    SET_FAULT("Tool collision detected")
    RETRACT_ALONG_TOOL_AXIS(distance = 20 mm)   // only if safe
    WAIT UNTIL DI_COLLISION == 1 OR OPERATOR_ACK
    IF DI_COLLISION == 1 THEN
      RESUME_FROM_SAFE_POSE
    ELSE
      REQUEST_MANUAL_RESET
    END IF
  END WHEN
END
```

**Recovery best practices:**

- **Do not auto-resume blindly**: verify the device is reseated and the tool pose is valid (e.g., re-check TCP with a sensor or touch probe when precision matters).
- **Retract along the tool axis** or a known-clear direction before resuming, since retracting in the wrong direction can worsen damage.
- **Log the event** with pose, program line, and timestamp for root-cause analysis.
- **Limit retries** to avoid repeated impacts.

### Installation and Commissioning

1. **Mount** the device on the flange with the correct ISO 9409-1 pattern, using dowel pins for orientation where provided.
2. **Mount the tool** on the device's tool side; keep the stack short.
3. **Update the tool data**: TCP, mass, and center of gravity must account for the device's mass and added length.
4. **Wire the NC loop** and verify it reads closed at rest.
5. **Set the trip point** (preload screw or air pressure), starting from the lowest setting that tolerates normal process loads.
6. **Function-test** by applying a manual load in each direction and confirming that the input changes state and the controller stops.
7. **Test at operating speed** with a controlled, low-risk obstruction where practical.
8. **Record the settings** (preload, pressure, date) for maintenance traceability.

### Response Time and Stopping Distance

Protection is only effective if the robot can stop within the device's travel. The stopping distance depends on tool speed at impact and deceleration:

$$d_{stop} = v \cdot t_{react} + \frac{v^2}{2a_{dec}}$$

where $v$ is the TCP speed at impact, $t_{react}$ is the signal-plus-controller reaction time, and $a_{dec}$ is the achievable deceleration. If $d_{stop}$ exceeds the device's available deflection travel, the device bottoms out and the load passes into the wrist. Mitigations:

- Reduce speed near fixtures or in blind approaches
- Choose a device with greater travel
- Use a controller input with faster stop response
- Use a pneumatic device with a larger dead-stroke

**Example**

TCP speed $v = 0.5$ m/s, reaction time $t_{react} = 0.05$ s, deceleration $a_{dec} = 5$ m/s².

$$d_{stop} = 0.5 \times 0.05 + \frac{0.5^2}{2 \times 5} = 0.025 + 0.025 = 0.05\ \text{m}$$

**Output:** 50 mm of stopping distance, so a device with only 10 to 15 mm of travel would bottom out. Reduce approach speed (e.g., halve $v$: $d_{stop} = 0.0125 + 0.00625 \approx 0.019$ m) or select a device with more travel.

### Typical Applications

- **Arc and laser welding**: torch protection from fixture strikes and wire stick incidents
- **Material handling and palletizing**: gripper protection against stack misalignment
- **Machine tending**: protection when loading and unloading chucks and vises
- **Deburring, grinding, and machining**: spindle and tool protection, often combined with compliance
- **Dispensing and sealing**: nozzle protection
- **Pick and place**: protecting delicate suction tools and fingers
- **Assembly and inspection**: protecting probes and cameras

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Nuisance trips during normal operation | Trip threshold too low; high acceleration; long tool; vibration | Raise preload or pressure; slow accelerations; recompute the moment |
| Fails to trip on a crash | Threshold too high; wiring fault masked; loop bypassed | Lower the threshold; test the loop; remove bypasses |
| Does not reseat accurately | Contamination, damaged seats, insufficient preload | Clean, inspect, replace worn parts |
| Intermittent signal | Damaged cable, connector, or contact | Replace cable; check strain relief |
| Air-type unit misbehaves | Pressure fluctuation, leaks, clogged regulator | Stabilize the supply; add a filter; check fittings |
| Tool position drifts after repeated trips | Wear or a bent element | Re-teach the TCP; service or replace |

### Maintenance

- Inspect the seating surfaces and balls or pins for wear and debris
- Check preload settings on a schedule (spring relaxation and loosened adjusters can shift thresholds) [Inference: schedule depends on duty cycle]
- Test the electrical loop routinely (e.g., before shifts or after any collision)
- Keep spatter, coolant, and dust away with covers or boots where applicable
- After any severe crash, verify tool geometry and robot wrist condition, even if the device appears undamaged

### Design Considerations and Trade-offs

- **Stiffness vs. sensitivity**: a stiffer device has better position accuracy and load capacity but trips at higher loads; a softer one protects better but may cause nuisance trips and reduce accuracy.
- **Added length and mass**: the device extends the tool and increases moment arms; account for this in tool data and reach.
- **Accuracy impact**: the seat's repeatability affects precision tasks; where accuracy is critical, verify the TCP after resets.
- **Cost vs. consequence**: the unit is inexpensive relative to a wrist gearbox repair, which is the usual justification.
- **Robot-internal collision detection**: motor-current-based detection is convenient and requires no hardware, but it has limited sensitivity for light tools and slow contact, and it reacts after the load reaches the wrist. Physical devices at the tool respond first and protect the tool as well.

### Safety and Standards Considerations

- Equipment-protection devices are distinct from **safeguarding for human safety**. For robot systems, requirements are addressed in standards such as ISO 10218-1/-2 and ISO/TS 15066 for collaborative operation [verify current editions applicable to your region].
- If a collision sensor forms part of a safety-related control system, its **performance level (PL) or SIL** and the required categories must be assessed per ISO 13849-1 or IEC 62061, and only suitably rated components should be used.
- Force and pressure limits in collaborative applications are governed by risk assessment; a tool-mounted collision sensor does not by itself make an application collaborative-compliant.

### Conclusion

Collision sensors and breakaway clutches provide low-cost, mechanically simple overload protection at the robot's wrist. Their effectiveness depends on correct sizing (trip moment relative to tool length and wrist limits), correct threshold setting, adequate deflection travel relative to stopping distance, and robust electrical integration with well-designed fault recovery logic.

**Related Topics**

- Remote Center Compliance (RCC) devices and passive compliance for insertion
- Force/torque sensors and active compliance control
- Tool changers and their integrated overload protection
- Robot-internal collision detection (motor current and model-based)
- ISO 9409-1 flange interfaces and tool mounting
- Safety-rated input integration and risk assessment (ISO 13849-1)
- Stopping distance analysis and speed-limited approach strategies
- Floating heads and deburring compliance tooling