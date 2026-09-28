## Interaction Between Tool Geometry and Speed-and-Separation Monitoring

### Overview

Speed and Separation Monitoring (SSM) is one of the four collaborative operation methods defined in the current robot safety standard, maintaining a protective separation distance between the robot system and a person that shrinks as the robot slows. Because that protective separation distance must physically encompass the entire moving robot system — not just the robot arm's nominal kinematic envelope — end-effector geometry is a direct and often underappreciated input to SSM calculations. A tool that extends reach, adds width, or changes the system's effective silhouette changes the boundary that separation must be measured against, independent of anything related to contact force or the biomechanical limits governing Power and Force Limiting.

### How SSM Fundamentally Works

SSM continuously monitors the distance between the robot system and any person in the shared workspace, modulating robot speed so that the protective separation distance is always sufficient for the robot to stop (or otherwise become safe) before contact could occur, given its current speed and the person's possible approach speed. As separation decreases, the robot slows; if separation falls below a calculated minimum, the robot stops entirely. This is fundamentally different from PFL: SSM's safety case rests on preventing contact altogether within its zone of operation, whereas PFL's safety case rests on limiting the force/pressure of contact that is allowed to occur.

```mermaid
flowchart TD
    A[Sensor system measures separation distance] --> B[Calculate current protective separation requirement]
    B --> C{Actual separation >= required protective separation?}
    C -- Yes --> D[Robot continues at current or planned speed]
    C -- No, approaching minimum --> E[Reduce robot speed to increase margin]
    C -- No, below minimum --> F[Safety-rated stop]
    D --> G[Continuously re-monitor]
    E --> G
    F --> H[Resume only when separation restored]
    G --> A
```

### Why Tool Geometry Matters to the Separation Calculation

The required protective separation distance calculation fundamentally depends on the physical extent of the moving system, and the 2025 revision provides clearer guidance on minimum protective separation distance calculations specifically because getting this geometric boundary right is central to SSM's validity as a safety method. An end-effector is not a negligible addition to the robot's arm — it is the part of the system most likely to actually reach toward or interact with a person or workpiece, and it directly extends the boundary that separation distance must be measured from.

**Reach Extension**

A longer end-effector (an extended-reach gripper, a tool with a probe or stylus extending well beyond the robot's flange) extends the system's effective envelope beyond what the robot arm's own kinematic reach alone would suggest. The protective separation distance calculation must account for the tool tip's position, not just the flange or wrist position, since it is the tool tip (or any point along the tool's extended structure) that could actually reach a person first.

**Width and Silhouette**

Tools with a wide platen (such as the zoned vacuum platens discussed under layer-picking and multi-item handling grippers) or an asymmetric structure change the system's effective silhouette as it moves through the workspace, which affects both the boundary used for separation-distance sensing and, in some sensing architectures, the ability of the monitoring system to accurately track the tool's actual extent versus a simplified geometric approximation of it.

**Velocity Amplification at the Tool Tip**

Because angular motion at a robot joint translates to linear velocity at the tool tip that scales with distance from the joint, a longer or more extended end-effector can produce a higher velocity at its outermost point for the same joint rotation rate than a shorter, more compact tool would. Since the SSM protective separation calculation depends on the approach speed of the robot system as part of determining the required stopping margin, a tool that increases effective tip velocity for a given robot motion directly increases the required protective separation distance, all else being equal.

### Practical Implications for Tool Design

**Documenting Tool Geometry as an SSM Input**

Tool geometry (reach, width, mounting offset, and the resulting tip velocity envelope across the robot's motion range) needs to be an explicit input to the SSM configuration and validation, not an afterthought applied after the separation-monitoring system is already configured around the bare robot arm. A protective separation calculation performed using only the robot manufacturer's arm geometry, without accounting for the actual mounted tool, will understate the true minimum required separation.

**Reassessment on Tool Change**

Consistent with the broader principle established under risk assessment methodology for collaborative tooling — that the assessment must be repeated whenever the tooling, part, or layout changes — any end-effector change that alters reach, mass distribution, or tip velocity envelope invalidates a previously configured SSM protective separation distance, even if the robot's own programmed path and speed are otherwise unchanged. Swapping to a longer or heavier tool without reconfiguring the SSM system's geometric model is a direct compliance gap: the sensing system may still function, but the separation distance it's enforcing would no longer correspond to a valid safety calculation for the actual system extent.

**Combined Use with PFL at Different Zones**

Most collaborative workcells combine modes: SSM as the primary safeguard when the operator is in the general zone, transitioning to PFL when the operator's hands are within reach of the robot's tool. Tool geometry is directly relevant to where this transition boundary is set — the physical point in space at which "within reach of the robot's tool" begins is defined by the tool's actual extent, not the robot arm's. A longer or wider tool effectively pushes the PFL transition zone boundary further from the robot's base, which in turn affects how much of the workspace operates under SSM's speed-modulated regime versus PFL's contact-permitted regime.

### Sensing Technology Considerations

SSM systems rely on sensing technologies (safety-rated laser scanners, 3D time-of-flight or vision-based area sensors, capacitive proximity sensing) to measure actual separation distance in real time. Tool geometry interacts with sensing system performance in several ways:

- **Occlusion from tool structure** — a large or oddly shaped end-effector can create sensor blind spots or shadow zones behind itself relative to certain sensor mounting positions, particularly relevant for tools with a wide platen (see palletizing and depalletizing end-effector configurations) that could block a floor-mounted or side-mounted scanner's view of a person approaching from a particular angle.
- **False detection from tool motion** — a large, actively moving tool can itself be misinterpreted by certain sensing modalities as a person or obstruction if the sensing system isn't correctly configured to distinguish the robot system's own geometry (including the tool) from external objects, which is why the monitored system's known geometry, tool included, must typically be registered with the safety sensing system rather than left for the sensor to infer generically.
- **Sensor coverage of the tool's own extended envelope** — where reach extension pushes the tool tip into areas the base sensing layout wasn't originally designed to cover, additional sensor coverage or repositioning may be required specifically because of the tool, not because of any change to the robot arm itself.

### Speed Reduction as a Design Lever Interacting with Tool Choice

Because required protective separation distance scales with system speed, and because a heavier or more extended tool may already be constraining speed via the PFL biomechanical limits discussed under pain-threshold data and quasi-static versus transient contact limits, tool designers face a compounding consideration: a heavy, extended-reach tool can simultaneously push down the maximum PFL-compliant speed (due to increased reflected mass and pressure/force at contact) and push up the required SSM protective separation distance (due to increased reach and potentially increased tip velocity for a given joint rate) — meaning tool mass and geometry decisions affect throughput through two independent collaborative-safety pathways simultaneously, not just one.

```plaintext
FUNCTION assess_tool_geometry_ssm_impact(tool_reach, tool_width, tool_mass, robot_joint_rates):
    tip_velocity_envelope = compute_max_tip_velocity(tool_reach, robot_joint_rates)
    protective_separation = calculate_ssm_separation(tip_velocity_envelope, sensing_system_response_time)

    pfl_max_speed = calculate_pfl_speed_limit(tool_mass, contact_geometry, applicable_biomechanical_limits)

    IF protective_separation > available_cell_clearance:
        flag_layout_conflict("insufficient space for required SSM separation")

    IF pfl_max_speed < required_throughput_speed:
        flag_throughput_conflict("tool mass/geometry constrains PFL speed below target")

    RETURN protective_separation, pfl_max_speed, conflicts_identified
```

### Common Interaction Failure Modes

- **Configuring SSM around the bare robot arm, not the mounted tool** — using the robot manufacturer's default kinematic envelope for separation calculations without incorporating the actual end-effector's reach and geometry, understating the true required separation distance.
- **Failing to reassess SSM configuration after a tool change** — treating SSM protective separation as a fixed, one-time robot-level setting rather than an application-specific calculation that depends on whatever tool is currently mounted, in direct tension with the standard's requirement to reassess on any tooling change.
- **Sensor blind spots created by tool silhouette** — a wide or asymmetric tool creating an occlusion zone in the separation-sensing coverage that isn't caught until after deployment, discovered only when a person approaches from the specific angle the tool happens to shadow.
- **Treating SSM and PFL speed constraints as independent when tool changes affect both** — optimizing a tool design against one collaborative method's constraint (say, minimizing mass for PFL) without checking whether the same change (which might involve extending reach to reduce mass elsewhere) pushes the SSM separation requirement in an unfavorable direction, missing that both pathways need joint consideration.

### Selection and Design Criteria

- **Compact, short-reach end-effectors** → generally simpler SSM configuration, smaller tip-velocity amplification at a given joint rate, easier to fit within constrained cell layouts.
- **Extended-reach or wide-platen tooling** (layer-pick tools, long probes, wide vacuum arrays) → requires explicit, tool-specific SSM separation recalculation; verify available cell clearance can actually accommodate the resulting protective separation distance before committing to the tool geometry.
- **High-throughput applications where cell footprint is constrained** → evaluate whether tool geometry changes could be made specifically to reduce required SSM separation (shorter reach, narrower profile) as a throughput lever independent of the PFL mass-reduction lever.
- **Tools with irregular or asymmetric silhouettes** → verify sensing system coverage explicitly accounts for potential occlusion zones created by the tool shape, not just the robot arm's motion envelope.

**Related Topics**

- ISO 10218 and ISO/TS 15066 requirements for tooling (standards framework defining SSM as a collaborative method)
- Risk assessment methodology for collaborative tooling (reassessment triggers applicable to SSM configuration)
- Pain-threshold data and quasi-static versus transient contact limits (the complementary PFL constraint tool geometry also affects)
- Safety-rated sensing technologies (laser scanners, 3D area sensors) for separation monitoring
- Palletizing and depalletizing end-effector configurations (example of wide/extended tool geometry relevant to SSM)
- Collaborative workcell layout planning and clearance requirements