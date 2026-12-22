## Remote Monitoring and Remote Service


### Overview

**Remote monitoring** is the observation of a machine or process from a location other than the plant floor. Data (state, measurements, alarms, events) flows from the asset to people or software that are not physically present. **Remote service** goes further. Authorized personnel perform diagnostics, parameter changes, program backup and download, firmware updates, restarts, and sometimes operation, using a communication path into the plant.

A **Programmable Logic Controller (PLC)** is a deterministic industrial controller that scans inputs, executes logic in a fixed cyclic task, and drives outputs. It is both the main data source (machine state, I/O, drive data, diagnostic buffers) and the asset that remote service touches. An **edge node** (industrial PC, gateway, or container host) sits next to the PLC. It collects data, buffers it, and publishes it upstream. **Industrial IoT (IIoT)** is the layer that connects these nodes to enterprise, cloud, and vendor platforms.

The two activities carry very different risk. Monitoring can be built so that nothing can reach into the plant: data is published outbound and no inbound path exists. Service needs a bidirectional, authenticated, controlled path into systems that move physical equipment. Most of the engineering effort in this topic goes into making that path safe, auditable, and limited in what it can do.

**Key Points**

- Separate **monitoring** (outbound data, low risk) from **service** (inbound control path, high risk). Design, approve, and secure them as different functions even when they share a gateway.
- The preferred pattern is **outbound-only connectivity**. The plant-side gateway initiates the connection to a broker or relay, so no inbound internet ports are opened on plant networks. This also works behind carrier-grade NAT on cellular links.
- Remote access should be **least-privilege, time-boxed, approved, and recorded**. Use multi-factor authentication, per-person accounts, session approval, and session logging.
- The PLC and the local site keep authority. A **physical remote-enable selector**, machine-state gating, and PLC-side validation of every remote write keep a remote session from becoming an unsafe action.
- Safety functions are never implemented, bypassed, or reset through a remote path without a dedicated risk assessment and certified logic.
- Link failure is a normal condition. Design for **store-and-forward**, local autonomy, and graceful fallback. Remote loss must never change safe local operation.
- Telemetry should be tiered: a tiny **heartbeat**, periodic **features**, **events** on change, and **raw data on demand**. Sending everything at full rate is rarely affordable and rarely useful.
- Value is measured in operational terms (time to detect, remote resolution rate, mean time to repair, avoided site visits), not in the number of tags collected.

### Capability Levels

Remote capabilities form a ladder. Each level adds value and adds security, safety, and governance burden.

| Level | Capability | Typical actions | Primary risk | Typical controls |
| --- | --- | --- | --- | --- |
| 0. Observe | Read-only data and dashboards | Trends, KPIs, alarm notification | Information leakage | Outbound-only, TLS, access control on dashboards |
| 1. Diagnose | Read-only deep access | Online diagnostic buffer, variable watch, log retrieval | Excess load on the PLC, data exposure | Rate limits, read-only roles, approved session |
| 2. Parameterize | Limited writes | Setpoints, thresholds, recipe parameters | Process upset | PLC-side range and rate validation, audit log, machine-state gating |
| 3. Maintain | Program and firmware work | Backup, program download, firmware update | Wrong or malicious code, loss of control | Change control, signed artifacts, local confirmation, rollback |
| 4. Operate | Remote start, stop, mode changes, remote HMI | Restart a process, acknowledge faults | Unexpected motion, hazard to personnel | Risk assessment, local enable, indicators, interlocks, no safety resets |

[Inference: the level names and count are a teaching model, not a standardized scale.] Most deployments start at levels 0 and 1, add level 2 selectively, and treat levels 3 and 4 as exceptional, formally controlled activities.

### Reference Architecture

#### Zones and Paths

A well-formed remote architecture places the equipment that talks to the outside world in a **demilitarized zone (DMZ)** between the control network and external networks. This follows the **zones and conduits** model of IEC 62443, the industrial automation security standard series, in which assets are grouped into zones of similar security requirements and communication between zones passes through controlled conduits.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" role="img" aria-labelledby="rm-title">
<title id="rm-title">Remote Monitoring and Service Architecture (svg_diagram)</title>
<rect x="0" y="0" width="900" height="400" fill="#ffffff" stroke="#999999" />
<text x="450" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Remote Monitoring and Service Architecture (svg_diagram)</text>
<rect x="15" y="50" width="185" height="250" rx="6" fill="#e9f6e9" stroke="#2e7d32" />
<text x="107" y="72" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Control Zone</text>
<rect x="30" y="90" width="155" height="60" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="107" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">PLC, HMI, drives</text>
<text x="107" y="133" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Deterministic control</text>
<rect x="30" y="190" width="155" height="60" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="107" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Engineering port</text>
<text x="107" y="233" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Diagnostics, backup</text>
<rect x="235" y="50" width="230" height="250" rx="6" fill="#fff4e0" stroke="#e08a00" />
<text x="350" y="72" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Industrial DMZ</text>
<rect x="250" y="90" width="200" height="60" rx="5" fill="#ffffff" stroke="#e08a00" />
<text x="350" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Edge Gateway</text>
<text x="350" y="133" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">OPC UA client, buffer, MQTT</text>
<rect x="250" y="190" width="200" height="60" rx="5" fill="#ffffff" stroke="#e08a00" />
<text x="350" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Remote Access Gateway</text>
<text x="350" y="233" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Outbound tunnel, session control</text>
<rect x="500" y="50" width="190" height="250" rx="6" fill="#f3e8fa" stroke="#7b3fa0" />
<text x="595" y="72" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Cloud / Provider</text>
<rect x="515" y="90" width="160" height="60" rx="5" fill="#ffffff" stroke="#7b3fa0" />
<text x="595" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Broker and Platform</text>
<text x="595" y="133" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">MQTT, time series, alerts</text>
<rect x="515" y="190" width="160" height="60" rx="5" fill="#ffffff" stroke="#7b3fa0" />
<text x="595" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Access Broker</text>
<text x="595" y="233" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">MFA, approval, recording</text>
<rect x="725" y="50" width="160" height="250" rx="6" fill="#e6f0fa" stroke="#1f5fa8" />
<text x="805" y="72" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Users</text>
<rect x="740" y="90" width="130" height="60" rx="5" fill="#ffffff" stroke="#1f5fa8" />
<text x="805" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Dashboards</text>
<text x="805" y="133" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Alerts, reports</text>
<rect x="740" y="190" width="130" height="60" rx="5" fill="#ffffff" stroke="#1f5fa8" />
<text x="805" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Service Engineer</text>
<text x="805" y="233" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Approved sessions</text>
<line x1="217" y1="50" x2="217" y2="300" stroke="#b03030" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="482" y1="50" x2="482" y2="300" stroke="#b03030" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="707" y1="50" x2="707" y2="300" stroke="#b03030" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="217" y="44" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#b03030">FW</text>
<text x="482" y="44" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#b03030">FW</text>
<text x="707" y="44" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#b03030">FW</text>
<line x1="250" y1="120" x2="185" y2="120" stroke="#333333" stroke-width="2" marker-start="url(#rmarr)" marker-end="url(#rmarr)" />
<line x1="250" y1="220" x2="185" y2="220" stroke="#333333" stroke-width="2" marker-start="url(#rmarr)" marker-end="url(#rmarr)" />
<line x1="450" y1="120" x2="515" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#rmarr)" />
<line x1="450" y1="220" x2="515" y2="220" stroke="#333333" stroke-width="2" marker-end="url(#rmarr)" />
<line x1="675" y1="120" x2="740" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#rmarr)" />
<line x1="740" y1="220" x2="675" y2="220" stroke="#333333" stroke-width="2" marker-end="url(#rmarr)" />
<circle cx="217" cy="104" r="9" fill="#ffffff" stroke="#333333" />
<text x="217" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">1</text>
<circle cx="217" cy="204" r="9" fill="#ffffff" stroke="#333333" />
<text x="217" y="208" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">2</text>
<circle cx="482" cy="104" r="9" fill="#ffffff" stroke="#333333" />
<text x="482" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">3</text>
<circle cx="482" cy="204" r="9" fill="#ffffff" stroke="#333333" />
<text x="482" y="208" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">4</text>
<circle cx="707" cy="104" r="9" fill="#ffffff" stroke="#333333" />
<text x="707" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">5</text>
<circle cx="707" cy="204" r="9" fill="#ffffff" stroke="#333333" />
<text x="707" y="208" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">6</text>

<text x="20" y="326" font-family="sans-serif" font-size="11" fill="`#111111`">1 Edge reads the PLC over OPC UA (signed and encrypted). The edge initiates, the PLC only answers.</text>

<text x="20" y="341" font-family="sans-serif" font-size="11" fill="`#111111`">2 Restricted engineering protocols, allowed only to named hosts during an approved session.</text>

<text x="20" y="356" font-family="sans-serif" font-size="11" fill="`#111111`">3 Outbound MQTT over TLS with store-and-forward buffering. No inbound internet port is opened.</text>

<text x="20" y="371" font-family="sans-serif" font-size="11" fill="`#111111`">4 Outbound TLS tunnel initiated by the gateway toward the access broker.</text>

<text x="20" y="386" font-family="sans-serif" font-size="11" fill="`#111111`">5 Dashboards via HTTPS. 6 Engineer connects to the broker with MFA, which relays to the approved target.</text>

</svg>

#### Architecture Patterns

| Pattern | Description | Inbound ports opened on the plant | Best suited for | Main risks |
| --- | --- | --- | --- | --- |
| A. Outbound data publish | Edge gateway publishes telemetry to a broker over TLS | None | Monitoring and analytics | No service capability |
| B. Unidirectional gateway (data diode) | Hardware-enforced one-way link out of the control network | None, one-way by physics | High-security sites | No acknowledgements or remote service |
| C. Broker-mediated remote access | Gateway opens an outbound tunnel to an access broker, and engineers connect to the broker | None | Machine builders and vendors with many sites | Trust in the provider, tunnel endpoint hardening |
| D. Site-to-site VPN | IPsec, WireGuard, or OpenVPN between networks | VPN endpoint (unless outbound-initiated) | Owner-operated multi-site networks | Overly broad routing turns the VPN into a flat network |
| E. Client VPN to jump host | Engineer connects by VPN to a DMZ jump host or privileged access manager, then to targets | VPN endpoint in the DMZ | Enterprise-managed service teams | Credential theft, weak MFA |
| F. Direct port forwarding | PLC or HMI reachable from the internet | One or more | Never recommended | Direct exposure of devices that lack hardened authentication |

Pattern A is the default for monitoring. Patterns C and E are the usual choices for service. Pattern D is acceptable when routing, firewalling, and access are restricted to specific hosts and ports. Pattern F should be treated as a defect.

#### Workload Allocation

| Function | PLC | Edge gateway | Access broker / platform |
| --- | --- | --- | --- |
| Deterministic control and protection | Yes | No | No |
| State and context tags, remote-enable logic | Yes | No | No |
| Validation of remote writes | Yes | Optional first check | No |
| Protocol conversion, buffering, deadbands | No | Yes | No |
| Identity, approval, session recording | No | Enforcement point | Yes |
| Fleet dashboards, alert routing, ticketing | No | No | Yes |
| Firmware and package distribution | Receives | Orchestrates | Hosts and signs |

### Connectivity

#### Link Options

| Link | Typical properties | Notes |
| --- | --- | --- |
| Wired Ethernet / fiber | Low latency, high capacity | Preferred where available, still needs firewalling |
| Cellular (LTE, 5G) | Moderate latency, metered data | Often behind carrier-grade NAT, so inbound connections usually fail and outbound-initiated tunnels are required. Private APNs can add isolation. |
| Satellite (GEO) | Round-trip delay roughly 500 to 700 ms | Poor for interactive sessions, workable for telemetry and store-and-forward |
| Satellite (LEO) | Much lower delay than GEO | Variable, check provider terms and outage behavior |
| Wi-Fi / private wireless | Varies | Treat as an untrusted medium and secure end to end |
| Multi-link failover | Primary plus backup | Failover logic must also move the tunnels and re-establish sessions |

#### Link Redundancy

For two links with availabilities $A_1$ and $A_2$ that fail independently, the combined availability is:

$$A = 1-(1-A_1)(1-A_2)$$

Two 99 % links give $1-(0.01)(0.01)=0.9999$, or 99.99 %. [Inference: independence is often optimistic, because shared power, shared backhaul, shared carriers, or one router can fail both links together.]

#### Data Budget

For $N_{tags}$ tags, an update period $T_{upd}$, an effective bytes-per-sample cost $b$ (payload plus per-sample share of protocol overhead), and a month of $t_{month}=2{,}592{,}000$ s (30 days), the monthly volume is:

$$V_{month}=\frac{N_{tags}}{T_{upd}}\,b\,t_{month}\,\rho$$

where $\rho$ is the fraction of samples that actually pass the deadband or report-by-exception filter ($\rho=1$ for unfiltered polling).

**Example**

500 tags at a 5 s period with an effective cost of 20 bytes per sample (batched, compact encoding):

$$V_{month}=\frac{500}{5}\times 20\times 2{,}592{,}000\approx 5.2\times10^{9}\ \text{bytes}\approx 5.2\ \text{GB}$$

With a deadband that lets 10 % of samples through ($\rho=0.1$), the volume falls to about 0.52 GB. Verbose text encodings such as JSON with long topic names can cost several times more per sample than binary encodings, so measure on the actual link.

#### Firewall Traversal and MTU

- **Outbound-initiated tunnels** work behind NAT and carrier-grade NAT. Common choices are TLS on TCP 443 (passes most proxies) or MQTT over TLS on TCP 8883.
- **VPN overhead reduces the usable MTU.** IPsec ESP, WireGuard, and OpenVPN all add headers. If path MTU discovery is blocked, large packets are silently dropped and sessions appear to "hang" after the handshake. Clamping the TCP maximum segment size (MSS) at the tunnel endpoint is a common remedy.
- **Keepalives** keep NAT mappings alive on cellular links. Use values shorter than the carrier's idle timeout, and measure rather than assume it.

### Protocols and Data Models

#### Protocol Roles

| Protocol | Role | Notes |
| --- | --- | --- |
| **OPC UA** (IEC 62541) | Structured, secure access to PLC data from the edge | Client/server and publish/subscribe models. Use `SignAndEncrypt` with a current security policy (for example Basic256Sha256, Aes128_Sha256_RsaOaep, or Aes256_Sha256_RsaPss). Policies `None`, Basic128Rsa15, and Basic256 are deprecated or offer no protection. |
| **MQTT** | Lightweight publish/subscribe transport from edge to cloud | Brokers decouple producers and consumers. Quality of service (QoS) 0, 1, 2. Supports a **last will and testament (LWT)**, retained messages, and keepalives. |
| **Sparkplug B** | Conventions on top of MQTT | Defines a topic namespace `spBv1.0/{group_id}/{message_type}/{edge_node_id}[/{device_id}]`, birth and death messages (NBIRTH, NDEATH, DBIRTH, DDEATH), data messages (NDATA, DDATA), command messages (NCMD, DCMD), and a protobuf payload. |
| HTTPS / REST | Dashboards, APIs, file transfer | Standard web security applies. |
| AMQP | Enterprise messaging | Common in some platforms. |
| SSH / RDP / VNC | Remote shell or desktop to engineering stations and HMIs | Only through the access broker or jump host, never exposed directly. |
| Vendor engineering protocols | Program upload/download, online diagnostics | Often proprietary. Some legacy variants lack strong authentication or encryption, so tunnel them through a controlled path to named hosts only. |
| Modbus TCP and similar legacy protocols | Simple device access | No built-in authentication or encryption. Never route across untrusted networks. |

**OPC UA reverse connect.** Newer OPC UA versions allow a server to initiate the TCP connection toward a client (a reverse connection) and then run the normal secure channel over it. This helps traverse firewalls without inbound rules. [Unverified: product support differs, so verify against the specific server and client.]

#### Topic and Namespace Design

A consistent hierarchy lets consumers subscribe by site, line, or asset and lets access control rules be expressed per prefix. A common layout is:

| Purpose | Topic example | QoS | Retained |
| --- | --- | --- | --- |
| Connection status (with LWT) | `sites/plantA-line1/status` | 1 | Yes |
| Periodic telemetry | `sites/plantA-line1/telemetry` | 1 | No |
| Events and alarms | `sites/plantA-line1/events` | 1 | No |
| Last known state per asset | `sites/plantA-line1/pump01/state` | 1 | Yes |
| Commands (downlink) | `sites/plantA-line1/cmd/request` | 1 | No |
| Command results | `sites/plantA-line1/cmd/result` | 1 | No |

Command topics should be writable only by a small set of authenticated back-end services and readable only by the target site. A command is a request, never an unconditional write: the PLC still validates it.

**Example**

A telemetry message, an event, and a status message as published by the edge (plain JSON for illustration):

```json
{
  "boot": 1794901020,
  "seq": 18422,
  "ts_acq": "2026-11-17T08:15:30.250Z",
  "tags": {
    "pump01.vib_rms_mms":     {"v": 2.114, "q": "good"},
    "pump01.bearing_temp_c":  {"v": 58.4,  "q": "good"},
    "pump01.motor_current_a": {"v": 41.7,  "q": "uncertain"}
  }
}
```

```json
{"asset": "pump01", "ts": "2026-11-17T08:15:31.020Z", "type": "alarm", "code": "VIB_HI", "severity": "warning", "value": 4.62, "limit": 4.5}
```

```json
{"online": false}
```

The pair `(boot, seq)` lets the receiver detect gaps and drop duplicates, because at-least-once delivery can repeat a message. The last message is the LWT the broker publishes when the edge disappears without a clean disconnect.

### Remote Monitoring Design

#### Data Tiers

Splitting data into tiers keeps bandwidth and cost under control while preserving diagnostic power.

| Tier | Content | Rate | Purpose |
| --- | --- | --- | --- |
| 0. Heartbeat | Connection alive, version, uptime, buffer depth | Every 10 to 60 s | Detect offline assets, measure link quality |
| 1. State and KPIs | Machine state, counters, cycle count, OEE inputs | 1 to 60 s, report-by-exception | Operations visibility |
| 2. Condition features | RMS, temperature rise, current, step timings | Seconds to minutes | Condition monitoring, trending |
| 3. Events | Alarms, faults, state transitions with context | On occurrence | Alerting, root-cause analysis |
| 4. On-demand raw | Waveforms, trace captures, diagnostic buffers | On trigger or request | Deep diagnosis |

Tier 4 data is typically captured locally (ideally with a pre-trigger buffer) and transferred when an event occurs or when a service engineer requests it.

#### Report-by-Exception

A value is sent when it changes by at least a **deadband** $\delta$, or when a maximum silence interval $T_{max}$ has elapsed, or when its quality changes:

$$\text{send if}\quad |x_t-x_{last}|\ge\delta\;\;\lor\;\;(t-t_{last})\ge T_{max}\;\;\lor\;\;q_t\ne q_{last}$$

The silence interval acts as a per-tag heartbeat, so a consumer can distinguish "unchanged" from "disconnected".

#### Connection Supervision

Three independent signals determine whether an asset is really online:

1. **Transport level:** MQTT keepalive and LWT. With keepalive $K$, an MQTT server treats the client as lost after about $1.5K$ without any packet, so $K=30$ s gives detection in roughly 45 s.
2. **Application level:** a heartbeat counter that the edge increments and that downstream systems check for change.
3. **PLC level:** a counter incremented by the gateway and monitored in the PLC (see the link watchdog below). It lets the PLC fall back to local behavior without relying on any cloud service.

An alert for "asset offline" should be separated from alarms about the machine, because a lost link says nothing about machine health.

#### Alerting

- Route alerts by severity and ownership, with acknowledgement and **escalation** if nobody responds within a defined time.
- **Deduplicate and group** related alarms, and suppress consequential alarms after a root event.
- Apply **debounce** and **hysteresis** so noisy signals do not generate floods, following alarm management principles (ISA-18.2 / IEC 62682).
- Use **state gating**: during planned stops, changeovers, or maintenance, expected conditions should not alert.
- Attach context to each alert (asset, recent values, machine state, recipe, last maintenance) so the receiver can decide whether to act remotely or dispatch.

#### Fleet and Dashboard Considerations

- Use a stable **asset identity** that survives PLC replacement or tag renaming.
- Show **data freshness** (time since last update) next to every value, so stale data is never mistaken for current data.
- Offer fleet views that aggregate health, connectivity, firmware versions, and open alerts, with drill-down to one asset.
- Keep role-based views: operators, maintenance, vendor engineers, and managers need different data.

### Remote Service Operations

#### Service Task Catalog

| Task | Typical risk | Recommended controls |
| --- | --- | --- |
| View diagnostics, logs, variable watch | Low (data exposure, PLC load) | Read-only role, approved session, rate limits |
| Download PLC backup (upload from PLC) | Low to moderate | Approved session, encrypted storage, version tag |
| Change a parameter or setpoint | Moderate | PLC-side range, rate, and state validation, audit log |
| Download a program or configuration | High | Change control, pre-change backup, local confirmation, safe machine state, rollback plan |
| Update controller or device firmware | High | Signed images, staged rollout, local confirmation, tested rollback |
| Restart a process or the controller | Moderate to high | Safe state check, local enable, notification to staff on site |
| Operate the machine remotely | High | Risk assessment, local enable, status indication, no safety function bypass |
| Remote desktop to an HMI or engineering station | Moderate to high | Jump host, session recording, no file transfer unless approved |

#### Attended versus Unattended Access

| Aspect | Attended (on-site person present) | Unattended |
| --- | --- | --- |
| Typical use | Commissioning support, risky changes | Routine diagnostics, scheduled backups |
| Approval | Operator grants access in real time | Pre-approved policy with time windows |
| Risk | Lower, because a local person can stop the session | Higher, needs strong controls and monitoring |
| Recommended for writes and downloads | Yes | Generally no |

#### Service Session Lifecycle

```mermaid
sequenceDiagram
    participant ENG as Service Engineer
    participant BRK as Access Broker
    participant OPS as Plant Operator
    participant GW as Remote Access Gateway
    participant PLC as PLC
    ENG->>BRK: Request session with asset, purpose, and duration, authenticated with MFA
    BRK->>OPS: Approval request with scope and time limit
    OPS->>PLC: Turn selector to REMOTE
    OPS-->>BRK: Approve
    BRK->>GW: Issue short-lived session authorization
    ENG->>BRK: Connect
    BRK->>GW: Relay only the allowed protocol to the allowed host
    GW->>PLC: Diagnostics and read access
    ENG->>PLC: Write request
    PLC->>PLC: Validate state, range, rate, and sequence
    PLC-->>ENG: Accepted or rejected with reason
    Note over BRK,GW: Session recorded and logged
    ENG->>BRK: End session or timer expires
    BRK->>GW: Close tunnel
    OPS->>PLC: Selector back to LOCAL
    BRK-->>OPS: Session report and audit log
```

#### Change Management for Remote Program Work

1. **Back up first.** Take and store a verified copy of the current program, configuration, and parameters before any change.
2. **Compare.** Verify that the running program matches the stored baseline (checksum or compare function), so unrecorded local changes are found before new work is layered on top.
3. **Stage.** Test the change on a simulator or test controller where possible.
4. **Approve.** Use a two-person rule for high-risk changes (an author and an independent approver).
5. **Window.** Perform the change in a planned maintenance window with the machine in a safe state and a person on site who can confirm local conditions.
6. **Download and verify.** After the download, confirm the checksum and run a defined functional test.
7. **Rollback.** Keep the previous version ready and define the trigger for rolling back.
8. **Record.** Log who, what, when, why, and the result, and update the baseline.

Online edits of a running program are riskier than a controlled download. Many controller platforms support them, and some forbid them in regulated contexts. Check platform behavior before relying on them.

#### Remote Firmware and Software Updates

- **Signed artifacts:** sign update packages and verify signatures on the device before installing. A verified signature protects against tampered or substituted images.
- **A/B (dual-partition) layout:** install to the inactive slot, test-boot, and fall back automatically if the new image fails its health check.
- **Staged rollout:** update a small canary group first, observe, then widen. Keep a stop condition.
- **Compatibility matrix:** record which firmware, runtime, and program versions are validated together.
- **Update frameworks:** for edge gateways and Linux-based devices, open-source and commercial update frameworks (for example Mender, RAUC, and SWUpdate) implement signed, atomic, rollback-capable updates. Check each project's current documentation for supported features.
- **Interrupted updates:** design for power loss and link loss mid-update. Never leave a device without a bootable image.

### Security

#### Principles

1. **No inbound exposure.** Prefer outbound-initiated connections, and deny unsolicited traffic from the internet to plant networks.
2. **Segmentation.** Place remote-facing components in a DMZ and restrict each conduit to named hosts, ports, and directions (IEC 62443 zones and conduits).
3. **Strong identity.** Individual accounts, multi-factor authentication, and certificate-based device identity. No shared vendor accounts.
4. **Least privilege and time-boxing.** Access is limited to the asset, protocol, and role needed, and expires automatically.
5. **Approval and visibility.** Sessions are approved (explicitly or by policy), indicated locally, recorded, and logged with the engineer's identity.
6. **Defense in depth at the PLC.** The controller validates remote requests regardless of the path they took. Remote access controls are not the only barrier.
7. **Assume the cloud side is attackable.** Compromise of a broker, a vendor account, or an engineer's laptop must not give unrestricted access to plant controllers.

The principle of **zero trust** (NIST SP 800-207) applies here: no connection is trusted because of its network location. Every request is authenticated, authorized, and evaluated against policy.

#### Controls by Layer

| Layer | Controls |
| --- | --- |
| Device identity | X.509 certificates per gateway, ideally with keys in a TPM or secure element. Zero-touch provisioning with a manufacturing or onboarding certificate, rotation, and revocation. |
| Transport | TLS 1.2 or later with mutual authentication, certificate pinning or private CA, strong cipher suites. |
| Broker | Per-client ACLs by topic prefix, no anonymous access, rate limits, message size limits, audit log. |
| Access broker / PAM | MFA, just-in-time access, approval workflow, session recording, credential vaulting (the engineer never sees the target password). |
| Gateway | Hardened OS, minimal services, signed updates, outbound-only rules, local logging, tamper resistance. |
| PLC | Access protection levels, disabled unused services (web server, FTP, unused OPC UA endpoints), authenticated engineering protocol where supported, remote-enable selector, write validation. |
| Operations | Logging to a central system, alerting on anomalous sessions, regular access reviews, incident response plan. |

#### Example Firewall Policy

| From | To | Port / protocol | Allowed when | Purpose |
| --- | --- | --- | --- | --- |
| Edge Gateway (DMZ) | PLC (control zone) | 4840/TCP OPC UA | Always, initiated by the edge | Read tags |
| Edge Gateway | Broker (cloud) | 8883/TCP TLS | Always, outbound | Telemetry and events |
| Remote Access Gateway | Access broker | 443/TCP TLS | Always, outbound | Tunnel for approved sessions |
| Remote Access Gateway | Named engineering host or PLC | Specific engineering protocol ports | Only during an approved session | Diagnostics and service |
| Control zone | Internet | Any | Never | No direct outbound from controllers |
| Internet | Any plant network | Any | Never | Block unsolicited inbound |

#### Example Broker Configuration

The following Mosquitto-style configuration requires client certificates, derives the username from the certificate common name (CN), and restricts each client to its own topic prefix. Option names can differ between versions, so confirm against the current Mosquitto documentation.

```text
# mosquitto.conf (excerpt)
listener 8883
cafile   /etc/mosquitto/certs/ca.crt
certfile /etc/mosquitto/certs/server.crt
keyfile  /etc/mosquitto/certs/server.key
require_certificate true
use_identity_as_username true
allow_anonymous false
tls_version tlsv1.2
acl_file /etc/mosquitto/acl
```

```text
# /etc/mosquitto/acl (excerpt)
# Each edge gateway (CN = site name) may publish only under its own prefix
pattern write sites/%u/telemetry
pattern write sites/%u/events
pattern write sites/%u/status
pattern read  sites/%u/cmd/request
pattern write sites/%u/cmd/result

# Back-end services use dedicated accounts
user backend-analytics
topic read sites/+/telemetry
topic read sites/+/events
topic read sites/+/status
```

#### Governance and Compliance

- **Vendor access.** Define what each third party may do, for how long, through which path, and who approves. Service-provider requirements are addressed by IEC 62443-2-4.
- **Records.** Keep audit trails of sessions, commands, and changes for incident investigation and quality systems.
- **Data ownership.** Agree who owns raw data, derived data, and models, and where data may be stored.
- **Personal data.** Operator names, camera feeds, and access logs can be personal data under privacy regulations.
- **Regulation.** [Unverified: the applicability of regimes such as the EU NIS2 Directive (2022/2555) and the EU Cyber Resilience Act (2024/2847) to a given machine or operator depends on sector, size, and product, so confirm with compliance specialists.]

### Safety and Machine Interaction

Remote service must never make a machine less safe.

- **Safety functions stay in certified logic.** Emergency stop, safe torque off, guard interlocks, and protective trips are implemented under functional safety standards (IEC 61508, ISO 13849). A remote path must not bypass, disable, or modify them.
- **No remote safety resets by default.** Resetting a safety function or restarting after a protective stop from a remote location may be unacceptable because the remote operator cannot see people in the hazard zone. [Unverified: specific requirements depend on machine type, risk assessment (ISO 12100), and jurisdiction.]
- **Local enable.** A physical selector or lockable switch gives site staff control over whether remote writes or remote operation are allowed.
- **Lockout/tagout compatibility.** When people are working on the machine under lockout/tagout, remote write and operate functions must be blocked.
- **Indication.** Show an unambiguous "remote session active" indicator at the machine (HMI banner, beacon), so people on site know that remote activity is possible.
- **State gating.** Allow writes and restarts only in defined machine states. The state signal should come from validated machine logic.
- **Fail-safe loss of link.** A dropped link during a session must disable remote writes, and remotely changed values should revert or hold in a defined safe manner.
- **Remote motion.** If remote operation of moving equipment is required, it needs an explicit hazard analysis, defined safeguards (for example camera confirmation, limited speed, hold-to-run enabling), and testing.

### PLC-Side Implementation

The IEC 61131-3 Structured Text examples below show three patterns: a link watchdog, a remote session gate, and a validated remote setpoint write with an audit record. Function and type availability (clock functions, `DT` handling, retentive variables) differ between platforms, so test each block on the target controller and firmware. The gate and write blocks are **not safety functions**. They govern process-level access and do not replace safety logic.

#### Link Watchdog

```iecst
FUNCTION_BLOCK FB_LinkWatchdog
VAR_INPUT
    nHeartbeat : UDINT;            // counter incremented by the gateway
    tTimeout   : TIME := T#10S;    // maximum time without a change
END_VAR
VAR_OUTPUT
    bLinkOK    : BOOL;
    bLinkLost  : BOOL;
END_VAR
VAR
    nLast      : UDINT;
    tonHB      : TON;
END_VAR

// Any change of the counter re-arms the watchdog
tonHB(IN := (nHeartbeat = nLast), PT := tTimeout);
nLast := nHeartbeat;

bLinkLost := tonHB.Q;
bLinkOK   := NOT tonHB.Q;
```

#### Remote Session Gate

The gate allows remote write access only while an approved session is open, the local selector is in the REMOTE position, the link is healthy, the session has not exceeded its maximum duration, and the machine is in a safe state.

```iecst
FUNCTION_BLOCK FB_RemoteAccessGate
VAR_INPUT
    bRemoteRequest    : BOOL;          // gateway reports an approved session is open
    bKeySwitchRemote  : BOOL;          // local selector in REMOTE position
    bLinkOK           : BOOL;          // from FB_LinkWatchdog
    bMachineSafeState : BOOL;          // from validated machine logic (stopped, guards closed)
    tMaxSession       : TIME := T#30M;
END_VAR
VAR_OUTPUT
    bSessionActive    : BOOL;          // remote session allowed (at least read access)
    bWriteEnabled     : BOOL;          // remote writes allowed
    bExpired          : BOOL;          // session timed out, latched until request drops
    nStatus           : INT;           // 0 idle, 1 read-only, 2 write enabled,
                                       // 3 expired, 4 link lost, 5 blocked by selector
    tRemaining        : TIME;
END_VAR
VAR
    tonSession        : TON;
    bCond             : BOOL;
END_VAR

// Expiry stays latched until the gateway drops the request
IF NOT bRemoteRequest THEN
    bExpired := FALSE;
END_IF

bCond := bRemoteRequest AND bKeySwitchRemote AND bLinkOK AND NOT bExpired;
tonSession(IN := bCond, PT := tMaxSession);
IF tonSession.Q THEN
    bExpired := TRUE;
END_IF

// Re-evaluate after the timer so expiry takes effect in the same scan
bSessionActive := bCond AND NOT bExpired;
bWriteEnabled  := bSessionActive AND bMachineSafeState;

IF bSessionActive THEN
    tRemaining := tMaxSession - tonSession.ET;
ELSE
    tRemaining := T#0S;
END_IF

IF bExpired THEN
    nStatus := 3;
ELSIF bRemoteRequest AND NOT bLinkOK THEN
    nStatus := 4;
ELSIF bRemoteRequest AND NOT bKeySwitchRemote THEN
    nStatus := 5;
ELSIF bWriteEnabled THEN
    nStatus := 2;
ELSIF bSessionActive THEN
    nStatus := 1;
ELSE
    nStatus := 0;
END_IF
```

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> KeySwitchWait: gateway session requested
    KeySwitchWait --> ReadOnly: selector in REMOTE and link OK
    ReadOnly --> WriteEnabled: machine in safe state
    WriteEnabled --> ReadOnly: machine leaves safe state
    ReadOnly --> KeySwitchWait: selector to LOCAL or link lost
    WriteEnabled --> KeySwitchWait: selector to LOCAL or link lost
    ReadOnly --> Expired: session timer elapsed
    WriteEnabled --> Expired: session timer elapsed
    ReadOnly --> Idle: request dropped
    WriteEnabled --> Idle: request dropped
    KeySwitchWait --> Idle: request dropped
    Expired --> Idle: request dropped
```

#### Validated Remote Setpoint Write

Every remote write is checked in the PLC: write permission, absolute range, step size, and a strictly increasing sequence number (which blocks replayed or duplicated requests). The comparisons are written in negated form on purpose: a `REAL` that is not a number compares as false in every ordering test, so a check written as "reject if out of range" could let it through, while "accept only if within range" rejects it.

```iecst
TYPE ST_AuditEvent :
STRUCT
    dtTime   : DT;       // time of the request
    nUserId  : UINT;     // identity code supplied by the gateway
    nTagId   : UINT;
    nSeq     : UDINT;
    rOld     : REAL;
    rNew     : REAL;
    nResult  : INT;      // 0 accepted, 1 not enabled, 2 out of range,
                         // 3 step too large, 4 duplicate or old sequence
END_STRUCT
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_RemoteSetpointWrite
VAR_INPUT
    bExecute      : BOOL;     // rising edge submits one request
    bNewSession   : BOOL;     // pulse at session start, resets sequence tracking
    bWriteEnabled : BOOL;     // from FB_RemoteAccessGate
    rRequested    : REAL;
    nSeq          : UDINT;
    nUserId       : UINT;
    nTagId        : UINT;
    dtNow         : DT;       // from the platform clock
    rMin          : REAL;
    rMax          : REAL;
    rMaxStep      : REAL;     // largest accepted change per request
END_VAR
VAR_IN_OUT
    rSetpoint     : REAL;
END_VAR
VAR_OUTPUT
    bAccepted     : BOOL;     // one-scan pulses
    bRejected     : BOOL;
    nReason       : INT;
    bAuditEvent   : BOOL;     // latch stAudit when this is TRUE
    stAudit       : ST_AuditEvent;
END_VAR
VAR
    fbTrig        : R_TRIG;
    nLastSeq      : UDINT;
END_VAR

bAccepted   := FALSE;
bRejected   := FALSE;
bAuditEvent := FALSE;
nReason     := 0;

IF bNewSession THEN
    nLastSeq := 0;
END_IF

fbTrig(CLK := bExecute);

IF fbTrig.Q THEN
    IF NOT bWriteEnabled THEN
        nReason := 1;
    ELSIF NOT ((rRequested >= rMin) AND (rRequested <= rMax)) THEN
        nReason := 2;                       // also rejects non-numeric values
    ELSIF NOT (ABS(rRequested - rSetpoint) <= rMaxStep) THEN
        nReason := 3;
    ELSIF nSeq <= nLastSeq THEN
        nReason := 4;
    END_IF

    stAudit.dtTime  := dtNow;
    stAudit.nUserId := nUserId;
    stAudit.nTagId  := nTagId;
    stAudit.nSeq    := nSeq;
    stAudit.rOld    := rSetpoint;

    IF nReason = 0 THEN
        rSetpoint    := rRequested;
        nLastSeq     := nSeq;
        bAccepted    := TRUE;
    ELSE
        bRejected    := TRUE;
    END_IF

    stAudit.rNew    := rSetpoint;             // value after the decision
    stAudit.nResult := nReason;
    bAuditEvent     := TRUE;
END_IF
```

**Example**

Wiring the three blocks for a heated process. The accepted setpoint still passes through the program's own limiter or rate limiter before it reaches the controller, and on session end the setpoint reverts to the recipe value:

```iecst
fbLink(nHeartbeat := nGwHeartbeat, tTimeout := T#10S);

fbGate(bRemoteRequest    := bGwSessionOpen,
       bKeySwitchRemote  := xSelectorRemote,
       bLinkOK           := fbLink.bLinkOK,
       bMachineSafeState := bMachineSafe,
       tMaxSession       := T#30M);

fbSessStart(CLK := fbGate.bSessionActive);        // R_TRIG
fbSessEnd(CLK := fbGate.bSessionActive);          // F_TRIG

fbWrite(bExecute      := bRemoteWriteCmd,
        bNewSession   := fbSessStart.Q,
        bWriteEnabled := fbGate.bWriteEnabled,
        rRequested    := rRemoteSP,
        nSeq          := nRemoteSeq,
        nUserId       := nRemoteUser,
        nTagId        := 101,
        dtNow         := dtNow,
        rMin          := 160.0,
        rMax          := 195.0,
        rMaxStep      := 5.0,
        rSetpoint     := rTempSP);

// Remote changes do not outlive the session
IF fbSessEnd.Q THEN
    rTempSP := rRecipeTempSP;
END_IF

// Persist the audit event for the gateway to forward
IF fbWrite.bAuditEvent THEN
    aAuditRing[nAuditHead] := fbWrite.stAudit;
    nAuditHead := (nAuditHead + 1) MOD 64;
END_IF
```

The loop in the process program (PID, interlocks, over-temperature protection) is unchanged and independent of the remote path. If the link fails, `bLinkOK` drops, the gate closes, and the setpoint returns to the recipe value.

### Edge Implementation

The Python example below shows an edge publisher with report-by-exception, a persistent store-and-forward queue (SQLite), mutual-TLS MQTT, a last will, and automatic reconnection. It assumes `paho-mqtt` 2.x (the `CallbackAPIVersion` argument is specific to that major version) and certificates provisioned on the device. The PLC read is a stand-in for an OPC UA client call, and production code should take the acquisition timestamp from the I/O source rather than from the edge clock.

```python
import json
import random
import sqlite3
import time
from datetime import datetime, timezone

import paho.mqtt.client as mqtt

SITE = "plantA-line1"
BROKER, PORT = "broker.example.com", 8883
TOPIC_TELE = f"sites/{SITE}/telemetry"
TOPIC_STATUS = f"sites/{SITE}/status"
MAX_ROWS = 100_000            # local buffer cap, oldest rows are dropped first
BOOT = int(time.time())       # distinguishes sequence counters across restarts

# tag: (deadband, maximum silence in seconds)
TAGS = {
    "pump01.vib_rms_mms":     (0.05, 60.0),
    "pump01.bearing_temp_c":  (0.50, 60.0),
    "pump01.motor_current_a": (0.50, 60.0),
}

_sim = {"pump01.vib_rms_mms": 2.0,
        "pump01.bearing_temp_c": 58.0,
        "pump01.motor_current_a": 41.0}


def read_plc():
    """Placeholder for an OPC UA read. Returns {tag: (value, quality)}."""
    for k in _sim:
        _sim[k] += random.gauss(0.0, 0.05)
    return {k: (round(v, 3), "good") for k, v in _sim.items()}


def now_iso():
    return datetime.now(timezone.utc).isoformat(timespec="milliseconds")


# --- Persistent store-and-forward buffer ---
db = sqlite3.connect("edge_buffer.db")
db.execute("CREATE TABLE IF NOT EXISTS q ("
           "id INTEGER PRIMARY KEY AUTOINCREMENT, "
           "topic TEXT NOT NULL, payload TEXT NOT NULL)")
db.commit()


def enqueue(topic, payload):
    db.execute("INSERT INTO q (topic, payload) VALUES (?, ?)", (topic, payload))
    db.execute("DELETE FROM q WHERE id <= (SELECT MAX(id) FROM q) - ?", (MAX_ROWS,))
    db.commit()


def flush(client, limit=200):
    """Publish buffered rows in order. A row is deleted only after the broker
    acknowledges it (QoS 1), so a dropped link never loses data. Duplicates are
    possible and are removed by the receiver using (boot, seq)."""
    rows = db.execute("SELECT id, topic, payload FROM q ORDER BY id LIMIT ?",
                      (limit,)).fetchall()
    for rid, topic, payload in rows:
        if not client.is_connected():
            return
        info = client.publish(topic, payload, qos=1)
        try:
            info.wait_for_publish(timeout=5)
        except (ValueError, RuntimeError):
            return
        if not info.is_published():
            return
        db.execute("DELETE FROM q WHERE id = ?", (rid,))
        db.commit()


def on_connect(client, userdata, flags, reason_code, properties):
    if reason_code.is_failure:
        print("Connect failed:", reason_code)
        return
    client.publish(TOPIC_STATUS,
                   json.dumps({"online": True, "ts": now_iso(), "boot": BOOT}),
                   qos=1, retain=True)


def main():
    client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2,
                         client_id=f"edge-{SITE}")
    client.tls_set(ca_certs="ca.crt", certfile="edge.crt", keyfile="edge.key")
    client.will_set(TOPIC_STATUS, json.dumps({"online": False}),
                    qos=1, retain=True)
    client.on_connect = on_connect
    client.reconnect_delay_set(min_delay=1, max_delay=60)
    client.connect_async(BROKER, PORT, keepalive=30)
    client.loop_start()

    last, seq = {}, 0
    while True:
        now = time.time()
        sample = {}
        for tag, (val, q) in read_plc().items():
            deadband, silence = TAGS[tag]
            prev = last.get(tag)
            if (prev is None or q != prev[2]
                    or abs(val - prev[0]) >= deadband
                    or now - prev[1] >= silence):
                sample[tag] = {"v": val, "q": q}
                last[tag] = (val, now, q)
        if sample:
            seq += 1
            enqueue(TOPIC_TELE, json.dumps(
                {"boot": BOOT, "seq": seq, "ts_acq": now_iso(), "tags": sample}))
        flush(client)
        time.sleep(1.0)


if __name__ == "__main__":
    main()
```

**Output**

Illustrative messages seen by a subscriber to `sites/plantA-line1/#` (values and timestamps vary):

```text
sites/plantA-line1/status     {"online": true, "ts": "2026-11-17T08:15:29.980Z", "boot": 1794901020}
sites/plantA-line1/telemetry  {"boot": 1794901020, "seq": 1, "ts_acq": "2026-11-17T08:15:30.250Z", "tags": {"pump01.vib_rms_mms": {"v": 2.014, "q": "good"}, "pump01.bearing_temp_c": {"v": 58.021, "q": "good"}, "pump01.motor_current_a": {"v": 40.987, "q": "good"}}}
sites/plantA-line1/telemetry  {"boot": 1794901020, "seq": 2, "ts_acq": "2026-11-17T08:16:31.260Z", "tags": {"pump01.bearing_temp_c": {"v": 58.9, "q": "good"}}}
sites/plantA-line1/status     {"online": false}
```

The last line is the broker publishing the last will after the edge lost its connection without a clean disconnect. After the link returns, buffered messages are delivered in order, and the receiver uses `(boot, seq)` to detect gaps and duplicates.

Commands (downlink) deliberately do not appear in this example. A command consumer on the edge should only forward a request to the PLC after checking the session state, and the PLC performs its own validation (see the setpoint write block).

### Measuring Value

#### Availability and Repair Time

Availability of an asset in terms of mean time between failures (MTBF) and mean time to repair (MTTR) is:

$$A=\frac{MTBF}{MTBF+MTTR}$$

The repair time decomposes into stages:

$$MTTR=T_{detect}+T_{respond}+T_{diagnose}+T_{travel}+T_{repair}+T_{verify}$$

Remote monitoring shortens $T_{detect}$ and $T_{diagnose}$. Remote service removes $T_{travel}$ for the fraction $p_r$ of incidents that can be resolved remotely, so the expected repair time becomes:

$$E[MTTR]=T_{base}+(1-p_r)\,T_{travel},\qquad T_{base}=T_{detect}+T_{respond}+T_{diagnose}+T_{repair}+T_{verify}$$

**Example**

Assume $T_{base}=5$ h (0.5 + 1 + 2 + 1 + 0.5), $T_{travel}=4$ h, $p_r=0.4$, and $MTBF=500$ h (illustrative numbers):

- Without remote service: $MTTR=5+4=9$ h, so $A=500/509\approx 98.23\,\%$.
- With remote service: $E[MTTR]=5+0.6\times 4=7.4$ h, so $A=500/507.4\approx 98.54\,\%$.

The calculation ignores faster diagnosis from better data, so it is conservative in that respect. It also assumes the remote path itself is available when needed.

#### Operational KPIs

| KPI | Definition | Why it matters |
| --- | --- | --- |
| Time to detect | Fault onset to alert | Value of monitoring |
| Time to acknowledge | Alert to human acknowledgement | Effectiveness of escalation |
| Remote resolution rate | $p_r=N_{remote}/N_{total}$ | Value of remote service |
| First-time-fix rate | Incidents fixed on first intervention | Quality of diagnosis, including parts and skills needed |
| Link availability | Fraction of time the asset is reachable | Fitness of connectivity |
| Data completeness | Received samples versus expected samples | Quality of store-and-forward and buffering |
| Session duration and count | Remote sessions per asset and their length | Audit, cost, and risk exposure |
| Rejected remote writes | Count and reason distribution | Misuse, training needs, or poor limits |
| Patch and firmware currency | Share of assets on the approved version | Security posture |

### Incident Handling Flow

```mermaid
flowchart TD
    A[Alert received] --> B{Asset online and data fresh?}
    B -- No --> C[Check link, gateway, power, carrier status]
    C --> D{Link restored remotely?}
    D -- No --> E[Dispatch site support]
    D -- Yes --> F[Review alarm and context]
    B -- Yes --> F
    F --> G{Safe to diagnose remotely?}
    G -- No --> E
    G -- Yes --> H[Open approved read-only session]
    H --> I{Root cause identified?}
    I -- No --> J[Capture raw data and escalate to specialist]
    J --> E
    I -- Yes --> K{Fix needs a write, restart, or program change?}
    K -- No --> L[Guide on-site staff or close with recommendation]
    K -- Yes --> M[Request approval and local enable]
    M --> N[Apply change under change control]
    N --> O[Verify, record, and close session]
    L --> O
    E --> O
```

### Implementation Workflow

1. **Define the use cases and the level.** Decide whether the goal is observe, diagnose, parameterize, maintain, or operate, and justify each level above observe.
2. **Inventory assets and data.** List signals, protocols, firmware versions, existing connectivity, and which assets can be reached by which path.
3. **Assess risk.** Perform a security and safety risk assessment for each remote function, including IEC 62443 zone and conduit design.
4. **Select the architecture pattern.** Prefer outbound-only for monitoring, and broker-mediated or jump-host access for service.
5. **Design identities and roles.** Device certificates, individual engineer accounts, role definitions, approval rules, and session limits.
6. **Design the data model.** Namespace, asset identity, units, quality, timestamps at the source, tiers, deadbands, and heartbeats.
7. **Design the PLC interface.** Heartbeat input, remote-enable selector, machine-state gating, validated writes, audit events, fallback and revert behavior.
8. **Build and harden the gateway.** Minimal services, signed updates, firewall rules, logging, local buffering, and certificate lifecycle.
9. **Define the operating model.** Alert routing and escalation, runbooks, change management, on-call coverage, and vendor access agreements.
10. **Test failure modes.** Link loss during a session, broker outage, expired certificates, clock errors, duplicate commands, buffer overflow, power loss during an update.
11. **Pilot.** Start with a few assets in monitoring mode, confirm data quality and alert usefulness, then enable service features in stages.
12. **Operate and review.** Track KPIs, review access logs and rejected writes, rotate credentials, test rollback, and revisit the risk assessment after every significant change.

### Common Pitfalls

- **Exposed controllers.** Port-forwarding a PLC, HMI, or engineering protocol to the internet. Direct exposure bypasses every control described here.
- **Shared vendor accounts and permanent tunnels.** They remove accountability, never expire, and are a frequent source of unauthorized access.
- **Flat VPN routing.** A VPN that gives access to the whole control network turns one compromised laptop into a plant-wide incident.
- **Ignoring link loss.** Control logic or procedures that assume the remote system is always available. Define local autonomy and fallback.
- **Stale data shown as live.** Dashboards without freshness indicators let people act on old values.
- **Misaligned or edge-stamped timestamps.** Time stamped at read time instead of at the source corrupts event order and trend analysis. Synchronize clocks (NTP or PTP) across devices.
- **Alarm floods and unowned alerts.** Without grouping, debounce, ownership, and escalation, remote alerts are ignored.
- **Unvalidated remote writes.** Trusting the gateway or the engineer's tool to enforce limits. The PLC must validate.
- **Remote changes that persist silently.** A temporary remote adjustment that becomes the permanent operating point without being recorded.
- **Certificate expiry.** Expired device or broker certificates take a whole fleet offline at once. Monitor expiry and automate renewal.
- **Update without rollback.** A failed remote firmware update that leaves a device unreachable and unrecoverable except by a site visit.
- **MTU and NAT issues.** VPN or cellular links that work for small packets and fail for large ones, or mappings that expire during idle periods.
- **Unmetered data costs.** Polling everything at full rate over cellular. Budget data and use deadbands and batching.
- **Safety creep.** Gradually allowing remote resets or operation of hazardous functions without a safety assessment.
- **No local visibility.** Staff on site not knowing that a remote session is active.
- **Over-reliance on one provider.** Contracts and architectures with no exit path or offline mode.

### Standards and Frameworks Reference

| Standard or framework | Relevance |
| --- | --- |
| IEC 62443 series | Industrial automation and control systems security: zones and conduits (62443-3-2), system security requirements including access via untrusted networks (62443-3-3), service provider requirements (62443-2-4), component requirements (62443-4-2), secure development (62443-4-1) |
| NIST SP 800-82 (Rev. 3) | Guide to operational technology security |
| NIST SP 800-207 | Zero trust architecture |
| ISO/IEC 27001 | Information security management systems |
| OPC UA (IEC 62541) | Secure, interoperable data access, security policies, and PubSub |
| MQTT (OASIS 3.1.1 and 5.0, ISO/IEC 20922 for 3.1.1) | Publish/subscribe transport used for telemetry |
| Sparkplug (Eclipse Foundation) | Topic namespace, state management, and payload conventions on MQTT |
| ISA-18.2 / IEC 62682 | Alarm management lifecycle |
| IEC 61131-3 | PLC programming languages used for the gate, watchdog, and validation blocks |
| IEC 61508, ISO 13849-1 | Functional safety of control systems, which remote functions must not undermine |
| ISO 12100 | Risk assessment and risk reduction for machinery |
| EU NIS2 Directive (2022/2555), EU Cyber Resilience Act (2024/2847) | Cybersecurity regulation that may apply depending on sector and product [Unverified: confirm applicability] |

**Conclusion**

Remote monitoring and remote service multiply the reach of a small expert team, but they only deliver that value when the connectivity architecture, the security model, and the PLC logic work together. Monitoring should be built as outbound-only, tiered, buffered, and honest about data freshness. Service should be built as a separate, tightly controlled capability: approved, time-boxed, recorded, and gated locally by a physical enable and by machine state. The PLC remains the final authority, validating every remote request, reverting temporary changes, and continuing safe local operation when the link disappears. Starting with read-only visibility and a few well-chosen alerts, then adding validated parameter changes and controlled maintenance workflows as evidence and governance mature, is the most dependable path.

**Related Topics**

- Industrial network segmentation and IEC 62443 zones and conduits
- Secure remote access: VPN, privileged access management, and zero trust
- OPC UA security configuration and certificate management
- MQTT broker design, Sparkplug B, and the Unified Namespace
- Edge gateway hardening, provisioning, and fleet management
- Over-the-air firmware updates and rollback strategies
- Alarm management and escalation design (ISA-18.2)
- PLC program version control and change management
- Condition monitoring techniques and predictive maintenance workflows
- Cellular and satellite connectivity for industrial sites
- Time synchronization (NTP, PTP) and timestamp integrity
- Functional safety boundaries for remote operation