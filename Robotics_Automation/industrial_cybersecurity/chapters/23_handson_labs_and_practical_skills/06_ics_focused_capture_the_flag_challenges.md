## ICS Focused Capture the Flag Challenges


### Overview

An ICS focused Capture the Flag (CTF) is a gamified, scored competition or training event in which participants solve challenges built around Industrial Control System (ICS) and Operational Technology (OT) concepts: industrial protocols, PLC logic, HMI and SCADA behavior, network architecture, forensics, and defensive operations. Each challenge hides a "flag" (a token string) that is earned by correctly analyzing, reasoning about, or defending a simulated environment. Because the environments are simulated or run on isolated lab hardware owned by the organizer, participants can practice skills that would be unsafe or illegal to practice on real plants.

**Key Points**

- ICS CTFs build practical skills in protocol analysis, control logic review, detection, hardening, and incident response, and they encourage collaboration between IT security and control engineering backgrounds.
- All challenge targets must be organizer-owned simulations or isolated lab devices. Participants must never apply techniques against real industrial systems, internet-exposed devices, or any network they do not own or have written authorization to test.
- Well-designed challenges emphasize understanding process consequences and defensive lessons, not just exploitation tricks.
- CTF platforms, formats, and tooling change frequently. [Unverified] Confirm current platform features, licensing, and documentation before adopting any tool named below.

### CTF Formats

| Format | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Jeopardy-style | Independent challenges grouped by category, each worth points | Easy to run, flexible pacing, good for beginners | Less realistic, individual puzzles |
| Attack-defense | Teams defend their own simulated environment while assessing others | Teaches defense and detection under pressure | Complex infrastructure, needs strict isolation and referees |
| Blue team / defensive | Participants detect, investigate, and respond to pre-staged incidents | Directly job-relevant, low risk | Needs realistic logs and captures |
| Mixed or king-of-the-hill | Combination of scoring modes | Engaging | Harder to balance |
| Story-driven scenario | Linked challenges following one incident narrative | Realistic, teaches context | Dependencies block progress if one step fails |
| Physical or hardware CTF | Trainer panels, PLCs, and I/O devices on-site | Real hardware behavior | Cost, logistics, electrical safety |
| Asynchronous or persistent practice range | Always-on challenges for self-paced learning | Accessible | Flag sharing, maintenance burden |

**Key Points**

- Beginners benefit most from Jeopardy-style or blue team formats with guided hints. Attack-defense formats suit experienced teams and demand careful isolation.
- Defensive formats are increasingly popular in OT because they mirror analyst work and avoid the safety concerns of offensive play.

### Challenge Categories

| Category | Typical Skills | Example Challenge Ideas (Conceptual) |
| --- | --- | --- |
| Packet analysis | Wireshark, tshark, protocol dissection | Find the register a master wrote to in a Modbus capture, identify the odd function code, extract the value |
| Protocol reverse engineering | Reading specs, decoding binary frames | Decode a custom or lightly documented protocol from a capture using a provided specification excerpt |
| PLC logic analysis | IEC 61131-3 reading and reasoning | Review ladder or Structured Text and identify the unsafe interlock or the condition that trips the pump |
| Firmware and configuration forensics | Static analysis of provided files | Locate a hard-coded credential or misconfiguration in a sanitized configuration export |
| HMI and SCADA review | Tag databases, alarms, user roles | Find the misconfigured alarm limit or excessive operator privilege in a project file |
| Network architecture and segmentation | Zones, conduits, firewall rules | Identify the rule that breaks the conduit policy in an exported ruleset |
| Detection engineering | Zeek, Suricata, log queries | Write a rule that detects a new master or an unexpected write in provided traffic |
| Log and timeline forensics | SIEM queries, correlation | Reconstruct the incident timeline from historian, firewall, and host logs |
| Incident response and recovery | Prioritization, restoration | Restore a simulated controller configuration from the correct backup within a time limit |
| Process safety reasoning | Understanding physical consequences | Given a process description and a logic change, predict the hazardous outcome |
| Cryptography and secure protocols | Certificates, key handling | Diagnose why an OPC UA session negotiated no security, or why a certificate is rejected |
| Threat intelligence and case study | Reading public advisories and reports | Map a described public incident to zones, controls, and mitigations |
| Physical and OSINT (safe, simulated) | Observation, documentation review | Identify risky practices from a photographed mock control room or sanitized vendor documentation |
| Miscellaneous and trivia | Standards knowledge | Identify the IEC 62443 foundational requirement addressed by a control |

**Key Points**

- A balanced event mixes analysis, defensive, and reasoning categories so participants from different backgrounds can contribute.
- Challenges based on public incident case studies should focus on lessons learned and defense rather than reproducing attack mechanics.

### Example Challenges

#### Example 1: Packet Analysis (Beginner)

**Scenario**: A capture from a simulated water plant lab contains routine Modbus/TCP polling. One message differs. The flag is embedded in the value written by the unexpected message.

**Skills**: Wireshark filtering, Modbus function codes, byte interpretation.

**Solution outline**:

1. Open the capture and apply `mbtcp` to isolate Modbus traffic.
2. Use Statistics, Conversations to see the master and slave pairs.
3. Filter for write function codes: `modbus.func_code == 6 || modbus.func_code == 16`.
4. Identify the source that is not the known master.
5. Extract the register values from the write request and convert them from integers to ASCII characters to reveal the flag.

**Defensive lesson**: New sources issuing writes are high-signal events, and the communication matrix is the baseline for spotting them.

#### Example 2: PLC Logic Review (Intermediate)

**Scenario**: Participants receive a Structured Text program for a simulated tank controller and a process description. The flag is formed from the name of the condition under which the pump can run with the level above the high-high limit.

```plaintext
IF LevelRaw <= LowSP THEN
    PumpCmd := TRUE;
ELSIF LevelRaw >= HighSP THEN
    PumpCmd := FALSE;
END_IF;

IF ManualOverride THEN
    PumpCmd := TRUE;      (* bypasses high-level logic *)
END_IF;
```

**Solution outline**:

1. Trace the scan order: the override block executes after the level logic and therefore wins.
2. Identify that `ManualOverride` forces the pump on regardless of level.
3. Answer with the flag associated with the override variable.

**Defensive lesson**: Overrides and forces need independent protective functions. A high-level trip belongs in an independent safety system, not in logic that another routine can overwrite.

#### Example 3: Segmentation Review (Intermediate)

**Scenario**: An exported firewall ruleset for a three-zone lab is provided. One rule violates the documented conduit policy. The flag is the ID of that rule.

**Solution outline**:

1. Read the communication matrix supplied with the challenge.
2. Compare each permit rule against it, looking for `any` sources, subnet-wide destinations, or unexpected ports.
3. Identify the rule allowing the enterprise zone to reach the control zone directly.
4. Submit its ID.

**Defensive lesson**: Rule-base review against an approved flow matrix is a routine, high-value control.

#### Example 4: Detection Engineering (Advanced)

**Scenario**: Participants receive a sanitized PCAP with baseline polling and several benign but anomalous events generated in a lab. They must write a detection that flags only the anomalous write source without alerting on normal polling. The scoring system replays the PCAP against the submitted rule and awards the flag when precision and recall targets are met.

**Skills**: Zeek or Suricata rule logic, baselining, false positive tuning.

**Defensive lesson**: Effective OT detection encodes expected behavior (who talks to whom, with which function codes) rather than relying on generic signatures.

#### Example 5: Incident Response Recovery (Advanced)

**Scenario**: In a snapshot-based virtual lab, a simulated HMI project and PLC runtime were altered. Participants must identify the correct clean backup by comparing hashes and timestamps, restore it, and confirm the process value returns to normal. The flag is displayed by the HMI after a successful restore.

**Defensive lesson**: Verified, tested backups and integrity checks shorten recovery, and restoring from an unverified backup can reintroduce the problem.

### Challenge Design Lifecycle

```mermaid
flowchart TD
    A[Define learning objectives and audience] --> B[Choose format and categories]
    B --> C[Design challenge concept and flag]
    C --> D[Build in isolated environment or generate artifacts]
    D --> E[Write solution walkthrough and hints]
    E --> F[Safety and legal review]
    F --> G[Playtest with independent testers]
    G --> H{Solvable, fair, and stable?}
    H -- No --> C
    H -- Yes --> I[Deploy on platform with scoring]
    I --> J[Run event with monitoring and support]
    J --> K[Post-event review and write-ups]
    K --> L[Archive, refine, and reuse]
```

#### Design Principles

| Principle | Description |
| --- | --- |
| Clear objective | Each challenge teaches one or two identifiable skills |
| Realistic but safe | Uses simulated devices, sanitized data, and synthetic credentials |
| Fair and solvable | Solution path exists with the provided artifacts, with no guesswork or brute forcing of arbitrary values |
| Graduated difficulty | Easy entry challenges, then intermediate and advanced tiers |
| Hint system | Progressive hints with small point costs for learners |
| Defensive takeaway | Every challenge states the operational lesson |
| Reproducible | Artifacts and environments can be rebuilt from scripts |
| Unique flags | Per-team or dynamic flags reduce sharing |
| Accessibility | Clear instructions, reasonable time, and tools available on free platforms |

### Infrastructure and Environment

#### Architecture Options

| Option | Description | Notes |
| --- | --- | --- |
| Static artifacts | Downloadable PCAPs, logic files, configs, and logs | Cheapest, safest, and easy to scale |
| Containerized services | Simulated PLCs, HMIs, and protocol servers in containers | Reproducible, per-team instances possible |
| Virtual machine lab | Multi-zone virtual network with soft PLC, SCADA, and monitoring | Richer realism, more resources |
| Cyber range platform | Hosted or on-premises range with scenario tooling | Managed, potentially costly |
| Hardware panels | Physical PLCs and trainer kits | Highest realism, requires electrical and logistics care |
| Hybrid | Virtual infrastructure plus a few physical devices | Balanced |

```mermaid
flowchart TD
    subgraph PLAT[CTF Platform]
        S1[Scoreboard and flag validation]
        S2[Challenge catalog and hints]
    end
    subgraph ART[Static Artifacts]
        A1[PCAPs, logs, configs, logic files]
    end
    subgraph LAB[Isolated Challenge Lab]
        L1[Per-team container or VM instances]
        L2[Soft PLC and process simulation]
        L3[Virtual firewall and monitoring]
    end
    P[Participants] --> S2
    P --> A1
    P -- VPN into isolated network only --> L1
    L1 --- L2
    L2 --- L3
    P --> S1
```

**Key Points**

- The challenge lab must have no route to production networks or the open internet, and participant access should be through a controlled gateway (for example, a VPN into the isolated range).
- Give each team its own instance where possible so that one team's actions cannot break another's challenge.
- Use snapshots or automated resets, and monitor resource use and service health throughout the event.
- Behavior of container images, simulators, and platforms varies by version, so test the full stack before the event.

### Scoring and Rules

| Element | Typical Approach |
| --- | --- |
| Points per challenge | Weighted by difficulty and estimated solve time |
| Dynamic scoring | Value decreases as more teams solve, rewarding harder challenges |
| Hint penalties | Small deduction for revealing a hint |
| Tie-breaking | Earliest time of last solve |
| Flag format | Consistent prefix, for example `FLAG{...}`, with per-team variants if desired |
| Team size | Set a cap to keep the field fair |
| Time limit | Common ranges from a few hours to 48 hours, with shorter events better for beginners |

A common dynamic scoring formula reduces a challenge's value from an initial value $V_0$ toward a minimum $V_{min}$ as the number of solves $s$ grows:

$$V(s) = \max\left(V_{min},\; V_0 - \frac{V_0 - V_{min}}{d}\, s\right)$$

where $d$ is the decay threshold (the number of solves at which the challenge reaches its minimum value). Platforms implement several variants of this idea, so confirm the formula used by your platform.

**Example**

A challenge starts at 500 points with a minimum of 100 and a decay threshold of 20 solves. After 10 solves:

$$V(10) = \max\left(100,\; 500 - \frac{500 - 100}{20}\times 10\right) = 300$$

**Rules of engagement (recommended)**

1. Attack only the designated challenge infrastructure. Everything else is out of scope.
2. No denial-of-service against the platform or other teams.
3. No sharing flags or solutions during the event.
4. Report platform bugs to organizers rather than exploiting them.
5. Follow the code of conduct, and treat other participants respectfully.
6. Do not apply challenge techniques to real systems.

### Safety, Legal, and Ethical Considerations

| Area | Guidance |
| --- | --- |
| Isolation | Challenge networks are physically or logically separate from production, home, and corporate networks |
| Authorization | Participants are explicitly authorized to test only the provided targets, documented in the rules |
| Data | Use synthetic or sanitized data. Never include real plant configurations, credentials, or proprietary documents |
| Malware | Avoid distributing live malware. Use inert artifacts, logs, and recordings |
| Vulnerability content | Base challenges on well-known public weaknesses and design flaws, and avoid publishing unpatched vulnerabilities in real products without coordinated disclosure |
| Physical safety | Hardware panels use low voltage, proper enclosures, and supervision |
| Licensing | Use software and simulators within their license terms |
| Code of conduct | Publish and enforce a code of conduct and reporting channel |
| Age and consent | Confirm eligibility rules and any participant-consent requirements for the venue and jurisdiction |

**Key Points**

- Have a legal and safety review before publishing the event.
- Tell participants clearly that CTF techniques are for learning and for authorized defensive work only.
- Turning real vendor products into challenges may involve intellectual property and disclosure considerations, so prefer open-source simulators or vendor-approved training tools.

### Tooling for Participants

| Purpose | Tools (Examples) |
| --- | --- |
| Packet analysis | Wireshark, tshark, tcpdump, Zeek |
| Scripting and decoding | Python with Scapy, pymodbus-style libraries, CyberChef |
| PLC logic review | Soft PLC editors (for example, OpenPLC editor, CODESYS-based tools where licensing allows), text editors for Structured Text |
| Configuration and file analysis | Standard file utilities, hash tools, diff tools |
| Detection engineering | Zeek, Suricata, SIEM query languages |
| Firewall review | Rule export viewers, spreadsheet analysis |
| Documentation | Notebooks and shared wikis |

[Unverified] Tool availability and licensing change over time, so verify current status.

### Running a Blue Team ICS CTF

Blue team formats deserve particular attention because they map directly to OT defender work.

| Component | Description |
| --- | --- |
| Incident dataset | Sanitized logs, PCAPs, historian exports, and configurations from a simulated incident |
| Questions | Structured questions with flag answers (for example, "Which host issued the first unauthorized write?") |
| Tiers | Triage, scoping, root cause, containment recommendation, recovery plan |
| Tooling | Analysts use their normal tools on the dataset |
| Scoring | Points per correct finding, with bonus for a concise incident summary |

**Example**

Question chain for a synthetic incident:

1. Which asset first communicated with an unexpected external address? (Firewall logs)
2. Which controller received a write outside the maintenance window? (PCAP)
3. What logic change was made, and when? (Configuration diff)
4. Which recommended action best preserves safety while containing the issue? (Scenario judgment)

**Output**

A completed answer set and a short written incident summary that participants can compare with the organizers' reference solution during the debrief.

### Metrics for Organizers and Learners

| Metric | Purpose |
| --- | --- |
| Solve rate per challenge | Difficulty calibration |
| Time to first solve | Identify overly easy or unexpectedly hard challenges |
| Hint usage | Identify unclear challenge statements |
| Participation by category | Show which skills draw interest |
| Post-event survey scores | Learning value and enjoyment |
| Skills self-assessment before and after | Learning gain |
| Retention and return participation | Program health |

Learning gain can be expressed with the normalized gain used in education research:

$$g = \frac{S_{post} - S_{pre}}{100 - S_{pre}}$$

where $S_{pre}$ and $S_{post}$ are pre- and post-event assessment scores in percent. [Inference] Self-assessment scores are subjective, so pair them with observed performance.

### Post-Event Activities

1. **Publish write-ups**: reference solutions with explanations of the defensive lesson for each challenge.
2. **Debrief session**: walk through the hardest challenges and common mistakes.
3. **Collect feedback**: survey participants on clarity, difficulty, and learning value.
4. **Fix and archive**: correct defects and store artifacts and build scripts so challenges can be reused.
5. **Map to skills**: connect challenges to job roles and standards, such as IEC 62443 and NIST SP 800-82 topics.
6. **Share responsibly**: release sanitized challenges to the community where appropriate.

### Scoreboard Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 270" role="img" aria-label="Challenge board by category and difficulty">
<title>ICS CTF Challenge Board (svg_diagram)</title>
<rect width="700" height="270" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">ICS CTF Challenge Board (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" fill="#1a1a1a" text-anchor="middle">
<text x="190" y="55">Packets</text>
<text x="290" y="55">PLC Logic</text>
<text x="390" y="55">Network</text>
<text x="490" y="55">Detection</text>
<text x="590" y="55">Recovery</text>
</g>
<g font-family="sans-serif" font-size="12" fill="#1a1a1a" text-anchor="end">
<text x="130" y="95">100 pts</text>
<text x="130" y="145">300 pts</text>
<text x="130" y="195">500 pts</text>
</g>
<g font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a" text-anchor="middle">
<rect x="150" y="70" width="80" height="40" rx="6" fill="#86efac" /><text x="190" y="95">100</text>
<rect x="250" y="70" width="80" height="40" rx="6" fill="#86efac" /><text x="290" y="95">100</text>
<rect x="350" y="70" width="80" height="40" rx="6" fill="#86efac" /><text x="390" y="95">100</text>
<rect x="450" y="70" width="80" height="40" rx="6" fill="#86efac" /><text x="490" y="95">100</text>
<rect x="550" y="70" width="80" height="40" rx="6" fill="#86efac" /><text x="590" y="95">100</text>



```
<rect x="150" y="120" width="80" height="40" rx="6" fill="#fde68a" /><text x="190" y="145">300</text>
<rect x="250" y="120" width="80" height="40" rx="6" fill="#fde68a" /><text x="290" y="145">300</text>
<rect x="350" y="120" width="80" height="40" rx="6" fill="#fde68a" /><text x="390" y="145">300</text>
<rect x="450" y="120" width="80" height="40" rx="6" fill="#fde68a" /><text x="490" y="145">300</text>
<rect x="550" y="120" width="80" height="40" rx="6" fill="#fde68a" /><text x="590" y="145">300</text>

<rect x="150" y="170" width="80" height="40" rx="6" fill="#fca5a5" /><text x="190" y="195">500</text>
<rect x="250" y="170" width="80" height="40" rx="6" fill="#fca5a5" /><text x="290" y="195">500</text>
<rect x="350" y="170" width="80" height="40" rx="6" fill="#fca5a5" /><text x="390" y="195">500</text>
<rect x="450" y="170" width="80" height="40" rx="6" fill="#fca5a5" /><text x="490" y="195">500</text>
<rect x="550" y="170" width="80" height="40" rx="6" fill="#fca5a5" /><text x="590" y="195">500</text>
```

</g>
<text x="350" y="245" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Illustrative Jeopardy-style board. Green = easy, yellow = intermediate, red = advanced.</text>
</svg>

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Challenge environment not isolated | Exposure of vulnerable simulations or spillover to other networks | Dedicated isolated range and controlled participant access |
| Unsolvable or ambiguous challenges | Frustration and support load | Independent playtesting and clear statements |
| Only offensive framing | Limited relevance to defenders | Include blue team, detection, and recovery categories |
| Flag sharing | Unfair results | Per-team dynamic flags and monitoring |
| Shared instances broken by one team | Others blocked | Per-team instances and automated resets |
| Overly obscure puzzles unrelated to ICS | Weak learning value | Tie every challenge to an OT concept and defensive lesson |
| Using real plant data or credentials | Sensitive data exposure | Synthetic and sanitized data only |
| No safety and legal review | Liability and harm | Formal review before launch |
| Ignoring beginners | Low participation and retention | Tiered difficulty, hints, and onboarding challenges |
| No debrief or write-ups | Lost learning | Publish solutions and hold a review session |
| Unstable infrastructure during the event | Poor experience | Load testing, monitoring, and a support channel |
| Neglecting process consequences | Skills without context | Include process reasoning and safety challenges |

### Implementation Roadmap

1. **Define audience and objectives**: students, analysts, engineers, or mixed.
2. **Choose the format** (Jeopardy, blue team, attack-defense) and duration.
3. **Select categories** to balance analysis, engineering, and defensive skills.
4. **Design and build challenges** using static artifacts first, and add containerized or virtual lab services where needed.
5. **Write walkthroughs, hints, and defensive lessons** for each challenge.
6. **Conduct safety and legal review**, and publish rules and a code of conduct.
7. **Playtest** with independent testers and fix defects.
8. **Deploy the platform**, isolated range, and monitoring, then run a dry run.
9. **Run the event** with a support channel and live monitoring.
10. **Debrief, publish write-ups, gather feedback, and archive** for reuse and improvement.

### Conclusion

ICS focused CTF challenges turn industrial cybersecurity concepts into hands-on, measurable practice. The most effective events use isolated, simulated environments, balance analysis, engineering, and defensive categories, provide graduated difficulty and hints, and tie each challenge to an operational lesson about process safety and defense. Careful attention to isolation, authorization, synthetic data, and legal review keeps the event safe, while playtesting, per-team instances, and thorough debriefs make it fair and valuable. Skills practiced in a CTF complement, and never replace, engineering-validated, authorized procedures in real industrial environments.

**Related Topics**

- Designing blue team incident datasets for OT
- Building isolated ICS labs and per-team challenge instances
- Modbus and DNP3 packet analysis challenges
- PLC logic review and safety-interlock reasoning exercises
- Detection engineering challenges with Zeek and Suricata
- Firewall rule-base review challenges
- CTF platform selection, dynamic scoring, and flag management
- Simulated ICS incident response exercises
- Responsible disclosure and legal considerations for security competitions
- Mapping CTF skills to IEC 62443 and NIST SP 800-82 competencies