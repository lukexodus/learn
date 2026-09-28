## Risk Assessment for Human-Robot Shared Workspaces


### Overview

Risk assessment for human-robot shared workspaces is the structured, standards-driven process by which manufacturers, integrators, and operating entities identify hazards, estimate and evaluate risk, and select and validate protective measures for a robotic application involving human proximity or direct interaction. Unlike traditional caged industrial robot risk assessment, which primarily addresses hazards during rare intended human access (e.g., maintenance), shared-workspace risk assessment must address hazards arising from routine, intended, ongoing human presence within the robot's operational envelope. This process is the practical mechanism through which the interaction-mode taxonomy, safety standards, and ergonomic principles discussed elsewhere in this chapter are translated into a validated, deployable system.

### The General Risk Assessment Process

Risk assessment for collaborative robotics follows the general iterative risk-reduction methodology established in machinery safety standards (notably ISO 12100, the foundational machinery safety risk assessment standard), adapted for the specific collaborative context defined in ISO 10218 and its integrated collaborative-operation provisions.

```mermaid
flowchart TD
    A[Determine Limits of<br/>the Robot System] --> B[Identify Hazards]
    B --> C[Estimate Risk for<br/>Each Hazard]
    C --> D[Evaluate Risk:<br/>Is it Acceptable?]
    D -- No --> E[Select and Apply<br/>Risk Reduction Measures]
    E --> C
    D -- Yes --> F[Document and Validate]
    F --> G[Residual Risk<br/>Communication to Users]
```

**Key Points**:

- This is explicitly an iterative process: risk reduction measures are applied and the risk is re-estimated repeatedly until the residual risk is judged acceptable, rather than a single linear pass
- The process must be re-triggered upon any "significant change" to the application (a new task, a modified fixture, an altered interaction mode), consistent with the retrofitting and significant-change provisions discussed under cobot safety standards

### Determining the Limits of the Application

Before hazard identification can proceed, the assessment must clearly define the scope and boundaries of the intended application:

- **Space limits**: The physical extent of the robot's reach, the defined shared/collaborative zone, and the boundary of any restricted or monitored area
- **Time limits**: The expected operational lifetime, duty cycle, and any distinct operational phases (e.g., automatic production mode vs. manual teach/setup mode) that may carry different hazard profiles
- **Use limits**: The intended users (trained operators vs. occasional passersby), intended and reasonably foreseeable misuse, and the specific task(s) the collaborative application is designed to perform

**Key Points**:

- Reasonably foreseeable misuse must be explicitly considered, not only correct, intended use; this includes foreseeable human behaviors such as reaching into the workspace to clear a minor jam without following the formal procedure, a scenario directly connected to the human error taxonomy (a rule-based mistake or a violation) discussed earlier in this course

### Hazard Identification for Shared Workspaces

Hazard identification in human-robot shared workspaces must address a broader hazard set than traditional caged robotics, since the physical proximity introduces categories of hazard largely absent when humans and robots are fully separated.

| Hazard Category | Examples in Shared Workspaces |
| --- | --- |
| Mechanical - impact/crushing | Contact between robot and human body part during motion |
| Mechanical - trapping/shearing | Pinch points between robot and fixture, workpiece, or end effector |
| Mechanical - contact with end effector | Sharp, hot, or otherwise hazardous tooling on the robot's end effector, not covered by arm-body force limits |
| Ergonomic | Awkward posture induced by handoff geometry, machine-paced work stress |
| Psychological/cognitive | Startle response, anxiety from unpredictable motion, alarm fatigue |
| Electrical/other energy | Standard machinery electrical, pneumatic, or hydraulic hazards, unchanged by collaborative context |
| Software/control | Unintended motion due to control software fault, sensor failure leading to undetected human presence |
| Cybersecurity | Unauthorized access altering safety-relevant parameters (per the 2025 ISO 10218 cybersecurity provisions) |

**Key Points**:

- The end-effector and workpiece are frequently a residual hazard source not addressed by the robot arm's own biomechanical force limits; a Power and Force Limiting collaborative robot arm may satisfy body-contact force limits while still carrying a hazardous end effector (e.g., a welding torch, a sharp gripper, a heated tool), requiring separate hazard analysis and mitigation for the tooling itself
- Psychological and cognitive hazards, such as the startle response from unexpected robot motion, are increasingly recognized as legitimate hazard categories in collaborative risk assessment, connecting directly to the cognitive ergonomics and proxemic comfort concepts discussed elsewhere in this chapter, even though they may not correspond to a quantifiable injury severity in the traditional biomechanical sense

### Risk Estimation Parameters

Following ISO 12100-aligned methodology, risk for each identified hazard is estimated using several interacting parameters:

- **Severity (S)**: The potential severity of harm if the hazard materializes (e.g., minor bruising vs. serious injury vs. fatality)
- **Exposure/Frequency (F)**: How often and for how long personnel are exposed to the hazard
- **Probability of occurrence (O)**: The likelihood that the hazardous event will actually occur given exposure
- **Avoidability (A)**: The possibility of avoiding or limiting harm once the hazardous event begins (e.g., can the person react and withdraw, or is the event too sudden/severe for any effective reaction?)

```mermaid
graph TD
    A[Severity] --> E[Risk Estimate]
    B[Exposure/Frequency] --> E
    C[Probability of Occurrence] --> E
    D[Avoidability] --> E
    E --> F{Risk Acceptable?}
```

**Key Points**:

- As discussed under cobot safety standards, the 2025 ISO 10218 revision provides comprehensive tables of limit values to support determining these individual risk parameters in a standardized way, replacing more subjective, purely qualitative estimation approaches
- Avoidability is particularly consequential for shared-workspace risk estimation, since a slow-moving, highly visible robot in an open collaborative zone typically presents higher avoidability than a fast-moving robot or one operating in a visually obstructed area, directly affecting the acceptable-risk determination even for hazards of similar severity

### Risk Reduction Measures: The Hierarchy of Controls

Consistent with general machinery and occupational safety practice, risk reduction measures for shared workspaces follow a hierarchy, with inherently safe design preferred over administrative or PPE-based measures:

1. **Inherently safe design**: Eliminating the hazard through design choice (e.g., selecting a lower-force, inherently safe robot for the application such that even direct contact cannot exceed injury thresholds, removing the need for separation-based mitigation entirely)
2. **Safeguarding and protective measures**: Engineering controls such as speed and separation monitoring, power and force limiting, presence-sensing safeguarding devices, and safety-rated soft-axis/space limiting
3. **Information for use / administrative measures**: Training, warning signage, work procedures, and administrative controls governing how personnel interact with the collaborative workspace
4. **Personal protective equipment (PPE)**: Used only as a residual measure for hazards not otherwise addressed, such as standard PPE for non-collaborative-specific plant hazards

```mermaid
graph TD
    A[Hierarchy of Controls] --> B[1. Inherently Safe Design<br/>Most Preferred]
    A --> C[2. Safeguarding /<br/>Engineering Controls]
    A --> D[3. Information for Use /<br/>Administrative Measures]
    A --> E[4. PPE<br/>Least Preferred, Residual Only]
    B -.preferred over.-> C
    C -.preferred over.-> D
    D -.preferred over.-> E
```

**Key Points**:

- The hierarchy directly informs interaction-mode selection: choosing Power and Force Limiting (an inherently safe design choice, given a sufficiently low-force robot) is generally preferable to relying solely on Speed and Separation Monitoring (an engineering control layered on top of a robot that could otherwise exceed injury thresholds), where the task permits either approach
- Administrative measures and training are necessary but explicitly should not be relied upon as the primary risk reduction measure where higher-hierarchy engineering or design measures are reasonably practicable, consistent with the general ALARP (As Low As Reasonably Practicable) principle referenced in the 2025 ISO 10218 revision

### Validation and Verification of Protective Measures

Once risk reduction measures are selected, the assessment process requires validation that the measures actually achieve the intended risk reduction in practice, not merely on paper.

- **Functional testing**: Confirming that safety functions (e.g., speed reduction upon proximity detection, emergency stop response time) perform as specified under realistic operating conditions
- **Biomechanical measurement**: For Power and Force Limiting applications, direct measurement of contact force and pressure using the standardized measurement procedures and instrumentation specified in the current cobot safety standard, confirming actual measured values remain within the applicable biomechanical limit tables
- **Human factors validation**: Assessing whether the protective measures function effectively given realistic human behavior, including foreseeable misuse, rather than only idealized compliant behavior; this may include direct observation of trained operators interacting with the system under representative conditions

**Key Points**:

- Validation should explicitly test edge cases and foreseeable misuse scenarios identified during hazard identification, not only nominal correct-use scenarios, since a protective measure that performs adequately only under ideal conditions provides an incomplete risk reduction assurance
- Documentation of validation results, including any measured biomechanical values and functional test outcomes, forms part of the compliance documentation increasingly emphasized under the 2025 ISO 10218 revision's more comprehensive documentation requirements

### Residual Risk Communication

No risk assessment eliminates all risk; the process concludes with clear communication of residual risk to those responsible for operating and maintaining the system.

- **Key Points**:
  - Residual risk information should be communicated through the manufacturer's and integrator's instructions for use, workplace signage, and operator training, addressing both the nature of remaining hazards and the specific behaviors or precautions required to manage them
  - This connects directly to the reporting and just-culture themes discussed under safety culture: residual risk communication should support, not discourage, operators reporting near-misses or unexpected system behavior that may reveal the residual risk was inadequately characterized during the original assessment

### Comparative Table: Traditional vs. Shared-Workspace Risk Assessment Emphasis

| Dimension | Traditional Caged Robot Risk Assessment | Human-Robot Shared Workspace Risk Assessment |
| --- | --- | --- |
| Human presence assumption | Rare, controlled (maintenance only) | Routine, ongoing, intended |
| Primary protective strategy | Physical separation (fencing, interlocks) | Layered: inherent design, SSM/PFL, administrative |
| Hazard scope | Primarily mechanical/energy hazards | Mechanical, ergonomic, cognitive/psychological, cybersecurity |
| Avoidability consideration | Less central (separation removes exposure) | Central (visibility, speed, warning time all matter) |
| Validation focus | Interlock/guard function verification | Biomechanical measurement, human factors observation, functional testing |
| Foreseeable misuse relevance | Lower (limited access opportunity) | Higher (routine proximity increases misuse opportunity) |

### Application to Automation and the Human Side of Automation

Risk assessment for human-robot shared workspaces integrates nearly every major theme of this course into a single, structured deliverable process:

- The human error taxonomy (slips, lapses, mistakes, violations) directly informs the "reasonably foreseeable misuse" component of hazard identification, since an adequate risk assessment must anticipate that operators will occasionally slip, forget a step, misapply a rule, or take a shortcut under production pressure, rather than assuming perfect procedural compliance
- The hierarchy of controls reflects the same Safety-I logic of eliminating and controlling hazards emphasized throughout the accident causation and human reliability sections of this course, while the human factors validation step reflects a Safety-II sensibility, explicitly testing how the system performs given realistic, variable human behavior rather than only nominal compliance
- Psychological/cognitive hazard categories (startle response, alarm fatigue, machine-paced stress) extend the ergonomics and trust/acceptance material earlier in this chapter into the formal risk assessment deliverable, demonstrating that a mature collaborative robot risk assessment cannot be limited to biomechanical injury thresholds alone
- Residual risk communication and its connection to reporting culture directly link this topic back to the organizational safety culture material earlier in this course: a technically sound risk assessment can still fail in practice if the organizational culture around the deployment discourages operators from reporting the near-misses that reveal gaps in the original hazard identification

### Worked Example: Risk Assessment for a Collaborative Kitting Station

An integrator is conducting a risk assessment for a new collaborative robot performing parts-kitting alongside a human operator.

- **Application limits defined**: Space limited to a defined 1.5-meter shared zone; time limits include three shifts per day with the robot in continuous automatic operation; use limits specify trained kitting operators as intended users, with foreseeable misuse including an operator reaching into the zone to retrieve a dropped part without pausing the robot
- **Hazard identification**: Includes robot-arm/body contact (mechanical), a sharp-edged custom gripper (end-effector hazard not covered by arm force limits), awkward reach posture at the designated handoff point (ergonomic), and startle risk from an audible pneumatic actuation sound (psychological/cognitive)
- **Risk estimation**: The dropped-part misuse scenario is assessed as having moderate exposure/frequency (occurs periodically across shifts), moderate severity (given the arm's force-limited design), and low avoidability if the robot does not detect the intrusion promptly, driving the risk estimate above the initial acceptable threshold
- **Risk reduction applied**: A safety-rated vision system is added to detect intrusion into the immediate gripper zone specifically, triggering an immediate robot pause independent of the general collaborative-zone speed/separation logic (an engineering control addressing the specific misuse scenario); the gripper's sharp edges are redesigned with a rounded, lower-hazard profile (inherently safer design); handoff geometry is adjusted per the ergonomic principles discussed earlier in this chapter to reduce awkward reach posture
- **Validation**: Functional testing confirms the gripper-zone intrusion detection reliably triggers a pause within the required response time; biomechanical measurement confirms the redesigned gripper and arm combination remain within applicable force/pressure limits; human factors observation with trained operators confirms the dropped-part scenario is now adequately mitigated under realistic conditions
- **Residual risk communicated**: Operators are informed via training and workplace signage that a dropped part should still be retrieved only after confirming the pause indicator is active, addressing the residual risk that the vision system could theoretically be evaded by an atypical intrusion angle

### Related Topics

- Cobot safety standards including ISO 10218 and ISO/TS 15066 (the standards framework this risk assessment process implements)
- Modes of human-cobot interaction from coexistence to collaboration (interaction mode selection as a risk reduction decision)
- Human error taxonomies of slips, lapses, and mistakes (foundation for foreseeable-misuse hazard identification)
- Physical and cognitive ergonomics of cobot workstations (ergonomic hazard identification and mitigation)
- Safety culture and organizational accidents (residual risk communication and reporting culture)
- ISO 12100 general machinery risk assessment methodology
- Hierarchy of controls in occupational safety and health