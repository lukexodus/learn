## Screwdriving and Nutrunner End-Effectors


### Overview

Screwdriving and nutrunner end-effectors are robot-mounted tools that **install threaded fasteners** (screws, bolts, nuts, studs) under controlled torque, angle, and speed. They combine a powered drive (electric, pneumatic, or hydraulic), a torque and angle transducer, a fastener-handling subsystem (feeding, presenting, holding), and a compliant, sensed interface to the robot flange.

| Aspect | Screwdriving End-Effector | Nutrunner End-Effector |
| --- | --- | --- |
| Typical fasteners | Small machine screws, self-tapping screws, thread-forming screws, wood or plastic screws (roughly M1–M8) | Hex-head bolts and nuts, flange bolts, studs (roughly M6 and larger, up to very large sizes) |
| Torque range | Fractions of 1 N·m up to about 20–30 N·m | Several N·m up to hundreds or thousands of N·m |
| Drive tooling | Bits (Phillips, Torx, hex, slotted) | Sockets (hex, bi-hex, spline), tube sockets |
| Fastener supply | Blow feed, vacuum pickup, strip or tape feed, bowl feeder | Pick-and-place, manual loading, magazine, pre-assembled bolts |
| Reaction handling | Usually absorbed by the robot or part fixture | Often needs a reaction arm, torque reaction bar, or multi-spindle fixture |
| Typical use | Electronics, appliances, consumer goods, interior trim | Automotive powertrain, chassis, wheels, wind-turbine and heavy-equipment assembly |

The boundary between the two categories is not sharp. Many industrial tools are sold as "fastening tools" and are applied across both ranges, with the difference being mostly torque capacity and tool geometry.

### Core Process Concepts

A threaded joint is tightened to create **clamp force** (preload) between joined parts. Torque is only a proxy for preload, because most of the applied torque is consumed by friction.

#### Torque, friction, and preload

For a standard threaded fastener, the approximate relationship between tightening torque and preload is the **short-form torque equation**:

$$T = K\,D\,F$$

where $T$ is torque, $D$ is nominal diameter, $F$ is preload (clamp force), and $K$ is the nut factor (a dimensionless coefficient that lumps thread friction, bearing-face friction, and thread geometry). Typical $K$ values for dry steel are often cited in the range of roughly 0.15 to 0.25, but the actual value varies with coatings, lubrication, surface finish, and reuse [Inference: ranges are indicative and must be verified per joint].

A more detailed breakdown divides torque into three parts:

$$T = T_{pitch} + T_{thread} + T_{bearing}$$

- $T_{pitch}$: torque that creates preload (typically about 10% of the total)
- $T_{thread}$: torque consumed by thread friction (typically about 40%)
- $T_{bearing}$: torque consumed by friction under the head or nut face (typically about 50%)

These shares are approximations commonly quoted for standard joints, and they change with friction conditions. Small changes in friction therefore produce large scatter in preload when torque alone is controlled.

#### Joint stiffness and joint type

- **Hard joint**: Stiff, metal-to-metal, with little compliance. Torque rises steeply near the end of tightening, so the final stage happens in a very small angle (for example, a few degrees).
- **Soft joint**: Gaskets, plastics, or washers that compress. Torque rises slowly and over a larger angle, so torque-only strategies can undershoot or overshoot.

Joint type affects the choice of control strategy, tool speed, and the shutoff accuracy needed.

#### Tightening phases

A typical tightening cycle has distinct phases:

1. **Approach / seating search**: Run the fastener down at free-running speed until the thread engages.
2. **Free-run (prevailing) phase**: Thread engagement before the head contacts the surface.
3. **Snug / threshold point**: A defined low torque indicating the head or nut is seated.
4. **Final tightening**: Controlled torque and/or angle to reach target preload.
5. **Shutoff and verification**: Stop the drive, record torque and angle, and judge OK or NOK.

### Tightening Strategies

| Strategy | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| **Torque control** | Tighten to a target torque, then stop | Simple, widely accepted, easy to audit | Preload scatter from friction variation (often a wide spread) |
| **Torque + angle monitoring** | Tighten to torque, check that angle falls within a window | Detects cross-threading, missing washers, stripped threads | Does not itself improve preload accuracy |
| **Angle control (torque-to-angle)** | Seat at a snug torque, then rotate through a fixed angle | Better preload consistency when friction varies | Needs a well-defined snug point; joint stiffness must be consistent |
| **Yield-point control** | Stop when the torque-angle gradient drops (fastener yields) | High preload utilization; low scatter | Fasteners are stressed into plasticity; often single-use; design must permit it |
| **Gradient / slope monitoring** | Watch the slope of torque vs. angle for anomalies | Good for detecting joint anomalies | Requires tuning and good signal quality |
| **Pulse / impact tightening** | Hydraulic or mechanical pulses deliver torque | Low reaction torque on the operator or robot | Less precise; harder to audit torque and angle |

The torque-angle signature of a good joint is a distinctive curve. The diagram below shows typical stages.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" role="img" aria-label="Torque-angle signature of a tightening cycle (svg_diagram)">
<title>Torque-Angle Signature of a Tightening Cycle (svg_diagram)</title>
<rect x="0" y="0" width="640" height="340" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222">Torque-Angle Signature of a Tightening Cycle (svg_diagram)</text>

<line x1="70" y1="290" x2="600" y2="290" stroke="#333" stroke-width="2" />
<line x1="70" y1="290" x2="70" y2="50" stroke="#333" stroke-width="2" />
<text x="335" y="324" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Rotation angle</text>
<text x="22" y="170" font-family="sans-serif" font-size="12" fill="#222" transform="rotate(-90 22 170)">Torque</text>

<polyline points="70,285 160,282 200,270 230,255 400,120 470,100 520,98" fill="none" stroke="#c0392b" stroke-width="3" />

<line x1="70" y1="255" x2="230" y2="255" stroke="#2980b9" stroke-width="1.5" stroke-dasharray="5,4" />
<circle cx="230" cy="255" r="5" fill="#2980b9" />
<text x="240" y="272" font-family="sans-serif" font-size="11" fill="#2980b9">Snug / threshold torque</text>

<line x1="70" y1="120" x2="400" y2="120" stroke="#27ae60" stroke-width="1.5" stroke-dasharray="5,4" />
<circle cx="400" cy="120" r="5" fill="#27ae60" />
<text x="408" y="142" font-family="sans-serif" font-size="11" fill="#27ae60">Target torque / shutoff</text>

<text x="100" y="305" font-family="sans-serif" font-size="11" fill="#555">Free run</text>
<text x="270" y="305" font-family="sans-serif" font-size="11" fill="#555">Tightening (preload builds)</text>
<text x="470" y="85" font-family="sans-serif" font-size="11" fill="#8e44ad">Yield region</text>

<line x1="230" y1="60" x2="230" y2="290" stroke="#7f8c8d" stroke-width="1" stroke-dasharray="2,3" />
<line x1="400" y1="60" x2="400" y2="290" stroke="#7f8c8d" stroke-width="1" stroke-dasharray="2,3" />
<text x="315" y="75" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">Monitored angle window</text>
</svg>

### End-Effector Architecture

A robotic fastening end-effector integrates several subsystems on a common frame.

**Core subsystems**

1. **Mounting interface**: Adapter to the robot flange (ISO 9409-1), often with a quick-changer for multi-tool cells. TCP is defined at the bit tip or socket face.
2. **Spindle and drive**: The motor and gearbox that produce torque. Electric servo spindles dominate modern installations; pneumatic and hydraulic tools remain in specific niches.
3. **Torque and angle transducers**: Measure output torque (strain-gauge or motor-current-based) and angle (encoder or resolver).
4. **Bit or socket holder**: Magnetic, spring-loaded, or retention-pin holders with a quick-change mechanism.
5. **Fastener presentation**: Feeders, pick-up heads, or vacuum bit holders that deliver a fastener to the tool.
6. **Axial compliance (Z-compensation)**: A spring-loaded or pneumatic slide that absorbs the axial position error and applies a controlled pushing force.
7. **Lateral compliance** (optional): A floating mount or remote-center-compliance (RCC) device for alignment of the bit and screw head.
8. **Sensors**: Presence sensors for fasteners, depth or stroke sensors, vision or laser sensors for hole location, and force sensors for press-on force.
9. **Controller interface**: Fieldbus (e.g., EtherNet/IP, PROFINET, EtherCAT) or I/O connection to the tightening controller and robot controller.

```mermaid
flowchart TD
    R[Robot Controller] <--> F[Fieldbus / I/O]
    F <--> T[Tightening Controller]
    T --> M[Spindle Motor + Gearbox]
    M --> X[Torque / Angle Transducer]
    X --> T
    M --> B[Bit or Socket Holder]
    B --> S[Fastener]
    FD[Fastener Feeder] --> P[Presentation Head]
    P --> B
    C[Z-Compliance Slide] --> M
    RF[Robot Flange / Quick-Changer] --> C
    V[Vision / Position Sensor] --> R
    PS[Presence + Depth Sensors] --> T
    T --> D[(Data Logging / MES)]
```

### Drive Technologies

| Drive type | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| **Electric (DC brushless / servo)** | Motor with reduction gearbox and integrated sensing | Precise torque and angle control, data-rich, clean, programmable | Higher cost; heat limits duty cycle at high torque |
| **Pneumatic** | Air motor with clutch or stall shutoff | Light, simple, intrinsically safe in some environments | Poor torque accuracy, little data, air consumption |
| **Hydraulic** | Hydraulic motor or pulse unit | Very high torque density | Complexity, leak risk, maintenance |
| **Pulse / impact** | Intermittent torque delivery | Low reaction | Reduced precision |

**Spindle torque sensing**

- **Transducer-based**: A strain-gauge torque cell in the output shaft gives direct measurement and typically higher accuracy.
- **Current-based (sensorless)**: Torque is estimated from motor current. It is lower in cost but is affected by gearbox efficiency and friction, so it is less accurate, especially at low torque.

**Gearbox considerations**: Planetary reducers are common. Higher reduction increases torque and reduces speed. Backlash and efficiency affect angle and torque accuracy. For very high torque, additional stages and reaction mechanisms are required.

### Torque Reaction Management

When a tool tightens a fastener, an equal and opposite **reaction torque** acts on the tool body. For small screwdriving tools it is absorbed by the robot's wrist and joints. For nutrunners it can be significant and must be handled deliberately.

- **Robot-absorbed reaction**: Appropriate when reaction torque is a small fraction of the wrist's rated torque. Check the manufacturer's rated wrist moment and dynamic limits.
- **Reaction arm / bar**: A rigid arm that braces against a fixed surface or part feature, so reaction loads bypass the robot.
- **Reaction plate or fixture**: Reaction is transmitted to the workstation or part fixture.
- **Torque-reaction compensating devices**: Gearbox-side or multi-spindle assemblies that cancel torque internally.
- **Counter-rotation designs**: Twin-spindle or counter-rotating mechanisms in specialized tools.

If reaction torque exceeds what the robot can safely hold, the result can be wrist deflection, positional error, faults, or damage. Always size against the robot's published wrist load limits, including dynamic loads, and verify with the manufacturer.

### Fastener Feeding and Presentation

The fastener must arrive at the bit or socket reliably, aligned, and at the right moment.

| Method | How it works | Typical use |
| --- | --- | --- |
| **Blow feed** | Screws are separated and blown through a tube to the tool nose | Small and medium screws, high speed |
| **Vacuum pickup** | The bit or a nose piece holds the screw by suction | Screws that need precise positioning, electronics |
| **Magnetic bit holder** | A magnet holds a steel screw on the bit | Simple pick-up from a presenter |
| **Strip / tape feed** | Screws are collated on a plastic or paper strip | Compact tools, collated screws |
| **Bowl and linear feeders** | Vibratory orientation and track | High-volume small-fastener supply |
| **Pick-and-place from tray or magazine** | The robot picks a fastener, then drives it | Larger bolts and nuts |
| **Pre-assembled (captive) fasteners** | Screw and washer arrive as a unit | Reduces missing-part errors |

**Common feeding challenges**

- Jamming in tubes (burrs, oil, mixed lots)
- Screw tilt on the bit tip ("cocked screw")
- Static cling with small plastic or light parts
- Part variation (dimensional spread across suppliers)

Mitigations include presence sensors at the nozzle, retry logic, vibration or air-jet clearing, and supplier-controlled fastener quality.

### Process Compensation and Alignment

Robot positioning accuracy and part variation mean the bit rarely lands perfectly on the screw or hole.

- **Axial compliance**: A spring or pneumatic cylinder keeps constant press-on force and accommodates height variation. The tool typically advances while monitoring stroke.
- **Lateral compliance / floating head**: Helps the bit self-center in the screw recess, or the screw self-center in the hole.
- **Chamfered or lead-in features**: On bits, nosepieces, and sockets.
- **Vision guidance**: Cameras locate holes or screw heads, correcting the robot path. 2D vision is common for planar parts, and 3D sensors help with complex geometry.
- **Force-controlled search**: Spiral or wiggle search patterns while pressing lightly, until the thread or hole is found.
- **Reverse-start (anti-cross-thread) strategy**: Rotate counter-clockwise slightly until the thread start "clicks", then drive forward. This reduces cross-threading in many applications.

### Control and Programming

A **tightening controller** (sometimes integrated in the tool or in a separate cabinet) executes the programmed strategy and communicates with the robot.

**Typical parameters in a tightening program**

| Parameter | Purpose |
| --- | --- |
| Free-run speed | Speed of the initial run-down |
| Final speed | Slower speed near the target, to improve accuracy |
| Threshold / snug torque | Point where angle counting begins |
| Target torque | Final tightening torque |
| Min / max torque | Acceptance window |
| Min / max angle | Acceptance window to detect abnormal joints |
| Max time | Cycle timeout to catch stuck or cross-threaded fasteners |
| Ramp / soft-start | Controls acceleration |
| Reverse / loosen settings | For re-run or retry |

**Robot-tool sequence for a single fastener**

1. Move to approach point above the fastener location.
2. Check presence (fastener, hole, part).
3. Descend with Z-compliance, applying controlled press force.
4. Start the tightening program (free-run, then final tightening).
5. Evaluate torque/angle result: OK or NOK.
6. Retract. If NOK, trigger the retry or reject logic.

#### Example: Pseudocode for Robot-Tool Coordination

The following Python-style sketch shows the high-level coordination logic. It is a simplified model for illustration. Actual implementations use the specific robot and tightening-controller APIs.

```python
from dataclasses import dataclass
from enum import Enum

class Result(Enum):
    OK = "OK"
    NOK_TORQUE = "NOK_TORQUE"
    NOK_ANGLE = "NOK_ANGLE"
    NOK_TIMEOUT = "NOK_TIMEOUT"
    NOK_NO_FASTENER = "NOK_NO_FASTENER"

@dataclass
class TightenProgram:
    snug_nm: float
    target_nm: float
    torque_min_nm: float
    torque_max_nm: float
    angle_min_deg: float
    angle_max_deg: float
    timeout_s: float

def fasten_one(robot, tool, feeder, pos, prog: TightenProgram, max_retries=1):
    for attempt in range(max_retries + 1):
        if not feeder.present_fastener(tool):
            return Result.NOK_NO_FASTENER

        robot.move_linear(pos.approach)                # above the joint
        robot.move_linear(pos.contact, speed="slow")   # slow descent
        tool.enable_press_force(on=True)               # axial compliance engaged

        tool.start_program(prog)
        data = tool.wait_for_result(timeout=prog.timeout_s)

        robot.move_linear(pos.retract)
        tool.enable_press_force(on=False)

        if data.timeout:
            result = Result.NOK_TIMEOUT
        elif not (prog.torque_min_nm <= data.final_torque_nm <= prog.torque_max_nm):
            result = Result.NOK_TORQUE
        elif not (prog.angle_min_deg <= data.angle_deg <= prog.angle_max_deg):
            result = Result.NOK_ANGLE
        else:
            return Result.OK

        # Retry strategy: back out, re-present, and try again
        if attempt < max_retries:
            tool.reverse_to_clear()
            continue
        return result
```

**Cycle-time considerations**

- Fast approach and retract, with slow-down only near contact.
- Overlap feeding with robot motion (feed the next screw during travel).
- Multi-spindle heads reduce cycle time when many fasteners are placed in a pattern, at the cost of flexibility.

### Multi-Spindle and Special Configurations

- **Multi-spindle heads**: Several spindles driven simultaneously for patterns such as wheel nuts or cylinder-head bolts. Pitch may be fixed or adjustable. Spindles can be run in parallel or in a sequenced pattern.
- **Dual-tool or turret end-effectors**: Two or more tools (for example, a screwdriver and a nutrunner, or a screwdriver plus a dispenser) on one robot.
- **Tool changers**: Allow different bit sizes, torque ranges, or tool families. Add dwell time and mechanical complexity.
- **Collaborative-robot (cobot) screwdriving**: Lighter electric tools with force and speed limits. Payload, reaction torque, and safety certification must match the cobot. Handle the pinch hazard at the tool and the fastener.
- **Cordless tools with a robot adapter**: Possible for low-volume work, but data traceability and process control are limited.

**Bolting sequence and pattern**

For multi-bolt joints (flanges, covers, wheels), the **tightening sequence** matters. Common practices include:

- Star or crisscross pattern for circular flanges
- Multiple passes to the final torque (for example, 30%, 60%, then 100%)
- A final check pass

The sequence and pass percentages come from the joint design or governing specification. They are not universal.

### Bits, Sockets, and Consumables

| Item | Considerations |
| --- | --- |
| **Bit type** | Match the recess (Phillips, Pozidriv, Torx, hex, etc.). Torx and similar lobular drives usually give better engagement and less cam-out. |
| **Bit material and coating** | Tool steel with hardening and optional coatings. Quality affects life. |
| **Bit length and retention** | Long bits flex; short bits limit reach. Use retention features suited to the tool. |
| **Socket type** | Hex or bi-hex, six-point preferred for high torque. Impact-rated sockets for pulse tools. |
| **Magnet / holding** | Helps keep fasteners seated but can attract chips. |
| **Wear life** | Bits and sockets are consumables. Track usage count and replace on schedule. |

Worn bits cause cam-out, damaged fasteners, and torque scatter. Count cycles per bit and set replacement thresholds based on measured wear data for the application.

### Quality Monitoring and Traceability

Every tightening can be logged with:

- Final torque, angle, and time
- Torque-angle trace (full curve)
- Program ID, spindle ID, and tool serial number
- Part serial number and joint position
- OK / NOK status and failure reason
- Timestamp and operator or station ID

**Common statistical metrics**

$$C_{pk} = \min\!\left(\frac{USL-\mu}{3\sigma},\ \frac{\mu-LSL}{3\sigma}\right)$$

where $USL$ and $LSL$ are upper and lower specification limits, $\mu$ is the process mean, and $\sigma$ is the standard deviation. Capability indices are used to demonstrate that a fastening station meets requirements. Required values depend on the customer or industry (for example, 1.33 or higher is common in automotive contexts [Unverified: threshold varies by customer specification]).

**Fault signatures in torque-angle curves**

| Observation | Likely cause |
| --- | --- |
| Torque rises too early (short angle) | Cross-threading, debris, wrong or oversized fastener |
| Torque never reaches target within angle limit | Stripped thread, missing or oversized washer, wrong fastener length |
| Angle too long before snug | Missing part, loose fit, wrong joint stack |
| Sudden torque drop | Thread strip, fastener fracture, material yield |
| High and unstable free-run torque | Contaminated thread, damaged thread, wrong lubricant |
| Excessive scatter across cycles | Friction variation, worn bit, unstable press force |

**Calibration and verification**

- Verify tools with a reference torque transducer on a defined schedule.
- Use machine-capability studies (such as those based on VDI/VDE 2645 or ISO 5393 for rotary tools; verify the current revision) to validate tool performance.
- Re-verify after repairs, crashes, and tool changes.

### Safety Considerations

- **Pinch and entanglement**: The rotating bit, socket, and fastener are hazards, as are the motion of the tool and the robot. Use guarding, safety-rated sensors, and light curtains per the risk assessment.
- **Reaction torque and kickback**: Unexpected loads on the robot or the part can cause sudden motion. Include stall detection and current limits.
- **Ejected fasteners**: Blow-feed systems and loose fasteners can be projectiles. Use shielding and positive hold.
- **Electrical safety**: High-power spindles and drives require proper grounding and shielding for noise immunity.
- **Compressed-air hazards**: For pneumatic tools and blow feeds, use rated components and exhaust controls.
- **Cobot applications**: Even with force limiting, the tool and fastener may create hazards. Evaluate per ISO 10218 and ISO/TS 15066 (verify current revisions).
- **Lockout / tagout**: Required before servicing.

Requirements vary by jurisdiction and application, so confirm with the applicable machinery-safety regulations.

### Troubleshooting

| Symptom | Likely causes | Checks and fixes |
| --- | --- | --- |
| Cross-threaded fasteners | Misalignment, excessive press force, tilted screw | Improve alignment, reduce press force, add reverse-start, check feeder orientation |
| Cam-out / bit slipping | Worn bit, wrong bit type, insufficient press force | Replace bit, match recess, increase axial force |
| Frequent NOK torque low | Stripped thread, missing washer, soft joint | Check part tolerances, adjust strategy, use angle monitoring |
| Screw not picked up | Feeder jam, vacuum leak, magnet contamination | Clean nozzle, check air supply, check screw supply |
| Screw drops from bit | Weak retention, vibration, wrong approach angle | Adjust vacuum or magnet, slow the approach, change the holder |
| Inconsistent torque reading | Sensor drift, loose mounting, cable noise | Recalibrate, check mounting and shielding |
| Robot wrist alarms during tightening | Reaction torque too high | Add a reaction arm, lower the speed or torque, check the robot's limits |
| Long cycle time | Slow feed or approach, sequential rather than parallel operations | Overlap tasks, use multi-spindle, optimize path |
| Stripped plastic bosses | Excess torque or speed, wrong screw type | Reduce final speed and torque, use plastic-specific thread-forming screws |

### Design and Selection Checklist

1. **Define the joint**: Fastener type, size, material, thread, coating, and lubrication condition.
2. **Specify the torque and angle window**: From the joint design, with preload and safety margins.
3. **Choose the tightening strategy**: Torque, torque-angle, or yield-based, according to joint stiffness and criticality.
4. **Select the drive**: Electric spindle sized with margin for peak torque and duty cycle.
5. **Evaluate the reaction**: Compare reaction torque to the robot's wrist limits and decide on a reaction arm.
6. **Plan fastener feeding**: Match fastener size and volume to blow, vacuum, strip, or pick-and-place.
7. **Add compliance and sensing**: Axial and lateral compliance, presence sensors, and vision as needed.
8. **Integrate controls**: Fieldbus, safety interlocks, and data logging.
9. **Plan maintenance**: Bit life, calibration, and spare parts.
10. **Validate**: Capability study, torque-angle trace review, and audit against the governing quality standard.

### Key Points

- Torque is an indirect measure of preload. Friction dominates, so torque alone gives scattered clamp force, and torque-plus-angle monitoring improves detection of defects.
- Match the strategy to the joint: hard joints need accurate shutoff, soft joints need angle monitoring or angle control.
- Screwdriving tools work in the low-torque range and are usually absorbed by the robot, while nutrunners work in higher ranges and typically require reaction management.
- Fastener feeding and presentation are as important as the drive itself, and are a frequent source of downtime.
- Axial and lateral compliance, vision, and search strategies compensate for robot and part variation.
- Logging full torque-angle curves enables fault diagnosis and traceability.
- Bits and sockets are wear items that need scheduled replacement.

### Conclusion

A screwdriving or nutrunner end-effector is a tightly integrated mechatronic system: drive, sensing, feeding, compliance, and control must all be sized for the specific joint and the specific robot. Reliable fastening comes from matching the tightening strategy to the joint behavior, managing reaction loads, presenting fasteners consistently, and monitoring every cycle through torque-angle data. All numerical values in this reference are indicative starting points and must be validated against the joint design, the robot's specifications, and the governing standards for the application.

### Next Steps

**Related Topics**

- Torque-angle signature analysis and fault classification
- Tightening controller programming and fieldbus integration
- Fastener feeder design (blow feed, vacuum, strip systems)
- Torque reaction arms and multi-spindle head design
- Joint design and preload calculation (VDI 2230)
- Vision-guided fastening and hole localization
- Cobot-compatible screwdriving tools and safety
- Capability studies for fastening stations (Cpk, VDI/VDE 2645)
- Self-tapping, thread-forming, and flow-drill screw processes
- Tool changers and multi-tool end-effector design