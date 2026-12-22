## OSHA and Regulatory Requirements

<syllabot_broad_topic/>

### Overview

In the United States, the Occupational Safety and Health Administration (OSHA) regulates workplace safety and health. OSHA's rules apply to **employers**, and they matter to PLC engineers because the control system is where many of the required protections are implemented. Safeguard interlocks, stop and restart behaviour, energy isolation points, and panel construction all decide whether an employer can comply with OSHA's machine guarding, lockout/tagout, and electrical safety rules.

OSHA does not certify PLCs, control panels, or machines. It enforces employer duties and relies on a layered mix of statutes, regulations, enforcement guidance, and consensus standards. Machine builders, panel builders, and integrators meet these requirements mostly through contracts, listed equipment, and good engineering practice, while the employer who operates the equipment carries the legal duty.

This reference covers the OSHA framework most relevant to PLC-controlled equipment, and it briefly maps the neighbouring non-OSHA regulatory areas that commonly touch control system work.

**Key Points**

- OSHA enforces employer duties under the Occupational Safety and Health Act of 1970 through the standards in 29 CFR Part 1910 (general industry) and Part 1926 (construction).
- The three regulations most relevant to PLC-controlled machinery are lockout/tagout (29 CFR 1910.147), machine guarding (1910.212 and the machine-specific rules), and electrical safety (Subpart S, 1910.301 to 1910.399).
- Control circuit devices, including pushbuttons, selector switches, and PLC outputs, are not energy isolating devices under the lockout/tagout rule.
- OSHA has no standalone standard for most automation topics (robots, safety PLCs, functional safety). It uses the General Duty Clause and consensus standards to fill the gap.
- Where facilities use highly hazardous chemicals, Process Safety Management (1910.119) pulls PLC and safety instrumented system changes into formal management-of-change and testing programs.
- This content is technical background and is not legal advice. Federal requirements, State Plan rules, and local codes differ, and they change over time.

### Legal Framework

**The Occupational Safety and Health Act**

| Provision | Relevance |
| --- | --- |
| Section 5(a)(1), the General Duty Clause | Requires employers to keep the workplace free of recognized hazards likely to cause death or serious physical harm, even where no specific standard exists |
| Section 5(a)(2) | Requires employers to comply with OSHA standards |
| Section 5(b) | Requires employees to comply with rules applicable to their own conduct |
| Section 8 | Authorises workplace inspections |
| Section 9 | Governs citations, including the six-month window for issuing them |
| Section 11(c) | Protects employees from retaliation for exercising safety rights |
| Section 18 | Allows States to run OSHA-approved State Plans |

**Regulations (Code of Federal Regulations, Title 29)**

| Part | Content |
| --- | --- |
| 1910 | General industry safety and health standards |
| 1926 | Construction standards |
| 1903 | Inspections, citations, and proposed penalties |
| 1904 | Recording and reporting occupational injuries and illnesses |
| 1902 | State Plans |

**Hierarchy of authority**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 390" role="img" aria-label="Sources of regulatory authority (svg_diagram)">
<title>Sources of Regulatory Authority (svg_diagram)</title>
<rect x="0" y="0" width="760" height="390" fill="#ffffff" />
<text x="20" y="26" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Sources of Regulatory Authority (svg_diagram)</text>
<rect x="230" y="45" width="300" height="56" rx="6" fill="#fde8e8" stroke="#333333" />
<text x="380" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Statute: OSH Act of 1970</text>
<text x="380" y="87" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">General Duty Clause, enforcement powers</text>
<rect x="170" y="108" width="420" height="56" rx="6" fill="#fff4d6" stroke="#333333" />
<text x="380" y="131" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Regulations: 29 CFR 1910, 1926, 1904</text>
<text x="380" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Legally binding standards</text>
<rect x="110" y="171" width="540" height="56" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="380" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Agency guidance: directives, Field Operations Manual, letters of interpretation</text>
<text x="380" y="213" text-anchor="middle" font-size="11" font-family="Arial, sans-serif" fill="#111111">Explains enforcement, persuasive but not new law</text>
<rect x="50" y="234" width="660" height="56" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="380" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Consensus standards: ANSI, NFPA, ISO, IEC, RIA</text>
<text x="380" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Binding only when incorporated by reference; otherwise evidence of recognized hazards and good practice</text>
<rect x="20" y="297" width="720" height="56" rx="6" fill="#efe8fe" stroke="#333333" />
<text x="380" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Employer programs, site procedures, contracts, insurer and customer specifications</text>
<text x="380" y="339" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Often stricter than the legal minimum</text>
</svg>

**State Plans.** Roughly two dozen States and territories operate their own OSHA-approved programs, which must be at least as effective as the federal program. Examples include California (Cal/OSHA), Michigan, and Washington. State Plans can adopt additional or stricter requirements and publish their own penalty tables. For instance, an Oregon publication lists a maximum adjusted penalty of $17,004 for a serious violation. Always identify whether the facility is under federal OSHA or a State Plan. [oregon](https://osha.oregon.gov/OSHAPubs/5632-2026.pdf)

**Who is regulated.** OSHA's standards place duties on employers for their own employees. A panel builder or integrator is bound as an employer for its own shop work, such as energized testing and troubleshooting. For equipment shipped to customers, the builder's obligations come mainly through contracts, product-safety law, and customer specifications, while the customer-employer must ensure the equipment is safe to operate in its workplace.

### Enforcement, Penalties, and Reporting

**How OSHA enforces.** Inspection priorities generally run from imminent danger, to fatalities and serious injuries, to complaints and referrals, to programmed inspections and follow-ups. OSHA also runs National and Local Emphasis Programs. One industry source notes that OSHA's National Emphasis Program on Amputations focuses on lockout/tagout and machine guarding. [globalindustrial](https://www.globalindustrial.com/knowledge-center/article/osha-top-10-violations-and-why-first-year-employees-are-mostat-risk)

**Citation categories**

| Category | Meaning |
| --- | --- |
| De minimis | A technical departure with no direct safety effect |
| Other-than-serious | A violation directly related to safety but unlikely to cause death or serious harm |
| Serious | Substantial probability of death or serious physical harm, and the employer knew or should have known |
| Willful | Intentional disregard of, or plain indifference to, requirements |
| Repeat | A substantially similar violation found again within a look-back period |
| Failure to abate | Not correcting a cited hazard by the abatement date |

**Penalties.** OSHA's May 2026 memorandum states that no inflation-based increase applies for 2026, so the 2025 penalty amounts remain in effect. The figures reported in that memorandum are: [osha](https://www.osha.gov/memos/2026-05-21/2026-annual-adjustments-osha-civil-penalties)

| Violation type | Minimum | Maximum |
| --- | --- | --- |
| Serious | $1,085 | $16,550 per violation |
| Other-than-serious | $0 | $16,550 per violation |
| Repeat | $4,256 | $165,514 per violation |
| Willful | $11,823 | $165,514 per violation |
| Posting requirements | $0 | $16,550 per violation |
| Failure to abate | n/a | $16,550 per day beyond the abatement date (generally limited to 30 days) |

OSHA must issue citations within six months of the occurrence of the violation. Employers who wish to contest a citation have 15 working days from receipt to file a notice of contest. Penalty amounts are adjusted for inflation by law, so check the current OSHA penalty page before relying on any figure. [open-exam-prep](https://open-exam-prep.com/study-guides/osha-511/osh-act-and-inspections/citations-penalties-and-contesting)[bluehive](https://bluehive.com/blog/compliance-watch-us-osha-may-2026-45/)

Penalties are assessed per violation. As an illustration, an inspection that produced three serious items and one willful item could expose the employer to a combined statutory maximum of 3 × $16,550 + $165,514 = $215,164, before any reductions, and before costs for abatement, litigation, and insurance effects. Actual proposed penalties are usually below the maximums.

**Recordkeeping and reporting (29 CFR Part 1904).** Employers covered by the rule record work-related injuries and illnesses and keep the logs for five years after the calendar year they cover. Employers must report a work-related fatality within 8 hours, and an in-patient hospitalization, amputation, or loss of an eye within 24 hours, under 1904.39.

**Citation trends.** In OSHA's preliminary fiscal year 2026 list, Machine Guarding (1910.212) ranked tenth with 1,072 violations. In fiscal year 2025, Lockout/Tagout ranked fourth. Both topics are directly tied to control system design and maintenance practice. [ohsonline](https://ohsonline.com/articles/2026/09/15/osha-releases-top-10-most-cited-workplace-safety-standards.aspx)[safetyandhealthmagazine](https://www.safetyandhealthmagazine.com/?p=48417)

### Machinery-Related Standards in 29 CFR 1910

| Standard | Topic | Why it matters to PLC engineers |
| --- | --- | --- |
| 1910.147 | Control of hazardous energy (lockout/tagout) | Energy isolation, stored energy, verification, machine design for lockout |
| 1910.212 | General requirements for all machines | Guarding of points of operation, nip points, rotating parts, flying chips |
| 1910.213 | Woodworking machinery | Machine-specific guarding and controls |
| 1910.215 | Abrasive wheel machinery | Guards and speed controls |
| 1910.216 | Mills and calenders in the rubber and plastics industries | Safety trip controls |
| 1910.217 | Mechanical power presses | Presence-sensing devices, control reliability, brake monitoring, inspection and testing |
| 1910.218 | Forging machines | Guarding and controls |
| 1910.219 | Mechanical power-transmission apparatus | Guarding of belts, pulleys, shafts, couplings |
| 1910.132 | Personal protective equipment, general requirements | Written hazard assessment, including electrical and arc hazards |
| 1910.119 | Process safety management of highly hazardous chemicals | Instrumentation, interlocks, mechanical integrity, management of change |
| 1910.7 | Nationally recognized testing laboratories | Basis for product listing and labelling |
| Subpart S | Electrical | Design and work-practice requirements for electrical systems |

OSHA has no single general rule requiring emergency stop devices on all machines. The machine-specific OSHA standards and consensus standards (NFPA 79, ANSI B11.19, and others) set these requirements [verify per machine type].

### Lockout/Tagout: 29 CFR 1910.147

**Purpose.** The standard protects employees who service or maintain machines from unexpected energization, start-up, or release of stored energy.

**Scope and key exclusions.** The standard does not apply to, among other things, construction, installations under the exclusive control of electric utilities, exposure to electrical hazards from work on or near utilization-installation conductors or equipment (covered by Subpart S), and oil and gas well drilling and servicing. It does not cover normal production operations. Minor tool changes, adjustments, and other minor servicing that are routine, repetitive, and integral to production are outside the standard only if they are done using alternative measures that give effective protection. Cord-and-plug equipment is excepted when the plug is unplugged and under the exclusive control of the employee doing the work.

**Core definitions for control engineers**

| Term | Meaning |
| --- | --- |
| Energy isolating device | A mechanical device that physically prevents transmission or release of energy, such as a manually operated circuit breaker, a disconnect switch whose poles cannot be operated independently, a line valve, or a block. The definition excludes pushbuttons, selector switches, and other control circuit type devices |
| Lockout device | A device using a positive means (typically a lock) to hold an energy isolating device in a safe position |
| Tagout device | A prominent warning device attached to an energy isolating device |
| Authorized employee | A person who locks out or tags out machines to perform servicing |
| Affected employee | A person whose job requires operating a machine under lockout/tagout or working in the area |

Because control circuit devices are excluded, an emergency stop, a PLC output turned off, a software interlock, or an HMI "stop" button cannot serve as the isolation point for lockout/tagout. Their role is stopping and safeguarding, not isolating.

**Program elements**

1. **Energy control procedure**, documented for each machine or equipment type (with a narrow exemption for simple single-source equipment meeting all of the standard's conditions). It must state the scope and purpose, and give specific steps for shutting down, isolating, blocking, and securing the equipment, for placing, removing, and transferring lockout/tagout devices, and for testing to verify the effectiveness of the measures.
2. **Lockout/tagout devices** that are provided by the employer, durable, standardized, substantial, and identifiable, and used for no other purpose.
3. **Machine design provisions.** Energy isolating devices on equipment that is replaced, majorly repaired, renovated, modified, or newly installed (after the standard's 1990 date) must be capable of accepting a lockout device. Where lockout is not possible, tagout needs additional measures to give equivalent protection.
4. **Periodic inspection** at least annually, by an authorized employee other than the one using the procedure being inspected, with certification.
5. **Training** for authorized, affected, and other employees, with retraining when procedures, equipment, or processes change or when deviations are observed.

**Application sequence**

```mermaid
flowchart TD
    A["Prepare: identify all energy sources and the procedure"] --> B["Notify affected employees"]
    B --> C["Shut down using normal stopping procedure"]
    C --> D["Isolate all energy sources with energy isolating devices"]
    D --> E["Apply lockout or tagout devices"]
    E --> F["Relieve, disconnect, restrain, or otherwise render safe all stored or residual energy"]
    F --> G["Verify isolation: confirm no one is exposed, then try normal controls and check equipment does not operate"]
    G --> H{"Isolation verified?"}
    H -- "No" --> D
    H -- "Yes" --> I["Perform servicing"]
    I --> J["Inspect work area, clear tools and people, confirm controls in neutral"]
    J --> K["Remove devices, notify employees, restore energy"]
```

**PLC and control system considerations**

- **Stored and residual energy.** Drives and power supplies with capacitors, hydraulic accumulators, pneumatic reservoirs, springs, elevated loads, and rotating inertia all store energy. A PLC sequence can help bleed or lower energy, but the energy control procedure must still require isolation, release, and verification.
- **Verification step.** After applying locks and releasing stored energy, the authorized employee confirms that no personnel are exposed and then operates the normal operating controls to verify the machine will not run. The control panel therefore needs to allow attempting a start with the energy isolated, without creating a hazard.
- **Remote and networked starts.** HMI stations, remote operator panels, network commands, and remote access can start equipment from outside the work area. The procedure and the control design must account for these paths, and the energy isolating device must remove the energy regardless of what the control system commands.
- **Restart behaviour.** After power is restored at the end of servicing, the PLC should come up in a safe state, with no automatic motion on restoration, so that the planned restart sequence is deliberate.
- **Lockable disconnects.** Panel disconnects, branch disconnects for separately powered equipment (drives, remote I/O, auxiliary supplies), and pneumatic or hydraulic isolation valves should accept locks. All energy sources should be identified on the machine and in the procedure.
- **Alternative measures for minor servicing.** Where an employer relies on the minor-servicing exception, the measure (for example an interlocked guard or other safeguarding that the risk assessment supports) must give protection as effective as lockout. [Inference] A properly designed safety-rated interlock system could qualify, but the employer bears the burden of showing it, and OSHA's interpretation letters on specific cases should be consulted.
- **Contractors and group lockout.** The standard requires information exchange between employers when outside personnel service equipment, and it sets rules for group lockout and for shift or personnel changes.

**Example: machine-specific energy control procedure excerpt for a PLC-controlled conveyor**

| Item | Content |
| --- | --- |
| Equipment | Conveyor line C-2, drive motor M1, belt tensioner, pneumatic diverter, PLC panel P-2 |
| Energy sources | 480 V AC (panel disconnect DS-2), 24 V DC control supply (inside P-2, de-energized by DS-2), compressed air (valve V-14), stored energy in the drive DC bus and the belt take-up |
| Isolation points | DS-2 (electrical), V-14 with exhaust (pneumatic) |
| Shutdown | Stop the line from the HMI using the normal stop, confirm belt stopped |
| Isolation | Open DS-2, close V-14 and bleed the downstream line |
| Lock application | Each authorized employee applies a personal lock and tag to DS-2 and V-14 |
| Stored energy | Wait for drive DC bus discharge as stated on the drive label and verify with a meter, release belt tension, block the diverter |
| Verification | Clear the area, press the start button at the local station, confirm no motion and no diverter movement, return controls to off |
| Restoration | Inspect, remove tools, confirm guards in place, notify affected employees, remove locks (each removed by its owner), restore DS-2 and V-14, restart using the normal sequence |

### Machine Guarding: 29 CFR 1910.212 and Related Standards

**General rule.** Under 1910.212, one or more methods of machine guarding must protect the operator and other employees from hazards created by the point of operation, ingoing nip points, rotating parts, and flying chips and sparks. The standard names barrier guards, two-hand tripping devices, and electronic safety devices as examples. Guards are to be affixed to the machine where possible and must not create a hazard themselves. For the point of operation, the guarding device must conform to any appropriate standards, or, when there is none, be designed so the operator cannot place any part of the body in the danger zone during the operating cycle.

**Mechanical power presses (1910.217).** This is the most detailed OSHA rule that directly addresses electronic safeguarding. It covers point-of-operation guarding devices including presence-sensing devices (light curtains), control reliability (a failure in the control system must not prevent a normal stop, and must prevent a successive stroke until the failure is corrected), presence-sensing device initiation, brake monitoring, and inspection and testing.

**Consensus standards used with PLC safeguarding**

| Standard | Content |
| --- | --- |
| ANSI B11.0 | Safety of machinery, general requirements and risk assessment |
| ANSI B11.19 | Performance criteria for safeguarding |
| ANSI B11.26 | Functional safety for equipment, including safety control system design |
| ANSI/A3 R15.06 | Industrial robots and robot systems safety requirements (the US adoption of ISO 10218-1 and -2) |
| ISO 13849-1 / IEC 62061 | Safety-related control system design |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts |
| NFPA 79 | Electrical standard for industrial machinery |

OSHA does not generally incorporate these standards into binding regulation for all machines, but it commonly references them as evidence of recognized hazards and feasible abatement, particularly when citing the General Duty Clause.

**Worked example: minimum safety distance for a light curtain (ISO 13855 method)**

The minimum distance $S$ between a light curtain and the hazard is:

$$S = K \cdot T + C$$

where $K$ is the approach speed (2000 mm/s initially), $T$ is the total stopping time of the safeguarded system, and $C$ is the intrusion distance, which depends on the detection capability $d$ of the device.

For a light curtain with 30 mm detection capability ($C = 8(d - 14)$ for $d \le 40$ mm):

$$C = 8 \times (30 - 14) = 128\ \text{mm}$$

Suppose the light curtain response time is 20 ms and the machine, including safety PLC or relay processing, contactor drop-out, and braking, stops in 180 ms, so $T = 0.200$ s:

$$S = 2000 \times 0.200 + 128 = 528\ \text{mm}$$

Because $S$ exceeds 500 mm, the calculation may be repeated with $K = 1600$ mm/s:

$$S = 1600 \times 0.200 + 128 = 448\ \text{mm}$$

The standard sets a minimum of 500 mm when this lower value of $K$ is used, so the installed distance is at least 500 mm. If the stopping time increases (worn brake, longer PLC response), the required distance grows, which is why stop time is measured, recorded, and re-verified periodically.

OSHA's press standard uses a hand-speed constant of 63 inches per second (1.6 m/s) multiplied by the press stop time to compute the safety distance of a presence-sensing device [verify against the text of 1910.217 and its appendix for the specific application].

**Output**

| Quantity | Value |
| --- | --- |
| Intrusion distance C | 128 mm |
| Total stop time T | 0.200 s |
| Calculated S (K = 2000 mm/s) | 528 mm |
| Recalculated S (K = 1600 mm/s) | 448 mm |
| Distance to install | at least 500 mm |

**Control design implications**

- Safeguard interlocks and presence-sensing devices should connect to a safety-rated controller or safety relay, not to standard PLC inputs alone.
- Stop-time measurement should include the full chain (sensor response, logic, output devices, mechanical stopping), and the value should be recorded and checked at defined intervals.
- Bypass, muting, and mode-selection functions should be controlled so that they cannot leave a hazard unguarded.
- Reset of a tripped safeguard should be a deliberate action from a location with a view of the danger zone, and it should not by itself restart the machine.

### Electrical Safety: Subpart S (29 CFR 1910.301 to 1910.399) and NFPA 70E

**Design requirements (1910.302 to 1910.308).** The key points for control panels and machine wiring:

- **Acceptable equipment.** Electrical equipment must be free of recognized hazards, and installations must be "acceptable" as defined in 1910.399. In general this means equipment that an NRTL has listed, labelled, certified, or otherwise determined to be safe. Custom-made equipment built for a particular customer can be acceptable if its manufacturer has determined it is safe for its intended use based on test data kept available for OSHA inspection [verify definition text in 1910.399]. An NRTL listing under UL 508A is the usual route for custom industrial control panels.
- **Examination and use (1910.303(b)).** Equipment suitability is judged on factors such as suitability for installation, mechanical strength and durability, wire-bending and connection space, insulation, heating, arcing effects, classification by type, size, voltage, and current capacity. Listed or labelled equipment must be installed and used according to the instructions in the listing or labelling.
- **Disconnecting means marking (1910.303(f)).** Disconnecting means for motors and appliances, and for each service, feeder, or branch circuit at its origin, must be legibly marked to show their purpose, unless the purpose is evident from location and arrangement.
- **Guarding of live parts (1910.303(g)(2)).** Live parts operating at 50 V or more must be guarded against accidental contact, for example by enclosures or by location.
- **Working space (1910.303(g)(1)).** Clear working space is required around equipment likely to need examination, adjustment, servicing, or maintenance while energized.

**Working space example (Table S-1 values)**

| Nominal voltage to ground | Condition 1 | Condition 2 | Condition 3 |
| --- | --- | --- | --- |
| 0 to 150 V | 3 ft (0.9 m) | 3 ft (0.9 m) | 3 ft (0.9 m) |
| 151 to 600 V | 3 ft (0.9 m) | 3.5 ft (1.1 m) | 4 ft (1.2 m) |

Condition 1 means exposed live parts on one side and no live or grounded parts on the other. Condition 2 means exposed live parts on one side and grounded parts on the other. Condition 3 means exposed live parts on both sides. The working space is at least 30 inches wide (or the width of the equipment, whichever is greater) and at least 6.5 feet high, and it must stay clear. For a 480 V panel facing a grounded wall, 3.5 ft of clear depth applies.

- **Grounding (1910.304(f)).** Non-current-carrying metal parts of equipment must be grounded, and the grounding path must be permanent, continuous, and able to carry fault current.
- **Overcurrent protection (1910.304(e)).** Protection must be provided and coordinated with conductor and equipment ratings.

**Safety-related work practices (1910.331 to 1910.335).**

| Provision | Content |
| --- | --- |
| 1910.332 | Training for employees exposed to electrical hazards, including qualified and unqualified persons |
| 1910.333(a) | Live parts must be de-energized before work on or near them, unless de-energizing creates a greater hazard or is infeasible |
| 1910.333(b) | Lockout/tagout practices for electrical work on de-energized equipment |
| 1910.333(c) | Only qualified persons may work on or near exposed energized parts, with specific precautions |
| 1910.335 | Safeguards for personnel protection, including protective equipment and alerting techniques |

**NFPA 70E and arc flash.** OSHA does not formally enforce NFPA 70E, but it recognizes it as an industry consensus standard and can use it as evidence of recognized hazards and feasible measures. Employers must also assess hazards and select PPE under 1910.132, with a written certification of the hazard assessment. NFPA 70E's approach is built around establishing an electrically safe work condition (lockout/tagout, verification of absence of voltage), an arc flash risk assessment, an energized electrical work permit when energized work is justified, and arc-rated PPE selected from the incident energy analysis or the standard's PPE category tables. The NEC also requires field-applied arc flash warning labels on certain equipment, including industrial control panels, that is likely to require examination while energized (NEC 110.16) [verify against the NEC edition adopted locally]. NFPA 70E is revised on a three-year cycle, so confirm the current edition.

**Design practices that reduce energized-work exposure during PLC maintenance**

- Provide an external, door-mounted programming or Ethernet port so that engineers can connect a laptop without opening the enclosure.
- Use finger-safe (touch-protected) terminals, internal barriers, and shrouded DIN-rail components so troubleshooting can happen with a lower hazard level.
- Group control-voltage and power-voltage areas separately, and provide clear voltage labelling.
- Provide test points and status indicators so diagnostics do not require probing inside live areas.
- Follow listing and labelling requirements for panel construction (UL 508A), and place arc flash and shock warning labels where required.

### Process Safety Management: 29 CFR 1910.119

Facilities that handle listed highly hazardous chemicals at or above threshold quantities, or flammable liquids and gases at 10,000 pounds or more, fall under Process Safety Management (PSM). PLCs, distributed control systems, and safety instrumented systems (SIS) are central to several PSM elements:

| PSM element | Control system relevance |
| --- | --- |
| Process safety information | Documentation of safety systems, including interlocks, detection, and suppression, and the codes and standards used for design |
| Process hazard analysis | Identifies where instrumented protection layers are required |
| Operating procedures | Safe operating limits, consequences of deviation, and steps to correct deviations |
| Training | Operators and maintenance staff trained on the control system and its safety functions |
| Mechanical integrity | Inspection and testing of controls, alarms, interlocks, and emergency shutdown systems, following recognized and generally accepted good engineering practices |
| Management of change | Review and authorization of changes to technology, equipment, and procedures before implementation |
| Pre-startup safety review | Confirms construction, procedures, and training are in place for new or modified facilities |
| Compliance audits | Periodic checks of PSM compliance, with documented findings and responses |

[Inference] Changes to control logic, setpoints, alarm limits, and bypass states fall under management of change in practice, and many facilities treat them that way, even where the regulatory text speaks in terms of technology, equipment, and procedures. Functional safety standards such as ISA/IEC 61511 for process-industry safety instrumented systems are commonly used as recognized and generally accepted good engineering practice for SIS design, proof testing, and bypass management.

**PLC engineer practices under PSM**

- Maintain a safety requirements specification for each safety instrumented function (trigger, safe state, response time, required integrity).
- Record proof-test intervals and results for sensors, logic solvers, and final elements.
- Control access to application programs, require a change request, review, test, and approval before download, and keep version history.
- Track temporary bypasses and overrides with authorization, compensating measures, and time limits.
- Keep alarm limits and trip setpoints under change control.

### Industrial Robots and Automated Systems

OSHA has no standalone standard for industrial robots. It addresses robot hazards through the General Duty Clause, machine guarding, lockout/tagout, and electrical rules, and its Technical Manual provides guidance on robot systems. Consensus standards, notably ANSI/A3 R15.06 and the ISO 10218 series, define the design expectations, and ISO/TS 15066 covers collaborative operation (safety-rated monitored stop, hand guiding, speed and separation monitoring, power and force limiting).

For PLC-integrated cells:

- Perform and document a risk assessment for the whole cell, including interactions between robots, conveyors, tooling, and operators.
- Implement safeguarding (fencing, interlocked gates, light curtains, scanners) through safety-rated components and logic.
- Provide a defined restart procedure after a safeguard trips, and keep the reset outside the hazard zone.
- Include teach-mode and maintenance-mode behaviour (enabling devices, reduced speed) in the risk assessment.
- Recognize that driverless vehicles and mobile robots are generally addressed by separate consensus standards.

### Documentation, Training, and Records

| Requirement | Source | Typical record |
| --- | --- | --- |
| Energy control procedures | 1910.147 | Machine-specific procedures, device inventory |
| Periodic LOTO inspection | 1910.147(c)(6) | Annual inspection certification |
| LOTO training | 1910.147(c)(7) | Training certification for authorized and affected employees |
| PPE hazard assessment | 1910.132(d) | Written certification of the assessment |
| Electrical safety training | 1910.332 | Training records |
| Injury and illness records | Part 1904 | OSHA 300 log, 300A summary, 301 incident reports |
| PSM documentation | 1910.119 | Process safety information, PHAs, MOC records, test records |
| Machine safeguarding evidence | Consensus standards and good practice | Risk assessment, safety function validation, stop-time tests, change history |

OSHA's rules do not mandate every one of these artifacts for every machine, but consensus standards expect them, and they are the evidence employers rely on when demonstrating compliance during an inspection.

### Other Regulatory Areas Often Touching PLC Systems

| Area | Relevance |
| --- | --- |
| National Electrical Code (NFPA 70) and local adoption | Installation rules enforced by the authority having jurisdiction, with permits and inspections |
| NFPA 79 | Electrical standard for industrial machinery, frequently required by contracts and insurers |
| NFPA 85 and NFPA 86 | Boiler and combustion systems, and ovens and furnaces, including PLC-based burner management and safety interlocks |
| FDA 21 CFR Part 11 and Part 820 | Electronic records and quality management for regulated medical product manufacturing, affecting PLC validation and change control |
| EPA Risk Management Program (40 CFR Part 68) | Accident prevention for certain chemical processes, paralleling PSM |
| FCC Part 15 | Emissions limits for digital devices |
| Critical-infrastructure cybersecurity rules (for example the NERC CIP standards for the bulk electric system) | Sector-specific cybersecurity obligations for control systems [verify applicability by sector] |
| EU Machinery Directive and Regulation, UKCA | CE and UKCA conformity for machinery sold into those markets |
| Canadian provincial occupational health and safety laws | Pre-start health and safety reviews and use of CSA standards, with details varying by province |
| ISO 45001 | Voluntary occupational health and safety management system standard |

Requirements differ by industry, location, and facility, so identify the full set that applies to each project.

### Mapping Regulatory Requirements to PLC Design Decisions

| Regulatory driver | Design response |
| --- | --- |
| Lockout/tagout | Lockable disconnects at every energy source, clear energy source labelling, stored-energy discharge indication, safe restart state, no reliance on control circuit devices as isolation |
| Machine guarding | Safety-rated interlocks and sensors, safety PLC or relay with documented performance level, measured stop time, protected bypass and mode controls |
| Electrical safety (Subpart S) | NRTL-listed or otherwise acceptable components and panels, working clearances, grounding, disconnect marking, arc flash labels, touch-safe design |
| Work-practice rules | External ports, diagnostics visible without opening panels, de-energized procedures for maintenance |
| Process safety management | Management of change for logic and setpoints, bypass control, SIS testing, documentation |
| Recordkeeping and training | Access control, version history, procedures and training aligned to the real control system |

### Compliance Workflow

```mermaid
flowchart TD
    A["Identify applicable laws and standards: federal, State Plan, local, industry"] --> B["Assess hazards and tasks: operation, servicing, troubleshooting"]
    B --> C["Apply hierarchy of controls: eliminate, substitute, engineer, administer, PPE"]
    C --> D["Specify and design: energy isolation, safeguarding, electrical construction, control logic"]
    D --> E["Verify and validate: stop times, safety functions, listings, working space"]
    E --> F["Document and train: procedures, records, labels"]
    F --> G["Operate, inspect, and audit periodically"]
    G --> H{"Change to machine, process, or software?"}
    H -- "Yes" --> B
    H -- "No" --> G
```

### Common Compliance Gaps

- Treating an emergency stop or PLC output as the lockout point.
- Missing, unlabelled, or non-lockable disconnects and isolation valves, especially for secondary sources such as remote I/O, drives, and auxiliary supplies.
- Energy control procedures that omit stored energy, networked or remote start paths, or secondary power sources.
- Annual periodic inspections missed or undocumented.
- Safeguards bypassed or defeated without compensating measures, or mode selectors that leave hazards unguarded.
- Safety distance calculated once and never re-verified after stopping time changes.
- Safety functions implemented in standard logic without evidence of the required integrity.
- Equipment installed without NRTL listing or an equivalent acceptability basis.
- Insufficient working space, blocked panel access, or missing disconnect markings.
- Energized troubleshooting without a documented justification, training, or suitable PPE.
- Uncontrolled program changes, undocumented bypasses, or untested interlocks in PSM facilities.
- Assuming a consensus standard or CE marking replaces compliance with OSHA requirements for the employer.

**Conclusion**

OSHA regulates the employer, but the control system determines whether the employer can comply. Lockout/tagout, machine guarding, electrical safety, and (where applicable) process safety management all depend on design decisions in the PLC, the safety circuits, the panel, and the documentation that supports them. Where OSHA has no specific rule, it uses the General Duty Clause and consensus standards as its yardstick. Penalty amounts, State Plan rules, edition dates, and OSHA interpretations change, so confirm the current text and local requirements for each project and consult qualified safety, legal, or compliance professionals for decisions with legal consequences.

**Related Topics**

- 29 CFR 1910.147 lockout/tagout program development and auditing
- Machine safeguarding methods, safety distance calculation, and stop-time measurement
- ANSI B11.0, B11.19, and B11.26 machine safety standards
- ANSI/A3 R15.06, ISO 10218, and ISO/TS 15066 for robots and collaborative operation
- NFPA 70E electrical safety in the workplace and arc flash risk assessment
- NFPA 79 and UL 508A for machine and panel compliance
- ISO 13849-1, IEC 62061, and functional safety verification
- ISA/IEC 61511 and safety instrumented systems in process facilities
- Process Safety Management and management of change for control systems
- OSHA State Plans and local enforcement differences
- ISO 45001 and occupational health and safety management systems