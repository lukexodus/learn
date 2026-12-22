## Site Conduct and Customer Interaction


### Purpose and Scope

PLC engineers and technicians spend much of their careers working on customer premises: factories, treatment plants, warehouses, and utilities. On site, technical skill is only part of the job. Customers judge a controls professional by safety discipline, punctuality, communication, respect for their operations, and honesty about problems. A technically correct fix delivered with poor conduct can damage a business relationship, while professional conduct builds trust, repeat work, and referrals.

This topic covers:

- Professional conduct principles and expectations on customer sites
- Preparation before a site visit
- Site access, induction, permits, and safety obligations
- Working safely around live equipment, moving machinery, and hazardous areas
- Interaction with operators, maintenance staff, managers, and procurement
- Communication during troubleshooting, commissioning, and incidents
- Handling difficult situations, scope changes, and pressure
- Confidentiality, cybersecurity, data handling, and intellectual property
- Documentation, handover, and follow-up
- Remote support etiquette and cross-cultural considerations

**Key Points**

- Safety rules of the site always take priority over schedule, convenience, or customer pressure.
- Arrive prepared: correct tools, software versions, backups, documentation, and a plan.
- Never change a running customer system without authorization, a backup, and a way to revert.
- Communicate clearly, honestly, and early. Report bad news promptly, together with options.
- Treat customer data, passwords, and process information as confidential.
- Leave the site and the system in a known, documented, and safe state.

### The Customer Visit Lifecycle

```mermaid
flowchart LR
    A[Preparation] --> B[Arrival and Induction]
    B --> C[Work Planning and Permits]
    C --> D[Execution]
    D --> E[Verification and Testing]
    E --> F[Handover and Sign-off]
    F --> G[Departure and Cleanup]
    G --> H[Follow-up and Reporting]
    D -->|Issue found| I[Escalate and Communicate]
    I --> C
```

| Phase | Primary focus | Typical deliverable |
| --- | --- | --- |
| Preparation | Scope, tools, documents, access requests | Visit plan and checklist |
| Arrival and induction | Safety briefing, sign-in, PPE check | Induction record |
| Work planning and permits | Authorization, isolation, coordination | Permit-to-work, LOTO records |
| Execution | Technical work with minimal disruption | Change log, backups |
| Verification | Testing, operator confirmation | Test sheet |
| Handover | Explain state, training, open items | Signed report |
| Departure | Restore tidiness, return keys and badges | Clean worksite |
| Follow-up | Report and answer questions | Service report, action list |

### Professional Conduct Principles

| Principle | Meaning on site | Example behavior |
| --- | --- | --- |
| Safety first | Protect people, then equipment, then production | Stopping work when a hazard is unclear |
| Integrity | Honest reporting, including your own mistakes | Admitting a wrong parameter entry immediately |
| Competence | Work within your training and authorization | Asking for specialist support on unfamiliar equipment |
| Respect | Treat all staff and their processes with courtesy | Listening to operators describe a recurring fault |
| Reliability | Do what you committed to, on time | Informing the customer early if you will be late |
| Confidentiality | Protect customer information | Not photographing process areas without permission |
| Accountability | Own your work and its consequences | Documenting every change and its reason |
| Professionalism | Appearance, language, and behavior suit the setting | Calm tone when under pressure |

Many professional bodies and employers publish codes of ethics. Familiarize yourself with those that apply to you, such as your employer's code of conduct and any engineering society code.

### Preparation Before the Visit

#### Pre-Visit Checklist

| Category | Item | Notes |
| --- | --- | --- |
| Scope | Written scope, objectives, and success criteria | Confirm with the customer contact |
| Access | Site contact, address, working hours, access approvals | Some sites require advance registration |
| Training | Site induction requirements, certifications | Confirm validity dates |
| Documentation | Drawings, I/O list, program backups, manuals, network diagram | Use the latest controlled revisions |
| Software | Programming software, firmware, drivers, license | Match the installed PLC and firmware versions |
| Hardware | Laptop, adapters, cables, test equipment, spare parts | Check battery, calibration dates |
| PPE | Safety footwear, eye and hearing protection, gloves, hard hat, flame-resistant clothing if required | Confirm site-specific requirements |
| Safety | Risk assessment and method statement | Required by many sites before work begins |
| Backup plan | Recovery media, offline copies, rollback method | Never rely on a single copy |
| Communication | Emergency contacts, escalation path, remote support | Share your plan with your own team |

#### Laptop and Tool Readiness

| Item | Practice |
| --- | --- |
| Operating system and security | Updated, with antivirus active, per company policy |
| Software versions | Install the matching PLC programming environment before arrival |
| Network adapter | Know how to set a static address and revert it |
| Removable media | Scan before use, and follow site rules about USB drives |
| Licenses | Confirm they are valid offline, if the site has no internet access |
| Test equipment | Multimeter, loop calibrator, and others rated for the environment and category |
| Labels and tags | Lockout tags, equipment labels, and notebooks |

#### Visit Plan

A one-page plan keeps the visit focused and gives the customer clear expectations.

| Section | Content |
| --- | --- |
| Objective | What will be done and why |
| Timeline | Tasks, durations, dependencies |
| Resources | People required on both sides |
| Production impact | Expected downtime or restrictions |
| Risks | Hazards and mitigations |
| Rollback | How to restore the original state |
| Acceptance | How completion will be confirmed |

### Arrival, Induction, and Site Access

| Step | Guidance |
| --- | --- |
| Arrive early | Allow time for security, sign-in, and induction |
| Sign in and out | Visitor and contractor logs are used for emergency head counts |
| Attend induction | Learn emergency exits, muster points, alarms, restricted areas, and contacts |
| Present credentials | Provide training certificates or permits when requested |
| Meet your contact | Confirm scope, priorities, and the area of work |
| Understand the rules | Mobile phone, photography, smoking, and vehicle rules vary by site |
| Wear identification | Keep badges visible |

**Example**

> "Good morning, I'm Ana from Delta Controls. I'm here to update the packaging line PLC program under work order WO-4471. Could you confirm who is authorized to approve the downtime window and who will be my operations contact?"

#### Dress, Appearance, and Personal Conduct

- Wear clean, appropriate clothing and the PPE required for each area.
- Keep language professional, and avoid complaining about other contractors or your own employer in front of the customer.
- Do not use alcohol or drugs, and follow fitness-for-work policies.
- Keep personal phone use to a minimum in production areas, and follow site rules.
- Do not wander outside the authorized work area.

### Safety Responsibilities on Site

Applicable laws, standards, and site procedures vary by country, industry, and customer. The practices below are general principles, and local requirements take precedence.

#### Core Safety Practices

| Practice | Description |
| --- | --- |
| Hazard awareness | Identify hazards before starting: moving machinery, stored energy, high voltage, chemicals, heights, confined spaces, noise |
| Permit-to-work | Obtain a permit when the site requires it for hot work, electrical work, confined spaces, or similar tasks |
| Lockout/tagout (LOTO) | Isolate and lock out energy sources before mechanical or electrical intervention, according to the site procedure |
| Personal protective equipment | Use the PPE specified for the task and area |
| Stop-work authority | Stop and raise concerns whenever a situation seems unsafe. Most sites support this explicitly |
| Emergency readiness | Know the nearest E-Stop, exits, first-aid kit, and muster point |
| Incident reporting | Report injuries, near misses, and unsafe conditions immediately |

#### Working Around Live Equipment

Many PLC tasks require monitoring or testing live control circuits. Electrical work on energized equipment is hazardous and is restricted or prohibited by many sites and regulations unless specific conditions are met.

| Rule | Reason |
| --- | --- |
| Work de-energized whenever possible | Removes shock and arc-flash risk |
| Use only qualified personnel for energized work | Competence and authorization are required |
| Use properly rated test equipment | Meter category and voltage ratings must suit the environment |
| Follow arc-flash labels and boundaries | Labels indicate hazard levels and PPE |
| Verify absence of voltage | Test before touching, using a proven method |
| Never rely on software alone for isolation | A PLC output state is not a lockout |

A PLC program or HMI button must never be treated as an energy-isolating device. Isolation requires physical, lockable devices applied under the site procedure.

#### Working Around Moving Machinery

| Situation | Safe practice |
| --- | --- |
| Testing motion | Announce the test, confirm that everyone is clear, and have someone positioned at an E-Stop where practical |
| Jogging or manual mode | Keep interlocks active and limit speeds when possible |
| Entering guarded areas | Follow the guard-door and key-exchange procedures |
| Clearing jams | Isolate and lock out before reaching into the machine |
| Unexpected restart | Assume stored energy and automatic restart are possible until verified otherwise |

#### Safety Systems and Bypasses

- Do not defeat, jumper, or bypass safety devices (E-Stops, light curtains, guard interlocks) to save time.
- If a temporary bypass is unavoidable for a specific, authorized test, it must be approved in writing by the responsible person, time-limited, tagged, logged, and removed with verification.
- Changes to safety-related logic or devices typically require reassessment and revalidation under the applicable standards, such as ISO 13849-1 or IEC 62061, by competent personnel.

#### Hazardous Areas

In areas with flammable gases, vapors, or dust, only equipment certified for the classification (for example, under ATEX or IECEx in many regions, or NEC classification in the United States) may be used, and hot-work or electronic device rules apply. Do not bring a standard laptop or phone into a classified area unless the site has explicitly approved it.

### Interacting with Different People on Site

| Role | Main interest | Communication tips |
| --- | --- | --- |
| Operator | Keeping the line running, ease of use | Respect their knowledge, ask about the real behavior, and explain changes in practical terms |
| Maintenance technician | Diagnosable, fixable systems | Share documentation and diagnostics, and discuss how to restore the system |
| Production supervisor | Output, schedule | Give clear downtime estimates and updates |
| Plant manager / sponsor | Business results and risk | Summarize impact, options, and decisions needed |
| Safety / EHS officer | Compliance and risk | Involve early, and follow their instructions |
| IT / OT security staff | Network integrity, data protection | Coordinate before connecting devices to networks |
| Procurement / contracts | Scope, cost, terms | Direct commercial questions to the appropriate account owner |
| Other contractors | Shared access, schedule | Coordinate areas, permits, and utilities |

#### Working with Operators

Operators often have the most accurate knowledge of daily process behavior. Good practice includes:

- Introduce yourself and explain what you will be doing and how it may affect them.
- Ask open questions: "What happens when this fault occurs?" and "What do you do to recover?"
- Take notes, and thank them for input.
- Avoid blaming operators for faults. Investigate system and procedural causes first.
- Demonstrate changes on the HMI, and confirm they understand new behavior before you leave.

#### Working with Management

- Report progress in business terms: schedule, risk, cost, decisions needed.
- Present options with trade-offs rather than only problems.
- Avoid unrealistic promises. State confidence levels and unknowns honestly.

### Communication Skills

#### Principles

| Principle | Application |
| --- | --- |
| Clarity | Use short, direct sentences and avoid unexplained jargon |
| Adapt to the audience | Use process and production terms with operators and managers, and technical terms with engineers |
| Listening | Let the customer finish, and summarize what you heard |
| Transparency | Share findings, including uncertainty |
| Timeliness | Communicate delays and risks as soon as they are known |
| Follow-through | Confirm commitments in writing |

#### Explaining Technical Issues to Non-Technical Customers

| Technical statement | Customer-friendly version |
| --- | --- |
| "The input module has a ground fault on channel 3." | "One sensor connection has an electrical fault, so the PLC cannot read the bottle detector. I need to inspect the wiring." |
| "Scan time exceeded the watchdog." | "The controller took too long to complete its routine and stopped itself as a protection. I'm checking what caused the overload." |
| "The setpoint was overwritten by the SCADA." | "The supervisory system sent a different target value than the one set locally, and we need to decide which should take priority." |

#### Status Update Template

> **Status:** On track / At risk / Blocked
>
> **Completed:** What has been done
>
> **Findings:** What was discovered, including any unexpected conditions
>
> **Next steps:** What happens next and when
>
> **Decisions needed:** What the customer must decide, and by when
>
> **Impact:** Effect on schedule, production, or safety

#### Bad News Delivery

Handle problems with a consistent structure:

1. State the facts plainly and without blame.
2. Describe the impact on safety, production, and schedule.
3. Present options with the pros, cons, and effort of each.
4. Recommend a course of action, and explain why.
5. Agree on the next step and the owner.

**Example**

> "During the inspection, I found that the level transmitter wiring is intermittently open, which explains the false empty alarms. I can replace the cable section today, which requires 45 minutes of downtime, or add a temporary filter in the PLC code, which hides the symptom and does not fix the cause. I recommend replacing the cable. Do you approve the downtime window at 14:00?"

#### Phrases That Build Trust

| Instead of | Say |
| --- | --- |
| "That's not my problem." | "That's outside my scope, so I'll help you find the right person." |
| "It must be the operator." | "Let's look at the logs together to understand what happened." |
| "It will definitely work." | "Testing so far shows it works, and here is what remains to verify." |
| "I don't know." | "I don't know yet. Here is how I will find out, and when I'll report back." |
| "Whoever wrote this code was wrong." | "The existing logic has a limitation. Here is what I suggest." |

### Technical Work Practices on Customer Systems

#### Core Rules

| Rule | Detail |
| --- | --- |
| Obtain authorization | Do not change a running system without approval from the responsible person |
| Back up first | Save the current PLC, HMI, drive, and network device configurations before any change |
| Verify the backup | Confirm that the backup file is complete and identifiable by date and version |
| Make small, reversible changes | Apply one change, test, and record |
| Document as you go | Record every change, reason, and result |
| Respect production | Schedule disruptive tasks in agreed windows |
| Test before returning to production | Verify behavior in a safe state before handing back |
| Know the rollback | Be ready to restore the previous version quickly |

#### Online Changes and Downloads

| Action | Risk | Practice |
| --- | --- | --- |
| Download to a running PLC | May stop the controller or reset outputs | Confirm the behavior with the platform's documentation and agree on a downtime window |
| Online edit | May change running logic unexpectedly | Limit to small changes, test carefully, and document |
| Forcing I/O | Overrides real signals | Use sparingly, announce, record, and remove |
| Changing setpoints and parameters | May affect product quality or safety | Record previous values and obtain approval |

Behavior of downloads and online edits varies by controller family and firmware. Review vendor documentation for the specific platform.

#### Change Record Template

| Field | Example |
| --- | --- |
| Date / time | 2026-11-24 10:35 |
| Engineer | A. Reyes |
| System | Line 2 packaging PLC |
| Change | Fill timeout changed from 8 s to 10 s |
| Reason | Nuisance alarms with high-viscosity product |
| Authorized by | Production supervisor |
| Backup reference | `Line2_PLC_2026-11-24_1030.zip` |
| Verification | Fill cycle observed over 20 bottles, no timeout alarm |

#### Troubleshooting with the Customer Present

| Practice | Why |
| --- | --- |
| Explain what you are checking | Builds understanding and confidence |
| Work systematically | Use a structured approach and avoid random changes |
| Ask for history | Previous changes, recent maintenance, and recurring symptoms provide clues |
| Isolate variables | Change one thing at a time |
| Keep notes of observations | Helps with the report and root-cause analysis |
| Involve the operator in verification | They confirm whether the real problem is solved |

A simple structured approach:

```mermaid
flowchart TD
    A[Define the symptom and gather history] --> B[Check safety and make area safe]
    B --> C[Review alarms, diagnostics, and logs]
    C --> D[Form hypotheses]
    D --> E[Test one hypothesis at a time]
    E --> F{Fault resolved?}
    F -->|No| D
    F -->|Yes| G[Verify with operator]
    G --> H[Document cause and fix]
    H --> I[Recommend prevention]
```

### Scope, Expectations, and Commercial Boundaries

Customers often request additional work during a visit. Handle these requests professionally.

| Situation | Guidance |
| --- | --- |
| Customer asks for a small extra change | Assess impact, confirm authorization, and record it as a change |
| Request significantly exceeds scope | Explain that it is out of scope, and pass it to the account owner for a formal quotation |
| Customer asks for something unsafe | Decline politely, explain the risk, and offer a safe alternative |
| Customer asks you to work outside your competence | Be honest and recommend an appropriate specialist |
| Disagreement on what was agreed | Refer to the written scope, work order, or contract |
| Pressure to cut corners on testing | Explain the risk and the minimum necessary verification |

Commercial terms, pricing, and contractual decisions are normally the responsibility of designated staff. Avoid verbal commitments that you are not authorized to make.

**Example**

> "I can see why the extra alarm filtering would help. It falls outside today's work order, so I'll document the request and send it to our project manager for a quote. For now, I can complete the agreed update and note this as a follow-up item."

### Handling Difficult Situations

| Situation | Constructive response |
| --- | --- |
| Frustrated or angry customer | Stay calm, acknowledge the impact, focus on facts and next steps, and do not argue |
| Time pressure from production | Explain the safe minimum steps, and offer a staged approach |
| Conflicting instructions from different people | Ask the project sponsor to confirm the authoritative instruction |
| You make a mistake | Report it immediately, contain the effect, restore the system, and document |
| Customer blames your system for an unrelated issue | Investigate objectively, show evidence, and avoid defensiveness |
| Unsafe behavior by others | Raise it through the proper channel, such as the safety officer, and stop work if necessary |
| Excessive demands outside working hours | Follow the contract or agreed service terms, and escalate to your manager |
| Language or cultural barriers | Use simple language, visuals, written confirmation, and an interpreter when needed |

#### De-escalation Techniques

- Listen without interrupting, and acknowledge the concern ("I understand that every hour of downtime is costly").
- Separate people from problems, and focus on the issue.
- Offer a clear next step with a time.
- If a conversation becomes hostile or unsafe, withdraw and involve your manager.

#### Handling Mistakes

```mermaid
flowchart TD
    A[Mistake or unexpected effect noticed] --> B[Make the area safe and stop further changes]
    B --> C[Inform the customer contact immediately]
    C --> D[Restore previous state using backup]
    D --> E[Verify normal operation]
    E --> F[Investigate cause]
    F --> G[Document and report]
    G --> H[Implement preventive action]
```

Prompt, honest reporting usually preserves trust better than concealment, and concealment can create safety and liability problems.

### Confidentiality, Cybersecurity, and Data Handling

#### Confidential Information

Customer processes, recipes, production rates, drawings, source code, and network details are often commercially sensitive.

| Practice | Detail |
| --- | --- |
| Follow non-disclosure agreements | Understand what is covered |
| Ask before photographing | Many sites prohibit photos, especially in production areas |
| Control copies | Store customer files only in approved locations, and delete or return them as the contract requires |
| Do not share on public channels | No posting screenshots or code on social media or public forums |
| Discretion in conversation | Avoid discussing one customer's details with another |
| Sanitize examples | Remove customer identifiers before using material in a portfolio or training |

#### Cybersecurity Conduct

Industrial control systems are part of critical operations, and unauthorized or careless connections can cause outages or security incidents. Many organizations reference IEC 62443 for industrial cybersecurity practices.

| Practice | Reason |
| --- | --- |
| Obtain permission before connecting any device to the control network | Prevents unauthorized access and conflicts |
| Use only approved, scanned laptops and media | Reduces malware risk |
| Avoid connecting personal hotspots or bridging networks | Prevents bypassing segmentation |
| Do not change IP addresses without coordination | Prevents address conflicts that disrupt control |
| Handle credentials carefully | Do not write passwords on equipment, do not share accounts, and follow the customer's access policy |
| Respect network zones | Do not scan or probe networks without written authorization |
| Remove temporary accounts and access | Close access paths when work is finished |
| Report suspected security incidents | Notify the customer's IT/OT security contact immediately |

Network scanning tools can disrupt fragile industrial devices. Use them only with explicit authorization and a controlled method.

#### Intellectual Property and Licensing

| Topic | Guidance |
| --- | --- |
| Source code ownership | Defined by the contract. Do not assume ownership of delivered code |
| Third-party libraries | Respect licenses, and document the use of any included components |
| Customer's existing code | Do not copy it for other projects without permission |
| Passwords and access protection on programs | Follow the contract regarding know-how protection and handover of unprotected source |
| Software licenses | Use only properly licensed tools on customer systems |

### Documentation, Handover, and Follow-up

#### Service Report

| Section | Content |
| --- | --- |
| Header | Customer, site, date, engineer, work order number |
| Reason for visit | Request or fault description |
| Findings | What was observed, with evidence |
| Actions taken | Detailed list, including changes |
| Results | Test outcomes and current system state |
| Open items | Remaining issues, with owners and due dates |
| Recommendations | Preventive actions and improvements |
| Attachments | Backups, screenshots, logs, parameter lists |
| Approval | Customer signature or confirmation |

**Example**

| Field | Entry |
| --- | --- |
| Reason for visit | Intermittent conveyor stop on Line 3 |
| Findings | Proximity sensor `I_JamSensor` loose in bracket, producing false jam signals |
| Actions | Tightened bracket, added 200 ms input filter, updated alarm text |
| Results | 2 h run with no false stops |
| Open items | Replace worn bracket (spare ordered), review jam alarm priority with operations |
| Backup | `Line3_PLC_2026-11-24_1550.zip` |

#### Handover Checklist

| Item | Check |
| --- | --- |
| System state | Operating mode, active alarms, and any temporary changes explained |
| Forces and bypasses | All removed or formally recorded with approvals |
| Backups | Current PLC, HMI, drive, and network backups stored with date and version |
| Documentation | Updated drawings, I/O list, and manuals delivered |
| Training | Operators and maintenance staff briefed on changes |
| Open issues | Listed with owners and due dates |
| Contact details | Support contact and response expectations |
| Site cleanup | Tools removed, panels closed and secured, area tidy |
| Keys, badges, access | Returned, and temporary access removed |

#### Departure Routine

1. Restore the system to a safe, agreed state, with panels closed and locked.
2. Remove personal locks and tags, according to the LOTO procedure.
3. Confirm with the operations contact that the system is acceptable to run.
4. Sign out, and return visitor badges and keys.
5. Send the report and backups within the agreed time.
6. Follow up on any open items.

### Remote Support and Virtual Customer Interaction

Remote support is common for diagnostics, updates, and training. The same professional standards apply, with additional care.

| Practice | Guidance |
| --- | --- |
| Authorization | Obtain explicit permission for each remote session, and follow the customer's remote access policy |
| Secure access | Use approved methods such as customer-managed VPNs and multi-factor authentication where required |
| Read-only first | Observe before making changes when possible |
| Live coordination | Keep an operator or site contact on the phone when changes may affect equipment |
| Safety awareness | Do not start or move equipment remotely unless local personnel confirm the area is clear and the action is authorized |
| Session logging | Record time, actions, and results |
| Close the session | Disconnect, and confirm that remote access is disabled if it was temporary |

Remote changes to running machinery carry safety risks because you cannot see the physical environment. Many organizations restrict remote writes to specific, pre-approved actions.

#### Video and Call Etiquette

- Test audio, video, and screen sharing before the meeting.
- Share only the relevant window, and close unrelated applications that display confidential information.
- Summarize decisions and actions in writing after the call.

### Cross-Cultural and Inclusive Practice

Sites and teams often include people from different cultures, languages, and backgrounds.

| Consideration | Practice |
| --- | --- |
| Language | Use simple, direct sentences, avoid idioms, and confirm understanding |
| Communication style | Direct and indirect styles differ. Observe and adapt respectfully |
| Hierarchy and decision-making | Understand who authorizes decisions on each site |
| Time and punctuality | Confirm expectations explicitly |
| Gender, age, and role respect | Treat all personnel with equal respect and avoid assumptions |
| Religious and local customs | Follow site customs, including dress and working-hour norms |
| Written instructions | Provide visual aids and bilingual material where needed |

### Professional Image and Relationship Building

| Behavior | Impact |
| --- | --- |
| Being on time and prepared | Signals respect and reliability |
| Keeping promises and updating customers | Builds trust |
| Leaving the work area clean | Shows professionalism |
| Following up after the visit | Demonstrates ownership |
| Sharing knowledge and training staff | Builds long-term partnerships |
| Admitting limits and offering alternatives | Builds credibility |
| Avoiding negative remarks about competitors or previous engineers | Maintains professionalism |

Accepting gifts or hospitality can create conflicts of interest. Follow both your employer's and the customer's policies, and decline or disclose when in doubt.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Arriving without current backups or correct software versions | Delays, inability to recover | Prepare and verify before travel |
| Skipping induction or permits | Safety violation, removal from site | Complete all requirements first |
| Making undocumented changes | Confusion and support problems later | Log every change |
| Bypassing safety devices to save time | Injury risk and liability | Never bypass without formal authorization and controls |
| Overpromising schedule or capability | Loss of trust | State unknowns and give ranges with conditions |
| Ignoring operators' knowledge | Missed root causes and poor acceptance | Ask and listen |
| Connecting to networks without approval | Outages and security incidents | Coordinate with IT/OT staff |
| Leaving forces or temporary changes active | Hidden hazards | Use a force register and a handover check |
| Concealing a mistake | Larger consequences later | Report promptly and fix |
| Sharing confidential information | Legal and reputational harm | Follow NDA and sanitization rules |
| Poor handover | Customer cannot operate or support the system | Use a handover checklist and training |

### Self-Assessment Rubric

| Criterion | Developing | Proficient | Strong |
| --- | --- | --- | --- |
| Preparation | Arrives with partial materials | Prepared with a checklist and backups | Prepared with visit plan, rollback, and risk assessment |
| Safety conduct | Follows rules when reminded | Consistently follows induction, PPE, and LOTO | Proactively identifies hazards and exercises stop-work authority |
| Communication | Reactive and technical | Clear updates and audience awareness | Structured updates, options with trade-offs, written confirmations |
| Customer relationship | Task-focused | Courteous and responsive | Builds trust through honesty, listening, and follow-up |
| Change discipline | Occasional notes | Backups and change records | Authorization, rollback, verification, and complete records |
| Confidentiality and security | Aware of rules | Follows NDA and network policies | Coordinates with IT/OT, sanitizes data, and controls access |
| Conflict handling | Avoids or reacts emotionally | Stays calm and factual | De-escalates and resolves with data and agreed next steps |
| Handover | Verbal summary | Written report | Complete package, training, and tracked open items |

### Practice Exercises

1. Prepare a pre-visit checklist and a one-page visit plan for a PLC program update on a bottling line, including backup and rollback steps.
2. Role-play explaining a sensor wiring fault to a production manager in two minutes, avoiding technical jargon.
3. Write a status update and a bad-news message for a scenario where a failed drive will extend downtime by four hours.
4. List the safety checks you would complete before entering a guarded machine area to test a clamp sequence.
5. Draft a response to a customer who requests an unplanned feature change on the last day of commissioning.
6. Create a service report and handover checklist for a visit in which you replaced a faulty analog input module.
7. Identify five cybersecurity precautions for connecting a laptop to a customer's control network.
8. Describe how you would handle discovering that a colleague left a force active on a safety-related input.

### Conclusion

Professional site conduct combines technical competence with disciplined safety practice, honest communication, and respect for the customer's people, processes, and information. Prepared engineers arrive with correct tools and backups, follow induction and permit rules, work only within authorization, and document every change. Clear, timely communication, calm handling of difficult situations, secure data and network practices, and thorough handover turn a single visit into a lasting relationship and reduce risk for everyone involved.

### Related Topics

- Lockout/tagout, permit-to-work, and electrical safety practices
- Machine safety standards (ISO 12100, ISO 13849-1, IEC 62061)
- Industrial cybersecurity for OT environments (IEC 62443)
- Technical writing for service reports and handover documents
- Collaboration with electrical, mechanical, and operations teams
- Management of change (MOC) and configuration management
- Remote access and secure maintenance practices
- Professional ethics, contracts, and liability in automation engineering
- Customer training and support planning