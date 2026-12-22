## TypeScript and Web Technologies for Robot Interfaces


TypeScript is a statically typed superset of JavaScript that compiles to plain JavaScript. In robotics and automation it is used mainly for **operator interfaces, dashboards, teleoperation consoles, fleet-management frontends, visualization tools, and Node.js-based gateway services**, rather than for real-time control on the robot itself. Web technologies (HTML, CSS, browser APIs, WebSocket, WebRTC, WebGL/WebGPU) let a single interface run on any device with a browser, with no per-platform installation. Library APIs, browser support, and version-specific behavior change frequently, so verify against the documentation for the versions pinned in your `package.json`.

### Why TypeScript and Web Technologies for Robot Interfaces

**Key Points**

- **Zero-install clients:** A browser on a tablet, laptop, or phone can act as the operator console.
- **Static typing:** Message schemas, robot state, and command payloads are checked at compile time, reducing runtime errors in safety-adjacent UI code.
- **Rich ecosystem:** React, Vue, Svelte, Three.js, D3, Zustand, and many charting and mapping libraries.
- **Real-time transports:** WebSocket, WebRTC, Server-Sent Events, and WebTransport support telemetry, video, and command channels.
- **Full-stack sharing:** The same type definitions can be shared between a Node.js backend and a browser frontend.
- **Trade-offs:** Browsers and networks provide no hard real-time guarantees; the JavaScript event loop is single-threaded; and garbage-collection pauses and network jitter are unavoidable. Safety-critical functions (emergency stop, motion limits, collision avoidance) must be enforced on the robot, not in the browser.

### System Architecture

```mermaid
flowchart LR
    subgraph Robot
        ROS[ROS 2 / Robot Software]
        CAM[Camera]
        BR[Bridge: rosbridge / Foxglove Bridge / custom gateway]
        ROS --> BR
        CAM --> BR
    end
    BR -->|WebSocket / WebRTC| GW[Gateway: Node.js / reverse proxy]
    GW -->|WSS + HTTPS| UI[Browser UI: TypeScript + React]
    UI -->|Commands| GW
    GW --> BR
    UI --> VIS[3D view / charts / video]
    GW --> AUTH[(Auth / RBAC)]
    GW --> LOG[(Logs / Recording)]
```

**Key Points**

- Robots normally sit behind NAT or a firewall, so the robot (or an edge gateway) often opens an **outbound** connection to a relay, and browsers connect to the relay.
- A gateway layer centralizes authentication, authorization, rate limiting, and message validation between untrusted browsers and the robot.
- Commands flow browser → gateway → robot; telemetry and video flow in the opposite direction.

### TypeScript Fundamentals for Interface Code

#### Basic Types, Interfaces, and Type Aliases

```typescript
interface Vector3 {
  x: number;
  y: number;
  z: number;
}

interface Pose {
  position: Vector3;
  orientation: { x: number; y: number; z: number; w: number }; // quaternion
}

type RobotMode = "idle" | "manual" | "autonomous" | "fault" | "estop";

interface RobotState {
  id: string;
  mode: RobotMode;
  batteryPct: number;
  pose: Pose;
  timestampMs: number;
}
```

#### Discriminated Unions for Messages

A **discriminated union** uses a shared literal field (the discriminant) so the compiler narrows the type inside a `switch`.

```typescript
type ServerMessage =
| { type: "state"; payload: RobotState }
| { type: "log"; payload: { level: "info" | "warn" | "error"; text: string } }
| { type: "ack"; payload: { commandId: string; ok: boolean; reason?: string } };

function handle(msg: ServerMessage): void {
  switch (msg.type) {
    case "state":
      updateStore(msg.payload);          // payload: RobotState
      break;
    case "log":
      appendLog(msg.payload.level, msg.payload.text);
      break;
    case "ack":
      resolveCommand(msg.payload.commandId, msg.payload.ok);
      break;
    default: {
      const _exhaustive: never = msg;    // compile error if a case is missing
      return _exhaustive;
    }
  }
}
```

#### Generics, Utility Types, and `readonly`

```typescript
type Partialize<T> = { [K in keyof T]?: T[K] };

function clamp<T extends number>(v: T, lo: number, hi: number): number {
  return Math.min(Math.max(v, lo), hi);
}

type Telemetry = Readonly<Pick<RobotState, "id" | "batteryPct" | "timestampMs">>;
```

#### Branded Types for Units

Numbers with different units are all `number` to the compiler. **Branded types** add a compile-time tag to prevent mixing them.

```typescript
type Brand<T, B extends string> = T & { readonly __brand: B };
type Meters = Brand<number, "meters">;
type Radians = Brand<number, "radians">;

const meters = (v: number) => v as Meters;
const radians = (v: number) => v as Radians;

function moveForward(distance: Meters): void { /* ... */ }
moveForward(meters(1.5));
// moveForward(1.5);   // compile error
```

#### Recommended `tsconfig.json` Settings

```plaintext
{
  "compilerOptions": {
    "target": "ES2022",
    "module": "ESNext",
    "moduleResolution": "Bundler",
    "strict": true,
    "noUncheckedIndexedAccess": true,
    "exactOptionalPropertyTypes": true,
    "noImplicitOverride": true,
    "skipLibCheck": true,
    "lib": ["ES2022", "DOM", "DOM.Iterable"],
    "jsx": "react-jsx"
  }
}
```

**Key Points**

- TypeScript types are **erased at compile time**; they provide no runtime protection. Data arriving from a network must be validated at runtime.
- `strict: true` enables the strictness family (`strictNullChecks`, `noImplicitAny`, and others) and is strongly recommended.
- Avoid `any`; prefer `unknown` plus narrowing or schema validation.

### Runtime Validation of Incoming Data

Because a robot or gateway can send malformed data, validate messages at the boundary. Libraries such as **Zod**, Valibot, and io-ts derive TypeScript types from runtime schemas.

```typescript
import { z } from "zod";

const RobotStateSchema = z.object({
  id: z.string().min(1),
  mode: z.enum(["idle", "manual", "autonomous", "fault", "estop"]),
  batteryPct: z.number().min(0).max(100),
  pose: z.object({
    position: z.object({ x: z.number(), y: z.number(), z: z.number() }),
    orientation: z.object({
      x: z.number(), y: z.number(), z: z.number(), w: z.number(),
    }),
  }),
  timestampMs: z.number().int().nonnegative(),
});

type RobotState = z.infer<typeof RobotStateSchema>;

function parseState(raw: unknown): RobotState | null {
  const result = RobotStateSchema.safeParse(raw);
  return result.success ? result.data : null;
}
```

Schema-validation overhead grows with message rate; for high-frequency streams, validate selectively or use binary formats with generated decoders, and measure the cost.

### Real-Time Communication Options

| Transport | Direction | Strengths | Considerations |
| --- | --- | --- | --- |
| HTTP/REST | Request/response | Simple, cacheable, tooling | Not suited to streaming |
| WebSocket | Full duplex | Low overhead, widely supported | Runs over TCP (head-of-line blocking); reconnect logic is your responsibility |
| Server-Sent Events | Server → client | Simple, auto-reconnect | One-way only |
| WebRTC | Peer-to-peer media/data | Low-latency video, UDP-like data channels | Signaling and NAT traversal (STUN/TURN) needed |
| WebTransport | Full duplex over HTTP/3 | Datagrams and streams | Browser and server support still maturing; verify availability |
| MQTT over WebSocket | Pub/sub | Fits IoT brokers | Needs a broker that exposes WebSocket |

### WebSocket Client with Reconnection

```typescript
type Listener = (msg: ServerMessage) => void;

class RobotSocket {
  private ws: WebSocket | null = null;
  private attempt = 0;
  private listeners = new Set<Listener>();
  private closedByUser = false;

  constructor(private url: string) {}

  connect(): void {
    this.closedByUser = false;
    this.ws = new WebSocket(this.url);

    this.ws.onopen = () => { this.attempt = 0; };

    this.ws.onmessage = (ev: MessageEvent<string>) => {
      let data: unknown;
      try { data = JSON.parse(ev.data); } catch { return; }
      // validate with a schema here before trusting the shape
      this.listeners.forEach((l) => l(data as ServerMessage));
    };

    this.ws.onclose = () => {
      if (this.closedByUser) return;
      const base = Math.min(30_000, 500 * 2 ** this.attempt++);
      const delay = base / 2 + Math.random() * (base / 2); // jitter
      setTimeout(() => this.connect(), delay);
    };

    this.ws.onerror = () => this.ws?.close();
  }

  subscribe(l: Listener): () => void {
    this.listeners.add(l);
    return () => this.listeners.delete(l);
  }

  send(obj: unknown): boolean {
    if (this.ws?.readyState !== WebSocket.OPEN) return false;
    this.ws.send(JSON.stringify(obj));
    return true;
  }

  close(): void { this.closedByUser = true; this.ws?.close(); }
}
```

**Key Points**

- Use `wss://` (TLS) in any non-local deployment.
- Exponential backoff with jitter avoids reconnect storms after an outage.
- Browsers do not expose WebSocket ping/pong frames to JavaScript; implement application-level heartbeats to detect half-open connections.
- Drop or coalesce stale telemetry rather than queueing indefinitely when the UI falls behind (back-pressure).

### Connecting to ROS 2 from the Browser

| Approach | Description | Notes |
| --- | --- | --- |
| `rosbridge_suite` + `roslibjs` | JSON over WebSocket bridging ROS topics, services, and actions | Widely used; JSON overhead for high-rate or large messages |
| Foxglove Bridge / Foxglove SDK | WebSocket server exposing ROS data to Foxglove Studio or custom clients | Efficient binary transport; check current protocol docs |
| Custom gateway (Node.js/Python/C++) | Application-specific REST/WebSocket API | Best control over schema and security |
| Zenoh / MQTT bridges | Pub/sub via a router or broker | Useful for multi-robot and WAN topologies |

```typescript
import ROSLIB from "roslib";

const ros = new ROSLIB.Ros({ url: "ws://robot.local:9090" });

ros.on("connection", () => console.log("connected"));
ros.on("error", (e) => console.error("rosbridge error", e));

const odom = new ROSLIB.Topic({
  ros,
  name: "/odom",
  messageType: "nav_msgs/msg/Odometry",   // ROS 2 type naming
  throttle_rate: 100,                      // ms between messages
  queue_length: 1,
});
odom.subscribe((m) => { /* update UI */ });

const cmdVel = new ROSLIB.Topic({
  ros,
  name: "/cmd_vel",
  messageType: "geometry_msgs/msg/Twist",
});
cmdVel.publish(new ROSLIB.Message({
  linear:  { x: 0.2, y: 0, z: 0 },
  angular: { x: 0, y: 0, z: 0.0 },
}));
```

Type-name formats, options, and the `roslib` import style differ across `roslibjs` versions and between ROS 1 and ROS 2; consult the current package documentation. Type definitions may come from `@types/roslib` or from the library itself depending on version.

**Key Points**

- Exposing rosbridge without authentication and TLS on an untrusted network is a serious security risk; place it behind an authenticated gateway or VPN.
- Throttle and downsample high-rate topics (point clouds, images) before they reach the browser.
- Publishing velocity commands from a browser requires a deadman/timeout mechanism on the robot (see Safety below).

### Frontend Frameworks and State Management

#### React with a Typed Store (Zustand)

```typescript
import { create } from "zustand";

interface FleetStore {
  robots: Record<string, RobotState>;
  selectedId: string | null;
  upsert: (s: RobotState) => void;
  select: (id: string | null) => void;
}

export const useFleet = create<FleetStore>((set) => ({
  robots: {},
  selectedId: null,
  upsert: (s) => set((st) => ({ robots: { ...st.robots, [s.id]: s } })),
  select: (id) => set({ selectedId: id }),
}));
```

```tsx
import { useEffect } from "react";

export function BatteryBadge({ id }: { id: string }) {
  const battery = useFleet((s) => s.robots[id]?.batteryPct);
  if (battery === undefined) return <span>--</span>;
  const level = battery < 20 ? "low" : battery < 50 ? "mid" : "ok";
  return <span className={`badge badge-${level}`}>{battery.toFixed(0)}%</span>;
}

export function useTelemetry(socket: RobotSocket) {
  const upsert = useFleet((s) => s.upsert);
  useEffect(() => {
    const off = socket.subscribe((m) => { if (m.type === "state") upsert(m.payload); });
    socket.connect();
    return () => { off(); socket.close(); };
  }, [socket, upsert]);
}
```

| Framework | Notes |
| --- | --- |
| React | Largest ecosystem; hooks and component model |
| Vue | Approachable reactivity system |
| Svelte | Compile-time reactivity, small bundles |
| Angular | Opinionated, batteries-included, strong typing culture |
| Solid | Fine-grained reactivity |

**Key Points**

- Subscribe components to narrow slices of state (selectors) so a 50 Hz telemetry stream does not re-render the entire page.
- Decouple **data rate** from **render rate**: buffer incoming messages and render on `requestAnimationFrame` or at a fixed UI rate (for example 10–30 Hz).

```typescript
let latest: RobotState | null = null;
socket.subscribe((m) => { if (m.type === "state") latest = m.payload; });

function frame() {
  if (latest) { renderPose(latest.pose); latest = null; }
  requestAnimationFrame(frame);
}
requestAnimationFrame(frame);
```

### Visualization

#### Time-Series Charts

Libraries such as uPlot, Chart.js, Apache ECharts, D3, and Plotly render telemetry plots. High-rate streams benefit from canvas or WebGL renderers and fixed-size ring buffers.

```typescript
class RingBuffer {
  private buf: Float64Array;
  private head = 0;
  private size = 0;
  constructor(private capacity: number) { this.buf = new Float64Array(capacity); }

  push(v: number): void {
    this.buf[this.head] = v;
    this.head = (this.head + 1) % this.capacity;
    this.size = Math.min(this.size + 1, this.capacity);
  }

  toArray(): number[] {
    const out: number[] = [];
    const start = (this.head - this.size + this.capacity) % this.capacity;
    for (let i = 0; i < this.size; i++) out.push(this.buf[(start + i) % this.capacity]!);
    return out;
  }
}
```

#### 2D Map and Trajectory on Canvas

```typescript
function drawRobot(ctx: CanvasRenderingContext2D, x: number, y: number, heading: number, scale: number) {
  ctx.save();
  ctx.translate(x * scale, -y * scale);   // flip y: screen y grows downward
  ctx.rotate(-heading);
  ctx.beginPath();
  ctx.moveTo(12, 0); ctx.lineTo(-8, 7); ctx.lineTo(-8, -7); ctx.closePath();
  ctx.fillStyle = "#1e88e5";
  ctx.fill();
  ctx.restore();
}
```

A world-to-screen transform is commonly written as an affine mapping:

$$\begin{bmatrix} u \\ v \\ 1 \end{bmatrix} = \begin{bmatrix} s & 0 & c_x \\ 0 & -s & c_y \\ 0 & 0 & 1 \end{bmatrix} \begin{bmatrix} x \\ y \\ 1 \end{bmatrix}$$

where $s$ is pixels per meter and $(c_x, c_y)$ is the pixel location of the world origin. The negative $s$ in the second row accounts for the screen's downward-growing $y$ axis.

#### 3D Visualization with Three.js

```typescript
import * as THREE from "three";

const scene = new THREE.Scene();
const camera = new THREE.PerspectiveCamera(60, innerWidth / innerHeight, 0.1, 100);
camera.position.set(3, 3, 3);
camera.lookAt(0, 0, 0);

const renderer = new THREE.WebGLRenderer({ antialias: true });
renderer.setSize(innerWidth, innerHeight);
document.body.appendChild(renderer.domElement);

const robot = new THREE.Mesh(
  new THREE.BoxGeometry(0.5, 0.3, 0.2),
  new THREE.MeshStandardMaterial({ color: 0x1e88e5 }),
);
scene.add(robot, new THREE.AmbientLight(0xffffff, 0.8), new THREE.GridHelper(10, 10));

// ROS uses Z-up (REP 103); three.js is Y-up by default. Convert or rotate the root group.
function setPose(p: Pose): void {
  robot.position.set(p.position.x, p.position.z, -p.position.y); // Z-up -> Y-up mapping
  robot.quaternion.set(p.orientation.x, p.orientation.z, -p.orientation.y, p.orientation.w);
}

renderer.setAnimationLoop(() => renderer.render(scene, camera));
```

Coordinate-frame conventions differ between robotics (ROS REP 103: X forward, Y left, Z up) and graphics libraries (Three.js: Y up). Verify the mapping with a known asymmetric test object before trusting it.

Robot models can be loaded from URDF (for example with `urdf-loader`) or exported glTF assets.

### Video Streaming and Teleoperation

| Method | Latency (typical, [Inference]) | Notes |
| --- | --- | --- |
| MJPEG over HTTP | Low to moderate | Simple `<img>` tag; high bandwidth |
| WebRTC | Lowest of the listed options | Adaptive bitrate, needs signaling and STUN/TURN |
| HLS / DASH | Seconds | Scales to many viewers; unsuitable for teleoperation |
| WebCodecs + WebSocket | Low | Custom decoding pipeline; browser support varies |

Latency figures depend on network, encoder settings, and hardware and should be measured on the target deployment.

```typescript
async function startWebRTC(videoEl: HTMLVideoElement, signal: (offer: RTCSessionDescriptionInit) => Promise<RTCSessionDescriptionInit>) {
  const pc = new RTCPeerConnection({ iceServers: [{ urls: "stun:stun.l.google.com:19302" }] });
  pc.addTransceiver("video", { direction: "recvonly" });
  pc.ontrack = (ev) => { videoEl.srcObject = ev.streams[0] ?? null; };

  const offer = await pc.createOffer();
  await pc.setLocalDescription(offer);
  const answer = await signal(pc.localDescription!);   // exchange via your signaling channel
  await pc.setRemoteDescription(answer);
  return pc;
}
```

```mermaid
sequenceDiagram
    participant B as Browser
    participant S as Signaling Server
    participant R as Robot (WebRTC peer)
    B->>S: Offer (SDP)
    S->>R: Forward offer
    R->>S: Answer (SDP)
    S->>B: Forward answer
    B->>R: ICE candidates (via STUN/TURN)
    R->>B: ICE candidates
    R-->>B: Video stream (SRTP)
    B-->>R: Commands (data channel)
```

### Operator Input: Gamepad, Keyboard, and Touch

```typescript
function pollGamepad(send: (v: { linear: number; angular: number }) => void) {
  const pads = navigator.getGamepads();
  const gp = pads[0];
  if (gp) {
    const dead = (v: number) => (Math.abs(v) < 0.1 ? 0 : v);   // dead zone
    const linear = -dead(gp.axes[1] ?? 0) * 0.5;               // m/s, scaled
    const angular = -dead(gp.axes[0] ?? 0) * 1.0;              // rad/s
    send({ linear, angular });
  }
}
setInterval(() => pollGamepad((v) => socket.send({ type: "cmd_vel", ...v })), 50); // 20 Hz
```

**Key Points**

- Apply dead zones, scaling, and maximum limits in the UI **and** enforce the same limits on the robot.
- Send commands at a fixed rate rather than only on change, so a lost connection is detectable by absence of messages.
- The Gamepad API's `navigator.getGamepads()` snapshot must be polled; button and axis mappings vary by controller.

### Safety and Fault Handling

```mermaid
stateDiagram-v2
    [*] --> Disconnected
    Disconnected --> Connected: link up
    Connected --> Armed: operator arms (explicit confirm)
    Armed --> Driving: deadman held + commands flowing
    Driving --> Armed: deadman released / command timeout
    Armed --> Connected: disarm
    Driving --> EStop: e-stop pressed
    Armed --> EStop: e-stop pressed
    Connected --> Disconnected: link lost
    Driving --> Disconnected: link lost (robot self-stops)
    EStop --> Connected: reset after physical verification
```

**Key Points**

- **The robot must fail safe independently of the browser.** Implement a command watchdog on the robot: if no valid command arrives within a timeout, stop motion.
- A software e-stop button in a web page is an **auxiliary** control; it does not replace a certified hardware emergency stop, and it depends on network and browser availability.
- Require explicit arming, show connection quality and latency prominently, and disable motion controls when telemetry is stale.
- Attach a sequence number and timestamp to commands so the robot can discard old or duplicated messages.
- Compliance requirements (for example, ISO 10218, ISO 13849, IEC 61508) apply to the overall system and are outside what a web UI can satisfy alone.

```typescript
function isStale(state: RobotState, maxAgeMs = 500): boolean {
  return Date.now() - state.timestampMs > maxAgeMs;   // assumes synchronized clocks; otherwise track receive time
}
```

### Node.js Gateway and Backend Services

```typescript
import { WebSocketServer, WebSocket } from "ws";
import http from "node:http";
import { z } from "zod";

const CommandSchema = z.object({
  type: z.literal("cmd_vel"),
  seq: z.number().int(),
  linear: z.number().min(-1).max(1),
  angular: z.number().min(-2).max(2),
});

const server = http.createServer((_req, res) => { res.writeHead(200).end("ok"); });
const wss = new WebSocketServer({ server, maxPayload: 64 * 1024 });

wss.on("connection", (client: WebSocket, req) => {
  // authenticate here: verify token from a cookie, header, or first message
  client.on("message", (raw) => {
    let json: unknown;
    try { json = JSON.parse(raw.toString()); } catch { return client.close(1003); }
    const parsed = CommandSchema.safeParse(json);
    if (!parsed.success) return;            // reject malformed or out-of-range commands
    forwardToRobot(parsed.data);            // application-specific
  });
});

server.listen(8080);
```

**Key Points**

- Clamp and validate commands server-side; never trust client-provided limits.
- Set `maxPayload`, rate limits, and idle timeouts to resist abusive clients.
- Alternatives to `ws`: Socket.IO (adds rooms, fallbacks, and its own protocol), uWebSockets.js, Fastify with `@fastify/websocket`, and runtimes such as Deno and Bun.
- tRPC or GraphQL can provide end-to-end typed APIs for non-streaming operations.

### Shared Types and Schemas Across the Stack

```plaintext
fleet-ui/
├── package.json            (workspaces)
├── packages/
│   ├── protocol/           shared Zod schemas and inferred TS types
│   ├── gateway/            Node.js service
│   └── web/                React app (Vite)
└── tsconfig.base.json
```

Options for language-neutral contracts, when firmware or robot code is not TypeScript:

- **JSON Schema / OpenAPI** with generators such as `openapi-typescript`.
- **Protocol Buffers** with `ts-proto` or `protobuf-ts` for compact binary messages.
- **ROS message definitions** converted to TypeScript types by code generators (community tooling; verify maturity).

### Progressive Web Apps, Offline, and Mobile

- **Service Workers** cache the application shell so the console loads on a poor or air-gapped network.
- **PWA manifest** enables installation on tablets and full-screen kiosk mode.
- **Web Bluetooth and Web Serial APIs** allow direct browser access to nearby devices; support is largely limited to Chromium-based browsers and requires a secure context and user permission.
- **Wrappers:** Capacitor, Tauri, and Electron package a web UI as a native or desktop app, gaining access to native APIs at the cost of size and maintenance.

```typescript
const port = await (navigator as any).serial.requestPort();   // typings: @types/w3c-web-serial
await port.open({ baudRate: 115200 });
const writer = port.writable.getWriter();
await writer.write(new TextEncoder().encode("STATUS?\n"));
writer.releaseLock();
```

### Performance Considerations

- Keep the main thread free: move heavy parsing (point clouds, large binary messages) into **Web Workers**; transfer `ArrayBuffer`s with `postMessage(..., [buffer])` to avoid copying.
- Use **binary formats** (`ArrayBuffer`, `DataView`, MessagePack, Protobuf, CBOR) instead of JSON for high-rate or large data.
- Use **OffscreenCanvas** and **WebGL/WebGPU** for rendering heavy scenes; WebGPU availability varies by browser and platform.
- Virtualize long lists (logs, message tables) so only visible rows are in the DOM.
- Profile with browser DevTools Performance panel before optimizing.

```typescript
// worker.ts
self.onmessage = (ev: MessageEvent<ArrayBuffer>) => {
  const view = new Float32Array(ev.data);
  // decode point cloud, downsample...
  const out = view.slice(0, 30_000);
  (self as unknown as Worker).postMessage(out.buffer, [out.buffer]);
};
```

A simple estimate for the bandwidth of a telemetry stream is

$$B = f \cdot s \cdot 8$$

where $B$ is bits per second, $f$ is the message rate in Hz, and $s$ is the message size in bytes. For example, 50 Hz with 200-byte messages is $50 \times 200 \times 8 = 80{,}000$ bits/s per robot before protocol overhead, which multiplies across a fleet.

### Security

**Key Points**

- **Transport:** HTTPS and WSS everywhere; HSTS on public deployments.
- **Authentication and authorization:** OIDC/OAuth 2.0 with short-lived tokens; role-based access control (viewer, operator, admin) enforced at the gateway; per-robot permissions.
- **Browser protections:** Content Security Policy, `SameSite` cookies, CSRF defenses for cookie-based sessions, and validated `Origin` headers on WebSocket upgrade requests to mitigate cross-site WebSocket hijacking.
- **Token handling:** Browsers cannot set arbitrary headers on the `WebSocket` constructor; use short-lived tickets in the query string, cookies, or an initial authentication message, and avoid logging URLs containing secrets.
- **Input validation:** Validate and clamp all commands server-side; sanitize any text rendered from robot logs to prevent XSS (React escapes by default, but `dangerouslySetInnerHTML` bypasses it).
- **Supply chain:** Pin dependencies with a lockfile, run `npm audit` or equivalent, and review transitive dependencies.
- **Audit logging:** Record who issued which command to which robot and when.

### Tooling and Build Pipeline

| Tool | Purpose |
| --- | --- |
| Vite, esbuild, webpack | Bundling and dev server |
| `tsc --noEmit` | Type checking (bundlers such as Vite and esbuild strip types without checking them) |
| ESLint with `typescript-eslint`, Biome | Linting and formatting |
| Vitest, Jest | Unit tests |
| Playwright, Cypress | End-to-end browser tests |
| Storybook | Component development and visual review |
| pnpm, npm, yarn | Package management, workspaces |

```plaintext
# Typical scripts
npm run dev          # vite dev server
npm run typecheck    # tsc --noEmit
npm run lint         # eslint .
npm run test         # vitest run
npm run build        # production bundle
```

### Testing

```typescript
import { describe, it, expect } from "vitest";

describe("parseState", () => {
  it("rejects out-of-range battery values", () => {
    const bad = { id: "r1", mode: "idle", batteryPct: 150, pose: samplePose, timestampMs: 1 };
    expect(parseState(bad)).toBeNull();
  });

  it("accepts a valid state", () => {
    const ok = { id: "r1", mode: "idle", batteryPct: 80, pose: samplePose, timestampMs: 1 };
    expect(parseState(ok)).not.toBeNull();
  });
});
```

**Key Points**

- Build a **mock robot** (a Node.js WebSocket server that emits synthetic telemetry and acknowledges commands) so the UI can be developed and tested without hardware.
- Test failure paths explicitly: dropped connections, stale data, malformed messages, delayed acknowledgments, and out-of-order sequences.
- Use Playwright to script end-to-end scenarios against the mock robot, including arming, driving, and e-stop flows.
- Replaying recorded logs (for example from MCAP or rosbag files) is useful for regression testing visualizations.

### Accessibility and Usability

- Use semantic HTML, keyboard navigation, sufficient color contrast, and ARIA attributes for dynamic status indicators (WCAG guidelines).
- Do not rely on color alone to communicate fault or mode states; add icons and text.
- Make critical controls large, visually distinct, and hard to trigger accidentally (confirmation for dangerous actions), and keep the e-stop control persistently visible.
- Show data freshness and connection quality so operators can judge how much to trust what they see.

### Comparison with Other Interface Technologies

| Technology | Strengths | Considerations |
| --- | --- | --- |
| TypeScript + Web | Cross-platform, rich UI, fast iteration | No real-time guarantees, browser constraints |
| Qt (C++/QML) / PySide | Native performance, integrates with C++ robot code | Deployment and licensing considerations, less web-friendly |
| Python (Dash, Streamlit, Gradio) | Fast dashboards for data science | Limited custom real-time UI control |
| Foxglove Studio / RViz | Purpose-built robotics visualization | Less customizable for bespoke operator workflows |
| Unity / Unreal | High-fidelity 3D and digital twins | Heavy runtime, different skill set |
| Flutter / React Native | Native mobile apps | Robotics library support is limited |

### Best Practices Checklist

- Enable `strict` TypeScript and validate every message from the network at runtime.
- Model messages as discriminated unions with exhaustive `switch` handling.
- Use branded types or clearly named fields to prevent unit and frame mix-ups.
- Decouple data rate from render rate, and throttle or downsample at the source.
- Send commands at a fixed rate with sequence numbers, and enforce a command watchdog on the robot.
- Treat the browser as untrusted: authenticate, authorize, validate, and clamp at the gateway and again on the robot.
- Keep safety functions on the robot and in certified hardware; the web UI is a supervisory interface.
- Display staleness, latency, and connection state prominently.
- Develop against a mock robot and test failure scenarios, not only the happy path.
- Pin dependencies, run type checks and audits in CI, and verify browser API support for your target devices.

**Conclusion**

TypeScript and modern web technologies provide a productive, portable foundation for robot operator interfaces, fleet dashboards, teleoperation consoles, and visualization tools. Static typing combined with runtime schema validation makes message handling more reliable, while WebSocket, WebRTC, Canvas, WebGL, and Web Workers supply the real-time communication and rendering capabilities needed for telemetry and video. The essential design principle is separation of concerns: the browser handles presentation and operator intent, a gateway enforces authentication, validation, and limits, and the robot retains authority over safety-critical behavior through watchdogs, hardware e-stops, and local limit enforcement. Library APIs, browser capabilities, and protocol details evolve quickly and should be verified against current documentation for your chosen versions.

**Related Topics**

- ROS 2 Web Bridges (rosbridge, Foxglove Bridge, Zenoh)
- WebRTC Signaling, STUN/TURN, and Low-Latency Video Pipelines
- Three.js and URDF Visualization for Robot Models
- WebAssembly for Browser-Side Robotics Computation
- WebGPU for Point Cloud and Map Rendering
- Fleet Management Dashboards and Map Visualization (Leaflet, MapLibre)
- OAuth 2.0/OIDC and RBAC for Operator Consoles
- MCAP and Rosbag Replay in Web Tools
- Electron and Tauri for Desktop Operator Applications
- Digital Twins and Simulation Front-Ends