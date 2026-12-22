## MassRobotics Interoperability Standard

### Purpose and Scope

The **MassRobotics AMR Interoperability Standard** is an open, vendor-neutral specification for autonomous mobile robots (AMRs) to *report their status* to a common listener. The listener can be another robot, a dashboard, or a site-wide aggregator. The robots can come from different manufacturers.

The standard targets a specific gap. In a mixed-vendor facility, each fleet manager sees only its own robots, so nobody has a unified picture of who is where, going where, and in what condition. The standard defines a small, shared vocabulary for that picture.

**Key Points**

- It is a **status-sharing** standard. It is not a tasking, routing, or control interface.
- Messages are **JSON** documents described by a published **JSON Schema**.
- It is **map-agnostic**. Robots report positions relative to a shared coordinate reference (a *planar datum*), so they never have to share their proprietary maps.
- The deliberately small surface makes it cheap to implement. The tradeoff is that it covers far less than order-and-control standards such as VDA 5050.

Interoperability here means *situational awareness*. Coordination actions such as right-of-way or task handoff are left to other layers.

### Origin and Governance

- The MassRobotics AMR Interoperability Working Group formed in 2020 and consists of AMR vendors, engineers, and AMR end-user companies. It published a consortium-built standard so robots of different types from various vendors can share status information and operational conventions ("rules of the road"). [massrobotics](https://www.massrobotics.org/autonomous-mobile-robot-standards-published-by-massrobotics/)
- Version 1.0 was released in May 2021, and the documentation is available on GitHub. [supplychain247](https://www.supplychain247.com/article/what_is_massrobotics_amr_interoperability_standard)
- The working group chose JSON over WebSockets as the protocol for the initial standard, with room to add other methods later. [robotics247](https://www.robotics247.com/article/massrobotics_publishes_interoperability_standards_for_autonomous_mobile_robots)
- Out of the initial scope were hardware changes, such as sharing chargers between robots of different vendors, and interoperability for other robot types such as arms. [robotics247](https://www.robotics247.com/article/massrobotics_publishes_interoperability_standards_for_autonomous_mobile_robots)
- During design the group also considered unique identifiers, the robot model, and the Robot Operating System (ROS) as an open-source bridge. [supplychain247](https://www.supplychain247.com/article/massrobotics_publishes_interoperability_standards_for_autonomous_mobile_robots/autoguide)
- The repository contains the schema (`AMR_Interop_Standard.json`), a PDF describing the standard, an example client (the sender), an example server (the receiver), and example messages. The repository page shows no tagged releases at the time of inspection, so version tracking relies on the PDF and commit history. [Unverified: check the repository for revisions after 1.0.] [github](https://github.com/MassRobotics-AMR/AMR_Interop_Standard)

### Design Principles

- **Two message types.** The group grouped the data into a setup message and a status message, which includes future destination. In the published schema these are named `identityReport` and `statusReport`. [massrobotics](https://www.massrobotics.org/autonomous-mobile-robot-standards-published-by-massrobotics/)
- **Push model.** Robots *emit* reports. Consumers do not poll robots or command them. Information is broadcast when the robot powers up and whenever its status changes. [antdriven](https://insights.antdriven.com/massrobotics-amr-interoperabilty-standard)
- **Minimal required fields.** Identity and a handful of status fields are mandatory. Everything else is optional, so low-end robots can comply cheaply.
- **Map independence.** Robots can communicate this data without exposing the virtual maps they navigate with, which may be proprietary. [antdriven](https://insights.antdriven.com/massrobotics-amr-interoperabilty-standard)
- **Human participation.** The README says the standard also lets human agents, through external mobile devices, provide similar information so their work can be orchestrated alongside robots. The schema has no human-specific discriminator, so a human sender would use the same fields. [Inference] [github](https://github.com/MassRobotics-AMR/AMR_Interop_Standard)

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img" font-family="sans-serif" font-size="13">
<title>MassRobotics AMR Interoperability Data Flow (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">MassRobotics AMR Interoperability Data Flow (svg_diagram)</text>
<rect x="30" y="50" width="190" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="125" y="76" text-anchor="middle" fill="currentColor">Vendor A AMR</text>
<text x="125" y="94" text-anchor="middle" fill="currentColor" font-size="11">sender (client)</text>
<rect x="30" y="130" width="190" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="125" y="156" text-anchor="middle" fill="currentColor">Vendor B AMR</text>
<text x="125" y="174" text-anchor="middle" fill="currentColor" font-size="11">sender (client)</text>
<rect x="30" y="210" width="190" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="125" y="236" text-anchor="middle" fill="currentColor">Human agent device</text>
<text x="125" y="254" text-anchor="middle" fill="currentColor" font-size="11">sender (client)</text>
<rect x="290" y="60" width="180" height="200" rx="6" fill="none" stroke="currentColor" />
<text x="380" y="140" text-anchor="middle" fill="currentColor" font-weight="bold">Receiver</text>
<text x="380" y="160" text-anchor="middle" fill="currentColor">(aggregator)</text>
<text x="380" y="184" text-anchor="middle" fill="currentColor" font-size="11">validate, bind uuid,</text>
<text x="380" y="200" text-anchor="middle" fill="currentColor" font-size="11">store identity + latest status</text>
<rect x="540" y="50" width="190" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="635" y="86" text-anchor="middle" fill="currentColor">Operations dashboard</text>
<rect x="540" y="130" width="190" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="635" y="166" text-anchor="middle" fill="currentColor">Cross-vendor awareness</text>
<rect x="540" y="210" width="190" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="635" y="246" text-anchor="middle" fill="currentColor">Analytics and history</text>
<line x1="220" y1="80" x2="290" y2="80" stroke="currentColor" marker-end="url(#mrarr)" />
<line x1="220" y1="160" x2="290" y2="160" stroke="currentColor" marker-end="url(#mrarr)" />
<line x1="220" y1="240" x2="290" y2="240" stroke="currentColor" marker-end="url(#mrarr)" />
<line x1="470" y1="80" x2="540" y2="80" stroke="currentColor" marker-end="url(#mrarr)" />
<line x1="470" y1="160" x2="540" y2="160" stroke="currentColor" marker-end="url(#mrarr)" />
<line x1="470" y1="240" x2="540" y2="240" stroke="currentColor" marker-end="url(#mrarr)" />
<text x="380" y="300" text-anchor="middle" fill="currentColor" font-size="11">identityReport and statusReport, JSON over WebSocket</text>
</svg>

Roles:

- **Sender (client):** runs on the robot or on a vendor gateway that translates the robot's native telemetry into standard messages.
- **Receiver (server):** accepts connections, validates messages against the schema, and exposes the aggregated picture to consumers.
- **Consumers:** dashboards, analytics, other vendors' fleet managers, and safety or awareness services.

### Transport

**WebSocket** is a persistent, full-duplex connection layered on HTTP. It suits a stream of small JSON messages from many robots to one server.

- The reference sender in the repository connects to `ws://localhost:3000` by default. [github](https://github.com/MassRobotics-AMR/AMR_Interop_Standard/pull/6)
- Secondary sources also describe MQTT as a transport for the standard. [Unverified: the official schema and reference code use WebSocket, so treat MQTT bindings as vendor or community choices.]
- The standard defines no authentication, no heartbeat, no acknowledgement, and no required update rate. Those are deployment concerns.
- Connection close is a practical signal that a robot is gone. The status message itself has an `offline` state, but a robot that crashes cannot send it.

### Message Model

The schema defines two top-level report types, `identityReport` and `statusReport`, and a message is valid if it matches exactly one of them. Both forbid additional properties. Messages carry no explicit type field. The receiver discriminates by shape, because each report type has required fields the other lacks. [github](https://github.com/MassRobotics-AMR/AMR_Interop_Standard/blob/main/AMR_Interop_Standard.json)

#### Identity Report

Sent when a robot connects (and whenever its description changes). It establishes the `uuid` that all later messages reference.

| Field | Required | Type and meaning |
| --- | --- | --- |
| `uuid` | yes | RFC 4122 UUID that all subsequent messages reference |
| `timestamp` | yes | `date-time` |
| `manufacturerName` | yes | string |
| `robotModel` | yes | string |
| `robotSerialNumber` | yes | string, ideally physically linkable to the robot |
| `baseRobotEnvelope` | yes | object `{x, y, z}` with `z` defaulting to 0, the footprint centered on the robot's location |
| `maxSpeed` | no | number, m/s |
| `maxRunTime` | no | number, hours |
| `emergencyContactInformation` | no | string, preferably a phone number |
| `chargerType` | no | string |
| `supportVendorName`, `supportVendorContactInformation` | no | strings |
| `productDocumentation` | no | URI |
| `thumbnailImage` | no | URI to a PNG |
| `cargoType` | no | string |
| `cargoMaxVolume` | no | object `{x, y, z}` |
| `cargoMaxWeight` | no | described as kilograms but typed as a string in the schema |

#### Status Report

Sent when status changes and periodically during operation.

| Field | Required | Type and meaning |
| --- | --- | --- |
| `uuid` | yes | The UUID from the identity report |
| `timestamp` | yes | `date-time` |
| `operationalState` | yes | Enum, see below |
| `location` | yes | Current location (shared type below) |
| `velocity` | no | `{linear (required, m/s, forward positive), angular (quaternion per second)}` |
| `batteryPercentage` | no | 0 to 100 |
| `remainingRunTime` | no | Hours, at least 0 |
| `loadPercentageStillAvailable` | no | 0 to 100 |
| `errorCodes` | no | Unique strings. Omit during normal operation |
| `destinations` | no | Up to 10 unique predicted locations |
| `path` | no | Up to 10 predicted locations, the short-term path of about 10 seconds |

#### Shared Types

- **`quaternion`:** `{x, y, z, w}`, all numbers. A **quaternion** is a four-component unit representation of orientation. For a robot rotating only about the vertical axis it reduces to `(0, 0, sin(ψ/2), cos(ψ/2))`.
- **`location`:** `{x, y, z (default 0), angle (quaternion), planarDatum (UUID)}`. `x`, `y`, `angle`, and `planarDatum` are required.
- **`predictedLocation`:** `{timestamp, x, y, z, angle, planarDatumUUID}`. `timestamp`, `x`, `y`, and `angle` are required. The `planarDatumUUID` is needed only when it differs from the robot's current datum.

#### Operational State

The enum is `navigating`, `idle`, `disabled`, `offline`, `charging`, `waitingHumanEvent`, `waitingExternalEvent`, `waitingInternalEvent`, `manualOverride`. The schema describes it only as the current action the robot is performing, and the PDF gives the definitions. Typical interpretations: [Inference]

- `navigating`: executing motion toward a goal.
- `idle`: available and not working.
- `disabled`: powered but unavailable, for example after an emergency stop or a safety latch.
- `offline`: not operational or not connected.
- `charging`: docked and charging.
- `waitingHumanEvent`: waiting on a person, for example a load confirmation.
- `waitingExternalEvent`: waiting on a non-robot external system, such as a door or a conveyor.
- `waitingInternalEvent`: waiting on its own subsystem or logic.
- `manualOverride`: under manual control.

### Coordinate Frames and Planar Datum

A **planar datum** is a shared 2D reference frame identified by a UUID. Every `location` names the datum its `x`, `y`, and `angle` are expressed in. Two robots from different vendors can only compare positions if they reference the same datum, or if a consumer knows the transform between datums.

The standard does not say how datums are created or agreed. Sites must do that out of band, typically by surveying a few reference points once and configuring each vendor's gateway with the resulting transform. [Inference]

**Yaw to quaternion** (rotation about the vertical axis only):

$$q = \left(0,\; 0,\; \sin\frac{\psi}{2},\; \cos\frac{\psi}{2}\right)$$

**Quaternion to yaw:**

$$\psi = \operatorname{atan2}\!\big(2(wz + xy),\; 1 - 2(y^2 + z^2)\big)$$

**Datum transform** from a vendor map frame to the shared datum, for a rotation $\phi$ and translation $t$ found by site calibration:

$$\begin{bmatrix} x' \\ y' \end{bmatrix} = \begin{bmatrix} \cos\phi & -\sin\phi \\ \sin\phi & \cos\phi \end{bmatrix} \begin{bmatrix} x \\ y \end{bmatrix} + t, \qquad \psi' = \psi + \phi$$

**Bandwidth estimate:** $B \approx N \cdot S / T$. For $N = 500$ robots, $S = 600$ B per status message, and $T = 1$ s, this is about 300 kB/s, or roughly 2.4 Mbit/s. [Inference: real message sizes depend on optional fields and path length.]

### Message Lifecycle

```mermaid
sequenceDiagram
    participant R as Robot or gateway (sender)
    participant S as Receiver
    participant C as Consumers
    R->>S: Open WebSocket
    R->>S: identityReport (uuid, manufacturer, model, serial, envelope)
    S->>S: Validate schema, bind uuid to connection
    S->>C: Robot registered
    loop while connected
        R->>S: statusReport (state, location, battery, path)
        S->>S: Validate, update latest status
        S->>C: Updated picture
    end
    R--xS: Connection lost
    S->>S: Mark robot stale or offline after timeout
    S->>C: Robot unavailable
```

Rules a receiver should enforce:

- The first message on a connection must be an identity report.
- The `uuid` must stay stable for a robot across reconnects, and the identity report must be re-sent after each reconnect.
- Status reports for a `uuid` the receiver has never seen an identity for are held or dropped.
- The update rate is not defined by the standard. Agree on one in the deployment (1 Hz is a common baseline), and send immediately on state changes. [Inference]

### Deriving the Operational State

Robots have many internal modes. A gateway needs a deterministic mapping onto the nine standard values. One reasonable priority order: [Inference]

```mermaid
flowchart TD
    A["Read internal robot status"] --> B{"Connected and powered?"}
    B -- "no" --> OFF["offline"]
    B -- "yes" --> C{"Emergency stop or safety latch?"}
    C -- "yes" --> DIS["disabled"]
    C -- "no" --> D{"Manual or teleop control?"}
    D -- "yes" --> MAN["manualOverride"]
    D -- "no" --> E{"Docked and charging?"}
    E -- "yes" --> CHG["charging"]
    E -- "no" --> F{"Blocked waiting for something?"}
    F -- "person" --> WH["waitingHumanEvent"]
    F -- "external system" --> WE["waitingExternalEvent"]
    F -- "own subsystem" --> WI["waitingInternalEvent"]
    F -- "no" --> G{"Executing motion?"}
    G -- "yes" --> NAV["navigating"]
    G -- "no" --> IDL["idle"]
```

### Practical Examples

**Example: identity report**

```json
{
  "uuid": "6f1c2b0e-3a52-4d0e-9a40-1d2f7e9c8b11",
  "timestamp": "2026-10-05T08:00:00.000Z",
  "manufacturerName": "AcmeRobotics",
  "robotModel": "Hauler-200",
  "robotSerialNumber": "HL200-00417",
  "baseRobotEnvelope": { "x": 1.2, "y": 0.8, "z": 0.4 },
  "maxSpeed": 1.5,
  "maxRunTime": 8,
  "chargerType": "contact-24V",
  "cargoType": "pallet",
  "cargoMaxWeight": "500"
}
```

**Example: status report**

```json
{
  "uuid": "6f1c2b0e-3a52-4d0e-9a40-1d2f7e9c8b11",
  "timestamp": "2026-10-05T08:15:30.250Z",
  "operationalState": "navigating",
  "location": {
    "x": 12.4, "y": 7.9,
    "angle": { "x": 0, "y": 0, "z": 0.3827, "w": 0.9239 },
    "planarDatum": "b2a1f3d4-5c6e-4f70-8a91-0b1c2d3e4f50"
  },
  "velocity": { "linear": 1.1 },
  "batteryPercentage": 78.5,
  "destinations": [
    { "timestamp": "2026-10-05T08:16:10.000Z", "x": 25.0, "y": 20.0,
      "angle": { "x": 0, "y": 0, "z": 0, "w": 1 } }
  ],
  "path": [
    { "timestamp": "2026-10-05T08:15:32.000Z", "x": 13.6, "y": 9.0,
      "angle": { "x": 0, "y": 0, "z": 0.3827, "w": 0.9239 } },
    { "timestamp": "2026-10-05T08:15:34.000Z", "x": 15.0, "y": 10.6,
      "angle": { "x": 0, "y": 0, "z": 0.3827, "w": 0.9239 } }
  ]
}
```

The yaw here is 45°, so $z = \sin(22.5°) \approx 0.3827$ and $w = \cos(22.5°) \approx 0.9239$.

**Output** (what a receiver typically derives from this message): robot `HL200-00417` is navigating at 1.1 m/s, 78.5% battery, heading northeast, with a predicted arrival at (25.0, 20.0) at 08:16:10 UTC.

### Reference Implementation: TypeScript Sender and Receiver

**Sender (gateway side).** It converts robot telemetry into standard messages and reconnects with backoff.

```ts
import WebSocket from "ws";

export type OperationalState =
| "navigating" | "idle" | "disabled" | "offline" | "charging"
| "waitingHumanEvent" | "waitingExternalEvent" | "waitingInternalEvent" | "manualOverride";

export interface Quaternion { x: number; y: number; z: number; w: number }
export interface Pose { x: number; y: number; yaw: number }
export interface PlanPoint extends Pose { etaSec: number }
export interface Telemetry {
  pose: Pose;
  speedMps: number;
  batteryPct: number;
  state: OperationalState;
  errors: string[];
  goal?: PlanPoint;
  plan: PlanPoint[];
}

export const yawToQuaternion = (yaw: number): Quaternion => ({
  x: 0, y: 0, z: Math.sin(yaw / 2), w: Math.cos(yaw / 2),
});
export const quaternionToYaw = (q: Quaternion): number =>
  Math.atan2(2 * (q.w * q.z + q.x * q.y), 1 - 2 * (q.y * q.y + q.z * q.z));

const predicted = (p: PlanPoint) => ({
  timestamp: new Date(Date.now() + p.etaSec * 1000).toISOString(),
  x: p.x, y: p.y, angle: yawToQuaternion(p.yaw),
});

export class AmrSender {
  private ws?: WebSocket;
  private timer?: NodeJS.Timeout;
  private backoffMs = 500;

  constructor(
    private url: string,
    private uuid: string,                          // persist per robot, never regenerate on reconnect
    private identity: Record<string, unknown>,     // identityReport fields except uuid and timestamp
    private datum: string,                         // planarDatum UUID this robot reports in
    private read: () => Telemetry,
    private periodMs = 1000,
  ) {}

  start(): void { this.connect(); }

  /** Call when the operational state or error set changes, so consumers see it at once. */
  publishNow(): void { this.send(this.buildStatus(this.read())); }

  private connect(): void {
    const ws = new WebSocket(this.url);
    this.ws = ws;
    ws.on("open", () => {
      this.backoffMs = 500;
      this.send({ uuid: this.uuid, timestamp: new Date().toISOString(), ...this.identity });
      this.timer = setInterval(() => this.publishNow(), this.periodMs);
    });
    ws.on("close", () => {
      clearInterval(this.timer);
      setTimeout(() => this.connect(), this.backoffMs);
      this.backoffMs = Math.min(this.backoffMs * 2, 15_000);
    });
    ws.on("error", () => ws.close());
  }

  private send(msg: object): void {
    if (this.ws?.readyState === WebSocket.OPEN) this.ws.send(JSON.stringify(msg));
  }

  private buildStatus(t: Telemetry): object {
    return {
      uuid: this.uuid,
      timestamp: new Date().toISOString(),
      operationalState: t.state,
      location: { x: t.pose.x, y: t.pose.y, angle: yawToQuaternion(t.pose.yaw), planarDatum: this.datum },
      velocity: { linear: t.speedMps },
      batteryPercentage: t.batteryPct,
      ...(t.errors.length ? { errorCodes: [...new Set(t.errors)] } : {}),   // omit when normal
      ...(t.goal ? { destinations: [predicted(t.goal)] } : {}),
      ...(t.plan.length ? { path: t.plan.slice(0, 10).map(predicted) } : {}),
    };
  }
}
```

**Receiver (aggregator).** It validates every message against the official schema file, binds each connection to one `uuid`, and tracks staleness.

```ts
import { readFileSync } from "node:fs";
import { WebSocketServer } from "ws";
import Ajv from "ajv";
import addFormats from "ajv-formats";

// The official schema keeps its report schemas under non-standard root keys,
// so Ajv strict mode may reject it (behavior depends on the Ajv version).
const schema = JSON.parse(readFileSync("./AMR_Interop_Standard.json", "utf8"));
const ajv = new Ajv({ strict: false, allErrors: true });
addFormats(ajv);
const validate = ajv.compile(schema);

interface Entry { identity?: any; status?: any; lastSeen: number; connected: boolean }
const robots = new Map<string, Entry>();
const STALE_MS = 15_000;

const wss = new WebSocketServer({ port: 3000 });
wss.on("connection", (ws) => {
  let bound: string | undefined;
  let violations = 0;

  ws.on("message", (raw) => {
    let msg: any;
    try { msg = JSON.parse(raw.toString()); } catch { return ws.close(1003, "invalid JSON"); }

    if (!validate(msg)) {
      if (++violations > 5) ws.close(1008, "too many schema violations");
      return;
    }
    const isIdentity = "manufacturerName" in msg;

    if (!bound) {
      if (!isIdentity) return;                    // identity must come first
      bound = msg.uuid;
      robots.set(msg.uuid, { identity: msg, lastSeen: Date.now(), connected: true });
      return;
    }
    if (msg.uuid !== bound) return;               // prevent uuid spoofing on this connection

    const entry = robots.get(bound)!;
    entry.lastSeen = Date.now();
    entry.connected = true;
    if (isIdentity) entry.identity = msg; else entry.status = msg;
  });

  ws.on("close", () => {
    if (bound && robots.has(bound)) robots.get(bound)!.connected = false;
  });
});

// A crashed robot cannot send "offline", so staleness is the fallback signal.
setInterval(() => {
  const now = Date.now();
  for (const e of robots.values()) if (now - e.lastSeen > STALE_MS) e.connected = false;
}, 5_000);
```

**Cross-vendor conflict awareness.** This uses the optional `path` field. It is a practice built on top of the standard, not part of it. [Inference]

```ts
interface Predicted { timestamp: string; x: number; y: number }
interface Pt { t: number; x: number; y: number }

const toPts = (p: Predicted[]): Pt[] =>
  p.map(q => ({ t: Date.parse(q.timestamp), x: q.x, y: q.y })).sort((a, b) => a.t - b.t);

function at(pts: Pt[], t: number): { x: number; y: number } | null {
  if (pts.length < 2 || t < pts[0].t || t > pts[pts.length - 1].t) return null;
  const i = pts.findIndex(p => p.t >= t);
  if (i === 0) return pts[0];
  const a = pts[i - 1], b = pts[i];
  const k = (t - a.t) / (b.t - a.t || 1);
  return { x: a.x + k * (b.x - a.x), y: a.y + k * (b.y - a.y) };
}

/** Smallest predicted separation; both paths must share one planar datum. */
export function minSeparation(pa: Predicted[], pb: Predicted[], stepMs = 250) {
  const a = toPts(pa), b = toPts(pb);
  if (a.length < 2 || b.length < 2) return null;
  const t0 = Math.max(a[0].t, b[0].t);
  const t1 = Math.min(a[a.length - 1].t, b[b.length - 1].t);
  let best: { tMs: number; dist: number } | null = null;
  for (let t = t0; t <= t1; t += stepMs) {
    const p = at(a, t), q = at(b, t);
    if (!p || !q) continue;
    const dist = Math.hypot(p.x - q.x, p.y - q.y);
    if (!best || dist < best.dist) best = { tMs: t, dist };
  }
  return best;
}

// Circumscribed-circle radius from baseRobotEnvelope, then warn if dist < rA + rB + margin.
export const radius = (env: { x: number; y: number }) => 0.5 * Math.hypot(env.x, env.y);
```

The check relies on synchronized clocks, because `path` and `destinations` carry absolute UTC timestamps.

### Integration with Native Robot Stacks

These mappings are design guidance for a gateway, not part of the standard. [Inference]

| Standard field | ROS 2 source | VDA 5050 2.1 source |
| --- | --- | --- |
| `location.x, y` | `tf` transform of `base_link` in the map frame, or odometry | `agvPosition.x, y` |
| `location.angle` | Yaw from the same transform, as a quaternion | `agvPosition.theta`, converted to a quaternion |
| `location.planarDatum` | Site-configured UUID per map frame | UUID registry keyed by `mapId` |
| `velocity.linear` | `nav_msgs/Odometry` twist | Magnitude of `velocity.vx` and `vy` |
| `batteryPercentage` | `sensor_msgs/BatteryState` percentage, scaled to 0–100 | `batteryState.batteryCharge` |
| `operationalState` | Navigation and lifecycle state, diagnostics | `operatingMode`, `driving`, `paused`, `actionStates`, `batteryState.charging`, `safetyState`, connection state |
| `errorCodes` | Diagnostic status entries at warning or above | `errors[].errorType` |
| `destinations` | Active navigation goal | Poses of remaining released and unreleased nodes in `nodeStates` |
| `path` | Planner output, resampled to about 10 seconds | Next base nodes, or the planned path in `visualization` (VDA 5050 3.0) |
| Identity fields | URDF or configuration | Factsheet: `typeSpecification`, `physicalParameters` (`speedMax`, `length`, `width`), `maxLoadMass` |

- A VDA 5050 *Master Control* or a ROS 2 gateway can therefore publish MassRobotics reports alongside its native protocol, so third-party systems get visibility without gaining control.
- The angular-velocity field is defined in the schema as "quaternions per second", which is an unusual convention. Agree on its semantics with consumers, or omit it. [Unverified: check the PDF for the intended meaning.]

### Security and Trust

- Interoperability introduces shared trust surfaces. Brownfield integration, identity and access in mixed fleets, and cybersecurity exposure are risks to plan for. [github](https://github.com/robotic-infrastructure/robot-interoperability)
- Use **`wss://`** (TLS), and authenticate senders with client certificates or tokens. The standard itself defines no authentication.
- Bind each connection to one authenticated identity and one `uuid`. Do not trust the `uuid` field alone.
- Enforce schema validation, message size limits, and rate limits on the receiver.
- Location, path, and error data are operationally sensitive. Restrict who can subscribe to the aggregated view.
- Free-text identity fields (contact details, URIs) are untrusted input. Sanitize them before showing them in a UI.

### Testing and Conformance

- The MassRobotics integration guide's steps are to review the repository README and standard, then implement an AMR sender, using the Python example as a starting point. [massrobotics](https://www.massrobotics.org/wp-content/uploads/2022/07/MassRobotics-InterOperability-Standard-Integration-Steps-05.18.22.pdf)
- Run the repository's receiver and sender with Docker Compose to get a working end-to-end loop before integrating real hardware.
- Validate every outbound message against `AMR_Interop_Standard.json` in CI. Because `additionalProperties` is false, a stray field fails validation.
- Test cases:
  - Missing required fields
  - Out-of-range percentages
  - More than 10 `destinations` or `path` points
  - Duplicate path entries (the schema requires unique items)
  - Reconnect with the same `uuid`
  - Clock skew between sender and receiver
  - Identity sent after status
- Check that `errorCodes` is omitted, rather than empty, during normal operation.

### Limitations and Known Schema Quirks

**Scope limits**

- No tasking, orders, routes, maps, or control. A consumer can observe but cannot act through this interface.
- No negotiation of right-of-way or priority between robots.
- No defined update rate, heartbeat, delivery guarantee, or acknowledgement.
- No definition of how planar datums are shared or calibrated.
- Charger sharing and other robot types, such as arms, were outside the initial scope. [robotics247](https://www.robotics247.com/article/massrobotics_publishes_interoperability_standards_for_autonomous_mobile_robots)

**Quirks visible in the published schema** (all observable in the JSON file)

- `cargoMaxWeight` is described in kilograms but typed as a string.
- `location` names its datum `planarDatum`, while `predictedLocation` uses `planarDatumUUID`.
- A description refers to an `identityAndCapability` message, an older name for the identity report.
- Several descriptions use "AGV" wording even though the standard targets AMRs.
- The report schemas sit under non-standard root keys, which can trip strict-mode validators.
- With `additionalProperties: false` everywhere, vendor-specific extension fields cannot be added without changing the standard.

### Comparison with Adjacent Standards

A 2026 reference framework summarizes the division of roles: VDA 5050 for fleet control and mission coordination, MassRobotics for status sharing and situational awareness, Open-RMF for infrastructure-level integration in buildings, and OPC UA Robotics for structured machine-to-machine communication in industrial contexts. [github](https://github.com/robotic-infrastructure/robot-interoperability)

| Aspect | MassRobotics AMR Interoperability | VDA 5050 | Open-RMF |
| --- | --- | --- | --- |
| Primary purpose | Cross-vendor status visibility | Fleet controller commands and state for one fleet | Multi-fleet and building-infrastructure coordination |
| Direction | Robot to listener (push) | Bidirectional | Bidirectional via fleet adapters |
| Transport | JSON over WebSocket in the reference implementation | JSON over MQTT | ROS 2 based, with adapters |
| Tasking and orders | None | Full order model | Task and traffic framework |
| Maps | Not shared, planar datum reference only | Vehicle-specific, with map distribution from 2.1 | Shared navigation graphs |
| Footprint to implement | Small | Moderate | Larger |

The standards combine naturally. A robot controlled through VDA 5050 can *also* publish MassRobotics reports so that neighboring systems from other vendors see it.

### Common Pitfalls

- **Regenerating the `uuid` on reconnect.** Receivers then see a new robot every time.
- **Mixed datums.** Positions in vendor map frames, mislabeled as the shared datum, produce phantom conflicts.
- **Unnormalized quaternions or wrong angle conventions.** Check yaw sign and the zero-angle direction against the datum.
- **Unit slips.** Speeds are m/s, runtimes are hours, battery is a 0–100 percentage (not 0–1), and weight is kilograms.
- **Sending empty `errorCodes`.** The schema expects the field to be omitted in normal operation.
- **Oversized or duplicate path points.** The 10-item and uniqueness limits are enforced by validators.
- **Treating the connection as presence.** A hung robot can hold its socket open. Use status timestamps and a staleness timeout.
- **Unsynchronized clocks.** Predicted-location timestamps are absolute UTC, so conflict checks silently degrade with skew.
- **Assuming control is possible.** Nothing in the standard lets a consumer command a robot.

**Conclusion**

The MassRobotics AMR Interoperability Standard solves one problem well: it gives mixed-vendor sites a shared, schema-validated way to see where every robot is, what it is doing, and where it is going, without exposing proprietary maps. Its small surface, with an identity report, a status report, and a planar-datum convention, makes it practical to add on top of any robot stack. It does not replace order-and-control standards. In most designs it complements them as the situational-awareness layer.

**Related Topics**

- VDA 5050 for AGV Fleets and gateway bridging to status reports
- Open-RMF fleet adapters and traffic schedules
- OPC UA companion specifications for robotics and mobile robots
- JSON Schema validation pipelines (Ajv, contract testing)
- WebSocket scaling, backpressure, and reconnect strategies
- MQTT bindings for status telemetry
- Site calibration and shared coordinate frames (planar datums, map alignment)
- Clock synchronization for fleets (NTP, PTP)
- Cross-vendor collision awareness and predicted-path conflict detection
- Zero-trust security for multi-vendor robot networks