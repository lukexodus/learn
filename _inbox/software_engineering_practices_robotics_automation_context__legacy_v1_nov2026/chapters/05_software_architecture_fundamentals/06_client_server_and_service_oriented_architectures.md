## Client Server and Service Oriented Architectures


### Overview

**Client-Server architecture** divides a system into two roles: **servers**, which own resources or capabilities and expose them through a defined interface, and **clients**, which initiate requests to use those capabilities. The server waits for requests; the client decides when to ask. This asymmetry is one of the oldest and most widely used structuring principles in distributed software.

**Service-Oriented Architecture (SOA)** generalizes the idea: a system is composed of **services**, which are self-contained units of business or technical capability, each with a published contract, that are discoverable and composable by many consumers. A service is both a server (to its consumers) and frequently a client (of other services). SOA emphasizes contract-first design, loose coupling, reuse, and composition. Modern descendants include **microservices** and API-centric designs.

In robotics and automation, both styles are pervasive:

- A robot arm controller exposes a motion interface to a cell controller (client-server).
- A ROS 2 service or action server offers computation or long-running behaviors to any client node.
- An OPC UA server publishes machine data and methods to MES, SCADA, and analytics clients.
- A fleet management platform exposes APIs that robots, dashboards, and warehouse systems consume.
- Cloud-based perception, map management, and firmware update services are consumed by edge devices.

**Key Points**

- Client-server separates roles by initiative: clients request, servers respond.
- SOA packages capabilities as services with explicit, technology-neutral contracts that support discovery and composition.
- Interaction can be synchronous (request/response) or asynchronous (callbacks, polling, messaging); the choice affects latency, coupling, and failure behavior.
- Network calls fail in ways local calls do not: latency, partial failure, timeouts, and duplicates must be designed for explicitly.
- Statelessness, idempotency, and versioned contracts are the main enablers of scalability and independent evolution.
- Hard real-time control and safety functions generally should not depend on general-purpose network service calls.

---

### Part 1: Client-Server Architecture

#### 1.1 Core Concepts

| Concept | Definition | Robotics Example |
| --- | --- | --- |
| **Client** | Component that initiates requests | Operator HMI, mission planner node, fleet dashboard |
| **Server** | Component that listens for and processes requests | Motion server on a robot controller, map server, OPC UA server |
| **Request** | Message asking for an operation or data | `MoveTo(pose)`, `GetBatteryState` |
| **Response** | Result or error returned to the client | Success status, trajectory, error code |
| **Protocol** | Rules governing message format and exchange | HTTP, gRPC, OPC UA, ROS 2 service protocol, Modbus TCP |
| **Session / connection** | Context binding a client to a server for a duration | TCP connection, authenticated session |
| **Endpoint** | Addressable location where a service is reachable | `https://fleet.example.com/api/v1/robots` |

#### 1.2 Basic Structure

```mermaid
sequenceDiagram
    participant C as Client (Operator HMI)
    participant S as Server (Robot Controller)
    C->>S: Request: GetStatus
    S-->>C: Response: status = READY
    C->>S: Request: StartProgram(id=12)
    S-->>C: Response: accepted
    S-->>C: Notification: ProgramFinished
```

#### 1.3 Two-Tier, Three-Tier, and N-Tier Structures

| Structure | Description | Robotics Example |
| --- | --- | --- |
| **Two-tier** | Client talks directly to a server holding logic and data | HMI connects directly to a PLC or robot controller |
| **Three-tier** | Presentation, application logic, and data tiers separated | Web UI, fleet-management application server, database |
| **N-tier** | Additional tiers such as gateways, caches, and edge layers | Robot, edge gateway, cloud API, analytics store |

```mermaid
flowchart LR
    UI["Presentation Tier: Web Dashboard"] --> APP["Application Tier: Fleet Management Server"]
    APP --> DB[("Data Tier: Mission and Telemetry Database")]
    APP --> GW["Edge Gateway"]
    GW --> R1["Robot 1"]
    GW --> R2["Robot 2"]
```

#### 1.4 Thin vs. Thick Clients

| Aspect | Thin Client | Thick (Rich) Client |
| --- | --- | --- |
| Logic location | Mostly on the server | Substantial logic on the client |
| Robustness to server outage | Low | Higher (can operate with cached data) |
| Update management | Centralized | Distributed, needs deployment mechanism |
| Robotics example | Browser-based dashboard | Robot-side agent that caches missions and operates offline |

Robots frequently act as thick clients of cloud services because connectivity is intermittent and local autonomy must continue during outages.

#### 1.5 Stateful vs. Stateless Servers

| Property | Stateful Server | Stateless Server |
| --- | --- | --- |
| Client context | Server remembers between requests | Each request carries all needed context |
| Scaling | Harder; requests tied to a specific instance or shared session store | Easier; any instance can serve any request |
| Recovery after crash | State may be lost | Simple restart |
| Example | Teach-pendant session with a locked robot | REST query for robot list |

Physical devices are inherently stateful (position, mode, held object). A common approach keeps the device state authoritative in the device or a device-facing service, and keeps the surrounding API layers stateless.

#### 1.6 Communication Styles

| Style | Behavior | Suitable For |
| --- | --- | --- |
| **Synchronous request/response** | Client blocks until reply | Short queries and commands |
| **Asynchronous request/response** | Client continues; response delivered by callback or future | Non-blocking UIs, moderate-latency operations |
| **Long-running operation** | Server returns a handle; client polls or subscribes for progress | Navigation, calibration, firmware update |
| **Streaming** | Server or client sends a sequence of messages over a connection | Telemetry streams, live logs |
| **Callback / notification** | Server pushes updates to registered clients | Alarms, state changes |

#### 1.7 Fundamental Fallacies of Distributed Computing

Client-server code that treats remote calls like local calls tends to fail in the field. The classic list of misconceptions includes assuming that the network is reliable, latency is zero, bandwidth is infinite, the network is secure, topology does not change, there is one administrator, transport cost is zero, and the network is homogeneous. Each maps to concrete design work: timeouts, retries, compression, authentication, discovery, and versioning.

---

### Part 2: Client-Server Implementation Examples

#### 2.1 A Minimal TCP Command Server and Client (Python)

**Example**

```python
import socket
import threading
import json
import time


def serve(host="127.0.0.1", port=5055):
    srv = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind((host, port))
    srv.listen()
    conn, _ = srv.accept()
    with conn:
        data = conn.recv(4096)
        request = json.loads(data.decode())
        if request["op"] == "get_status":
            reply = {"ok": True, "state": "READY", "battery": 87}
        else:
            reply = {"ok": False, "error": "unknown_op"}
        conn.sendall(json.dumps(reply).encode())
    srv.close()


t = threading.Thread(target=serve, daemon=True)
t.start()
time.sleep(0.2)

cli = socket.create_connection(("127.0.0.1", 5055), timeout=2.0)
cli.sendall(json.dumps({"op": "get_status"}).encode())
print(json.loads(cli.recv(4096).decode()))
cli.close()
```

**Output**

```text
{'ok': True, 'state': 'READY', 'battery': 87}
```

This sketch omits message framing (a single `recv` may not return a complete message), authentication, and error handling. Production protocols define framing explicitly, for example with length prefixes.

#### 2.2 An HTTP Server for Robot Status (Python, standard library)

**Example**

```python
from http.server import BaseHTTPRequestHandler, HTTPServer
import json

ROBOTS = {"amr07": {"state": "IDLE", "battery": 63}}


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        parts = self.path.strip("/").split("/")
        if len(parts) == 3 and parts[:2] == ["v1", "robots"]:
            robot = ROBOTS.get(parts[2])
            if robot is None:
                self._send(404, {"error": "not_found"})
            else:
                self._send(200, {"id": parts[2], **robot})
        else:
            self._send(400, {"error": "bad_request"})

    def _send(self, code, body):
        payload = json.dumps(body).encode()
        self.send_response(code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(payload)))
        self.end_headers()
        self.wfile.write(payload)


if __name__ == "__main__":
    HTTPServer(("127.0.0.1", 8080), Handler).serve_forever()
```

A request to `GET /v1/robots/amr07` would return a JSON body such as `{"id": "amr07", "state": "IDLE", "battery": 63}`. Frameworks such as FastAPI, Flask, or gRPC servers are typically used in practice.

#### 2.3 ROS 2 Service Server and Client

ROS 2 services implement synchronous-style request/response between nodes; actions extend the model for long-running goals with feedback and cancellation. Exact API details vary by distribution.

```python
import rclpy
from rclpy.node import Node
from example_interfaces.srv import AddTwoInts


class AddServer(Node):
    def __init__(self):
        super().__init__("add_server")
        self.create_service(AddTwoInts, "add_two_ints", self._handle)

    def _handle(self, request, response):
        response.sum = request.a + request.b
        return response


class AddClient(Node):
    def __init__(self):
        super().__init__("add_client")
        self._cli = self.create_client(AddTwoInts, "add_two_ints")

    def call(self, a, b):
        self._cli.wait_for_service(timeout_sec=2.0)
        req = AddTwoInts.Request()
        req.a, req.b = a, b
        future = self._cli.call_async(req)
        rclpy.spin_until_future_complete(self, future, timeout_sec=2.0)
        return future.result()
```

Using the asynchronous call with a timeout avoids blocking the executor indefinitely if the server disappears.

---

### Part 3: Resilient Client Design

#### 3.1 Timeouts, Retries, and Backoff

| Mechanism | Purpose | Caution |
| --- | --- | --- |
| **Timeout** | Bound the wait for a reply | Choose per operation; too short causes false failures |
| **Retry** | Recover from transient errors | Only safe for idempotent operations, or with deduplication |
| **Exponential backoff with jitter** | Avoid synchronized retry storms | Bound the maximum delay and attempts |
| **Circuit breaker** | Stop calling a failing server temporarily | Needs a defined half-open probing policy |
| **Fallback** | Use a degraded alternative | Must be safe for the physical process |
| **Bulkhead** | Isolate resources per dependency | Prevents one slow service from exhausting all threads |

**Example: Retry with backoff and a circuit breaker**

```python
import random
import time


class CircuitOpen(Exception):
    pass


class Breaker:
    def __init__(self, failure_threshold=3, reset_after_s=5.0):
        self.failure_threshold = failure_threshold
        self.reset_after_s = reset_after_s
        self.failures = 0
        self.opened_at = None

    def allow(self):
        if self.opened_at is None:
            return True
        if time.monotonic() - self.opened_at >= self.reset_after_s:
            return True  # half-open: allow a probe
        return False

    def record_success(self):
        self.failures = 0
        self.opened_at = None

    def record_failure(self):
        self.failures += 1
        if self.failures >= self.failure_threshold:
            self.opened_at = time.monotonic()


def call_with_resilience(fn, breaker, max_attempts=4, base_delay_s=0.1):
    for attempt in range(1, max_attempts + 1):
        if not breaker.allow():
            raise CircuitOpen("circuit open; skipping call")
        try:
            result = fn()
            breaker.record_success()
            return result
        except Exception:
            breaker.record_failure()
            if attempt == max_attempts:
                raise
            delay = base_delay_s * (2 ** (attempt - 1))
            time.sleep(delay + random.uniform(0, delay / 2))


attempts = {"n": 0}


def flaky():
    attempts["n"] += 1
    if attempts["n"] < 3:
        raise ConnectionError("transient")
    return "ok"


print(call_with_resilience(flaky, Breaker()))
print("attempts:", attempts["n"])
```

**Output**

```text
ok
attempts: 3
```

#### 3.2 Idempotency for Commands

A retried command may execute twice if the first reply was lost. Two common remedies are idempotent operation design ("set target position to X" rather than "move by +X") and idempotency keys that let the server detect duplicates.

**Example**

```python
class CommandServer:
    def __init__(self):
        self._results = {}
        self.position = 0.0

    def move_to(self, idempotency_key: str, target: float):
        if idempotency_key in self._results:
            return self._results[idempotency_key]   # replay stored result
        self.position = target
        result = {"status": "done", "position": self.position}
        self._results[idempotency_key] = result
        return result


s = CommandServer()
print(s.move_to("req-1", 1.5))
print(s.move_to("req-1", 1.5))   # duplicate retry: no second execution
```

**Output**

```text
{'status': 'done', 'position': 1.5}
{'status': 'done', 'position': 1.5}
```

---

### Part 4: Service-Oriented Architecture

#### 4.1 Definition and Principles

A **service** is a self-contained unit of functionality with a well-defined, implementation-independent contract. SOA principles, as commonly described, include:

| Principle | Meaning |
| --- | --- |
| **Standardized service contract** | Services describe capabilities through a formal contract |
| **Loose coupling** | Consumers depend on the contract, not on implementation or location |
| **Abstraction** | Internals are hidden behind the contract |
| **Reusability** | Services are designed for use by multiple consumers |
| **Autonomy** | A service controls its own logic, data, and runtime environment |
| **Statelessness** | Services minimize retained per-consumer state between calls |
| **Discoverability** | Services can be located and understood through metadata or a registry |
| **Composability** | Services can be combined into larger services or workflows |

#### 4.2 SOA Roles

```mermaid
flowchart TD
    REG["Service Registry / Discovery"]
    PROV["Service Provider (Path Planning Service)"]
    CONS["Service Consumer (Mission Manager)"]
    PROV -->|1. Publish contract and endpoint| REG
    CONS -->|2. Look up service| REG
    REG -->|3. Return endpoint and contract| CONS
    CONS -->|4. Invoke service| PROV
    PROV -->|5. Return result| CONS
```

| Role | Responsibility |
| --- | --- |
| **Service provider** | Implements and hosts the service; publishes its contract |
| **Service consumer** | Locates and invokes services |
| **Service registry** | Catalogs available services and their metadata |
| **Service bus / gateway (optional)** | Mediates routing, transformation, security, and monitoring |

#### 4.3 Service Layers in a Robotics Context

| Layer | Example Services |
| --- | --- |
| **Device / capability services** | Gripper service, camera service, drive service |
| **Skill services** | Grasp object, navigate to pose, scan barcode |
| **Task / process services** | Pick-and-place task, pallet-building task |
| **Business services** | Order fulfillment, inventory reconciliation |
| **Platform services** | Authentication, logging, configuration, firmware update |

```mermaid
flowchart TD
    B["Business Services: Order Fulfillment"]
    T["Task Services: Pick and Place"]
    S["Skill Services: Grasp, Navigate, Scan"]
    D["Device Services: Gripper, Camera, Drive"]
    P["Platform Services: Auth, Logging, Config"]
    B --> T
    T --> S
    S --> D
    B -.-> P
    T -.-> P
    S -.-> P
```

#### 4.4 Service Contracts

A contract specifies operations, message schemas, and behavior. Common contract technologies:

| Technology | Contract Format | Style |
| --- | --- | --- |
| **REST / HTTP** | OpenAPI description | Resource-oriented, uses HTTP verbs and status codes |
| **gRPC** | Protocol Buffers `.proto` | Binary, strongly typed, supports streaming |
| **SOAP / WSDL** | WSDL and XML Schema | Enterprise SOA, standardized extensions |
| **ROS 2 interfaces** | `.srv`, `.action`, `.msg` files | Robotics-native |
| **OPC UA** | Information model and node sets | Industrial, with discovery and semantics |
| **GraphQL** | Schema definition language | Client-shaped queries |

**Example: A gRPC contract for a motion service**

```protobuf
syntax = "proto3";

package robot.motion.v1;

service MotionService {
  rpc MoveToPose (MoveRequest) returns (MoveResponse);
  rpc StreamState (StateRequest) returns (stream RobotState);
  rpc Cancel (CancelRequest) returns (CancelResponse);
}

message Pose {
  double x_m = 1;
  double y_m = 2;
  double z_m = 3;
  double qx = 4;
  double qy = 5;
  double qz = 6;
  double qw = 7;
  string frame_id = 8;
}

message MoveRequest {
  string request_id = 1;   // idempotency key
  Pose target = 2;
  double max_speed_mps = 3;
}

message MoveResponse {
  enum Status { ACCEPTED = 0; REJECTED = 1; }
  Status status = 1;
  string reason = 2;
}

message StateRequest { string robot_id = 1; }
message RobotState { Pose pose = 1; double battery_percent = 2; }
message CancelRequest { string request_id = 1; }
message CancelResponse { bool cancelled = 1; }
```

**Example: An OpenAPI fragment for a REST equivalent**

```yaml
openapi: 3.0.3
info:
  title: Robot Fleet API
  version: 1.0.0
paths:
  /v1/robots/{robotId}/missions:
    post:
      summary: Assign a mission to a robot
      parameters:
        - name: robotId
          in: path
          required: true
          schema: { type: string }
        - name: Idempotency-Key
          in: header
          required: true
          schema: { type: string }
      requestBody:
        required: true
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/Mission'
      responses:
        '202': { description: Mission accepted }
        '404': { description: Robot not found }
        '409': { description: Robot busy }
components:
  schemas:
    Mission:
      type: object
      required: [type, target]
      properties:
        type: { type: string }
        target: { type: string }
```

#### 4.5 Service Design Guidance

- **Design contract-first**: write the interface, then implement, so consumers and providers can develop in parallel.
- **Model capabilities, not internals**: expose "MoveToPose", not "SetMotor3Torque".
- **Choose coarse-grained interfaces for remote calls** to reduce chattiness, and fine-grained ones only within a process.
- **Return explicit error semantics** (status codes, error enums, retry hints).
- **Support long-running operations** with an operation handle and progress reporting.
- **Include units and coordinate frames** in every physical quantity.
- **Provide health and readiness endpoints** so orchestrators and supervisors can monitor the service.

---

### Part 5: Service Orchestration and Choreography

| Approach | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Orchestration** | A central coordinator invokes services in a defined sequence | Clear workflow, centralized error handling | Coordinator may be a bottleneck or coupling point |
| **Choreography** | Services react to each other's events with no central controller | High decoupling and scalability | Harder to trace end-to-end behavior |

**Example: Orchestrating a pick-and-place task**

```python
class SkillError(Exception):
    pass


class Orchestrator:
    def __init__(self, vision, grasp, motion):
        self.vision, self.grasp, self.motion = vision, grasp, motion

    def pick_and_place(self, destination):
        compensations = []
        try:
            pose = self.vision.locate("part-A")
            self.grasp.close_on(pose)
            compensations.append(self.grasp.release)
            self.motion.move_to(destination)
            self.grasp.release()
            compensations.clear()
            return "completed"
        except SkillError as exc:
            for undo in reversed(compensations):
                undo()   # compensating actions
            return f"failed: {exc}"


class Vision:
    def locate(self, name): return (0.4, 0.1, 0.2)

class Grasp:
    def close_on(self, pose): print("gripper closed")
    def release(self): print("gripper released")

class Motion:
    def move_to(self, dest):
        raise SkillError("path blocked")


print(Orchestrator(Vision(), Grasp(), Motion()).pick_and_place((1, 1, 0)))
```

**Output**

```text
gripper closed
gripper released
failed: path blocked
```

The compensation step releases the held object when the transport skill fails, reflecting the saga idea of undoing partial progress.

---

### Part 6: Service Discovery, Gateways, and Integration

#### 6.1 Discovery Mechanisms

| Mechanism | Description | Robotics Example |
| --- | --- | --- |
| **Static configuration** | Endpoints listed in configuration | Fixed IP of a robot controller |
| **DNS-based** | Names resolve to service instances | `planner.factory.local` |
| **Registry-based** | Services register and consumers query | Consul, etcd, Kubernetes service discovery |
| **Multicast / peer discovery** | Peers announce themselves on the network | ROS 2 (DDS) node discovery, mDNS |
| **Industrial discovery** | Standardized discovery services | OPC UA discovery |

Static configuration is easier to analyze and often preferred for safety-relevant links; dynamic discovery suits flexible, multi-robot environments.

#### 6.2 API Gateway

An **API gateway** provides a single entry point that handles cross-cutting concerns: authentication, authorization, rate limiting, routing, protocol translation, request logging, and response caching.

```mermaid
flowchart LR
    WEB["Web Dashboard"] --> GW["API Gateway"]
    MOB["Mobile App"] --> GW
    ERP["ERP / MES"] --> GW
    GW --> F["Fleet Service"]
    GW --> M["Mission Service"]
    GW --> T["Telemetry Service"]
    F --> ROB["Robots via Edge Gateway"]
```

#### 6.3 Enterprise Service Bus (ESB) and Its Trade-offs

Classic SOA often used an ESB to mediate routing, transformation, and protocol bridging between services.

| Advantage | Drawback |
| --- | --- |
| Centralized integration logic and monitoring | Central point of failure and bottleneck risk |
| Protocol and format translation | Business logic can leak into the bus, creating a "smart pipe" |
| Uniform security and policy enforcement | Heavy governance and slower change |

Modern designs tend to favor lightweight messaging or API gateways with "smart endpoints and dumb pipes."

#### 6.4 Anti-Corruption and Adapter Services

When integrating legacy equipment (proprietary robot controllers, fieldbus devices), wrap it in an adapter service that translates the legacy protocol into the platform's standard contract, so proprietary details do not spread through the system.

```mermaid
flowchart LR
    C["Service Consumers"] --> A["Adapter Service (standard contract)"]
    A --> L1["Legacy Robot Controller (vendor protocol)"]
    A --> L2["PLC (Modbus TCP)"]
    A --> L3["Older Vision System (proprietary API)"]
```

---

### Part 7: From SOA to Microservices

| Aspect | Classic SOA | Microservices |
| --- | --- | --- |
| Scope | Enterprise-wide integration and reuse | Application-level decomposition |
| Granularity | Often coarse business services | Small, focused services |
| Communication | Frequently ESB with SOAP/XML | Lightweight (HTTP/REST, gRPC, messaging) |
| Data ownership | Shared databases common | Each service owns its data |
| Governance | Centralized standards | Decentralized, team autonomy |
| Deployment | Larger deployable units | Independent, often containerized deployment |
| Typical pitfall | Heavy central bus, slow change | Distributed monolith, operational complexity |

[Inference: the boundary between SOA and microservices is a matter of degree and emphasis, and practitioners disagree on exact distinctions.]

#### 7.1 Data Management in Service Architectures

- **Database per service**: each service owns its data and exposes it only through its contract.
- **Avoid shared write access** to another service's tables, which creates hidden coupling.
- **Eventual consistency** between services is common; design user-visible behavior accordingly.
- **Sagas** coordinate multi-service workflows without distributed transactions.

#### 7.2 Containerized Deployment

Services are commonly packaged as containers and deployed to edge or cloud orchestrators. The example below shows a compose-style description of two cooperating services and a broker.

```yaml
services:
  mission-service:
    image: registry.example.com/fleet/mission-service:1.4.2
    environment:
      - DB_URL=postgres://mission-db/missions
    depends_on: [mission-db]
    healthcheck:
      test: ["CMD", "curl", "-f", "http://localhost:8080/health"]
      interval: 10s
  telemetry-service:
    image: registry.example.com/fleet/telemetry-service:2.0.1
    ports: ["8081:8080"]
  mission-db:
    image: postgres:16
```

Image names and versions here are placeholders for illustration.

---

### Part 8: Robotics-Specific Considerations

#### 8.1 Interaction Style Selection

| Need | Suitable Style | Notes |
| --- | --- | --- |
| Query robot configuration | Request/response service | Short, idempotent |
| Command a long motion | Action or long-running operation with cancel | Provide feedback and result |
| Continuous telemetry | Publish/subscribe or server streaming | Avoid polling |
| Cross-organization integration | REST or gRPC with OpenAPI or proto contract | Versioned, authenticated |
| Machine data for industrial software | OPC UA | Standard information models |
| Hard real-time servo loop | Deterministic fieldbus or shared memory, not general services | Bounded timing required |
| Safety stop | Independent certified channel | Never solely dependent on network services |

#### 8.2 Edge-Cloud Split

```mermaid
flowchart LR
    subgraph Robot["Robot (real-time, safety, autonomy)"]
        CTRL["Control and Safety"]
        LOCAL["Local Skill Services"]
    end
    subgraph Edge["Site Edge"]
        EGW["Edge Gateway and Local Services"]
    end
    subgraph Cloud["Cloud"]
        FLEET["Fleet Management"]
        ANALYTICS["Analytics and Model Training"]
        OTA["Update Service"]
    end
    LOCAL <--> EGW
    EGW <--> FLEET
    FLEET --> ANALYTICS
    OTA --> EGW
```

Design principle: the robot must remain safe and, where possible, functional when connectivity to edge or cloud services is lost. Cloud services provide optimization, oversight, and updates rather than moment-to-moment control.

#### 8.3 Latency and Timing

Network service calls introduce variable latency. Typical mitigations include:

- Keep control loops local to the device.
- Cache frequently used data (maps, calibrations) on the robot.
- Use asynchronous calls with deadlines and explicit stale-data handling.
- Measure latency distributions (percentiles, not just averages) on the real network.

[Inference: acceptable latency budgets depend entirely on the application and its hazard analysis; no universal numbers apply.]

#### 8.4 OPC UA as a Service-Oriented Standard

OPC UA combines a client-server model with an information model (typed objects, variables, methods) and also defines a publish-subscribe extension. A server exposes nodes representing machine components; clients browse, read, write, call methods, and create subscriptions to monitored items. The standard's security model includes authentication, signing, and encryption. Consult the current specification and companion specifications (for example, for robotics) for details.

**Example: A client reading a node (using the `asyncua` Python library)**

```python
import asyncio
from asyncua import Client


async def main():
    async with Client(url="opc.tcp://robot-cell.local:4840") as client:
        node = client.get_node("ns=2;s=Robot1.ToolCenterPoint.X")
        value = await node.read_value()
        print("TCP X (m):", value)


asyncio.run(main())
```

The server address and node identifier are hypothetical; library APIs can change between versions.

---

### Part 9: Security, Observability, and Governance

#### 9.1 Security Measures

| Concern | Measure |
| --- | --- |
| Authentication | Mutual TLS, tokens (OAuth 2.0 / OpenID Connect), certificates per device |
| Authorization | Role- or scope-based access control per operation |
| Confidentiality | Transport encryption (TLS) |
| Integrity | Message signing where warranted; validated inputs |
| Abuse and overload | Rate limiting, quotas, request size limits |
| Command safety | Validate commands against operating limits regardless of caller |
| Secrets management | Secret stores; no credentials in source or images |
| Network segmentation | Separate operational technology networks from business IT networks |

A service that commands physical motion should enforce safety and range checks server-side and never trust the client to have validated inputs.

**Example: Server-side validation**

```python
MAX_SPEED_MPS = 1.5


def handle_move(request):
    speed = request.get("max_speed_mps", 0.0)
    if not (0.0 < speed <= MAX_SPEED_MPS):
        return {"status": "REJECTED", "reason": f"speed must be in (0, {MAX_SPEED_MPS}]"}
    return {"status": "ACCEPTED"}


print(handle_move({"max_speed_mps": 3.0}))
print(handle_move({"max_speed_mps": 1.0}))
```

**Output**

```text
{'status': 'REJECTED', 'reason': 'speed must be in (0, 1.5]'}
{'status': 'ACCEPTED'}
```

#### 9.2 Observability

- **Structured logging** with request identifiers.
- **Distributed tracing** propagating a trace ID through every service call.
- **Metrics**: request rate, error rate, latency percentiles (the "RED" method), saturation.
- **Health and readiness probes** for supervisors and orchestrators.
- **Audit logs** for commands that affect physical equipment.

#### 9.3 Versioning and Governance

| Practice | Description |
| --- | --- |
| **Semantic versioning of contracts** | Major version signals breaking changes |
| **Additive evolution** | Add optional fields and operations; do not repurpose existing ones |
| **Parallel versions** | Serve `v1` and `v2` during migration |
| **Deprecation policy** | Announce, monitor usage, then retire |
| **Consumer-driven contract tests** | Consumers publish expectations that providers verify in CI |
| **Service catalog** | Central listing of services, owners, contracts, and SLAs |

---

### Part 10: Comparing Architectural Styles

| Aspect | Client-Server | SOA / Microservices | Event-Driven / Pub-Sub | Component-Based |
| --- | --- | --- | --- | --- |
| Interaction initiative | Client requests | Consumers invoke services | Producers emit events | Through provided/required interfaces |
| Coupling | Client knows server interface | Contract-based; location-independent | Loose; topic and schema based | Interface-based |
| Temporal coupling | Usually synchronous | Synchronous or asynchronous | Asynchronous | Either |
| Best for | Simple, well-defined interactions | Reusable capabilities across many consumers | Data fan-out and reactions | Modular assembly |
| Main risk | Server as bottleneck, tight coupling to protocol | Distributed complexity, governance overhead | Hard-to-trace flows | Poor boundaries |

In practice, these are combined: services expose request/response APIs for commands and queries while publishing events for state changes and telemetry.

---

### Part 11: Testing Client-Server and Service Systems

| Test Level | Focus | Technique |
| --- | --- | --- |
| **Unit** | Handler and business logic | Direct calls with fake dependencies |
| **Contract** | Provider matches its published contract; consumer expectations hold | OpenAPI/proto validation, consumer-driven contract tests |
| **Integration** | Service with real dependencies | Test containers, simulators |
| **End-to-end** | Whole workflow through public interfaces | Simulated robots, staging environments |
| **Fault injection** | Timeouts, dropped connections, slow responses, crashes | Network emulation, chaos testing |
| **Load and performance** | Throughput, latency under load | Load generators, percentile tracking |
| **Security** | Authentication, authorization, input handling | Automated scanners, penetration testing |
| **Compatibility** | Old clients against new servers | Version matrix in CI |

**Example: A fault-injecting fake server for client tests**

```python
class FlakyServer:
    """Fails the first N calls to exercise client retry logic."""

    def __init__(self, failures_before_success):
        self.remaining = failures_before_success

    def get_status(self):
        if self.remaining > 0:
            self.remaining -= 1
            raise TimeoutError("simulated timeout")
        return {"state": "READY"}


def test_client_retries():
    server = FlakyServer(failures_before_success=2)
    result = None
    for _ in range(4):
        try:
            result = server.get_status()
            break
        except TimeoutError:
            continue
    assert result == {"state": "READY"}


test_client_retries()
print("passed")
```

**Output**

```text
passed
```

---

### Part 12: Common Pitfalls and Antipatterns

- **Treating remote calls as local calls**: no timeouts, no error handling, blocking real-time threads on network I/O.
- **Chatty interfaces**: many fine-grained calls where one coarse-grained call would do, amplifying latency.
- **Distributed monolith**: services that must be deployed together and share a database, combining the costs of distribution with none of the benefits.
- **Shared database integration**: multiple services reading and writing the same tables, defeating encapsulation.
- **Missing versioning**: breaking changes pushed without a compatibility path.
- **No idempotency**: retries that duplicate physical actions such as moving twice or dispensing twice.
- **Central bus with business logic**: an ESB that becomes an opaque, hard-to-change hub.
- **Unbounded retries**: retry storms that overload a recovering server.
- **Server trusts the client**: no server-side validation of physically hazardous commands.
- **Cloud dependency for essential operation**: robot cannot operate safely or productively when connectivity drops.
- **God service**: one service accumulating unrelated capabilities and becoming a bottleneck for change.
- **Nano-services**: excessive fragmentation that raises latency, operational load, and debugging difficulty.
- **Weak observability**: no tracing or correlation IDs, making failures across service boundaries hard to diagnose.
- **Ignoring clock and time issues**: distributed timestamps compared without synchronization.

---

### Part 13: Design Checklist

- [ ] Roles (client, server, provider, consumer) and their responsibilities are explicit.
- [ ] Each service has a versioned, contract-first interface (OpenAPI, proto, IDL, information model).
- [ ] Interaction styles are chosen per need (request/response, action, streaming, events).
- [ ] Every remote call has a timeout; retries use backoff with jitter and only for idempotent operations.
- [ ] Commands carry idempotency keys or are inherently idempotent.
- [ ] Circuit breakers or equivalent isolation protect against failing dependencies.
- [ ] Servers validate all inputs, including physical limits, regardless of the client.
- [ ] Each service owns its data; no shared write access across services.
- [ ] Authentication, authorization, and transport encryption are applied to every external interface.
- [ ] Health, readiness, metrics, logs, and traces are exposed for every service.
- [ ] Robots operate safely and, where feasible, usefully when disconnected from edge and cloud services.
- [ ] Hard real-time and safety functions do not depend on general-purpose network services.
- [ ] Contract, integration, and fault-injection tests run in CI.
- [ ] Deprecation and version-retirement policies are defined and communicated.
- [ ] Deployment topology (robot, edge, cloud) and its failure behavior are documented.

---

### Conclusion

Client-server architecture establishes the foundational request-and-response relationship between components, giving a simple, well-understood way to expose capabilities over a defined interface. Service-Oriented Architecture builds on that foundation by packaging capabilities as autonomous, discoverable, contract-defined services that can be reused and composed, with microservices as a more fine-grained, independently deployable evolution. In robotics and automation, these styles connect robots, cells, edge gateways, and cloud platforms, and they map onto familiar mechanisms such as ROS 2 services and actions, OPC UA servers, gRPC and REST APIs, and fleet management backends. Success depends on respecting the realities of distribution: explicit timeouts, retries with idempotency, resilient client design, versioned contracts, server-side validation of hazardous commands, careful data ownership, and strong observability. Just as importantly, time-critical control and safety functions must remain local, deterministic, and independent of network services, with client-server and service-oriented interactions supporting coordination, integration, monitoring, and optimization around them.

**Related Topics**

- REST API design, OpenAPI, and hypermedia
- gRPC, Protocol Buffers, and streaming RPC
- ROS 2 services, actions, and lifecycle interactions
- OPC UA information models and companion specifications for robotics
- Microservices patterns: saga, API gateway, service mesh, and sidecar
- Container orchestration (Kubernetes, edge orchestrators) for robot fleets
- Consumer-driven contract testing (Pact) and schema registries
- Resilience patterns: circuit breaker, bulkhead, rate limiting, and load shedding
- Zero-trust security and mutual TLS for device fleets
- Edge computing and offline-first design for intermittently connected robots