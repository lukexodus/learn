## Remote Access and Web Clients


### Foundations and Terminology

**SCADA (Supervisory Control and Data Acquisition)** is the software and network layer that supervises PLCs and RTUs. It provides data acquisition, an HMI (Human-Machine Interface), alarm management, trending, historian storage, and supervisory commands such as setpoint changes. Two related capabilities extend that layer beyond the control room:

- **Remote access** is any means by which a person or system outside the local control network (enterprise LAN, home, vendor site, cellular link) can view, operate, configure, or troubleshoot the control system.
- **Web client** is a browser-based or thin-client front end to the SCADA/HMI. Operators use it without installing a full runtime, usually over HTTPS and WebSocket.

Remote access increases availability of expertise and reduces travel, but it also creates the most common path by which attackers reach industrial assets. The core design problem is to deliver the needed visibility and control while preserving **safety, integrity, and availability** of the process.

**Key Points**

- Remote *visibility* (read-only) and remote *control* (write) carry very different risk and should be engineered as separate privilege tiers.
- A web client is a presentation technology, not a security boundary. Security comes from architecture (zones, conduits, gateways), authentication, authorization, and monitoring.
- PLCs, RTUs, and field devices should never be directly reachable from the Internet.
- Safety functions must never depend on a remote network path.

### Use Cases and Access Categories

| Category | Typical user | Typical privilege | Typical technology |
| --- | --- | --- | --- |
| Remote monitoring | Management, process engineers, on-call staff | Read-only | HTML5 web client, dashboards, mobile app |
| Remote operation | Operators at a centralized control center, on-call operators | Read + limited write (setpoints, start/stop, acknowledge alarms) | Web client or thin client with role-based control |
| Remote engineering | Controls engineers, integrators | Program/download, online edit, force | VPN + jump host to engineering workstation |
| Remote maintenance and vendor support | OEM and system integrator staff | Time-boxed, task-scoped | Privileged access gateway, recorded sessions |
| Remote diagnostics | Network and IT/OT teams | Read-only diagnostics | SNMP/syslog collectors, passive monitoring, diagnostic pages |
| Alarm notification | Maintenance, on-call | One-way notification, optional acknowledge | Email, SMS, push, paging |
| Unmanned remote sites | Central SCADA master | Polling/report-by-exception | Cellular, radio, satellite, leased line |

### Privilege Tiers and Role Model

A role-based access control (RBAC) matrix keeps remote capabilities narrow:

| Role | View screens | Acknowledge alarms | Change setpoints | Start/stop equipment | Edit PLC logic | Authentication |
| --- | --- | --- | --- | --- | --- | --- |
| Viewer | Yes | No | No | No | No | SSO + MFA |
| Operator | Yes | Yes | Within limits | Selected equipment | No | SSO + MFA |
| Supervisor | Yes | Yes | Wider limits | Yes | No | SSO + MFA, optional second approval |
| Engineer | Yes | Yes | Yes | Yes | Yes (via engineering workstation only) | MFA + jump host, change ticket |
| Vendor | Scoped | No | Scoped | No | Scoped | Time-boxed account, MFA, recorded session |
| Administrator | Admin only | N/A | N/A | N/A | N/A | Privileged access management, separate admin account |

### Reference Architecture

The accepted pattern follows the Purdue/ISA-95 reference model and the IEC 62443 concepts of **zones** (groups of assets with the same security requirements) and **conduits** (controlled communication paths between zones). A demilitarized zone between the enterprise and control networks (often called Level 3.5, the Industrial DMZ) hosts every service that remote users touch. Remote users never connect directly to control-zone assets.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 410" width="900" height="410" font-family="Arial, Helvetica, sans-serif">
<title>Secure Remote Access Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="900" height="410" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Secure Remote Access Reference Architecture (svg_diagram)</text>
<rect x="10" y="50" width="190" height="330" rx="8" fill="#fdecea" stroke="#c0392b" stroke-width="2" stroke-dasharray="6 4" />
<text x="105" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">Untrusted Network</text>
<rect x="270" y="50" width="270" height="330" rx="8" fill="#fff8e1" stroke="#f39c12" stroke-width="2" stroke-dasharray="6 4" />
<text x="405" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">Industrial DMZ (Level 3.5)</text>
<rect x="610" y="50" width="280" height="330" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" stroke-dasharray="6 4" />
<text x="750" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">Control Zone (Levels 0-3)</text>
<rect x="212" y="150" width="46" height="160" rx="4" fill="#d9d9d9" stroke="#444444" stroke-width="2" />
<text x="235" y="225" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">FW</text>
<text x="235" y="241" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">1</text>
<rect x="552" y="150" width="46" height="160" rx="4" fill="#d9d9d9" stroke="#444444" stroke-width="2" />
<text x="575" y="225" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">FW</text>
<text x="575" y="241" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">2</text>
<rect x="20" y="100" width="170" height="56" rx="6" fill="#ffffff" stroke="#c0392b" stroke-width="1.5" />
<text x="105" y="124" text-anchor="middle" font-size="12" fill="#222222">Operator Browser</text>
<text x="105" y="142" text-anchor="middle" font-size="11" fill="#555555">HTTPS (443)</text>
<rect x="20" y="190" width="170" height="56" rx="6" fill="#ffffff" stroke="#c0392b" stroke-width="1.5" />
<text x="105" y="214" text-anchor="middle" font-size="12" fill="#222222">Engineer Laptop</text>
<text x="105" y="232" text-anchor="middle" font-size="11" fill="#555555">VPN client + MFA</text>
<rect x="20" y="280" width="170" height="56" rx="6" fill="#ffffff" stroke="#c0392b" stroke-width="1.5" />
<text x="105" y="304" text-anchor="middle" font-size="12" fill="#222222">Vendor Support</text>
<text x="105" y="322" text-anchor="middle" font-size="11" fill="#555555">Approved, time-boxed</text>
<rect x="285" y="100" width="240" height="56" rx="6" fill="#ffffff" stroke="#f39c12" stroke-width="1.5" />
<text x="405" y="124" text-anchor="middle" font-size="12" fill="#222222">VPN Concentrator</text>
<text x="405" y="142" text-anchor="middle" font-size="11" fill="#555555">IPsec / TLS VPN + MFA</text>
<rect x="285" y="190" width="240" height="56" rx="6" fill="#ffffff" stroke="#f39c12" stroke-width="1.5" />
<text x="405" y="214" text-anchor="middle" font-size="12" fill="#222222">Reverse Proxy / WAF</text>
<text x="405" y="232" text-anchor="middle" font-size="11" fill="#555555">TLS termination, SSO, rate limits</text>
<rect x="285" y="280" width="240" height="56" rx="6" fill="#ffffff" stroke="#f39c12" stroke-width="1.5" />
<text x="405" y="304" text-anchor="middle" font-size="12" fill="#222222">Jump Host / RD Gateway</text>
<text x="405" y="322" text-anchor="middle" font-size="11" fill="#555555">Session recording, PAM</text>
<rect x="625" y="95" width="250" height="56" rx="6" fill="#ffffff" stroke="#2e7d32" stroke-width="1.5" />
<text x="750" y="119" text-anchor="middle" font-size="12" fill="#222222">SCADA / HMI Web Server</text>
<text x="750" y="137" text-anchor="middle" font-size="11" fill="#555555">Data-bound web clients</text>
<rect x="625" y="165" width="250" height="56" rx="6" fill="#ffffff" stroke="#2e7d32" stroke-width="1.5" />
<text x="750" y="189" text-anchor="middle" font-size="12" fill="#222222">Engineering Workstation</text>
<text x="750" y="207" text-anchor="middle" font-size="11" fill="#555555">PLC programming software</text>
<rect x="625" y="235" width="250" height="56" rx="6" fill="#ffffff" stroke="#2e7d32" stroke-width="1.5" />
<text x="750" y="259" text-anchor="middle" font-size="12" fill="#222222">Historian / OPC UA Server</text>
<text x="750" y="277" text-anchor="middle" font-size="11" fill="#555555">Tag data and alarms</text>
<rect x="625" y="305" width="250" height="56" rx="6" fill="#ffffff" stroke="#2e7d32" stroke-width="1.5" />
<text x="750" y="329" text-anchor="middle" font-size="12" fill="#222222">PLCs / RTUs</text>
<text x="750" y="347" text-anchor="middle" font-size="11" fill="#555555">Local E-stop and mode switch</text>
<line x1="190" y1="128" x2="285" y2="128" stroke="#333333" stroke-width="1.8" marker-end="url(#arrow)" />
<line x1="190" y1="218" x2="285" y2="218" stroke="#333333" stroke-width="1.8" marker-end="url(#arrow)" />
<line x1="190" y1="308" x2="285" y2="308" stroke="#333333" stroke-width="1.8" marker-end="url(#arrow)" />
<line x1="525" y1="218" x2="625" y2="123" stroke="#333333" stroke-width="1.8" marker-end="url(#arrow)" />
<line x1="525" y1="308" x2="625" y2="193" stroke="#333333" stroke-width="1.8" marker-end="url(#arrow)" />

<text x="450" y="398" text-anchor="middle" font-size="11" fill="`#444444`">Every flow terminates in the DMZ first. No direct Internet-to-control-zone path exists.</text>

</svg>

The sequence below shows a typical authenticated web client session through such an architecture:

```mermaid
sequenceDiagram
    autonumber
    participant U as Operator Browser
    participant RP as Reverse Proxy in DMZ
    participant IdP as Identity Provider with MFA
    participant WS as SCADA Web Server
    participant PLC as PLC via OPC UA or native protocol
    U->>RP: HTTPS GET /hmi
    RP->>IdP: Redirect for authentication
    IdP-->>U: MFA challenge
    U->>IdP: Credentials and second factor
    IdP-->>RP: Signed token or assertion
    RP->>WS: Proxied request with identity headers
    WS->>PLC: Subscribe to tags
    PLC-->>WS: Data change notifications
    WS-->>U: WebSocket updates to screen
    U->>WS: Setpoint write request
    WS->>WS: Check role, limits, confirmation
    WS->>PLC: Write command, audited
    PLC-->>WS: Accept or reject status
    WS-->>U: Result shown to operator
```

**Key Points**

- Inbound connections terminate at DMZ hosts. Control-zone hosts initiate or accept connections only from specific DMZ hosts on specific ports.
- Firewall rules are default-deny in both directions, with explicit allow rules for each conduit.
- Control-zone assets typically have no outbound Internet access.

### Web Client Technologies

#### Rendering Models

| Model | How it works | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Remote display (thin client) | A server runs the full HMI runtime. The client receives pixels and sends input (RDP, VNC, Citrix, HTML5 gateways to RDP). | Reuses existing screens without redesign. Full feature parity. | Higher bandwidth. Tied to Windows session licensing. Pixel streaming is sensitive to latency. |
| Native web HMI (client-side rendering) | The browser downloads HTML, CSS, JavaScript, and SVG. Live values arrive as small messages over WebSocket or HTTP. | Lightweight data traffic, responsive layout, works on tablets and phones, no plug-ins. | Screens often must be redesigned for the platform. Feature parity with desktop clients varies. |
| Embedded PLC web server | The controller or communication module serves standard diagnostic pages and optionally user-defined pages. | No extra server for simple needs. Useful for local diagnostics. | Limited performance, session count, and security features. Not intended for Internet exposure. |
| Mobile application | Native or hybrid app that talks to a gateway API. | Push alarms, device integration, offline caching. | Device management, app updates, and credential storage must be controlled. |

#### Web Technologies Involved

- **HTTP/HTTPS** delivers pages and REST API calls (tag read, alarm list, trend queries).
- **WebSocket** provides a persistent bidirectional channel that carries live tag updates with low overhead.
- **Server-Sent Events** is a lighter one-way alternative for push updates.
- **SVG and Canvas** draw process graphics (tanks, pipes, valves) that animate from tag values.
- **TLS** (version 1.2 minimum, 1.3 preferred) protects confidentiality and integrity. Certificates should be issued by an organizational certificate authority.
- **OAuth 2.0 / OpenID Connect / SAML** delegate login to an enterprise identity provider so MFA and account lifecycle are managed centrally.

#### Representative Platforms

The table lists representative examples. Capabilities, naming, and supported browsers change across product versions, so verify against current vendor documentation.

| Platform | Web/remote approach (representative) |
| --- | --- |
| Inductive Automation Ignition | Perspective module serves HTML5, responsive, mobile-capable web sessions. The Vision module uses a launched desktop client rather than a pure browser session. |
| Siemens WinCC (Unified, WebUX) | Browser access to runtime screens through HTML5/SVG-based web components. |
| Rockwell FactoryTalk | FactoryTalk View SE commonly uses terminal services/thin clients. FactoryTalk Optix includes a web presentation option. |
| AVEVA (InTouch, System Platform) | Access Anywhere provides HTML5 remote display of InTouch applications. |
| Beckhoff TwinCAT HMI | HTML5 web client served by a TwinCAT HMI server. |
| CODESYS WebVisu | HTML5 visualization served by the controller runtime. |
| Open-source examples | FUXA, Scada-LTS, Node-RED dashboards, and Grafana (for monitoring dashboards). Hardening and support are the integrator's responsibility. |

### Embedded PLC Web Servers

Many PLCs and Ethernet communication modules include an embedded web server for diagnostics (module status, diagnostic buffer, tag status) and sometimes for custom pages.

**Siemens S7-1200/S7-1500 example (behavior varies by firmware version and TIA Portal version).** The web server is enabled in the CPU properties. Secure deployments use HTTPS-only access and per-user access levels. User-defined pages are placed in a project folder, and TIA Portal generates data blocks that the CPU serves. Pages read tags with the `:="DB".Tag:` syntax and write them with `AWP_In_Variable` declarations plus form fields.

**Example**

```html
<!-- AWP_In_Variable Name='"WebData".Setpoint' -->
<!DOCTYPE html>
<html>
<head><meta charset="utf-8"><title>Tank 1</title></head>
<body>
  <h3>Tank 1</h3>
  <p>Level: :="WebData".Level: %</p>
  <form method="post">
    <input type="text" name='"WebData".Setpoint' value=':="WebData".Setpoint:'>
    <input type="submit" value="Apply">
  </form>
</body>
</html>
```

**Key Points**

- Embedded servers have limited processing capacity. Heavy page polling can increase PLC communication load and scan-related jitter. Behavior varies by CPU model [Inference: validate load impact on the specific hardware].
- A write-capable page bypasses the SCADA role model unless the controller applies its own authorization and range checks.
- If the embedded web server is not needed, disable it. Disable unused diagnostic pages on communication modules where the product allows.
- Never port-forward an embedded PLC web server to the Internet.

### Protocols and Ports Involved in Remote Access

| Protocol | Common port | Native security | Guidance |
| --- | --- | --- | --- |
| HTTPS | 443/TCP | TLS | Preferred transport for web clients. |
| HTTP | 80/TCP | None | Redirect to HTTPS only. |
| RDP | 3389/TCP (UDP optional) | TLS, Network Level Authentication | Expose only through an RD Gateway or jump host. |
| VNC | 5900/TCP | Weak or optional | Tunnel through VPN or SSH if unavoidable. |
| SSH | 22/TCP | Strong | Key-based auth to bastion hosts. |
| OPC UA binary | 4840/TCP (`opc.tcp`) | Built-in: None, Sign, SignAndEncrypt | Use SignAndEncrypt with a modern policy such as Basic256Sha256 or Aes128_Sha256_RsaOaep. |
| OPC Classic (DCOM) | 135/TCP plus dynamic ports | Windows DCOM | Hard to firewall. Avoid across zones, or use a tunneling/UA wrapper. |
| MQTT | 1883 plain, 8883 TLS | TLS optional | TLS with client certificates, outbound-only from sites. |
| Modbus/TCP | 502/TCP | None | Never remote-exposed. Zone-internal only. |
| EtherNet/IP (CIP) | 44818/TCP+UDP, 2222/UDP | CIP Security optional | Keep inside control zone. |
| S7comm / S7comm-plus | 102/TCP | Varies by CPU and firmware | Keep inside control zone. |
| DNP3 | 20000 | Secure Authentication optional | Use over VPN or secured links. |
| IEC 60870-5-104 | 2404/TCP | IEC 62351 optional | Use over VPN or secured links. |

**Key Points**

- Most industrial fieldbus and controller protocols were designed for trusted networks and lack authentication or encryption. They must stay inside protected zones.
- Remote users should reach *applications* (web HMI, gateway, jump host), not *controller protocols*.

### Secure Connectivity Methods

| Method | Description | Strengths | Cautions |
| --- | --- | --- | --- |
| Site-to-site VPN | Encrypted tunnel (IPsec) between sites or between a remote site router and the central firewall. | Always-on, transparent to SCADA master polling. | Compromise of one site can expose others if routing is not restricted. |
| Client (remote-access) VPN | User-initiated TLS or IPsec tunnel to a VPN concentrator in the DMZ. | Standard, MFA-capable. | Land VPN users in a restricted segment, not on the control network. |
| Reverse proxy to web HMI | HTTPS from user to a proxy in the DMZ, which forwards to the internal web server. | No VPN client needed, supports SSO. | Proxy and web server must be patched and hardened. WebSocket timeouts must be tuned. |
| Jump host / RD Gateway | A hardened host in the DMZ brokers sessions to specific internal hosts. | Central logging, session recording, no direct routing. | Must be monitored. Avoid shared accounts. |
| Cloud-brokered secure remote access | An agent in the site makes an outbound connection to a broker. Users connect to the broker. | No inbound firewall openings. Often includes approval workflow and recording. | Introduces a third-party trust dependency. Review contractual and architectural controls. |
| Cellular with private APN | A cellular router connects remote sites to the operator's private network. | Avoids public IP exposure. | Still apply VPN and firewall. Plan data costs. |
| Unidirectional gateway (data diode) | Hardware-enforced one-way data flow to a replica server. | Strongest guarantee for monitoring-only access. | No remote control. Needs replication of tags and history. |
| Direct port forwarding | Public IP forwarded to HMI/PLC. | None that justify the risk. | **Prohibited.** Internet scanners such as Shodan and Censys index exposed industrial devices. |

### Security Standards and Zoning

- **IEC 62443** is the industrial automation security series. Part 3-2 covers zone and conduit risk assessment. Part 3-3 specifies system security requirements, including identification and authentication, use control, and access via untrusted networks (SR 1.13). Part 2-1 covers the asset owner's security program.
- **NIST SP 800-82 Rev. 3** is the NIST guide to Operational Technology (OT) security. It addresses remote access architecture, segmentation, and monitoring.
- **NERC CIP-005** (for entities covered by NERC CIP) requires Interactive Remote Access to go through an Intermediate System, with encryption terminating at the Intermediate System and multi-factor authentication.
- **Purdue model** assigns assets to levels (0 field devices, 1 controllers, 2 supervisory/HMI, 3 site operations, 3.5 DMZ, 4-5 enterprise). Remote access services belong in Level 3.5.

[Inference] Applicability of specific regulatory requirements depends on sector and jurisdiction. Confirm obligations with compliance staff.

### Authentication, Authorization, and Accounting

**Authentication**

- Integrate with enterprise directory/SSO (LDAP, SAML, OpenID Connect). Enforce MFA for all remote sessions.
- Use separate accounts for administrative and operational duties. Avoid shared and default accounts.
- Prefer certificate-based authentication for machine-to-machine links such as OPC UA, MQTT clients, and VPN devices.

**Authorization**

- Map directory groups to SCADA roles (see the RBAC matrix above).
- Restrict write privileges by area, equipment, and value range. Add confirmation dialogs for high-consequence commands, and a second-person approval for critical ones.
- Time-box vendor and engineering privileges.

**Accounting (audit)**

- Log who connected, from where, when, which screens were opened, and which tags were written, with old and new values.
- Forward logs to a central collector (syslog/SIEM) outside the SCADA servers so they cannot be altered locally.
- In regulated industries, electronic records and signatures may need to satisfy rules such as 21 CFR Part 11 [Inference: applicability depends on the industry and product].

### Reverse Proxy Configuration for a Web HMI

This sample terminates TLS in the DMZ, rate-limits the login path, and supports WebSocket upgrades to an internal SCADA web server. Directive availability and syntax vary by nginx version, and the `http2 on;` form requires nginx 1.25.1 or later.

**Example**

```nginx
# /etc/nginx/conf.d/scada-web.conf
map $http_upgrade $connection_upgrade {
    default upgrade;
    ''      close;
}

limit_req_zone $binary_remote_addr zone=login:10m rate=5r/m;

server {
    listen 80;
    server_name scada-web.example.com;
    return 301 https://$host$request_uri;
}

server {
    listen 443 ssl;
    http2 on;
    server_name scada-web.example.com;

    ssl_certificate     /etc/nginx/tls/fullchain.pem;
    ssl_certificate_key /etc/nginx/tls/privkey.pem;
    ssl_protocols       TLSv1.2 TLSv1.3;
    ssl_prefer_server_ciphers off;
    ssl_session_timeout 1h;

    # Optional: require client certificates for managed devices (mutual TLS)
    # ssl_verify_client on;
    # ssl_client_certificate /etc/nginx/tls/device-ca.pem;

    add_header Strict-Transport-Security "max-age=31536000" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header X-Frame-Options "SAMEORIGIN" always;
    add_header Content-Security-Policy "default-src 'self'; connect-src 'self' wss://scada-web.example.com" always;

    location /login {
        limit_req zone=login burst=5 nodelay;
        proxy_pass http://10.40.0.10:8088;
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-For $remote_addr;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

    location / {
        proxy_pass http://10.40.0.10:8088;
        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-For $remote_addr;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection $connection_upgrade;
        proxy_read_timeout 3600s;
        proxy_send_timeout 3600s;
    }
}
```

**Key Points**

- Without the `Upgrade` and `Connection` headers, WebSocket connections fail or fall back to polling.
- Short proxy timeouts drop idle WebSocket sessions. Match them to the HMI keep-alive interval.
- The Content-Security-Policy value may need adjustment for the HMI's own scripts and fonts.

### Firewall Policy for the Conduits

The following nftables sketch shows default-deny forwarding between an untrusted-side interface, the DMZ, and the control zone. Interface names and addresses are examples.

**Example**



```
table inet ot_fw {
  chain forward {
    type filter hook forward priority 0; policy drop;

    ct state established,related accept
    ct state invalid drop

    # Remote/enterprise -> DMZ services
    iifname "ext0" oifname "dmz0" ip daddr 10.30.0.20 tcp dport 443 accept   # reverse proxy
    iifname "ext0" oifname "dmz0" ip daddr 10.30.0.10 tcp dport 443 accept   # RD Gateway / VPN portal

    # DMZ -> control zone (explicit pairs only)
    iifname "dmz0" oifname "ot0" ip saddr 10.30.0.20 ip daddr 10.40.0.10 tcp dport 8088 accept   # proxy -> web HMI
    iifname "dmz0" oifname "ot0" ip saddr 10.30.0.10 ip daddr 10.40.0.50 tcp dport 3389 accept   # jump host -> engineering WS

    # Control zone must not initiate to the Internet
    iifname "ot0" oifname "ext0" counter log prefix "OT-TO-EXT-DROP " drop
  }
}
```

Behavior varies by platform and ruleset ordering. Test rules in a lab and keep a documented rollback plan.

### Custom Read-Only Web Gateway for OPC UA Data

When a vendor web client is not available, an integrator can build a small gateway that subscribes to tags on an OPC UA server over a secured channel and publishes them to browsers through WebSocket. This sketch is read-only by design. Writes would need separate authenticated endpoints with role checks, range limits, and audit logging.

**Example**

```python
# gateway.py  (requires: pip install fastapi uvicorn asyncua)
import asyncio, json
from datetime import datetime, timezone
from contextlib import asynccontextmanager
from fastapi import FastAPI, WebSocket, WebSocketDisconnect
from asyncua import Client

OPC_URL = "opc.tcp://10.40.0.20:4840"
TAGS = {
    'ns=3;s="Tank1"."Level"':   "tank_level",
    'ns=3;s="Pump1"."Running"': "pump_run",
}

queue: asyncio.Queue = asyncio.Queue()
latest: dict = {}
clients: set = set()


class Handler:
    def datachange_notification(self, node, val, data):
        name = TAGS.get(node.nodeid.to_string())
        if name is not None:
            queue.put_nowait({
                "tag": name,
                "value": val,
                "ts": datetime.now(timezone.utc).isoformat(),
            })


async def opc_task():
    client = Client(OPC_URL)
    await client.set_security_string(
        "Basic256Sha256,SignAndEncrypt,"
        "certs/client_cert.der,certs/client_key.pem,certs/server_cert.der"
    )
    client.set_user("webgw_ro")          # read-only account on the OPC UA server
    client.set_password("load-from-secret-store")
    async with client:
        nodes = [client.get_node(nid) for nid in TAGS]
        sub = await client.create_subscription(500, Handler())  # 500 ms publishing interval
        await sub.subscribe_data_change(nodes)
        await asyncio.Event().wait()


async def broadcaster():
    while True:
        msg = await queue.get()
        latest[msg["tag"]] = msg
        for ws in list(clients):
            try:
                await ws.send_text(json.dumps(msg))
            except Exception:
                clients.discard(ws)


def verify_session(ws: WebSocket) -> bool:
    # Placeholder: validate the session cookie or token issued after SSO + MFA.
    return ws.cookies.get("session") is not None


@asynccontextmanager
async def lifespan(app: FastAPI):
    tasks = [asyncio.create_task(opc_task()), asyncio.create_task(broadcaster())]
    yield
    for t in tasks:
        t.cancel()


app = FastAPI(lifespan=lifespan)


@app.websocket("/ws")
async def ws_endpoint(ws: WebSocket):
    if not verify_session(ws):
        await ws.close(code=4401)
        return
    await ws.accept()
    clients.add(ws)
    try:
        for m in latest.values():           # send current snapshot on connect
            await ws.send_text(json.dumps(m))
        while True:
            await ws.receive_text()         # ignore inbound messages (read-only)
    except WebSocketDisconnect:
        clients.discard(ws)
```

Browser side:

```html
\<div\>Tank level: <span id="tank_level">--</span> %\</div\>
\<div\>Pump running: <span id="pump_run">--</span>\</div\>
\<div\>Link: <span id="link">connecting</span>\</div\>
\<script\>
(function connect() {
  const link = document.getElementById("link");
  const ws = new WebSocket("wss://" + location.host + "/ws");
  ws.onopen = () => { link.textContent = "online"; };
  ws.onmessage = (ev) => {
    const m = JSON.parse(ev.data);
    const el = document.getElementById(m.tag);
    if (el) el.textContent = (typeof m.value === "number") ? m.value.toFixed(1) : String(m.value);
  };
  ws.onclose = () => {
    link.textContent = "offline - values are stale";
    setTimeout(connect, 2000);
  };
})();
\</script\>
```

**Key Points**

- Always show the link/data-quality state. A frozen number that looks live is a safety hazard.
- The `asyncua` API and security-string format can change between library versions, so check the version in use.
- Credentials and private keys belong in a secret store, not in source code.

### Remote Engineering and Maintenance Access

Remote engineering (online edits, downloads, forcing) is higher risk than monitoring because it changes control logic.

**Recommended pattern**

1. The engineer connects through VPN with MFA to the DMZ.
2. The engineer opens a recorded session to a **managed engineering workstation** (jump host to the workstation) instead of running programming software on a personal laptop that routes directly to controllers.
3. A change ticket references the controller, scope, and window. A backup of the current program is taken and stored before changes.
4. The online change is performed, compared against the baseline, and tested.
5. The session closes, and the account or privilege expires.

**Controller-side protections**

- Use the controller's access protection (password-protected access levels on Siemens S7-1500, CIP Security and source protection on supported Rockwell platforms, and similar features on other brands). Feature names and availability vary by vendor and firmware.
- Keep the physical **mode selector** (for example RUN/REM/PROG on many Allen-Bradley controllers, or RUN/STOP on many Siemens CPUs) in the RUN position during normal operation. Remote program changes then require a deliberate on-site action in many configurations.
- Disable unused services (embedded web server, FTP, SNMP) on controllers and communication modules.

The workflow for third-party access follows an approval path:

```mermaid
flowchart TD
    A[Vendor requests access] --> B{Approved by plant owner?}
    B -- No --> X[Request denied and logged]
    B -- Yes --> C[Time-boxed account enabled]
    C --> D[MFA login to access gateway]
    D --> E[Recorded session via jump host]
    E --> F{Task complete or timer expired?}
    F -- No --> E
    F -- Yes --> G[Account disabled and session archived]
    G --> H[Post-work review and change record]
```

### Remote Sites: Cellular, Radio, and Satellite

Unmanned sites (pump stations, wellheads, substations) connect PLCs or RTUs to a central SCADA master.

- **Private APN plus VPN:** a cellular router on a private APN carries the traffic, and an IPsec or TLS tunnel adds encryption and authentication.
- **Report by exception:** DNP3 unsolicited responses, IEC 60870-5-104 spontaneous transmission, and MQTT publish-on-change reduce data volume compared with fixed-rate polling.
- **Store-and-forward:** local buffering in the RTU or edge gateway preserves history during link outages.
- **Local autonomy:** the site PLC must run safely and autonomously without the link. Link loss must produce a defined, safe behavior.
- **Radio and satellite:** account for higher latency and lower bandwidth. Tune poll rates and timeouts accordingly.
- **Legacy dial-up modems:** if still present, restrict with call-back, authentication, and a plan to retire them.
- **Router hardening:** change default credentials, disable unused services, use unique certificates per site, and restrict routing so a compromised site cannot reach other sites.

### Cloud and IIoT Connectivity

A different remote-access pattern pushes data outward rather than letting users reach inward:

- An **edge gateway** in the DMZ or control zone reads PLC data (via OPC UA, Modbus, or vendor protocols) and publishes it to a broker or cloud service over an **outbound-only**, TLS-protected connection (for example MQTT, optionally using the Sparkplug B payload convention).
- Dashboards in the cloud or enterprise network consume the published data. No inbound path to the PLC exists.
- Commands, if allowed, flow back through a controlled, authenticated, audited channel that the PLC validates.

**Key Points**

- Outbound-only designs remove inbound firewall openings but concentrate trust in the broker and identity configuration.
- Data classification and contractual controls matter when process data leaves the site.

### Bandwidth and Latency Engineering

**Bandwidth estimate for data-bound web clients**

$$B \approx 8 \cdot N_c \cdot N_t \cdot f \cdot S$$

where $B$ is the required bit rate in bit/s, $N_c$ is the number of concurrent clients, $N_t$ is the number of tags displayed per client, $f$ is the average number of updates per second per tag, and $S$ is the average bytes per update including protocol overhead. With exception-based updates, only a fraction $r$ of tags change in a given interval, so:

$$B' = r \cdot B$$

**Example**

For $N_c = 10$ clients, $N_t = 200$ tags, $f = 1$ update/s, and $S = 40$ bytes:

$$B = 8 \cdot 10 \cdot 200 \cdot 1 \cdot 40 = 640000 \text{ bit/s} = 640 \text{ kbit/s}$$

If only $r = 0.3$ of values change each second, $B' = 192$ kbit/s. [Inference: real overhead depends on the platform's message format, compression, and TLS framing. Measure in the actual deployment.]

**Latency budget for a remote operator action**

$$T_{op} = T_{input} + T_{RTT} + T_{server} + T_{PLC} + T_{render}$$

where $T_{RTT}$ is the network round-trip time, $T_{server}$ is the web server processing time, $T_{PLC}$ is the controller's communication and scan contribution, and $T_{render}$ is the browser redraw time. Remote operation is suited to supervisory actions (setpoints, start/stop requests). **Closed-loop control and interlocks belong in the PLC** and must not depend on the web path.

**Performance practices**

- Subscribe only to tags on the visible screen, and unsubscribe when the screen changes.
- Use update rates matched to the process (typically hundreds of milliseconds to seconds for supervisory displays).
- Prefer vector graphics (SVG) over large bitmaps. Enable gzip/Brotli for static assets.
- Paginate and aggregate historian queries instead of requesting raw high-frequency data for long ranges.
- Cap concurrent sessions to what the server and license support.
- Over VPN, an inappropriate MTU can cause fragmentation and stalls. Values such as 1350-1400 are commonly used for tunnels, but verify for the link.

### Operational Safety and Command Integrity

Remote capability must be constrained by process logic that lives in the PLC. The pattern below uses a **request/acknowledge handshake** with validation, a **local/remote permissive**, and a **heartbeat watchdog**. This IEC 61131-3 Structured Text sketch is illustrative, and the safe fallback action is process-specific.

**Example**

```pascal
PROGRAM Remote_Command_Gate
VAR_INPUT
    Remote_Permissive : BOOL;   // TRUE only when selector is in REMOTE and no lockout is active
    HB_In             : BOOL;   // toggled about once per second by the web gateway
    Req_Strobe        : BOOL;   // set by the gateway to request a change
    Req_SP            : REAL;   // requested setpoint
END_VAR
VAR_OUTPUT
    Active_SP  : REAL := 50.0;  // setpoint used by the control loop
    Req_Status : INT;           // 0 idle, 1 local mode, 2 comm lost, 3 out of range, 4 step too large, 100 accepted
END_VAR
VAR
    rtReq     : R_TRIG;
    tonHB     : TON;
    HB_Prev   : BOOL;
    Comm_OK   : BOOL;
    SP_Min    : REAL := 20.0;
    SP_Max    : REAL := 80.0;
    Max_Step  : REAL := 10.0;   // largest allowed change per request
    Safe_SP   : REAL := 50.0;   // fallback if remote link is lost (process-dependent)
END_VAR

// Heartbeat watchdog: timer runs while the heartbeat is NOT changing
tonHB(IN := (HB_In = HB_Prev), PT := T#5S);
HB_Prev := HB_In;
Comm_OK := NOT tonHB.Q;

// Evaluate each new request once
rtReq(CLK := Req_Strobe);
IF rtReq.Q THEN
    IF NOT Remote_Permissive THEN
        Req_Status := 1;
    ELSIF NOT Comm_OK THEN
        Req_Status := 2;
    ELSIF (Req_SP < SP_Min) OR (Req_SP > SP_Max) THEN
        Req_Status := 3;
    ELSIF ABS(Req_SP - Active_SP) > Max_Step THEN
        Req_Status := 4;
    ELSE
        Active_SP  := Req_SP;
        Req_Status := 100;
    END_IF;
END_IF;

// Fail-safe on loss of remote link
IF NOT Comm_OK THEN
    Active_SP := Safe_SP;
END_IF;
END_PROGRAM
```

**Safety Principles**

- Emergency stops, safety interlocks, and safety-rated functions (for example SIL-rated safety PLC logic) are hardwired or run on a safety controller. They never depend on the remote network.
- A local/remote selector at the equipment gives the on-site person final authority. Lockout/tagout procedures must remain effective for remotely commanded equipment.
- Remote commands that could injure people on site (starting rotating equipment, opening valves, energizing circuits) need additional interlocks such as local confirmation, audible/visual warnings, or a prohibition on remote start.
- The PLC re-validates every remote value. The web client's input checks are a convenience, not a control.
- Define the behavior on session loss: hold last value, revert to a safe value, or stop. Document and test it.

### High Availability and Resilience

- Deploy redundant web servers and gateways behind a load balancer with health checks. Use session persistence (sticky sessions) if the HMI platform requires it.
- Use redundant VPN concentrators and dual WAN links for critical sites.
- Replicate historian and alarm data to the DMZ or enterprise network for monitoring without loading the control zone.
- Keep a **local control** capability at each plant (local HMI, panel, or control room) so operations continue if all remote paths fail.
- Test failover and disaster recovery, including restoration of the remote access infrastructure itself.
- Keep time synchronized (NTP). TLS, Kerberos, certificate validity, and audit log correlation all depend on correct clocks.

### Monitoring and Logging

| Source | What to capture | Typical use |
| --- | --- | --- |
| VPN / gateway | Logins, source IPs, session duration, failed attempts | Detect off-hours or geographically unusual access |
| Jump host | Session recordings, commands, file transfers | Forensics and vendor oversight |
| Reverse proxy / WAF | Requests, status codes, blocked patterns | Detect scanning and attacks |
| SCADA/HMI audit trail | Logins, screen access, setpoint and command changes with old/new values | Operational accountability |
| PLC diagnostics | Program downloads, mode changes, access-level changes | Detect unauthorized logic changes |
| OT network monitoring | Passive traffic analysis, new devices, new protocol flows | Detect lateral movement or unexpected connections |

Send logs to a central collector, alert on privileged logins, failed-login bursts, new source networks, access outside maintenance windows, and PLC mode changes. Define an incident response procedure that includes the ability to disable remote access quickly (a "kill switch" at the DMZ firewall or gateway).

### Threats and Mitigations

| Threat | Example | Mitigations |
| --- | --- | --- |
| Internet-exposed HMI or remote desktop | Port-forwarded VNC or RDP discovered by scanners | Remove exposure, require VPN/gateway, scan external attack surface regularly |
| Stolen or reused credentials | Credential stuffing against a VPN or web portal | MFA, rate limiting, lockout, unique accounts, monitoring |
| Persistent vendor access | Always-on vendor tunnel left enabled | Time-boxed, approved sessions, recording, periodic review |
| Weak remote-access software | Consumer remote desktop tools installed on HMI computers | Application allow-listing, centrally managed remote access only |
| Unpatched web server | Known vulnerabilities in HMI web component or proxy | Patch management, vendor advisories, WAF, minimal exposure |
| Web application flaws | Cross-site scripting or cross-site request forgery in custom pages | Input/output encoding, CSRF tokens, Content-Security-Policy, code review |
| Man-in-the-middle | Interception on untrusted networks | TLS 1.2+/1.3, HSTS, certificate validation, mutual TLS for managed devices |
| Session hijacking | Stolen session cookie | Secure/HttpOnly/SameSite cookies, short sessions, re-authentication for critical writes |
| Malicious or mistaken remote command | Out-of-range setpoint, unsafe start | PLC-side validation, interlocks, role limits, confirmation workflow |
| Lateral movement | Compromised enterprise PC reaches PLCs | Segmentation, DMZ, default-deny firewalls, no direct enterprise-to-control routing |

Public incident reporting on a 2021 water treatment plant intrusion in Oldsmar, Florida indicated that remote desktop software on an operator workstation was used to access the HMI and attempt to alter a chemical setpoint. The case is often cited to illustrate the risks of unmanaged remote access software, shared credentials, and the absence of PLC-side limits. [Inference: details of individual incidents differ across public sources.]

### Verification and Testing

**Pre-production checklist**

1. External scan confirms only intended ports (typically 443) are reachable on the DMZ.
2. TLS configuration test (for example with `testssl.sh`) shows only TLS 1.2/1.3, valid certificate chain, and HSTS.
3. Authentication test confirms MFA is enforced and lockout/rate limiting functions.
4. Role tests confirm that each role can do only what the RBAC matrix allows, including attempted out-of-range writes.
5. Session timeout and idle logout work on web client and jump host.
6. Audit trail records both successful and denied actions, and logs arrive at the central collector.
7. Failover test of proxy, gateway, and VPN passes without loss of local control.
8. Link-loss test confirms the heartbeat watchdog and defined fail-safe behavior.
9. Rollback test: disable remote access at the DMZ firewall and confirm local operation continues.

**Example**

```bash
nmap -Pn -p 80,102,443,502,3389,5900,44818 scada-web.example.com
```

**Output** (illustrative, expected for a correctly exposed DMZ proxy)



```
PORT      STATE    SERVICE
80/tcp    open     http          (redirect to HTTPS only)
102/tcp   filtered iso-tsap
443/tcp   open     https
502/tcp   filtered mbap
3389/tcp  filtered ms-wbt-server
5900/tcp  filtered vnc
44818/tcp filtered EtherNetIP-2
```

Only run scans against systems you are authorized to test, and schedule scans on live OT networks carefully because some legacy devices respond poorly to scanning.

### Troubleshooting

| Symptom | Likely cause | Resolution |
| --- | --- | --- |
| Web screens load but values never update | WebSocket blocked or not upgraded by proxy or firewall | Add `Upgrade`/`Connection` proxy headers, allow long-lived connections, check SSL inspection devices |
| Sessions drop every 60 seconds | Idle timeout on proxy, load balancer, or firewall | Raise timeouts, enable HMI keep-alive messages |
| Browser certificate warning | Self-signed or untrusted certificate, name mismatch | Issue certificate from organizational CA, match the DNS name, distribute the CA to clients |
| Slow or "jumpy" screens over VPN | High latency, MTU fragmentation, oversized screens | Lower MTU, reduce update rate and tag count, simplify graphics |
| "Too many clients" or license errors | Concurrent client limit reached | Review licensing, enforce idle logout, add capacity |
| Login loops after SSO | Cookie domain, redirect URI, or clock skew mismatch | Fix identity provider settings, check NTP |
| OPC UA connection refused | Certificate not trusted on server or client, wrong security policy | Exchange and trust certificates, align security mode and policy |
| Remote writes rejected | PLC validation, local mode, or heartbeat failure | Check permissive, range limits, and watchdog status codes |
| Remote site intermittently offline | Cellular signal, APN or VPN rekey issues | Check signal and router logs, adjust keepalive, review link redundancy |

### Best Practices Summary

- Place all remote access services in an industrial DMZ and enforce default-deny firewall policy.
- Require MFA, individual accounts, and role-based, least-privilege authorization.
- Separate read-only monitoring from control capability, and keep engineering access on managed workstations behind a jump host.
- Terminate TLS with valid certificates, use TLS 1.2 or later, and secure OPC UA with SignAndEncrypt.
- Validate every remote command in the PLC, and design explicit behavior for link loss.
- Keep safety functions local and independent of remote networks.
- Log, monitor, and periodically review all remote access, and maintain an emergency means to disable it.
- Disable unused PLC and module services, including embedded web servers.
- Patch web servers, gateways, and VPN appliances, and track vendor security advisories.
- Test failover, rollback, and incident response procedures regularly.

**Related Topics**

- HTML5 HMI Design and Responsive Process Graphics
- OPC UA Security Model and Certificate Management
- IEC 62443 Zones and Conduits Risk Assessment
- Industrial DMZ Design and Purdue Model Segmentation
- Privileged Access Management and Session Recording for OT
- Mobile SCADA and Alarm Notification Systems
- MQTT and Sparkplug B for Edge-to-Cloud Data Flow
- Cellular and Radio Telemetry for Remote Sites
- DNP3 Secure Authentication and IEC 62351
- OT Network Monitoring and Intrusion Detection
- Change Management and PLC Program Version Control