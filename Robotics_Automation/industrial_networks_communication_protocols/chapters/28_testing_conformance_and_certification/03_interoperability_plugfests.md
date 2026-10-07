## Interoperability Plugfests


### 1. Overview

An **interoperability plugfest** (also called a plugtest, interoperability workshop, or interop event) is a gathering at which designers of products built to the same technical standard connect them to each other and test whether they work together. A plugtest or plugfest is an event based on a technical standard where designers of equipment or software test the interoperability of their products or designs with those of other manufacturers. In industrial networking the participants are typically controllers, field devices, switches, gateways, protocol stacks, and test tools from competing vendors. [Wikipedia](https://en.wikipedia.org/wiki/Plugtest)

A plugfest differs from conformance testing and certification in purpose, method, and outcome:

| Aspect | Conformance test | Certification | Interoperability plugfest |
| --- | --- | --- | --- |
| Question answered | Does one implementation meet the specification? | Has an authorized party attested to a defined result? | Do these implementations work together? |
| Reference | Specification and test suite | Program rules and test report | Peer products plus an agreed test plan |
| Mode | Black-box test against a tool or lab system | Formal test at an accredited lab | Multilateral or pairwise testing among vendors |
| Typical result | Verdict per test case | Certificate, DOC, or listing | Defect list, fixes, confidence; sometimes an advisory result |
| Timing | Development and release | Before or at market release | Early development through maintenance |
| Visibility | Report to the vendor and program | Public listing | Often confidential among participants |

**Key Points**

- Plugfests find problems that a specification-driven test suite cannot, such as ambiguous requirements, incompatible option combinations, and timing or load interactions between real products.
- They complement conformance testing; they do not replace it. Many programs expect conformance tools to be used before the event.
- A plugfest produces engineering feedback and risk reduction. It is normally not a certification, although some programs allow a successful advisory result to be recorded.

### 2. Why Plugfests Exist

**Combinatorial growth of pairings.** With $C$ client-side products and $S$ server-side products, the number of client-server pairings is:

$$N_{pairs} = C \cdot S$$

For a protocol with a single role type (for example, peer devices), the number of unordered pairs among $N$ products is $\binom{N}{2} = N(N-1)/2$. Pairwise testing grows quadratically, so assembling many vendors in one place at one time is the economical way to cover the matrix.

**Specification gaps.** Specifications contain optional features, implementation-defined parameters, and statements open to more than one reading. Two products can both pass a conformance suite and still fail to interoperate. A plugfest exposes these cases early, and the findings often feed back into specification clarifications and test-suite improvements.

**Ecosystem effects.**

- Silicon, stack, and device vendors test against each other before products reach customers.
- Engineers meet the technology experts who maintain the specification.
- Ambiguities discovered on site can be resolved with the people who wrote the text.

### 3. Event Formats

| Format | Description | Typical use |
| --- | --- | --- |
| Organization-run workshop | Consortium organizes the event, provides infrastructure and experts | OPC Foundation interoperability workshops, EtherCAT Plug Fests, ODVA PlugFests |
| Host-company event | A member hosts a developer event at its facility | Regional EtherCAT Plug Fests hosted by member companies |
| Testbed-based plugfest | Event co-located with a long-running multi-vendor testbed and conference | Industrial TSN plugfests at university labs |
| Virtual or remote workshop | Products connected over the Internet or a virtual network | Remote interoperability sessions for geographically distributed vendors |
| Internal mini-plugfest | A company assembles reference products from several vendors on a lab network | Pre-release validation, supplier qualification, system integrator acceptance |

### 4. Anatomy of a Plugfest

The figure shows a typical physical and logical setup.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" width="100%" role="img">
<rect x="0" y="0" width="900" height="460" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Interoperability Plugfest Topology (svg_diagram)</text>
<rect x="360" y="45" width="180" height="50" rx="6" fill="#fff9db" stroke="#f08c00" stroke-width="2" />
<text x="450" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Time source</text>
<text x="450" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">PTP / gPTP grandmaster</text>
<rect x="40" y="110" width="180" height="50" rx="6" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="2" />
<text x="130" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Controller / client A</text>
<rect x="40" y="175" width="180" height="50" rx="6" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="2" />
<text x="130" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Controller / client B</text>
<rect x="40" y="240" width="180" height="50" rx="6" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="2" />
<text x="130" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Controller / client C</text>
<rect x="680" y="110" width="180" height="50" rx="6" fill="#ebfbee" stroke="#2f9e44" stroke-width="2" />
<text x="770" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Device / server X</text>
<rect x="680" y="175" width="180" height="50" rx="6" fill="#ebfbee" stroke="#2f9e44" stroke-width="2" />
<text x="770" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Device / server Y</text>
<rect x="680" y="240" width="180" height="50" rx="6" fill="#ebfbee" stroke="#2f9e44" stroke-width="2" />
<text x="770" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Device / server Z</text>
<rect x="300" y="170" width="300" height="100" rx="8" fill="#f1f3f5" stroke="#495057" stroke-width="2" />
<text x="450" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Plugfest Network</text>
<text x="450" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Switches (TSN-capable where needed)</text>
<line x1="450" y1="95" x2="450" y2="170" stroke="#495057" stroke-width="2" />
<line x1="220" y1="135" x2="300" y2="195" stroke="#495057" stroke-width="2" />
<line x1="220" y1="200" x2="300" y2="220" stroke="#495057" stroke-width="2" />
<line x1="220" y1="265" x2="300" y2="245" stroke="#495057" stroke-width="2" />
<line x1="680" y1="135" x2="600" y2="195" stroke="#495057" stroke-width="2" />
<line x1="680" y1="200" x2="600" y2="220" stroke="#495057" stroke-width="2" />
<line x1="680" y1="265" x2="600" y2="245" stroke="#495057" stroke-width="2" />
<rect x="150" y="340" width="230" height="60" rx="6" fill="#fff4e6" stroke="#e8590c" stroke-width="2" />
<text x="265" y="364" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Capture tap + analyzers</text>
<text x="265" y="384" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Timestamped traces, dissectors</text>
<line x1="330" y1="340" x2="380" y2="270" stroke="#e8590c" stroke-width="2" stroke-dasharray="6,4" />
<rect x="520" y="340" width="230" height="60" rx="6" fill="#f3f0ff" stroke="#7048e8" stroke-width="2" />
<text x="635" y="364" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Shared services</text>
<text x="635" y="384" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Address/certificate service, results DB</text>
<line x1="570" y1="340" x2="520" y2="270" stroke="#7048e8" stroke-width="2" />

<text x="450" y="436" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">Experts and observers support the test teams; the results database is typically shared with participants after the event</text>

</svg>

**Roles**

| Role | Responsibility |
| --- | --- |
| Organizer | Defines rules, schedule, test plan, infrastructure; usually the consortium |
| Host | Provides venue, power, network space |
| Participants | Bring products, engineers, and tools; fix defects on site |
| Technology experts | Interpret the specification and help diagnose root causes |
| Observers (optional) | Watch and record, for example for later certification or standardization input |

### 5. Examples of Plugfest Programs

#### 5.1 OPC Foundation interoperability workshops (IOP)

The OPC Foundation presents its workshop as an event where vendors test and debug OPC products against one another for interoperability, compliance, and reliability before market release. Practical points from event material: [opcfoundation](https://opcfoundation.org/event-detail/opc-interoperability-workshop-2026-north-america/)

- The rule is that every client performs an IOP test with every server from a different vendor, with an estimated average of one hour per combination, and a web application suggests tests and records results. [opcfoundation](https://opcfoundation.org/event-detail/opc-interoperability-workshop-2026-north-america/)
- The infrastructure includes support for the OPC Compliance Test Tool, a Global Discovery Server for certificate distribution to clients and servers, testing of elliptic-curve security algorithms, and testing of released OPC UA FX specifications for products that do not require TSN. [opcfoundation](https://opcfoundation.org/event-detail/opc-interoperability-workshop-2026-north-america/)
- The 2026 European edition ran from 28 September to 2 October and offered OPC UA testing on Windows, Linux, and embedded platforms with a LAN, Internet access, the web test application, and a Global Discovery Server. [opcfoundation](https://opcfoundation.org/event-detail/opc-interoperability-workshop-2026-europe/)
- The 2026 Japan workshop included a stress-style challenge test in which multiple clients and servers handle thousands of tags or nodes per connection during network connectivity losses; products that pass are described as good candidates for OPC Foundation lab certification. [opcfoundation](https://opcfoundation.org/event-detail/opc-interoperability-workshop-2026-japan/)
- A vendor account notes that test results from the workshop are not disclosed, so products still under development can be brought for testing. [opcfoundation](https://opcconnect.opcfoundation.org/2022/06/opc-ua-compliance-for-industrial-interoperability/)
- Organizers advise participants to expect debugging and code changes on site; testing concentrates on successful client-server operation, and failure scenarios are tested as time permits. [opcfoundation](https://opcfoundation.org/event-detail/opc-ua-interoperability-workshop-europe-session-1-2/)
- Participants are asked to describe their products in an interoperability test application beforehand to save time during the event. [opcfoundation](https://opcfoundation.org/event-detail/opc-ua-interoperability-workshop-virtual-2/)
- The organization reports high recurring attendance (89 percent) among regular attendees. [opcfoundation](https://opcconnect.opcfoundation.org/2024/12/opc-foundation-interoperability-workshops-2025-test-your-products/)

#### 5.2 ODVA PlugFest (EtherNet/IP)

- The PlugFest is an interoperability event facilitated by ODVA members in which vendors test their products against a suite of interoperability tests together with other product and infrastructure vendors, to find problems before they appear in the field. [odva](https://www.odva.org/subscriptions-services/learning-tools/)
- Devices are tested against a predefined configuration and the formal interoperability test procedure, which checks compliance with ODVA recommendations on IP addressing and device functionality; the test has two parts: jitter, and system interoperability in a multi-vendor configuration. [odva](https://www.odva.org/subscriptions-services/learning-tools/plugfest/)
- After passing the interoperability advisory test, a product's Declaration of Conformity can be revised to indicate this, provided the product has a valid DOC at the time of the PlugFest or receives one within six months, and the conformance test and the advisory test refer to the same product revision. [odva](https://www.odva.org/subscriptions-services/learning-tools/plugfest/)
- Additional testing for devices that implement CIP Security or CIP Safety has been offered at PlugFests on the basis of preliminary draft test plans. [odva](https://www.odva.org/events/ethernet-ip-plugfest-esslingen-germany/)

#### 5.3 EtherCAT Plug Fests (ETG)

- The Plug Fests are described as a pragmatic and effective means to achieve interoperable products; they test boot-up, process data, and mailbox communication, plus device behavior for enhanced functionality such as the Modular Device Profile and the CiA 402 servo drive profile, using the current Conformance Test Tool and analyzer tools. [ethercat](https://www.ethercat.org/en/plug_fest.htm)
- Participation is free of charge and open only to ETG members; SubDevice vendors need a valid Vendor ID and a valid Conformance Test Tool license. [ethercat](https://www.ethercat.org/en/events/event_details_EF7D508977974E978B6300A2AD8D2841.htm)
- Plug Fests are typically two-day meetings where MainDevice and SubDevice suppliers gather to test and improve interoperability and share implementation hints. [ethercat](https://www.ethercat.org/download/documents/ETG7010_V1i2i3_EtherCATConformanceGuide.pdf)
- The 2024 European event was fully booked, with more than 65 participants from 29 manufacturers, and Plug Fests take place at regular intervals in Europe, Japan, Korea, and North America. [instrumentation](https://www.instrumentation.co.za/22682r)
- A Plug Fest is not an official certification. The official conformance test at an EtherCAT Test Center includes an interoperability test and results in a certificate. [ethercat](https://www.ethercat.org/download/documents/ETG7010_V1i2i3_EtherCATConformanceGuide.pdf)

#### 5.4 Industrial TSN plugfests (IEC/IEEE 60802)

Time-Sensitive Networking (TSN) is a set of IEEE 802.1 standards that add deterministic behavior (time synchronization, scheduled traffic, redundancy) to Ethernet. IEC/IEEE 60802 is the TSN profile for industrial automation, which selects and constrains TSN features so that devices from different vendors can share one network. The profile's first edition is dated June 2026 in a recent reference list. [arxiv](https://arxiv.org/pdf/2608.20500)

- The University of Stuttgart's ISW hosted a two-day Industrial TSN (IEC/IEEE 60802) PlugFest on 28-29 September 2026, connecting industrial TSN endpoint prototypes, including OPC UA FX-enabled devices, through a 60802-ready TSN network. [opcfoundation](https://opcconnect.opcfoundation.org/2026/09/field-level-communications-corner-september-2026/)
- Earlier results from this series include interoperability of controllers from multiple vendors controlling virtual machines combined into a complete production line, and interoperability of UDP multicast, VLAN-priority-based quality of service, and gPTP time synchronization across implementations. [opcfoundation](https://opcconnect.opcfoundation.org/2026/09/field-level-communications-corner-september-2026/)
- Avnu Alliance and the OPC Foundation announced on 30 September 2026 a collaboration on testing, certification, and integration of OPC UA FX over TSN, and the Stuttgart plugfest was open to participants with or without devices. [einnews](https://www.einnews.com/pr_news/946196637/opc-foundation-and-avnu-collaborate-to-advance-tsn-inindustrial-automation-thru-testing-certification-interoperability)
- Avnu works with CC-Link Partner Association, ODVA, the OPC Foundation, and PI on a single test plan for conformance with the 60802 profile (the TSN Industrial Association Conformance Collaboration). [avnu](https://avnu.org/industrial/)
- Avnu plugfests have been co-located with the recurring Industrial IoT Consortium TSN Testbed plugfests at ISW in Stuttgart, and one edition introduced 802.1BA bridge testing. [avnu](https://avnu.org/news/avnu-alliance-introduces-new-tests-tool-support-for-tsn-at-member-plugfest/)
- A field finding from multi-vendor TSN testing: assigning different traffic classes to gPTP time synchronization traffic can disrupt a TSN network, and the draft 60802 profile places it in the network control traffic class. [mdpi](https://www.mdpi.com/2224-2708/14/4/67)

#### 5.5 CANopen

The CiA test center provides conformance and interoperability testing of CANopen CC and CANopen FD devices. This is a laboratory service rather than a multi-vendor event, and illustrates that interoperability testing can be offered either as an event or as a test service. [can-cia](https://www.can-cia.org/services/cia-test-center)

Event dates, fees, membership conditions, and technology scope change from year to year. Check the organizer's current announcement.

### 6. Plugfest Lifecycle

```mermaid
flowchart TD
    A["Organizer defines scope, rules, schedule"] --> B["Participants register and describe products"]
    B --> C["Pre-test with conformance tools"]
    C --> D["Organizer builds test matrix and schedule"]
    D --> E["On-site setup: network, time source, shared services, capture"]
    E --> F["Test rounds: pair or group sessions"]
    F --> G["Record verdicts and capture traces"]
    G --> H{"Failure found?"}
    H -->|"Yes"| I["Root-cause analysis with experts"]
    I --> J["Fix, workaround, or specification issue"]
    J --> K["Retest affected combinations"]
    K --> G
    H -->|"No"| L["Next pairing"]
    L --> F
    G --> M["Closing session and results database"]
    M --> N["Post-event fixes, regression tests, follow-up report"]
```

**Pre-event**

1. Register with a product description: protocol version, profiles or classes, optional features, roles, security modes, firmware revision.
2. Run available conformance tools. For example, EtherCAT SubDevice vendors need a Conformance Test Tool license to take part, which makes the tool run a de facto entry condition. [ethercat](https://www.ethercat.org/en/events/event_details_EF7D508977974E978B6300A2AD8D2841.htm)
3. Prepare configuration files, certificates, and device descriptions (GSDML, EDS, ESI, OPC UA nodesets) and keep a known-good fallback image.
4. Bring tools: protocol analyzers, a laptop with reference stacks, cables, spare power.

**On site**

1. Agree on the physical and logical configuration (addressing scheme, VLANs, security settings).
2. Verify network time, if needed, before any timing-sensitive tests.
3. Run the schedule, log every attempt with a verdict, and attach packet traces.
4. Escalate unclear behavior to technology experts rather than debating interpretations inside a single pair.

**Post-event**

1. Triage defects into product bugs, specification ambiguities, and setup issues.
2. Feed specification issues to the working group.
3. Add regression tests for every defect found.
4. Retest after fixes, either at the next event or through an internal setup.

### 7. Test Design

#### 7.1 Test levels

| Level | Purpose | Example (generic) |
| --- | --- | --- |
| Connectivity | Can the devices establish communication? | Discovery, address assignment, session or connection setup |
| Basic function | Do mandatory services work? | Cyclic data exchange, read/write, diagnostics |
| Application semantics | Is the data interpreted identically? | Units, scaling, byte order, structure alignment, engineering units |
| Option and profile combinations | Do optional features interwork? | Redundancy, security modes, alternative encodings |
| Negative and recovery | Do products recover after faults? | Cable pull, power cycle, reconnect, certificate expiry |
| Load and long-duration | Do products remain stable at scale and over time? | Thousands of nodes, many subscriptions, extended run |
| Timing and synchronization | Do timing mechanisms interwork? | Cycle jitter, time offset, scheduled traffic windows |
| Security interoperability | Do trust and encryption work across vendors? | Certificate exchange, trust lists, signing and encryption modes |

Run tests with security features enabled whenever the product supports them; a test that passes only with security disabled gives limited confidence for real deployments.

#### 7.2 Verdicts and attribution

Use a verdict vocabulary that records both the result and the likely cause:

| Verdict | Meaning |
| --- | --- |
| PASS | Test purpose achieved by both products |
| FAIL | Test purpose not achieved; attribute to client, server, specification ambiguity, or test setup |
| INCONC | Test could not be evaluated (preamble failed, environment problem) |
| NT | Not tested (feature not supported, time constraints, or excluded by rules) |

**Example: test case record (generic structure)**

```yaml
id: IOP-SEC-004
title: Secure channel renewal under packet loss
participants:
  client: "<product A, firmware x.y.z>"
  server: "<product B, firmware u.v.w>"
configuration:
  security_policy: Basic256Sha256     # or the profile being tested
  security_mode: SignAndEncrypt
  impairment:
    loss_percent: 1.0
steps:
  - "Establish secure channel and session"
  - "Create subscription with 100 monitored items"
  - "Run for 30 minutes; apply impairment after 5 minutes"
expected:
  - "Secure channel renewals succeed"
  - "No data loss beyond the declared queue behavior"
verdict_options: [PASS, FAIL, INCONC, NT]
attribution_on_fail: [client, server, specification-ambiguity, test-setup]
evidence:
  - "trace_IOP-SEC-004_A-B.pcapng"
  - "client_log.txt"
  - "server_log.txt"
```

#### 7.3 Measures

Let $C$ and $S$ be the numbers of client and server products, $N_{tested}$ the pairings actually tested, and $N_{pass}$ the passing ones.

$$K = \frac{N_{tested}}{C \cdot S} \qquad R_I = \frac{N_{pass}}{N_{tested}}$$

$K$ is the coverage of the pairing matrix and $R_I$ is the interoperability rate. Report both: a high $R_I$ with low $K$ means little. Always break results down by test case and feature, because a pair that passes the basic tests can still fail on options.

### 8. Scheduling the Test Matrix

If each product can take part in only one test at a time, the minimum number of rounds to test every client-server pair is:

$$R_{min} = \max(C, S)$$

This follows from edge colouring of the complete bipartite graph: each round is a set of disjoint pairs, and a product with $S$ partners needs at least $S$ rounds. With one test station per participant, the minimum wall-clock time is:

$$T = \max(C, S)\,(t_{test} + t_{setup})$$

**Example:** With 12 clients, 15 servers, a one-hour test per combination (the estimate in OPC Foundation event material), and 15 minutes of reconfiguration between rounds, $T = 15 \times 1.25 = 18.75$ hours, versus $12 \times 15 = 180$ hours if all pairs were tested one after another on a single station. Real events include more than one test case per pair, so use this as a lower bound.

**Round-robin scheduler (Python)**

```python
def round_robin(clients, servers, vendor=None):
    """Return rounds of disjoint (client, server) pairs covering every pair once.

    vendor: optional dict product -> vendor; same-vendor pairs are skipped.
    """
    swap = len(clients) > len(servers)
    a, b = (servers, clients) if swap else (clients, servers)   # len(a) <= len(b)
    rounds = []
    for r in range(len(b)):
        pairs = []
        for i, x in enumerate(a):
            y = b[(i + r) % len(b)]
            c, s = (y, x) if swap else (x, y)
            if vendor and vendor.get(c) == vendor.get(s):
                continue
            pairs.append((c, s))
        rounds.append(pairs)
    return rounds


if __name__ == "__main__":
    clients = ["C1", "C2", "C3"]
    servers = ["S1", "S2", "S3", "S4"]
    for n, pairs in enumerate(round_robin(clients, servers), start=1):
        print(f"Round {n}: " + ", ".join(f"{c}-{s}" for c, s in pairs))
```

**Output**

```text
Round 1: C1-S1, C2-S2, C3-S3
Round 2: C1-S2, C2-S3, C3-S4
Round 3: C1-S3, C2-S4, C3-S1
Round 4: C1-S4, C2-S1, C3-S2
```

In practice, organizers adjust the schedule for products that need long setup, dependencies between test cases, and participants who arrive late.

**Results aggregation (Python)**

```python
import csv

cells = {}
with open("results.csv", newline="", encoding="utf-8") as f:   # client,server,verdict
    for row in csv.DictReader(f):
        cells[(row["client"], row["server"])] = row["verdict"]

clients = sorted({c for c, _ in cells})
servers = sorted({s for _, s in cells})

print("client\\server " + " ".join(f"{s:>6}" for s in servers))
for c in clients:
    print(f"{c:<13} " + " ".join(f"{cells.get((c, s), 'NT'):>6}" for s in servers))

tested = [v for v in cells.values() if v != "NT"]
passed = sum(v == "PASS" for v in tested)
print(f"interoperability rate = {passed}/{len(tested)} = {passed/len(tested):.0%}")
print(f"coverage = {len(tested)}/{len(clients) * len(servers)}")
```

**Output** (illustrative)

```text
client\server     S1     S2     S3     S4
C1              PASS   PASS   FAIL   PASS
C2              PASS     NT   PASS   PASS
C3              PASS   PASS   PASS  INCONC
interoperability rate = 8/11 = 73%
coverage = 11/12
```

### 9. Instrumentation and Evidence

**Network access.** Use a passive tap or mirror port to record traffic without altering timing. For timing-sensitive tests, use capture hardware with hardware timestamps and a documented time reference.

**Protocol analysis.** Packet analyzers such as Wireshark include dissectors for common industrial protocols (for example, OPC UA, EtherNet/IP and CIP, PROFINET, EtherCAT, and PTP), which helps both sides read the same trace.

```bash
# Ring-buffer capture on the tap interface: ten-minute files
sudo tshark -i enp3s0 -b duration:600 -w iop_session.pcapng

# Extract a protocol-level timeline from a capture for the test log
tshark -r iop_session.pcapng -Y "opcua" \
  -T fields -e frame.time_epoch -e ip.src -e ip.dst -e _ws.col.Info

# Check that time synchronization traffic is present
tshark -r iop_session.pcapng -Y "ptp" -c 20
```

**Network impairment.** Impairment tools can emulate loss, delay, and reordering to run recovery tests; Linux `netem` is one option, but dedicated hardware gives better timing accuracy.

```bash
sudo tc qdisc add dev eth1 root netem delay 5ms 1ms loss 1%
# ... run the recovery test ...
sudo tc qdisc del dev eth1 root
```

**Evidence package per test.** Keep the configuration file(s), software versions, trace, logs, and the verdict with attribution. A trace pair from both sides (when two taps exist) helps resolve disputes about who sent what and when.

### 10. Typical Findings

| Category | Example | Typical resolution |
| --- | --- | --- |
| Specification ambiguity | Two readings of a field's required value | Clarify in the specification; add a conformance test |
| Option mismatch | Neither side supports the option the other requires | Profile or recommendation update; documentation of required options |
| Encoding or alignment | Byte order or structure padding differs | Fix the implementation; add tests with known byte patterns |
| Timing | Time synchronization traffic mapped to different traffic classes | Follow the profile's mandated mapping; for gPTP in the 60802 draft, the network control class is the recommended default |
| Time computation edge case | Negative measured link delay due to timestamp error | Algorithms must accept values that the 60802 annex acknowledges can occur |
| Security/trust | Certificates not accepted by the peer, or trust lists misconfigured | Use a common certificate distribution mechanism; test with an agreed trust setup |
| Recovery | Session cannot be resumed after a network interruption | Fix retry/backoff logic; add recovery tests |
| Scale | Failure at high node or subscription counts | Tune limits; document supported maximums |
| Tooling | Analyzer or test tool misreads a valid message | Report to the tool vendor; include in tool validation [mdpi](https://www.mdpi.com/2224-2708/14/4/67)[mdpi](https://www.mdpi.com/2224-2708/14/4/67) |

### 11. Plugfests and the Certification Path

| Mechanism | Relationship |
| --- | --- |
| Pre-certification practice | Plugfests prepare products for lab testing. OPC Foundation material describes products that pass the challenge test as ideal candidates for lab certification. |
| Advisory result | ODVA allows a DOC to be revised to show a passed interoperability advisory test. |
| Not a substitute | ETG states that a Plug Fest is a pragmatic approach to find issues, while the official conformance test results in a certificate. |
| Joint test plans | Cross-organization efforts such as the TSN test plan collaboration aim to align conformance and interoperability testing for shared infrastructure. [OPC Interoperability Workshop 2026, Japan - OPC Foundation +2](https://opcfoundation.org/event-detail/opc-interoperability-workshop-2026-japan/) |

### 12. Running an Internal Mini-Plugfest

1. **Select reference products** from at least two vendors for each role, including one widely deployed product and one new or in-development product.
2. **Build a repeatable lab:** a managed switch, a time source (if timing matters), a capture tap, and scripted resets.
3. **Define the test matrix** using the verdicts and measures above, including security-enabled cases.
4. **Automate** everything that can be scripted: configuration loading, test execution, trace collection, and result recording.
5. **Version-control** configurations and results with the product firmware revision.
6. **Run on every release candidate** and after every stack or firmware update, plus a larger run before major releases.
7. **Escalate** specification issues to the technology organization with traces and a minimal reproduction.

### 13. Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Arriving without conformance pre-tests | Time spent on basic defects instead of interoperability | Run conformance tools beforehand |
| Untracked firmware versions | Results not reproducible | Record exact versions per test |
| Testing only with security disabled | False confidence | Include secured configurations |
| Debating interpretation inside one pair | Time loss, no resolution | Involve the technology experts |
| No capture on one side | Disputes remain unresolved | Use a neutral tap for every session |
| Overfitting to peers at the event | Product works with the plugfest peers only | Test against a wider reference set; follow the specification |
| Treating results as a certificate | Misleading marketing or contract claims | State clearly that a plugfest is not certification |
| Confidentiality breaches | Loss of trust, fewer participants | Follow the organizer's disclosure rules |
| No regression after fixes | Defects return | Convert each defect into an automated test |

### 14. Checklist

1. Identify the plugfest program and read its rules (eligibility, confidentiality, test plan).
2. Complete product descriptions and pre-registration forms.
3. Run the relevant conformance tools and fix findings.
4. Prepare configurations, certificates, device description files, spare firmware, and tools.
5. Plan the test matrix and test cases; include negative, recovery, and security cases.
6. Capture traces for every session; log versions and verdicts.
7. Triage findings and assign owners; retest on site where possible.
8. Convert defects into regression tests and track closure.
9. Plan the next step: certification, product release, or the next event.

**Conclusion**

Interoperability plugfests bring competing implementations together to find the defects, option mismatches, and specification ambiguities that conformance testing alone cannot reveal. Their value depends on preparation (conformance pre-tests, complete product descriptions), disciplined execution (a scheduled test matrix, neutral capture, consistent verdicts with attribution), and follow-through (fixes, regression tests, specification feedback). Plugfests complement formal certification: they reduce risk before a lab test and, in some programs, can be recorded as advisory results, but they do not replace the certificate. As deterministic Ethernet and controller-to-controller communication mature, multi-vendor events are the main place where profile-level behavior, time synchronization, and security interworking are shaken out.

**Related Topics**

- Conformance test concepts and ISO/IEC 9646 verdicts
- Protocol certification programs (ODVA, PI, ETG, CiA, OPC Foundation)
- IEC/IEEE 60802 TSN profile and common conformance test plans
- IEEE 802.1AS (gPTP) time synchronization interoperability
- OPC UA FX controller-to-controller interoperability and certification
- OPC UA security: certificate management and the Global Discovery Server
- Wireshark dissectors and trace analysis for industrial protocols
- Network impairment emulation for recovery and robustness tests
- Pairwise and combinatorial test design
- Testbeds for TSN and industrial networking
- Interoperability regression testing in CI for embedded firmware