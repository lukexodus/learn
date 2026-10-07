## Nation-State and APT Campaigns Against Critical Infrastructure


### Overview

Nation-state actors and Advanced Persistent Threats (APTs) represent the most capable and consequential category of threat actor targeting Industrial Control Systems (ICS) and critical infrastructure. Unlike opportunistic attacks, these campaigns are characterized by sustained funding, patient multi-year operations, deep research into specific vendor equipment and proprietary protocols, and objectives tied to geopolitical strategy rather than immediate financial return. This item surveys the major documented campaigns chronologically, extracts common tradecraft patterns, and examines the strategic logic behind nation-state targeting of critical infrastructure.

### Common Nation-State Campaign Objectives

**Key Points**

- **Espionage**: Collecting intelligence on industrial processes, network topology, and operational capability without necessarily causing disruption.
- **Pre-positioning**: Establishing and maintaining long-term persistent access within critical infrastructure networks specifically to enable future disruption during a crisis or armed conflict, without exercising that access in peacetime.
- **Sabotage**: Direct manipulation or destruction of physical processes, typically reserved for active conflict scenarios or covert action against a specific strategic target.
- **Strategic signaling/deterrence**: Demonstrating capability against an adversary's infrastructure as an implicit warning, without necessarily executing a disruptive attack.

### Stuxnet (Discovered 2010)

**Key Points**

- Targeted Siemens SIMATIC WinCC/Step7 supervisory software and S7-300 series Programmable Logic Controllers (PLCs) controlling gas centrifuges at Iran's Natanz uranium enrichment facility.
- Widely assessed as a joint operation, though no government has formally claimed responsibility; public reporting attributes it to a US-Israeli collaboration. [Unverified: formal state attribution was never officially confirmed by either government; treat attribution as a strong but unconfirmed public-reporting consensus.]
- Technically notable for combining four zero-day Windows vulnerabilities with a specifically crafted payload that reprogrammed PLC logic to intermittently over-speed and under-speed centrifuge rotors while simultaneously feeding falsified "normal operation" readings back to plant operators via the HMI — a technique now commonly referenced as a **process-manipulation-with-deception** pattern, distinct from a simple denial-of-service.
- Propagated via USB removable media to reach the air-gapped operational network, illustrating that physical air-gapping alone does not eliminate ICS attack surface when removable media and engineering laptops cross the gap.
- Widely regarded as the first publicly documented cyberattack causing deliberate physical destruction of equipment via a control-system compromise, establishing a reference case for subsequent OT threat modeling.

### Industroyer / CrashOverride (Deployed 2016)

**Key Points**

- Targeted electrical grid protection relays and used in an attack against a Ukrainian transmission substation, causing a power outage (following an earlier, less technically sophisticated 2015 Ukraine grid attack that relied more on remote access tools and manual switching).
- Notable for directly implementing ICS/OT protocol payloads within the malware itself, including modules speaking IEC 60870-5-101, IEC 60870-5-104, IEC 61850, and OLE for Process Control Data Access (OPC DA) — meaning the malware could natively communicate with grid protection equipment rather than requiring separate manual interaction.
- Publicly attributed by multiple government and vendor sources to a Russia-linked actor associated with prior Ukraine grid intrusions. [Unverified: specific unit/agency-level attribution should be checked against current government advisories, as attribution assessments are periodically updated.]
- Distinguished from Stuxnet by being explicitly designed for repeatable, protocol-generic disruption of grid equipment rather than a single highly bespoke sabotage operation against one facility.

### Triton / TRISIS (Discovered 2017)

**Key Points**

- Targeted Schneider Electric **Triconex Safety Instrumented System (SIS)** controllers at a petrochemical facility in Saudi Arabia.
- Uniquely significant because it specifically targeted safety systems — the last line of defense designed to bring a process to a safe state during a hazardous condition — rather than the primary control system, raising the potential consequence class from operational disruption to physical harm or loss of life had the safety function been successfully disabled during a hazardous process excursion.
- The attack reportedly caused an unintended safety shutdown, which led to the intrusion's discovery, rather than achieving the attacker's presumed objective, illustrating that even sophisticated ICS-specific malware can fail during final execution.
- Publicly attributed by Western governments and security vendors to a Russian state-connected research institute. [Unverified: attribution to a specific research institute rests on vendor/government assessment rather than an admitted or judicially established fact; treat as the prevailing public-reporting consensus.]

### Volt Typhoon (Active Since at Least Mid-2021)

**Key Points**

- A People's Republic of China (PRC) state-sponsored APT — also tracked under aliases including Bronze Silhouette, Vanguard Panda, and Insidious Taurus — assessed as likely affiliated with the PRC's People's Liberation Army or Ministry of State Security. [New Jersey Cybersecurity](https://www.cyber.nj.gov/threat-landscape/nation-state-threat-analysis-reports/china-linked-cyber-operations-targeting-us-critical-infrastructure/volt-typhoon)
- Initial intrusions targeted military networks, utilities, and maritime ports, with known campaigns strategically focused on electric utilities, telecommunication networks, water systems, and transportation hubs.
- Distinguished by its tradecraft: the group relies almost exclusively on living-off-the-land (LOTL) techniques and hands-on-keyboard activity rather than custom malware, meaning it uses legitimate built-in operating system tools and administrative utilities already present on target systems, making detection significantly harder for tools tuned to signature-based malware. [Microsoft](https://www.microsoft.com/en-us/security/blog/2023/05/24/volt-typhoon-targets-us-critical-infrastructure-with-living-off-the-land-techniques/)
- Initial access has been achieved through internet-facing Fortinet FortiGuard devices, and the actor proxies its network traffic through compromised small-office/home-office (SOHO) routers to obscure its origin. [Microsoft](https://www.microsoft.com/en-us/security/blog/2023/05/24/volt-typhoon-targets-us-critical-infrastructure-with-living-off-the-land-techniques/)[Microsoft](https://www.microsoft.com/en-us/security/blog/2023/05/24/volt-typhoon-targets-us-critical-infrastructure-with-living-off-the-land-techniques/)
- U.S. and partner agencies have observed Volt Typhoon actors maintaining access and footholds within some victim IT environments for at least five years, and CISA, NSA, FBI, and international partners assess this activity as pre-positioning for potential disruption of U.S. critical infrastructure in the event of a major crisis or conflict. [CISA](https://www.cisa.gov/news-events/cybersecurity-advisories/aa24-038a)[CISA](https://www.cisa.gov/news-events/cybersecurity-advisories/aa24-038a)
- This objective is explicitly OT-relevant even though initial compromise is IT-focused: Volt Typhoon actors are assessed to be pre-positioning themselves on IT networks specifically to enable future disruption of OT functions across multiple critical infrastructure sectors. [Defense](https://media.defense.gov/2024/Feb/07/2003389935/-1/-1/0/CSA-PRC-Compromise-US-Critical-Infrastructure.PDF)
- The FBI disrupted Volt Typhoon's operations in January 2024 by removing the group's malware from hundreds of compromised SOHO routers, though the actor demonstrated resilience by rebuilding its infrastructure and continuing operations even after this disruption. [UMBC](https://umbc.edu/stories/what-is-volt-typhoon-a-cybersecurity-expert-explains-the-chinese-hackers-targeting-us-critical-infrastructure/)[Picus Security](https://www.picussecurity.com/resource/blog/volt-typhoon-living-off-the-land-cyber-espionage)
- The Chinese government has denied any involvement and characterized Volt Typhoon reporting as a misinformation campaign by the United States. [Attribution dispute noted for completeness; the technical findings above come from the cited government and vendor advisories, while the attribution itself remains contested by the accused state, as is typical in nation-state cyber attribution cases.] [Wikipedia](https://en.wikipedia.org/wiki/Volt_Typhoon)

### Broader China-Nexus Campaign Context (2024–2025)

Volt Typhoon operates within a wider pattern of PRC-linked activity against critical infrastructure and adjacent targets, illustrating how a single "actor category" often decomposes into multiple parallel, differently-tasked groups:

- Volt Typhoon has emerged as an instrument for strategic pre-positioning within U.S. and allied critical infrastructure, distinct from groups focused on immediate data exfiltration, with the FBI Director publicly describing the group as "the defining threat of our generation." [Note: this is a direct quotation of a public official's characterization, cited rather than reproduced from a copyrighted work.] [FalconFeeds](https://falconfeeds.io/blogs/china-cyber-campaign-critical-infrastructure-2024-2025/)[FalconFeeds](https://falconfeeds.io/blogs/china-cyber-campaign-critical-infrastructure-2024-2025/)
- A related group, **UNC5221**, exploited a series of critical zero-day vulnerabilities in Ivanti Connect Secure VPN appliances (including CVE-2023-46805, CVE-2024-21887, and CVE-2024-21893) starting in late 2023, illustrating how edge/perimeter VPN appliances remain a preferred initial-access vector into networks that front critical infrastructure operators. [FalconFeeds](https://falconfeeds.io/blogs/china-cyber-campaign-critical-infrastructure-2024-2025/)
- In a separate but related development, a July 2025 vulnerability chain in on-premises Microsoft SharePoint Servers (CVE-2025-53770 and CVE-2025-53771), dubbed "ToolShell," was exploited in a campaign that Mandiant assessed involved at least one China-nexus actor, compromising hundreds of organizations including U.S. government agencies and critical infrastructure operators. [FalconFeeds](https://falconfeeds.io/blogs/china-cyber-campaign-critical-infrastructure-2024-2025/)
- The U.S. Department of Homeland Security's 2025 Homeland Threat Assessment explicitly identifies the PRC as the most pressing foreign threat to U.S. critical infrastructure, assessing that these cyber efforts are designed to create cascading impacts on U.S. industries and communities. [FalconFeeds](https://falconfeeds.io/blogs/china-cyber-campaign-critical-infrastructure-2024-2025/)[FalconFeeds](https://falconfeeds.io/blogs/china-cyber-campaign-critical-infrastructure-2024-2025/)
- Regional expansion has also been documented: in June 2024, Singtel (a Singaporean telecommunications operator) was breached by Volt Typhoon, and in July 2025, Singapore's Coordinating Minister for National Security publicly named a separate group, UNC3886, as an APT that had been attacking Singapore's critical infrastructure. [Wikipedia](https://en.wikipedia.org/wiki/Volt_Typhoon)[Wikipedia](https://en.wikipedia.org/wiki/Volt_Typhoon)

[Inference: the proliferation of closely related but separately tracked group names — Volt Typhoon, Salt Typhoon, Flax Typhoon, UNC5221, UNC3886 — reflects both genuine organizational compartmentalization within state cyber programs and differing vendor naming conventions for overlapping or related infrastructure; precise boundaries between these designations are not always publicly resolved.]

### Common Tradecraft Patterns Across Campaigns

| Pattern | Example Campaign(s) | Defensive Implication |
| --- | --- | --- |
| Living-off-the-land (native tools, no custom malware) | Volt Typhoon | Requires behavioral/anomaly detection, not just signature-based tools |
| Air-gap traversal via removable media | Stuxnet | Removable media control policy on OT networks |
| Native ICS protocol implementation in malware | Industroyer/CrashOverride | Protocol-aware monitoring on OT network segments |
| Targeting safety systems specifically | Triton/TRISIS | Segregation and hardened access control for SIS networks |
| Edge/perimeter appliance exploitation (VPN, firewall) | Volt Typhoon (Fortinet), UNC5221 (Ivanti) | Aggressive patching and monitoring of internet-facing appliances |
| Multi-year persistence before objective execution | Volt Typhoon | Long-dwell-time threat hunting, not just intrusion-point detection |
| Process deception (falsifying operator-visible readings) | Stuxnet | Independent/out-of-band process verification, not solely HMI-trusted |

### Campaign Timeline and Relationship Diagram

```mermaid
timeline
    title Nation-State ICS/Critical Infrastructure Campaign Timeline (svg_diagram)
    2010 : Stuxnet discovered (Iran, uranium enrichment PLCs)
    2015 : Ukraine grid attack (initial, less protocol-native)
    2016 : Industroyer / CrashOverride (Ukraine grid protection relays)
    2017 : Triton / TRISIS discovered (Saudi petrochemical SIS)
    2021 : Volt Typhoon activity begins (US critical infrastructure)
    2023 : Volt Typhoon publicly disclosed by Microsoft; Ivanti zero-days exploited by UNC5221
    2024 : FBI disrupts Volt Typhoon SOHO botnet; Five Eyes joint advisory issued
    2025 : SharePoint "ToolShell" campaign; Singtel and Singapore infrastructure incidents disclosed
```

### Implications for OT Defense

**Key Points**

- The shift toward living-off-the-land tradecraft (Volt Typhoon) means detection strategies reliant solely on malware signatures are insufficient; defenders need baseline behavioral monitoring capable of flagging anomalous use of legitimate administrative tools.
- Pre-positioning campaigns may show no disruptive intent for years, meaning "no observed impact" cannot be equated with "no compromise" — long-dwell-time threat hunting and assume-breach postures are increasingly emphasized in critical infrastructure security guidance.
- Campaigns targeting safety instrumented systems specifically (Triton/TRISIS) demonstrate that SIS networks require security controls independent from and at least as rigorous as the basic process control system (BPCS), rather than inheriting security-by-association from general OT network protections.
- Internet-facing edge devices (VPN concentrators, firewalls, routers) recur as the initial access vector across multiple unrelated campaigns and actors, reinforcing that perimeter appliance patching cadence is a disproportionately high-leverage control for critical infrastructure operators.
- Government joint advisories (CISA, NSA, FBI, Five Eyes partners) are a primary and timely source of actor-specific indicators of compromise (IOCs) and mitigation guidance, and should be treated as living documents subject to updates as attribution and technical understanding evolve. [Reminder: behavioral claims and attribution assessments regarding any actively-tracked APT group may be updated as investigations continue; verify against current advisories before operational use.]

**Next Steps**

**Related Topics**

- MITRE ATT&CK for ICS: mapping nation-state TTPs to defensive detections
- Living-off-the-land (LOTL) detection strategies for OT/IT-converged networks
- Safety Instrumented System (SIS) network segmentation and hardening
- Air-gap and removable-media control policy for OT environments
- Joint government cybersecurity advisories as an intelligence source (CISA, Five Eyes)
- Edge device (VPN/firewall) patch management for critical infrastructure operators
- Case study deep-dive: Ukraine 2015/2016 grid attacks and lessons for grid protection relay security