## International Robotics Standards Bodies


### Overview

**Standards bodies** are organizations that develop, maintain, and publish consensus-based technical documents (standards, technical specifications, technical reports, and guides) that define requirements, test methods, terminology, and best practices. In robotics and automation, they provide the shared vocabulary and safety baseline that lets robots, sensors, controllers, and software from different vendors interoperate and be certified for use around people.

For Applied AI and Computer Vision in robotics, standards bodies matter because perception and learning components are increasingly embedded in safety functions, mobile platforms, and human-robot workcells. Compliance often becomes a **market-access requirement** (for example, through CE marking in the EU) and a **procurement requirement** for industrial customers.

**Key Points**

- Standards are generally **voluntary** documents, but become effectively mandatory when referenced by regulation, contracts, or certification schemes (for example, EU **harmonized standards** that give a *presumption of conformity* with legal requirements).
- The landscape has three tiers: **international** (ISO, IEC, ITU), **regional** (CEN/CENELEC/ETSI, and others), and **national** (ANSI, BSI, DIN, JISC, SAC, and others), plus **industry consortia and professional societies** (IEEE, SEMI, VDMA, OPC Foundation, Open Robotics, and others).
- Robotics standards are horizontally layered: **terminology and performance**, **safety**, **mobile and service robots**, **functional safety of electronics**, **cybersecurity**, **interoperability and communication**, and increasingly **AI and data**.
- Standard numbers, editions, and scope change over time. Verify current editions and status with the issuing body before relying on any clause.

---

### Landscape of Standards Organizations

```mermaid
flowchart TD
    A[International Standards Development] --> B[ISO]
    A --> C[IEC]
    A --> D[ITU]
    A --> E[Consortia and Professional Societies]
    B --> B1[ISO/TC 299 Robotics]
    B --> B2[ISO/TC 184 Automation systems]
    B --> B3[ISO/IEC JTC 1/SC 42 AI]
    C --> C1[IEC/TC 65 Industrial process measurement and control]
    C --> C2[IEC/TC 44 Safety of machinery electrotechnical]
    C --> C3[IEC/TC 62 Medical electrical equipment]
    C --> C4[IEC/TC 61 Safety of household appliances]
    E --> E1[IEEE]
    E --> E2[SEMI]
    E --> E3[OPC Foundation]
    E --> E4[Open Robotics / ROS]
    F[Regional Bodies] --> F1[CEN / CENELEC / ETSI]
    F --> F2[ANSI / RIA-A3 / UL / ASTM / NIST]
    F --> F3[JISC / SAC / KATS / BSI / DIN]
    B1 -.adopted as.-> F1
    C2 -.adopted as.-> F1
```

#### Comparison of Major Bodies

| Body | Full name | Type | Robotics-relevant role |
| --- | --- | --- | --- |
| ISO | International Organization for Standardization | International, non-governmental | Robot vocabulary, safety, performance, mobile and service robots, AI |
| IEC | International Electrotechnical Commission | International, non-governmental | Electrical/electronic safety, functional safety, safety of machinery electrics, medical and household robot aspects |
| ISO/IEC JTC 1 | Joint Technical Committee 1 | Joint ISO/IEC | Information technology, including AI (SC 42), IoT, cybersecurity |
| ITU | International Telecommunication Union | UN specialized agency | Telecommunications, radio, network aspects affecting robot connectivity |
| IEEE | Institute of Electrical and Electronics Engineers | Professional society | Ontologies, ethics-driven design, P-series and robotics-related standards |
| CEN / CENELEC | European Committees for Standardization / Electrotechnical Standardization | Regional (EU) | Adopt ISO/IEC standards as EN; produce harmonized standards |
| ANSI / A3 (RIA) | American National Standards Institute / Association for Advancing Automation | National / trade association | US adoption of ISO robot standards (R15.06 family); ANSI/A3 R15.08 for mobile robots |
| UL | UL Standards & Engagement | Standards developer and certifier | Product safety standards (for example, UL 3300 for service, communication, information, and education robots) |
| ASTM International | ASTM | Standards developer | Test methods (for example, ASTM F45 committee on robotics, automation, and autonomous systems) |
| NIST | National Institute of Standards and Technology | US government lab | Performance metrics and test methods for robots (not a standards body but contributes to standards) |
| SEMI | Semiconductor Equipment and Materials International | Industry association | Standards for semiconductor automation and robot interfaces |
| OPC Foundation | OPC Foundation | Industry consortium | OPC UA Robotics companion specification for interoperability |
| Other national bodies | JISC (Japan), SAC (China), BSI (UK), DIN (Germany), KATS (Korea) | National | Mirror and adapt international standards; produce national requirements |

---

### ISO: International Organization for Standardization

ISO is a federation of national standards bodies (one member per country). Standards are developed in **Technical Committees (TC)**, **Subcommittees (SC)**, and **Working Groups (WG)** through a staged process (proposal, preparatory, committee, enquiry, approval, publication).

#### ISO/TC 299 Robotics

ISO/TC 299 is the primary committee for robotics standardization, covering industrial and non-industrial (service) robots, excluding toy robots and military applications. Its work is organized into working groups on subjects such as vocabulary, safety, performance, modularity, and service-robot requirements. Its scope is *robotics*; adjacent committees handle machinery generally, automation systems, and AI.

Key documents commonly associated with ISO/TC 299 (verify current editions):

| Standard | Topic | Relevance |
| --- | --- | --- |
| ISO 8373 | Robotics — Vocabulary | Defines robot, manipulator, industrial robot, service robot, and related terms. Foundation for all other robotics documents. |
| ISO 10218-1 | Robots and robotic devices — Safety requirements for industrial robots — Part 1: Robots | Safety design requirements for the robot itself (manipulator and controller). |
| ISO 10218-2 | Safety requirements for industrial robots — Part 2: Robot systems and integration | Requirements for the robot system, cell, integration, and installation. |
| ISO/TS 15066 | Robots and robotic devices — Collaborative robots | Technical specification on collaborative operation (speed and separation monitoring, power and force limiting, hand guiding, safety-rated monitored stop), including biomechanical limit data. |
| ISO 13482 | Robots and robotic devices — Safety requirements for personal care robots | Mobile servant robots, physical assistant robots, and person-carrier robots. |
| ISO 9283 | Manipulating industrial robots — Performance criteria and related test methods | Pose accuracy, repeatability, path accuracy, and related test methods. |
| ISO 9787 | Robots and robotic devices — Coordinate systems and motion nomenclatures | Defines base, world, and tool coordinate frames. |
| ISO 18646 series | Robotics — Performance criteria and related test methods for service robots | Locomotion, navigation, and manipulation performance test methods (for example, wheeled robot locomotion). |
| ISO 22166 series | Robotics — Modularity for service robots | Modular design frameworks (verify current status of parts). |
| ISO 11593 | Manipulating industrial robots — Automatic end effector exchange systems | Mechanical interface for tool changers. |
| ISO 9409 | Manipulating industrial robots — Mechanical interfaces | Flange geometry for end effectors. |

**Note:** ISO 10218 and ISO/TS 15066 have been the subject of revision. Revised editions of ISO 10218 (parts 1 and 2) and integration of collaborative-robot content have been in progress or published in recent years. Check the current edition and whether ISO/TS 15066 has been folded into the revised ISO 10218 before applying its clauses [Unverified: exact current status may differ from this summary].

#### ISO/TC 184 Automation Systems and Integration

ISO/TC 184 covers industrial automation, including data, interoperability, and manufacturing integration. Relevant subcommittees include those on industrial data and on **industrial automation systems and integration** topics that influence how robot cells exchange information with MES/ERP systems.

#### ISO/TC 199 Safety of Machinery

Produces the generic **machinery safety framework** standards that robot standards depend on:

| Standard | Topic |
| --- | --- |
| ISO 12100 | Safety of machinery — General principles for design — Risk assessment and risk reduction |
| ISO 13849-1 / -2 | Safety-related parts of control systems (Performance Levels PL a–e) |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts |
| ISO 13857 | Safety distances to prevent hazard zones being reached |
| ISO 14118 | Prevention of unexpected start-up |
| ISO 13850 | Emergency stop function |

#### ISO/IEC JTC 1/SC 42 Artificial Intelligence

SC 42 is the joint ISO/IEC subcommittee for AI standardization. It covers foundational terminology, trustworthiness, bias, risk management, management systems, and lifecycle processes. It matters to robotics because perception and learning components fall under it.

| Standard | Topic |
| --- | --- |
| ISO/IEC 22989 | AI concepts and terminology |
| ISO/IEC 23053 | Framework for AI systems using machine learning |
| ISO/IEC 23894 | AI risk management guidance |
| ISO/IEC 42001 | AI management system requirements |
| ISO/IEC TR 24028 | Overview of trustworthiness in AI |
| ISO/IEC TR 24027 | Bias in AI systems and AI-aided decision making |
| ISO/IEC TR 5469 | Functional safety and AI systems |
| ISO/IEC TS 8200 | Controllability of automated AI systems |

Verify the current publication status of each; some are Technical Reports (TR) or Technical Specifications (TS) rather than full International Standards.

#### Other ISO Groups Relevant to Robotic Systems

- **ISO/TC 22** (Road vehicles): includes **ISO 26262** (functional safety of road vehicles) and **ISO 21448 (SOTIF)** for safety of the intended functionality, which is directly relevant to perception limitations in autonomous mobile systems.
- **ISO/TC 20** (Aircraft and space vehicles) for UAS-related topics and **ISO/TC 20/SC 16** (Unmanned aircraft systems).
- **ISO/TC 215** (Health informatics) and **ISO/TC 210** (Quality management for medical devices) for medical and surgical robotics quality aspects.
- **ISO/TC 261** (Additive manufacturing) for robot-integrated additive systems.
- **ISO/IEC JTC 1/SC 27** (Information security, cybersecurity and privacy protection) for security management standards such as ISO/IEC 27001.

---

### IEC: International Electrotechnical Commission

IEC develops international standards for electrical, electronic, and related technologies. It is organized in Technical Committees and Subcommittees, with national committees as members. Its **conformity assessment** systems (IECEE, IECEx, IECQ) provide certification schemes.

| Standard | Topic | Relevance |
| --- | --- | --- |
| IEC 61508 (parts 1–7) | Functional safety of electrical/electronic/programmable electronic safety-related systems | Foundation for **Safety Integrity Levels (SIL 1–4)**; base standard for sector-specific derivatives. |
| IEC 62061 | Safety of machinery — Functional safety of safety-related control systems | Machinery-sector implementation of IEC 61508 concepts (SIL-based, alternative to ISO 13849-1 PL approach). |
| IEC 60204-1 | Safety of machinery — Electrical equipment of machines | General electrical safety requirements for robot cells and machines. |
| IEC 61496 series | Electro-sensitive protective equipment (ESPE) | Light curtains, safety laser scanners (Part 3 covers active opto-electronic protective devices responsive to diffuse reflection, AOPDDR). |
| IEC 61784 / IEC 61158 | Industrial communication networks | Fieldbus and industrial Ethernet profiles used in robot cells. |
| IEC 62443 series | Industrial automation and control systems security | Cybersecurity for OT/ICS environments, including robot controllers and connected cells. |
| IEC 60825-1 | Safety of laser products | Relevant for LiDAR and laser-based sensors. |
| IEC 62471 | Photobiological safety of lamps and lamp systems | Relevant for illumination used in vision systems. |
| IEC 80601-2-78 | Medical electrical equipment — Robotically assisted rehabilitation and diagnosis | Medical robot particular requirement. |
| IEC 60601-1 | Medical electrical equipment — General requirements for basic safety and essential performance | Base standard for medical robots. |
| IEC 63310 and related | Functional performance of AAL / assistive systems | [Unverified: applicability to specific robot classes should be confirmed]. |

#### Safety Levels in Functional Safety

Functional safety standards quantify how reliably a safety function performs. The two main scales used in robot cells:

| Framework | Scale | Basis |
| --- | --- | --- |
| IEC 61508 / IEC 62061 | SIL 1–4 (SIL 3 typical for robot safety functions) | Probability of dangerous failure per hour (PFH) |
| ISO 13849-1 | PL a–e (PL d typical for robot safety functions) | PFH, architecture category, diagnostic coverage, MTTFd, common cause failure |

For a continuously operated (high-demand or continuous mode) safety function, the target failure measure is the average frequency of dangerous failure per hour:

$$PFH_D$$

For example, SIL 3 corresponds to $10^{-8} \le PFH_D < 10^{-7}$ per hour, and PL d corresponds to $10^{-7} \le PFH_D < 10^{-6}$ per hour, per the respective standards' tables. Confirm values against the current edition of the standard.

**Key Points**

- Vision-based perception using machine learning is difficult to qualify directly to SIL/PL because its failure modes are statistical and data-dependent. Practitioners commonly wrap ML perception inside a **certified safety architecture** (for example, a safety-rated laser scanner or redundant channel that does not depend on the ML component) and treat ML as a non-safety-rated performance layer [Inference: this is a widely used engineering practice, not a statement that ML can never be qualified].
- Ongoing work at ISO/IEC (for example, ISO/IEC TR 5469) and in automotive (ISO 21448, ISO/PAS 8800 on AI in road vehicles [verify status]) addresses how to reason about safety of ML components.

---

### ITU: International Telecommunication Union

ITU is a UN specialized agency for information and communication technologies. Its sectors include **ITU-T** (telecommunication standardization), **ITU-R** (radiocommunication), and **ITU-D** (development). ITU is relevant to robotics indirectly:

- **ITU-R** governs radio spectrum allocation and frequency coordination affecting wireless robot control, telemetry, and UAS command links.
- **ITU-T** study groups address networks, IoT, AI-enabled services, and requirements for connected devices. ITU also runs **AI for Good** as a multistakeholder platform.
- ITU-T recommendations on IoT and smart-city architectures can affect fleet-connected robots.

ITU standards are called **Recommendations**, and they are non-binding except where adopted into national regulation (radio regulations under ITU-R treaty instruments carry more legal weight).

---

### IEEE and Professional Societies

IEEE is a professional association whose **IEEE Standards Association (IEEE SA)** develops consensus standards through individual and entity participation.

| Item | Topic |
| --- | --- |
| IEEE 1872 | Ontologies for Robotics and Automation (core ontology) |
| IEEE 1872.1 | Robot Task Representation |
| IEEE 1872.2 | Autonomous Robotics (AuR) Ontology |
| IEEE 7000 series (P7000–P7014 and others) | Ethically aligned design topics: system design addressing ethical concerns (7000), transparency of autonomous systems (7001), data privacy process (7002), algorithmic bias considerations (7003), and others. Some are published, some remain in development. |
| IEEE 2846 | Assumptions in safety-related models for automated driving systems |
| IEEE P2851 and related | Safety-related autonomy interoperability topics [verify status] |
| IEEE 1588 | Precision Time Protocol (time synchronization used in distributed robotic and industrial systems) |
| IEEE 802 family | Wired and wireless networking (Ethernet, Wi-Fi 802.11, TSN under 802.1) |

**IEEE RAS (Robotics and Automation Society)** is a technical society (distinct from IEEE SA) that sponsors robotics standards study groups and technical committees; it also runs standards-related efforts such as those on ontologies and benchmarking.

---

### Regional and National Bodies

#### European System: CEN, CENELEC, ETSI

- **CEN** (European Committee for Standardization) and **CENELEC** (European Committee for Electrotechnical Standardization) adopt or develop **European Standards (EN)**. Many EN standards are identical adoptions of ISO/IEC standards (for example, EN ISO 10218-1, EN ISO 12100, EN ISO 13849-1, EN IEC 62061), and adoptions typically add a national prefix (for example, DIN EN ISO 10218-1, BS EN ISO 10218-1).
- Under the **Vienna Agreement** (CEN–ISO) and the **Frankfurt Agreement** (CENELEC–IEC), parallel approval avoids duplication.
- **Harmonized standards**: EN standards cited in the *Official Journal of the European Union* in support of EU legislation (Machinery Directive 2006/42/EC and the new **Machinery Regulation (EU) 2023/1230**, Radio Equipment Directive, EMC Directive, Low Voltage Directive, and the **AI Act**). Applying them gives a **presumption of conformity** with the relevant essential requirements.
- **CEN-CENELEC JTC 21** develops harmonized standards supporting the EU AI Act (verify current work programme and timeline).
- **ETSI** (European Telecommunications Standards Institute) develops standards for ICT, including wireless, 5G, and IoT connectivity relevant to robot fleets.

```mermaid
flowchart LR
    A[EU Legislation: Machinery Regulation, AI Act, RED] --> B[European Commission standardization request]
    B --> C[CEN / CENELEC / ETSI]
    C --> D[Harmonized EN standards]
    D --> E[Published in OJEU]
    E --> F[Presumption of conformity]
    F --> G[Manufacturer applies standards]
    G --> H[Declaration of conformity and CE marking]
    I[ISO / IEC standards] -.Vienna / Frankfurt Agreements.-> C
```

#### United States

- **ANSI** coordinates the US voluntary standards system and accredits standards developers; it represents the US in ISO (as the member body) and, through the US National Committee, in IEC.
- **A3 (Association for Advancing Automation, incorporating the former Robotic Industries Association, RIA)** publishes the **ANSI/A3 R15.06** family, which is the US adoption of ISO 10218-1 and -2 with national additions, and **ANSI/A3 R15.08** for industrial mobile robots. A3 also publishes technical reports (for example, RIA TR R15.606, the US adoption of ISO/TS 15066).
- **UL** publishes safety standards and offers certification (for example, **UL 3100** for automated and autonomous mobile platforms and **UL 3300** for service, communication, information, education, and entertainment robots, plus UL 1740 for robots and robotic equipment). Verify current edition numbers.
- **ASTM International**: Committee F45 (Robotics, Automation, and Autonomous Systems) and F38 (Unmanned Aircraft Systems) provide test methods and specifications.
- **NIST** develops measurement science, performance metrics, and test methods (for example, for robotic grasping, mobile manipulation, and response robots) that feed into ASTM and ISO documents.
- **OSHA** (regulator, not a standards body) enforces workplace safety rules and may reference consensus standards.

#### Asia-Pacific and Other Regions

| Country/Region | Body | Notes |
| --- | --- | --- |
| Japan | JISC (Japanese Industrial Standards Committee), JIS standards | JIS B 8445 family aligns with ISO 10218; strong influence on service-robot safety (ISO 13482 origins). |
| China | SAC (Standardization Administration of China), GB and GB/T standards | GB 11291 series for industrial robot safety aligned with ISO 10218; national robotics and AI standardization committees. |
| South Korea | KATS (Korean Agency for Technology and Standards), KS standards | Active in service and robot-software interoperability standards. |
| United Kingdom | BSI (British Standards Institution) | BS 8611 (guide to ethical design and application of robots and robotic systems); adopts BS EN ISO standards. |
| Germany | DIN, VDE/DKE, VDMA | Adopts EN/ISO/IEC as DIN EN; VDMA publishes industry interface specifications (for example, OPC UA Robotics collaboration). |
| Canada | CSA Group | CSA Z434 (industrial robots and robot systems, based on ISO 10218). |
| Australia | Standards Australia | Adopts many ISO/IEC standards; contributes to safety-of-machinery work. |

---

### Industry Consortia and Open Standards

Consortia produce **interoperability specifications** and **reference implementations**. They are not formal international standards bodies unless their work is submitted to ISO/IEC (as **OPC UA** was, becoming IEC 62541).

| Organization | Output | Relevance to robotics |
| --- | --- | --- |
| OPC Foundation | OPC UA (IEC 62541) and **OPC UA for Robotics** companion specification (developed with VDMA) | Standardized data model and communication for robot state, motion, safety, and skills across vendors. |
| VDMA | Industry association; robotics and automation working groups | Co-develops interface and companion specifications. |
| ROS-Industrial Consortium | Industrial extensions of ROS | Bridges open-source robotics software and industrial hardware. |
| Open Robotics / Open Source Robotics Foundation | ROS 2, Gazebo | De facto middleware and simulation ecosystem; ROS 2 is designed with DDS-based communication (the OMG Data Distribution Service standard). |
| OMG (Object Management Group) | DDS, RTPS, and robotics-related specifications | Underlying middleware standards used by ROS 2. |
| MassRobotics | Interoperability Standard for autonomous mobile robots (AMR fleet interoperability) | Vendor-neutral status message formats for mixed AMR fleets. |
| VDA (German Association of the Automotive Industry) | VDA 5050 | Interface specification for communication between AGV/AMR fleets and a master control system. |
| Khronos Group | OpenXR, Vulkan, OpenVX, NNEF | Vision and neural network exchange and acceleration APIs. |
| ONNX / Linux Foundation | ONNX | Open model interchange format used to deploy trained vision models. |
| EMVA (European Machine Vision Association) | GenICam, EMVA 1288 | Camera interface abstraction and **sensor performance characterization** standard directly relevant to machine vision quality. |
| AIA / A3 Vision Standards | GigE Vision, USB3 Vision, Camera Link, CoaXPress | Machine vision camera interface standards (the A3 Vision Standards program consolidated vision-related standards). |
| JIIA (Japan Industrial Imaging Association) | CoaXPress, others | Camera and imaging interface standards. |
| SEMI | SEMI E-series standards | Equipment communications and automation in semiconductor fabs (for example, SECS/GEM). |

**Key Points**

- Vision engineers frequently interact more with **EMVA 1288**, **GenICam**, **GigE Vision**, **OPC UA**, and **VDA 5050** than with ISO safety standards day to day; safety standards then bound what can be certified in deployment.
- Consortium specifications can be adopted quickly, but they carry weaker formal governance than ISO/IEC; when regulatory conformity is required, check whether an equivalent formal standard exists.

---

### Standards Development Process

Most formal bodies follow a consensus-based staged process. ISO's stages are representative:

| Stage | Code | Description |
| --- | --- | --- |
| Proposal | 00 | New work item proposal (NP) is submitted and balloted. |
| Preparatory | 20 | Working draft (WD) developed in a working group. |
| Committee | 30 | Committee draft (CD) circulated for comments. |
| Enquiry | 40 | Draft International Standard (DIS) balloted by all national bodies. |
| Approval | 50 | Final Draft International Standard (FDIS) final vote. |
| Publication | 60 | International Standard published. |
| Review | 90 | Systematic review, typically every five years, leading to confirmation, revision, or withdrawal. |

Document types include **IS** (International Standard), **TS** (Technical Specification, published when consensus is not yet full), **TR** (Technical Report, informative), **PAS** (Publicly Available Specification), and **IWA** (International Workshop Agreement).

```mermaid
flowchart TD
    A[New Work Item Proposal] --> B[National body ballot]
    B --> C[Working Group drafting: WD]
    C --> D[Committee Draft: CD]
    D --> E[Draft International Standard: DIS enquiry]
    E --> F{Comments resolved and votes approve?}
    F -- No --> D
    F -- Yes --> G[Final Draft: FDIS]
    G --> H[Publication as International Standard]
    H --> I[Systematic review every ~5 years]
    I -->|Confirm| H
    I -->|Revise| C
    I -->|Withdraw| J[Withdrawn]
```

#### How to Participate

- **Through national mirror committees**: individuals join their national standards body's committee, which appoints experts to ISO/IEC working groups (ISO and IEC do not generally accept individual direct membership).
- **Liaison relationships**: organizations such as IEEE, ITU, OPC Foundation, and others hold liaison status with committees to coordinate work.
- **Public comment periods**: national bodies typically publish drafts for public review (for example, ANSI Public Review, EU enquiries).
- **IEEE SA**: participation is open to individuals and entities via working groups, with a ballot-based approval model.

---

### Mapping Standards to Robot Types and Applications

| Robot / system type | Core standards (illustrative) |
| --- | --- |
| Industrial manipulator and robot cell | ISO 10218-1/-2, ISO 12100, ISO 13849-1, IEC 62061, IEC 60204-1, ISO 13855, IEC 61496 |
| Collaborative robot application | ISO 10218, ISO/TS 15066 (or its successor content), ISO 13849-1, ISO 13855 |
| Autonomous mobile robot / AGV in industrial site | ISO 3691-4 (industrial trucks: driverless trucks and their systems), ANSI/A3 R15.08, ISO 13849-1, IEC 61496-3, VDA 5050, IEC 62443 |
| Personal care and service robot | ISO 13482, ISO 12100, IEC 60335 series where applicable (household appliances), UL 3300, ISO 18646 |
| Medical / surgical robot | IEC 60601-1, IEC 80601-2-77 (robotically assisted surgical equipment), IEC 80601-2-78, ISO 14971 (medical device risk management), IEC 62304 (medical device software), ISO 13485 |
| Machine vision subsystem | EMVA 1288, GenICam, GigE Vision, USB3 Vision, CoaXPress, IEC 60825-1, IEC 62471 |
| Autonomous vehicle perception | ISO 26262, ISO 21448 (SOTIF), ISO/PAS 8800 (verify status), UL 4600 (safety case for autonomous products) |
| Unmanned aerial systems | ISO 21384 series (UAS), ASTM F38 standards, national aviation authority rules |
| AI components in any robot | ISO/IEC 22989, 23053, 23894, 42001, TR 5469, TR 24028 |
| Cybersecurity of connected robots | IEC 62443, ISO/IEC 27001, EN 18031 series (radio equipment cybersecurity, verify status), national IoT baseline requirements |

---

### Worked Example: Standards Selection for a Vision-Guided Collaborative Pick-and-Place Cell

**Scenario:** An integrator is deploying a collaborative robot with a 3D vision system to pick parts from bins next to human operators in the EU.

**Step 1: Establish the regulatory frame.** The Machinery Directive 2006/42/EC (transitioning to Machinery Regulation (EU) 2023/1230, with application from January 2027 per its transition provisions — verify) applies to the integrated machine. EMC, Radio Equipment Directive (if wireless), and the AI Act (if the ML component qualifies as a high-risk AI system or a safety component) may also apply.

**Step 2: Select the type-A/B/C standard hierarchy.**

```plaintext
Type A (basic):    EN ISO 12100          Risk assessment and risk reduction
Type B (generic):  EN ISO 13849-1        Safety-related control parts
                   EN IEC 62061          Functional safety (alternative route)
                   EN ISO 13855          Safeguard positioning
                   EN IEC 60204-1        Electrical equipment
                   EN IEC 61496-3        Safety laser scanner
Type C (machine):  EN ISO 10218-1/-2     Industrial robots and robot systems
                   ISO/TS 15066          Collaborative operation (or revised ISO 10218 content)
```

Under the EU system, **Type C standards take precedence** over Type A/B where they address a hazard specifically.

**Step 3: Structure the safety architecture.** Place the ML vision system in the *performance* layer (part localization, bin picking) and keep the *safety* layer independent.

```mermaid
flowchart TD
    subgraph Performance Layer non-safety-rated
        CAM[3D camera] --> DET[ML detector / pose estimator]
        DET --> PLAN[Grasp and motion planner]
    end
    subgraph Safety Layer certified
        LS[Safety laser scanner IEC 61496-3] --> SPM[Speed and separation monitoring]
        FT[Force/torque or joint torque limits] --> PFL[Power and force limiting]
        ES[E-stop ISO 13850] --> SRP[Safety-rated controller PL d / SIL 2-3]
        SPM --> SRP
        PFL --> SRP
    end
    PLAN --> CMD[Motion commands]
    CMD --> SRP
    SRP --> ROB[Robot drives and brakes]
```

**Step 4: Quantify a safety distance for speed and separation monitoring.** ISO 13855 (and the collaborative-robot documents) use the general form of a minimum protective separation distance that accounts for human speed, system response and stopping times, and measurement uncertainty. A simplified representation of the form used in the literature is:

$$S_p = (v_h \cdot (T_r + T_s)) + (v_r \cdot T_r) + S_s + C + Z_d + Z_r$$

where $v_h$ is human approach speed, $v_r$ is robot speed toward the human, $T_r$ is the system reaction time, $T_s$ is the robot stopping time, $S_s$ is the robot stopping distance, $C$ is an intrusion distance term, and $Z_d$ and $Z_r$ are position uncertainty terms for the sensor and robot. Use the exact formulation and constants from the current edition of the applicable standard rather than this simplified form.

**Example**

```python
def protective_separation_distance(
    v_h: float,   # human speed toward robot (m/s), commonly 1.6 m/s in ISO 13855
    v_r: float,   # robot speed toward human (m/s)
    t_r: float,   # system reaction time (s), includes sensing + processing
    t_s: float,   # robot stopping time (s)
    s_s: float,   # robot stopping distance (m)
    c: float,     # intrusion distance (m)
    z_d: float,   # sensor position uncertainty (m)
    z_r: float,   # robot position uncertainty (m)
) -> float:
    """Simplified illustration of a speed-and-separation-monitoring distance.
    Use the exact formulation and constants from the applicable standard edition."""
    return v_h * (t_r + t_s) + v_r * t_r + s_s + c + z_d + z_r

s_p = protective_separation_distance(
    v_h=1.6, v_r=0.5, t_r=0.10, t_s=0.25, s_s=0.15, c=0.12, z_d=0.05, z_r=0.02
)
print(f"Minimum protective separation distance: {s_p:.3f} m")
```

**Output**

```plaintext
Minimum protective separation distance: 0.992 m
```

**Step 5: Address AI-specific and cybersecurity items.**

- Document dataset provenance, evaluation metrics, and known failure modes for the ML detector (guided by ISO/IEC 23053, ISO/IEC 23894, and ISO/IEC TR 24028).
- Apply IEC 62443 zones and conduits for the network connecting cameras, the robot controller, and the plant network.
- Assess whether the AI Act classifies the system as high-risk (for example, through the safety-component route) and plan for the applicable conformity route.

**Step 6: Validate and document.** Complete risk assessment per ISO 12100, verification and validation of safety functions per ISO 13849-2 or IEC 62061, prepare the technical file and declaration of conformity, and apply CE marking.

---

### Practical Guidance for Practitioners

1. **Start from the risk assessment (ISO 12100), not the standard list.** Standards address identified hazards; the assessment determines which apply.
2. **Identify the hierarchy.** Type A (basic), Type B (generic), and Type C (machine-specific) standards: apply the most specific document that covers the hazard.
3. **Track editions and transition dates.** Superseded editions may lose their presumption of conformity after a cut-off date set by the regulator (for example, the Official Journal listing).
4. **Buy legitimate copies.** ISO/IEC/ANSI standards are copyrighted and sold by national bodies (for example, ISO store, IEC webstore, national members); some (for example, certain harmonized EN texts) are also accessible through national libraries or reading-room programs.
5. **Engage notified bodies and certification labs early** when third-party certification is required (for example, TÜV, UL Solutions, Intertek, DEKRA, SGS).
6. **Separate safety-rated and non-safety-rated functions** in architecture, and avoid claiming safety integrity for ML components without a supporting safety case.
7. **Use consortium specifications for integration, formal standards for compliance.** For example, adopt OPC UA Robotics and VDA 5050 for interoperability while designing the safety function to ISO 13849-1 and IEC 61496.
8. **Monitor AI-specific standardization.** Work is evolving quickly (harmonized standards for the EU AI Act, ISO/IEC SC 42 outputs, automotive AI safety documents); reassess regularly.
9. **Document rationale.** A technical file that traces each requirement to design decisions and test evidence is what auditors and notified bodies evaluate.

**Common Pitfalls**

- Treating a **Technical Specification or Technical Report** as if it were a binding requirement.
- Assuming a component certified to a standard makes the **integrated system** compliant; integration adds hazards that must be assessed at the system level.
- Ignoring **regional deviations** (for example, US NFPA 79 for electrical equipment of industrial machinery, differences between ANSI/A3 R15.06 and ISO 10218 national additions).
- Overlooking **cybersecurity** and **software update** obligations for connected robots.
- Using outdated cited editions after a harmonized-standard revision.

---

### Conclusion

International robotics standardization is a layered system. ISO and IEC set the core technical and safety baselines (robot vocabulary and safety in ISO/TC 299, machinery safety in ISO/TC 199, functional safety and electrical safety in IEC committees), ISO/IEC JTC 1/SC 42 provides AI foundations, ITU addresses communications and spectrum, IEEE and consortia (OPC Foundation, VDMA, MassRobotics, EMVA, OMG, Khronos) supply ontologies, ethics-oriented design guidance, and interoperability specifications, and regional and national bodies (CEN/CENELEC, ANSI/A3, UL, JISC, SAC, BSI, DIN) adopt, adapt, and, through harmonized standards, link these documents to binding law. For AI and computer-vision-enabled robots, the practical pattern is to keep safety functions on certified, independently verifiable architectures, apply AI-specific standards to manage the trustworthiness of learned components, and track evolving editions and regulatory references.

---

**Related Topics**

- ISO 10218 and ISO/TS 15066 revision and collaborative operation requirements
- Functional safety concepts: SIL, PL, PFH, diagnostic coverage, and safety architectures
- EU Machinery Regulation (EU) 2023/1230 and the EU AI Act interplay for robots
- Harmonized standards, presumption of conformity, and CE marking workflow
- ISO/IEC JTC 1/SC 42 AI standards and their use in safety cases for ML perception
- ISO 21448 (SOTIF), ISO 26262, and UL 4600 for autonomous perception safety
- Industrial cybersecurity with IEC 62443 for robotic cells
- OPC UA Robotics, VDA 5050, and MassRobotics interoperability standards
- Machine vision standards: EMVA 1288, GenICam, GigE Vision, and CoaXPress
- Medical robot standards: IEC 60601-1, IEC 80601-2-77, ISO 14971, IEC 62304
- Performance and benchmarking standards for robot navigation and manipulation (ISO 18646, NIST test methods)
- Participating in standards development through national mirror committees