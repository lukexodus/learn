## Web Based and Mobile SCADA


### Introduction

**SCADA (Supervisory Control and Data Acquisition)** is the layer of an industrial control architecture that collects data from field controllers (PLCs, RTUs, IEDs), presents it to operators through an **HMI (Human-Machine Interface)**, stores history, and manages alarms and supervisory commands.

**Web based SCADA** delivers the HMI, alarm views, trends, and reports through a standard web browser. The browser needs no client-side installation, and the logic runs on a server. **Mobile SCADA** extends this to smartphones and tablets, either through responsive web apps, Progressive Web Apps (PWAs), or native iOS/Android applications. Both support remote monitoring, on-call alarm response, and field-technician workflows.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, web and mobile SCADA is the human-facing edge of a larger data fabric. It connects operators to IIoT data, edge computing nodes, digital twins, and enterprise systems (MES/ERP/CMMS) using IT-native technologies (HTTP, WebSockets, MQTT, REST, OIDC) while the control network stays isolated and protected.

### Evolution of SCADA Client Technology

| Generation | Era (approx.) | Characteristics | Client Technology |
| --- | --- | --- | --- |
| Monolithic | 1960s–1970s | Mainframe, proprietary WAN | Dedicated consoles |
| Distributed | 1980s–1990s | LAN-based, multiple stations | Proprietary workstation clients |
| Networked | 1990s–2000s | Open protocols, Windows-based | Thick clients, ActiveX, Java applets, RDP |
| Web-enabled | 2000s–2010s | Browser access, plugin-based then HTML5 | Silverlight/Java (deprecated), then HTML5/SVG |
| IIoT / Cloud / Mobile | 2010s–present | Edge, MQTT, containers, cloud, apps | HTML5 SPAs, PWAs, native apps, WebSockets |

Browser plugins (Java applets, Silverlight, ActiveX, Flash) were removed or deprecated by browser vendors. Modern web SCADA therefore relies on **HTML5 standards**: SVG, Canvas, WebSockets, and JavaScript frameworks.

### Core Concepts and Terminology

- **Thin client:** A client that renders UI only. Logic, tag data, and security enforcement reside on the server.
- **Tag:** A named data point (for example `Tank1.Level`) with a value, quality, and timestamp.
- **Subscription (push) model:** The client or gateway registers interest in tags and the server sends updates only when values change. This contrasts with **polling**, where the client repeatedly requests values.
- **OPC UA (Open Platform Communications Unified Architecture):** A vendor-neutral, secure industrial interoperability standard (IEC 62541) with an information model, subscriptions, and built-in security.
- **MQTT:** A lightweight publish/subscribe messaging protocol over TCP. Devices publish to topics on a broker and subscribers receive the messages. It suits constrained and unreliable networks.
- **Sparkplug B:** An Eclipse specification defining topic namespace, payload encoding (Protocol Buffers), and state management on top of MQTT for industrial use.
- **WebSocket:** A full-duplex, persistent TCP-based protocol (RFC 6455) that starts as an HTTP upgrade. It allows server-initiated pushes to browsers with low per-message overhead.
- **Purdue Model / Industrial DMZ:** A reference model that segments industrial networks into levels (field, control, supervisory, operations, enterprise). An **Industrial DMZ** is a buffer zone between OT and IT where externally reachable services are placed.
- **ISA-101:** The standard for HMI design in process automation. It promotes consistent, situation-aware, "high-performance" HMI practices.
- **ISA-18.2 / IEC 62682:** Alarm management standards covering the alarm lifecycle, rationalization, and performance metrics.
- **PWA (Progressive Web App):** A web app that can be installed, work offline through service workers, and receive push notifications.

### Architecture Patterns

#### Pattern Comparison

| Pattern | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Remote desktop / terminal server (RDP, VNC) | Browser or client shows a remote desktop running a thick-client HMI | Fast to deploy, reuses existing screens | Poor on mobile, high bandwidth, wider attack surface, no native responsiveness |
| Server-rendered web pages | Server generates HTML views, refreshed periodically | Simple, low client requirements | Latency, flicker, limited interactivity |
| HTML5 SPA with WebSocket push | Client downloads a JS app, receives tag updates by subscription | True real-time, scalable, responsive | Requires careful session and security design |
| Native mobile app | iOS/Android app using REST/MQTT/WebSocket and native push | Best device integration (push, biometrics, NFC, camera) | Two codebases or a cross-platform framework, app store lifecycle |
| PWA | Installable web app with offline cache | Single codebase, easy updates | Push and background capabilities vary by platform and OS version |
| Cloud-hosted SCADA / dashboards | Edge gateway streams data to cloud services | Elastic scaling, multi-site aggregation, analytics | Latency, connectivity dependence, data-sovereignty and security concerns |

#### Reference Architecture (Mermaid)

```mermaid
flowchart LR
    subgraph FIELD["Field Level"]
        S["Sensors and Actuators"] --> PLC["PLC / RTU"]
    end
    subgraph OT["OT Zone - Supervisory"]
        OPC["OPC UA Server"]
        SCADA["SCADA Server and Historian"]
        EDGE["Edge Gateway - OPC UA to MQTT"]
    end
    subgraph DMZ["Industrial DMZ"]
        BR["MQTT Broker"]
        WEB["Web Application Server - REST and WebSocket"]
        RP["Reverse Proxy and WAF"]
        IDP["Identity Provider - OIDC / SAML"]
    end
    subgraph CLIENTS["Clients"]
        B["Browser HMI"]
        M["Mobile App or PWA"]
        PUSH["Push Service - FCM / APNs"]
    end
    PLC -->|"Modbus, S7, EtherNet/IP"| OPC
    OPC --> SCADA
    OPC --> EDGE
    EDGE -->|"Outbound TLS only"| BR
    SCADA -->|"Outbound only"| WEB
    BR --> WEB
    WEB --> RP
    IDP --- RP
    RP -->|"HTTPS / WSS"| B
    RP -->|"HTTPS / WSS"| M
    WEB -->|"Alarm events"| PUSH
    PUSH --> M
```

#### Zone View (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect x="0" y="0" width="780" height="330" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Web and Mobile SCADA Security Zones (svg_diagram)</text>
<rect x="15" y="45" width="170" height="250" rx="8" fill="#e8f4e8" stroke="#2e7d32" stroke-width="2" />
<text x="100" y="65" text-anchor="middle" font-weight="bold" fill="#1b5e20">Zone: Control (OT)</text>
<rect x="30" y="85" width="140" height="40" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="100" y="110" text-anchor="middle" fill="#111111">PLC / RTU</text>
<rect x="30" y="145" width="140" height="40" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="100" y="170" text-anchor="middle" fill="#111111">OPC UA Server</text>
<rect x="30" y="205" width="140" height="40" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="100" y="230" text-anchor="middle" fill="#111111">SCADA + Historian</text>
<rect x="215" y="45" width="190" height="250" rx="8" fill="#fff4e0" stroke="#ef6c00" stroke-width="2" />
<text x="310" y="65" text-anchor="middle" font-weight="bold" fill="#bf360c">Industrial DMZ</text>
<rect x="235" y="85" width="150" height="40" rx="5" fill="#ffffff" stroke="#ef6c00" />
<text x="310" y="110" text-anchor="middle" fill="#111111">MQTT Broker</text>
<rect x="235" y="145" width="150" height="40" rx="5" fill="#ffffff" stroke="#ef6c00" />
<text x="310" y="170" text-anchor="middle" fill="#111111">Web App Server</text>
<rect x="235" y="205" width="150" height="40" rx="5" fill="#ffffff" stroke="#ef6c00" />
<text x="310" y="230" text-anchor="middle" fill="#111111">Reverse Proxy + WAF</text>
<rect x="435" y="45" width="170" height="250" rx="8" fill="#e8eefc" stroke="#1565c0" stroke-width="2" />
<text x="520" y="65" text-anchor="middle" font-weight="bold" fill="#0d47a1">Enterprise / Internet</text>
<rect x="450" y="85" width="140" height="40" rx="5" fill="#ffffff" stroke="#1565c0" />
<text x="520" y="110" text-anchor="middle" fill="#111111">Identity Provider</text>
<rect x="450" y="145" width="140" height="40" rx="5" fill="#ffffff" stroke="#1565c0" />
<text x="520" y="170" text-anchor="middle" fill="#111111">VPN / Zero Trust</text>
<rect x="450" y="205" width="140" height="40" rx="5" fill="#ffffff" stroke="#1565c0" />
<text x="520" y="230" text-anchor="middle" fill="#111111">Push (FCM / APNs)</text>
<rect x="635" y="85" width="130" height="75" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="2" />
<text x="700" y="115" text-anchor="middle" fill="#111111">Browser HMI</text>
<text x="700" y="135" text-anchor="middle" fill="#111111">Desktop / Tablet</text>
<rect x="635" y="185" width="130" height="75" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="2" />
<text x="700" y="215" text-anchor="middle" fill="#111111">Mobile App</text>
<text x="700" y="235" text-anchor="middle" fill="#111111">PWA / Native</text>
<line x1="170" y1="165" x2="233" y2="165" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="201" y="155" text-anchor="middle" font-size="10" fill="#333333">outbound</text>
<line x1="385" y1="225" x2="448" y2="225" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="590" y1="125" x2="633" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="590" y1="225" x2="633" y2="225" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="390" y="318" text-anchor="middle" font-size="11" fill="#333333">Rule: connections are initiated from the OT side outward; no inbound connections from the internet into OT.</text>
</svg>

### Enabling Technologies

#### Client-Side

- **SVG:** Scalable vector graphics for process mimics (tanks, pipes, valves). Elements can be bound to tag values by changing attributes such as `fill`, `height`, and `transform`.
- **Canvas / WebGL:** Used for high-density trends and large plant overviews where thousands of SVG nodes would be slow.
- **JavaScript frameworks:** React, Angular, Vue, and Svelte are common for building HMI components and dashboards.
- **Service Workers:** Cache static assets and support offline shells and push notifications in PWAs.
- **Web Components:** Reusable widgets (gauges, faceplates) that can be shared between screens.

#### Transport and Messaging

- **HTTP/HTTPS + REST:** Configuration, historical queries, and command submission.
- **WebSocket:** Real-time tag value streaming.
- **Server-Sent Events (SSE):** One-way server-to-client streaming over HTTP, simpler than WebSocket for read-only displays.
- **MQTT over WebSockets:** Allows browsers and mobile apps to subscribe directly to a broker (typically in the DMZ).
- **OPC UA over HTTPS/WebSockets and gateways:** OPC UA also defines WebSocket-based transport mappings, but browsers cannot speak the binary `opc.tcp` protocol, so most deployments use a gateway.
- **GraphQL:** Flexible queries for asset hierarchies and aggregated data.
- **gRPC / Protocol Buffers:** Compact binary encoding for high-volume feeds between services.

#### Server-Side

- **Time-series databases:** InfluxDB, TimescaleDB, and historian products for trends.
- **Message brokers:** MQTT brokers (Eclipse Mosquitto, EMQX, HiveMQ), and Kafka for enterprise streaming.
- **Containers and orchestration:** Docker and Kubernetes for packaging gateways, web servers, and brokers at the edge or in the cloud.
- **Identity:** OpenID Connect, OAuth 2.0, SAML, LDAP/Active Directory federation.

### Representative Platforms

| Platform | Web/Mobile Capability (summary) |
| --- | --- |
| Inductive Automation Ignition | Perspective module provides HTML5, responsive, mobile-first screens with a Perspective mobile app |
| Siemens WinCC Unified | HTML5-based runtime viewable in browsers |
| AVEVA (InTouch, System Platform) | Web-based HMI clients and cloud-connected visualization offerings |
| Rockwell FactoryTalk (Optix, ViewPoint) | Web and mobile visualization options |
| Schneider Electric EcoStruxure Geo SCADA Expert | Web client and mobile access options |
| GE Digital iFIX / Proficy | Web-based client options |
| FUXA | Open-source, Node.js-based web process visualizer |
| Rapid SCADA, ScadaBR | Open-source SCADA with web interfaces |
| Node-RED + Dashboard, Grafana | General-purpose, flow-based and dashboarding tools commonly used for lightweight monitoring |

Product capabilities, module names, and licensing change between releases, so verify against current vendor documentation before design decisions. [Unverified] Exact feature parity between desktop and web clients differs by vendor and version.

### Real-Time Data Delivery

#### Polling vs. Push

Polling wastes bandwidth and adds latency up to one polling interval. Push through subscriptions or WebSockets sends data only when needed.

**Report-by-exception** with a **deadband** sends an update only when a value changes by more than a threshold. For an analog tag with deadband $\delta$:

$$\text{send if } |x_t - x_{\text{last sent}}| > \delta$$

#### Bandwidth Estimation

For $N$ subscribed tags, update frequency $f$ (updates per second per tag), and average message size $s$ (bytes):

$$B = N \cdot f \cdot s$$

With report-by-exception, the effective rate scales with the probability $p$ that a value changes beyond deadband in a cycle:

$$B_{\text{eff}} = N \cdot f \cdot p \cdot s$$

**Worked example:** A screen shows $N=150$ tags at $f=1$ Hz with $s=40$ bytes of JSON per update.

$$B = 150 \times 1 \times 40 = 6000 \text{ B/s} = 48 \text{ kbit/s per client}$$

For 50 concurrent clients the server egress is $50 \times 48 = 2400$ kbit/s, about 2.4 Mbit/s. With $p=0.3$, this drops to roughly 0.72 Mbit/s. This is why clients should subscribe only to tags currently displayed and unsubscribe when a screen closes.

#### End-to-End Latency Budget

$$L_{\text{total}} = L_{\text{sensor}} + L_{\text{PLC scan}} + L_{\text{OPC/poll}} + L_{\text{gateway}} + L_{\text{network}} + L_{\text{render}}$$

The OPC UA publishing interval and PLC scan time often dominate. [Inference] Typical web SCADA display latency of several hundred milliseconds to a few seconds is acceptable for supervisory monitoring but is not suitable for closed-loop control or safety functions.

### Mobile SCADA Design Considerations

#### UX and HMI Design

- **Responsive layout:** Use fluid grids and breakpoints. Prefer purpose-built mobile views (alarm list, asset status, key KPIs) rather than shrinking a full plant mimic.
- **Touch targets:** Provide adequate size and spacing to prevent mis-taps (common platform guidance is roughly 44–48 px or density-independent pixels).
- **High-performance HMI (ISA-101 style):** Use gray-scale backgrounds, reserve color for abnormal conditions, show analog values in context (range bars, trends), and avoid decorative animation.
- **Context-aware navigation:** QR codes or NFC tags on equipment can open the exact asset page, speeding field work.
- **Dark/light themes** for control-room and outdoor use.

#### Alarm Notification

- Use **push notifications** (FCM for Android, APNs for iOS) to deliver alarm summaries and deep links.
- Support **acknowledge/shelve** actions according to the site's alarm philosophy and authorization rules.
- Send **escalation** to the next on-call user if there is no acknowledgement.
- **Warning:** Push delivery is best-effort and depends on carriers, OS power management, and user settings. It must not be the sole safety-relevant alarm channel; local annunciation and safety systems remain the primary layer.

#### Connectivity and Device Constraints

- Handle intermittent connectivity with automatic reconnect, exponential backoff, and clear **stale-data indicators** (quality and age).
- Minimize battery drain by limiting background polling and using push where possible.
- Cache last known values and static assets for faster loads.
- Plan for device diversity (OS versions, screen sizes, browsers).

#### Control Actions from Mobile

Many organizations restrict mobile devices to **read-only plus alarm acknowledgement** and permit write commands only under strict controls:

- Role-based authorization and per-action permissions.
- Two-step confirmation (select, then confirm) and optional second-person approval.
- Server-side validation of ranges and permissives and interlocks that cannot be bypassed by the client.
- Full audit logging with user, device, time, old value, and new value.
- Time-limited sessions and re-authentication for critical commands.

### Security Model

Remote access increases exposure, so security design is central. Reference frameworks include **IEC 62443** (industrial automation and control system security) and **NIST SP 800-82** (guide to OT security).

#### Layered Controls

| Layer | Controls |
| --- | --- |
| Network | Segmentation, industrial DMZ, firewalls with deny-by-default, no inbound connections into OT, VPN or zero-trust access brokers |
| Transport | TLS 1.2+ (prefer TLS 1.3), certificate management, WSS instead of WS, MQTT over TLS (port 8883) |
| Identity | Central identity provider, MFA, SSO (OIDC/SAML), short-lived tokens, service accounts with least privilege |
| Authorization | RBAC/ABAC, area- and asset-level permissions, separate read and write roles |
| Application | Input validation, CSRF and XSS protection, Content Security Policy, secure cookies, rate limiting, dependency scanning |
| Mobile | MDM/MAM enrollment, biometric unlock, secure storage (Keychain/Keystore), certificate pinning, jailbreak/root detection, remote wipe |
| Monitoring | Centralized logging, audit trails, intrusion detection, alerting on anomalous access |
| Operations | Patch management, vulnerability management, backup and recovery, incident response plan |

#### Key Design Rules

1. Place web and broker services in the **DMZ**, not inside the control network.
2. Prefer **outbound-initiated** connections from OT to the DMZ so firewalls need no inbound rules to OT.
3. Terminate TLS at a hardened reverse proxy and re-encrypt to backend services where feasible.
4. Never expose PLCs, OPC UA endpoints, or engineering protocols directly to the internet.
5. Treat the client as untrusted: enforce authorization on the server for every tag read and write.
6. Keep a **local operator HMI** as the authoritative control interface so that loss of web or cloud connectivity does not affect operations.

### Example 1: Minimal Web HMI with MQTT, Node.js, and WebSocket

This demonstrates the data path: a simulated publisher posts a tank level to MQTT, a Node.js bridge forwards it over WebSocket, and an SVG tank updates in the browser.

**Project structure**

```text
web-scada-demo/
├── package.json
├── publisher.js
├── server.js
└── public/
    └── index.html
```

**package.json**

```json
{
  "name": "web-scada-demo",
  "version": "1.0.0",
  "type": "module",
  "dependencies": {
    "express": "^4.19.0",
    "mqtt": "^5.0.0",
    "ws": "^8.16.0"
  }
}
```

**publisher.js** (simulated field data)

```javascript
import mqtt from "mqtt";

const client = mqtt.connect(process.env.MQTT_URL ?? "mqtt://localhost:1883");

client.on("connect", () => {
  setInterval(() => {
    const level = 50 + 30 * Math.sin(Date.now() / 10000);
    const payload = {
      v: Number(level.toFixed(1)),
      q: "good",
      ts: Date.now(),
    };
    client.publish("plant/line1/tank1/level", JSON.stringify(payload), {
      qos: 1,
      retain: true,
    });
  }, 1000);
});
```

**server.js** (MQTT-to-WebSocket bridge and static host)

```javascript
import express from "express";
import { createServer } from "node:http";
import { WebSocketServer } from "ws";
import mqtt from "mqtt";

const app = express();
app.use(express.static("public"));

const server = createServer(app);
const wss = new WebSocketServer({ server, path: "/ws" });

const latest = new Map(); // topic -> last value object

const broker = mqtt.connect(process.env.MQTT_URL ?? "mqtt://localhost:1883");
broker.on("connect", () => broker.subscribe("plant/line1/#"));

broker.on("message", (topic, payload) => {
  let value;
  try {
    value = JSON.parse(payload.toString());
  } catch {
    return; // ignore malformed messages
  }
  if (typeof value !== "object" || value === null) return;

  latest.set(topic, value);
  const msg = JSON.stringify({ t: topic, ...value });
  for (const client of wss.clients) {
    if (client.readyState === 1) client.send(msg);
  }
});

// Send current state to each newly connected client
wss.on("connection", (ws) => {
  for (const [t, v] of latest) ws.send(JSON.stringify({ t, ...v }));
});

server.listen(8080, () => console.log("HMI at http://localhost:8080"));
```

**public/index.html** (SVG HMI with reconnect and stale-data detection)

```html
<!doctype html>
<meta charset="utf-8" />
<title>Tank 1</title>
<body style="font-family:sans-serif;text-align:center">
  <h3>Tank 1 Level</h3>
  <svg viewBox="0 0 200 260" width="220">
    <rect x="40" y="20" width="120" height="200" fill="none" stroke="#555" stroke-width="3" />
    <rect id="fill" x="43" y="217" width="114" height="0" fill="#4a90d9" />
    <text id="val" x="100" y="245" text-anchor="middle" font-size="16">--</text>
  </svg>
  <div id="status">connecting...\</div\>

  \<script\>
    const fill = document.getElementById("fill");
    const val = document.getElementById("val");
    const status = document.getElementById("status");
    let lastUpdate = 0;

    function render(m) {
      const pct = Math.max(0, Math.min(100, m.v));
      const h = (pct / 100) * 194;           // inner height of tank
      fill.setAttribute("height", h);
      fill.setAttribute("y", 217 - h);
      val.textContent = pct.toFixed(1) + " %";
      lastUpdate = Date.now();
    }

    function connect(attempt = 0) {
      const proto = location.protocol === "https:" ? "wss" : "ws";
      const ws = new WebSocket(`${proto}://${location.host}/ws`);
      ws.onopen = () => { attempt = 0; status.textContent = "connected"; };
      ws.onmessage = (e) => {
        const m = JSON.parse(e.data);
        if (m.t === "plant/line1/tank1/level") render(m);
      };
      ws.onclose = () => {
        status.textContent = "disconnected - retrying";
        setTimeout(() => connect(Math.min(attempt + 1, 6)), 2 ** attempt * 500);
      };
    }
    connect();

    // Mark data stale if no update for 5 s
    setInterval(() => {
      const stale = Date.now() - lastUpdate > 5000;
      fill.setAttribute("fill", stale ? "#999" : "#4a90d9");
    }, 1000);
  \</script\>
</body>
```

**Run steps**

```bash
npm install
# Start an MQTT broker, e.g. Mosquitto on localhost:1883
node server.js        # terminal 1
node publisher.js     # terminal 2
# Open http://localhost:8080
```

**Output**

The browser shows a tank outline whose blue fill rises and falls smoothly between roughly 20% and 80%, with a numeric readout updating about once per second. If the publisher stops, the fill turns gray after about 5 seconds to indicate stale data. If the server restarts, the page reconnects with exponential backoff. Exact behavior may vary with broker configuration, library versions, and browser.

### Example 2: OPC UA to MQTT Edge Gateway

Browsers cannot connect to `opc.tcp` endpoints, so a gateway inside the OT zone subscribes to OPC UA and publishes to a broker in the DMZ using an outbound TLS connection.

```python
import asyncio
import json
import time

from asyncua import Client
import paho.mqtt.client as mqtt

ENDPOINT = "opc.tcp://10.20.10.5:4840"
NODES = {
    "ns=2;s=Tank1.Level": "plant/line1/tank1/level",
    "ns=2;s=Pump1.Running": "plant/line1/pump1/running",
}


class Handler:
    """Receives OPC UA data-change notifications."""

    def __init__(self, mqttc):
        self.mqttc = mqttc

    def datachange_notification(self, node, val, data):
        topic = NODES.get(node.nodeid.to_string())
        if topic is None:
            return
        payload = {"v": val, "q": "good", "ts": int(time.time() * 1000)}
        self.mqttc.publish(topic, json.dumps(payload), qos=1, retain=True)


async def main():
    mqttc = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2)  # paho-mqtt 2.x
    mqttc.tls_set()                       # use system CA bundle; configure client certs as needed
    mqttc.connect("broker.dmz.example.org", 8883)
    mqttc.loop_start()

    async with Client(url=ENDPOINT) as client:
        sub = await client.create_subscription(500, Handler(mqttc))  # 500 ms publishing interval
        nodes = [client.get_node(n) for n in NODES]
        await sub.subscribe_data_change(nodes)
        while True:
            await asyncio.sleep(1)


asyncio.run(main())
```

**Notes**

- Production gateways should add OPC UA security (message signing/encryption with certificates), reconnect logic, bad-quality propagation, a store-and-forward buffer, and structured logging.
- `paho-mqtt` 2.x requires the callback API version argument. Older 1.x versions use a different constructor, so behavior varies by library version.
- Using Sparkplug B instead of ad hoc JSON gives standardized birth/death messages and metrics definitions.

### Example 3: Reverse Proxy Hardening (nginx)

```nginx
# In http {} context
limit_req_zone $binary_remote_addr zone=hmi_login:10m rate=5r/m;

server {
    listen 443 ssl;                    # add "http2 on;" on nginx >= 1.25.1
    server_name scada.example.org;

    ssl_certificate     /etc/ssl/certs/scada.crt;
    ssl_certificate_key /etc/ssl/private/scada.key;
    ssl_protocols       TLSv1.2 TLSv1.3;

    add_header Strict-Transport-Security "max-age=31536000; includeSubDomains" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header Content-Security-Policy "default-src 'self'; connect-src 'self' wss://scada.example.org; frame-ancestors 'none'" always;

    location /login {
        limit_req zone=hmi_login burst=5 nodelay;
        proxy_pass http://10.30.0.10:8080;
    }

    location /ws {
        proxy_pass http://10.30.0.10:8080;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_set_header Host $host;
        proxy_read_timeout 3600s;      # keep long-lived WebSockets open
    }

    location / {
        proxy_pass http://10.30.0.10:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

Directive availability and defaults depend on the nginx version. Test configurations in a staging environment, and combine the proxy with a WAF and authentication (for example, an OIDC-aware proxy) rather than relying on header hardening alone.

### Example 4: Alarm Push Notification Flow

```mermaid
sequenceDiagram
    participant PLC as PLC
    participant SCADA as SCADA Alarm Server
    participant NOTIF as Notification Service
    participant PUSH as FCM / APNs
    participant PHONE as Operator Mobile App
    PLC->>SCADA: Tank1.Level HIGH-HIGH
    SCADA->>SCADA: Evaluate priority, shelving, suppression
    SCADA->>NOTIF: Alarm event (id, severity, tag)
    NOTIF->>PUSH: Send message to on-call topic
    PUSH->>PHONE: Push notification
    PHONE->>NOTIF: Open app, authenticate, fetch details
    PHONE->>SCADA: Acknowledge alarm (via DMZ gateway)
    SCADA->>NOTIF: Ack received, cancel escalation
```

**Sample FCM HTTP v1 message body**

```json
{
  "message": {
    "topic": "site-wtp-operators",
    "notification": {
      "title": "CRITICAL: Tank 1 Level HIGH-HIGH",
      "body": "Level 96.4% at 14:02:11. Tap to acknowledge."
    },
    "data": {
      "alarmId": "A-20261005-0042",
      "severity": "critical",
      "tag": "plant/line1/tank1/level"
    },
    "android": { "priority": "high" },
    "apns": {
      "headers": { "apns-priority": "10" },
      "payload": { "aps": { "sound": "default", "interruption-level": "time-sensitive" } }
    }
  }
}
```

The notification should carry minimal sensitive information, with details fetched after authentication. The `critical` interruption level on iOS requires a special entitlement from Apple, and delivery behavior varies by OS version and user settings.

### Deployment Models

| Model | Description | Advantages | Considerations |
| --- | --- | --- | --- |
| On-premises | Web servers and broker within the facility DMZ | Control over data and latency, no cloud dependency | Own patching and capacity management |
| Edge + local web | Edge node serves local HMI to site devices | Works offline from the internet | Limited hardware resources |
| Cloud-hosted | Data streamed to cloud services for visualization | Multi-site aggregation, scalability, analytics | Connectivity and latency, data governance, cost |
| Hybrid | Local operations on-prem, aggregated views and analytics in the cloud | Resilient and scalable | More integration complexity |
| Vendor SaaS | Managed web SCADA service | Reduced infrastructure work | Vendor dependence, compliance review |

**Containerization:** Packaging gateways, brokers, and web servers as containers supports repeatable deployments, rolling updates, and health checks. Real-time and safety functions remain on dedicated controllers.

### Performance and Scalability

- **Subscribe on demand:** Subscribe only to tags on the active screen, and release subscriptions on navigation.
- **Throttle rendering:** Batch updates and render with `requestAnimationFrame` so a burst of messages does not trigger repeated redraws.
- **Server-side aggregation:** Downsample trends (min/max/average buckets) before sending to clients.
- **Efficient payloads:** Use compact JSON, MessagePack, or Protocol Buffers for high-volume feeds.
- **Virtualized lists and tables:** Render only visible rows in alarm and event lists.
- **Horizontal scaling:** Run multiple web server instances behind a load balancer, with a shared message backplane (for example Redis pub/sub or the MQTT broker) so that all instances receive all updates. WebSockets require connection-aware load balancing.
- **Caching:** Cache static assets and screen definitions with a CDN or the browser cache (service worker).
- **Backpressure:** Drop or coalesce stale updates for slow clients instead of buffering without limit.

### Reliability and High Availability

If a single component has availability $A_s$, then $n$ independent redundant components in parallel provide:

$$A = 1 - (1 - A_s)^n$$

For example, two instances each with $A_s = 0.99$ give $A = 1 - 0.01^2 = 0.9999$. Real systems are limited by shared dependencies (network, power, identity provider), so independence is rarely perfect.

Design practices:

- Redundant web servers, brokers (clustered), and gateways.
- **Store-and-forward** at the edge so data is not lost during WAN outages.
- Health checks, watchdogs, and automatic failover.
- **Graceful degradation:** Show last-known values with age, mark quality as uncertain, and disable write actions when data is stale.
- Clock synchronization (NTP/PTP) so timestamps and event ordering are reliable.

### Standards and Guidelines

| Standard / Guide | Relevance |
| --- | --- |
| IEC 62443 | Security for industrial automation and control systems (zones, conduits, security levels) |
| NIST SP 800-82 | Guide to OT security |
| ISA-101 | HMI design philosophy and lifecycle |
| ISA-18.2 / IEC 62682 | Alarm management |
| IEC 62541 (OPC UA) | Interoperability and secure data modeling |
| MQTT (OASIS) and Sparkplug (Eclipse) | Messaging and industrial payload/state conventions |
| OWASP ASVS / Mobile Application Security Verification Standard | Web and mobile application security testing |
| WCAG | Accessibility of web interfaces |

### Testing and Validation

1. **Functional testing:** Tag binding, navigation, alarm acknowledgement, and permission checks across roles.
2. **Load testing:** Simulate hundreds of concurrent WebSocket clients and measure CPU, memory, and update latency. Tools such as k6 and Locust support WebSocket scenarios.
3. **Latency measurement:** Timestamp at the source and compare with browser receive time, with synchronized clocks.
4. **Failure injection:** Drop the broker, the gateway, or the WAN link and verify stale indicators, reconnect, and recovery.
5. **Security testing:** Penetration tests, dependency scans, TLS configuration checks, and mobile app analysis.
6. **Usability testing:** Evaluate with operators on real devices, including gloves, glare, and noisy environments.
7. **Acceptance testing:** Factory and site acceptance tests (FAT/SAT) that include remote-access scenarios.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Exposing the SCADA server directly to the internet | Compromise of the control system | DMZ, reverse proxy, VPN or zero-trust access |
| Treating the client as trusted | Unauthorized writes via modified requests | Server-side authorization and validation |
| Polling every tag at high rate | Network and server overload | Subscriptions, deadband, on-demand loading |
| No stale-data indication | Operators act on outdated values | Show quality and age, gray-out stale values |
| Mobile alarms as the only notification | Missed critical events | Redundant local annunciation, escalation, acknowledgement tracking |
| Desktop mimic shrunk onto a phone | Unusable UI, mis-taps | Purpose-built mobile views |
| Unmanaged mobile devices | Data leakage, malware | MDM/MAM, device compliance checks |
| Weak WebSocket idle handling | Dropped connections or resource leaks | Heartbeats, timeouts, reconnect logic |
| Ignoring clock drift | Misordered events and audit gaps | NTP/PTP synchronization |
| Using the web layer for control loops | Unsafe latency and jitter | Keep control and safety functions in PLCs and safety controllers |

### Role in Industry 4.0 and CPS

- **Unified Namespace (UNS):** An architecture in which a central broker holds the current state of all assets in a consistent topic hierarchy (for example enterprise/site/area/line/cell). Web and mobile clients subscribe to the same namespace used by MES, analytics, and other systems.
- **Digital twins:** Web visualizations can combine live data with 3D models and simulation results for operators and engineers.
- **Edge-to-cloud analytics:** Predictive maintenance and OEE dashboards consume the same streams that feed operator screens.
- **Augmented reality:** Mobile devices can overlay live tag values on equipment through camera views anchored by QR codes or markers.
- **Remote operations and collaboration:** Experts can review plant state and alarms from anywhere, subject to security policy.

### Design Checklist

1. Define use cases and roles (monitor, acknowledge, command, report, engineer).
2. Choose the architecture pattern (SPA + WebSocket, native app, PWA, or hybrid).
3. Place services in an industrial DMZ with outbound-initiated OT connections.
4. Select protocols: OPC UA toward the control side, MQTT/WebSocket/REST toward clients.
5. Implement identity (SSO, MFA), RBAC, and audit logging.
6. Design HMI screens following ISA-101 principles, with mobile-specific views.
7. Define alarm philosophy per ISA-18.2, including escalation and notification channels.
8. Plan performance (subscription management, deadband, aggregation) and high availability.
9. Test functionality, load, failure modes, and security before go-live.
10. Maintain: patching, certificate rotation, monitoring, and periodic security reviews.

**Key Points**

- Web and mobile SCADA deliver supervisory visibility and interaction through HTML5 browsers, PWAs, and native apps. The control logic stays in PLCs and the SCADA servers.
- Push-based transports (WebSocket, SSE, MQTT) with subscriptions and deadband are far more efficient than polling.
- Security is the dominant design driver: use an industrial DMZ, outbound-initiated connections, TLS, strong identity, RBAC, and audit trails (IEC 62443 and NIST SP 800-82 as references).
- Mobile design should focus on alarms, status, and context-aware workflows, with restricted and well-controlled write access.
- Notifications and remote access are conveniences that supplement, but do not replace, local annunciation, local HMIs, and safety systems.
- Product features and library behavior vary by version, so verify against current documentation and test in your own environment.

**Conclusion**

Web based and mobile SCADA turns the operator interface into a secure, device-independent service. Combining HTML5 front ends, push messaging, OPC UA and MQTT gateways, and a layered security architecture gives organizations remote visibility and faster response without exposing the control network. Success depends on disciplined zone design, sound HMI and alarm practices, and treating the web layer as supervisory rather than as a substitute for local control.

**Related Topics**

- OPC UA information modeling, security profiles, and PubSub
- MQTT Sparkplug B and Unified Namespace design
- ISA-101 high-performance HMI design
- ISA-18.2 alarm management and rationalization
- IEC 62443 zones, conduits, and security levels
- Industrial DMZ and Purdue Model network design
- Zero-trust and secure remote access for OT
- Edge computing and containerized industrial gateways
- Time-series historians and analytics dashboards
- Progressive Web Apps and offline-first design
- Augmented reality for maintenance and operations
- Digital twin visualization and integration