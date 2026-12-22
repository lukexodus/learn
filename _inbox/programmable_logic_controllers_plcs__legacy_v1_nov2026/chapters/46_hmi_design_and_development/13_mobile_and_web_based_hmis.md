## Mobile and Web Based HMIs


### Overview

A **web-based HMI** is an operator interface delivered to a standard web browser over HTTP/HTTPS (and usually WebSockets), where the application logic and tag connectivity run on a server and the client renders the display using HTML, CSS, and JavaScript. A **mobile HMI** is an operator interface delivered to a smartphone or tablet, either through a browser, a **Progressive Web App (PWA)**, or a **native/hybrid app** installed on the device. Both approaches extend the reach of the HMI beyond fixed operator panels and control-room workstations.

Several related terms are used throughout this reference:

- **Thin client**: a client that performs little processing and relies on a server for logic and data. A browser-based HMI is a thin client.
- **Thick (fat) client**: an installed desktop application that runs significant logic locally, as in classic installed HMI runtimes.
- **HTML5**: the web standard that enables vector graphics (SVG, Canvas), WebSockets, and responsive layouts without browser plug-ins.
- **WebSocket**: a persistent, bidirectional connection between browser and server, used to push live tag updates to the client.
- **Responsive design**: a layout approach that adapts to different screen sizes and orientations.
- **PWA**: a web application that can be installed to a device home screen and can cache resources for limited offline behavior.
- **BYOD (Bring Your Own Device)**: use of personally owned devices for work access.
- **MDM (Mobile Device Management)**: software that enforces configuration and security policy on managed mobile devices.

**Key Points**

- A web or mobile HMI extends *visibility and convenience*, but it expands the **attack surface** and introduces variable network quality. Security, role-based permissions, and clear scope of remote control must be designed in from the start.
- Mobile and remote clients are commonly deployed as **view-only or limited-control** interfaces, while fixed control-room stations keep full operating authority. The right scope is a site risk decision.
- Mobile and web HMIs are not safety functions. Emergency stops, safety interlocks, and protective logic must be implemented in safety-rated hardware and logic, independent of any remote client.
- Controller-side validation, interlocks, and mode checks must remain authoritative, because remote clients can send values from untrusted networks and devices.
- Feature names, supported browsers, licensing models, and configuration procedures vary by vendor and software version. Verify against the documentation of the platform in use.

### Why Use Web and Mobile HMIs

| Driver | Explanation |
| --- | --- |
| Reduced client deployment effort | Updates are made on the server, and clients load the current version when they connect |
| Cross-platform access | Windows, macOS, Linux, iOS, and Android clients can use the same application via a browser |
| Remote monitoring | Supervisors, engineers, and on-call staff can check status without traveling to site |
| Field mobility | Technicians can view data and diagnostics next to the equipment, and operators can roam |
| Reduced hardware cost | Standard tablets or browsers can replace dedicated client workstations in some roles |
| Faster rollout of changes | A central change reaches all clients without individual installation |
| Integration with enterprise dashboards | Web technology integrates with reporting, MES, and analytics portals |
| Support and commissioning | Vendors and integrators can assist remotely under controlled access |

### Architecture Models

Several architectures are used, and they differ in where logic runs and how the client connects.

```mermaid
flowchart LR
    subgraph Field["Control Network"]
        PLC["PLC / Controllers"]
        SRV["HMI Server / Gateway: tags, alarms, history, security"]
    end
    subgraph DMZ["DMZ"]
        PROXY["Reverse Proxy / Web Gateway: TLS, authentication"]
    end
    subgraph Clients["Clients"]
        BR["Browser Client"]
        PWA["PWA"]
        APP["Native / Hybrid App"]
    end
    PLC <--> SRV
    SRV <--> PROXY
    PROXY <--> BR
    PROXY <--> PWA
    PROXY <--> APP
```

| Model | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Server-rendered web HMI (HTML5) | Screens are built once on the server and served to any browser as HTML/JS | No client install, central updates, cross-platform | Requires reliable connection, and browser capability affects rendering |
| Remote desktop/screen sharing | Client sees a remote session of an installed HMI (for example, RDP, VNC, or vendor remote tools) | Reuses existing HMI project unchanged | Heavier bandwidth, touch ergonomics are poor on small screens, and full desktop exposure increases risk |
| Web client for an existing HMI runtime | Vendor provides a browser or app client that connects to a runtime | Reuses engineering of the existing project | Feature subset compared with the full client in many products |
| Native/hybrid mobile app | Installed app connects to a server API | Device features (camera, push notifications, biometrics), better offline handling | Per-platform development, app store or MDM distribution, and update management |
| PWA | Web app installable on the home screen with cached resources | Cross-platform, near-native feel, and no store dependency | Browser and OS limits on background activity and offline behavior |
| Dashboard/read-only portal | Web dashboards pull data from historians, databases, or APIs | Safe for broad audiences, and scales well | Not an operating interface, and data may be delayed |

**Key Points**

- Prefer an architecture in which clients **never connect directly to controllers**. Clients talk to an HMI server or gateway, which enforces authentication, authorization, and rate limiting.
- Where remote desktop is used, treat it as a legacy-compatibility option and apply strict access controls, because it exposes a full session rather than a narrow application.

### Communication Technologies

| Technology | Role | Notes |
| --- | --- | --- |
| HTTP/HTTPS | Serves pages, assets, and REST calls | Use HTTPS (TLS) for any non-trivial deployment |
| WebSocket (WSS when secured) | Pushes live tag changes to the browser | Efficient for continuous updates, and requires proxy support |
| Server-Sent Events | One-way server-to-client updates | Simpler than WebSocket where only push is needed |
| REST/JSON APIs | Request-response access to data, configuration, and history | Common for integration and custom clients |
| OPC UA | Secure industrial data access between servers and gateways | Browsers generally do not speak OPC UA directly, so a gateway mediates |
| MQTT | Lightweight publish/subscribe messaging | Often used for edge-to-cloud data, with TLS and authentication; MQTT over WebSockets can reach browsers where the broker supports it |
| Push notifications | Alerts delivered to a mobile device | Delivered through the platform notification service, and delivery is not guaranteed in time |

**Data update load.** An upper-bound estimate of the live update rate to clients is:

$$R_{total} = \sum_{i=1}^{N_{clients}} \frac{N_{tags,i}}{T_{upd,i}}$$

where $N_{tags,i}$ is the number of tags subscribed by client $i$ and $T_{upd,i}$ is its update period in seconds. For example, 20 clients each subscribing to 150 tags at a 1 s update period give $20 \times 150 / 1 = 3000$ updates per second as an upper bound. Many servers send only changed values, so real traffic is typically lower [Inference: depends on server and driver behavior].

### Web HMI Design Principles

#### Responsive and Adaptive Layout

| Technique | Description |
| --- | --- |
| Flexible grid/flexbox layouts | Containers resize with the viewport instead of using fixed pixel positions |
| Breakpoints | Layout changes at defined widths (for example, phone, tablet, desktop) |
| Scalable vector graphics | SVG symbols scale without loss of clarity |
| Relative units | Use percentages and relative font sizes instead of fixed pixels |
| Separate mobile views | A purpose-built simplified view for phones, instead of shrinking a full control-room screen |
| Orientation handling | Support portrait and landscape, or lock orientation where layout requires |

A full P&ID-style process graphic designed for a 24-inch monitor is **not** usable on a phone by scaling it down. Mobile views should present a **reduced, task-focused** set of information: area overviews, key values, active alarms, and a small number of controls.

#### Information Hierarchy for Small Screens

| Level | Content on Mobile |
| --- | --- |
| Overview | Area status tiles, alarm counts, key performance indicators |
| Alarm list | Active alarms sorted by priority, with acknowledge and detail |
| Equipment detail | A compact faceplate for one device |
| Trend | A short-window trend of selected signals |
| Task views | Checklists, readings entry, maintenance work |

For the design of per-device detail displays that translate well to mobile, see the topic *Faceplates and Reusable Objects*, which describes parameterized detail views bound to a structured tag.

#### Touch Ergonomics

- Use **large touch targets**. Common platform guidance recommends minimum target sizes in the range of roughly 44 to 48 density-independent pixels, though exact guidance depends on the platform design guidelines.
- Provide spacing between adjacent controls to prevent accidental presses, particularly near commands that affect the process.
- Replace hover-based interactions (tooltips, mouseover highlights) with tap or long-press equivalents, because touch devices have no hover.
- Use confirmation steps for consequential commands, since accidental touches and screen bounce occur more often on mobile.
- Consider gloves, dirty screens, glare, and one-handed use when the device is used in the plant.

#### Browser Compatibility

| Concern | Guidance |
| --- | --- |
| Supported browsers | Define and document a supported list and versions, and test on each |
| HTML5 feature use | Confirm that required features (SVG, Canvas, WebSocket) are available |
| Legacy plug-in dependence | Avoid plug-in-based technology, which modern browsers no longer support |
| Scripting differences | Test script behavior across engines, since rendering and timing can differ |
| Kiosk browsers | For fixed panels, use a locked-down browser configuration |

### Mobile Application Approaches

| Approach | Description | Considerations |
| --- | --- | --- |
| Mobile browser | Open the web HMI URL | No installation, and limited device integration |
| PWA | Installable web app with a manifest and service worker | Cross-platform, limited background capability, and behavior differs by OS |
| Native app (iOS/Android) | Built with platform SDKs | Best device integration, higher development and maintenance cost |
| Hybrid/cross-platform app | Shared codebase wrapped as an app | Reduced duplication, with some platform differences |
| Vendor mobile client | Product-specific app connecting to a vendor server | Fast to deploy, and capability follows the vendor roadmap |

**Mobile-specific capabilities**

| Capability | Use |
| --- | --- |
| Camera/barcode scanning | Equipment identification, lot and asset lookup |
| Geolocation or beacons/NFC | Context-aware display (show the nearest equipment) |
| Push notifications | Alarm and event alerts to on-call staff |
| Biometric unlock | Device-level authentication convenience |
| Offline storage | Cached data for areas with poor coverage (view or data entry with later sync) |

Context-aware features that rely on location or proximity depend on indoor positioning accuracy, which is variable, so use them to **assist navigation**, not to authorize control actions [Inference: location accuracy varies by environment and technology].

### Alarm Notification on Mobile Devices

Mobile alarm notification is useful for on-call personnel, but it is not a replacement for the control-room alarm system.

| Concern | Guidance |
| --- | --- |
| Delivery reliability | Push notifications pass through external services and may be delayed or dropped, so do not treat them as the only means of alerting for critical events |
| Alert selection | Send only actionable, appropriately prioritized alarms, to avoid alert fatigue |
| Escalation | Define escalation when a notification is not acknowledged in time |
| Acknowledgment | Decide whether remote acknowledgment is allowed, and ensure the alarm state in the HMI server is the single source of truth |
| Content | Include tag, condition, priority, time, and a link to the relevant view |
| Confidentiality | Avoid exposing sensitive process data on lock screens |
| Audit | Log notifications sent and acknowledgments received |

For alarm states, priorities, and acknowledgment behavior that mobile views must stay consistent with, see the topic *Alarm Displays on HMI*, which describes the alarm lifecycle and display components.

### Security Architecture

Web and mobile access places control-system functions on a network path that reaches users outside the control room. Security therefore shapes the whole design. Guidance is available from ISA/IEC 62443 (security for industrial automation and control systems) and NIST SP 800-82 (operational technology security).

```mermaid
flowchart TD
    U["Remote or Mobile User"] --> V["VPN or Zero-Trust Access Gateway: MFA"]
    V --> W["Reverse Proxy in DMZ: TLS termination, WAF, rate limiting"]
    W --> X["HMI Web Server: session and role enforcement"]
    X --> Y["Firewall: allow-listed ports only"]
    Y --> Z["Control Network: PLCs and I/O"]
    X --> L["Audit Log and Monitoring"]
    W --> L
```

| Control | Purpose |
| --- | --- |
| Network segmentation (zones and conduits) | Places the web server in a DMZ, so internet-facing services have no direct path to controllers |
| Reverse proxy / web gateway | Terminates TLS, filters requests, and hides internal topology |
| TLS (HTTPS/WSS) | Protects credentials and data in transit, with valid certificates and managed renewal |
| Multi-factor authentication | Strengthens remote logins |
| Role-based access control | Limits actions by role and area |
| Session management | Inactivity timeouts, secure cookies or tokens, and session invalidation at logout |
| Input validation | Server-side validation of every command, since client-side checks can be bypassed |
| Web application firewall | Filters common web attacks where deployed |
| Patch management | Updates for the server OS, web server, libraries, and browsers or apps |
| Logging and monitoring | Central records of logins, commands, and anomalies |
| Mobile device controls | MDM, device encryption, remote wipe, and app allow-listing for managed devices |
| Least-privilege network rules | Allow only required ports and source networks |

**Key Points**

- **Do not expose HMI servers or controllers directly to the internet.** Use a VPN, zero-trust gateway, or a hardened reverse proxy in a DMZ, with strong authentication.
- Enforce authorization on the **server**. Hiding a button in the browser does not prevent a crafted request from reaching the server.
- Treat BYOD devices as untrusted by default. Apply a risk-based policy, and limit them to view-only access unless they are managed.
- Any credential or token stored on a mobile device needs protection against theft, loss, and shared use.

For authentication, role design, and audit trail practices that apply to web and mobile clients, see the topic *User Management and Access Control*, which describes RBAC, directory integration, and audit trails.

### Controlling Remote Write Authority

Remote and mobile control is a risk decision. A common approach defines **write authority by location and role**.

| Access Context | Typical Authority |
| --- | --- |
| Control-room HMI | Full operation per role |
| Local-area tablet (in plant, managed) | Limited operation within the operator's area |
| Remote supervisor (VPN, MFA) | View, alarm acknowledge, and limited setpoint changes, per policy |
| Vendor/support session | Time-limited, usually view-only, with escalation to control approved case by case |
| BYOD or unmanaged device | View only |
| Public or anonymous | No access |

**Example: Controller-Side Remote-Enable Gate (IEC 61131-3 Structured Text)**

The controller retains the final decision on whether remote writes are accepted. This logic illustrates one pattern.

```iecst
FUNCTION_BLOCK FB_RemoteWriteGate
VAR_INPUT
    iRemoteEnable : BOOL;   // site-controlled enable, e.g. keyswitch or local operator selection
    iNewReq       : BOOL;   // new setpoint request from a remote client
    iReqValue     : REAL;
    iMin          : REAL;   // authoritative limits held in the controller
    iMax          : REAL;
END_VAR
VAR_IN_OUT
    SP : REAL;              // active setpoint
END_VAR
VAR_OUTPUT
    qRejected : BOOL;
    qReason   : INT;        // 0 = none, 1 = remote disabled, 2 = out of range
END_VAR

qRejected := FALSE;
qReason   := 0;

IF iNewReq THEN
    IF NOT iRemoteEnable THEN
        qRejected := TRUE;  qReason := 1;
    ELSIF (iReqValue < iMin) OR (iReqValue > iMax) THEN
        qRejected := TRUE;  qReason := 2;
    ELSE
        SP := iReqValue;
    END_IF;
END_IF;
```

**Output**

When `iRemoteEnable` is FALSE (for example, a local keyswitch is in the local position), all remote setpoint requests are rejected with reason code 1. When it is TRUE, only in-range values are applied, and out-of-range values are rejected with reason code 2. The HMI maps the reason code to readable text.

A **local-priority** principle is widely used: a person physically at the equipment must be able to take or deny control, and remote sessions should be visible to local operators.

### Connectivity, Latency, and Offline Behavior

Mobile and remote networks vary in bandwidth, latency, and availability.

| Condition | Design Response |
| --- | --- |
| Intermittent connection | Detect disconnection quickly, show a clear **connection lost** banner, and stop displaying stale values as if current |
| High latency | Avoid designs that require rapid, closed-loop operator input over the remote link |
| Low bandwidth | Reduce update rates, limit trend point counts, and compress responses |
| Reconnect | Resubscribe automatically, refresh state, and indicate re-synchronization |
| Offline mode (PWA/native) | Allow limited cached viewing or offline data entry with queued sync, and define conflict handling |
| Session expiry during an action | Fail safely, and require the user to re-authenticate and re-confirm |

**Key Points**

- **Stale data is hazardous.** The client must show the age or quality of each value and must visibly distinguish live data from cached data. A frozen mobile screen that looks normal can mislead the user.
- Remote operation must never depend on the client link for safety. If the link drops, the process must remain in a safe and controlled state under controller logic.
- Queued offline commands must **not** be silently replayed into the process after reconnection, because conditions may have changed. Offline sync suits data entry such as readings and notes, not process commands.

### Performance and Scalability

| Concern | Mitigation |
| --- | --- |
| Many concurrent clients | Size the server for concurrent sessions and tag subscriptions, and test under load |
| Heavy graphics | Prefer lightweight SVG and limit animated elements and image sizes |
| Large trend queries | Downsample on the server and limit default time spans |
| Excessive subscriptions | Subscribe only to tags on the visible view, and unsubscribe when leaving a view |
| Per-client scripting | Run heavy logic on the server, not in each client |
| Battery and thermal limits | Reduce refresh rates on battery-powered devices when appropriate |
| Caching | Cache static assets, and use content delivery carefully within the security design |
| Server redundancy | Provide failover or load balancing where availability matters |

An approximate bandwidth estimate for one client is:

$$B_{client} \approx \frac{N_{tags} \times S_{upd}}{T_{upd}}$$

where $N_{tags}$ is the number of updating tags, $S_{upd}$ is the average bytes per update (including protocol overhead), and $T_{upd}$ is the update period. For example, 100 tags at 50 bytes per update with a 1 s period give about $100 \times 50 / 1 = 5000$ bytes per second (about 40 kbit/s). Actual figures depend on protocol framing, compression, and change reporting [Inference: overhead varies by implementation].

### Implementation Patterns

#### Pattern 1: Browser Client Subscribing Through a Gateway

A minimal browser client receives live values over a WebSocket from a gateway that has already authenticated the session. The following illustrates the pattern, and message formats vary by product.

```javascript
// Illustrative browser-side subscription; the URL and message format are placeholders
const ws = new WebSocket("wss://hmi.example.com/live");

let lastUpdate = 0;

ws.onopen = () => {
  ws.send(JSON.stringify({ subscribe: ["P101.Sts.Running", "P101.Sts.Faulted"] }));
};

ws.onmessage = (event) => {
  const msg = JSON.parse(event.data);   // e.g. { tag, value, quality, ts }
  lastUpdate = Date.now();
  updateIndicator(msg.tag, msg.value, msg.quality);
};

// Mark data stale if updates stop arriving
setInterval(() => {
  if (Date.now() - lastUpdate > 5000) {
    showConnectionLostBanner();
  }
}, 1000);

ws.onclose = () => showConnectionLostBanner();
```

The stale-data timer and connection-lost banner implement the guidance above, which prevents an old value from being mistaken for a live one.

#### Pattern 2: Command Through a Server API With Server-Side Authorization

The browser never writes to a controller. It sends a request to a server endpoint, and the server checks the session and role before forwarding a request bit to the controller.

```python
# Illustrative server-side handler (Python-style pseudocode); framework details vary
def handle_start_request(session, device_id):
    if not session.is_authenticated():
        return error(401, "Authentication required")

    if "Operator" not in session.roles and "Supervisor" not in session.roles:
        audit.log(session.user, "ReqStart denied", device_id)
        return error(403, "Not authorized")

    if not remote_control_allowed(session):          # policy: network, device trust, area
        audit.log(session.user, "ReqStart blocked by policy", device_id)
        return error(403, "Remote control not permitted")

    # Write only a request bit; the PLC still checks permissives and interlocks
    tags.write(device_id + ".Cmd.ReqStart", True)
    audit.log(session.user, "ReqStart accepted", device_id)
    return ok()
```

This follows the request-bit handshake used for device objects, where the controller decides whether to act. Validation of limits, modes, and permissives remains in the PLC.

#### Pattern 3: Responsive Layout With CSS

```css
/* Illustrative responsive tile grid for an overview page */
.tile-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
  gap: 12px;
}

.control-button {
  min-height: 48px;      /* touch-friendly target */
  min-width: 48px;
  padding: 12px 16px;
}

@media (max-width: 600px) {
  .detail-panel { display: none; }   /* simplified phone view */
}
```

#### Pattern 4: PWA Manifest

```json
{
  "name": "Plant Monitor",
  "short_name": "Plant",
  "start_url": "/mobile/overview",
  "display": "standalone",
  "background_color": "#ffffff",
  "theme_color": "#37474f"
}
```

A PWA also needs a service worker for caching and offline behavior, and must be served over HTTPS. Service workers should **not** cache live process values as if current.

### Platform Implementations

This is a conceptual summary, and names, editions, and capabilities change between versions. Confirm exact procedures in the vendor documentation.

| Platform | Web / Mobile Approach (Conceptual) |
| --- | --- |
| Ignition (Perspective) | HTML5-based, responsive design with browser access and a mobile app option, and client sessions served from the gateway |
| Siemens WinCC Unified | Web-based HMI delivered to browsers, with a runtime on the device or PC |
| Rockwell FactoryTalk Optix and FactoryTalk View | Web presentation options and mobile or remote clients, with capabilities varying by product and version |
| AVEVA (InTouch and System Platform) | Web-based access through its web client technology, with options for remote and mobile viewing |
| CODESYS | WebVisu, which serves visualization to browsers from the runtime |
| Generic web stack | Custom dashboards using a REST/WebSocket gateway, an OPC UA or MQTT bridge, and a web framework |
| Vendor remote-access clients | Remote desktop or tunnel-based access to a panel or server |

### Mobile and Web HMI Design Workflow

```mermaid
flowchart TD
    A["Define use cases: monitor, acknowledge, maintain, operate"] --> B["Decide authority per context and device type"]
    B --> C["Choose architecture: gateway, DMZ, client type"]
    C --> D["Design reduced mobile views and responsive layouts"]
    D --> E["Design security: MFA, RBAC, TLS, audit"]
    E --> F["Implement controller-side enforcement"]
    F --> G["Handle connectivity: stale data, reconnect, offline rules"]
    G --> H["Test on real devices, networks, and browsers"]
    H --> I["Document, train, and review periodically"]
    I --> A
```

### Worked Example: Water Treatment Plant Mobile Access

**Requirement:** a water treatment plant wants on-call supervisors and roaming technicians to monitor status and acknowledge alarms from tablets and phones, with tightly limited remote control.

1. **Use cases:** area overview, active alarms with acknowledge, equipment detail (compact faceplate), short trends, and maintenance readings entry.
2. **Architecture:** HMI server inside the control network, a reverse proxy in a DMZ, remote users through a VPN or zero-trust gateway with MFA, and clients limited to the gateway.
3. **Client types:** managed tablets with a PWA for technicians, and a mobile browser view for supervisors.
4. **Authority:** technicians on the plant Wi-Fi may acknowledge alarms and perform in-area operations. Remote supervisors can view and acknowledge, but changes to setpoints are disabled by default. BYOD is view only.
5. **Mobile views:** an area tile overview, a priority-sorted alarm list, an eight-item equipment faceplate, and a one-hour trend.
6. **Controller enforcement:** setpoint writes pass through a gate that checks a local remote-enable, authoritative limits, and mode, using logic like the earlier example.
7. **Connectivity:** a connection-lost banner after 5 seconds without updates, stale values greyed out, and no replay of queued commands.
8. **Notifications:** high-priority alarms pushed to on-call devices, with escalation if unacknowledged, and the control room alarm system remains the primary alerting path.
9. **Audit and time:** every login, acknowledge, and write recorded with user, device, and UTC timestamp, with all servers synchronized to a control-network time source.
10. **Review:** monthly review of remote access logs and quarterly review of roles and device enrollment.

### Testing and Validation

| Test Case | Expected Result |
| --- | --- |
| Supported browsers and OS versions | Display and function are correct on each documented client |
| Phone, tablet, and desktop layouts | Layout adapts, and no content is clipped or unreachable |
| Orientation change | Layout re-flows correctly without losing state |
| Touch target and glove usability | Controls can be operated reliably on the target device |
| Live update | Values update at the configured rate and match the server |
| Connection loss | A clear indicator appears and values are marked stale |
| Reconnection | Subscriptions restore, state refreshes, and no stale values remain |
| Latency and bandwidth limits | Application remains usable under a throttled network |
| Offline mode (if used) | Cached data is clearly labeled, and queued data entry syncs without replaying process commands |
| Authentication and MFA | Required for remote access, and failures are logged |
| Role enforcement | Unauthorized users cannot issue commands, including through crafted requests |
| Direct write bypass | A write to a tag outside policy is rejected by the server and controller |
| Controller gate | Remote writes are rejected when remote control is disabled or values are out of range |
| Session timeout | Elevated sessions expire, and view access follows policy |
| TLS configuration | Certificates are valid, and weak protocols are disabled |
| Notification delivery | Alarm notifications arrive within expected time, with escalation when unacknowledged |
| Device loss scenario | Remote wipe or credential revocation removes access |
| Load test | Server remains responsive at the maximum expected concurrent clients |
| Failover (if redundant) | Clients reconnect to the standby server as designed |
| Audit trail | Each action has a complete record with user, device, time, and result |

Test on the deployed architecture (servers, DMZ, gateways, networks, and real devices), because behavior can differ from a single-station development setup.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Exposing the HMI server directly to the internet | Compromise of the control network | VPN or zero-trust gateway, DMZ, and reverse proxy |
| Client-side-only permission checks | Unauthorized commands via crafted requests | Enforce authorization on the server and in the controller |
| Shrinking a full desktop graphic onto a phone | Unreadable, error-prone operation | Purpose-built mobile views |
| No stale-data indication | Users trust frozen values | Connection banner, quality display, and value aging |
| Replaying queued commands after reconnect | Unexpected process action | Never queue process commands. Require fresh confirmation |
| Relying on push notifications as the only alarm path | Missed critical alarms | Keep the control-room alarm system primary, and add escalation |
| Granting full control to BYOD devices | Uncontrolled risk | View-only for unmanaged devices, with MDM for managed devices |
| Weak or shared remote accounts | No accountability | Individual accounts, MFA, and audit trails |
| Unpatched web components and browsers | Known vulnerabilities exploited | Patch management with change control |
| Small touch targets and tight spacing | Accidental commands | Large targets and confirmation for consequential actions |
| Hover-dependent interactions | Features unusable on touch devices | Tap and long-press alternatives |
| Unsupported browser assumptions | Rendering and scripting failures | Defined support matrix and testing |
| Heavy per-client scripting | Slow clients and high load | Move logic to the server |
| Treating location as authorization | Spoofable or inaccurate checks | Use location for convenience only, and authenticate separately |
| Ignoring certificate expiry | Sudden loss of access or warnings that train users to ignore them | Managed certificate renewal and monitoring |
| Remote desktop with full session exposure | Larger attack surface | Prefer narrow web clients, and apply strict controls where remote desktop is unavoidable |

### Documentation Checklist for Mobile and Web HMI Design

- Use cases, user groups, and the authority granted per device and network context
- Architecture diagram showing zones, DMZ, gateway, and client types
- Supported browsers, operating systems, and device models with versions
- Security design: authentication, MFA, TLS, role matrix, session policy, and logging
- Controller-side enforcement description and remote-enable policy
- Mobile view inventory and responsive design standards
- Connectivity behavior: stale data rules, reconnect, and offline policy
- Notification design: alarm selection, escalation, and delivery limitations
- Mobile device management and BYOD policy
- Performance sizing and load test results
- Patch, certificate, and backup procedures
- Remote and vendor access procedure
- Test records and acceptance results
- Change history of the application and security configuration

**Conclusion**

Mobile and web-based HMIs extend operator visibility and flexibility by serving HTML5 or app-based clients from a central server, but they succeed only when designed as a distinct, security-conscious interface and not as a miniature copy of a control-room screen. A gateway-based architecture with a DMZ, strong authentication, server-side authorization, and authoritative controller checks protects the process, while reduced, touch-friendly views present the right information to the right user. Clear handling of connectivity (visible stale data, safe reconnection, no replay of process commands), carefully scoped remote write authority, and notification designs that treat the control-room alarm system as primary keep the system trustworthy. Validate the complete design on real devices, networks, and the deployed architecture, and maintain it through patching, certificate management, and periodic access reviews.

**Related Topics**

- HTML5, SVG, and WebSocket technologies for industrial displays
- Progressive Web App design and service worker caching
- ISA/IEC 62443 zones, conduits, and secure remote access
- Zero-trust access and VPN design for OT networks
- Mobile Device Management and BYOD policy
- OPC UA and MQTT gateways for web clients
- Responsive and touch-first HMI design
- Push notification and on-call escalation systems
- Reverse proxy, TLS, and certificate lifecycle management
- Edge computing and cloud dashboards for industrial data
- Augmented reality and wearable operator interfaces
- Load testing and capacity planning for HMI servers