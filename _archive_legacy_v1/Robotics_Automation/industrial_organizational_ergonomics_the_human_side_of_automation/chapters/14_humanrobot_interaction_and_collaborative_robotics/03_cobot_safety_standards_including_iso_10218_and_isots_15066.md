## Cobot Safety Standards Including ISO 10218 and ISO/TS 15066


### Overview

Cobot (collaborative robot) safety standards define the technical, functional-safety, and risk-assessment requirements that govern industrial robots designed or configured to share workspace with humans. The primary international standards in this domain are ISO 10218 (in two parts, covering robot manufacturers and system integrators respectively) and, historically, the separate technical specification ISO/TS 15066, which provided the collaborative-application-specific supplement to ISO 10218. In 2025, ISO published a major revision of ISO 10218 that fully incorporates the collaborative-robot requirements previously contained in the separate ISO/TS 15066 document into the core standard itself. This revision represents the first major update to ISO 10218 since 2011 and integrates safety requirements for collaborative robot applications that consolidates the previously separate ISO/TS 15066. [automate](https://www.automate.org/robotics/news/updated-iso-10218-major-advancements-in-industrial-robot-safety-standards-now-available/aph)[sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)

### Standards Landscape: Before and After the 2025 Revision

Prior to 2025, the governing framework consisted of three separate documents:

- **ISO 10218-1**: Robot manufacturer requirements (industrial robots as partly completed machinery)
- **ISO 10218-2**: System integrator requirements (safety requirements for integrating robots into machines and systems)
- **ISO/TS 15066**: A supplementary technical specification providing collaborative-operation-specific requirements and biomechanical force/pressure limit data, explicitly written to supplement ISO 10218-1 and ISO 10218-2 rather than stand alone

ISO/TS 15066:2016 specifies safety requirements for collaborative industrial robot systems and the work environment, and supplements the requirements and guidance on collaborative industrial robot operation given in ISO 10218‑1 and ISO 10218‑2, applying to industrial robot systems as described in those standards rather than non-industrial robots. [isme](https://isme.me/sr_ME/project/show/iso:proj:62996)

With the 2025 revision, ISO 10218:2025 creates, for the first time, a complete normative foundation for human-robot collaboration, incorporating biomechanical limit values and the measurement procedures for validating them directly into the core standard, supplemented by clear requirements on risk assessment, protective measures, and user guidance. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)

```mermaid
graph TD
    A[2011-2024 Framework] --> B[ISO 10218-1:2011<br/>Manufacturer requirements]
    A --> C[ISO 10218-2:2011<br/>Integrator requirements]
    A --> D[ISO/TS 15066:2016<br/>Separate collaborative<br/>supplement]
    E[2025 Framework] --> F[ISO 10218-1:2025<br/>Manufacturer requirements<br/>+ collaborative provisions integrated]
    G[ISO 10218-2:2025<br/>Integrator requirements<br/>+ collaborative provisions integrated]
    E --> G
    D -.fully incorporated into.-> F
    D -.fully incorporated into.-> G
```

**Key Points**:

- This comprehensive revision incorporates new requirements for cybersecurity and protection against unauthorized access in networked robotic systems, alongside the normative integration of ISO/TS 15066. [arxiv](https://www.arxiv.org/pdf/2602.17822)
- Practitioners should verify which edition applies to a given jurisdiction or contract, since transition periods, national adoption timelines, and legacy system grandfathering provisions vary; ISO/TS 15066:2016 remains a published, purchasable document even after the 2025 ISO 10218 revision, and older collaborative applications designed under the prior framework may continue to reference it directly.

### Scope Division: ISO 10218-1 vs. ISO 10218-2

The two-part structure of ISO 10218 remains unchanged in the 2025 revision, dividing responsibility between two distinct actors in the robot supply chain:

- **ISO 10218-1**: Aimed at robot manufacturers, defining requirements on the design of industrial robots as partly completed machinery. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)
- **ISO 10218-2**: Aimed at system integrators, describing the safety requirements for integrating robots into machines and systems. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)

**Key Points**:

- Even though the standard is directed only at robot manufacturers and system integrators, it also has the operating entity in mind, since ISO 10218-2:2025 defines requirements on the information the manufacturer must provide to ensure safe operation, such as required checks and inspection cycles. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)
- The standard recommends that the integrator and operating entity coordinate closely when selecting and designing the robot application, incorporating a risk assessment early on, given the interdisciplinary knowledge required across design, control technology, and functional safety. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)

### New Robot Classification System

A central structural change in the 2025 revision is the introduction of a formal risk-based classification of robots, replacing a prior tendency toward blanket safety requirements regardless of robot type.

- ISO 10218-1:2025 distinguishes between two robot classes, accounting for the fact that large, heavy industrial robots differ significantly from smaller, weaker robots used in collaborative applications, with these differences relating to both risk and typical usage scenarios. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)
- The standard introduces two risk classes, each with specific requirements on safety, control, and integration, creating more clarity for manufacturers and simplifying risk-based design of protective measures. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)

**Key Points**:

- Previously, the standard often had a blanket requirement for Performance Level d (PLd) regardless of robot type or application; the revised standard instead allows actual risks to be considered in a more differentiated manner, defining an application-specific Performance Level for each safety-related function (e.g., emergency stop, safe speed monitoring, safe position limitation) based on the risk evaluation. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)
- To support this, the standard offers a comprehensive set of tables with limit values to help determine individual risk parameters such as severity, exposure, probability of occurrence, and avoidability, enabling safety strategies to be implemented on the basis of the ALARP (As Low As Reasonably Practicable) principle. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)

### Collaborative Operation Provisions (Formerly ISO/TS 15066)

The biomechanical and collaborative-operation content formerly housed in the standalone ISO/TS 15066 is now integral to ISO 10218. The core technical contribution of this content remains the same regardless of which document it resides in: quantified, testable limits for human-robot physical interaction.

- **Biomechanical limit values**: A key element of the human-robot collaboration provisions is the definition of biomechanical limits that specify permissible forces and pressure loads in the event of a human-robot collision, forming the basis for the safe design of collaborative applications. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)
- **Measurement/validation procedures**: Alongside the biomechanical limit values, the standard defines the measurement procedures for validating these values against the applicable limits. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)

**Key Points**:

- These biomechanical limits underpin the Power and Force Limiting (PFL) and Speed and Separation Monitoring (SSM) collaborative operation types discussed in the interaction-mode spectrum covered elsewhere in this chapter
- Because the collaborative provisions are now integral to the core standard rather than a separate supplement, manufacturers and integrators no longer need to cross-reference two independently maintained documents to establish full collaborative-application compliance

### Manual Operation and Teach Mode

The 2025 revision places substantially greater emphasis on safety during manual programming and setup operations, a phase historically associated with elevated risk due to close human proximity during non-automatic operation.

- Manual operation in setup mode (teach mode) is specified in more detail, with clearer requirements on reduced speed, safe monitoring of movements, and the design of user guidance in this mode, particularly for the higher-risk robot class. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)
- The stated aim of these provisions is to further minimize risks during setup and programming. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)

### Cybersecurity Requirements

For the first time, ISO 10218 incorporates formal cybersecurity provisions, reflecting the increasing prevalence of networked, software-connected robotic systems.

- The new ISO 10218 Parts 1 and 2 include cybersecurity requirements pertaining to industrial robot safety, alongside safety guidance for manual load/unload procedures and end-effectors (end-of-arm tooling) previously contained in separate technical reports (TR 20218-1 and TR 20218-2). [automate](https://www.automate.org/robotics/news/updated-iso-10218-major-advancements-in-industrial-robot-safety-standards-now-available/aph)
- The growing significance of cybersecurity in industrial automation was incorporated in line with the EU Machinery Regulation, which applies from January 2027. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)

**Key Points**:

- This reflects a broader trend of safety standards converging with cybersecurity standards as automated systems become more networked; a cyberattack that alters robot control logic or safety-function parameters is increasingly recognized as a credible safety hazard pathway, not solely an IT/data-confidentiality concern

### Traditional (Non-Collaborative) Safeguarding Principles Retained

The revision does not abandon traditional physical safeguarding for non-collaborative or partially collaborative applications; these remain foundational alongside the new collaborative provisions.

- For non-collaborative applications in particular, traditional protection principles continue to be important, including safeguards such as fences, protective doors, laser scanners, light curtains, cameras, and radar sensors; safe control technology with emergency stop, enabling devices, and safe operating modes; and access monitoring with safe state transitions between operating modes (e.g., Automatic to Setup). [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)
- In collaborative applications too, safeguarding can meaningfully contribute to efficiency: intelligent protective field monitoring, for example, allows a robot to switch to reduced-power mode only upon actual approach, avoiding unnecessary output reductions and increasing productivity. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)

```mermaid
graph TD
    A[ISO 10218:2025 Holistic Safety Approach] --> B[Traditional Safeguarding]
    A --> C[Collaborative Provisions<br/>ex-ISO/TS 15066]
    A --> D[Functional Safety<br/>Risk-Based Performance Levels]
    A --> E[Cybersecurity Requirements]
    B --> F[Fences, light curtains,<br/>e-stop, safe operating modes]
    C --> G[Biomechanical limits,<br/>measurement/validation procedures]
    D --> H[Robot classification,<br/>ALARP-based PL determination]
    E --> I[Protection against<br/>unauthorized access]
```

### Compliance and Transition Implications

The revision carries significant practical implications for manufacturers, integrators, and operating entities managing existing or planned robot deployments.

- **Retrofitting existing systems**: The biggest implementation challenge lies in the retrofittability of existing systems, particularly given that the new EU Machinery Regulation now regulates the issue of "significant change" across Europe, an issue previously interpreted only through non-binding guidance documents and now clearly anchored in EU law. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)
- **Older systems**: Many older robot systems were designed to previous standards and only partially satisfy the new requirements, particularly regarding cybersecurity or functional safety; when modifying or extending these systems, or in the case of a "significant change," a new CE conformity assessment based on the current Machinery Directive/Regulation requirements is required. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)
- **Documentation burden**: The new standard requires more comprehensive technical documentation, including a more precise description of safety-relevant functions, their validation, and clear justification in case of deviations. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)

**Recommended manufacturer action plan**: Build up knowledge of the standard, clarify internal processes and responsibilities, perform a stock take of existing products, update the risk assessment, plan the technical alterations, then perform the alterations and expand the documentation. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)

### Comparative Table: 2011 Framework vs. 2025 Revision

| Dimension | Pre-2025 (ISO 10218:2011 + ISO/TS 15066:2016) | ISO 10218:2025 |
| --- | --- | --- |
| Collaborative provisions | Separate technical specification (ISO/TS 15066) | Fully integrated into ISO 10218-1/-2 |
| Robot classification | Largely undifferentiated | Two formal risk classes with class-specific requirements |
| Performance Level assignment | Frequently blanket PLd regardless of application | Application-specific PL per safety function, based on risk evaluation and ALARP tables |
| Teach/setup mode | Less detailed | Explicit reduced-speed, movement-monitoring, and user-guidance requirements |
| Cybersecurity | Not addressed | Explicit requirements against unauthorized access |
| End-effector/load-unload guidance | Separate technical reports (TR 20218-1/-2) | Incorporated into core standard |
| Regulatory alignment | Predates current EU Machinery Regulation | Aligned with EU Machinery Regulation cybersecurity provisions (applicable from January 2027) |

### Application to Automation and the Human Side of Automation

The 2025 revision has direct significance for the human factors themes of this chapter:

- The shift from blanket Performance Level requirements to application-specific, risk-based Performance Levels reflects the same underlying principle emphasized throughout this course's treatment of human reliability and risk assessment: safety measures should be proportionate to actual, context-specific risk rather than applied uniformly regardless of task
- The new standard explicitly fosters a holistic safety approach that takes into consideration the technical, organizational, and human factors in equal measure, directly aligning with this course's broader argument that automation safety cannot be addressed through hardware/functional-safety engineering alone [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)
- The heightened attention to teach-mode/manual-operation safety reflects recognition that human proximity risk is often highest during non-routine phases (programming, setup, fault recovery) rather than during steady-state autonomous operation, a pattern consistent with human reliability analysis findings that novel, non-proceduralized tasks carry elevated human error probability
- The integration of cybersecurity into a physical safety standard reflects an emerging recognition, relevant to resilience engineering's "anticipating" cornerstone, that software-mediated attack vectors are now a credible pathway to physical harm in automated systems, expanding the traditional hazard boundary beyond purely mechanical or procedural failure modes

### Worked Example: Applying the Standard to a New Cobot Deployment

An integrator is deploying a lightweight collaborative arm for a parts-handling task adjacent to a seated human operator.

- **Classification**: The integrator first determines the applicable robot class under ISO 10218-1:2025 based on the robot's size/payload characteristics and intended collaborative use case
- **Risk assessment**: Using the ALARP-based limit-value tables, the integrator evaluates severity, exposure, probability, and avoidability for each identified hazard (e.g., pinch points, unexpected motion during handoff)
- **Performance Level assignment**: Rather than defaulting to PLd across all safety functions, the integrator assigns an application-specific Performance Level to each relevant safety function (e.g., safe speed monitoring for the collaborative zone, safe position limitation for the reach envelope) based on the risk evaluation outcome
- **Biomechanical validation**: For the intended Power and Force Limiting collaborative mode, the integrator validates, using the standard's defined measurement procedures, that any foreseeable contact force/pressure remains within the applicable biomechanical limit for the relevant body region
- **Cybersecurity check**: The integrator confirms the robot controller's network configuration meets the new unauthorized-access protection requirements, particularly given the robot's connection to the broader plant network
- **Documentation**: The integrator compiles the more comprehensive documentation package now required, including precise descriptions of each safety function, its validation method, and justification for any application-specific deviations from default limit values

### Related Topics

- Modes of human-cobot interaction from coexistence to collaboration (interaction types now formally integrated into ISO 10218)
- Foundations of human-robot interaction (trust, motion legibility, and proxemics underlying collaborative design)
- Collaborative robot risk assessment methodology and ALARP-based decision frameworks
- Functional safety and Performance Level determination (IEC 61508/ISO 13849 alignment)
- EU Machinery Regulation and its cybersecurity and significant-change provisions
- Power and Force Limiting biomechanical injury threshold tables
- Speed and Separation Monitoring protective distance calculation methods