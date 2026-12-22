## Notable Industrial Cyber Incidents


### Prerequisites and Learning Progression

Study order: first the vocabulary needed to read an incident report, then a method for analyzing any incident, then the incidents in chronological eras, then detailed case studies, and finally the cross-incident patterns and lessons. Each prerequisite below is needed for the sections that follow it.

| Order | Prerequisite | Why it is needed first | Short refresher |
| --- | --- | --- | --- |
| 1 | PLC, HMI, historian, engineering workstation | Incident reports describe attacks in terms of what these devices were made to do | A **PLC** (Programmable Logic Controller) runs control logic on a repeating scan cycle. An **HMI** (Human-Machine Interface) displays and commands the process. A **historian** stores process data. An **engineering workstation** holds project files and downloads logic to PLCs. |
| 2 | The Purdue Model | Attack paths are described as movement between its levels | A reference model that arranges plant networks from Level 0 (sensors and actuators) through Level 1 (controllers), Level 2 (HMIs), Level 3 (site operations), and Level 4 and 5 (business and enterprise), usually with a DMZ between IT and OT. |
| 3 | IT versus OT priorities | Explains why the same malware has different consequences in each domain | OT puts safety and availability ahead of confidentiality, and OT devices have long lifecycles and limited patching. |
| 4 | Safety Instrumented System (SIS) | Some incidents targeted the last layer of protection | A SIS is an independent system of sensors, logic solver, and final elements that drives a process to a safe state when a hazardous condition is detected. |
| 5 | MITRE ATT&CK for ICS vocabulary | Gives a common language for comparing incidents | A public knowledge base of adversary tactics, such as Initial Access, Lateral Movement, Inhibit Response Function, and Impair Process Control. |
| 6 | Ransomware, wiper, and supply chain compromise | Many incidents are IT-borne and affect OT indirectly | **Ransomware** encrypts data for payment. A **wiper** destroys data with no recovery intent. A **supply chain compromise** abuses a trusted vendor or update channel. |

**Key Points**

- If the Purdue levels are unclear, revisit prerequisite 2 before reading the case studies.
- If "Inhibit Response Function" versus "Impair Process Control" is unclear, revisit prerequisite 5. The first removes protection or visibility, the second manipulates the process itself.

### Why Study Incidents

Incidents are the empirical evidence for what adversaries and accidents actually do to control systems. They anchor abstract risk statements in concrete mechanisms.

| Purpose | What incidents provide |
| --- | --- |
| Threat modeling | Real attacker goals, paths, and tooling |
| Control prioritization | Which weaknesses were repeatedly exploited |
| Detection design | Observable events at each stage |
| Consequence analysis | Realistic physical, safety, and business outcomes |
| Awareness and training | Memorable examples for engineers and management |
| Resilience planning | Recovery challenges that were hard in practice |

[Unverified] Casualty, outage, cost, and attribution details differ between sources and change as investigations conclude. Treat all figures below as approximate, and confirm them against primary reports (government advisories, regulator reports, and vendor analyses) before citing them formally. Incidents after the period covered by this material should be checked against current advisories.

### Framework for Analyzing an Incident

Any incident can be broken down with the same questions. Using one template makes incidents comparable.

| Question | What to record |
| --- | --- |
| Who | Actor type: insider, criminal, hacktivist, state-linked, accident |
| Why | Motive: sabotage, extortion, espionage, publicity, error |
| How in | Initial access: phishing, stolen credentials, exposed device, removable media, supply chain, remote access |
| How far | Movement between Purdue levels and what was reached |
| What was done | Action on the process: command, logic change, wipe, encryption, loss of view |
| What failed | Missing controls: segmentation, authentication, monitoring, backups |
| Impact | Safety, environmental, equipment, production, financial, societal |
| Recovery | Time and method to restore, manual fallback available or not |
| Lesson | The generalizable weakness |

#### Impact Classification

| Category | Description | Examples |
| --- | --- | --- |
| Direct process manipulation | Attacker changes physical behavior | Stuxnet, Ukraine 2015 breaker operations |
| Loss of view or control | Operators cannot see or command the process | Ransomware on HMIs and historians |
| Safety system targeting | Protection layer is tampered with | Triton |
| Collateral IT-borne disruption | Malware spreads into or halts operations | NotPetya, WannaCry, Norsk Hydro |
| Precautionary shutdown | Operator stops OT because IT support is lost | Colonial Pipeline |
| Exposed device defacement and tampering | Low-sophistication attacks on internet-facing devices | Unitronics PLC attacks |
| Non-malicious failure | Software or network faults that mimic attacks | Browns Ferry 2006, Northeast blackout 2003 |

### Timeline Overview

```mermaid
timeline
    title Selected Industrial Cyber Incidents
    2000 : Maroochy sewage release
    2003 : Slammer at Davis-Besse
    2010 : Stuxnet
    2014 : German steel mill
    2015 : Ukraine distribution grid
    2016 : Industroyer
    2017 : Triton and NotPetya
    2019 : Norsk Hydro
    2021 : Oldsmar and Colonial Pipeline
    2022 : Industroyer2 and PIPEDREAM
    2023 : Unitronics PLC attacks
    2024 : FrostyGoop
```

### Era 1: Early Incidents and Demonstrations (2000 to 2009)

| Year | Incident | Sector | Vector | What happened | Significance |
| --- | --- | --- | --- | --- | --- |
| 2000 | Maroochy Shire sewage | Wastewater (Australia) | Insider, radio access | A former contractor's employee used stolen SCADA software and a radio link to issue commands to pumping stations, reportedly causing about 800,000 litres of raw sewage to be released over dozens of incidents. He was convicted in 2001. | Textbook insider case. Showed that wireless links and legitimate software are enough for damage. |
| 2003 | Slammer worm at Davis-Besse | Nuclear (US) | Contractor network connection bypassing the firewall | The SQL Slammer worm degraded the plant network and disabled the Safety Parameter Display System and the process computer for hours. The plant was shut down at the time. | Showed that IT worms reach plant systems through uncontrolled connections. |
| 2003 | CSX signaling disruption | Rail (US) | Computer virus (reported as Sobig) | [Unverified] Reported disruption of signaling and dispatching systems on a rail network. | Early example of commodity malware affecting transport operations. |
| 2007 | Aurora generator test | Electric power (test) | Demonstration, not an attack | A controlled test at a US national laboratory showed that rapid, mistimed breaker operations could physically damage a generator. | Demonstrated that cyber commands can cause physical equipment damage. A test, not an incident. |

#### Non-Malicious Events That Resemble Attacks

| Year | Event | Cause | Lesson |
| --- | --- | --- | --- |
| 2003 | Northeast blackout (US and Canada) | A software fault in a utility's alarm system, combined with operational and physical factors, left operators without accurate alarms. It was not a cyber attack. | Loss of alarms and visibility can be as damaging as loss of control. |
| 2006 | Browns Ferry Unit 3 (US nuclear) | Excessive network traffic, attributed to a malfunctioning controller, disrupted a recirculation pump drive controller, leading to a manual shutdown. | Network congestion can disable control devices. Distinguishing faults from attacks needs good logging. |

**Key Points**

- Early incidents already showed the three recurring themes: insiders, uncontrolled network connections, and commodity malware reaching control networks.
- [Inference] Non-malicious failures are frequent, and an incident response process must be able to separate faults from attacks.

### Era 2: Weaponization and Espionage (2010 to 2014)

| Year | Incident | Sector | Vector | What happened | Significance |
| --- | --- | --- | --- | --- | --- |
| 2010 | **Stuxnet** | Uranium enrichment (Iran) | Removable media, multiple Windows vulnerabilities, stolen code-signing certificates | Malware modified Siemens PLC logic that controlled centrifuge drives, while replaying normal-looking data to operators. See the case study below. | First widely known malware built to cause physical damage by modifying PLC logic. |
| 2012 | **Shamoon** | Oil and gas (Saudi Arabia) | Not fully public | Destructive malware overwrote data on a very large number of corporate workstations, reportedly tens of thousands. Variants reappeared in 2016 and 2018. | Showed destructive attacks on energy companies. Primarily IT-side. |
| 2013 to 2014 | **Havex / Dragonfly** | Energy, pharmaceutical, industrial sectors | Spear-phishing, watering holes, trojanized vendor software installers | A remote access trojan with a module that enumerated OPC servers on infected networks. Installers from at least three industrial vendors were reportedly trojanized. | Showed supply chain delivery and reconnaissance of industrial protocols. |
| 2014 | **German steel mill** | Steel production (Germany) | Spear-phishing, then pivot into the plant network | A government annual report described control system components failing, so that a blast furnace could not be shut down in a controlled way, causing major damage. | One of the few public cases of physical damage tied to a cyber intrusion. Details are limited to the report. |

### Era 3: Grid Attacks and Safety System Targeting (2015 to 2017)

| Year | Incident | Sector | Vector | What happened | Significance |
| --- | --- | --- | --- | --- | --- |
| 2015 | **Ukraine power distribution** | Electric distribution | Spear-phishing, stolen credentials, remote access | Operators were locked out while attackers opened breakers through HMIs. Roughly 225,000 customers were reported to lose power for hours. | First publicly confirmed cyber-induced power outage. |
| 2016 | **Ukraine transmission substation (Industroyer / CrashOverride)** | Electric transmission | Compromised network, protocol-native malware | Modular malware spoke grid protocols to open breakers, causing an outage of about an hour in part of Kyiv. | Reusable, protocol-aware attack framework. |
| 2017 | **Triton / Trisis** | Petrochemical | IT compromise, pivot to SIS engineering station | Malware targeted a safety controller and led to unplanned shutdowns. | First known malware aimed at a SIS. |
| 2017 | **WannaCry** | Many sectors | Worm using an SMB vulnerability | Disrupted healthcare and some manufacturers, including reported production stoppages at automotive plants. | Showed that unpatched Windows hosts in plants are exposed to worm outbreaks. |
| 2017 | **NotPetya** | Many sectors | Compromised update of accounting software | Destructive malware disguised as ransomware spread through corporate networks and into operations. Shipping, pharmaceutical, food, and manufacturing firms were affected, with reported losses in the hundreds of millions of USD for some. | Largest collateral damage example. Flat networks and shared domain credentials accelerated spread. |

### Era 4: The Ransomware Era (2018 to 2021)

| Year | Incident | Sector | Vector | What happened | Significance |
| --- | --- | --- | --- | --- | --- |
| 2018 | TSMC malware outbreak | Semiconductor manufacturing | [Unverified] A WannaCry variant reportedly spread through a tool installation | Reported disruption of several fabrication facilities for a short period. | Showed risk from vendor tools connected to production networks. |
| 2019 | **Norsk Hydro (LockerGoga)** | Aluminum and energy | Ransomware via email | Roughly tens of thousands of staff were affected. The company shifted to manual operations in parts of its business. | Showed manual fallback as a resilience strategy. Company transparency was widely noted. |
| 2019 to 2020 | **EKANS / Snake ransomware** | Industrial and other | Ransomware with an industrial process kill list | Researchers reported that the malware terminated processes associated with industrial software before encryption. | Ransomware designed with awareness of industrial environments. |
| 2020 | **US natural gas compression facility** | Pipeline | Spear-phishing link, IT to OT pivot | A government alert described ransomware encrypting IT and OT data, including HMIs and historians. The facility shut down for about two days. | Loss of view caused operational shutdown even without loss of control. Lack of segmentation was cited. |
| 2020 | Israeli water facility attacks | Water | [Unverified] Reported attacks on controllers | Reported attempts to alter chemical dosing and control systems. Attribution reported as Iran-linked. [Unverified] | Early public example of state-linked attacks on water systems. |
| 2021 | **Oldsmar water treatment** | Water (US) | Remote access software | A chemical dosing setpoint was altered remotely and an operator reversed it. See the case study below. | Showed risk from remote access tools and the value of operator vigilance. |
| 2021 | **Colonial Pipeline** | Fuel pipeline (US) | Compromised VPN credential, DarkSide ransomware | Operator halted pipeline operations for about five days. See the case study below. | Clearest case of IT compromise causing an OT shutdown. |
| 2021 | **JBS Foods** | Food processing | Ransomware (REvil) | Plants in several countries were disrupted. A ransom of about 11 million USD was reported as paid. | Showed that food supply chains are exposed. |

### Era 5: Conflict-Linked Operations, Hacktivism, and Pre-Positioning (2022 to present)

[Unverified] Many incidents in this era have partial public information, contested attribution, or claims that are not independently confirmed.

| Year | Incident | Sector | Vector | What happened | Significance |
| --- | --- | --- | --- | --- | --- |
| 2022 | **Viasat KA-SAT** | Satellite communications | Compromise of a management network, wiper on modems | Disruption of satellite modems also cut remote monitoring for a large number of wind turbines in Germany, reportedly several thousand. The turbines kept operating. | Dependency on a communications provider produced OT collateral impact. |
| 2022 | **Industroyer2** | Energy (Ukraine) | Targeted malware for IEC 60870-5-104 | Reported as detected and disrupted before causing an outage. | Continued reuse of protocol-specific tooling. |
| 2022 | **PIPEDREAM / INCONTROLLER** | Cross-sector | Modular framework | Reported by industry researchers and government agencies as capable of interacting with several controller families and protocols, found before use in a destructive attack. | Multi-vendor, reusable ICS attack tooling. |
| 2022 | Toyota supplier shutdown | Automotive | Cyber attack on a supplier | A supplier incident reportedly led Toyota to suspend production at multiple plants in Japan for a day. | Supply chain dependency creates production risk. |
| 2022 | Iranian steel plant claims | Steel | Claimed by a hacktivist group | A group claimed an attack and published video. [Unverified] Physical impact and method are not independently confirmed. | Illustrates claimed physical effects used for publicity. |
| 2023 | **Unitronics PLC attacks** | Water and other | Internet-exposed PLCs with default credentials | A government advisory attributed attacks to an Iran-linked group. A small US water authority switched to manual operation. | Low-sophistication attack with real operational impact. |
| 2023 | Danish energy sector | Energy | Exploitation of firewall vulnerabilities | A national sector report described coordinated compromise of many energy organizations. Some reportedly isolated parts of their networks as a precaution. | Perimeter devices are an access path to OT organizations. |
| 2023 | Polish railway radio stop | Rail | Unauthenticated radio command | [Unverified] Reports described emergency stop signals sent by radio that halted a number of trains. | Unauthenticated legacy signaling is a weakness. |
| 2023 to 2024 | **Volt Typhoon** | Several critical infrastructure sectors | Valid accounts, living-off-the-land techniques | Government advisories described a state-linked actor pre-positioning inside critical infrastructure networks. | Access held for possible future disruption rather than immediate effect. |
| 2024 | Texas water systems | Water (US) | Exposed HMIs | A tank overflow at a small utility and other tampering were reported, with claims by a Russia-linked hacktivist group. [Unverified] Link to a state-linked group was assessed by a security firm. | Small utilities with exposed HMIs are targets. |
| 2024 | **FrostyGoop (BUSTLEHOUND)** | District heating (Ukraine) | Modbus TCP malware | Reported to have caused heating loss to hundreds of apartment buildings for about two days in winter. See the case study below. | First reported malware using Modbus TCP against a heating system. |
| 2024 | Fuxnet | Sensor networks (Russia) | Claimed attack | A group claimed to have disabled a large network of sensors and gateways. [Unverified] Scope and impact come largely from the claimants. | Shows destructive claims against IoT and OT gateways. |
| 2024 | IOCONTROL | Fuel systems | Custom IoT and OT malware | [Unverified] A security firm linked the malware to an Iran-associated group targeting fuel management devices. | Continued targeting of exposed IoT and OT devices. |
| 2025 | Norwegian dam valve | Hydropower and fish farming | [Unverified] Remote control of an exposed system | Reported as a valve opened for several hours with no harm. Attribution to pro-Russian actors was reported by Norwegian authorities. [Unverified] | Low-impact but illustrates exposed control interfaces on water infrastructure. |
| 2025 | Manufacturing disruptions (examples include Jaguar Land Rover, Asahi, and Nucor) | Automotive, beverage, steel | Ransomware or intrusion on IT systems | [Unverified] Reported production halts lasting days to weeks. Reported economic impact for the largest cases was in the range of billions of GBP for the UK automotive example. Confirm against current reports. | Confirms that IT compromise remains the dominant cause of large operational outages in manufacturing. |

### Case Study 1: Maroochy Shire (2000)

| Element | Detail |
| --- | --- |
| Actor | Former employee of a contractor who installed the control system |
| Motive | Grievance, reportedly after being refused employment by the local council |
| Access | A laptop with stolen control software and a radio transmitter, used to talk to pumping station controllers |
| Actions | Issued commands that altered pump behavior and suppressed alarms, causing sewage overflows |
| Impact | Roughly 800,000 litres of untreated sewage released into the environment |
| Detection | Operators noticed pump faults and communication anomalies over weeks, and investigators eventually traced the radio activity |

**Key Points**

- Insiders and former contractors know the system and often retain access, software, and credentials.
- Radio and telemetry links are part of the attack surface.
- Alarms were disabled, which is an early example of what is now called *Inhibit Response Function*.

### Case Study 2: Stuxnet (2010)

Stuxnet was discovered in 2010. It combined multiple Windows weaknesses with a payload that targeted specific Siemens controllers connected to specific frequency converter drives.

| Phase | Reported behavior |
| --- | --- |
| Delivery | Spread through removable media using a Windows shortcut-file vulnerability, and across networks using other vulnerabilities and shared resources |
| Trust abuse | Used stolen code-signing certificates so that drivers appeared legitimate |
| Targeting | Checked for specific Siemens engineering software, specific controller models, and specific drive configurations before activating the payload |
| Interception | Replaced a communication library used by the engineering software so that it could inject malicious blocks into the PLC and hide them from engineers who viewed the logic |
| Payload | Modified the frequency commanded to centrifuge drives. Public analyses describe a normal operating frequency near 1,064 Hz, with excursions reported to about 1,410 Hz and down to about 2 Hz before returning to normal |
| Concealment | Recorded normal sensor data and replayed it to operators during the attack |
| Impact | [Unverified] Reports said on the order of a thousand centrifuges were damaged. Numbers come from various sources |
| Attribution | [Unverified] Widely reported in the press as a US and Israeli operation. Governments have not formally confirmed it in a way that settles the question |

**Key Points**

- It combined **manipulation of control** with **manipulation of view**, so operators saw normal data while the process was being driven out of limits.
- It targeted the engineering software and the project, not just the PLC.
- Air-gapped networks were crossed using removable media, which is why isolation by policy alone is not a defense.

#### Record-and-Replay Concept

The concept behind view manipulation can be shown with pseudocode. This illustrates the idea at a conceptual level and does not reproduce any malware.

```text
Phase A (observe):   store N seconds of real sensor readings in a buffer
Phase B (attack):    command the process outside normal limits
                     while the displayed value = replay(buffer)
Operators and logic that rely only on the displayed value see "normal".
```

Defenses rely on **independent verification**: separate sensors, vibration or power measurements that disagree with the replayed value, hardwired protection that does not depend on the compromised path, and integrity checks of controller logic.

### Case Study 3: Ukraine Power Distribution (2015)

```mermaid
flowchart TD
    A["Spear-phishing with macro documents"] --> B["BlackEnergy 3 foothold in business network"]
    B --> C["Credential harvesting including VPN credentials"]
    C --> D["Access to SCADA network via VPN and remote tools"]
    D --> E["Remote HMI control: breakers opened"]
    D --> F["Firmware overwrite of serial-to-Ethernet converters"]
    D --> G["KillDisk wiper on workstations and UPS reconfiguration"]
    D --> H["Telephone flood on call centers"]
    E --> I["Power outage"]
    F --> J["Remote control path lost, slower recovery"]
    G --> J
    H --> K["Customers cannot report outages"]
    J --> L["Manual restoration at substations"]
```

| Element | Detail |
| --- | --- |
| Actors | Reported by government and industry analysts as a state-linked group commonly called Sandworm. [Unverified] Attribution rests on public reports |
| Preparation | Intrusion reportedly began months before the attack, with reconnaissance of networks and operator procedures |
| Access | Spear-phishing, then stolen credentials and VPN access into the SCADA network |
| Execution | Attackers used the operators' own HMI tools to open breakers, and in some cases took mouse control of operator sessions |
| Recovery denial | Firmware on serial-to-Ethernet converters was overwritten, making devices unusable remotely. Wiper tools disabled workstations |
| Impact | Roughly 225,000 customers lost power across three regional companies, for periods reported as one to six hours |
| Recovery | Operators switched to manual operation at substations |

**Key Points**

- The attack used **legitimate remote access and operator tools** rather than exotic exploits against PLCs.
- The ability to restore manually was a key resilience factor. Companies with manual fallback recovered faster.
- The remote access path crossed from the business network into the SCADA network with credentials that did not require a second factor.

### Case Study 4: Triton / Trisis (2017)

| Element | Detail |
| --- | --- |
| Target | A Schneider Electric Triconex safety controller family at an industrial facility reported to be in the Middle East |
| Objective | Public analyses suggest the aim was to reprogram safety controllers, potentially allowing a hazardous condition to occur without protection. [Inference] This is an analytical interpretation of the malware's design |
| Access | Compromise of the corporate network, then the plant network, then an engineering workstation with access to the safety controllers |
| Technique | Malware communicated with controllers through the vendor's engineering protocol and exploited a firmware weakness (since patched) to run injected code |
| Condition | Reports indicated that the controllers' key switch was in the programming position, which permits changes. [Unverified] |
| Discovery | Unplanned shutdowns occurred in 2017, and investigation revealed the malware. Public analyses suggest a flaw in the attacker's code caused the safety controllers to fail safe |
| Attribution | A cybersecurity firm linked it to a Russian research institute, and US authorities later sanctioned the institute and indicted individuals. [Unverified] Details derive from government statements |

**Key Points**

- The **independence of the SIS from the control network** is a design assumption. Triton shows that the assumption holds only when it is enforced by network architecture and by physical controls such as the key switch.
- A safety function that is quietly altered is more dangerous than one that is visibly disabled.
- The shutdown that exposed the attack was an unintended safe outcome, not a detection.

#### Programmable Logic Protection Illustration

The following Structured Text sketch is an educational illustration of a **program-mode alarm** that raises an alert if a safety-related controller is left in a modifiable state. Real safety PLCs provide certified functions, and this code does not replace them. Function and tag names vary by platform.

```pascal
FUNCTION_BLOCK FB_ModeWatch
VAR_INPUT
    KeyInRun       : BOOL;   // hardwired or system input: TRUE when the key switch is in RUN
    DownloadActive : BOOL;   // platform diagnostic: TRUE while a program download is in progress
    ChangeWindow   : BOOL;   // TRUE only during an approved change window
    GracePeriod    : TIME := T#5m;
END_VAR
VAR_OUTPUT
    ModeAlarm      : BOOL;
    Unapproved     : BOOL;
END_VAR
VAR
    tNotRun : TON;
END_VAR

// Timer runs while the key is out of RUN
tNotRun(IN := NOT KeyInRun, PT := GracePeriod);

// Alarm if the key stays out of RUN beyond the grace period
ModeAlarm := tNotRun.Q;

// Separate high-priority alert for any download outside a change window
Unapproved := DownloadActive AND NOT ChangeWindow;
```

### Case Study 5: Colonial Pipeline (2021)

| Element | Detail |
| --- | --- |
| Actor | A ransomware group known as DarkSide, operating as ransomware-as-a-service |
| Access | A compromised VPN account without multi-factor authentication, reported by the company's executives to be from a legacy profile. [Unverified] Password origin reported as exposure in a separate leak |
| Activity | Data theft and ransomware on business systems |
| Decision | The operator halted pipeline operations as a precaution. Public statements indicated the OT was not directly compromised, and that billing and related systems could not safely support operations |
| Duration | Operations restarted after about five days, with normal supply recovering over the following days |
| Scale | A pipeline system of about 5,500 miles, reported to carry roughly 45 percent of the fuel supply to the US East Coast |
| Ransom | About 75 bitcoin reported as paid. US authorities reported recovering a large portion |
| Wider impact | Fuel shortages, price rises, and panic buying in several states, and a policy response from governments |

**Example**

Using reported approximate figures, the fraction of the ransom that authorities recovered:

$$f_{recovered} = \frac{63.7}{75} \approx 0.85$$

**Output**

About 85 percent of the bitcoin was reported recovered. Because the bitcoin price fell between payment and recovery, the dollar value recovered was reported as lower than the value paid, at about 2.3 million USD against about 4.4 million USD. The figures are approximate and from public reporting.

**Key Points**

- This was the clearest case of **IT dependency**. The control system was not reported compromised, but operations stopped because the business could not bill and track product.
- A single remote access account without a second factor was reported as the entry point.
- Decision-makers needed confidence in OT isolation and a plan to operate without business systems, and neither was available.

### Case Study 6: Oldsmar Water Treatment (2021)

| Element | Detail |
| --- | --- |
| Facility | A small municipal water treatment plant in Florida |
| Event | A remote user took control of an operator workstation and changed the sodium hydroxide dosing setpoint from about 100 parts per million to about 11,100 parts per million. [Unverified] Figures from public statements |
| Detection | An operator watching the screen saw the cursor moving and reversed the change. Reporting indicated the same activity was noticed earlier in the day |
| Access | Remote access software on workstations. Reports cited shared passwords and an outdated operating system |
| Safeguards | Other process monitoring and the downstream water quality checks gave additional time to respond. [Inference] Public statements said the change would have taken time to affect the water supply |
| Attribution | [Unverified] The initial cause was not conclusively established in public sources. Later analysis discussed alternatives, including operator error or a different access path, so it should be treated as a disputed case |

**Key Points**

- Even if the cause is disputed, the incident illustrates a **setpoint with no independent range limit** and a workstation reachable by remote access.
- Operator attention was the final safeguard, which should not be the only one.

#### Setpoint Guard Example

A common defensive design puts engineering limits and a rate limit between the requested setpoint and the value used by the process. The following Structured Text sketch is educational and not a certified safety function.

```pascal
FUNCTION_BLOCK FB_SetpointGuard
VAR_INPUT
    Requested   : REAL;           // value requested from HMI or network
    EngMin      : REAL := 50.0;   // lowest valid setpoint
    EngMax      : REAL := 200.0;  // highest valid setpoint
    MaxRatePerS : REAL := 1.0;    // allowed change per second
    ScanTimeS   : REAL := 0.1;    // scan time in seconds
    SafeDefault : REAL := 100.0;  // value used at first start
    AckAlarm    : BOOL;
END_VAR
VAR_OUTPUT
    Active      : REAL;           // value actually used by the control logic
    Rejected    : BOOL;
    RejectAlarm : BOOL;
END_VAR
VAR
    Init   : BOOL := FALSE;
    Target : REAL;
    Step   : REAL;
END_VAR

IF NOT Init THEN
    Active := SafeDefault;
    Init := TRUE;
END_IF;

Rejected := (Requested < EngMin) OR (Requested > EngMax);

IF Rejected THEN
    RejectAlarm := TRUE;      // latched until acknowledged with a valid request
    Target := Active;         // hold the last valid value
ELSE
    Target := Requested;
END_IF;

IF AckAlarm AND NOT Rejected THEN
    RejectAlarm := FALSE;
END_IF;

Step := MaxRatePerS * ScanTimeS;

IF Target > Active + Step THEN
    Active := Active + Step;
ELSIF Target < Active - Step THEN
    Active := Active - Step;
ELSE
    Active := Target;
END_IF;
```

**Example**

The guard receives an Oldsmar-style request while $Active = 100$, with a limit of $EngMax = 200$, $MaxRatePerS = 1.0$, and $ScanTimeS = 0.1$.

| Scan | Requested | Rejected | Active | Alarm |
| --- | --- | --- | --- | --- |
| 1 | 11,100 | Yes | 100.0 | Raised |
| 2 | 11,100 | Yes | 100.0 | Raised |
| 3 | 105 | No | 100.1 | Latched until acknowledged |
| 4 | 105 | No | 100.2 | Latched until acknowledged |

The step per scan is $Step = 1.0 \times 0.1 = 0.1$ ppm. A valid change of 5 ppm therefore takes:

$$n = \frac{5}{0.1} = 50\ \text{scans} = 5\ \text{s}$$

**Output**

The out-of-range request is ignored and alarmed. A valid change is ramped smoothly rather than applied instantly.

**Key Points**

- This guard lives in the same PLC an attacker may control. If the attacker can modify the logic (as in Stuxnet), the guard can be removed. For high-consequence limits, add independent protection such as a hardwired limit device, a physical capacity limit on the dosing pump, or a SIS.
- The best limits come from the process hazard analysis, not from convenience.

### Case Study 7: FrostyGoop (2024)

| Element | Detail |
| --- | --- |
| Target | A district heating company in a Ukrainian city |
| Timing | January 2024, during cold weather |
| Impact | Heating reportedly lost to hundreds of apartment buildings for around two days |
| Technique | Malware that sends Modbus TCP commands to controllers, reportedly causing devices to report inaccurate measurements and to stop heating |
| Access | A security firm assessed that the attackers had access to the network for months before the event, possibly through a vulnerable network router. [Unverified] Public details are limited |
| Attribution | Not conclusively attributed in the public reports covered here |
| Significance | A malware family that uses a standard, unauthenticated industrial protocol directly against devices and does not depend on exploiting a software vulnerability in them |

**Key Points**

- Modbus TCP has no authentication in its base specification, so a reachable controller accepts well-formed commands. Protection comes from segmentation, access control, and monitoring.
- Heating, water, and other municipal services have limited security resources, and winter timing raises the human impact.

### Cross-Incident Analysis

#### Root Causes and Contributing Factors

| Weakness | Incidents where it appears |
| --- | --- |
| Uncontrolled or weakly controlled remote access | Ukraine 2015, Colonial Pipeline, Oldsmar, US gas compression 2020 |
| Stolen or shared credentials, missing multi-factor authentication | Ukraine 2015, Colonial Pipeline, Oldsmar |
| Flat networks and weak IT/OT separation | NotPetya, Norsk Hydro, US gas compression 2020, Davis-Besse |
| Default credentials on internet-exposed devices | Unitronics 2023, Texas water 2024 |
| Unauthenticated industrial protocols | Maroochy (radio), Industroyer, FrostyGoop, Polish railway radio |
| Removable media and engineering tools as carriers | Stuxnet |
| Supply chain and trusted update channels | Havex, NotPetya |
| Insecure safety system configuration and access | Triton |
| Dependence on IT or communications for OT operation | Colonial Pipeline, Viasat, Toyota supplier |
| Lack of manual fallback or tested recovery | Several ransomware cases (positive example: Norsk Hydro operating manually) |
| Insider knowledge and retained access | Maroochy |

#### Comparison Matrix

| Incident | Initial access | Main OT effect | Impact category | Physical consequence |
| --- | --- | --- | --- | --- |
| Maroochy 2000 | Radio and stolen software | Pump control manipulated | Direct manipulation | Environmental release |
| Stuxnet 2010 | Removable media and Windows flaws | PLC logic modified | Direct manipulation with concealment | Equipment damage (reported) |
| Ukraine 2015 | Phishing, credentials, VPN | Breakers opened remotely | Direct manipulation, loss of control | Power outage |
| Ukraine 2016 | Compromised network | Protocol-native commands | Direct manipulation | Power outage |
| Triton 2017 | IT intrusion, pivot to engineering station | Safety controller tampered | Safety system targeting | Unplanned shutdowns |
| NotPetya 2017 | Compromised software update | Systems wiped | Collateral disruption | Production stoppages |
| US gas compression 2020 | Phishing link | HMIs and historians encrypted | Loss of view | Shutdown of about two days |
| Colonial 2021 | VPN credential | None reported on OT | Precautionary shutdown | Fuel supply disruption |
| Oldsmar 2021 | Remote access software | Setpoint changed | Direct manipulation (reversed) | None |
| Unitronics 2023 | Exposed PLC with default password | HMI defaced, process disrupted | Exposed device tampering | Manual operation |
| FrostyGoop 2024 | Network access, Modbus TCP | Controller commands | Direct manipulation | Heating loss |

#### ATT&CK for ICS Mapping

Technique names are listed for readability. Numeric identifiers change between versions, so confirm them against the published matrix.

| Tactic | Incidents that illustrate it | Example technique names |
| --- | --- | --- |
| Initial Access | Ukraine 2015, Colonial, Oldsmar, Unitronics | Spearphishing Attachment, External Remote Services, Internet Accessible Device, Valid Accounts |
| Execution | Stuxnet, Ukraine 2015 | Program Download, Change Operating Mode, User Execution |
| Persistence | Stuxnet, Triton | Modify Program, Project File Infection |
| Lateral Movement | NotPetya, Ukraine 2015 | Remote Services, Valid Accounts, Default Credentials |
| Evasion | Stuxnet | Spoof Reporting Message, Masquerading |
| Inhibit Response Function | Ukraine 2015, Triton, Maroochy | Alarm Suppression, Block Command Message, Device Restart/Shutdown, Modify Alarm Settings |
| Impair Process Control | Stuxnet, Ukraine 2015, FrostyGoop, Oldsmar | Unauthorized Command Message, Modify Parameter, Manipulation of Control |
| Impact | All | Loss of View, Loss of Control, Loss of Availability, Damage to Property, Loss of Productivity and Revenue |

### Detection Opportunities in Past Incidents

Each incident offered detection points. The table lists observable events that a monitoring program could have used.

| Incident | Observable | Where to observe |
| --- | --- | --- |
| Ukraine 2015 | VPN login from unusual location, remote tool sessions on HMIs, firmware writes to network devices | VPN logs, HMI logs, network monitoring |
| Stuxnet | Unexpected controller block downloads, library file changes on engineering stations, discrepancies between drive speed and reported speed | Controller change logs, file integrity monitoring, independent measurements |
| Triton | Engineering workstation communicating with the safety controllers, controller out of RUN mode | Network monitoring, key switch status input |
| Colonial | Login with a legacy VPN account, unusual data transfers | Identity and VPN logs, egress monitoring |
| Oldsmar | Remote session on an HMI host, large setpoint change | Remote access logs, setpoint change alarms |
| FrostyGoop | Modbus write commands from a new host, unusual register values | Protocol-aware network monitoring |
| Unitronics | Connections to PLC port from the internet, HMI content changes | Perimeter logs, device configuration comparison |

**Key Points**

- Many incidents had long **dwell times** between compromise and effect, which gives defenders time if they can see the activity.
- Detection at the OT layer works well because traffic is repetitive, so new talkers, new function codes, and mode changes stand out.

### Worked Example: Timing Analysis of an Incident

**Scenario:** A fictional manufacturer suffers an intrusion that leads to a production stoppage. The illustrative timestamps are from an incident log.

| Event | Time |
| --- | --- |
| Initial compromise through phishing | Day 0, 09:00 |
| First lateral movement into the plant network | Day 12, 14:00 |
| Ransomware execution | Day 20, 02:00 |
| Operators notice HMI failures | Day 20, 02:30 |
| Incident declared and network isolated | Day 20, 04:00 |
| Production restored on manual control | Day 20, 20:00 |
| Systems fully restored from backups | Day 24, 08:00 |

Define dwell time, detection delay after impact, containment time, and recovery time:

$$T_{dwell} = t_{execution} - t_{compromise}$$



$$T_{detect} = t_{noticed} - t_{execution}$$



$$T_{contain} = t_{isolated} - t_{noticed}$$



$$T_{recover} = t_{restored} - t_{isolated}$$

Calculation:

$$T_{dwell} = 20\ \text{days} + 2\ \text{h} - 9\ \text{h} = 19\ \text{days} + 17\ \text{h} = 473\ \text{h}$$



$$T_{detect} = 0.5\ \text{h}$$



$$T_{contain} = 1.5\ \text{h}$$



$$T_{recover,\,manual} = 16\ \text{h}, \qquad T_{recover,\,full} = 4\ \text{days} + 4\ \text{h} = 100\ \text{h}$$

**Output**

| Metric | Value | Interpretation |
| --- | --- | --- |
| $T_{dwell}$ | 473 h | The attacker had almost 20 days in which detection could have occurred |
| $T_{detect}$ | 0.5 h | Operators noticed effects quickly, but only after impact |
| $T_{contain}$ | 1.5 h | Fast isolation |
| $T_{recover,manual}$ | 16 h | Manual operation reduced the production loss |
| $T_{recover,full}$ | 100 h | Full restoration took over four days |

A simple cost model for the incident is:

$$C_{incident} = C_{downtime} + C_{recovery} + C_{ransom} + C_{legal}$$

Assuming illustrative values of 40,000 USD per hour for 16 hours of lost production before manual operation, 250,000 USD for recovery work, no ransom paid, and 60,000 USD for legal and regulatory costs:

$$C_{incident} = 40{,}000 \times 16 + 250{,}000 + 0 + 60{,}000 = 950{,}000\ \text{USD}$$

All values are invented for the calculation. [Inference] The long dwell time compared with a short detection-after-impact time is a common pattern, and it suggests that monitoring effort is better spent on early-stage activity than on the final event.

### Lessons Across Incidents

| Lesson | Evidence |
| --- | --- |
| Remote access is a repeated entry point and needs strong authentication and monitoring | Ukraine 2015, Colonial, Oldsmar |
| Segmentation limits both malware spread and attacker movement | NotPetya, Norsk Hydro, US gas compression 2020 |
| Operators need manual fallback and practiced recovery | Ukraine 2015, Norsk Hydro |
| Backups and known-good configurations must be offline and tested | Several ransomware cases |
| Safety systems need physical and network independence | Triton |
| Independent measurements detect falsified data | Stuxnet |
| Exposed devices with default credentials get attacked quickly | Unitronics, Texas water |
| Third-party and supply chain dependencies extend the attack surface | Havex, NotPetya, Viasat, Toyota supplier |
| Fixing the physical process limits helps when logic is attacked | Oldsmar, Aurora demonstration |
| Public sharing of incident details helps the whole community | Norsk Hydro, advisories on gas compression and Unitronics |

### Common Misconceptions

| Misconception | Reality from the incidents |
| --- | --- |
| "ICS attacks are always highly sophisticated." | Many impactful incidents used phishing, stolen credentials, remote tools, and default passwords. |
| "If the OT was not compromised, we are safe." | Colonial and others stopped operations because IT dependencies failed. |
| "Air gaps prevent attacks." | Stuxnet and Davis-Besse show that media and uncontrolled links cross air gaps. |
| "Only large operators are targeted." | Small utilities with exposed devices are repeatedly affected. |
| "Safety systems are immune." | Triton targeted safety controllers. |
| "An incident always means a malicious attacker." | Browns Ferry and the 2003 blackout show that faults can resemble attacks. |
| "Physical consequences are routine." | [Inference] Public cases of confirmed physical damage from a cyber attack are rare. Most impact is outage and recovery cost. |

### Checkpoint Questions

1. Why did Colonial Pipeline halt operations even though its control systems were not reported compromised?

   *Answer:* Business systems needed to bill and track product were affected by ransomware, and the operator could not safely continue without them, so it shut down as a precaution.
2. What two attacker goals did Stuxnet combine, and why does that combination matter?

   *Answer:* Manipulation of control (changing drive frequencies) and manipulation of view (replaying normal data). Operators and logic that relied on displayed values saw nothing abnormal.
3. What made the Ukraine 2015 attack difficult to recover from quickly?

   *Answer:* Attackers overwrote firmware on serial-to-Ethernet converters and wiped workstations, removing remote control paths, so operators had to restore manually at substations.
4. In the setpoint guard example, how many scans does a valid 5 ppm change take with a rate limit of 1 ppm per second and a 0.1 s scan time?

   *Answer:* $Step = 1.0 \times 0.1 = 0.1$ ppm per scan, so $n = 5 / 0.1 = 50$ scans, which is 5 s.
5. Why is the Triton key switch detail important?

   *Answer:* A controller left in a programmable position allows changes to its logic, so a protective physical control was not applied, and the attack required a path to the engineering interface.
6. A fictional incident has compromise at hour 0, ransomware at hour 300, and detection at hour 301. What is the dwell time and detection delay after impact?

   *Answer:* Dwell time is 300 h and detection delay after impact is 1 h.
7. Why are Unitronics-style attacks significant even though they are technically simple?

   *Answer:* Default credentials on internet-exposed PLCs allowed real operational disruption, showing that basic exposure creates risk without advanced tooling.
8. Why is a range check inside the PLC not enough on its own for a high-consequence limit?

   *Answer:* An attacker who can change the PLC logic can remove the check, so critical limits also need independent protection such as hardwired devices, physical limits, or a safety system.

**Conclusion**

Notable industrial cyber incidents show a progression from insiders and accidental worm outbreaks, through weaponized malware aimed at specific PLCs, to grid attacks, safety system targeting, large-scale ransomware, and conflict-linked and hacktivist activity against exposed devices. The recurring causes are mundane: remote access without strong authentication, flat networks, default credentials, unauthenticated protocols, and dependence on IT systems. The rarest cases, with direct physical manipulation, show the ceiling of what is possible, but the common cases show where defenses pay off first. Studying incidents with a consistent template turns them from stories into evidence for threat modeling, detection design, and resilience planning.

**Related Topics**

- ICS and OT threat landscape and threat actor profiles
- MITRE ATT&CK for ICS and detection coverage mapping
- Network segmentation, the Purdue model, and industrial DMZ design
- Secure remote access for operational technology
- Industrial protocol security (Modbus, DNP3, OPC UA, CIP Security)
- PLC hardening: key switch modes, access control, logic integrity checking
- Safety system security and the interaction of cybersecurity with functional safety
- Incident response, manual operation, and recovery planning for control systems
- Backup and restoration of PLC projects and configurations
- Supply chain security for control system software and firmware
- ISA/IEC 62443 zones, conduits, and security levels