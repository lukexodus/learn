## Overload Protection and Crash Protection Devices


Overload and crash protection devices are the mechanical, pneumatic, electrical, and software elements that limit the forces and torques transmitted between a robot, its end-effector, and the environment. They prevent damage to the tool, workpiece, fixture, and robot wrist when an unplanned event drives the load beyond design limits.

### Purpose and Context

An **overload** is any load (force, moment, torque, or shock) exceeding the rated capacity of a component. A **crash** is a specific overload event caused by unplanned contact, such as the tool striking a fixture or the workpiece. Common root causes:

- Part mispositioned, missing, or double-fed
- Fixture or clamp not fully retracted
- Programming or teach-pendant errors (wrong pose, wrong speed, wrong tool data)
- Tool data (TCP, mass, center of gravity) entered incorrectly
- Process faults such as a jammed dispenser, welding wire stuck to the workpiece, or a tool seized in a bore
- Dropped or shifted payload
- Human or equipment intrusion into the work envelope

**Key Points**

- Protection is **layered**: no single device covers all failure modes.
- The goal is to **limit transmitted load at the weakest acceptable point**, so that a cheap, replaceable element yields first.
- Equipment protection (protecting hardware) is distinct from **safeguarding of people**, which is governed by separate standards and requires safety-rated components.

### The Load Path and Where Protection Sits

Every load from the tool tip travels through a chain of elements. Protection devices are placed to interrupt that chain before the most expensive or fragile element is reached.

```mermaid
flowchart LR
    A[Workpiece / Fixture Contact] --> B[Tool Tip / Finger]
    B --> C[Tool Body]
    C --> D[Compliance or Collision Device]
    D --> E[Tool Changer]
    E --> F[Robot Flange / Wrist Gearbox]
    F --> G[Robot Arm Structure]
    D -. "signal" .-> H[Controller Input]
    F -. "motor current" .-> I[Internal Collision Detection]
    H --> J[Stop / Fault Handling]
    I --> J
```

### Layers of Protection

| Layer | Location | Mechanism | Response |
| --- | --- | --- | --- |
| 1. Process design | Cell / program | Speed limits, approach strategies, part-presence checks | Prevents the event |
| 2. Sacrificial element | Tool | Shear pin, frangible finger, soft jaw | Yields at the tool tip |
| 3. Compliance / crash device | Wrist-to-tool interface | Spring, pneumatic, or magnetic seat with switch | Deflects and signals |
| 4. Tool changer overload features | Changer | Locking mechanism capacity, integrated sensors | Limits or detects overload |
| 5. Robot-internal detection | Controller | Motor current, torque model, position error | Stops motion |
| 6. Torque/force limiting hardware | Robot joints | Mechanical clutch, current limit, brake | Limits joint load |
| 7. Safety-rated functions | Safety controller | Speed and separation monitoring, safe torque off | Protects people |

### Device Families

#### 1. Collision Sensors (Resettable, Signaling)

- Preloaded kinematic seat holds the tool rigidly until the external load exceeds the preload.
- A normally closed (NC) switch opens on deflection and signals the controller.
- Usually self-resetting through spring or air pressure.
- Deflection modes: axial (compression), lateral, angular (tilt), and torsional (model-dependent).

#### 2. Breakaway Clutches and Decoupling Devices

- Physically disengage the tool from the robot on overload, allowing large post-trip travel.
- Implementations include detent balls, shear elements, and magnetic couplings.
- Useful when the robot has high inertia and cannot stop within a short distance.
- Shear-type variants are single-use and must be replaced after trip; detent and magnetic types typically reset.

#### 3. Torque Limiters (Rotational Overload)

Used where the tool rotates (screwdriving, nut running, spindles, rotary joints). Common types:

- **Ball-detent torque limiters**: balls seated in detents disengage at a set torque and re-engage after reset.
- **Friction (slip) clutches**: transmit torque up to a set friction limit and then slip continuously.
- **Magnetic torque limiters**: permanent-magnet coupling slips at a magnetically defined torque.
- **Shear-pin couplings**: pin fails at a defined shear load.

Friction clutch torque capacity:

$$T = \mu \cdot F_n \cdot r_m \cdot n$$

where $\mu$ is the friction coefficient, $F_n$ is the normal (spring) force, $r_m$ is the mean friction radius, and $n$ is the number of friction surfaces.

#### 4. Compliance and Floating Devices

- **Remote Center Compliance (RCC)**: passive lateral and angular compliance that lets parts self-align during insertion, reducing contact forces. Primarily an assembly aid rather than a crash protector.
- **Floating and radial-compliance heads**: allow constant-force or compliant contact in deburring, sanding, and polishing.
- **Axial compliance units**: pneumatic or spring units providing controlled contact force.

#### 5. Sacrificial and Frangible Elements

- Shear pins and breakaway bolts sized to fail below a target load
- Soft or replaceable jaws and fingers
- Designed-weak sections in custom tooling

These are inexpensive and predictable but require replacement after an event and provide no reset.

#### 6. Force/Torque (F/T) Sensing and Active Protection

- Multi-axis load cells at the flange measure forces and moments continuously.
- Software thresholds trigger a stop or a compliant retreat.
- Provide richer data (magnitude, direction) than a binary switch, at higher cost and with a need for filtering, calibration, and gravity compensation.

#### 7. Controller-Based Collision Detection

- Estimates external load from motor current, joint torque sensors, or model-predicted versus measured torque.
- Requires no added hardware and covers the whole arm, not only the tool.
- Sensitivity depends on model accuracy, payload data, friction, and speed; light tools and slow contact can be difficult to detect [Inference: performance varies by robot model and configuration].
- Reacts after the load has already reached the wrist.

#### 8. Pneumatic Overload and Air-Based Protection

- Regulated air pressure sets the trip point; a proportional regulator lets the program change sensitivity per task.
- Loss of air pressure can disable the protection or cause the tool to unseat, so pressure monitoring is a design consideration.

### Comparison of Approaches

| Approach | Resets Automatically | Signals Controller | Protects Tool | Protects Wrist | Adjustable | Typical Cost |
| --- | --- | --- | --- | --- | --- | --- |
| Collision sensor (spring) | Yes | Yes | Yes | Yes | Preload screw | Low to medium |
| Collision sensor (pneumatic) | Yes | Yes | Yes | Yes | Program-adjustable | Medium |
| Shear pin | No | Sometimes (with sensor) | Yes | Yes | By pin size | Very low |
| Ball-detent torque limiter | Yes | Optional | Yes | Yes | Spring preload | Medium |
| Friction clutch | Continuous slip | Optional | Yes | Yes | Spring force | Low to medium |
| F/T sensor | N/A (measurement) | Yes | Software-dependent | Software-dependent | Software thresholds | High |
| Controller collision detection | N/A | Internal | Limited | Partial | Sensitivity setting | None (software) |

### Load Analysis and Sizing

#### Step 1: Define Loads

- Tool and payload mass $m$ and center of gravity
- Maximum TCP speed and acceleration
- Process forces (welding cable drag, machining reaction, insertion force)
- Maximum credible impact scenario

#### Step 2: Moment at the Protection Device

For a lateral force $F$ at the TCP with lever arm $L$ from the device's pivot plane:

$$M = F \cdot L$$

Longer tools increase the moment for the same force, so the same device is more sensitive on a long tool than a short one.

#### Step 3: Dynamic Loads

$$F_{dyn} = m \cdot (g + a)$$

for vertical acceleration components, and $F = m \cdot a$ for horizontal accelerations. Include this in the "normal operating load" the device must tolerate without nuisance trips.

#### Step 4: Kinetic Energy at Impact

$$E_k = \tfrac{1}{2} m_{eff} v^2$$

where $m_{eff}$ is the effective moving mass at the TCP and $v$ is the impact speed. The energy must be absorbed by the device's travel, the robot's deceleration, or structural deformation.

#### Step 5: Stopping Distance vs. Available Travel

$$d_{stop} = v \cdot t_{react} + \frac{v^2}{2 a_{dec}}$$

The device's deflection travel $s$ must satisfy $s > d_{stop}$ for the device to absorb the crash without bottoming out. Otherwise the remaining energy passes into the wrist.

#### Step 6: Choose the Trip Threshold

The trip threshold must satisfy:

$$F_{normal} \cdot SF < F_{trip} < F_{damage}$$

where $F_{normal}$ is the maximum normal operating load, $SF$ is a safety factor against nuisance trips, and $F_{damage}$ is the lowest load that damages the weakest protected element (tool structure, wrist rating, or workpiece). [Inference: a safety factor of roughly 1.5 to 2 is a common rule of thumb, not a standard requirement.]

**Example**

A robotic screwdriving tool: tool plus payload mass 3 kg, distance from device to TCP 0.25 m, TCP speed at approach 0.4 m/s, deceleration 4 m/s², reaction time 0.04 s, normal lateral process load 10 N, wrist allowable moment 25 N·m.

- Normal moment: $M_{normal} = 10 \times 0.25 = 2.5$ N·m
- Trip moment target with a factor of 2: $M_{trip} \approx 5$ N·m
- Wrist check: $5 < 25$ N·m, so acceptable.
- Equivalent lateral trip force: $F_{trip} = 5 / 0.25 = 20$ N
- Stopping distance:

$$d_{stop} = 0.4 \times 0.04 + \frac{0.4^2}{2 \times 4} = 0.016 + 0.02 = 0.036\ \text{m}$$

**Output:** About 36 mm of stopping distance. The selected device needs more than 36 mm of usable travel, or the approach speed must be reduced. Halving the speed to 0.2 m/s gives $d_{stop} = 0.008 + 0.005 = 0.013$ m (about 13 mm).

### Torque Limiter Sizing (Rotary Tools)

Set the slip or trip torque above the maximum process torque and below the weakest downstream component:

$$T_{process,max} \cdot SF < T_{set} < T_{weakest}$$

For a motor-driven tool, account for peak (start-up or stall) torque:

$$T_{peak} = T_{motor,stall} \cdot i \cdot \eta$$

where $i$ is the gear ratio and $\eta$ is the drivetrain efficiency.

**Example**

Nut runner with motor stall torque 0.5 N·m, gear ratio 20, efficiency 0.85:

$$T_{peak} = 0.5 \times 20 \times 0.85 = 8.5\ \text{N·m}$$

If the socket and fastener tolerate 6 N·m, the drivetrain can exceed the weakest element on a stall, so a torque limiter set near 5 to 6 N·m (above the process torque) is warranted.

### Electrical and Control Integration

#### Normally Closed Loop

- Wire the trip switch **normally closed** in series with a controller input. A trip, a broken wire, or a disconnected cable all open the loop and register as a fault (fail-safe wiring).
- Verify the input reads active (closed) at rest during commissioning.

#### Signal Handling Options

- **Standard digital input** polled by the program or a background task: simple, with response time dependent on the scan or task cycle.
- **Dedicated collision or external-fault input** on the controller: typically faster and more deterministic.
- **Safety-rated dual-channel input**: required if the signal is part of a safety function. Standard collision sensors are generally equipment-protection devices and **not safety-rated** unless the manufacturer states otherwise [verify against manufacturer documentation].

#### Fault Handling Flow

```mermaid
flowchart TD
    A[Overload Event] --> B[Device Trips / Load Limited]
    B --> C[Controller Detects Signal]
    C --> D[Stop Motion]
    D --> E[Log Event: Pose, Program Line, Time]
    E --> F{Safe to Retract?}
    F -- "Yes" --> G[Retract Along Known-Clear Direction]
    F -- "No" --> H[Hold and Request Operator]
    G --> I{Device Reseated and Loop Closed?}
    I -- "Yes" --> J[Verify Tool Pose / TCP]
    I -- "No" --> H
    J --> K{Pose Valid?}
    K -- "Yes" --> L[Resume from Safe Pose]
    K -- "No" --> H
    H --> M[Manual Inspection and Reset]
    M --> L
```

#### Example Recovery Logic (Generic Pseudocode)

Syntax varies by controller; this is illustrative only.

```plaintext
BACKGROUND_TASK crash_monitor
  WHEN DI_CRASH_LOOP == 0
    STOP_MOTION
    SET_FAULT("Overload / crash device tripped")
    LOG(pose = CURRENT_POSE, line = PROGRAM_LINE, time = NOW)
    IF retry_count < MAX_RETRIES THEN
      RETRACT_ALONG_TOOL_AXIS(distance = 20 mm)
      WAIT UNTIL DI_CRASH_LOOP == 1 TIMEOUT 5 s
      IF DI_CRASH_LOOP == 1 THEN
        retry_count = retry_count + 1
        RUN_TCP_VERIFY_ROUTINE
      ELSE
        REQUEST_MANUAL_RESET
      END IF
    ELSE
      REQUEST_MANUAL_RESET
    END IF
  END WHEN
END
```

**Recovery best practices**

- Do not resume blindly; verify the device is reseated and the tool geometry is intact.
- Retract in a known-clear direction (often along the tool axis) and only when it is safe.
- Limit automatic retries so repeated crashes do not accumulate damage.
- Log every event for root-cause analysis and trend detection.

### Related Tool Changer Considerations

Tool changers carry their own overload limits: the locking mechanism has a rated moment and tensile capacity, and some units integrate sensors that detect unlocked or partially locked states. A crash device is often placed between the changer's tool-side plate and the tool, so that the changer and the robot-side plate remain protected. Verify that the combined stack (changer plus crash device) does not exceed the wrist's allowable moment when the extra length is included.

### Robot-Side Protective Features

- **Joint torque or current limits**: configurable thresholds that stop the robot on excess load
- **Payload identification**: accurate tool data improves the reliability of controller-based detection
- **Soft servo or compliance modes**: reduce stiffness near contact
- **Speed limiting in teach and manual modes**: reduces impact energy during setup
- **Brakes and safe stop categories**: define how the robot decelerates after a detected event

### Application Guidance

| Application | Typical Hazard | Preferred Protection |
| --- | --- | --- |
| Arc / laser welding | Torch striking fixture; wire stick | Resettable collision sensor with NC loop |
| Palletizing / material handling | Gripper hitting misaligned stack | Collision sensor plus part-presence sensing |
| Machine tending | Gripper meeting chuck or vise jaw | Collision sensor plus controlled approach speed |
| Deburring / grinding | Tool digging into part | Compliance head plus force limiting |
| Screwdriving / nut running | Cross-threading; stall | Torque limiter plus torque monitoring |
| Dispensing / sealing | Nozzle contacting part | Light-duty collision sensor |
| Pick and place with vacuum | Suction cup crushed | Axial compliance / spring plunger |
| Assembly / insertion | Jamming during insertion | RCC or F/T-guided compliance |

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Nuisance trips | Threshold too low; high acceleration; long tool; vibration | Raise preload or pressure; reduce acceleration; recompute moment |
| No trip in a crash | Threshold too high; loop bypassed; wiring fault masked | Lower threshold; test loop; remove bypasses |
| Device bottoms out | Travel less than stopping distance | Reduce speed; select longer-travel device; faster stop input |
| Tool position shifts after resets | Worn seats, contamination, bent element | Clean, inspect, replace; re-teach TCP |
| Air-type unit unseats | Pressure loss or fluctuation | Add pressure monitoring, filtering, and stable supply |
| Intermittent fault signal | Damaged cable, connector, or contact | Replace cable; add strain relief |
| Controller detection false alarms | Wrong payload data; friction changes with temperature | Correct tool data; adjust sensitivity [Inference: cause depends on robot model] |
| Shear element fails without warning | Fatigue from repeated sub-trip loads | Re-evaluate sizing; add a sensing element |

### Maintenance and Verification

- Function-test the trip signal in each deflection direction on a defined schedule and after any collision.
- Inspect seating surfaces, balls, pins, and springs for wear and debris.
- Check preload or air pressure settings and record them; spring relaxation and loosened adjusters can shift thresholds [Inference: interval depends on duty cycle and environment].
- Protect against spatter, coolant, and dust using covers or boots where applicable.
- After a severe crash, verify tool geometry, TCP accuracy, and wrist condition, even if the protection device appears intact.
- Keep spare shear elements and replacement seats where single-use parts are used.

### Design Trade-Offs

- **Stiffness vs. sensitivity**: a stiffer device gives better accuracy and higher load capacity but trips at higher loads; a softer one protects better but risks nuisance trips and accuracy loss.
- **Added length and mass**: every protective element adds stack height and weight, reducing payload and increasing moment arms. Update tool data to include them.
- **Reset repeatability**: precision tasks may need TCP re-verification after each trip.
- **Reset vs. sacrificial**: resettable devices minimize downtime; sacrificial elements are cheaper and predictable but require replacement.
- **Hardware vs. software**: physical devices respond at the tool and protect it directly; software methods cover the whole arm but respond after the load reaches the wrist and depend on model accuracy.
- **Cost vs. consequence**: protection cost is typically small compared with wrist gearbox replacement, fixture repair, and downtime.

### Safety and Standards Considerations

- Equipment protection does not substitute for **safeguarding of persons**. Industrial robot safety requirements are addressed in ISO 10218-1 and ISO 10218-2, with collaborative operation guidance in ISO/TS 15066 [verify current editions for your region].
- If an overload or collision signal contributes to a safety function, the required **performance level (PL)** or **SIL** must be assessed per ISO 13849-1 or IEC 62061, and only suitably rated components should be used.
- Machinery safety principles are outlined in ISO 12100 (risk assessment and risk reduction).
- A tool-mounted collision device does not by itself make an application collaborative-compliant; that determination follows a full risk assessment.
- Behavior of individual products (trip thresholds, reset behavior, response times) varies by manufacturer and model; consult the datasheet and validate on the actual installation.

### Implementation Checklist

1. Identify credible crash and overload scenarios for the cell.
2. Compute tool mass, COG, moments, dynamic loads, and impact energy.
3. Select layered protection appropriate to each scenario.
4. Choose devices whose trip points fall between normal loads and damage limits.
5. Verify deflection travel exceeds stopping distance at the worst-case speed.
6. Update TCP and payload data to include the protective devices.
7. Wire NC loops fail-safe and integrate with the correct controller input.
8. Program fault handling, logging, and retry-limited recovery.
9. Commission with functional tests in every direction, then at operating conditions.
10. Document settings and schedule periodic verification.

### Conclusion

Overload and crash protection is best treated as a layered system: process design reduces the likelihood of events, sacrificial and resettable devices at the tool limit transmitted load, controller and sensor-based detection provide coverage and data, and safety-rated functions address human protection separately. Effective protection depends on correct sizing (trip thresholds between normal and damaging loads), adequate deflection travel relative to stopping distance, reliable fail-safe electrical integration, and disciplined recovery, maintenance, and verification practices.

**Related Topics**

- Collision sensors and breakaway clutches
- Remote Center Compliance (RCC) and passive compliance for insertion
- Floating heads and constant-force compliance tooling
- Force/torque sensing and active compliance control
- Tool changer load ratings and integrated overload features
- Torque limiter selection for rotary end-effectors
- Robot-internal collision detection and payload identification
- Stopping distance and speed-limited approach strategies
- Safety-rated integration and risk assessment (ISO 13849-1, ISO 10218)