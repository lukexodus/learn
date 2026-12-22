## Network Management and Observability


### Scope and Purpose

Network management is the set of practices and tools used to configure, monitor, maintain and secure a network across its lifecycle. Observability is the property of a system that lets operators infer its internal state from the data it emits (metrics, logs, traces, flow records and packets) and ask new questions without redeploying instrumentation. In Cyber-Physical Systems (CPS) and Industry 4.0 plants, a network fault becomes a physical consequence such as a stopped line, a scrapped batch or a safety interlock trip, so management and observability must serve both IT goals (capacity, security, service quality) and OT goals (availability, determinism, safe operation).

This topic covers the management architecture, data sources and protocols, telemetry pipelines, passive OT monitoring, metrics and the mathematics behind them, alerting, configuration and change management, security of the management plane, troubleshooting, and a maturity roadmap. It assumes the Purdue reference model (Levels 0–5 plus a Level 3.5 industrial DMZ) and the IEC 62443 concepts of zones (groups of assets with common security requirements) and conduits (controlled communication paths between zones).

**Key Points**

- Monitoring answers "is it up and within thresholds?" (known failure modes). Observability supports diagnosing unknown failure modes by correlating several telemetry types.
- Industrial networks need all of: device and interface metrics, logs and events, flow records, packet-level evidence, configuration state, topology and asset inventory, and time synchronization to correlate them.
- OT monitoring favors passive methods (SPAN/TAP, flow export, read-only SNMP) over active scanning, because legacy controllers can misbehave under unexpected traffic.
- Polling averages hide short events. A 30 s SNMP poll cannot see a 10 ms microburst, so use queue counters, streaming telemetry and TSN diagnostics where timing matters.
- The management plane is a high-value attack path. It needs its own segmentation, authentication, encryption and logging, and many industrial devices support only SNMPv1/v2c, which requires compensating controls.
- Telemetry is only useful if clocks agree, devices are inventoried, and alerts map to an owner and a runbook.

### Concepts and Frameworks

#### Monitoring versus Observability

| Aspect | Monitoring | Observability |
| --- | --- | --- |
| Question answered | "Is a known condition occurring?" | "Why is this happening, including conditions nobody predicted?" |
| Data model | Predefined checks and thresholds | High-cardinality, correlatable telemetry that can be queried ad hoc |
| Typical output | Up/down status, threshold alarms | Root-cause paths, dependency graphs, baselines |
| Failure it suits | Known, enumerable | Novel, intermittent, multi-factor |

The telemetry signal classes are often summarized as MELT: metrics, events, logs and traces. Network practice adds flow records (who talked to whom, how much) and packet captures (full evidence) to this set.

#### FCAPS

The ITU-T FCAPS model (from TMN, M.3400) organizes management functions, and it maps cleanly to plant operations:

| Function | Industrial meaning | Typical tools or data |
| --- | --- | --- |
| Fault | Detect and isolate link, device, ring and service failures | Traps, syslog, link-state events, MRP ring alarms |
| Configuration | Baselines, versioning, drift detection, provisioning | Git, Ansible, NETCONF, backup tools |
| Accounting | Usage and ownership (often cost allocation or tenant tracking) | Flow records, IPAM, CMDB |
| Performance | Latency, jitter, loss, utilization, queue behavior | SNMP, streaming telemetry, probes, TSN counters |
| Security | Authentication, audit, anomaly detection, segmentation verification | AAA logs, IDS, SIEM, policy audits |

#### Industrial Priorities

IT management traditionally prioritizes confidentiality, then integrity, then availability. OT prioritizes availability and safety, then integrity, then confidentiality. Tooling decisions follow from that: an agent that consumes CPU on a controller, or a scan that disturbs a fieldbus gateway, is unacceptable even if it improves visibility.

### Management Architecture

#### Management Plane Placement

| Model | Description | Industrial considerations |
| --- | --- | --- |
| Out-of-band (OOB) | Dedicated management network (separate ports, VLAN/VRF or physically separate fabric) plus console servers | Preferred for core and distribution gear. Survives data-plane faults and limits blast radius. Costs cabling and ports. |
| In-band with management VRF/VLAN | Management traffic shares the physical links but is logically isolated | Common for access switches in cells where separate cabling is impractical. Management reachability depends on the data plane. |
| Fully in-band, no isolation | Management shares the production VLAN | Avoid. A compromised or misbehaving host can reach device management interfaces. |

Operators typically reach management interfaces through a jump host or privileged access management (PAM) system in the industrial DMZ, not directly from enterprise networks. Collectors sit in or next to each zone so polling does not cross zone boundaries, and only summarized or forwarded telemetry traverses conduits.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 470" width="100%" role="img" aria-label="Layered industrial network observability stack">
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Industrial Network Observability Stack (svg_diagram)</text>
<rect x="10" y="40" width="780" height="420" rx="8" fill="#ffffff" stroke="#999999" />
<rect x="40" y="55" width="720" height="60" fill="#ffd9d9" stroke="#1a1a1a" />
<text x="400" y="78" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#1a1a1a">Action Layer</text>
<text x="400" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Alerting and on-call | Dashboards | Ticketing (ITSM) | Automation and approved change</text>
<line x1="400" y1="135" x2="400" y2="117" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arr)" />
<rect x="40" y="135" width="720" height="60" fill="#e8d9ff" stroke="#1a1a1a" />
<text x="400" y="158" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#1a1a1a">Analysis Layer</text>
<text x="400" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Correlation | Baselines and anomaly detection | Topology and dependency maps | SIEM</text>
<line x1="400" y1="215" x2="400" y2="197" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arr)" />
<text x="415" y="210" font-family="sans-serif" font-size="11" fill="#1a1a1a">query, correlate</text>
<rect x="40" y="215" width="720" height="60" fill="#cfe8ff" stroke="#1a1a1a" />
<text x="400" y="238" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#1a1a1a">Storage Layer</text>
<text x="400" y="260" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Time-series DB | Log store | Flow and packet store | CMDB, IPAM, config repository</text>
<line x1="400" y1="295" x2="400" y2="277" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arr)" />
<text x="415" y="290" font-family="sans-serif" font-size="11" fill="#1a1a1a">normalize, timestamp, enrich</text>
<rect x="40" y="295" width="720" height="60" fill="#ffe6a8" stroke="#1a1a1a" />
<text x="400" y="318" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#1a1a1a">Collection and Transport Layer</text>
<text x="400" y="340" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">SNMP pollers | Syslog relays | Flow collectors | OpenTelemetry Collector | Passive sensors</text>
<line x1="400" y1="375" x2="400" y2="357" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arr)" />
<text x="415" y="370" font-family="sans-serif" font-size="11" fill="#1a1a1a">SNMP, syslog, IPFIX, gNMI, mirrored traffic</text>
<rect x="40" y="375" width="720" height="65" fill="#d6f5d6" stroke="#1a1a1a" />
<text x="400" y="398" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#1a1a1a">Telemetry Sources</text>
<text x="400" y="420" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Switches | Routers | Firewalls | PLCs | Drives | Wireless and 5G | Servers | UPS | Gateways</text>
<text x="400" y="454" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Management actions (config push, quarantine, tickets) flow downward through controlled change processes.</text>
</svg>

#### Telemetry Across Purdue Levels

```mermaid
flowchart LR
    subgraph L02["Levels 0-2: Cell and Area OT"]
        DEV["Switches, PLCs, drives, access points"]
        TAP["TAP or SPAN port + passive sensor"]
        LC["Local collector: SNMP, syslog, flow"]
        DEV --> LC
        DEV -. mirror .-> TAP
        TAP --> LC
    end
    subgraph L3["Level 3: Site Operations"]
        SC["Site collector + OpenTelemetry Collector"]
        TS["Time-series DB + log store"]
        SOC["Site dashboards and alerting"]
        SC --> TS --> SOC
    end
    subgraph DMZ["Level 3.5: Industrial DMZ"]
        FW["Firewall conduit"]
        RELAY["Forwarder or data diode gateway"]
        JUMP["Jump host / PAM"]
    end
    subgraph ENT["Levels 4-5: Enterprise and Cloud"]
        SIEM["SIEM and central observability"]
        ITSM["ITSM and CMDB"]
    end
    LC --> SC
    SC --> RELAY --> SIEM
    SIEM --> ITSM
    JUMP -. restricted management access .-> SC
    FW --- RELAY
```

Direction matters. Telemetry flows upward and administrative access flows downward through a small number of authenticated, logged paths. Where policy requires unidirectional transfer, a data diode or unidirectional gateway carries telemetry, typically as syslog or protocol-specific replication. Because there is no return channel, the design must tolerate loss, so it needs buffering, forward error correction or application-level reconciliation, and each of these is product-dependent.

### Data Sources and Protocols

| Source / protocol | Data type | Typical transport | Industrial notes |
| --- | --- | --- | --- |
| SNMP (v1/v2c/v3) | Metrics, inventory, traps | UDP 161 (poll), UDP 162 (traps) | Near-universal on managed switches and many industrial devices. Many devices support only v1/v2c, so restrict by ACL and keep it read-only. |
| Syslog (RFC 5424) | Logs, events | UDP 514, TCP 514, TLS on TCP 6514 (RFC 5425) | UDP is lossy. Prefer TCP/TLS with local disk buffering where devices support it. |
| NETCONF / RESTCONF with YANG | Configuration and state | SSH (TCP 830), HTTPS | Transactional config with rollback in NETCONF. Vendor YANG coverage varies. |
| gNMI / gRPC streaming telemetry | High-rate metrics, on-change events | gRPC over TLS (commonly TCP 9339, vendor defaults differ) | Sample and on-change subscriptions. Supported on newer switches, rare on legacy OT gear. |
| YANG-Push (RFC 8641) | Subscribed datastore updates | NETCONF/RESTCONF | Standardized push model. Device support varies. |
| IPFIX (RFC 7011), NetFlow v9, sFlow v5 | Flow records or packet samples | UDP 4739 (IPFIX), 2055 (common NetFlow), 6343 (sFlow) | Conversation inventory and capacity analysis. Sampling can miss rare, low-rate OT flows. |
| LLDP (IEEE 802.1AB) | Neighbor and topology | Layer 2 multicast | Topology discovery. Keep it on managed links and filter at plant boundaries. |
| Port mirroring (SPAN/RSPAN) / network TAP | Packets | Mirror port or inline TAP | Basis of passive OT monitoring. SPAN can drop frames under load, while a TAP does not alter traffic. |
| OTLP (OpenTelemetry) | Metrics, logs, traces | gRPC 4317, HTTP 4318 | Vendor-neutral pipeline between agents, collectors and backends. |
| MQTT telemetry (e.g., Sparkplug) | Application and device metrics | TCP 1883 / 8883 | Broker health is exposed through `$SYS` topics on many brokers. |
| OPC UA | Server and device diagnostics | `opc.tcp` 4840, HTTPS | Servers expose status and diagnostic nodes. Contents are vendor-specific. |
| Environmental and power (UPS-MIB, Redfish, Modbus) | Temperature, load, battery | SNMP, HTTPS, Modbus TCP | Cabinet and power conditions often explain "network" faults. |
| ICMP / TWAMP (RFC 5357) | Reachability, delay | ICMP, UDP | Active probes. Limit to infrastructure devices. |

#### SNMP

| Version | Security model | Notes |
| --- | --- | --- |
| SNMPv1 | Community string in cleartext | Legacy. Only 32-bit counters. |
| SNMPv2c | Community string in cleartext | Adds `GetBulk` and 64-bit counters (`ifHCInOctets`). Still common on industrial equipment. |
| SNMPv3 | User-based Security Model (USM, RFC 3414), with `noAuthNoPriv`, `authNoPriv`, `authPriv`, plus access control (VACM, RFC 3415) | Use `authPriv` wherever supported. |

Practical points:

- Use the high-capacity counters (`ifHCInOctets`, `ifHCOutOctets`, `ifHighSpeed`) from IF-MIB for any link of 100 Mbit/s or more. The 32-bit counters wrap too quickly.
- `ifIndex` values may change after reboot or reconfiguration on some platforms. Label metrics with `ifName` or `ifDescr`, not only `ifIndex`.
- `sysUpTime` is a 32-bit count of hundredths of a second and wraps after about 497 days. Do not treat a wrap as a reboot without checking.
- Polling intervals trade resolution against device CPU and network load. Thirty to sixty seconds is common for interfaces, and longer for inventory data.
- Traps and informs give low-latency event notification, but UDP traps can be lost. Combine them with periodic polling for state reconciliation.

**Example** (SNMPv3 read-only access restricted to monitoring stations, IOS-style syntax, illustrative and varies by platform):



```
ip access-list standard MGMT-SNMP
 permit 10.10.0.0 0.0.0.255
!
snmp-server view OT-RO iso included
snmp-server group OT-MON v3 priv read OT-RO access MGMT-SNMP
snmp-server user monitor OT-MON v3 auth sha <AUTH_SECRET> priv aes 128 <PRIV_SECRET>
snmp-server enable traps link-status
snmp-server host 10.10.0.21 version 3 priv monitor
```

**Example** (computing a correct rate from SNMP octet counters, including wrap handling):

```python
def counter_rate(prev: int, curr: int, dt: float, bits: int = 64) -> float:
    """Rate in units/s from two counter samples.
    A negative delta is treated as a wrap. A device reset also yields
    a negative delta, so confirm with sysUpTime or
    ifCounterDiscontinuityTime before trusting the result."""
    delta = curr - prev
    if delta < 0:
        delta += 2 ** bits
    return delta / dt

# 32-bit counter wrapped between two polls 30 s apart
r = counter_rate(4294960000, 1500, 30, bits=32)
print(f"{r:.1f} bytes/s = {r*8:.1f} bit/s")

# time for a 32-bit octet counter to wrap at line rate
for mbps in (100, 1000, 10000):
    print(f"{mbps:>6} Mbit/s wraps in {2**32 * 8 / (mbps * 1e6):.1f} s")
```

**Output**



```
293.2 bytes/s = 2345.6 bit/s
   100 Mbit/s wraps in 343.6 s
  1000 Mbit/s wraps in 34.4 s
 10000 Mbit/s wraps in 3.4 s
```

At 1 Gbit/s, a 32-bit counter wraps in about 34 s, so a 60 s poll can lose a whole wrap and under-report the rate. This is why the 64-bit counters matter.

#### Syslog

Syslog messages carry a facility and a severity (0 Emergency to 7 Debug). RFC 5424 defines the structured message format, RFC 5426 the UDP transport and RFC 5425 the TLS transport. Design points:

- Normalize timestamps to UTC and include the device identity (hostname or stable ID) in every record.
- Forward in two stages: devices to a local relay (reliable, close to the source), then relay to the central store.
- Parse and tag events (link up/down, MAC flap, ring topology change, login failure, config change) so alerts can use fields instead of regular expressions.

**Example** (rsyslog relay forwarding over TLS with a disk-assisted queue):



```
# /etc/rsyslog.d/50-forward-tls.conf
global(
  DefaultNetstreamDriver="gtls"
  DefaultNetstreamDriverCAFile="/etc/pki/rsyslog/ca.pem"
  DefaultNetstreamDriverCertFile="/etc/pki/rsyslog/relay.pem"
  DefaultNetstreamDriverKeyFile="/etc/pki/rsyslog/relay.key"
)

action(
  type="omfwd"
  target="logs.site.plant.example"
  port="6514"
  protocol="tcp"
  StreamDriver="gtls"
  StreamDriverMode="1"
  StreamDriverAuthMode="x509/name"
  StreamDriverPermittedPeers="logs.site.plant.example"
  queue.type="LinkedList"
  queue.filename="fwd_site"
  queue.maxDiskSpace="1g"
  queue.saveOnShutdown="on"
  action.resumeRetryCount="-1"
)
```

#### Flow Telemetry

Flow records summarize conversations (5-tuple, byte and packet counts, timestamps). They answer "who talks to whom" and support capacity planning, segmentation verification and anomaly detection.

- NetFlow v9 and IPFIX export per-flow records, which can be unsampled or sampled.
- sFlow exports sampled packet headers and counters. A sampling rate of 1:$N$ estimates traffic as the sampled count times $N$.

For sFlow-style packet sampling, the 95% confidence error on a measured quantity is approximately:

$$\varepsilon \approx 196\sqrt{\frac{1}{c}}\ \%$$

where $c$ is the number of samples collected for that quantity. With $c=1000$ samples the error is about 6.2%, and with $c=10{,}000$ it falls to about 2.0%. Industrial control traffic is often low-rate and periodic, so a rare but important flow (for example, an engineering workstation download) may produce too few samples to see. For OT segments, prefer unsampled flow export or passive packet-based sensors where the hardware supports them.

#### Streaming Telemetry

Streaming telemetry replaces periodic polling with device-initiated, model-driven push. gNMI subscriptions can be `SAMPLE` (periodic), `ON_CHANGE` (event-driven) or `TARGET_DEFINED`, and they use YANG paths such as interface counters or queue statistics. Advantages are finer time resolution, lower polling overhead on the device's management CPU and structured data. Limits are uneven support on industrial hardware, vendor-specific path coverage and the need for collectors that handle gRPC at scale.

### Passive OT Network Monitoring

#### Why Passive

Legacy PLCs, drives and gateways may have limited TCP/IP stacks, and unexpected scans, malformed probes or connection floods can cause faults or resets. Passive monitoring observes a copy of production traffic without sending packets into the process network.

| Method | Mechanism | Strengths | Cautions |
| --- | --- | --- | --- |
| Network TAP | Hardware copy of traffic | Full fidelity, no impact on the link, fail-safe designs available | Cost and installation, and a physical change to the cell. |
| SPAN / port mirror | Switch copies traffic to a monitor port | No extra hardware | Can drop frames under load, consumes switch resources, may reorder or alter timing. Mirrored VLAN tags and truncation vary by platform. |
| Flow export | Summarized records | Low overhead | No payload, possible sampling loss. |
| Safe active queries | Read-only protocol requests to known devices | Fills gaps such as firmware versions | Run only in approved windows, using vendor-supported methods. |

#### What the Sensors See

Passive sensors decode industrial protocols (Modbus TCP, DNP3, EtherNet/IP and CIP, PROFINET discovery and configuration services, S7comm, IEC 61850 MMS and GOOSE, OPC UA, BACnet) to build:

- An asset inventory (vendor, model, firmware where observable, role).
- A communication map (which assets talk, over which function codes or services).
- A baseline (cyclic periodicity, message rate, write operations).
- Detections (new device, new conversation, unauthorized write, firmware download, protocol violations, scanning).

Open-source building blocks include Zeek (with industrial protocol parsers from community projects), Suricata (with Modbus, DNP3 and EtherNet/IP parsers) and Malcolm (a packaged network-traffic-analysis suite). Commercial OT-monitoring platforms exist as well, and their protocol coverage, deployment model and integrations differ.

Cyclic, hard-real-time traffic is also highly regular. Its constancy makes statistical anomaly detection effective: a controller whose packet rate or inter-arrival time departs from baseline is a strong signal.

An exponentially weighted moving average (EWMA) is a simple baseline for a metric $x_t$:

$$S_t = \alpha x_t + (1-\alpha)S_{t-1}, \qquad 0<\alpha\le 1$$

and the deviation can be expressed as a z-score:

$$z_t = \frac{x_t - \mu}{\sigma}$$

where $\mu$ and $\sigma$ come from a trailing window. Alert when $|z_t|$ exceeds a threshold sustained over several intervals. Choose the window to be much longer than the process cycle so that normal periodic variation does not trigger alerts.

### Metrics and Their Mathematics

#### What to Measure

| Layer | Metrics and signals | Example data sources |
| --- | --- | --- |
| Physical | Link state and flaps, optical receive power and temperature (digital diagnostics on SFPs), cable and PoE faults, cabinet temperature, UPS state | SNMP, device CLI/gNMI, environmental sensors |
| Layer 2 | Interface errors (CRC, alignment, runts), discards, duplex or speed mismatches, MAC flapping, storm-control events, spanning-tree or ring topology changes (RSTP, MRP, HSR/PRP status) | SNMP, syslog, streaming telemetry |
| Layer 3 / routing | Neighbor adjacency state, route table changes, first-hop redundancy state, ARP/NDP table size | SNMP, syslog, gNMI |
| Quality of service | Per-queue depth and drops, shaper counters, DSCP/PCP marking verification | Streaming telemetry, SNMP (vendor MIBs) |
| Time | PTP offset from grandmaster, path delay, grandmaster changes, NTP offset and stratum | PTP management/telemetry, NTP monitoring |
| Deterministic networking | TSN gate-miss and stream-filter counters, frame replication and elimination statistics | Device YANG/MIBs where supported [Unverified: coverage varies by device] |
| Wireless | Signal strength, channel utilization, retry rate, roaming events. For private 5G: RSRP, RSRQ, SINR, session latency | Controller APIs, SNMP, vendor telemetry |
| Device health | CPU, memory, temperature, fan and power supply state, flash wear, uptime, configuration changes | SNMP, gNMI, syslog |
| Application / service | OPC UA session and subscription health, MQTT broker connections and message rates, connection loss alarms from controllers | OPC UA diagnostics, broker statistics |
| Security | Authentication failures, ACL denies, new MAC/IP, config diffs, privilege changes | Syslog, AAA logs, IDS |

#### Utilization, Loss and Jitter

Link utilization over an interval $\Delta t$ for a link of rate $R$ bit/s, using octet counter difference $\Delta B$:

$$U = \frac{8\,\Delta B}{\Delta t\cdot R}$$

Packet loss ratio from sent and received packet counts:

$$P_{loss} = \frac{N_{sent}-N_{recv}}{N_{sent}}$$

Interarrival jitter as defined for RTP in RFC 3550 is an exponentially smoothed estimate of the delay variation $D$ between consecutive packets:

$$J_i = J_{i-1} + \frac{|D(i-1,i)| - J_{i-1}}{16}$$

For cyclic industrial traffic, the practical jitter measure is the deviation of the measured inter-arrival time from the nominal cycle time. For example, a 1 ms I/O cycle with arrivals deviating by more than a configured fraction of the cycle may cause the receiving device to flag a watchdog fault.

#### Why Polling Hides Short Events

Average rate over a poll window dilutes bursts. Consider a 1 Gbit/s link that carries a 10 ms burst at full rate inside a 30 s polling interval:

$$\frac{10^{9}\ \text{bit/s}\times 0.01\ \text{s}}{30\ \text{s}} \approx 3.3\times 10^{5}\ \text{bit/s} \approx 0.33\ \text{Mbit/s}$$

The poll reports about 0.03% utilization even though the burst may have filled egress queues and caused drops. The Nyquist-style rule applies: to resolve events of duration $\tau$, the sampling interval should be no longer than about $\tau/2$. For microbursts, use queue-depth watermarks, drop counters, on-change or high-rate streaming telemetry, and packet capture rather than faster SNMP polling.

#### Availability

Availability from mean time between failures (MTBF) and mean time to repair (MTTR):

$$A=\frac{MTBF}{MTBF+MTTR}$$

For components in series (all must work) and in parallel (any one suffices):

$$A_{series}=\prod_{i=1}^{n}A_i,\qquad A_{parallel}=1-\prod_{i=1}^{n}(1-A_i)$$

**Example:** Five switches in series, each with $A=0.999$:

$$A_{series}=0.999^{5}\approx 0.99501$$

which is about 43.7 hours of expected downtime per year (calculated as $(1-0.99501)\times 8760$). Two redundant, independent paths, each with $A=0.99501$, give:

$$A_{parallel}=1-(1-0.99501)^2\approx 0.999975$$

The independence assumption is the weak point. Shared power, shared conduits and common-mode software faults reduce real-world redundancy benefit [Inference: actual results depend on failure-domain separation].

Operational response metrics complement availability: mean time to detect (MTTD), to acknowledge (MTTA) and to repair (MTTR). Observability work primarily lowers MTTD and the diagnosis part of MTTR.

#### Storage Sizing

Capacity for a time-series database scales with series count, scrape frequency, bytes per sample and retention:

$$S = N_{series}\times\frac{86400}{\Delta t}\times b\times D$$

**Example:** 200 devices with about 24 ports each and 10 metrics per port give 48,000 series. Add 50 device-level metrics per device (10,000 series) for about 58,000 series. At $\Delta t=30$ s there are 2,880 samples per series per day, or about 167 million samples per day. At roughly 1.5 bytes per sample after compression and 90 days of retention:

$$S \approx 58{,}000\times 2{,}880\times 1.5\ \text{B}\times 90 \approx 22.6\ \text{GB}$$

Actual size depends on the database, compression, label cardinality and series churn [Inference: treat the figure as an order-of-magnitude planning estimate].

### Telemetry Pipeline Implementation

Common open-source components include Prometheus with `snmp_exporter` (metrics), Grafana (dashboards), Loki or Elasticsearch/OpenSearch (logs), Telegraf with InfluxDB (metrics), Zabbix, Icinga or LibreNMS (integrated monitoring), and the OpenTelemetry Collector (vendor-neutral routing and processing). Commercial network management systems and OT-specific platforms cover the same ground with different licensing, support and certification trade-offs.

**Example** (Prometheus scraping SNMP devices through `snmp_exporter`):

```yaml
# prometheus.yml (fragment)
scrape_configs:
  - job_name: snmp_ot_switches
    scrape_interval: 30s
    scrape_timeout: 20s
    metrics_path: /snmp
    params:
      module: [if_mib]
      auth: [ot_v3]
    static_configs:
      - targets: ["10.10.1.11", "10.10.1.12"]
        labels:
          zone: cell1
          role: access
    relabel_configs:
      - source_labels: [__address__]
        target_label: __param_target
      - source_labels: [__param_target]
        target_label: instance
      - target_label: __address__
        replacement: snmp-exporter.mgmt.plant.example:9116
```

```yaml
# snmp.yml (fragment, secrets come from your secret store, version-dependent syntax)
auths:
  ot_v3:
    version: 3
    username: monitor
    security_level: authPriv
    auth_protocol: SHA256
    password: "<AUTH_SECRET>"
    priv_protocol: AES
    priv_password: "<PRIV_SECRET>"
```

**Example** (alert rules for link state and utilization):

```yaml
groups:
  - name: ot-network
    rules:
      - alert: UplinkDown
        expr: ifOperStatus{role="access", ifName=~"Gi1/0/(47|48)"} != 1
        for: 1m
        labels:
          severity: critical
        annotations:
          summary: "Uplink {{ $labels.ifName }} down on {{ $labels.instance }}"
          runbook: "https://runbooks.plant.example/uplink-down"

      - alert: HighUtilization
        expr: |
          (rate(ifHCInOctets[5m]) * 8) / (ifHighSpeed * 1e6) > 0.8
        for: 10m
        labels:
          severity: warning
        annotations:
          summary: "Sustained over 80% inbound utilization"

      - alert: InterfaceErrors
        expr: rate(ifInErrors[10m]) > 0.1
        for: 10m
        labels:
          severity: warning
```

`ifHighSpeed` is zero on some virtual or unconnected interfaces, which makes the utilization expression divide by zero, so filter those out. Metric and label names depend on the `snmp_exporter` module configuration.

**Example** (OpenTelemetry Collector at a site, receiving syslog and OTLP and forwarding upstream; key names are version-dependent):

```yaml
receivers:
  otlp:
    protocols:
      grpc:
        endpoint: 0.0.0.0:4317
  syslog:
    protocol: rfc5424
    tcp:
      listen_address: "0.0.0.0:6514"
      tls:
        cert_file: /etc/otelcol/tls/server.pem
        key_file: /etc/otelcol/tls/server.key

processors:
  memory_limiter:
    check_interval: 1s
    limit_mib: 512
  resource:
    attributes:
      - key: site
        value: plant-a
        action: upsert
  batch: {}

exporters:
  otlphttp:
    endpoint: https://obs-core.dmz.plant.example:4318

service:
  pipelines:
    metrics:
      receivers: [otlp]
      processors: [memory_limiter, resource, batch]
      exporters: [otlphttp]
    logs:
      receivers: [syslog, otlp]
      processors: [memory_limiter, resource, batch]
      exporters: [otlphttp]
```

#### Time Synchronization

Correlation across devices depends on consistent clocks. Without it, a switch log, a controller alarm and a flow record cannot be ordered reliably.

- NTP typically provides millisecond-level accuracy and suits log correlation. Authenticated NTP (e.g., NTS) reduces spoofing risk.
- PTP (IEEE 1588-2019, or the 802.1AS gPTP profile used with TSN) provides sub-microsecond accuracy where hardware timestamping exists.
- Monitor the clocks themselves: PTP offset from grandmaster, path delay, grandmaster changes and NTP offset or stratum. A clock fault is both a monitoring problem and a possible root cause of application faults.
- Record and store timestamps in UTC, and keep the source of each timestamp (device clock versus collector receive time) explicit.

### Alerting and Event Management

Good alerting serves a responder who has a limited attention budget.

| Principle | Practice |
| --- | --- |
| Alert on symptoms and impact | Prefer "cell 3 I/O connection lost" or "ring broken" over every underlying counter spike. Keep cause-level signals as diagnostic data. |
| Every alert has an owner and an action | Include severity, affected zone or process, runbook link and escalation path. If no one acts on it, remove or downgrade it. |
| Debounce and add hysteresis | Use `for:` durations and separate trigger and clear thresholds to reduce flapping. |
| Suppress by dependency | If an uplink is down, suppress alerts from devices behind it and raise one parent event. |
| Use maintenance windows | Planned work should silence expected alerts and be recorded. |
| Severity maps to operational consequence | Distinguish "process at risk or safety relevant" from "degraded redundancy" from "informational". |
| Review regularly | Track alert volume, false-positive rate and time to acknowledge. The alarm-management literature for process control (ISA-18.2, EEMUA 191) offers a rationalization method and rate benchmarks that transfer well to network alerting. |

Redundancy needs particular attention. A ring or dual-path network masks a single failure from users. Alert on "redundancy lost" so repair happens before the second fault causes an outage.

```mermaid
flowchart TD
    A["Detect: threshold, anomaly, or user report"] --> B["Triage: severity and process impact"]
    B --> C{"Safety or production at risk?"}
    C -- "Yes" --> D["Escalate to OT operations and incident lead"]
    C -- "No" --> E["Scope using topology and dependency map"]
    D --> E
    E --> F["Correlate metrics, logs, flows, packets"]
    F --> G{"Root cause identified?"}
    G -- "No" --> H["Capture packets at TAP or extend telemetry"]
    H --> F
    G -- "Yes" --> I["Remediate through approved change process"]
    I --> J["Verify against baseline and service indicators"]
    J --> K["Post-incident review: update alerts, runbooks, baselines"]
```

### Configuration, Inventory and Change Management

#### Source of Truth

| Element | Purpose | Examples |
| --- | --- | --- |
| Asset inventory / CMDB | What exists, where, owner, role, criticality | CMDB, passive discovery, SNMP/LLDP discovery |
| IPAM | Address plans and allocations | IPAM tools or databases that support dual-stack |
| Configuration repository | Versioned device configs and intended-state templates | Git, with backup tools that pull on change |
| Firmware and vulnerability tracking | Versions, advisories, patch status | Vendor advisories, CVE feeds, CISA Known Exploited Vulnerabilities catalog, SBOM data |
| Topology model | Links, rings, redundancy | LLDP data, controller models, diagrams generated from data |

#### Configuration Drift and Automation

A golden configuration (or a template plus variables) defines intended state. Scheduled or event-driven collection compares running configuration against intent and alerts on unexpected differences, which supports both reliability and security (unauthorized changes).

**Example** (Ansible playbook that captures running configs into a Git working copy for diffing, illustrative and platform-specific):

```yaml
- name: Back up switch configurations for drift review
  hosts: ot_switches
  gather_facts: false
  connection: ansible.netcommon.network_cli
  vars:
    ansible_network_os: cisco.ios.ios
  tasks:
    - name: Retrieve running configuration
      cisco.ios.ios_command:
        commands: show running-config
      register: cfg

    - name: Save to repository working copy
      ansible.builtin.copy:
        content: "{{ cfg.stdout[0] }}"
        dest: "configs/{{ inventory_hostname }}.cfg"
      delegate_to: localhost
```

After the run, a `git diff` and commit record exactly what changed and when. Frequently changing lines (counters, timestamps, certificates) should be filtered to avoid noisy diffs.

Practices that fit OT environments:

- Treat configuration changes as controlled changes with a ticket, a reviewer, a maintenance window and a rollback plan. IEC 62443-2-3 addresses patch management for industrial automation and control systems, and IEC 62443-2-1 addresses the security management program around it.
- Prefer transactional methods (NETCONF candidate datastore with commit and rollback, or vendor "commit-confirmed" features) so a bad change self-reverts if connectivity is lost.
- Validate before deployment. Network emulation (e.g., containerized or virtual lab platforms) and configuration analysis tools such as Batfish (which reasons about configurations to catch reachability and ACL errors) reduce the chance of an outage during change.
- Back up configurations and device-specific artifacts (certificates, licenses, controller project files) off-box, and test restoration, not just collection.
- Keep a spare-parts and replacement procedure that preserves configuration, addressing and any device identity, since many industrial devices are replaced by field technicians with limited network tooling.

### Securing the Management Plane

| Control | Detail |
| --- | --- |
| Segmentation | Management interfaces live in a dedicated VLAN/VRF or OOB network, reachable only from controlled stations and jump hosts. |
| Strong authentication | Central AAA (TACACS+ per RFC 8907, or RADIUS) with role-based access, MFA for privileged access, and local break-glass accounts that are stored securely and audited. |
| Encrypted protocols | SSH instead of Telnet, HTTPS instead of HTTP, SNMPv3 `authPriv`, TLS for syslog and streaming telemetry. Disable unused services. |
| SNMPv1/v2c compensating controls | Read-only communities that are unique per zone, source-restricted by ACL, never default, never writable in production, and carried only on the management network. |
| Control-plane protection | Rate-limit management and routing-protocol traffic to the device CPU (CoPP or equivalent) so scans or storms cannot starve the device. |
| Integrity of logs | Forward logs off-device in near real time, protect collectors and use append-only or write-once storage where required. |
| Least privilege for collectors | Monitoring accounts are read-only and scoped to the views they need. |
| Audit | Log every administrative login, command or configuration change, and review for unexpected changes. |
| Time authentication | Use authenticated NTP or secure PTP deployment practices, since an attacker who skews clocks can break certificate validation and obscure forensic timelines. |

Relevant guidance includes the IEC 62443-3-3 system requirements on audit log accessibility and continuous monitoring (SR 6.1 and SR 6.2), NIST SP 800-82 (Guide to Operational Technology Security), NIST SP 800-92 (Guide to Computer Security Log Management) and NIST SP 800-137 (Information Security Continuous Monitoring). Monitoring itself creates conduits: document each telemetry path between zones in the zone-and-conduit model, with a defined protocol, direction and owner.

Data governance also matters. Network telemetry can reveal production schedules, asset inventory and topology, which are sensitive. Forward only what the receiving system needs, and review data egress to cloud platforms for confidentiality, residency and contractual constraints.

### Troubleshooting Playbook

| Symptom | First data to consult | Typical causes |
| --- | --- | --- |
| A device repeatedly loses its controller connection | Link up/down syslog, interface error counters, optical diagnostics, ring or redundancy events | Bad cable or connector, EMI, failing SFP, duplex mismatch, ring reconfiguration |
| Cyclic traffic shows jitter or watchdog trips | Queue drops and depth, utilization at fine granularity, QoS markings, time-aware shaper or gate counters, PTP offset | Microbursts, misclassified traffic, unbounded best-effort load on shared links, schedule misconfiguration, clock instability |
| HMI or historian is slow | Utilization, TCP retransmissions in captures, DNS latency, broadcast/multicast rates | Congested uplink, name resolution failure, broadcast storm, overloaded server |
| Network-wide instability | Spanning-tree or ring topology-change counts, MAC flap logs, storm-control counters | Loop from an unmanaged switch or miswired cable, STP misconfiguration, faulty NIC |
| Unknown device appears | Passive asset discovery, port-security and DHCP logs, ARP/NDP tables | Unauthorized equipment, a replaced device with a new MAC, a laptop connected for service |
| Logs from different devices do not line up | Clock offsets (NTP/PTP), timestamp source | Unsynchronized clocks, time zone mismatch, collector-time versus device-time confusion |
| Intermittent multicast loss | Multicast group membership tables, snooping querier status, drop counters | Missing querier, snooping misconfiguration, group table limits |

Method: start from the symptom, identify the affected process and the network path (topology and dependency map), check physical and Layer 2 evidence first, then higher layers, and capture packets at a TAP when counters and logs do not explain the behavior. Record what was found so alerts and baselines improve.

### Observability Practices for Services

Treating the network as a service makes observability measurable. Define service level indicators (SLIs) tied to what the plant needs, and service level objectives (SLOs) as targets for them.

| Example SLI | Possible SLO form |
| --- | --- |
| Fraction of monitored cyclic connections within jitter bound | At least a stated percentage over a rolling window |
| Fraction of time critical links have redundancy available | A target availability for the redundant pair |
| Time to detect a link or ring failure | Under a stated number of seconds |
| Configuration compliance (devices matching baseline) | Percentage of devices compliant |
| Telemetry completeness (devices reporting within interval) | Percentage reporting, with a floor |

Setting targets requires input from process owners about what degradation the process tolerates, and values vary by application.

### Common Pitfalls

1. Polling too frequently or with expensive MIB walks, which loads device CPUs and distorts the thing being measured.
2. Using 32-bit counters on fast links, or ignoring counter wrap and device reset.
3. Relying on averages and missing microbursts and short-lived faults.
4. Running active scans or discovery tools on live control networks without vendor guidance and a maintenance window.
5. Leaving SNMPv1/v2c communities at defaults or writable, or exposing them beyond the management network.
6. Sending UDP syslog over congested links and assuming it is complete.
7. Collecting data without synchronized clocks, an inventory or ownership, so it cannot be correlated or acted on.
8. Alerting on causes instead of impact, producing alert fatigue that hides real incidents.
9. Not monitoring the monitoring system itself (collector health, ingestion lag, disk usage, certificate expiry).
10. Mirroring more traffic to a SPAN port than it can carry, which drops frames and creates false conclusions.
11. Ignoring IPv6 and multicast in monitoring, flow collection and ACLs on dual-stack networks.
12. Allowing configuration drift because changes made during emergencies are never reconciled with the repository.
13. Treating cloud analytics as a replacement for local visibility, so an outage of the WAN link also removes the operators' view.

### Maturity Roadmap

| Stage | Capabilities | Typical outcome |
| --- | --- | --- |
| 0. Reactive | Ping or up/down checks, manual troubleshooting | Failures discovered by operators |
| 1. Basic monitoring | SNMP polling, interface and device-health dashboards, basic alerts | Faster fault detection |
| 2. Centralized evidence | Central syslog with TLS, config backup with versioning, time synchronization, inventory | Reliable audit trail and recovery |
| 3. Contextual visibility | Flow telemetry, passive OT monitoring, topology maps, CMDB and IPAM integration | Know what is on the network and how it communicates |
| 4. Proactive operations | Streaming telemetry, baselines, SLOs, drift detection, automation with approval workflows | Fewer incidents, lower MTTD and MTTR |
| 5. Predictive and closed-loop | Trend-based failure prediction (optics, error rates), automated remediation limited to safe actions, network digital twin validation | Planned intervention before failure |

Progress incrementally, starting with the highest-value, lowest-risk steps (time synchronization, central logs, backups, read-only monitoring), and extend into cells only after validating the effect on devices.

### Standards and References

- ITU-T M.3400 (TMN management functions, FCAPS)
- IEC 62443 series (including 62443-2-1, 2-3 and 3-3) and the zone and conduit model
- NIST SP 800-82 (OT security), SP 800-92 (log management), SP 800-137 (continuous monitoring)
- IETF: RFC 3411–3418 (SNMPv3 architecture, USM, VACM), RFC 2863 (IF-MIB), RFC 5424/5425/5426 (syslog), RFC 6241 (NETCONF), RFC 7950 (YANG), RFC 8040 (RESTCONF), RFC 8639/8641 (subscribed notifications and YANG-Push), RFC 7011 (IPFIX), RFC 3550 (RTP jitter), RFC 5357 (TWAMP), RFC 8907 (TACACS+)
- IEEE 802.1AB (LLDP), IEEE 1588-2019 and 802.1AS (time synchronization)
- OpenConfig gNMI specification, OpenTelemetry specification and OTLP
- ISA-18.2 and EEMUA 191 (alarm management)
- IEC 62439 (redundancy protocols), with MRP, PRP and HSR status as monitoring signals

**Conclusion**

Network management and observability in industrial settings is the discipline of making a plant's network measurable, explainable and controllable without disturbing the process it serves. The practical foundation is consistent: a protected management plane, synchronized time, an accurate inventory, read-only and passive data collection, structured logs, flow and packet evidence where needed, and versioned configuration. On top of that, alerts tied to process impact, baselines that exploit the regularity of cyclic traffic, and service-level indicators agreed with operations turn data into faster detection and repair. Capability should grow in stages, validated in a lab and rolled out cell by cell, with explicit attention to the security of the monitoring paths themselves. Device support for protocols such as SNMPv3, streaming telemetry and TSN diagnostics varies by vendor and firmware, so verify it against documentation and testing before depending on it.

**Related Topics**

- Passive OT intrusion detection and asset discovery (Zeek, Suricata, commercial OT sensors)
- SIEM integration and security monitoring for ICS (log normalization, detection engineering)
- IEC 62443 zones, conduits and continuous monitoring requirements
- Time synchronization architecture (NTP, PTP, gPTP) and clock monitoring
- TSN diagnostics and YANG-based configuration and telemetry
- Streaming telemetry with gNMI and YANG-Push
- OpenTelemetry pipelines and observability backends at the industrial edge
- Network automation and infrastructure as code (Ansible, NETCONF, Git workflows)
- Network digital twins, emulation and configuration analysis for change validation
- Industrial DMZ design and unidirectional gateways for telemetry export
- Alarm management (ISA-18.2) applied to network and security alerts
- Predictive maintenance for network infrastructure (optics, power, environmental telemetry)