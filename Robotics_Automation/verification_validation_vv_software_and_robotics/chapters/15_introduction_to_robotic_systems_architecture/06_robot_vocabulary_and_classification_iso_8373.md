## Robot Vocabulary and Classification (ISO 8373)

### Overview

ISO 8373 is the international standard defining vocabulary for terms used in the field of robotics, providing standardized definitions for "robot," "robot system," and related concepts to ensure consistent terminology across manufacturing, service, and personal-care robotics domains. For Verification & Validation (V&V), this vocabulary matters directly: safety and performance standards (such as ISO 10218 for industrial robots and ISO 13482 for personal-care robots) build their requirements on top of ISO 8373's definitions, so ambiguity in how a term is applied to a given system can propagate into ambiguity about which safety requirements actually apply.

[Unverified] The following reflects the general structure and commonly cited definitions of ISO 8373 as referenced in secondary robotics literature and related ISO standards; the authoritative source is the published standard text itself, which is a paid document not reproducible here, so specific clause numbers and exact wording should be verified against the current official edition before being used as a compliance reference.

### Core Definition of "Robot"

ISO 8373 defines a **robot** as an actuated mechanism programmable in two or more axes with a degree of autonomy, moving within its environment to perform intended tasks. Three elements are generally emphasized in this definition:

- **Programmability**: the robot's motion or behavior can be programmed, distinguishing it from a fixed-function machine.
- **Multiple axes**: at least two independently controllable degrees of freedom.
- **Degree of autonomy**: the ability to perform intended tasks based on current state and sensing, without continuous human intervention — though the degree of autonomy can range from teleoperated to fully autonomous.

**Key Points**

- "Degree of autonomy" is a spectrum, not a binary — a teleoperated device with some autonomous safety behaviors (e.g., automatic obstacle stopping) may still meet the definition depending on the specific autonomy threshold applied.
- This definition deliberately excludes simple, non-programmable automated mechanisms (e.g., a fixed cam-driven mechanism), which is a relevant distinction when determining whether robotics-specific safety standards apply to a given piece of automation.

### Robot System vs. Robot

ISO 8373 distinguishes the **robot** itself (the mechanical/actuated device) from the broader **robot system**, which includes the robot, end-effector(s), and any additional devices, sensors, or software necessary for the robot to perform its task.

```mermaid
flowchart TD
    subgraph RoboticSystem["Robot System"]
        subgraph Robot["Robot"]
            MANIP[Manipulator / Mobile Platform]
            CTRL[Controller]
        end
        EE[End Effector]
        EXT_SENS[External Sensors]
        SAFETY[Safety Devices]
    end
    RoboticSystem --> TASK[Intended Task]
```

**V&V Implication**: Scoping a validation effort correctly requires knowing whether the requirement under test applies to the robot alone (e.g., joint-level positioning accuracy) or to the robot system as a whole (e.g., end-to-end task success rate including the end-effector and external sensing).

### Major Classification Categories

ISO 8373 and related standards generally classify robots along several axes:

**By Application Domain**

- **Industrial robot**: automatically controlled, reprogrammable, multipurpose manipulator, programmable in three or more axes, used in industrial automation applications — governed primarily by ISO 10218 (safety requirements) and ISO/TS 15066 (collaborative operation).
- **Service robot**: performs useful tasks for humans or equipment, excluding industrial automation applications — further subdivided into:
  - **Personal care robot**: interacts directly with humans for non-commercial tasks (e.g., mobility assistance, physical assistant robots) — governed by ISO 13482.
  - **Professional service robot**: used for commercial tasks by trained operators (e.g., inspection robots, logistics robots).

**By Mobility**

- **Fixed robot**: base is stationary (typical of industrial manipulators).
- **Mobile robot**: capable of locomotion within its environment (wheeled, legged, tracked, aerial, or aquatic).

**By Control Mode**

- **Autonomous robot**: operates without human control for an extended period.
- **Teleoperated robot**: controlled remotely by a human operator, with the robot itself potentially executing some local autonomous behaviors (e.g., collision avoidance).

### Collaborative Robots (Cobots)

A **collaborative robot** (as characterized in ISO/TS 15066, which extends ISO 10218's collaborative operation concept) is designed for direct interaction with a human within a shared workspace. ISO/TS 15066 defines four collaborative operation types:

| Mode | Description |
| --- | --- |
| Safety-rated monitored stop | Robot stops completely when a human enters the collaborative workspace |
| Hand guiding | Human directly guides the robot's motion via a hand-operated device |
| Speed and separation monitoring | Robot speed is dynamically reduced as separation distance from a human decreases |
| Power and force limiting | Robot is inherently limited (by design or control) in the force/pressure it can exert on contact |

[Inference] The classification of a given robot as "collaborative" is not a fixed hardware property but depends on the specific operating mode and risk assessment for the application, meaning the same physical robot could be classified as collaborative or non-collaborative depending on how it is deployed and controlled.

### Terminology Precision and V&V Traceability

**Example**

Consider a mobile inspection robot deployed in a facility, teleoperated for navigation but with autonomous obstacle avoidance:

- It qualifies as a **service robot** (non-industrial application) → likely a **professional service robot** (operated by trained facility staff).
- It is a **mobile robot** by locomotion classification.
- Its control mode is a hybrid of **teleoperated** (navigation) and **autonomous** (obstacle avoidance subsystem) — a V&V test plan should therefore separately validate the teleoperation link (latency, command integrity) and the autonomous safety behavior (obstacle detection reliability), since they fall under different failure-mode categories despite being one physical robot.

**Conclusion**

Correct classification against ISO 8373's vocabulary is not merely administrative — it determines which downstream safety and performance standards apply, which in turn determines the specific V&V test requirements (e.g., ISO/TS 15066 force-limiting verification only applies if the robot is deployed in a power-and-force-limiting collaborative mode). Misclassification risks either applying insufficient safety validation or over-engineering V&V effort against standards that do not actually apply to the deployed configuration.

**Next Steps**

- ISO 10218: Safety Requirements for Industrial Robots
- ISO/TS 15066: Collaborative Robot Safety Requirements
- ISO 13482: Safety Requirements for Personal Care Robots
- Risk Assessment Methodologies for Robotic Systems (ISO 12100)
- Traceability Between Standards Vocabulary and V&V Test Requirements