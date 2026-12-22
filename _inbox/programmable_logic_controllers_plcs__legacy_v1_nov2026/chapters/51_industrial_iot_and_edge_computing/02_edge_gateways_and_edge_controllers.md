## Edge Gateways and Edge Controllers


Edge gateways and edge controllers are the on-site compute devices that sit between the deterministic control layer (PLCs, drives, safety controllers) and the IT, cloud, or enterprise layers. An **edge gateway** primarily connects, translates, secures, buffers, and forwards data. An **edge controller** combines real-time control (and often a PLC runtime) with general-purpose compute, so control logic and data-processing workloads run on one platform with defined isolation. Both let a plant publish trustworthy, time-stamped, contextualized data northbound, run local analytics, and keep operating when the WAN or cloud is unavailable, without moving closed-loop control or safety out of the controller.

**Key Points**

- A **gateway** is chiefly a data-path device (protocol translation, normalization, buffering, secure publication). An **edge controller** adds deterministic control execution. A **PC-based edge computer** adds general compute. The categories overlap, and product names vary by vendor, so classify a device by what it does, not by its label.
- **Control and safety remain deterministic and local.** Any workload co-hosted with a real-time runtime must be isolated (dedicated cores, memory limits, separate OS partitions or hypervisor), and a fault in the data workload must never disturb the control task.
- The gateway's core duties are **southbound acquisition** (OPC UA, Modbus, EtherNet/IP, PROFINET, vendor drivers), **normalization** (units, scaling, quality, timestamps, asset model), **northbound publication** (MQTT, OPC UA, AMQP, HTTPS), and **store-and-forward** buffering.
- **Source timestamps, quality flags, and sequence numbers** must be attached at the earliest trustworthy point. Without them, delayed or replayed data cannot be interpreted.
- **Security is a design input**: dual (or multiple) network interfaces for zone separation, outbound-only connections, per-device identity and certificates, signed software, secure boot, and least-privilege access (consistent with IEC 62443 zones and conduits).
- **Container-based deployment** provides isolation, versioned rollback, and repeatable provisioning, but adds an image supply chain, orchestration, and resource management that must be operated deliberately.
- **Size for the real workload**: tag count, publish rate, buffering duration, analytics load, storage endurance, and thermal and environmental limits. Specifications vary by product, so verify against datasheets.
- **Fleet operations** (provisioning, configuration as code, staged updates, health monitoring, remote access) usually cost more over the lifecycle than the hardware itself.

---

### Core Concepts

#### Terminology

| Term | Definition |
| --- | --- |
| **Edge gateway** | Device that acquires data from field and control systems, translates protocols, applies light processing, buffers, and publishes northbound. |
| **Edge controller** | Industrial controller that hosts a real-time control runtime (for example, IEC 61131-3) and also runs non-real-time compute workloads, often in containers or a secondary OS. |
| **Edge computer / industrial PC (IPC)** | General-purpose compute in an industrial form factor, used for edge workloads, HMI, vision, and analytics. |
| **Southbound / northbound** | Data direction toward the field (south) or toward higher-level systems (north). |
| **Protocol translation** | Conversion between communication protocols and data models. |
| **Normalization** | Converting raw values into a consistent model with units, scaling, quality, and naming. |
| **Contextualization** | Adding asset, order, shift, and product metadata to raw values. |
| **Store-and-forward** | Durable local buffering during outages, followed by controlled delivery. |
| **Data diode / unidirectional gateway** | Hardware-enforced one-way transfer, used where inbound traffic must be physically impossible. |
| **Hypervisor / partitioning** | Software layer that runs separate operating environments on one host, with isolation of CPU, memory, and devices. |
| **Soft real-time / hard real-time** | Soft: deadlines are usually met and occasional misses degrade quality. Hard: a missed deadline is a failure. |
| **Trusted Platform Module (TPM)** | Hardware component for key storage and measured boot support. |
| **Zone / conduit** | IEC 62443 concepts for grouping assets by security requirement and controlling communication between groups. |

#### Device Categories Compared

| Aspect | Protocol / Edge Gateway | Edge Controller | PC-Based Edge Computer |
| --- | --- | --- | --- |
| **Primary purpose** | Connect, translate, buffer, publish | Control plus edge workloads | General edge workloads, HMI, vision, analytics |
| **Real-time control** | No (or only soft) | Yes (PLC runtime, motion) | Only with a real-time extension or hypervisor |
| **Typical I/O** | Network ports, some serial, optional local I/O | Local and fieldbus I/O, network | Network, USB, display, expansion cards |
| **Compute headroom** | Modest to moderate | Moderate (shared with control) | High (CPU, optional GPU/accelerator) |
| **Typical OS** | Hardened Linux or vendor firmware | Real-time OS plus Linux or Windows partition | Linux or Windows, optional real-time patches |
| **Software model** | Configuration-driven connectors, apps or containers | PLC program plus containers or apps | Containers, services, applications |
| **Certification context** | Industrial environmental ratings | Control-grade ratings, sometimes safety variants | Industrial environmental ratings |
| **Failure impact** | Loss of data path (control unaffected) | Potentially affects control if isolation fails | Loss of the hosted workloads |
| **Main risk** | Mapping drift, single point of data loss | Resource contention with control | Overloading, patching, storage wear |

The boundary is not sharp: a gateway can run containers, a controller can act as a gateway, and an IPC can run a soft PLC. Choose by required determinism, isolation, and lifecycle.

---

### Architecture and Placement

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 480" width="940" height="480" role="img" font-family="sans-serif">

<title>Edge Gateway and Edge Controller Placement (svg_diagram)</title>

<rect width="940" height="480" fill="`#ffffff`" />

<text x="470" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="`#111827`">Edge Gateway and Edge Controller Placement (svg_diagram)</text>

<rect x="20" y="50" width="200" height="380" rx="6" fill="`#fef9c3`" stroke="`#a16207`" />

<text x="120" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="`#713f12`">Field / Control Zone</text>

<rect x="36" y="92" width="168" height="48" rx="4" fill="`#ffffff`" stroke="`#a16207`" />

<text x="120" y="121" text-anchor="middle" font-size="11" fill="`#713f12`">Sensors, drives, meters</text>

<rect x="36" y="156" width="168" height="48" rx="4" fill="`#ffffff`" stroke="`#a16207`" />

<text x="120" y="185" text-anchor="middle" font-size="11" fill="`#713f12`">PLC (line A)</text>

<rect x="36" y="220" width="168" height="48" rx="4" fill="`#ffffff`" stroke="`#a16207`" />

<text x="120" y="249" text-anchor="middle" font-size="11" fill="`#713f12`">PLC (line B, legacy)</text>

<rect x="36" y="284" width="168" height="48" rx="4" fill="`#ffffff`" stroke="`#a16207`" />

<text x="120" y="313" text-anchor="middle" font-size="11" fill="`#713f12`">Safety controller</text>

<text x="120" y="360" text-anchor="middle" font-size="10" fill="`#713f12`">Safety stays here,</text>

<text x="120" y="376" text-anchor="middle" font-size="10" fill="`#713f12`">not exposed to IIoT</text>

<rect x="270" y="50" width="330" height="380" rx="6" fill="`#d1fae5`" stroke="`#047857`" />

<text x="435" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="`#064e3b`">Edge Zone</text>

<rect x="290" y="92" width="290" height="80" rx="4" fill="`#ffffff`" stroke="`#047857`" />

<text x="435" y="114" text-anchor="middle" font-size="12" font-weight="bold" fill="`#064e3b`">Edge Gateway</text>

<text x="435" y="134" text-anchor="middle" font-size="11" fill="`#065f46`">Drivers, normalization, buffer,</text>

<text x="435" y="150" text-anchor="middle" font-size="11" fill="`#065f46`">MQTT / OPC UA publish</text>

<rect x="290" y="190" width="290" height="110" rx="4" fill="`#ffffff`" stroke="`#047857`" />

<text x="435" y="212" text-anchor="middle" font-size="12" font-weight="bold" fill="`#064e3b`">Edge Controller</text>

<rect x="302" y="226" width="124" height="60" rx="3" fill="`#dcfce7`" stroke="`#166534`" />

<text x="364" y="250" text-anchor="middle" font-size="11" fill="`#14532d`">Real-time</text>

<text x="364" y="266" text-anchor="middle" font-size="11" fill="`#14532d`">PLC runtime</text>

<rect x="444" y="226" width="124" height="60" rx="3" fill="`#cffafe`" stroke="`#0e7490`" />

<text x="506" y="250" text-anchor="middle" font-size="11" fill="`#164e63`">Containers /</text>

<text x="506" y="266" text-anchor="middle" font-size="11" fill="`#164e63`">edge apps</text>

<rect x="290" y="318" width="290" height="96" rx="4" fill="`#ffffff`" stroke="`#047857`" />

<text x="435" y="340" text-anchor="middle" font-size="12" font-weight="bold" fill="`#064e3b`">Site Services</text>

<text x="435" y="362" text-anchor="middle" font-size="11" fill="`#065f46`">Local historian, rules, HMI/SCADA,</text>

<text x="435" y="378" text-anchor="middle" font-size="11" fill="`#065f46`">time server, certificate agent</text>

<rect x="650" y="50" width="120" height="380" rx="6" fill="`#fee2e2`" stroke="`#b91c1c`" />

<text x="710" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="`#7f1d1d`">DMZ</text>

<rect x="664" y="150" width="92" height="90" rx="4" fill="`#ffffff`" stroke="`#b91c1c`" />

<text x="710" y="190" text-anchor="middle" font-size="11" fill="`#7f1d1d`">Broker /</text>

<text x="710" y="206" text-anchor="middle" font-size="11" fill="`#7f1d1d`">proxy /</text>

<text x="710" y="222" text-anchor="middle" font-size="11" fill="`#7f1d1d`">firewall</text>

<rect x="820" y="50" width="100" height="380" rx="6" fill="`#dbeafe`" stroke="`#1e40af`" />

<text x="870" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="`#1e3a8a`">Enterprise</text>

<text x="870" y="92" text-anchor="middle" font-size="13" font-weight="bold" fill="`#1e3a8a`">and Cloud</text>

<rect x="832" y="150" width="76" height="90" rx="4" fill="`#ffffff`" stroke="`#1e40af`" />

<text x="870" y="190" text-anchor="middle" font-size="11" fill="`#1e3a8a`">MES, ERP,</text>

<text x="870" y="206" text-anchor="middle" font-size="11" fill="`#1e3a8a`">platform,</text>

<text x="870" y="222" text-anchor="middle" font-size="11" fill="`#1e3a8a`">analytics</text>

<line x1="204" y1="180" x2="288" y2="130" stroke="`#374151`" stroke-width="2" marker-end="url(#earr)" />

<line x1="204" y1="244" x2="288" y2="145" stroke="`#374151`" stroke-width="2" marker-end="url(#earr)" />

<line x1="204" y1="180" x2="288" y2="246" stroke="`#374151`" stroke-width="2" marker-end="url(#earr)" />

<line x1="580" y1="130" x2="662" y2="190" stroke="`#374151`" stroke-width="2" marker-end="url(#earr)" />

<line x1="756" y1="195" x2="830" y2="195" stroke="`#374151`" stroke-width="2" marker-end="url(#earr)" />

<text x="470" y="456" text-anchor="middle" font-size="11" fill="`#374151`">Connections are initiated from the inner zones outward. Inbound paths into the control zone are avoided or tightly allow-listed.</text>

</svg>

#### Placement Options

| Placement | Description | Suited To | Consideration |
| --- | --- | --- | --- |
| **Machine-level** | One device per machine or cell | OEM machines, high-rate or latency-sensitive data | Many devices to manage, cost per machine |
| **Line / area-level** | One device serving several controllers | Typical plants, brownfield lines | Concentrates the data path, so redundancy matters |
| **Site-level** | Servers or clusters aggregating lines | Historian, site analytics, UNS broker | Not suitable for time-critical or per-machine determinism |
| **Embedded in the controller** | Containers or services inside the PLC platform | Compact machines, tight integration | Resource contention and a larger change-control scope for control software |

---

### Edge Gateway Functions

#### Data Path

```mermaid
flowchart TD
    A["Southbound drivers: OPC UA, Modbus, EtherNet/IP, PROFINET, serial"] --> B["Acquire: poll or subscribe, block reads, source timestamp"]
    B --> C["Validate: quality, range, plausibility, stale detection"]
    C --> D["Normalize: units, scaling, word order, data types"]
    D --> E["Contextualize: asset model, topic path, order and shift tags"]
    E --> F["Reduce: deadband, change-on-exception, aggregate"]
    F --> G["Durable queue: sequence number, priority class"]
    G --> H{"Uplink healthy?"}
    H -- "Yes" --> I["Publish: MQTT, OPC UA PubSub, AMQP, HTTPS"]
    H -- "No" --> J["Hold in queue, apply retention and overflow policy"]
    I --> K{"Acknowledged?"}
    K -- "Yes" --> L["Remove from queue"]
    K -- "No" --> M["Retry with backoff"]
    M --> H
    J --> H
```

#### Southbound Acquisition

| Method | Behavior | Notes |
| --- | --- | --- |
| **Polling** | Gateway reads tags at a fixed interval | Simple. Load on the controller scales with tag count and rate. Use block reads for consistent snapshots. |
| **Subscription (report by exception)** | Server pushes changes at a sampling interval with a deadband | Efficient. Supported by OPC UA and some vendor protocols. |
| **Event or alarm subscription** | Receives discrete events with severity and timestamp | OPC UA Alarms and Conditions or vendor-specific mechanisms. |
| **Push from the PLC** | PLC publishes (MQTT client, OPC UA PubSub, or a message function block) | Fewer gateway mappings, but uses controller resources. |
| **Passive capture** | Gateway observes network traffic | Used for monitoring where no active reads are allowed. Fidelity and support vary. |

Practical cautions:

- **Respect the controller's budget.** Excessive polling can degrade communication performance or even affect scan behavior on some platforms. Agree an upper bound on request rate with the controls engineer.
- **Read related values as one block** so energy, power, state, and counters come from the same instant. Separate requests produce torn snapshots.
- **Handle word and byte order** for 32-bit and floating-point values (Modbus especially), and test with a known value.
- **Detect stale data.** A value that stops changing is not necessarily healthy. Use the PLC heartbeat, a sequence number, or the driver's status to distinguish "stable" from "dead."
- **Treat the device's status or quality flag as part of the data.** Do not publish a bad-quality value as a good reading.

#### Normalization and Contextualization

| Step | Purpose |
| --- | --- |
| **Scaling and units** | Convert raw counts to engineering units and publish the unit |
| **Type conversion** | Normalize signed/unsigned, endianness, and string encodings |
| **Quality mapping** | Map driver statuses to a small set (for example, GOOD, BAD, UNCERTAIN, STALE) |
| **Naming** | Map device tags to a governed asset hierarchy and topic path |
| **Enrichment** | Join reference data (order, product, shift) from MES or a local cache |
| **Schema versioning** | Version the payload so consumers can evolve independently |

Tag mapping is configuration that must be version-controlled. A silent change to a mapping can corrupt downstream KPIs without raising an error.

#### Northbound Publication

| Protocol | Role at the Gateway | Notes |
| --- | --- | --- |
| **MQTT (optionally Sparkplug B)** | Primary telemetry and event transport | QoS 1 gives at-least-once delivery between client and broker. Receivers must be idempotent. Sparkplug B adds birth and death messages for liveness. |
| **OPC UA server** | Expose a normalized address space to local clients | Useful for SCADA, MES, and local applications. |
| **OPC UA PubSub** | One-to-many distribution | Feature support varies by device and profile. |
| **AMQP / Kafka client** | Enterprise messaging | Common at site or platform tier. |
| **HTTPS / REST / gRPC** | Configuration, queries, batch uploads | Request/response, easier through proxies. |

Delivery guarantees on the client-to-broker hop are not end-to-end guarantees. End-to-end reliability needs sequence numbers, acknowledgment logic, and idempotent receivers.

#### Example Gateway Mapping Configuration

The following is an illustrative, vendor-neutral configuration. Real products use their own formats, so adapt the structure.

```yaml
gateway:
  id: "edge-gw-line02"
  timeSource: "ntp"
  schemaVersion: "1.2"

connections:
  - name: "plc_line02"
    protocol: "opcua"
    endpoint: "opc.tcp://10.20.1.10:4840"
    securityMode: "SignAndEncrypt"
    credentialRef: "vault://edge/plc_line02"
    subscription:
      publishingIntervalMs: 1000
      samplingIntervalMs: 500
      queueSize: 10

  - name: "meter_feeder3"
    protocol: "modbus-tcp"
    host: "10.20.2.31"
    unitId: 1
    pollIntervalMs: 2000
    byteOrder: "CDAB"          # verify with a known value
    blockRead: {start: 100, count: 20}

tags:
  - source: "plc_line02:ns=2;s=Filler01.State"
    topic: "acme/manila01/packaging/line02/filler01/state/machine_state"
    type: "state"              # retained, published on change
    retain: true
    qos: 1

  - source: "plc_line02:ns=2;s=Filler01.MotorTemp"
    topic: "acme/manila01/packaging/line02/filler01/metrics/motor_temp_c"
    type: "telemetry"
    unit: "degC"
    deadband: 0.5
    heartbeatSec: 60           # publish at least this often so consumers see liveness
    qos: 1

  - source: "meter_feeder3:reg=104,len=2,type=float32"
    topic: "acme/manila01/packaging/line02/power/active_kw"
    type: "telemetry"
    unit: "kW"
    deadband: 0.2
    heartbeatSec: 30
    qos: 1

buffer:
  path: "/var/lib/edge/queue"
  maxSizeGB: 8
  priorities: ["alarm", "event", "state", "telemetry"]
  overflowPolicy: "drop-oldest-lowest-priority"
  replayRateLimitKbps: 2000

northbound:
  protocol: "mqtt"
  broker: "mqtts://broker.dmz.example:8883"
  clientCertRef: "vault://edge/gw_line02_cert"
  cleanSession: false
  lastWill:
    topic: "acme/manila01/packaging/line02/gateway/status"
    payload: "OFFLINE"
    retain: true
```

#### Example Normalized Payload

```json
{
  "schemaVersion": "1.2",
  "assetId": "acme/manila01/packaging/line02/filler01",
  "gatewayId": "edge-gw-line02",
  "sourceTimestampUtc": "2026-11-17T05:49:30.412Z",
  "gatewayTimestampUtc": "2026-11-17T05:49:30.498Z",
  "sequence": 1048213,
  "values": {
    "motorTempC": {"v": 71.4, "q": "GOOD", "unit": "degC"},
    "machineState": {"v": "PRODUCING", "q": "GOOD"}
  }
}
```

Carrying both the **source timestamp** (when sampled) and the **gateway timestamp** (when processed) lets consumers estimate delay and detect clock problems. A per-source sequence number supports de-duplication and gap detection.

#### Example Edge Normalization Code

```python
# Illustrative Python for gateway-side normalization. Library APIs vary; adapt and test.
import struct, time

def decode_float32(regs, byte_order="CDAB"):
    # regs: two 16-bit register values as ints (hi, lo as read from the device)
    a, b = regs
    raw = {
        "ABCD": struct.pack(">HH", a, b),
        "CDAB": struct.pack(">HH", b, a),
        "BADC": struct.pack(">HH", ((a & 0xFF) \<\< 8) | (a \>\> 8), ((b & 0xFF) \<\< 8) | (b \>\> 8)),
        "DCBA": struct.pack("<HH", b, a)[::-1][::-1],
    }[byte_order]
    return struct.unpack(">f", raw)[0]

class Normalizer:
    def __init__(self, scale=1.0, offset=0.0, lo=None, hi=None, stale_after_s=10.0):
        self.scale, self.offset, self.lo, self.hi = scale, offset, lo, hi
        self.stale_after_s = stale_after_s
        self.last_update = None
        self.last_raw = None

    def process(self, raw, driver_ok=True, source_ts=None):
        now = time.time()
        ts = source_ts if source_ts is not None else now
        if not driver_ok:
            return {"v": None, "q": "BAD", "ts": ts}
        value = raw * self.scale + self.offset
        quality = "GOOD"
        if (self.lo is not None and value < self.lo) or (self.hi is not None and value > self.hi):
            quality = "UNCERTAIN"       # plausibility failure, flagged and not silently clipped
        self.last_update = now
        self.last_raw = raw
        return {"v": value, "q": quality, "ts": ts}

    def is_stale(self):
        return self.last_update is None or (time.time() - self.last_update) > self.stale_after_s
```

The word-order table must be validated against the actual device. Byte and word order conventions differ between vendors, and a known-value test at commissioning is the reliable way to confirm.

---

### Edge Controller Functions

An edge controller hosts a **real-time control runtime** and **non-real-time workloads** on shared hardware.

#### Common Architecture Models

| Model | Mechanism | Trade-offs |
| --- | --- | --- |
| **Dual-OS on partitioned cores** | A real-time OS and a general-purpose OS run on separate CPU cores | Strong isolation when configured correctly. Shared memory bandwidth and cache can still create interference. |
| **Hypervisor-based** | A hypervisor partitions CPU, memory, and I/O among guests | Flexible and isolates failures. Adds a layer to certify, update, and secure. |
| **Linux host with containerized workloads and a real-time runtime** | Real-time runtime on isolated cores with a real-time kernel configuration, containers on the remaining cores | Familiar tooling. Requires careful CPU affinity, kernel tuning, and resource limits. |
| **Separate modules in one chassis** | Control CPU and compute module share a backplane, with distinct processors | Hardware-level isolation, commonly higher cost. |

Because implementations differ, verify the vendor's isolation guarantees and the documented limits on jitter and cycle time.

#### Isolation Requirements

| Resource | Control Concern | Typical Measure |
| --- | --- | --- |
| **CPU** | Edge workloads stealing cycles from the control task | Dedicated cores, affinity, priorities, CPU quotas for containers |
| **Memory** | Memory exhaustion or leaks in an application | Hard memory limits, OOM policy that prefers killing the edge workload |
| **Memory bandwidth / cache** | Contention increasing control jitter | Measure jitter under worst-case load, and limit heavy analytics |
| **I/O and network** | Traffic bursts disturbing real-time networks | Separate interfaces and VLANs for real-time and IT traffic |
| **Storage** | Logging or buffering filling the disk shared with control | Separate partitions or volumes, quotas |
| **Fault domain** | A crashing container affecting the controller | Process isolation, watchdogs, restart policies that do not touch the control runtime |

**Isolation is a test result, not an assumption.** Measure control-task jitter and cycle-time overruns with the edge workloads running at their worst-case load.

#### Control-Task Jitter Budget

A useful relationship for evaluating whether a workload can be co-hosted:

$$T_{cycle} \geq T_{exec,max} + J_{max}$$

where $T_{cycle}$ is the control task period, $T_{exec,max}$ is its worst-case execution time, and $J_{max}$ is the maximum measured jitter or latency introduced by the platform under the edge workload. If the margin is not comfortably positive under worst-case load, reduce the workload, add isolation, or move it to separate hardware.

#### Controller-Hosted Workloads: Appropriate and Inappropriate

| Appropriate | Inappropriate (generally) |
| --- | --- |
| Protocol translation, publication, light filtering | Heavy ML training |
| Local rules, alarm enrichment, short-window aggregation | Unbounded data processing sharing the control CPU |
| Local historian with bounded retention | Internet-facing services without isolation and hardening |
| Light inference with bounded, tested resource use | General-purpose office or HMI workloads that compete for resources |
| Vision pre-processing on a dedicated accelerator | Anything that can stall the real-time runtime |

#### Control Interface Between Runtime and Edge Workloads

Edge workloads should not reach into the control program arbitrarily. A narrow, versioned, documented **interface structure** decouples them.

```iecst
// Vendor-neutral IEC 61131-3 Structured Text. Syntax and system-time functions vary by platform.
TYPE ST_EdgeInterface :
STRUCT
    uiSchemaVersion : UINT := 1;
    ulSequence      : ULINT;     // retentive, increments per published snapshot
    ulTimestampMs   : ULINT;     // UTC epoch ms sampled at the source
    uiHeartbeat     : UINT;      // increments each publish for liveness detection
    uiMachineState  : UINT;
    udiGoodCount    : UDINT;
    udiRejectCount  : UDINT;
    rSpeed          : REAL;
    bSpeedValid     : BOOL;
END_STRUCT
END_TYPE

TYPE ST_EdgeCommand :
STRUCT
    uiSchemaVersion : UINT := 1;
    udiRequestId    : UDINT;     // monotonically increasing, for de-duplication and audit
    uiParameterId   : UINT;      // from an allow-list
    rRequestedValue : REAL;
    bExecute        : BOOL;      // edge sets, PLC clears when processed
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_EdgeCommandGate
VAR_INPUT
    stCmd        : ST_EdgeCommand;
    bEdgeAlive   : BOOL;         // heartbeat check passed
    bAuthEnabled : BOOL;         // local enable (key switch or HMI authorization)
END_VAR
VAR_OUTPUT
    bAccepted    : BOOL;
    bRejected    : BOOL;
    uiRejectCode : UINT;         // 1 = not allowed, 2 = out of range, 3 = not enabled, 4 = duplicate
END_VAR
VAR
    udiLastId    : UDINT;
    rMin, rMax   : REAL;
END_VAR

bAccepted := FALSE; bRejected := FALSE; uiRejectCode := 0;

IF stCmd.bExecute THEN
    IF NOT bAuthEnabled OR NOT bEdgeAlive THEN
        bRejected := TRUE; uiRejectCode := 3;
    ELSIF stCmd.udiRequestId <= udiLastId THEN
        bRejected := TRUE; uiRejectCode := 4;        // replayed or out-of-order request
    ELSE
        // Look up the allowed range for this parameter from a PLC-side table (omitted here)
        // The PLC validates the range regardless of what the edge sends.
        IF (stCmd.rRequestedValue < rMin) OR (stCmd.rRequestedValue > rMax) THEN
            bRejected := TRUE; uiRejectCode := 2;
        ELSE
            bAccepted := TRUE;
            udiLastId := stCmd.udiRequestId;
        END_IF
    END_IF
END_IF
```

Principles shown: the PLC remains the **final authority**, commands come from an **allow-list with range checks**, requests are **de-duplicated and audited**, and a local authorization or heartbeat check must hold. **Safety functions are never writable** through this interface.

---

### Hardware Selection and Sizing

#### Selection Criteria

| Criterion | Questions to Answer |
| --- | --- |
| **Environmental** | Temperature range, humidity, vibration and shock, dust and ingress rating, conformal coating, altitude. Fanless designs reduce moving parts but constrain thermal capacity. |
| **Electrical** | Supply voltage and tolerance, power consumption, redundancy of the supply, surge and EMC immunity, relevant industrial standards (for example, the IEC 61131-2 and IEC 61000 series) |
| **Compute** | CPU architecture and cores, clock speed, memory size, optional accelerator (GPU, NPU, VPU), real-time capability |
| **Storage** | Capacity, endurance (write cycles), power-loss protection, industrial-grade flash, separate volumes for OS, buffer, and logs |
| **Network** | Number of interfaces, separation of zones (physically distinct ports, not only VLANs, where required), TSN support if needed, wireless options, serial ports |
| **I/O and expansion** | Local I/O, fieldbus masters, serial, USB, expansion slots |
| **Security hardware** | TPM, secure boot, hardware root of trust, tamper detection |
| **Software ecosystem** | Container runtime, supported protocols and drivers, OPC UA server/client, management agent, update mechanism |
| **Lifecycle** | Vendor support duration, spare availability, long-term supply commitments (industrial products often have multi-year availability, so verify per product) |
| **Management** | Remote provisioning, monitoring, update tooling, fleet scale support |

#### Sizing Calculations

Message rate and bandwidth:

$$R_{msg} = N_{tags} \times f_{pub}, \qquad R_{data} = R_{msg} \times B_{msg}$$

with $N_{tags}$ the number of published tags, $f_{pub}$ the average publish rate per tag after deadbanding, and $B_{msg}$ the average encoded message size including topic and framing.

Outage buffer:

$$S_{buffer} = R_{data} \times T_{outage} \times (1 + m)$$

with $T_{outage}$ the longest outage to survive and $m$ a margin for overhead, bursts, and index or metadata.

Storage endurance (flash wear) estimate:

$$T_{life} = \frac{C_{flash} \times E_{cycles}}{W_{daily} \times WAF}$$

where $C_{flash}$ is the capacity, $E_{cycles}$ the rated program/erase cycles, $W_{daily}$ the data written per day, and $WAF$ the write amplification factor. Each term should come from the datasheet or measurement, because real wear depends on the workload and the storage controller.

#### Worked Example

**Scenario:** A line-level gateway serves two PLCs and one power meter. It publishes 450 tags at an average of 0.4 messages per second per tag after deadbanding, with an average message size of 140 bytes. It must survive an 8-hour WAN outage with a 25% margin. The local queue uses a 64 GB industrial SSD rated at 3,000 program/erase cycles, with an assumed write amplification factor of 3.

1. Message rate: $R_{msg} = 450 \times 0.4 = 180$ messages/s.
2. Data rate: $R_{data} = 180 \times 140 = 25{,}200$ B/s, about 25.2 kB/s or roughly 0.20 Mbit/s.
3. Daily volume: $25{,}200 \times 86{,}400 \approx 2.18$ GB/day.
4. Outage buffer: $S_{buffer} = 25{,}200 \times (8 \times 3600) \times 1.25 = 25{,}200 \times 28{,}800 \times 1.25 \approx 907$ MB, about 0.9 GB.
5. Flash life, if every message were written to the queue during normal operation (a conservative case): $T_{life} = \dfrac{64 \times 10^{9} \times 3000}{2.18 \times 10^{9} \times 3} \approx 29{,}400$ days, or about 80 years. At this rate, endurance is not a concern. [Inference: a workload that is 100 times heavier (for example, high-rate raw vibration data) would reduce this to under a year, so recompute for each deployment.]
6. Replay: with a spare uplink share of 1 Mbit/s after live traffic, a 0.9 GB backlog (about 7.3 Gbit) drains in roughly $7{,}300 / 0.8 \approx 9{,}100$ s, using $1 - 0.20 = 0.8$ Mbit/s net, so about 2.5 hours.

**Output** (summary)

| Quantity | Value |
| --- | --- |
| Message rate | 180 msg/s |
| Data rate | about 25.2 kB/s (about 0.20 Mbit/s) |
| Daily volume | about 2.18 GB/day |
| 8 h buffer with 25% margin | about 0.9 GB |
| Estimated flash life (conservative) | about 80 years |
| Backlog drain at 1 Mbit/s uplink | about 2.5 hours |

The example shows that **replay time** and **raw-data workloads**, not buffer capacity, are usually the limiting factors.

---

### Container and Software Platform

#### Why Containers at the Edge

| Benefit | Detail |
| --- | --- |
| **Isolation** | Each service has its own dependencies and resource limits |
| **Repeatability** | The same image runs in test and production |
| **Versioned rollback** | Revert to the previous image on failure |
| **Separation of lifecycles** | Update an application without touching the OS or control runtime |

#### Operating Considerations

- **Resource limits:** set CPU, memory, and (where supported) I/O limits for every container, and make sure that the control runtime's resources are reserved.
- **Image supply chain:** build from controlled base images, scan for vulnerabilities, sign images, and pull only from trusted registries. Avoid `latest` tags in production.
- **Network policy:** use separate networks per workload, publish only required ports, and run containers as non-root with a read-only filesystem where possible.
- **Persistent data:** mount named volumes for queues, configuration, and local historian data, and keep them separate from the system partition.
- **Health checks and restart policy:** define liveness and readiness checks and restart behavior with backoff, so a crash loop does not consume resources.
- **Orchestration choice:** a single device can run a container engine with a compose-style definition. A fleet of devices usually needs a management layer (a lightweight Kubernetes distribution or a vendor's device-management service). Choose the simplest option that meets the scale and update needs.
- **Offline operation:** the device must start and run without reaching a registry or cloud, so images and configuration must be present locally.

#### Example Container Definition

```yaml
# Illustrative compose-style definition. Adapt to your container runtime and verify option support.
services:
  gateway:
    image: registry.example/edge/gateway:1.8.3        # pinned version, signed image
    restart: unless-stopped
    user: "10001:10001"
    read_only: true
    cap_drop: ["ALL"]
    security_opt: ["no-new-privileges:true"]
    cpus: "1.0"                                       # leave cores for the control runtime
    mem_limit: 1g
    pids_limit: 256
    networks: [ot_side, dmz_side]
    volumes:
      - gw_queue:/var/lib/edge/queue
      - gw_config:/etc/edge:ro
    healthcheck:
      test: ["CMD", "/usr/local/bin/gw-health"]
      interval: 15s
      timeout: 3s
      retries: 3

  local_historian:
    image: registry.example/edge/historian:2.4.0
    restart: unless-stopped
    cpus: "0.5"
    mem_limit: 512m
    networks: [ot_side]
    volumes:
      - hist_data:/var/lib/historian

networks:
  ot_side: {internal: true}     # no external routing
  dmz_side: {}

volumes:
  gw_queue: {}
  gw_config: {}
  hist_data: {}
```

---

### Security

#### Security Principles for Edge Devices

- **Zone separation:** the edge device often straddles zones (control side and IT or DMZ side). Use **separate physical interfaces** for each zone where the risk assessment requires it, and disable IP forwarding between them unless the design explicitly needs it.
- **Outbound-only:** initiate connections from the OT side outward to a broker or proxy, and avoid inbound ports into the control zone.
- **Hardening:** remove unused services and packages, disable default accounts, close unused ports, and apply a baseline (such as CIS-style benchmarks, where applicable).
- **Secure boot and signed updates:** verify firmware and software integrity at start-up and during updates, using a hardware root of trust (for example, TPM) where available.
- **Identity:** a unique certificate or hardware-backed key per device, with automated rotation and revocation, and expiry monitoring. Expired certificates are a frequent cause of silent outages.
- **Transport security:** TLS for MQTT, HTTPS, and AMQP. OPC UA security mode Sign or SignAndEncrypt with a managed trust list.
- **Secrets management:** store credentials in a protected store or vault, with no hard-coded credentials in images or configuration repositories.
- **Least privilege and role separation:** distinct roles for monitoring, engineering, and administration, with multifactor authentication for remote administration.
- **Logging and monitoring:** forward security-relevant logs to a central system, with time synchronization (NTP or PTP) so events can be correlated.
- **Patch management:** a test-then-deploy process with a rollback plan. Controllers often cannot be patched at short notice, so compensating controls (segmentation, allow-lists) are required.
- **Physical security:** protect ports, removable media, and consoles, and consider tamper evidence for exposed locations.
- **Standards:** IEC 62443 (zones, conduits, security levels, and secure product lifecycle requirements for components) and NIST SP 800-82 are common references. Many vendors publish product security certifications, and the certified scope should be checked rather than assumed.

#### Threat Considerations

| Threat | Typical Mitigation |
| --- | --- |
| Compromised IT-side service pivoting into OT | Segmentation, firewalling, outbound-only links, no routing between interfaces |
| Malicious or malformed write commands | Allow-lists, PLC-side validation, authentication, audit |
| Tampered software image | Signed images, secure boot, registry controls |
| Credential theft or reuse | Per-device identity, vault, rotation |
| Denial of service on the data path | Rate limiting, bounded queues, resource limits |
| Data exfiltration | Egress allow-lists, monitoring, encryption |
| Time manipulation | Authenticated time sources, offset monitoring |

---

### Reliability, Redundancy, and Delivery

| Concern | Guidance |
| --- | --- |
| **Single point of failure** | A gateway is the sole data path for its lines. Decide whether the loss of data (not control) during failure is acceptable, and add redundancy (hot standby, dual gateways, or clustered edge nodes) where it is not. |
| **Failover design** | Define active/standby roles, state synchronization (queue contents, subscription state), and the switchover trigger. Avoid duplicate publication or define idempotent handling when both are active. |
| **Delivery semantics** | At-least-once delivery from the edge, with idempotent receivers keyed on `(source_id, sequence)`. Do not assume exactly-once end to end. |
| **Time base** | Store UTC and use the source timestamp. Synchronize with NTP, and use PTP (IEEE 1588) where sub-millisecond alignment is needed. |
| **Watchdogs** | Hardware or software watchdogs reset a hung device, and the control runtime remains independent. |
| **Power loss** | Use storage with power-loss protection, a clean shutdown strategy (supercapacitor or UPS signal), and journaling file systems or write-ahead logging for the queue. |
| **Overload behavior** | Define what the device sheds first (low-priority telemetry before alarms and events) and expose queue depth and drop counters. |
| **Graceful degradation** | The plant keeps operating with local control and local HMI when the gateway, WAN, or cloud is unavailable. |

---

### Fleet Management and Lifecycle

| Area | Practice |
| --- | --- |
| **Provisioning** | Zero-touch or template-driven onboarding, with device identity issued at first boot (or at factory) and configuration pulled from a managed source |
| **Configuration as code** | Store gateway mappings, container definitions, and firewall rules in version control, with review and automated validation |
| **Staged updates** | Test environment, then a pilot line, then the fleet. Use signed artifacts and keep rollback available. Schedule updates to align with production windows |
| **Monitoring** | Device health (CPU, memory, temperature, disk wear), pipeline health (queue depth, lag, drop counters, heartbeat age), and certificate expiry |
| **Remote access** | Brokered, authenticated, time-limited sessions with recording, and no standing inbound access |
| **Backup and restore** | Back up configuration and identity material, and rehearse device replacement with a documented procedure |
| **Documentation and inventory** | Asset register with hardware, firmware, software versions, and network addresses, plus an owner for each device |
| **Decommissioning** | Wipe storage, revoke certificates, remove the device from inventory and from broker access lists |
| **Cost view** | Compare total cost of ownership (hardware, licenses, management, support, power, downtime risk) rather than purchase price only |

---

### Choosing Between Options

| Situation | Typical Choice | Reasoning |
| --- | --- | --- |
| Brownfield line with mixed legacy PLCs, no changes allowed to control code | Gateway reading via native protocols | Leaves certified control programs untouched |
| Greenfield machine with a modern PLC and a need for tight integration | PLC-native OPC UA or MQTT publication, possibly with a thin gateway | Fewer components, semantics defined once |
| Compact machine where space and cost are limited, with light analytics needs | Edge controller with isolated containers | One device, but requires jitter validation |
| Heavy analytics, vision, or ML inference near the machine | PC-based edge computer or accelerator-equipped edge node alongside the PLC | Compute headroom without risking control |
| Strict one-way requirement from OT to IT | Data diode or unidirectional gateway | Physical enforcement of direction |
| High availability requirement for the data path | Redundant gateways or a clustered edge | Removes the single data-path failure |
| Large fleet of identical machines | Template-driven provisioning and a fleet management layer | Manual configuration does not scale |

---

### Design Best Practices

- **Classify the device by function** (data path, control, or compute) and design the isolation and update strategy accordingly.
- **Keep control and safety independent** of the gateway, cloud, and containers. Prove it by test.
- **Expose a narrow, versioned interface** from the PLC to the edge, and keep write-back on a separate, validated, audited path.
- **Attach source timestamps, quality flags, sequence numbers, and units** at the earliest trustworthy point.
- **Publish by exception with a heartbeat**, and separate state, events, telemetry, and records by transport settings.
- **Use durable store-and-forward** with explicit overflow policy and rate-limited, priority-aware replay.
- **Reserve resources for control** on shared platforms and measure jitter under worst-case edge load.
- **Separate zones with distinct interfaces**, use outbound-only connections, and manage certificates actively.
- **Keep configuration under version control**, and treat tag mapping changes as controlled changes.
- **Monitor the data path itself** (queue depth, lag, drop counts, heartbeat age), since silent data loss is the most damaging failure.
- **Size from numbers**, including replay time and flash endurance, and verify the figures on the real device.
- **Plan the lifecycle**: updates, spares, certificate renewals, decommissioning, and vendor support horizon.
- **Start with a use case** and a measurable outcome before scaling the number of devices and tags.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating a controller-hosted container as free | Control jitter, missed cycles | Core isolation, resource limits, measured jitter budget |
| Excessive polling of the PLC | Communication overload, degraded controller performance | Subscriptions, block reads, agreed request-rate limits |
| Wrong word or byte order | Nonsense values | Known-value commissioning test |
| Publishing bad-quality values as good | Misleading analytics | Quality mapping, stale detection |
| Stable value mistaken for live data | Stale data trusted | Heartbeats, sequence numbers, birth/death messages |
| No durable buffer, or buffer on the system disk | Data loss or full disk during outage | Separate volume with quota, persistent queue |
| Unlimited replay after reconnect | Overloaded link or receiver | Rate limiting and priority classes |
| Bridging zones through the gateway with IP forwarding | Flat network, bypassed segmentation | Separate interfaces, disable forwarding, firewall rules |
| Inbound ports into the control zone | Larger attack surface | Outbound-only connections |
| Expired or unmanaged certificates | Sudden silent outages | Automated rotation and expiry alerts |
| Hard-coded credentials | Credential exposure | Vault, per-device identity |
| Unvalidated write-back | Unsafe or out-of-range parameters | PLC-side allow-list and range validation, audit |
| Unpinned or unsigned container images | Unreproducible and unsafe deployments | Pinned versions, signing, scanning |
| Consumer-grade storage | Early wear-out or corruption on power loss | Industrial flash, power-loss protection, endurance calculation |
| Single gateway with no failure plan | Data gap with no recovery | Redundancy or an accepted, documented loss policy |
| Manual per-device configuration | Drift and errors at scale | Configuration as code, templates |
| Vendor lock-in through a proprietary mapping format | Costly migration | Open models, exportable configuration |
| Undocumented changes to tag mappings | Corrupted KPIs without errors | Change control and review |

### Testing and Validation

1. **Data fidelity test:** inject known signals at the source and compare values, units, scaling, quality, and timestamps at the broker and platform.
2. **Word-order and scaling test:** verify multi-register values against a reference reading.
3. **Controller load test:** ramp the gateway's request rate and measure PLC communication load and scan-time impact against the agreed limit.
4. **Isolation and jitter test (edge controllers):** run edge workloads at worst-case CPU, memory, disk, and network load, and measure control-task jitter and cycle overruns against the budget $T_{cycle} \geq T_{exec,max} + J_{max}$.
5. **Fault-injection test:** crash, hang, and memory-exhaust the edge workloads and confirm that the control runtime is unaffected.
6. **Outage and recovery test:** disconnect the uplink and broker, generate data beyond a few buffer slots, restore, and confirm no loss, no duplicates, correct ordering by source time, and controlled replay.
7. **Power-loss test:** cut power during writes, and confirm queue integrity and a clean restart.
8. **Failover test:** for redundant pairs, fail the active node and confirm switchover time and the absence of duplicate or missing data.
9. **Security test:** verify zone separation (no routing between interfaces), scan exposed ports, test certificate expiry and revocation, attempt unauthorized connections and writes, and review logs.
10. **Write-back test:** send out-of-range, unauthorized, duplicate, and malformed commands, and confirm that the PLC rejects them and the events are audited.
11. **Update and rollback test:** deploy a new image, force a failure, and confirm automatic or manual rollback within the allowed window.
12. **Time-sync test:** introduce clock offsets, and confirm detection and the effect on timestamps and certificates.
13. **Thermal and environmental test:** run at maximum ambient temperature and load, and check throttling and stability against the datasheet.
14. **Reconciliation:** compare counters and totals across PLC, gateway, and platform. A sequence-based check:

$$N_{published} = N_{received} - N_{duplicates} + N_{lost}$$

Per-source sequence numbers let the receiver compute $N_{lost}$ and $N_{duplicates}$ and alert on both.

### Behavior Variability

Behavior varies by vendor and product, including real-time isolation mechanisms and measured jitter, supported protocols and driver feature sets, OPC UA and MQTT versions and options, Sparkplug and PubSub support, container runtime and orchestration features, secure boot and TPM support, storage controller behavior and endurance, thermal throttling, and device-management tooling. Standards and specifications evolve, and product certifications apply only to the certified configuration and scope. All numerical examples in this material are illustrative. Validate every design on the target hardware, firmware, network, and security policy before production use.

**Conclusion**

Edge gateways and edge controllers extend a PLC-based plant with secure, resilient, and well-modeled data paths without compromising deterministic control. A **gateway** is the right tool when the job is to connect, normalize, buffer, and publish, while an **edge controller** or **edge computer** fits when control and compute must be co-located or when heavier local processing is needed. The decisive engineering concerns are **isolation** (proving that edge workloads cannot disturb control), **data integrity** (source timestamps, quality, sequence numbers, durable buffering, idempotent delivery), **security** (zones, outbound-only links, identity, signed software, validated write-back), and **lifecycle operations** (configuration as code, staged updates, monitoring, and replacement procedures). Size from measured numbers, test failure modes deliberately, and tie every deployment to a concrete use case.

**Related Topics**

- IIoT architecture layers and Unified Namespace design
- OPC UA servers, subscriptions, and information modeling
- MQTT and Sparkplug B, QoS, retained messages, and broker clustering
- Industrial protocol drivers and gateway design (Modbus, PROFINET, EtherNet/IP)
- Real-time Linux, hypervisors, and workload isolation on controllers
- Container orchestration and fleet management at the edge
- Edge AI inference, accelerators, and model deployment
- Time-Sensitive Networking (TSN) and OPC UA PubSub
- IEC 62443 zones, conduits, and secure product requirements
- Certificate management and public key infrastructure for OT
- Store-and-forward design, queue sizing, and replay control
- Secure remote access and OT network monitoring
- Industrial storage endurance and power-loss protection
- Digital twins and Asset Administration Shell at the edge
- Observability and health monitoring of industrial data pipelines