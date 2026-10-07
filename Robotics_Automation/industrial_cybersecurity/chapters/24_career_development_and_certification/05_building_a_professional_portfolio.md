## Building a professional portfolio


### Overview

A **professional portfolio** is a curated, evidence-backed collection of work that demonstrates what you can do, how you think, and how you communicate. In industrial cybersecurity, a portfolio is especially valuable because the field is small, the skills are hard to verify from a résumé alone, and employers face a real risk hiring someone who has never handled a control system safely.

An industrial cybersecurity portfolio has one constraint that most software portfolios lack: **you generally cannot publish your real work**. Plant diagrams, asset inventories, network captures, vulnerability findings and incident details are usually confidential, and some are sensitive to public safety. A strong OT portfolio therefore relies on **lab-built, sanitized, or synthetic** artifacts that prove the same skills without exposing an employer, a client, or a live facility.

**Key Points**

- A portfolio proves *applied* skill. Certifications prove *knowledge*, and experience proves *track record*. The three reinforce each other.
- Quality beats quantity: three or four deep, reproducible case studies outperform twenty shallow repositories. [Inference] Reviewers tend to sample a few artifacts rather than read everything.
- Every artifact should state the problem, the environment, the method, the result, and the limitations, and it should be reproducible where safe.
- Confidentiality, legal, and safety hygiene are part of the professional signal itself. A leaked client detail can end a career.
- A portfolio is a living asset. Maintain it on a schedule.

### Purpose and Audience

Different readers look for different evidence.

| Audience | What they look for | Best-fit artifacts |
| --- | --- | --- |
| Hiring manager (OT security team) | Sound judgment about safety and availability, clear communication | Case studies, risk assessments, incident playbooks |
| Technical interviewer | Depth, correctness, hands-on ability | Lab write-ups, detection rules, scripts, protocol analysis |
| Consultant or client-facing lead | Structured thinking and standards fluency | Zone and conduit assessments, gap analyses |
| Academic or research supervisor | Rigor, methodology, novelty | Research notes, reproducible experiments, papers |
| Community and peers | Generosity and credibility | Talks, open-source contributions, CTF write-ups |

The judgments about what each audience values are [Inference] based on common hiring practice, not on a formal study.

### Portfolio Components

| Component | Example artifact | Skills demonstrated |
| --- | --- | --- |
| **Lab build** | A documented virtual ICS testbed with a soft PLC, HMI, historian, and segmented network | Architecture, segmentation, reproducibility |
| **Traffic analysis** | Annotated packet-capture walkthrough of an industrial protocol session | Protocol knowledge, Wireshark/Zeek fluency |
| **Detection engineering** | Suricata or Zeek rules with test evidence and false-positive notes | Monitoring design, tuning, validation |
| **Standards-based assessment** | A fictional-plant risk assessment using zones, conduits, and security level targets | Risk methodology, standards fluency |
| **Governance artifact** | An OT incident response playbook or security policy tailored to a process environment | Program and process thinking |
| **Research or CTF write-up** | Challenge solutions, methodology notes, threat-model analyses | Analysis, curiosity, communication |
| **Community contribution** | Talk, blog series, open-source tool, documentation fixes | Initiative, credibility |
| **Credentials** | Certification badges, course completions | Verified knowledge |

### Portfolio Architecture

A portfolio has three layers: **evidence** (the artifacts), **narrative** (the case studies that explain them), and **presentation** (the site, README, résumé, and profiles that direct readers to the right evidence).

```mermaid
flowchart TD
    A[Define target role and audience] --> B[Select 3-5 flagship artifacts]
    B --> C[Build in an isolated lab or on synthetic data]
    C --> D[Write case study: problem, method, result, limits]
    D --> E[Sanitize and legal review]
    E --> F{Passes checklist?}
    F -->|No| D
    F -->|Yes| G[Publish: repository, site, profile links]
    G --> H[Collect feedback from peers and mentors]
    H --> I[Refine and add new artifacts on a schedule]
    I --> C
```

#### Suggested Repository Layout

```text
portfolio/
├── README.md                     # Who you are, target role, index of flagship work
├── case-studies/
│   ├── 01-ot-lab-build/
│   │   ├── README.md             # Case study narrative
│   │   ├── diagrams/
│   │   ├── configs/
│   │   └── evidence/             # Screenshots, sanitized logs
│   ├── 02-modbus-detection/
│   ├── 03-62443-zone-conduit-assessment/
│   └── 04-ot-incident-playbook/
├── tools/                        # Scripts and utilities with tests
├── writeups/                     # CTF and research notes
├── talks/                        # Slides and recordings
├── credentials/                  # Badge links, transcript summaries
└── SANITIZATION.md               # Your publishing checklist
```

Hosting options include a static site (for example, GitHub Pages) plus a version-controlled repository. Tool and platform features change, so verify current capabilities.

### Artifact Deep Dives

#### 1. Lab Build Write-up

A lab build demonstrates that you understand how industrial systems are put together and how they are secured.

**Contents of a strong write-up**

- **Objective:** what you wanted to learn or prove.
- **Topology diagram:** zones, conduits, addressing scheme, and a mapping to the **Purdue model** (a reference architecture that arranges industrial systems into levels from physical process at Level 0 up to enterprise IT at Levels 4-5, with an industrial DMZ commonly placed between IT and OT).
- **Component list:** for example, a soft PLC (OpenPLC), a Modbus simulator (pymodbus), an HMI or SCADA package, a historian, virtual firewalls, and a monitoring node. Tool versions and features vary, so record exact versions.
- **Build steps:** enough detail that another person can reproduce it.
- **Security decisions:** why each control was placed where it was.
- **Validation:** proof the segmentation works (for example, test results showing blocked traffic).
- **Limitations:** what the lab does not represent about a real plant.

**Safety rule:** run all experiments only in an isolated lab that you own or have written permission to use. Never test against live production systems or third-party networks.

#### 2. Traffic Analysis and Detection Engineering

Industrial protocols such as **Modbus/TCP** (a simple, unauthenticated request-response protocol commonly used with PLCs) have well-known security properties: no built-in authentication or encryption. Detection engineering artifacts show you can turn that knowledge into monitoring.

**Example detection rule (Suricata syntax, lab use)**

```text
alert modbus !$ENGINEERING_WS any -> $PLC_NETS any (
    msg:"LAB Modbus write from non-engineering host";
    modbus: access write;
    classtype:policy-violation;
    sid:1000001; rev:1;
)
```

**How to present it**

- State the assumption: only designated engineering workstations should issue write commands to controllers.
- Define the address variables (`$ENGINEERING_WS`, `$PLC_NETS`) in your lab configuration.
- Provide **test evidence**: a capture or replay showing the rule firing on a simulated unauthorized write and staying silent on an authorized one.
- Discuss **false positives** (for example, legitimate maintenance from a temporary laptop) and tuning choices.
- Note dependencies: the Modbus application-layer parser must be enabled, and rule keywords and behavior can vary by Suricata version.

The same analysis can be done with Zeek, which includes a Modbus protocol analyzer that produces structured logs, or with an OT-focused monitoring platform such as Malcolm. Availability and features vary.

#### 3. Standards-Based Risk Assessment Case Study

Use a **fictional** facility (for example, a small water treatment plant) and apply the **ISA/IEC 62443** approach. A refresher on the core concepts: a **zone** is a grouping of assets with common security requirements, a **conduit** is a defined communication path between zones, and a **security level target (SL-T)** expresses the required protection level (SL 1 through SL 4) for a zone or conduit, often as a vector across seven foundational requirements.

**Illustrative zone and conduit table (fictional values)**

| Element | Description | Illustrative SL-T rationale |
| --- | --- | --- |
| Zone A: Process Control | PLCs and safety controllers | Highest consequence if compromised (dosing, safety) |
| Zone B: Supervisory | HMIs and engineering workstation | Path to write access; strong authentication needed |
| Zone C: Site Operations | Historian and reporting servers | Data integrity and controlled access |
| Zone D: Industrial DMZ | Jump host, patch relay, data broker | Controlled broker between IT and OT |
| Conduit A-B | Control network to supervisory | Restrict to required industrial protocols only |
| Conduit C-D | Site operations to DMZ | Brokered, inspected data flows |

The risk relationship used to prioritize:

$$Risk = Likelihood \times Consequence$$

**Elements to include:** scoping and system-under-consideration definition, consequence analysis (safety, environmental, operational), threat scenarios, existing controls, SL-T assignment with justification, and a prioritized remediation roadmap. Label the values as illustrative so a reader does not mistake them for guidance about a real site.

#### 4. Governance Artifacts

Show you can operate above the packet level.

- **OT incident response playbook:** roles, escalation, decision authority for entering a safe state, coordination between IT security and plant operations, evidence handling that does not disrupt the process, and notification duties.
- **Patch and vulnerability management procedure for OT:** risk-based prioritization, compensating controls when patching is not immediately possible, test-before-deploy steps, and rollback.
- **Security policy excerpt or control mapping:** for example, mapping a set of controls to a recognized framework such as the NIST Cybersecurity Framework or ISA/IEC 62443.

Use generic, template-style content. Do not copy an employer's internal policies.

#### 5. CTF and Research Write-ups

Write-ups show analytic method and communication. Good practice includes:

- Stating the challenge, the approach, dead ends, and the final solution.
- Explaining the underlying concept, not only the commands used.
- Respecting event rules: some competitions prohibit publishing solutions until after the event closes or without organizer approval.

#### 6. Community Contributions

Talks, blog posts, open-source tools, documentation improvements, and mentoring all build credibility. Industrial security conferences and community events (for example, the ICS Village at DEF CON and dedicated ICS conferences) accept talks from newcomers. [Inference] Presenting a well-scoped lab project is a common way for early-career practitioners to gain visibility.

#### 7. Credentials

List certifications with verifiable links (for example, digital badges), grouped by relevance. Pair each credential with the artifact that shows you can apply it, so a reader sees both the badge and the evidence.

### Case Study Template

Use a consistent structure so readers can scan quickly.

```markdown
## <Project Title>

**Summary:** One paragraph: problem, approach, outcome.

### Context
- Environment (lab / synthetic / sanitized real-world)
- Scope and constraints
- Standards or frameworks referenced

### Method
1. Step-by-step actions with rationale
2. Tools and versions

### Results
- Evidence (diagrams, sanitized logs, test outputs)
- What worked, what did not

### Lessons and Limitations
- What you would change
- Differences from a real plant environment

### Reproduction
- Prerequisites, commands, configuration files

### References
- Standards, documentation, prior work
```

### Confidentiality, Legal, and Ethical Safeguards

Handling sensitive material well is itself evidence of professionalism.

**Sanitization checklist**

- **No employer or client identifiers:** names, site names, project names, internal hostnames, and logos.
- **No real network data:** IP addresses, MAC addresses, VLAN layouts, device serial numbers, or configuration files from real facilities. Private-range addresses from a real site can still reveal topology, so replace them.
- **No undisclosed vulnerabilities:** never publish a vulnerability affecting a real product before coordinated disclosure with the vendor or a coordinating body has run its course.
- **No credentials or secrets:** passwords, keys, tokens, or license files.
- **Respect agreements:** review any NDA, employment contract, and client agreement. When unsure, ask permission or leave the material out.
- **Lab-only testing:** only test systems you own or are explicitly authorized to test.
- **Public safety awareness:** avoid publishing step-by-step attack instructions against safety-critical processes. Describe defensive lessons and detection instead.

This is general guidance, not legal advice. Consult a qualified professional for questions about contracts or disclosure.

#### Automated Pre-Publish Scan

The following script scans a repository for common leakage patterns before you publish. It is a safety net, not a replacement for human review.

```python
#!/usr/bin/env python3
import ipaddress
import re
import sys
from pathlib import Path

TEXT_EXT = {".md", ".txt", ".py", ".yaml", ".yml", ".json", ".rules", ".conf", ".cfg", ".csv"}
SKIP_DIRS = {".git", "node_modules", "__pycache__"}
DENY_TERMS = ["examplecorp", "acme-water", "internal use only", "confidential"]

IPV4 = re.compile(r"\b(?:\d{1,3}\.){3}\d{1,3}\b")
EMAIL = re.compile(r"\b[\w.+-]+@[\w-]+\.[\w.-]+\b")
MAC = re.compile(r"\b(?:[0-9A-Fa-f]{2}[:-]){5}[0-9A-Fa-f]{2}\b")
SECRET = re.compile(r"(?i)\b(?:api[_-]?key|secret|password|passwd|token)\b\s*[:=]\s*\S+")


def scan_line(line):
    for m in IPV4.finditer(line):
        try:
            ip = ipaddress.ip_address(m.group())
        except ValueError:
            continue
        if ip.is_global:  # documentation and private ranges are not global
            yield "public_ip", m.group()
    for m in EMAIL.finditer(line):
        yield "email", m.group()
    for m in MAC.finditer(line):
        yield "mac", m.group()
    for m in SECRET.finditer(line):
        yield "secret", m.group()
    lowered = line.lower()
    for term in DENY_TERMS:
        if term in lowered:
            yield "deny_term", term


def main(root):
    findings = 0
    for path in sorted(Path(root).rglob("*")):
        if not path.is_file() or path.suffix.lower() not in TEXT_EXT:
            continue
        if any(part in SKIP_DIRS for part in path.parts):
            continue
        try:
            text = path.read_text(encoding="utf-8", errors="ignore")
        except OSError:
            continue
        for lineno, line in enumerate(text.splitlines(), 1):
            for label, value in scan_line(line):
                print(f"{path}:{lineno}: [{label}] {value}")
                findings += 1
    print(f"Findings: {findings}")
    return 1 if findings else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else "."))
```

**Output** (illustrative, for a hypothetical repository)

```text
case-studies/01-ot-lab-build/README.md:14: [public_ip] 8.8.8.8
case-studies/02-modbus-detection/notes.md:7: [deny_term] examplecorp
case-studies/02-modbus-detection/notes.md:9: [secret] password = Winter2024!
tools/config.yaml:32: [email] j.doe@examplecorp.com
tools/config.yaml:32: [deny_term] examplecorp
Findings: 5
```

**Limitations:** the patterns are simple heuristics and will produce both false positives and false negatives. Screenshots, PDFs, images, and packet captures are not scanned, so inspect those manually (including metadata). Extend the deny list with terms specific to your own past employers and clients, and run the scan in a pre-commit hook or continuous integration job.

### Quality Rubric

Score each flagship artifact on a 0 to 5 scale per criterion, weighted by importance:

$$Score = \sum_{i} w_i \, s_i, \qquad \sum_i w_i = 1$$

| Criterion | Weight $w_i$ | What a 5 looks like |
| --- | --- | --- |
| Technical depth and correctness | 0.30 | Accurate, nontrivial, shows understanding of why |
| Clarity and structure | 0.20 | Skimmable, logically ordered, well illustrated |
| Reproducibility | 0.20 | Another practitioner can rebuild or verify it |
| Safety and ethics | 0.15 | Fully sanitized, lab-only, defensive framing |
| Standards alignment | 0.15 | Correctly references relevant frameworks |

**Worked example:** an artifact scoring $(4, 3, 5, 5, 3)$ on the five criteria yields

$$Score = 0.30(4) + 0.20(3) + 0.20(5) + 0.15(5) + 0.15(3) = 4.0$$

The weights are illustrative. Adjust them to your target role, and use the lowest-scoring criterion to decide what to improve next.

### Presentation and Positioning

- **README front page:** a two-to-three sentence professional summary, your target role, and links to three or four flagship case studies. Lead with your strongest work.
- **Résumé alignment:** each résumé bullet about a skill should point to an artifact that proves it. Use measurable, honest statements ("built a segmented four-zone lab and validated blocking rules against test traffic") and avoid inflated claims.
- **Professional profiles:** keep your profile consistent with the portfolio, and link to it. Share only the contact details you are comfortable making public.
- **Interview use:** prepare a two-minute walkthrough of your best case study covering problem, decisions, trade-offs, and what you would improve. Be ready to discuss failures and limitations candidly.
- **Accessibility and readability:** use descriptive headings, alt text for diagrams, and concise language.

### Building by Career Stage

| Stage | Priority artifacts | Notes |
| --- | --- | --- |
| Student or beginner | One lab build, one traffic-analysis write-up, one CTF write-up, a foundational credential | Emphasize learning path and reproducibility |
| Early career | Add detection engineering, a 62443-style assessment, a playbook | Show breadth and safe practice |
| Experienced practitioner | Add sanitized real-world case studies (with permission), talks, mentoring, tooling | Show judgment, leadership, and impact |
| Leadership track | Program roadmaps, metrics frameworks, board-level briefings (generic versions) | Show strategy and communication |

### Maintenance Cadence

- **Monthly:** add or refine one artifact or write-up; fix broken links and outdated instructions.
- **Quarterly:** review tool versions and standards editions cited, rerun the sanitization scan, and prune weak content.
- **After each major project or certification:** capture lessons while they are fresh, then convert them into a sanitized case study.
- **Annually:** revisit your target role, reorder flagship items, and retire outdated material.

### Common Pitfalls

- Publishing real client or employer material, even "lightly redacted."
- Listing tools and certifications without evidence of use.
- Uploading unfinished repositories with no README or context.
- Presenting lab results as if they represent a real plant, without stating limitations.
- Copying content from blogs, courses, or vendor material without attribution.
- Publishing exploit-focused content against safety-critical systems with no defensive value.
- Letting the portfolio go stale so the most recent work is years old.

**Conclusion**

An industrial cybersecurity portfolio works by substituting safe, well-documented, reproducible evidence for the confidential work you cannot show. A small number of deep case studies covering lab architecture, protocol analysis and detection, standards-based risk assessment, and governance, presented with clear narrative and rigorous sanitization, demonstrates both technical ability and professional judgment. Treat the portfolio as a maintained product with a defined audience, a review checklist, and a regular update cadence, and pair it with credentials and experience so that each reinforces the others.

**Related Topics**

- Building a home OT security lab
- ISA/IEC 62443 zone and conduit risk assessment methodology
- Industrial protocol traffic analysis with Wireshark and Zeek
- Detection engineering for OT with Suricata
- Coordinated vulnerability disclosure for ICS products
- Writing an OT incident response playbook
- Speaking at ICS security conferences and community events
- Résumé and interview preparation for OT security roles
- Contributing to open-source ICS security tools
- Professional ethics and responsible research in critical infrastructure