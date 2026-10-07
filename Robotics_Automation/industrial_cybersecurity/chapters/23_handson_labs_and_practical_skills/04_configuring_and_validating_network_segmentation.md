## Configuring and Validating Network Segmentation


### Overview

Network segmentation in industrial environments is the practice of dividing an OT network into distinct zones and controlling the communication between them through defined conduits. Configuration means translating an architecture (for example, a Purdue-style model or IEC 62443 zones and conduits) into VLANs, subnets, firewall rules, and access controls. Validation means proving, with evidence, that the deployed controls enforce the intended policy: permitted flows work, everything else is blocked, and the result is repeatable after changes.

**Key Points**

- Segmentation limits the blast radius of compromise, restricts lateral movement, and protects safety-critical and availability-critical assets. It reduces risk and does not eliminate it.
- Configuration without validation gives false assurance. Rules drift, exceptions accumulate, and undocumented paths (dual-homed hosts, vendor modems, wireless bridges) can bypass intended controls.
- In production OT, prefer passive and read-only validation methods. Active testing of live control networks requires engineering approval, a tested method, a change window, and a rollback plan.
- All hands-on exercises in this material apply to an isolated lab you own or to production only through authorized, engineering-approved procedures.
- Product features, syntax, and defaults vary by vendor and firmware. [Unverified] Confirm exact commands and behavior against the documentation for your specific equipment and version.

### Segmentation Concepts and Terminology

| Term | Meaning |
| --- | --- |
| Zone | A grouping of assets sharing common security requirements (IEC 62443) |
| Conduit | A controlled communication path between zones, including the protocols and rules permitted |
| Industrial DMZ (IDMZ) | Buffer zone between enterprise and control networks where brokered services live |
| Purdue levels | Reference model: Level 0 process, 1 basic control, 2 supervisory, 3 site operations, 3.5 DMZ, 4-5 enterprise |
| VLAN | Layer 2 broadcast domain separation on switches |
| Macro-segmentation | Coarse separation between major zones, usually enforced by firewalls |
| Micro-segmentation | Fine-grained separation within a zone, such as cell or area segmentation |
| Communication matrix (flow matrix) | Documented list of approved sources, destinations, protocols, ports, and directions |
| Default deny | Policy where anything not explicitly permitted is blocked |
| Security level target (SL-T) | Required protection level for a zone, which informs conduit strength |

### Design Inputs Before Configuration

Configuration should not begin until the following exist:

| Input | Purpose |
| --- | --- |
| Asset inventory | Knowing what is in each zone |
| Zone and conduit design | Grouping by function, criticality, and risk |
| Communication matrix | Source of truth for allowed flows |
| Protocol and port inventory | Identifying what each flow needs (for example, Modbus/TCP 502, OPC UA 4840) |
| Dependency and process review | Ensuring segmentation does not break control loops or safety functions |
| Outage and change windows | Scheduling implementation safely |
| Rollback plan | Restoring previous state if a change disrupts operation |

**Key Points**

- Build the communication matrix from passive traffic analysis plus engineering review. Documentation alone is often incomplete, and traffic alone does not reveal intent.
- Involve operations and control engineers in reviewing every flow, since a blocked flow can stop a process.

### Segmentation Layers and Techniques

| Technique | Layer | Strengths | Limitations |
| --- | --- | --- | --- |
| VLANs with access and trunk ports | Layer 2 | Cheap, widely available | Not a security boundary alone, since misconfiguration and VLAN hopping risks exist |
| Private VLANs, port isolation | Layer 2 | Isolates devices within a subnet | Vendor support varies |
| ACLs on Layer 3 switches | Layer 3/4 | Fast, stateless filtering | Stateless, limited logging, harder to manage at scale |
| Stateful firewalls | Layer 3/4 | Session-aware, logging | Requires careful rule design |
| Industrial or deep-packet-inspection firewalls | Layer 7 | Function-code and command awareness | Cost, tuning, protocol coverage varies |
| Data diodes / unidirectional gateways | Physical | Enforces one-way flow | Cost, limits bidirectional use cases |
| Host firewalls and allow-listing | Host | Defense in depth on endpoints | Not always supported on legacy devices |
| Jump hosts and brokered access | Application | Controls and records administrative access | Adds an intermediary to operate |
| Wireless and cellular controls | Radio and gateway | Prevents shadow bridges | Requires inventory of radio paths |

### Reference Segmentation Architecture

```mermaid
flowchart TD
    subgraph ENT[Enterprise Zone L4-5]
        E1[Business systems]
    end
    FW1[Enterprise-DMZ firewall]
    subgraph DMZ[Industrial DMZ L3.5]
        D1[Jump host]
        D2[Historian replica]
        D3[Patch and file staging]
    end
    FW2[DMZ-Operations firewall]
    subgraph OPS[Operations Zone L3]
        O1[SCADA server]
        O2[Historian]
        O3[Engineering workstation]
    end
    FW3[Operations-Control firewall or L3 ACL]
    subgraph CELL1[Control Cell A L1-2]
        C1[HMI]
        C2[PLCs]
    end
    subgraph CELL2[Control Cell B L1-2]
        C3[HMI]
        C4[PLCs]
    end
    E1 --> FW1 --> D1
    E1 --> FW1 --> D2
    D1 --> FW2 --> O3
    D2 --> FW2 --> O2
    O1 --> FW3 --> C1
    O1 --> FW3 --> C3
    C1 --> C2
    C3 --> C4
```

The design shows macro-segmentation between levels and micro-segmentation between control cells, so that compromise of one cell does not grant free access to others.

### Configuration Workflow

1. **Baseline current state**: capture passive traffic, export switch and firewall configurations, and record VLANs, routes, and rules.
2. **Define target state**: zones, subnets, VLAN IDs, conduits, and the approved flow matrix.
3. **Design addressing**: allocate non-overlapping subnets per zone and reserve ranges for growth.
4. **Stage in a lab or test environment**: replicate rules and verify with simulated devices before touching production.
5. **Implement in phases**: start with monitoring-only or permit-and-log rules, then tighten to default deny as flows are validated.
6. **Apply changes through change control** in approved windows with rollback ready.
7. **Validate** after each phase (see Validation section).
8. **Document and baseline** the final configuration, and store it under version control.

#### Example Addressing and VLAN Plan

| Zone | VLAN | Subnet (Example) | Gateway Enforcement |
| --- | --- | --- | --- |
| Enterprise | 10 | 10.10.10.0/24 | Enterprise-DMZ firewall |
| Industrial DMZ | 20 | 10.10.20.0/24 | Both firewalls |
| Operations | 30 | 10.10.30.0/24 | DMZ-Operations firewall |
| Control Cell A | 41 | 10.10.41.0/24 | Operations-Control firewall |
| Control Cell B | 42 | 10.10.42.0/24 | Operations-Control firewall |
| Management (out-of-band) | 99 | 10.10.99.0/24 | Dedicated management firewall |

Addresses and IDs are illustrative. Use ranges that do not overlap with other networks in your environment.

### Configuring Switch-Level Controls (Conceptual)

The following is vendor-neutral pseudo-configuration to illustrate intent. Actual syntax differs by vendor.

```plaintext
# Conceptual switch configuration (vendor-neutral)
vlan 41 name CONTROL_CELL_A
vlan 42 name CONTROL_CELL_B

interface access-port-1..12
    mode access
    access vlan 41
    port-security max-mac 1        # limit MACs per port
    disable unused services (e.g., discovery protocols where not required)
    bpdu-guard enabled

interface uplink-to-firewall
    mode trunk
    trunk allowed vlans 41,42      # explicit allow list, not "all"
    native vlan 999 (unused, no hosts)

unused ports:
    shutdown
    access vlan 998 (unused parking VLAN)

management:
    dedicated management VLAN 99, SSH only, no default credentials,
    authentication via central service where supported
```

**Key Points**

- Restrict trunks to the VLANs actually required, and set the native VLAN to an unused ID to reduce VLAN hopping risk.
- Disable or shut unused ports, apply port security where devices are static, and separate the management plane.
- Layer 2 controls do not replace a firewall between zones. They support it.

### Configuring Firewall Conduits (Conceptual)

```plaintext
# Conceptual default-deny policy (vendor-neutral)
Rule 0: default deny all, log denied traffic

Rule 1: Enterprise -> DMZ
        src 10.10.10.0/24  dst 10.10.20.20 (historian replica)
        proto TCP 443  ACTION permit, log

Rule 2: DMZ jump host -> Operations
        src 10.10.20.10  dst 10.10.30.30 (engineering workstation)
        proto TCP 3389 (or SSH)  ACTION permit, log, session recording at jump host

Rule 3: Operations SCADA -> Control Cell A PLCs
        src 10.10.30.10  dst 10.10.41.0/24 (specific PLC addresses preferred)
        proto TCP 502  ACTION permit, log
        (optionally restrict Modbus function codes on a deep-inspection firewall)

Rule 4: Control cells -> any other zone
        ACTION deny, except return traffic of permitted sessions

Rule 5: Control Cell A <-> Control Cell B
        ACTION deny unless a specific documented flow exists

Rule 6: Any OT zone -> Internet
        ACTION deny
```

#### Rule Design Principles

| Principle | Description |
| --- | --- |
| Default deny | Explicit permits only, with logging of denies |
| Least privilege | Narrowest source, destination, port, and direction |
| Specific addresses | Prefer host or small-range rules over whole subnets |
| Directionality | Permit initiation only from the more trusted or necessary side |
| Documentation per rule | Owner, purpose, ticket reference, and review date in the rule comment |
| Ordered and minimal | Remove shadowed, redundant, and expired rules |
| Broker services | Terminate connections in the DMZ rather than passing them straight through |
| Egress control | Control outbound traffic from OT as strictly as inbound |

### Phased Enforcement Strategy

| Phase | Mode | Purpose |
| --- | --- | --- |
| 1. Observe | Permit-all with full logging, plus passive capture | Discover real flows without disruption |
| 2. Permit-and-log known flows | Specific permits for documented flows, broad permit below with logging | Identify undocumented but active flows |
| 3. Review exceptions | Engineering review of each logged undocumented flow | Approve, redesign, or eliminate |
| 4. Enforce default deny | Remove the broad permit, keep deny logging | Achieve target policy |
| 5. Monitor and maintain | Alert on denies and rule hits, review periodically | Sustain the posture |

Jumping directly to default deny in production risks stopping legitimate but undocumented control traffic.

### Validation Approach

Validation has four complementary layers.

| Layer | Question | Methods |
| --- | --- | --- |
| Configuration review | Do configured rules match the design? | Rule-base analysis, config diff, automated policy checks |
| Passive traffic verification | Does observed traffic match the matrix? | Packet capture, flow logs, communication matrix comparison |
| Active flow testing | Are permitted flows allowed and prohibited flows blocked? | Controlled connection tests from defined test points |
| Bypass and path discovery | Are there paths around the controls? | Physical and wireless inventory, dual-homed host review, routing analysis |

```mermaid
flowchart TD
    A[Approved flow matrix and design] --> B[Static review of configs and rules]
    B --> C[Passive capture at conduits]
    C --> D{Observed traffic matches matrix?}
    D -- No --> E[Investigate: undocumented flow, drift, or misconfiguration]
    D -- Yes --> F[Plan active tests with engineering approval]
    E --> F
    F --> G[Execute positive tests: permitted flows work]
    G --> H[Execute negative tests: denied flows blocked and logged]
    H --> I[Check bypass paths: dual-homed hosts, wireless, modems]
    I --> J[Record evidence and findings]
    J --> K{Gaps found?}
    K -- Yes --> L[Remediate through change control and retest]
    K -- No --> M[Baseline and schedule revalidation]
    L --> F
```

### Static Configuration Validation

1. **Export configurations** from switches, routers, and firewalls to read-only storage.
2. **Compare with the approved design**: VLAN membership, trunk allow lists, ACLs, and rules.
3. **Analyze the rule base** for overly broad rules (any source, any destination, any port), shadowed rules, unused rules, and rules missing owners or expiry dates.
4. **Check management plane hardening**: unique credentials, encrypted management protocols, and restricted management access.
5. **Compute a rule-quality indicator** such as the share of rules that are specific and documented:

$$Q_{rule} = \frac{N_{specific\ and\ documented}}{N_{total\ permit\ rules}} \times 100\%$$

A rising $Q_{rule}$ over successive reviews indicates improving rule hygiene, and it says nothing about whether the rules are correct.

**Key Points**

- Automated rule-analysis tools can flag risky rules, though they need configuration to understand OT-specific context.
- Store configurations in version control so changes can be diffed and audited.

### Passive Traffic Verification

Passive verification compares real traffic with the approved flow matrix without generating any traffic.

```plaintext
# Summarize observed conversations (example using tshark on a capture from a conduit)
tshark -r conduit_capture.pcap -q -z conv,tcp

# List unique source/destination/port tuples for review
tshark -r conduit_capture.pcap -T fields \
  -e ip.src -e ip.dst -e tcp.dstport | sort -u
```

Comparison outcomes:

| Observation | Interpretation | Action |
| --- | --- | --- |
| Flow in matrix and observed | Expected | Record as validated |
| Flow observed but not in matrix | Undocumented flow, drift, or unauthorized traffic | Investigate, then approve and document or block |
| Flow in matrix but never observed | Possibly dead rule, seasonal flow, or capture too short | Extend capture, then consider removing the rule |
| Traffic crossing a boundary with no firewall log entry | Possible bypass path or missing logging | Trace physical and logical path |

A simple conformance measure over the observed flow set:

$$C_{flow} = \frac{N_{observed\ flows\ in\ matrix}}{N_{observed\ flows}} \times 100\%$$

A value below 100 percent indicates flows that need explanation. Capture across full operating cycles so periodic flows are included.

### Active Flow Testing

Active tests confirm enforcement directly. In production they require authorization, engineering review, and a controlled window. Prefer testing in a lab replica or against a non-critical staging segment first.

#### Test Design

| Test Type | Purpose | Example |
| --- | --- | --- |
| Positive test | A permitted flow works | From the SCADA server, open a TCP connection to the permitted PLC on port 502 and confirm a response |
| Negative test | A prohibited flow fails | From a Control Cell A test host, attempt a connection to a Cell B PLC and confirm it is blocked |
| Direction test | Only permitted initiation direction works | Confirm that a PLC cannot initiate to the operations zone |
| Egress test | OT cannot reach the internet | From an OT test host, attempt to reach an external address and confirm failure |
| Management plane test | Only management hosts can manage devices | Attempt SSH to a switch from a non-management VLAN and confirm denial |
| Failover test | Segmentation holds after firewall failover | Trigger a planned failover in a window and rerun tests |

#### Lab-Safe Connectivity Tests (Conceptual)

```plaintext
# Positive test: expected to succeed
nc -zv 10.10.41.21 502

# Negative test: expected to fail (timeout or refused) and appear in firewall deny logs
nc -zv -w 3 10.10.42.21 502

# Confirm that denied attempts were logged (check firewall log for the source,
# destination, and port used above)
```

Use single-connection checks against specific addresses you are authorized to test. Do not run broad port scans or vulnerability scanners against production control devices, since fragile devices can crash or misbehave under unexpected traffic. In the lab, broader scanning of your own simulated devices is acceptable for learning.

**Key Points**

- Every negative test result must be confirmed in two places: the test source sees a failure, and the firewall or switch logs record the deny. A failure alone may reflect a network fault rather than policy enforcement.
- Document each test with source, destination, port, expected result, actual result, time, and log evidence.
- Retest after every firewall, VLAN, or routing change.

### Test Matrix Template

| ID | Source | Destination | Port/Protocol | Expected | Actual | Log Evidence | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| T-01 | SCADA 10.10.30.10 | PLC A1 10.10.41.21 | TCP 502 | Permit | Permit | Session log entry | Pass |
| T-02 | Test host Cell A | PLC B1 10.10.42.21 | TCP 502 | Deny | Timeout | Deny log entry | Pass |
| T-03 | Enterprise host | SCADA 10.10.30.10 | TCP 3389 | Deny | Timeout | Deny log entry | Pass |
| T-04 | PLC A1 | Internet address | TCP 443 | Deny | Timeout | Deny log entry | Pass |
| T-05 | Non-management VLAN | Switch mgmt IP | TCP 22 | Deny | Timeout | Deny log entry | Pass |

Pass rate across the test set:

$$P_{seg} = \frac{N_{passed}}{N_{tests}} \times 100\%$$

A pass rate of 100 percent shows conformance only for the tested cases. Coverage of the test matrix matters as much as the pass rate.

### Bypass and Unauthorized Path Discovery

| Bypass Type | How It Arises | Detection Approach |
| --- | --- | --- |
| Dual-homed hosts | Workstation or server with NICs in two zones | Review NIC and routing configuration, passive detection of hosts appearing in multiple zones |
| Vendor modems and cellular routers | Installed for convenience or support | Physical walkdown, RF survey, unexpected egress flows |
| Wireless access points and bridges | Added by staff or contractors | Wireless survey and switch port review |
| Misconfigured trunks | Overly permissive VLAN allow lists | Static config review |
| Routing leaks | Static routes or protocols bypassing firewalls | Routing table review and traceroute tests from authorized test points |
| Shared infrastructure | Same physical switch carrying multiple zones with weak VLAN controls | Config review and port mapping |
| Laptops and removable media | Transient connections into multiple zones | Policy, kiosk controls, and port security |
| Unmanaged switches | Uncontrolled connections extending a segment | Physical inspection and MAC address analysis |

**Key Points**

- Physical walkdowns and network mapping catch bypasses that logs and configs do not show.
- Passive analysis that finds one MAC or IP communicating in two zones is a strong indicator of a dual-homed or bridged device.

### Segmentation Validation Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 280" role="img" aria-label="Positive and negative segmentation tests">
<title>Segmentation Test Points and Expected Results (svg_diagram)</title>
<rect width="700" height="280" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Segmentation Test Points and Expected Results (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">
<rect x="40" y="70" width="130" height="60" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="105" y="105">Operations zone</text>
<rect x="290" y="70" width="120" height="60" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="350" y="105">Firewall</text>
<rect x="530" y="40" width="130" height="60" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="595" y="65">Control Cell A</text>
<text x="595" y="82">PLC A1</text>
<rect x="530" y="160" width="130" height="60" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="595" y="185">Control Cell B</text>
<text x="595" y="202">PLC B1</text>
</g>
<g stroke="#15803d" stroke-width="2.5" fill="none">
<line x1="170" y1="90" x2="290" y2="90" />
<line x1="410" y1="85" x2="530" y2="70" />
</g>
<g stroke="#dc2626" stroke-width="2.5" stroke-dasharray="6 4" fill="none">
<line x1="410" y1="115" x2="530" y2="180" />
<line x1="595" y1="100" x2="595" y2="160" />
</g>
<g font-family="sans-serif" font-size="11" fill="#1a1a1a" text-anchor="middle">
<text x="470" y="60" fill="#15803d">T-01 permit (TCP 502)</text>
<text x="500" y="150" fill="#dc2626">T-02 deny</text>
<text x="640" y="135" fill="#dc2626">Cell A to Cell B: deny</text>
</g>
<text x="350" y="255" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Green solid = expected permit. Red dashed = expected deny. Illustrative only.</text>
</svg>

### Hands-On Lab Exercise

Build and validate a three-zone segmentation in an isolated virtual lab you own.

**Lab Setup**

| Component | Role |
| --- | --- |
| Firewall VM (one interface per zone) | Enforces conduits |
| Operations VM | Simulated SCADA client |
| Two control-cell VMs | Each running a simulated Modbus server |
| Monitoring VM | Captures mirrored traffic |
| Enterprise VM | Simulated IT host |

**Procedure**

1. Create three isolated virtual networks (Enterprise, Operations, Control) with no route to the home LAN.
2. Assign subnets and set the firewall as the only gateway between them.
3. Start in permit-all with logging, and generate normal simulated polling from the Operations VM to both control-cell servers.
4. Capture traffic on the monitoring VM and build a communication matrix from the observations.
5. Write specific permit rules from the matrix, then remove the permit-all rule to enforce default deny.
6. Run positive tests (Operations to each Modbus server on port 502) and negative tests (Enterprise to Control, Cell A to Cell B).
7. Confirm each result in firewall logs and record it in the test matrix.
8. Introduce a deliberate misconfiguration (an overly broad rule) and confirm that your validation process detects it.
9. Restore the correct rule set and snapshot the working state.

**Output**

The lab produces an approved flow matrix, an enforced default-deny rule set, a completed test matrix with log evidence, and one documented finding from the deliberate misconfiguration, together with its remediation.

### Ongoing Monitoring and Revalidation

| Activity | Frequency | Purpose |
| --- | --- | --- |
| Review firewall deny logs | Continuous or daily | Detect misconfigurations, probing, and new flows |
| Alert on new conversation pairs across conduits | Continuous | Detect drift and unauthorized paths |
| Configuration drift detection | Scheduled | Compare running configs with the approved baseline |
| Rule recertification | Quarterly or semi-annual | Confirm each rule still has an owner and purpose |
| Full active validation | Annual and after major change | Reconfirm enforcement |
| Physical and wireless walkdown | Annual | Find bypass paths |
| Post-change validation | After every relevant change | Prevent regressions |

**Key Points**

- Treat any firewall, VLAN, routing, or topology change as a trigger for retesting the affected flows.
- Track metrics such as flow conformance, rule quality, and validation pass rate over time.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Relying on VLANs alone as a security boundary | Bypass through misconfiguration | Enforce inter-zone traffic through firewalls and harden trunks |
| Moving straight to default deny in production | Disrupted control traffic | Observe, permit-and-log, review, then enforce |
| Overly broad "any-any" or subnet-wide rules | Segmentation exists on paper only | Specific rules with owners and reviews |
| Undocumented flows discovered only after an outage | Process disruption | Passive baselining and engineering review beforehand |
| Testing negative cases without checking logs | Cannot distinguish policy from network fault | Confirm both the failure and the deny log entry |
| Aggressive scanning of production devices | Device crashes | Single-connection tests with approval, and broader scans only in the lab |
| Ignoring egress | Compromised hosts communicate outward freely | Default-deny outbound from OT zones |
| Forgetting management planes | Devices manageable from anywhere | Dedicated management network and restricted access |
| No revalidation after changes | Drift and regressions | Post-change tests and scheduled reviews |
| Missing physical and wireless bypasses | Unmonitored paths around controls | Walkdowns and wireless surveys |
| Not planning rollback | Prolonged outage after a bad change | Tested rollback steps and saved configs |
| Segmentation without monitoring | Violations go unnoticed | Log and alert on denies and new flows |

### Implementation Roadmap

1. **Inventory assets and flows** using passive capture and engineering input.
2. **Design zones and conduits** aligned with risk and IEC 62443 concepts.
3. **Produce the approved communication matrix** with owners and justifications.
4. **Stage and test in a lab** before production changes.
5. **Deploy in phases** from observation to default deny, under change control.
6. **Validate** through static review, passive verification, active tests, and bypass discovery.
7. **Baseline and document** configurations, tests, and evidence.
8. **Monitor continuously** for denies, new flows, and configuration drift.
9. **Revalidate on schedule and after change**, and feed findings into risk and audit programs.

### Conclusion

Configuring segmentation turns an architecture into enforceable VLANs, subnets, and default-deny conduits, and validating it proves that the enforcement matches the intent. The most reliable approach builds the communication matrix from passive observation and engineering review, rolls out controls in phases to avoid disrupting the process, and validates through four layers: configuration review, passive traffic comparison, controlled positive and negative flow tests confirmed by logs, and bypass path discovery. Because networks drift, segmentation is sustained by continuous monitoring, post-change retesting, and periodic recertification, all performed with safety and availability as the overriding constraints in production.

**Related Topics**

- IEC 62443-3-2 zone and conduit design and risk assessment
- Industrial DMZ architecture and brokered services
- Deep-packet-inspection firewalls and protocol function-code filtering
- Micro-segmentation strategies inside control cells
- Data diodes and unidirectional gateway deployment
- Firewall rule-base analysis and configuration drift detection
- Passive communication matrix generation from packet captures
- Secure remote access design with jump hosts and session recording
- Wireless and cellular bypass detection in OT environments
- Change management and rollback planning for OT network changes