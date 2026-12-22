## Open Source Stacks: Node-RED, ThingsBoard, EdgeX Foundry, and Eclipse Ditto


### Overview

Open-source IIoT stacks let teams assemble an industrial data pipeline without committing to a proprietary cloud platform. Four projects cover different layers and are often combined:

| Project | Layer / role | One-line description |
| --- | --- | --- |
| **Node-RED** | Integration and orchestration | Browser-based, flow-oriented programming tool that wires devices, APIs, brokers, and databases together. |
| **EdgeX Foundry** | Edge connectivity framework | Vendor-neutral set of microservices (Linux Foundation LF Edge project) that collects data from devices via protocol-specific device services and exports it northbound. |
| **ThingsBoard** | IoT application platform | Platform for device management, telemetry storage, rule processing, alarms, and dashboards. |
| **Eclipse Ditto** | Digital twin state layer | Framework that mirrors physical devices as digital twins (Things) with a uniform API, fine-grained access control, and search. |

**Key Points**

- The projects overlap only partly. EdgeX acquires data at the edge, Node-RED glues systems together, ThingsBoard provides application-level features, and Ditto provides a canonical, queryable device-state model.
- "Open source" status differs per project and per version (see the licensing snapshot below). Check the license of the exact release you deploy.
- None of these tools replaces a PLC or a hard real-time control loop. They operate in the supervisory, integration, and analytics tiers.
- Releases move quickly. Version numbers, defaults, and APIs in this material reflect the state around October 2026, and behavior may vary across versions.

### Positioning Map

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" font-family="sans-serif" font-size="12">
<title>Open Source IIoT Stack Positioning (svg_diagram)</title>
<text x="390" y="22" text-anchor="middle" font-size="15" font-weight="bold">Open Source IIoT Stack Positioning (svg_diagram)</text>
<rect x="20" y="40" width="740" height="46" rx="8" fill="#f3e8f7" stroke="#8a3fa8" />
<text x="390" y="68" text-anchor="middle" font-weight="bold">Applications: Dashboards · Alerts · ERP / MES / CMMS · Analytics</text>
<rect x="20" y="105" width="360" height="86" rx="8" fill="#fdf3e4" stroke="#d98a1c" />
<text x="200" y="128" text-anchor="middle" font-weight="bold">ThingsBoard</text>
<text x="200" y="148" text-anchor="middle">Device mgmt · Rule engine · Alarms</text>
<text x="200" y="166" text-anchor="middle">Telemetry storage · Dashboards</text>
<rect x="400" y="105" width="360" height="86" rx="8" fill="#e8f1fb" stroke="#2f6db5" />
<text x="580" y="128" text-anchor="middle" font-weight="bold">Eclipse Ditto</text>
<text x="580" y="148" text-anchor="middle">Digital twins (Things / Features)</text>
<text x="580" y="166" text-anchor="middle">Policies · Search · Ditto Protocol</text>
<rect x="20" y="215" width="740" height="60" rx="8" fill="#eef7ea" stroke="#4c9a2a" />
<text x="390" y="240" text-anchor="middle" font-weight="bold">Node-RED</text>
<text x="390" y="260" text-anchor="middle">Flow-based glue: transform · enrich · route · call APIs</text>
<rect x="20" y="299" width="740" height="40" rx="8" fill="#f5f5f5" stroke="#777" />
<text x="390" y="324" text-anchor="middle" font-weight="bold">MQTT Broker / Message Bus (Mosquitto, EMQX, TBMQ, EdgeX bus)</text>
<rect x="20" y="363" width="740" height="46" rx="8" fill="#fdeaea" stroke="#c0392b" />
<text x="390" y="383" text-anchor="middle" font-weight="bold">EdgeX Foundry</text>
<text x="390" y="401" text-anchor="middle">Device services · Core data / metadata / command · App services · Security</text>
<rect x="20" y="425" width="740" height="36" rx="8" fill="#e9e9e9" stroke="#555" />
<text x="390" y="448" text-anchor="middle">PLCs · Sensors · OPC UA / Modbus / BACnet / SNMP / MQTT devices</text>
<line x1="200" y1="86" x2="200" y2="105" stroke="#333" stroke-width="2" />
<line x1="580" y1="86" x2="580" y2="105" stroke="#333" stroke-width="2" />
<line x1="200" y1="191" x2="200" y2="215" stroke="#333" stroke-width="2" />
<line x1="580" y1="191" x2="580" y2="215" stroke="#333" stroke-width="2" />
<line x1="390" y1="275" x2="390" y2="299" stroke="#333" stroke-width="2" />
<line x1="390" y1="339" x2="390" y2="363" stroke="#333" stroke-width="2" />
<line x1="390" y1="409" x2="390" y2="425" stroke="#333" stroke-width="2" />
</svg>

### Version and Licensing Snapshot (October 2026)

Verify these against the project sites before deploying, because releases and licenses change.

- **Node-RED:** Version 5.0 was released in June 2026 and is described by the project as the biggest change to the editor experience in its history, with a built-in dark theme, improved accessibility, and node documentation changes. A Function node can now call a Link node and wait for the response through `node.linkcall`. The minimum supported Node.js version was raised to 22.9. The 5.0.x line continues with maintenance releases. [Version 5.0 released : Node-RED +2](https://nodered.org/blog/2026/06/09/version-5-0-released)
- **EdgeX Foundry:** Odesa (4.0, March 2025) is a long-term support release, and Palau (4.0.2, June 2026) is a standard release. Version 4.0 made PostgreSQL the default database, replaced Consul with Core-Keeper for configuration and registry, replaced Vault with the OpenBao secret store, made MQTT the default message bus instead of Redis PubSub, and added a Python SDK for custom application services. It may not be backwards compatible with the V3 series. [atlassian](https://lf-edgexfoundry.atlassian.net/wiki/display/FA/Releases)[edgexfoundry](https://www.edgexfoundry.org/software/releases/)
- **ThingsBoard:** The 4.3.x line (first released January 20, 2026) is the active LTS line, with end of life listed as July 20, 2027. **Licensing changed:** starting with version 4.4, the Community and Professional editions merge into one source-available product under the Business Source License 1.1. The code can be read, built, modified, forked, and redistributed, with production use free only within the limits of an Additional Use Grant, and versions before 4.4 remain under Apache 2.0. The vendor states plainly that while the BUSL restrictions apply, it is source-available rather than OSI-approved open source. The grant text ties free use to caps on device counts, such as 1,000 devices for non-commercial use. Third-party summaries report a lower free cap for commercial production use [Unverified: read the LICENSE file for the exact version you plan to run]. The separate Community Edition distribution is discontinued from 4.4 onward, and a Community Grant Program covers existing Community Edition users. [Release Table +5](https://thingsboard.io/docs/releases/releases-table/)
- **Eclipse Ditto:** Version 3.9.0 (May 2026) added namespace-scoped policy entries, configurable custom MongoDB search indexes, and Helm chart 4.0.0, which removed the bundled ingress-nginx controller. Ditto is an Eclipse Foundation project (EPL-2.0 [Unverified: confirm license on the project page]). [eclipse](https://eclipse.dev/ditto/release_notes_390.html)

**Selection implication:** For a project that must be OSI-approved open source end to end, ThingsBoard 4.4 and later no longer qualifies, while 4.3.x and earlier remain Apache 2.0. Treat license review as part of platform selection, alongside the lifecycle-risk practice of keeping open protocols and portable data formats.

### Node-RED

#### Concepts

- **Flow:** A tab containing wired nodes. Messages travel along wires as JavaScript objects.
- **`msg` object:** The unit of data, with conventional properties `msg.payload` and `msg.topic` plus any custom properties.
- **Node types:** Input (MQTT in, HTTP in, TCP, serial), processing (function, change, switch, split/join, JSON, template), and output (MQTT out, HTTP request, database).
- **Context:** Data stored at node, flow, or global scope. It lives in memory by default, and persistent context stores can be configured so values survive restarts.
- **Subflows and Link nodes:** Reusable flow fragments and wire-free connections between flows.
- **Palette:** Installable node packages from npm. Common industrial ones include OPC UA, Modbus, Siemens S7, and database nodes.

#### Typical IIoT Roles

- Protocol bridging and quick integrations during pilots.
- Edge preprocessing (unit conversion, deadband filtering, simple alarms).
- Glue between systems that lack native connectors (REST API ↔ MQTT ↔ database).
- Operator-facing mini-dashboards through dashboard node packages.

#### Installation

```bash
docker run -d --name nodered \
  -p 1880:1880 \
  -v node_red_data:/data \
  --restart unless-stopped \
  nodered/node-red
```

The editor is then available on port 1880.

#### Securing the Runtime

The editor is a code-execution surface, so never expose it unauthenticated. In `settings.js`:

```js
module.exports = {
  adminAuth: {
    type: "credentials",
    users: [{
      username: "admin",
      // Generate with: node-red admin hash-pw
      password: "$2b$08$REPLACE_WITH_BCRYPT_HASH",
      permissions: "*"
    }]
  },
  // Encrypts credentials stored in flows_cred.json
  credentialSecret: process.env.NR_CREDENTIAL_SECRET,
  // Protect HTTP-in endpoints created by flows
  httpNodeAuth: { user: "api", pass: "$2b$08$REPLACE_WITH_BCRYPT_HASH" }
};
```

Also run behind TLS, restrict palette installation in production (use a vetted, pinned set of nodes), and keep flows in version control.

#### Example: Report-by-Exception Deadband

A Function node that suppresses samples that change less than a threshold, reducing downstream traffic.

```js
// Function node. Expects topic "site/line/asset/signal" and payload {"value": <number>}
const [site, line, asset, signal] = msg.topic.split("/");
const DEADBAND = 0.5;                       // engineering units
const key = `last_${site}_${line}_${asset}_${signal}`;
const last = context.get(key);              // node-scope context
const value = Number(msg.payload.value);

if (Number.isNaN(value)) {
    node.warn(`Non-numeric sample dropped for ${key}`);
    return null;
}
if (last === undefined || Math.abs(value - last) >= DEADBAND) {
    context.set(key, value);
    msg.asset = asset;
    msg.signal = signal;
    msg.payload = { ts: Date.now(), value };
    return msg;
}
return null;                                // sample inside the deadband: suppress
```

**Output**

```plaintext
Input:  plant1/line2/press3/temperature {"value": 72.4}  -> forwarded (first sample)
Input:  plant1/line2/press3/temperature {"value": 72.6}  -> suppressed (|delta| = 0.2 < 0.5)
Input:  plant1/line2/press3/temperature {"value": 73.1}  -> forwarded (|delta| = 0.7 from 72.4)
```

#### Limitations and Pitfalls

- A single Node.js event loop handles flows, so CPU-heavy function code blocks everything. Offload heavy work to separate services.
- Memory-based context is lost on restart, and unbounded arrays in context cause leaks.
- There is no built-in multi-tenancy or fine-grained flow-level authorization in the open-source core. Commercial and hosted offerings such as FlowFuse add team management and fleet deployment.
- Large flows turn into hard-to-maintain "wire spaghetti." Use subflows, naming conventions, and link nodes.
- MQTT nodes need reconnect and session settings (clean session, QoS) that match your delivery requirements.

### EdgeX Foundry

#### Architecture

EdgeX is a set of loosely coupled microservices (primarily Go) communicating over REST and a message bus, organized in layers:

| Layer | Services | Purpose |
| --- | --- | --- |
| Device services (southbound) | device-modbus, device-opcua, device-mqtt, device-rest, device-snmp, device-virtual, and others | Talk to devices through their native protocol and convert readings into EdgeX Events |
| Core services | core-metadata, core-data, core-command, core-keeper (4.0 and later) | Device registry and profiles, event ingestion and optional persistence, command routing, configuration and registry |
| Support services | support-scheduler, support-notifications, optional rules engine (eKuiper) | Scheduling, notifications, local rules |
| Application services (northbound) | App Functions SDK services, app-service-configurable | Filter, transform, enrich, and export events to cloud, brokers, or databases |
| Security | Secret store (OpenBao from 4.0), API gateway / reverse proxy | Secret management and authenticated access to service APIs |

```mermaid
flowchart LR
    DEV[Devices / PLCs] --> DS[Device Service<br/>Modbus / OPC UA / MQTT]
    DS -->|Event| BUS[(Message Bus<br/>MQTT default in 4.0)]
    BUS --> CD[core-data]
    BUS --> APP[Application Service]
    CD --> DB[(PostgreSQL)]
    META[core-metadata<br/>profiles and devices] --- DS
    CMD[core-command] -->|read / write| DS
    APP -->|filter / transform| EXP[Cloud / Broker / DB]
    KEEP[core-keeper<br/>config and registry] --- DS
    KEEP --- APP
    SEC[Secret Store + API Gateway] --- CD
    SEC --- META
```

#### Core Data Model

- **Device Profile:** A YAML description of a class of device: its resources (readable and writable values) and their value types and units.
- **Device:** A specific instance bound to a profile and a protocol address.
- **Event / Reading:** An Event is a set of Readings from one device at one time. Each Reading has a resource name, value type, value, and origin timestamp.
- **Provision Watcher:** Rules that automatically register discovered devices.
- **Auto Events:** Scheduled reads configured on a device.

**Example: device profile**

```yaml
name: "Modbus-Temperature-Sensor"
manufacturer: "Acme"
model: "T100"
description: "Modbus temperature sensor"
labels: ["modbus", "temperature"]
deviceResources:
  - name: "Temperature"
    description: "Process temperature"
    properties:
      valueType: "Float32"
      readWrite: "R"
      units: "degC"
    attributes:                      # protocol-specific; consult the device service docs
      primaryTable: "HOLDING_REGISTERS"
      startingAddress: "0"
```

**Example: device definition with an auto event**

```yaml
deviceList:
  - name: "press-03-temp"
    profileName: "Modbus-Temperature-Sensor"
    description: "Press 3 temperature sensor"
    labels: ["press", "line2"]
    protocols:
      modbus-tcp:
        Address: "192.168.10.20"
        Port: "502"
        UnitID: "1"
    autoEvents:
      - interval: "10s"
        onChange: false
        sourceName: "Temperature"
```

Attribute and protocol property names are defined by each device service, so check the documentation for the release you run.

#### Interacting with EdgeX

REST endpoints follow a versioned prefix (API v3 in the 3.x/4.x series; confirm for your release).

```bash
# List registered devices
curl http://localhost:59881/api/v3/device/all

# Latest events for a device
curl "http://localhost:59880/api/v3/event/device/name/press-03-temp?limit=5"

# Read a value on demand through core-command
curl http://localhost:59882/api/v3/device/name/press-03-temp/Temperature
```

Default ports and gateway routing vary by release and security mode. With security enabled, requests normally go through the API gateway with a token.

Events are also published on the message bus under a topic hierarchy such as `edgex/events/device/<profile>/<device>/<source>`, and the payload is a JSON envelope containing the Event. Subscribing with any MQTT client lets external consumers receive data without calling REST [Unverified: exact topic prefixes can be configured and have changed between major releases].

#### Custom Application Service (Go)

The App Functions SDK builds a pipeline of functions executed per event. The module path carries a major-version suffix that must match your EdgeX release.

```go
package main

import (
	"os"

	"github.com/edgexfoundry/app-functions-sdk-go/v3/pkg"
	"github.com/edgexfoundry/app-functions-sdk-go/v3/pkg/interfaces"
	"github.com/edgexfoundry/app-functions-sdk-go/v3/pkg/transforms"
)

func main() {
	service, ok := pkg.NewAppService("press-filter-export")
	if !ok {
		os.Exit(-1)
	}
	lc := service.LoggingClient()

	devices := []string{"press-03-temp"}

	err := service.SetDefaultFunctionsPipeline(
		transforms.NewFilterFor(devices).FilterByDeviceName,
		transforms.NewConversion().TransformToJSON,
		func(ctx interfaces.AppFunctionContext, data interface{}) (bool, interface{}) {
			// Replace with an export step (HTTP, MQTT, database, etc.)
			ctx.LoggingClient().Debugf("exporting %d bytes", len(data.(string)))
			return true, data
		},
	)
	if err != nil {
		lc.Errorf("pipeline setup failed: %s", err.Error())
		os.Exit(-1)
	}
	if err := service.Run(); err != nil {
		lc.Errorf("service failed: %s", err.Error())
		os.Exit(-1)
	}
	os.Exit(0)
}
```

Function and method names in SDK releases differ slightly (for example the run call), so use the SDK examples for your target version as the reference. For no-code export, `app-service-configurable` offers preset pipelines such as MQTT and HTTP export, configured through YAML or TOML profiles [Unverified: profile names vary by release].

#### Strengths, Limits, and Operational Notes

- **Strengths:** Protocol breadth through device services, clear separation of concerns, vendor neutrality, container-native deployment, and LTS releases for stable fleets.
- **Limits:** Not a dashboarding or analytics platform. Device profiles require careful engineering, and device-service quality varies by protocol.
- **Migration risk:** Major versions can break compatibility (the 4.0 changes to database, secret store, registry, and message bus are examples), so test upgrades in a staging stack and prefer LTS releases for long-lived plants.
- **Deployment:** Use the project's compose repository for the selected release, enable the security services outside lab environments, and size the message bus and database for peak event rates.

### ThingsBoard

#### Architecture and Entities

ThingsBoard provides transports (MQTT, HTTP, CoAP, LwM2M, SNMP), a rule engine, telemetry and attribute storage, alarms, and a web UI. It runs as a monolith or as microservices with a message queue (Kafka) and caches in larger deployments. Key entities:

- **Tenant → Customer → User** for multi-tenancy.
- **Devices and Assets**, grouped by **Device Profiles** (transport, alarm rules, provisioning).
- **Attributes:** server-side, shared (pushed to device), and client-side.
- **Telemetry:** time-series key-value data.
- **Rule chains:** Directed graphs of rule nodes that process every message.
- **Dashboards and widgets**, including SCADA-style views.

The ThingsBoard IoT Gateway is an open-source component that connects devices on legacy and third-party systems through protocols such as Modbus, CAN bus, BACnet, BLE, OPC UA, MQTT, ODBC, and REST. [github](https://github.com/thingsboard/thingsboard-gateway/releases)

Recent releases in the 4.x line added Calculated Fields (derived values computed in the platform), an AI rule node, and Alarm Rules 2.0 in 4.3. [thingsboard](https://thingsboard.io/docs/releases/releases-table/)

#### Device MQTT API

A device authenticates with an access token as the MQTT username and an empty password.

```bash
# Publish telemetry
mosquitto_pub -d -q 1 -h localhost -p 1883 \
  -t "v1/devices/me/telemetry" \
  -u "$ACCESS_TOKEN" \
  -m '{"temperature": 72.4, "vibration": 0.8}'

# Update client-side attributes
mosquitto_pub -d -q 1 -h localhost -p 1883 \
  -t "v1/devices/me/attributes" \
  -u "$ACCESS_TOKEN" \
  -m '{"firmware": "1.4.2"}'
```

Devices subscribe to `v1/devices/me/rpc/request/+` for server-initiated commands (RPC) and to `v1/devices/me/attributes` for shared-attribute updates.

For a gateway that proxies many downstream devices over one connection, the Gateway MQTT API uses topics such as `v1/gateway/telemetry` with a payload keyed by device name:

```json
{
  "press-03": [
    { "ts": 1760000000000, "values": { "temperature": 72.4, "vibration": 0.8 } }
  ]
}
```

#### REST API

```bash
# Obtain a JWT
TOKEN=$(curl -s -X POST http://localhost:9090/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"tenant@example.com","password":"<password>"}' | jq -r .token)

# Latest telemetry value
curl -s -H "X-Authorization: Bearer $TOKEN" \
  "http://localhost:9090/api/plugins/telemetry/DEVICE/<deviceId>/values/timeseries?keys=temperature"
```

**Output (shape)**

```json
{ "temperature": [ { "ts": 1760000000000, "value": "72.4" } ] }
```

#### Rule Chain Pattern

A common alarm-handling chain:

```mermaid
flowchart LR
    IN[Input] --> SW{Message Type Switch}
    SW -->|Post telemetry| SAVE[Save Timeseries]
    SW -->|Post attributes| ATTR[Save Attributes]
    SAVE --> FLT{Script Filter<br/>temperature > 80}
    FLT -->|True| ALM[Create Alarm]
    ALM --> MAIL[Send Email / Notification]
    FLT -->|False| CLR[Clear Alarm]
    SW -->|RPC request| RPC[RPC Handling]
```

Prefer built-in alarm rules on the device profile for simple thresholds, and use rule-chain scripts only for logic the built-in options cannot express. Keep script nodes small, because they run on every message.

#### Quick Start

```bash
docker run -it \
  -p 9090:9090 -p 1883:1883 -p 7070:7070 -p 5683-5688:5683-5688/udp \
  -v ~/.mytb-data:/data \
  -v ~/.mytb-logs:/var/log/thingsboard \
  --name mytb --restart always \
  thingsboard/tb-postgres
```

This single-container setup is for evaluation. Documented default demo accounts must be changed before any shared use. For 4.4 and later, installation may involve a license key under the new license model [Unverified: confirm in the installation guide for your version]. Production deployments typically use PostgreSQL plus a time-series store (for example Cassandra or TimescaleDB), Kafka, and a cache, in a cluster.

#### Telemetry Retention

Time-series volume grows quickly, so configure TTL (time-to-live) for telemetry, use aggregation for long-term views, and avoid storing high-frequency raw data that dashboards never read.

#### Strengths and Limits

- **Strengths:** Fast time-to-value, integrated dashboards and alarming, multi-tenancy, device provisioning, an MQTT-centric device API, and an edge variant with cloud sync.
- **Limits:** Opinionated data model (key-value telemetry and attributes) rather than rich semantic twins, a heavy Java stack at scale, and a license model that changed with 4.4 (see the licensing snapshot).

### Eclipse Ditto

#### Concepts

- **Thing:** The digital twin of a device or asset, with a unique ID in the form `namespace:name`.
- **Feature:** A functional part of a Thing (for example `temperature`, `spindle`) with `properties` (reported state) and optionally `desiredProperties` (target state).
- **Attributes:** Static or slowly changing metadata (location, model).
- **Policy:** Defines which subjects may read or write which resources (Thing, Features, messages, Policy itself), including per-path grants and revokes.
- **Twin channel vs. live channel:** The twin channel reads and writes the persisted digital state. The live channel sends messages directly to and from the real device.
- **Ditto Protocol:** A JSON envelope that carries commands and events, so devices can talk to Ditto through WebSocket, MQTT, AMQP, Kafka, or HTTP connections.
- **Connectivity service:** Manages connections to external brokers and applies payload mappers (for example JavaScript) to translate device payloads into Ditto Protocol messages.
- **Search:** Query Things by attribute and feature values through an index (MongoDB-backed).
- **Web of Things (WoT) integration:** Ditto can use W3C WoT Thing Models/Descriptions to describe and validate twins.

Ditto is state-centric. It is neither a time-series database nor a rule engine, so pair it with a time-series store and processing engine for history and analytics.

#### Example: Policy and Thing

```bash
# Policy
curl -X PUT "http://localhost:8080/api/2/policies/org.example:press-03" \
  -u ditto:ditto -H "Content-Type: application/json" -d '{
  "entries": {
    "owner": {
      "subjects": { "nginx:ditto": { "type": "nginx basic auth user" } },
      "resources": {
        "thing:/":   { "grant": ["READ", "WRITE"], "revoke": [] },
        "policy:/":  { "grant": ["READ", "WRITE"], "revoke": [] },
        "message:/": { "grant": ["READ", "WRITE"], "revoke": [] }
      }
    }
  }
}'

# Thing
curl -X PUT "http://localhost:8080/api/2/things/org.example:press-03" \
  -u ditto:ditto -H "Content-Type: application/json" -d '{
  "policyId": "org.example:press-03",
  "attributes": { "location": "Plant1/Line2", "manufacturer": "Acme" },
  "features": {
    "temperature": { "properties": { "value": 72.4, "unit": "degC" } },
    "spindle": {
      "properties": { "rpm": 1180 },
      "desiredProperties": { "targetRpm": 1200 }
    }
  }
}'
```

The `ditto:ditto` credentials and the `nginx:ditto` subject are sandbox defaults for local evaluation. Replace them with real authentication (for example OpenID Connect or a trusted proxy) in any shared environment.

#### Example: Search

```bash
curl -u ditto:ditto -G "http://localhost:8080/api/2/search/things" \
  --data-urlencode 'filter=gt(features/temperature/properties/value,80)' \
  --data-urlencode 'option=limit(0,25)'
```

**Output (shape)**

```json
{ "items": [ { "thingId": "org.example:press-03", "features": { ... } } ], "nextPageOffset": null }
```

#### Example: Ditto Protocol Message

```json
{
  "topic": "org.example/press-03/things/twin/commands/modify",
  "headers": { "content-type": "application/vnd.eclipse.ditto+json" },
  "path": "/features/temperature/properties/value",
  "value": 72.4
}
```

#### Example: MQTT Connection with a JavaScript Payload Mapper

Connections are created through Ditto's connectivity management API (the exact endpoint and authorization depend on the version and deployment).

```json
{
  "name": "plant-mqtt",
  "connectionType": "mqtt",
  "connectionStatus": "open",
  "uri": "tcp://mqtt-broker:1883",
  "sources": [{
    "addresses": ["plant1/+/telemetry"],
    "authorizationContext": ["pre-authenticated:mqtt-connection"],
    "qos": 1,
    "payloadMapping": ["telemetry-mapper"]
  }],
  "mappingDefinitions": {
    "telemetry-mapper": {
      "mappingEngine": "JavaScript",
      "options": {
        "incomingScript": "function mapToDittoProtocolMsg(headers, textPayload, bytePayload, contentType) { var d = JSON.parse(textPayload); var assetId = headers['mqtt.topic'].split('/')[1]; return Ditto.buildDittoProtocolMsg('org.example', assetId, 'things', 'twin', 'commands', 'modify', '/features/temperature/properties', headers, { value: d.temperature, unit: 'degC' }); }"
      }
    }
  }
}
```

A message on `plant1/press-03/telemetry` with payload `{"temperature": 72.4}` updates the temperature properties of `org.example:press-03`. The Thing must already exist, or implicit creation must be configured.

#### Deployment Notes

Ditto runs as several services (gateway, things, things-search, policies, connectivity) with MongoDB for persistence, deployed with Docker Compose for evaluation or Helm on Kubernetes for production. Helm chart 4.0.0 shipped with Ditto 3.9.0, no longer bundles an ingress controller, and follows its own semantic version. Plan your own ingress, TLS termination, and authentication in front of the gateway. [eclipse](https://eclipse.dev/ditto/release_notes_390.html)

#### Strengths and Limits

- **Strengths:** A uniform twin API independent of device protocol, fine-grained access control, desired-versus-reported state, search across twins, and many connectivity options.
- **Limits:** No built-in dashboards or time-series history, a non-trivial footprint (several JVM services plus MongoDB), and a learning curve around policies and the Ditto Protocol.

### Combined Reference Architecture

A frequent pattern places each tool where it is strongest:

1. **EdgeX Foundry** collects data from machines through device services and publishes Events to the message bus.
2. **Node-RED** subscribes to the bus, normalizes and enriches the data (units, asset hierarchy, deadband), and routes it onward.
3. **ThingsBoard** receives telemetry for dashboards, alarms, and operator workflows.
4. **Eclipse Ditto** receives state changes (not every raw sample) to maintain the canonical twin used by enterprise applications and search.
5. Desired-state changes flow back: an application updates a `desiredProperties` value in Ditto, and the connectivity layer or Node-RED forwards it to EdgeX core-command or a device topic.

```mermaid
sequenceDiagram
    participant APP as Enterprise App
    participant DIT as Eclipse Ditto
    participant NR as Node-RED
    participant EDG as EdgeX core-command
    participant DEV as Device (PLC)
    APP->>DIT: PATCH desiredProperties.targetRpm = 1200
    DIT->>NR: Event (twin modified) via MQTT connection
    NR->>NR: Validate range, check operating mode
    NR->>EDG: PUT /device/name/press-03/TargetRpm
    EDG->>DEV: Write register
    DEV-->>EDG: Ack
    EDG-->>NR: 200 OK
    NR->>DIT: PATCH properties.targetRpm = 1200 (reported)
```

Because the write path reaches physical equipment, gate it with validation, authorization, interlock checks, and an audit trail. Do not let the cloud or twin layer bypass safety systems.

#### Example: Node-RED Bridge from EdgeX Events to ThingsBoard Gateway Telemetry

Function node body:

```js
// EdgeX event envelope (JSON) -> ThingsBoard Gateway telemetry
const ev = msg.payload && msg.payload.event;
if (!ev || !Array.isArray(ev.readings)) { return null; }

const values = {};
for (const r of ev.readings) {
    if (r.valueType === "Bool") {
        values[r.resourceName] = (String(r.value).toLowerCase() === "true");
    } else if (r.valueType === "String") {
        values[r.resourceName] = r.value;
    } else {
        // Numeric types; EdgeX may encode floats in exponent notation, e.g. "7.24e+01"
        const n = parseFloat(r.value);
        if (!Number.isNaN(n)) { values[r.resourceName] = n; }
    }
}

const tsMs = Math.floor(Number(ev.origin) / 1e6);   // EdgeX origin is in nanoseconds
msg.topic = "v1/gateway/telemetry";
msg.payload = { [ev.deviceName]: [{ ts: tsMs, values }] };
return msg;
```

Flow skeleton (import through the editor, then paste the function body above and set broker credentials in the MQTT broker config nodes, because credentials are stored separately from the flow JSON):

```json
[
  {"id":"b1","type":"mqtt-broker","name":"edgex-bus","broker":"edgex-mqtt","port":"1883","clientid":"nr-bridge-in","autoConnect":true,"usetls":false,"protocolVersion":"4","keepalive":"60","cleansession":true},
  {"id":"b2","type":"mqtt-broker","name":"thingsboard","broker":"thingsboard","port":"1883","clientid":"nr-bridge-out","autoConnect":true,"usetls":false,"protocolVersion":"4","keepalive":"60","cleansession":true},
  {"id":"n1","type":"mqtt in","name":"EdgeX events","topic":"edgex/events/device/#","qos":"1","datatype":"json","broker":"b1","x":150,"y":100,"wires":[["n2"]]},
  {"id":"n2","type":"function","name":"EdgeX to TB gateway","func":"// paste function body here","outputs":1,"x":380,"y":100,"wires":[["n3"]]},
  {"id":"n3","type":"mqtt out","name":"TB gateway","topic":"v1/gateway/telemetry","qos":"1","retain":"false","broker":"b2","x":620,"y":100,"wires":[]}
]
```

Use a TLS-enabled broker connection and a dedicated gateway device access token for the ThingsBoard side in production.

### Comparison

| Criterion | Node-RED | EdgeX Foundry | ThingsBoard | Eclipse Ditto |
| --- | --- | --- | --- | --- |
| Primary purpose | Visual integration and orchestration | Edge device connectivity framework | Full IoT application platform | Digital twin state management |
| Core runtime | Node.js | Go microservices (SDKs in Go, C; Python SDK for app services in 4.0) | Java services, web UI | Java services plus MongoDB |
| Device protocols | Via community nodes | Via device services (Modbus, OPC UA, MQTT, SNMP, and more) | MQTT, HTTP, CoAP, LwM2M, SNMP, plus Gateway | Via connectivity (MQTT, AMQP, Kafka, HTTP push) |
| State/storage | Context (memory/optional persistent) | PostgreSQL by default in 4.0 | SQL plus time-series store | MongoDB |
| Dashboards | Optional dashboard packages | Basic UI for administration | Rich built-in dashboards and widgets | None built-in |
| Rules/alarms | Flows | Optional rules engine (eKuiper), app pipelines | Rule engine, alarm rules | Policies and events only |
| Multi-tenancy | Not in core | Not a design goal | Built in | Namespaces and policies |
| License (Oct 2026) | Open source (Apache-2.0 [Unverified: confirm]) | Open source (Apache-2.0 [Unverified: confirm]) | Apache-2.0 before 4.4, BUSL 1.1 from 4.4 | Open source (Eclipse Foundation) |
| Typical tier | Edge, integration | Edge | Cloud/on-prem platform, edge variant | Cloud/on-prem state layer |

### Selection Guidance

- **Quick pilot with dashboards and alerts:** ThingsBoard alone, plus a Gateway or Node-RED for protocol bridging. Confirm the license path first.
- **Heterogeneous machines, strong edge governance:** EdgeX Foundry at the edge (device services plus app services), exporting to a broker or platform.
- **Many systems consuming a consistent view of assets:** Add Ditto as the canonical twin, with a time-series store for history.
- **Brownfield integration with unusual interfaces:** Use Node-RED to bridge, then promote stable integrations into dedicated services as they mature.
- **Small team, limited operations capacity:** Prefer fewer components, because each added service (broker, database, cache, secret store) brings upgrades, backups, and monitoring.

### Capacity Planning

For $N$ devices each publishing at frequency $f$ (messages per second) with stored size $s$ bytes:

$$\lambda = N \cdot f \qquad B_{day} = N \cdot f \cdot s \cdot 86400$$

**Example:** $N = 2000$, one message every 5 s ($f = 0.2$), $s = 200$ bytes.

- $\lambda = 2000 \cdot 0.2 = 400$ messages per second.
- $B_{day} = 400 \cdot 200 \cdot 86400 \approx 6.9 \times 10^{9}$ bytes, about 6.9 GB per day of raw payload, roughly 2.5 TB per year.
- Database indexes, replication, and metadata multiply this by a factor commonly in the low single digits [Inference: measure on your own schema and engine].

For queueing in a processing stage with arrival rate $\lambda$ and mean processing time $W$, Little's law gives the average number of messages in the system:

$$L = \lambda W$$

At $\lambda = 400$ messages per second and $W = 50$ ms, $L = 20$. Size thread pools, queue partitions, and consumer groups so that sustained load stays comfortably below capacity.

The digital twin layer should receive state changes rather than every raw sample. If $\rho$ is the fraction of raw samples that pass an edge deadband filter, then $\lambda_{twin} = \rho \cdot \lambda$, and $\rho$ is often far below 1 for slowly varying signals.

### Security Checklist

- Terminate TLS for every protocol endpoint (MQTT, HTTP, WebSocket), and use mutual TLS or per-device credentials for devices.
- Replace every default credential in each stack (Node-RED editor, ThingsBoard demo accounts, Ditto sandbox users, broker anonymous access).
- Keep EdgeX security services enabled outside the lab, and manage secrets through the secret store rather than environment files.
- Apply least-privilege broker ACLs by topic, and Ditto policies by Thing and path.
- Segment networks following IEC 62443 zones and conduits, with outbound-only connections from OT to higher tiers where possible.
- Pin and scan container images, track CVEs (ThingsBoard release notes, for example, list security fixes in many patch releases), and keep a tested upgrade path.
- Separate read-only monitoring paths from command (write) paths, and log all commands.

### Common Pitfalls

- Treating Node-RED flows as production software without version control, tests, or access control.
- Mixing EdgeX major versions across services, or assuming a major upgrade is a drop-in replacement.
- Sending raw high-frequency samples into a digital twin store instead of state changes.
- Unbounded telemetry retention in ThingsBoard or unbounded context arrays in Node-RED.
- Ignoring license terms when upgrading ThingsBoard across the 4.4 boundary.
- No clock synchronization (NTP/PTP), which scrambles event ordering across sources.
- Single points of failure in the broker or database with no buffering at the edge.

### Hands-On Lab Outline

1. Start a Mosquitto broker and Node-RED with Docker, and build the deadband flow above.
2. Start EdgeX with the virtual device service, then confirm Events reach the message bus and REST endpoints.
3. Deploy ThingsBoard (a 4.3.x release if you need an Apache-2.0 build, or the current release under its license), create a gateway device, and bridge EdgeX telemetry through Node-RED to `v1/gateway/telemetry`.
4. Build a ThingsBoard dashboard and an alarm rule on temperature.
5. Deploy Ditto, create a Policy and a Thing, and add an MQTT connection with a JavaScript mapper so the twin follows the telemetry.
6. Query twins with an RQL filter, then implement a desired-property round trip to a simulated device.

**Conclusion**

Node-RED, EdgeX Foundry, ThingsBoard, and Eclipse Ditto cover complementary layers of an open IIoT stack: integration, edge connectivity, application platform, and digital twin state. The strongest designs choose each component for a specific role, keep protocols and data models open, and treat versioning and licensing as ongoing governance tasks. ThingsBoard's 2026 move to a source-available license shows why that governance matters even for projects that began as open source.

**Related Topics**

- MQTT broker options and clustering (Mosquitto, EMQX, HiveMQ, TBMQ)
- Unified Namespace and Sparkplug B design
- OPC UA servers, clients, and PubSub for open stacks
- Eclipse Hono for device connectivity at scale
- LF Edge ecosystem (eKuiper, Open Horizon, Fledge)
- Time-series stores (TimescaleDB, InfluxDB, QuestDB) behind open stacks
- Web of Things Thing Descriptions and Thing Models
- Kubernetes and Helm for edge and cloud IIoT workloads
- Observability for IIoT pipelines (Prometheus, Grafana, OpenTelemetry)
- Open-source license models: Apache-2.0, EPL, BUSL, and implications for industrial products