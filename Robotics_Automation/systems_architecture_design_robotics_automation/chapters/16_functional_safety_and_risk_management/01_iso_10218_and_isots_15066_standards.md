## ISO 10218 and ISO/TS 15066 standards


### Overview

ISO 10218 is the primary international safety standard for industrial robots, historically published as two companion parts addressing robot manufacturers and robot system integrators separately. [Confirmed] In February 2025, ISO published a major revision of both parts—ISO 10218-1:2025 and ISO 10218-2:2025, the first major revision of the industrial robot safety standard since 2011—and a central feature of this revision is that the collaborative robot safety requirements previously published as the separate technical specification ISO/TS 15066:2016 have been consolidated directly into the ISO 10218 series. [Unverified] Given the pace of standards development, readers should confirm the current status of any related regional adoptions (such as ANSI/RIA R15.06 or CSA Z434) directly with the relevant standards body, since national adoption timelines can continue to evolve after an ISO revision is published. [Theresarobotforthat](https://theresarobotforthat.com/blog/iso-10218-2025-explained/)

### Structure of the Revised Standard

| Document | Scope | Audience |
| --- | --- | --- |
| ISO 10218-1:2025 | Industrial robots — the robot as a product | Robot manufacturers |
| ISO 10218-2:2025 | Industrial robot applications and robot cells | System integrators |

[Confirmed] ISO 10218 covers all industrial robots, not only cobots — a traditional robot with full physical guarding still falls under ISO 10218, meaning the standard's scope is broader than collaborative applications specifically; it applies to the full range of industrial robot installations regardless of whether human-robot collaboration is involved. [Inmotion](https://www.inmotion.global/resources/cobot-safety/collaborative-robot-safety-standards/)

#### Relationship Between the Documents

```mermaid
flowchart TD
    A["ISO 10218-1:2025<br/>Robot as manufactured product<br/>(Manufacturer responsibility)"]
    B["ISO 10218-2:2025<br/>Robot application/cell integration<br/>(Integrator responsibility)<br/>Absorbs former ISO/TS 15066"]
    A --> B
    B --> C["Commissioned robot cell/application"]
```

### What Changed: Consolidation of ISO/TS 15066

**Key Points**

- [Confirmed] Most requirements of ISO/TS 15066:2016 on collaborative robots were absorbed into Part 2 of the revised standard, meaning ISO/TS 15066:2016 no longer exists as a standalone technical specification. [Theresarobotforthat](https://theresarobotforthat.com/blog/iso-10218-2025-explained/)[EVS Robot](https://www.evsint.com/collaborative-robot-safety-standards-2026-iso-10218-2025-ts-15066/)
- [Confirmed] Operators should expect their integrator's documentation to reference ISO 10218-2:2025 directly rather than the old technical specification; if a vendor quote still cites ISO/TS 15066 as the primary collaborative reference, that's a sign the paperwork hasn't caught up with the February 2025 publication. [Theresarobotforthat](https://theresarobotforthat.com/blog/iso-10218-2025-explained/)
- A notable terminology change accompanies this consolidation: [Confirmed] the terms "collaborative robot" and "collaborative operation" will not be found in the revised ISO 10218; instead, [Confirmed] these standards have replaced the term "cobot" with "collaborative applications," reflecting that safety depends on how the robot is used rather than the robot itself. [A3 Association for Advancing Automation](https://www.automate.org/robotics/blogs/updated-iso-10218-faq)[Standard Bots](https://standardbots.com/blog/collaborative-robot-safety-standards)

[Inference] This terminology shift reflects a conceptual reframing: rather than treating "collaborative robot" as a fixed hardware category, the revised standard frames collaboration as a property of a specific application/risk-assessed use case, which is consistent with the pre-2025 practice (discussed below) of a traditional robot being made "collaborative" only through specific application-level safety measures rather than through hardware alone—though the precise scope and implications of this terminology change for existing documentation and certifications should be verified against the standard's actual text or a qualified functional safety consultant for any specific application.

### The Four Collaborative Operation Types (Now Under ISO 10218-2:2025)

**Key Points**

- [Confirmed] The four collaborative operation types originally defined by ISO/TS 15066 are retained in the consolidated standard, per one source describing them as: Hand-guided control (HGC), Speed and separation monitoring (SSM), Power and force limiting (PFL), alongside safety-rated monitored stop. [ibf-solutions](https://www.ibf-solutions.com/en/seminars-and-news/news/new-standards-for-industrial-robots-en-iso-10218-1-and-2)

| Operation Type | Description |
| --- | --- |
| Safety-rated monitored stop | The robot halts (but remains powered) whenever an operator is present in the shared collaborative workspace, resuming automatically once the operator leaves |
| Hand-guided control (HGC) | The robot moves only in direct response to an operator physically guiding it via an enabling device, rather than executing autonomous motion while a person is present |
| Speed and separation monitoring (SSM) | Safety-rated sensing (e.g., a laser area scanner) monitors the distance between robot and operator, with robot speed reduced or halted as separation decreases |
| Power and force limiting (PFL) | The robot itself is designed/controlled to limit contact force and pressure below injury-causing thresholds, permitting intended or unintended physical contact under defined limits |

#### Speed and Separation Monitoring Zone Concept

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 260">
<text x="60" y="20" font-size="14" font-family="sans-serif" font-weight="bold">SSM Zone Concept (svg_diagram)</text>
<circle cx="200" cy="150" r="100" fill="#e07a7a" opacity="0.3" />
<circle cx="200" cy="150" r="65" fill="#d9c94a" opacity="0.5" />
<circle cx="200" cy="150" r="30" fill="#7fbf7f" opacity="0.7" />
<circle cx="200" cy="150" r="6" fill="#333" />
<text x="200" y="152" font-size="8" text-anchor="middle" fill="white">Robot</text>
<text x="200" y="255" font-size="9" text-anchor="middle">Full speed (inner) → Reduced speed → Stop (outer)</text>
</svg>

[Confirmed] The robot operates at full speed when the human is in the "green" zone; reduced speed in the "yellow" zone; and at a full stop when the human moves into the "red" zone under the speed and separation monitoring approach. [adandp](https://adandp.media/articles/four-levels-of-collaborative-robotics)

### Power and Force Limiting: Contact Types and Limits

**Key Points**

- [Confirmed] ISO/TS 15066's contact framework, now incorporated into ISO 10218-2:2025, distinguishes contact situations as quasi-static (pinching or clamping), where a person or body part is clamped and cannot evade, versus transient (dynamic) contact, where a person or body part is only pushed and not clamped and can evade. [bc safety alliance handouts for cobot safety presentation feb 24 2020 +3](https://safetyalliancebc.ca/presentation/cobot-safety-presentation/download/bc-safety-alliance-handouts-for-cobot-safety-presentation-feb-24-2020)
- [Confirmed] Limit values under the revised standard are categorized into pressure limits, particularly important for sharp-edged contact geometries such as a workpiece or robot tool, and force limits, usually relevant for large-area contact events such as at the robot arm or on padded contact surfaces. [ibf-solutions](https://www.ibf-solutions.com/en/seminars-and-news/news/new-standards-for-industrial-robots-en-iso-10218-1-and-2)

#### Contact Type Classification

```mermaid
flowchart TD
    A[Human-robot contact event] --> B{Contact type?}
    B -->|Person cannot evade| C["Quasi-static contact<br/>(pinching/clamping)"]
    B -->|Person can evade/recoil| D["Transient contact<br/>(dynamic impact)"]
    C --> E[Governed by pressure/force<br/>limits per body region]
    D --> E
    E --> F{Within permissible limits?}
    F -->|Yes| G[Acceptable per risk assessment]
    F -->|No| H[Requires design/control<br/>modification]
```

[Inference] The distinction between quasi-static and transient contact matters practically because a body part that is trapped against a surface (quasi-static) generally tolerates lower sustained force/pressure before injury than a body part that can recoil from a transient impact, which is why the standard's permissible limit values are commonly presented by body region and separately for each contact type rather than as a single universal threshold—though the specific numeric limit values and their application to a given robot/tooling combination require reference to the standard's detailed body-region tables rather than a general summary.

### New Elements in the 2025 Revision Beyond the ISO/TS 15066 Consolidation

**Key Points**

- [Confirmed] Beyond absorbing ISO/TS 15066, the 2025 revision includes additional requirements for design; mode requirements; clarification of requirements for functional safety; requirements for cybersecurity to the extent that it applies to industrial robot safety. [The Robot Report](https://www.therobotreport.com/iso-10218-industrial-robot-safety-standard-receives-major-overhaul/)
- [Confirmed] The revision also adds robot classifications with matching functional safety requirements, safety-related cybersecurity requirements, and end-effector guidance from ISO/TR 20218-1 and 20218-2. [Theresarobotforthat](https://theresarobotforthat.com/blog/iso-10218-2025-explained/)
- [Confirmed] A new safety function requirement addresses normal (non-emergency) stopping: the EC Machinery Directive requires not only control devices for emergency stop but also for normal stop; the new ISO 10218 series now picks up on this requirement and calls for a safety function for normal stop, to be used on the machine or plant, for example, for stopping at the end of a shift. [ibf-solutions](https://www.ibf-solutions.com/en/seminars-and-news/news/new-standards-for-industrial-robots-en-iso-10218-1-and-2)

#### Robot Classification (Per Available Source Material)

[Unverified] One source describes a two-class structure where Class 2 is intended for all other industrial robots and should therefore include the vast majority, subject to the usual higher requirements, while a distinguished class is subject to reduced control requirements, usually PL b (Performance Level b, per ISO 13849 terminology). Given the limited detail available on the precise classification criteria in the source material reviewed, readers implementing this classification for a specific robot should consult the published ISO 10218-1:2025 text directly rather than relying on this summary alone. [ibf-solutions](https://www.ibf-solutions.com/en/seminars-and-news/news/new-standards-for-industrial-robots-en-iso-10218-1-and-2)

### Scope Limitation: Statically Stable Robots

[Confirmed] ISO 10218 assumes statically stable robots. Dynamically stable legged robots, including humanoids, are addressed by the in-development ISO/WD 25785-1. This is a significant scope boundary: a bipedal or otherwise dynamically-balanced legged robot falls outside ISO 10218's assumptions and requires reference to this separate, still-developing standard rather than ISO 10218 itself. [Theresarobotforthat](https://theresarobotforthat.com/blog/iso-10218-2025-explained/)

### Transition and Compliance Implications

**Key Points**

- [Confirmed] All existing collaborative robot applications must be reviewed and re-assessed against the requirements of ISO 10218:2025, according to industry guidance following the revision's publication. [Cobotsonline](https://cobotsonline.co.uk/blog/collaborative-robot-safety-understanding-iso-10218-2025)
- [Confirmed] Regional national adoptions are being updated to align: In North America, ISO 10218 had been previously adopted as ANSI R15.06 in the United States and CSA Z434 in Canada; work is underway to adopt the new 10218 in both jurisdictions. [The Robot Report](https://www.therobotreport.com/iso-10218-industrial-robot-safety-standard-receives-major-overhaul/)

#### Recommended Transition Actions (Per Industry Guidance)

```mermaid
flowchart TD
    A[Existing collaborative robot<br/>application/documentation] --> B["Re-assess against<br/>ISO 10218-1/2:2025"]
    B --> C["Update risk assessment<br/>citations from ISO/TS 15066<br/>to ISO 10218-2:2025"]
    C --> D["Verify integrator/vendor<br/>documentation references<br/>current 2025 editions"]
    D --> E["Schedule periodic review<br/>especially if tasks/environment change"]
```

[Confirmed] Replace citations of ISO 10218-1/2:2011 and ISO/TS 15066:2016 with the 2025 editions in risk assessments, safety concepts and internal procedures is the practical guidance commonly given to integrators and end users following this revision. [Theresarobotforthat](https://theresarobotforthat.com/blog/iso-10218-2025-explained/)

[Unverified] The precise compliance timeline, grandfathering provisions for previously-certified equipment, and any transition period requirements should be confirmed directly against the published standard text or with the relevant national adopting body, since summarized industry guidance may not capture every transition detail applicable to a specific jurisdiction or existing installation.

**Related Topics**

- Robotic work cell design and safety architecture (practical application of ISO 10218 requirements)
- Reliability engineering and FMEA (risk assessment methodology referenced by ISO 10218-2's collaborative application requirements)
- Functional safety performance levels under ISO 13849 (referenced for safety-rated control system requirements)
- End-of-arm tooling and grippers (end-effector safety guidance now referenced from ISO/TR 20218 series)
- Cybersecurity requirements for industrial robot safety systems (new in the 2025 revision)